<div align="center">
  <img src="docs/img/obscreen.png" alt="Obscreen" width="96" />

  <h3>Digital signage that keeps playing, even when the network drops.</h3>

  <p>
    Build menus, announcements and dashboards in one Studio, schedule when they play,<br />
    and every screen follows on its own, from a single TV to a fleet across many sites.
  </p>

  <p>
    <a href="https://obscreen.com"><img alt="Website" src="https://img.shields.io/badge/website-obscreen.com-037BFF"></a>
    <a href="https://docs.obscreen.com"><img alt="Documentation" src="https://img.shields.io/badge/docs-docs.obscreen.com-111111"></a>
    <a href="https://github.com/obscreen/obscreen/releases/latest"><img alt="Latest release" src="https://img.shields.io/github/v/release/obscreen/obscreen?display_name=tag&color=037BFF"></a>
    <a href="https://hub.docker.com/r/obscreen/obscreen"><img alt="Docker pulls" src="https://img.shields.io/docker/pulls/obscreen/obscreen?logo=docker&logoColor=white&color=111111"></a>
    <a href="https://discord.com/invite/HWkpupHKuc"><img alt="Discord" src="https://img.shields.io/badge/discord-join-111111?logo=discord&logoColor=white"></a>
    <a href="https://github.com/obscreen/obscreen/stargazers"><img alt="GitHub stars" src="https://img.shields.io/github/stars/obscreen/obscreen?style=flat&color=037BFF"></a>
  </p>

  <p>
    <a href="https://obscreen.com"><strong>Website</strong></a>
    &nbsp;/&nbsp;
    <a href="#quick-start"><strong>Quick start</strong></a>
    &nbsp;/&nbsp;
    <a href="#players"><strong>Players</strong></a>
    &nbsp;/&nbsp;
    <a href="#features"><strong>Features</strong></a>
    &nbsp;/&nbsp;
    <a href="https://docs.obscreen.com"><strong>Documentation</strong></a>
    &nbsp;/&nbsp;
    <a href="https://demo.obscreen.com/login?username=admin&password=admin"><strong>Live demo</strong></a>
  </p>

  <h3>Install the Studio with one command</h3>

```bash
curl -fsSL https://obscreen.com/install.sh | bash
```

  <p><sub>On a Linux server or a Raspberry Pi. It sets up Docker if needed, then starts the Studio.</sub></p>

  <table>
    <tr>
      <td><strong>Studio</strong><br /><sup>In&nbsp;our&nbsp;cloud&nbsp;or&nbsp;on&nbsp;your&nbsp;server</sup></td>
      <td><a href="https://docs.obscreen.com/install/studio-server/obscreen-cloud">Obscreen Cloud</a>, or <a href="#self-hosted-with-docker">Docker on your server</a></td>
    </tr>
    <tr>
      <td><strong>Players</strong><br /><sup>On&nbsp;every&nbsp;screen</sup></td>
      <td>
        <sub>
        <a href="https://obscreen.com/players/android" title="Android"><img alt="Android" src="docs/img/platforms/android.png" width="40" height="40" /></a>
        <a href="https://obscreen.com/players/android-tv" title="Android TV"><img alt="Android TV" src="docs/img/platforms/android_tv.png" width="40" height="40" /></a>
        <a href="https://obscreen.com/players/amazon-fire-tv" title="Amazon Fire TV"><img alt="Amazon Fire TV" src="docs/img/platforms/fire_tv.png" width="40" height="40" /></a>
        <a href="https://obscreen.com/players/obscreen-os" title="Obscreen OS"><img alt="Obscreen OS" src="docs/img/platforms/obscreen_os.png" width="40" height="40" /></a>
        <a href="https://obscreen.com/players/raspberry-pi" title="Raspberry Pi"><img alt="Raspberry Pi" src="docs/img/platforms/raspberry_pi.png" width="40" height="40" /></a>
        <a href="https://obscreen.com/players/windows" title="Windows"><img alt="Windows" src="docs/img/platforms/windows.png" width="40" height="40" /></a>
        <a href="https://obscreen.com/players/macos" title="macOS"><img alt="macOS" src="docs/img/platforms/mac_os.png" width="40" height="40" /></a>
        <a href="https://obscreen.com/players/linux" title="Linux"><img alt="Linux" src="docs/img/platforms/linux.png" width="40" height="40" /></a>
        <a href="https://obscreen.com/players/lg-webos" title="LG webOS"><img alt="LG webOS" src="docs/img/platforms/lg_web_os.png" width="40" height="40" /></a>
        <a href="https://obscreen.com/players/samsung-tizen" title="Samsung Tizen"><img alt="Samsung Tizen" src="docs/img/platforms/tizen_os.png" width="40" height="40" /></a>
        <a href="https://obscreen.com/players/web-browser" title="Web browser"><img alt="Web browser" src="docs/img/platforms/chrome.png" width="40" height="40" /></a>
        </sub>
      </td>
    </tr>
  </table>

  <img src="docs/img/cover.png" alt="Obscreen, digital signage that keeps playing, even when the network drops: a restaurant menu wall playing on a screen" />
</div>

---

**Obscreen is digital signage software that you can self-host with Docker or use
as a managed cloud service.** It shows images, videos, web pages, menus and
dashboards on TVs and monitors, managed from one web app. It is proprietary
software, with a free Solo plan for one screen and personal use.

Obscreen has two parts. The **Studio** is the web app where you manage
content, playlists, schedules, screens and users. The **Player** runs on each
screen, downloads what it has to show and plays it on its own, so a network
outage leaves the screen running instead of blank.

- **Every screen.** Native players for Android, Android TV, Fire TV, Windows,
  macOS, Linux, LG webOS, Samsung Tizen and Raspberry Pi, Obscreen OS for
  devices dedicated to a screen, and any modern web browser.
- **Cloud or self-hosted.** Let us host the Studio, or run the same Studio on
  your own server with Docker and keep your data on your network.
- **Simple to roll out.** Pair a screen with a PIN code, assign a playlist,
  done. Group screens into playgroups to update a whole site at once.

## Features

**Any kind of content.** Images, videos, web pages, YouTube, HTML and text
slides, PDF documents turned into slides, cameras and live streams, and files
from external storage, organized in folders.

**Compositions.** Place several contents on the same slide with the
composition editor, or embed a playlist inside another one.

**Playlists and scheduling.** Order slides, loop them in order, at random or
synchronized on the clock across screens, and add notification slides on top.
Schedule slides on some days and hours, over periods or with a cron
expression, and check what a screen will play with the schedule simulator.

**Fleet management.** A dashboard of every screen with its status, on a list
or a map. Obscreen OS players can be updated, restarted and rebooted from the
Studio.

**Teams and access.** Roles, teams, workspaces that keep separate sets of
content and screens, and two-factor authentication. The interface is
available in 17 languages, and white labeling replaces the Studio name and
logo with yours.

**Automation and AI.** A REST API with a Swagger explorer, an MCP server for
assistants such as Claude, ChatGPT or Cursor, and an n8n community node.

**Built for closed networks.** HTTPS, environment variables and a full offline
mode for sites without internet access.

<table>
  <tr>
    <td width="50%">
      <img src="docs/img/screenshots/dashboard.webp" alt="The dashboard, with every screen of the workspace on a list and a map" />
      <p align="center"><sub>Every screen and its status, on a list and a map.</sub></p>
    </td>
    <td width="50%">
      <img src="docs/img/screenshots/playlist.webp" alt="A playlist with its slides, their schedule and the loop duration" />
      <p align="center"><sub>Playlists, slide schedules and the schedule simulator.</sub></p>
    </td>
  </tr>
</table>

See the [features overview](https://docs.obscreen.com/features), or try
everything in the [live demo](https://demo.obscreen.com/login?username=admin&password=admin).

## Quick start

### Obscreen Cloud

We host, update and back up the Studio for you. Subscribe on the
[pricing page](https://obscreen.com/pricing) and you receive your instance
address by email. You only install players.

### Self-hosted with Docker

On a Linux server (x86_64, ARM64 or ARMv7, a Raspberry Pi 4 or 5 works):

```bash
curl -fsSL https://obscreen.com/install.sh | bash
```

[`install.sh`](./install.sh) installs Docker if it is missing, creates
`~/obscreen` with a compose file and a random secret key, then starts the
Studio. Run it again to update: your settings, data and license are kept.

To choose another folder or port:

```bash
curl -fsSL https://obscreen.com/install.sh | OBSCREEN_INSTALL_DIR=/opt/obscreen OBSCREEN_PORT=8080 bash
```

<details>
<summary>Install without the script</summary>

With Docker and its Compose plugin already installed:

```bash
mkdir -p ~/obscreen/data ~/obscreen/license && cd ~/obscreen
curl -fsSL https://raw.githubusercontent.com/obscreen/obscreen/master/docker-compose.yml -o docker-compose.yml
sed -i "s/ANY_SECRET_KEY_HERE/$(openssl rand -hex 32)/" docker-compose.yml
docker compose up -d
```

</details>

Open `http://<server-ip>:5000`. At the first start the Studio asks for your
license file: get one on the [pricing page](https://obscreen.com/pricing),
where the Solo plan is free, and download it from your
[Control Panel](https://obscreen.com/manager/dashboard).

Then:

- turn on authentication in **Settings** > **Security** and change the
  `admin` / `admin` password, or set `INIT_PASSWORD` in the compose file
  before the first start;
- fill in **External URL** in **Settings** > **General** with the address
  your players use to reach the Studio.

Volumes, HTTPS, PostgreSQL, backups and updates are covered in the
[Docker guide](https://docs.obscreen.com/install/studio-server/docker).

## Players

| Device | Player |
| --- | --- |
| Android phone, tablet or box, Android TV, Google TV | [Android](https://docs.obscreen.com/install/player-client/android), [Android TV](https://docs.obscreen.com/install/player-client/android-tv) |
| Amazon Fire TV Stick | [Amazon Fire TV](https://docs.obscreen.com/install/player-client/amazon-fire-tv) |
| Raspberry Pi, mini PC dedicated to a screen | [Obscreen OS](https://docs.obscreen.com/install/player-client/obscreen-os) |
| Windows, Mac or Linux computer | [Windows](https://docs.obscreen.com/install/player-client/windows), [macOS](https://docs.obscreen.com/install/player-client/macos), [Linux](https://docs.obscreen.com/install/player-client/linux) |
| LG or Samsung commercial display | [LG webOS](https://docs.obscreen.com/install/player-client/lg-webos), [Samsung Tizen](https://docs.obscreen.com/install/player-client/samsung-tizen) |
| Smart TV or any device with a web browser | [Browser](https://docs.obscreen.com/install/player-client/browser) |

Install the player, then pair it with the PIN code it shows. The
[player guide](https://docs.obscreen.com/install/player-client) has every
platform, and [Get started](https://docs.obscreen.com/install) the full path
from a new Studio to a first screen.

## Questions

**Can I run Obscreen on my own server, without a cloud subscription?**
Yes. The Studio runs with Docker on a Linux server or a Raspberry Pi, and your
content stays on it. Paid self-hosted plans are a one-time license with two
screens included; more screens are billed monthly. The server needs internet
access to check its license, and an offline mode is available on request.

**Is Obscreen open source?**
No. It is proprietary software that you can host yourself. If your project
requires open source, look at Xibo Community Edition, Anthias or Concerto. Our
[self-hosted digital signage guide](https://obscreen.com/blog/self-hosted-digital-signage-on-premise-guide)
compares them with Obscreen.

**Is it free?**
The Solo plan is free for one screen and personal use. A business needs a paid
plan, and can try a self-hosted one for 7 days without a credit card. See the
[prices](https://obscreen.com/pricing).

**Does it run on a Raspberry Pi?**
Yes, both as a server and as a player. [Obscreen OS](https://obscreen.com/players/raspberry-pi)
turns a Raspberry Pi into a device dedicated to a screen.

## This repository

The Studio and the players are developed in a private repository. This one
holds what is public:

- [Releases](https://github.com/obscreen/obscreen/releases) of the Studio,
  also published as the [`obscreen/obscreen`](https://hub.docker.com/r/obscreen/obscreen)
  Docker image;
- [`install.sh`](./install.sh), served by `obscreen.com/install.sh`, and the
  [`docker-compose.yml`](./docker-compose.yml) it downloads;
- [`system/client`](./system/client) and [`extensions`](./extensions), the
  installer of the [browser player for Raspberry Pi OS](https://docs.obscreen.com/install/player-client/raspberry-pi#option-2-browser-player-on-raspberry-pi-os)
  and the files it downloads;
- the [issue tracker](https://github.com/obscreen/obscreen/issues) for bugs
  and feature requests, and the [public roadmap](https://github.com/orgs/obscreen/projects/3/views/7).

## Community

- [Discord](https://discord.com/invite/HWkpupHKuc) to talk with the team and
  other users.
- [Issues](https://github.com/obscreen/obscreen/issues/new/choose) for bugs
  and feature requests.
- [hello@obscreen.com](mailto:hello@obscreen.com) or the
  [contact form](https://obscreen.com/contact-us) for anything else.

<div align="center">
  <sub>Obscreen is proprietary software distributed under the <a href="https://docs.obscreen.com/legal/license">Obscreen Private License</a>.</sub>
</div>
