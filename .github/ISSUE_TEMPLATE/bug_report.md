---
name: Bug report
about: Create a report to help us improve
title: "[BUG] "
labels: bug
assignees: ''

---

**Describe the bug**
A clear and concise description of what the bug is.

**To Reproduce**
Steps to reproduce the behavior:
1. Go to '...'
2. Click on '....'
3. Scroll down to '....'
4. See error

**Expected behavior**
A clear and concise description of what you expected to happen.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Studio**
 - *Version*: `2026.12.X` [shown at the bottom of the Studio sidebar]
 - *Hosting*: `Obscreen Cloud` or `Docker`
 - *Server* (Docker only): `Debian 13, x86_64` [use command *uname -m*]

**Player**
 - *Platform*: `Android`, `Android TV`, `Fire TV`, `Obscreen OS`, `Windows`, `macOS`, `Linux`, `LG webOS`, `Samsung Tizen` or `Web browser`
 - *Player version*: `2026.12.X` [player menu > About]
 - *Device*: `Raspberry Pi 5`, `Fire TV Stick 4K`, `LG 55UH5J`...

**Additional context**
Add any other context about the problem here.

**Extra (Recommended)**
With a self-hosted Studio, you can send us a backup of your data to help speed up the debugging process. Please ensure that no sensitive data is included in your slides, then from your installation folder:
```bash
cd ~/obscreen
sudo tar -vcf data.tar data/
```
Afterward, attach the `data.tar` file to your issue attachment.
