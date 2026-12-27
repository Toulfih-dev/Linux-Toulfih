Linux Toulfih

![Debian 13](https://img.shields.io/badge/Debian-13-red?style=flat-square)
![ARM64](https://img.shields.io/badge/Architecture-ARM64-blue?style=flat-square)
![License](https://img.shields.io/badge/License-MIT-green?style=flat-square)
![Linux Toulfih Desktop](https://raw.githubusercontent.com/Toulfih-dev/Linux-Toulfih/main/desktop.jpg)


## Table of Contents

- [Layer 01 — Introduction](#layer-01--introduction)
- [Layer 02 — Installation & Deployment](#layer-02--installation--deployment)
- [Layer 03 — Application Testing & Validation](#layer-03--application-testing--validation)
- [Layer 04 — Known Issues, Limitations & Troubleshooting](#layer-04--known-issues-limitations--troubleshooting)
- [License](#license)
## Layer 01 — Introduction

A Linux Environment Designed for Android

### 1.1 — Project Overview

Linux Toulfih is a Linux-based computing environment specifically designed to operate on Android devices.

The project aims to provide Android users with access to a Linux user-space environment, desktop applications, development tools, and cybersecurity utilities through a mobile device.

Rather than requiring a traditional desktop computer, Linux Toulfih uses Android as its host platform and provides a Linux environment through a compatible execution layer.

The project is designed to make Linux computing more accessible, portable, and practical on mobile hardware.

### 1.2 — Project Vision

The primary vision of Linux Toulfih is to expand the capabilities of Android devices by introducing a flexible Linux computing environment.

The project focuses on the following objectives:

· Bringing desktop-oriented Linux applications to mobile devices.
· Providing an environment for software development and programming.
· Supporting technical learning and experimentation.
· Providing access to cybersecurity and networking tools.
· Improving the usability of Linux environments on mobile hardware.
· Reducing dependence on traditional desktop computers for selected computing tasks.

### 1.3 — Core Philosophy

Linux Toulfih is developed around four fundamental principles:

Accessibility: Making Linux computing accessible to Android users.

Portability: Providing a computing environment that can operate directly on supported mobile devices.

Efficiency: Considering the limited memory, processing power, and thermal capabilities of mobile hardware.

Extensibility: Allowing users to install applications, configure their environment, and expand its capabilities.

### 1.4 — Technical Architecture

Linux Toulfih operates through multiple software layers.

The general architecture consists of:

1. Android Host: The underlying Android operating system.
2. Termux: Provides the terminal interface and Android-compatible execution environment.
3. PRoot: Enables a Linux user-space environment without requiring root privileges.
4. Debian: Provides the Linux distribution, package management, libraries, and system utilities.
5. Graphical Environment: Termux:X11 and the desktop environment provide graphical interaction.

These components work together to provide a Linux computing experience within Android.

Important: Linux Toulfih does not replace the Android operating system or install an independent Linux kernel. It operates as a Linux user-space environment on top of Android.
### 1.5 — Key Features

The project is intended to provide the following capabilities:

· Linux terminal environment.
· Desktop graphical interface.
· Linux package and application management.
· Programming and development tools.
· Networking and cybersecurity utilities.
· Custom system commands and project-specific configurations.

Feature availability depends on the device hardware, software compatibility, and project version.

### 1.6 — Target Audience

Linux Toulfih is intended for Android users interested in exploring Linux computing.

Potential users include:

· Linux beginners and enthusiasts.
· Software developers.
· Computer science students.
· Cybersecurity learners and professionals.
· Technical researchers and experimenters.
· Users who need selected desktop computing capabilities on mobile devices.

### 1.7 — Project Limitations

Linux Toulfih operates within the limitations of the Android platform.

Users should be aware of the following:

· Hardware resources are limited by the mobile device.
· Some desktop applications may not support ARM64 architecture.
· Graphical performance depends on the device and rendering configuration.
· PRoot does not provide a fully independent Linux kernel.
· Certain applications requiring direct kernel access, hardware drivers, or privileged operations may not function.
· Compatibility varies between applications and Android versions.

### 1.8 — Documentation Roadmap

This documentation is organized into independent technical layers.

Each layer covers a specific aspect of Linux Toulfih, from installation and initial configuration to application management, graphical environments, and troubleshooting.

The objective is to provide a structured technical reference for users at different experience levels.



---

### 4.10 — Screen Recording and Video Playback

- `mpv` is pre-installed for video playback.
- Screen recording can be performed with:

```bash
/root/Videos/rec.sh
```

- To stop recording, press `q` in the terminal.
- To transfer recorded videos to the phone:

```bash
cp /root/Videos/record-*.mp4 /sdcard/DCIM/Camera/
```

- If the video does not appear in the gallery, reboot the phone.
- Videos are encoded with `yuv420p` for compatibility with Android players.
- Full control over kernel memory parameters (such as `vm.swappiness`) is not possible inside PRoot.

---

### 4.11 — Memory, PRoot, and Android Limitations

- Full control over kernel memory parameters (such as `vm.swappiness`) is not possible inside PRoot due to Android SELinux restrictions.
- Memory efficiency depends on closing heavy applications and disabling unnecessary background services.
- On devices that support the Android Developer Option **"Disable child process restrictions"**, enabling it improves graphical session stability.
- Linux Toulfih currently supports ARM64 (aarch64) devices only.
