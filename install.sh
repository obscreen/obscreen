#!/usr/bin/env bash
#
# Installs or updates Obscreen Studio with Docker:
#
#   curl -fsSL https://obscreen.com/install.sh | bash
#
# Options, as environment variables of bash:
#
#   OBSCREEN_INSTALL_DIR  installation folder (default: ~/obscreen)
#   OBSCREEN_PORT         port of the Studio, for a new installation (default: 5000)
#   OBSCREEN_START=no     prepare the files without starting the Studio
#   NO_COLOR=1            plain output

set -Eeuo pipefail

INSTALL_DIR="${OBSCREEN_INSTALL_DIR:-${HOME}/obscreen}"
PORT="${OBSCREEN_PORT:-5000}"
COMPOSE_URL="${OBSCREEN_COMPOSE_URL:-https://raw.githubusercontent.com/obscreen/obscreen/master/docker-compose.yml}"
COMPOSE_FILE="docker-compose.yml"
CONTAINER="obscreen"
DOCS_URL="https://docs.obscreen.com/install/studio-server/docker"

DOCKER=(docker)
IS_UPDATE=false

if [ -t 1 ] && [ -z "${NO_COLOR:-}" ] && [ "${TERM:-dumb}" != "dumb" ]; then
    RESET=$'\033[0m'
    BOLD=$'\033[1m'
    DIM=$'\033[2m'
    RED=$'\033[31m'
    GREEN=$'\033[32m'
    YELLOW=$'\033[33m'
    BLUE=$'\033[38;5;33m'
else
    RESET=""
    BOLD=""
    DIM=""
    RED=""
    GREEN=""
    YELLOW=""
    BLUE=""
fi

banner() {
    printf '\n%s%s%s\n' "${BOLD}${BLUE}" 'Obscreen Studio' "$RESET"
    printf '%s%s%s\n' "$DIM" 'Digital signage on your own server' "$RESET"
}

section() {
    printf '\n%s==>%s %s%s%s\n' "$BLUE" "$RESET" "$BOLD" "$*" "$RESET"
}

log() {
    printf '%s  ->%s %s\n' "$BLUE" "$RESET" "$*"
}

success() {
    printf '%s  OK%s %s\n' "${BOLD}${GREEN}" "$RESET" "$*"
}

warn() {
    printf '%s  !!%s %s\n' "${BOLD}${YELLOW}" "$RESET" "$*"
}

fail() {
    printf '\n%s  ERROR%s %s\n\n' "${BOLD}${RED}" "$RESET" "$*" >&2
    exit 1
}

command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# The script itself comes from stdin with `curl | bash`: questions go through the terminal.
has_terminal() {
    { : </dev/tty; } 2>/dev/null
}

run_as_root() {
    if [ "$(id -u)" -eq 0 ]; then
        "$@"
    elif command_exists sudo; then
        sudo "$@"
    else
        fail "Root privileges are required. Install sudo or run this script as root."
    fi
}

check_system() {
    command_exists curl || fail "curl is required."

    case "$(uname -s)" in
        Linux)
            case "$(uname -m)" in
                x86_64|amd64|aarch64|arm64|armv7l|armv8l) ;;
                *) fail "Obscreen Studio runs on x86_64, ARM64 and ARMv7, not on $(uname -m)." ;;
            esac
            ;;
        Darwin)
            warn "The Studio uses host networking, which Docker only fully supports on Linux."
            log "With Docker Desktop, turn on \"Enable host networking\" in its network settings."
            ;;
        *)
            fail "This installer runs on Linux. See ${DOCS_URL}"
            ;;
    esac
}

install_docker() {
    if command_exists docker; then
        success "Docker is already installed."
        return
    fi

    [ "$(uname -s)" = "Linux" ] || fail "Docker is not installed. Install Docker Desktop, then run this installer again."

    log "Installing Docker with the official script (get.docker.com)..."
    local installer
    installer="$(mktemp)"
    curl -fsSL --retry 3 https://get.docker.com -o "$installer"
    run_as_root sh "$installer" || fail "Docker could not be installed. See https://docs.docker.com/engine/install"
    rm -f "$installer"

    if command_exists systemctl; then
        run_as_root systemctl enable --now docker >/dev/null 2>&1 || true
    fi

    if [ "$(id -u)" -ne 0 ]; then
        run_as_root usermod -aG docker "$(id -un)" \
            && log "Log out and back in to run docker without sudo."
    fi

    success "Docker is installed."
}

configure_docker_command() {
    if docker info >/dev/null 2>&1; then
        DOCKER=(docker)
    elif [ "$(id -u)" -ne 0 ] && command_exists sudo && sudo docker info >/dev/null 2>&1; then
        DOCKER=(sudo docker)
    else
        fail "Docker is installed, but it is not running or cannot be reached. Start it, then run this installer again."
    fi

    "${DOCKER[@]}" compose version >/dev/null 2>&1 \
        || fail "The Docker Compose plugin is missing. See https://docs.docker.com/compose/install/linux"

    success "Docker and Docker Compose are ready."
}

# The container name is fixed in the compose file: a Studio installed elsewhere would conflict.
check_other_installation() {
    local folder
    folder="$("${DOCKER[@]}" container inspect "$CONTAINER" \
        --format '{{ index .Config.Labels "com.docker.compose.project.working_dir" }}' 2>/dev/null)" || return 0

    if [ -z "$folder" ]; then
        fail "A container named \"${CONTAINER}\" already exists and was not created by Docker Compose. Rename or remove it, then run this installer again."
    fi

    if [ "$folder" != "$PWD" ] && [ "$folder" != "$(pwd -P)" ]; then
        fail "Obscreen Studio is already installed in ${folder}. To update it, run: curl -fsSL https://obscreen.com/install.sh | OBSCREEN_INSTALL_DIR=\"${folder}\" bash"
    fi
}

is_valid_port() {
    case "$1" in
        ''|*[!0-9]*|??????*) return 1 ;;
    esac
    [ "$1" -ge 1 ] && [ "$1" -le 65535 ]
}

port_in_use() {
    (exec 3<>"/dev/tcp/127.0.0.1/$1") 2>/dev/null
}

choose_port() {
    is_valid_port "$PORT" || fail "OBSCREEN_PORT must be a number between 1 and 65535."

    while port_in_use "$PORT"; do
        has_terminal || fail "Port ${PORT} is already in use. Choose another one: curl -fsSL https://obscreen.com/install.sh | OBSCREEN_PORT=5001 bash"

        warn "Port ${PORT} is already in use."
        local answer
        printf '%s  ? %s Port for the Studio: ' "${BOLD}${BLUE}" "$RESET" >/dev/tty
        IFS= read -r answer </dev/tty || fail "No port was chosen."
        if is_valid_port "$answer"; then
            PORT="$answer"
        else
            warn "Enter a number between 1 and 65535."
        fi
    done
}

random_hex() {
    if command_exists openssl; then
        openssl rand -hex 32
    else
        od -An -N32 -tx1 /dev/urandom | tr -d ' \n'
    fi
}

create_compose_file() {
    local secret
    secret="$(random_hex)"
    [ "${#secret}" -eq 64 ] || fail "Unable to generate a secret key. Install openssl, then run this installer again."

    curl -fsSL --retry 3 --connect-timeout 10 "$COMPOSE_URL" -o "${COMPOSE_FILE}.download" \
        || fail "The compose file could not be downloaded from ${COMPOSE_URL}"

    (
        umask 077
        sed -e "s/ANY_SECRET_KEY_HERE/${secret}/" \
            -e "s/PORT: 5000/PORT: ${PORT}/" \
            -e "s/5000:5000/${PORT}:${PORT}/" \
            "${COMPOSE_FILE}.download" >"${COMPOSE_FILE}.tmp"
    )
    rm -f "${COMPOSE_FILE}.download"
    mv "${COMPOSE_FILE}.tmp" "$COMPOSE_FILE"
}

prepare_files() {
    # A folder such as /opt/obscreen is created as root, then given to the user.
    if ! mkdir -p "$INSTALL_DIR" 2>/dev/null; then
        run_as_root mkdir -p "$INSTALL_DIR"
        run_as_root chown "$(id -u):$(id -g)" "$INSTALL_DIR"
    fi
    cd "$INSTALL_DIR" || fail "The folder ${INSTALL_DIR} cannot be opened."
    INSTALL_DIR="$PWD"

    check_other_installation

    if [ -f "$COMPOSE_FILE" ]; then
        [ -r "$COMPOSE_FILE" ] || fail "${INSTALL_DIR}/${COMPOSE_FILE} belongs to another user. Run this installer as the user who installed the Studio."
        IS_UPDATE=true
        PORT="$(sed -n 's/^[[:space:]-]*PORT[:=][[:space:]]*["'\'']\{0,1\}\([0-9]\{1,\}\).*/\1/p' "$COMPOSE_FILE" | sed -n 1p)"
        PORT="${PORT:-5000}"
        success "Existing installation found in ${INSTALL_DIR}: its settings, data and license are kept."
        return
    fi

    choose_port
    mkdir -p data license
    create_compose_file
    success "Created ${INSTALL_DIR}/${COMPOSE_FILE} with a random secret key."
}

should_start() {
    case "${OBSCREEN_START:-yes}" in
        0|false|FALSE|no|NO) return 1 ;;
        *) return 0 ;;
    esac
}

wait_for_studio() {
    log "Waiting for the Studio to answer..."
    local remaining=60
    while [ "$remaining" -gt 0 ]; do
        remaining=$((remaining - 1))
        if curl -s -o /dev/null --max-time 3 "http://127.0.0.1:${PORT}/"; then
            return 0
        fi
        sleep 1
    done
    return 1
}

server_address() {
    local address=""
    if command_exists ip; then
        address="$(ip -4 route get 1.1.1.1 2>/dev/null | sed -n 's/.* src \([0-9.]*\).*/\1/p' | sed -n 1p)" || true
    elif command_exists ipconfig; then
        address="$(ipconfig getifaddr en0 2>/dev/null)" || true
    fi
    printf '%s' "${address:-localhost}"
}

print_commands() {
    printf '\n%sManage it from %s%s\n' "$DIM" "$INSTALL_DIR" "$RESET"
    printf '  %sLogs%s    %s compose logs -f\n' "$DIM" "$RESET" "${DOCKER[*]}"
    printf '  %sStop%s    %s compose stop\n' "$DIM" "$RESET" "${DOCKER[*]}"
    printf '  %sUpdate%s  run this installer again\n' "$DIM" "$RESET"
    printf '  %sGuide%s   %s\n\n' "$DIM" "$RESET" "$DOCS_URL"
}

start_studio() {
    log "Downloading the Studio image..."
    "${DOCKER[@]}" compose pull || fail "The Studio image could not be downloaded."
    "${DOCKER[@]}" compose up -d || fail "The Studio could not start. Read the message above, or see ${DOCS_URL}"

    if ! wait_for_studio; then
        warn "The Studio does not answer on port ${PORT} yet. Read its logs:"
        printf '     cd "%s" && %s compose logs -f\n\n' "$INSTALL_DIR" "${DOCKER[*]}"
        exit 1
    fi

    if [ "$IS_UPDATE" = true ]; then
        success "Obscreen Studio is up to date and running."
    else
        success "Obscreen Studio is running."
    fi

    printf '\n  Open %shttp://%s:%s%s\n' "${BOLD}${BLUE}" "$(server_address)" "$PORT" "$RESET"

    if [ "$IS_UPDATE" = false ]; then
        printf '\n  %s1.%s Add your license on the page that opens. Plans, including a free one:\n' "$BOLD" "$RESET"
        printf '     https://obscreen.com/pricing\n'
        printf '  %s2.%s Turn on authentication in Settings > Security: %sit is off on a new Studio%s.\n' "$BOLD" "$RESET" "$YELLOW" "$RESET"
        printf '     Sign in with admin / admin, then change the password.\n'
    fi

    print_commands
}

main() {
    banner

    section "Checking the server"
    check_system
    install_docker
    configure_docker_command

    section "Preparing the installation"
    prepare_files

    if should_start; then
        section "Starting the Studio"
        start_studio
    else
        success "The files are ready."
        printf '\n  %sStart the Studio with:%s cd "%s" && %s compose up -d\n\n' "$DIM" "$RESET" "$INSTALL_DIR" "${DOCKER[*]}"
    fi
}

main "$@"
