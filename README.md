# Linux Toulfih

![Linux Toulfih Desktop](https://raw.githubusercontent.com/Toulfih-dev/Linux-Toulfih/main/desktop.jpg)

---

## Layer 01 — Introduction

### A Linux Environment Designed for Android

#### 1.1 — Project Overview

Linux Toulfih is a Linux-based computing environment specifically designed to operate on Android devices.

The project aims to provide Android users with access to a Linux user-space environment, desktop applications, development tools, and cybersecurity utilities through a mobile device.

Rather than requiring a traditional desktop computer, Linux Toulfih uses Android as its host platform and provides a Linux environment through a compatible execution layer.

The project is designed to make Linux computing more accessible, portable, and practical on mobile hardware.

#### 1.2 — Project Vision

The primary vision of Linux Toulfih is to expand the capabilities of Android devices by introducing a flexible Linux computing environment.

The project focuses on the following objectives:

- Bringing desktop-oriented Linux applications to mobile devices.
- Providing an environment for software development and programming.
- Supporting technical learning and experimentation.
- Providing access to cybersecurity and networking tools.
- Improving the usability of Linux environments on mobile hardware.
- Reducing dependence on traditional desktop computers for selected computing tasks.

#### 1.3 — Core Philosophy

Linux Toulfih is developed around four fundamental principles:

- **Accessibility:** Making Linux computing accessible to Android users.
- **Portability:** Providing a computing environment that can operate directly on supported mobile devices.
- **Efficiency:** Considering the limited memory, processing power, and thermal capabilities of mobile hardware.
- **Extensibility:** Allowing users to install applications, configure their environment, and expand its capabilities.

#### 1.4 — Technical Architecture

Linux Toulfih operates through multiple software layers.

The general architecture consists of:

1. **Android Host:** The underlying Android operating system.
2. **Termux:** Provides the terminal interface and Android-compatible execution environment.
3. **PRoot:** Enables a Linux user-space environment without requiring root privileges.
4. **Debian:** Provides the Linux distribution, package management, libraries, and system utilities.
5. **Graphical Environment:** Termux:X11 and the desktop environment provide graphical interaction.

These components work together to provide a Linux computing experience within Android.

> **Important:** Linux Toulfih does not replace the Android operating system or install an independent Linux kernel. It operates as a Linux user-space environment on top of Android.

#### 1.5 — Key Features

The project is intended to provide the following capabilities:

- Linux terminal environment.
- Desktop graphical interface.
- Linux package and application management.
- Programming and development tools.
- Networking and cybersecurity utilities.
- Custom system commands and project-specific configurations.

Feature availability depends on the device hardware, software compatibility, and project version.

#### 1.6 — Target Audience

Linux Toulfih is intended for Android users interested in exploring Linux computing.

Potential users include:

- Linux beginners and enthusiasts.
- Software developers.
- Computer science students.
- Cybersecurity learners and professionals.
- Technical researchers and experimenters.
- Users who need selected desktop computing capabilities on mobile devices.

#### 1.7 — Project Limitations

Linux Toulfih operates within the limitations of the Android platform.

Users should be aware of the following:

- Hardware resources are limited by the mobile device.
- Some desktop applications may not support ARM64 architecture.
- Graphical performance depends on the device and rendering configuration.
- PRoot does not provide a fully independent Linux kernel.
- Certain applications requiring direct kernel access, hardware drivers, or privileged operations may not function.
- Compatibility varies between applications and Android versions.

#### 1.8 — Documentation Roadmap

This documentation is organized into independent technical layers.

Each layer covers a specific aspect of Linux Toulfih, from installation and initial configuration to application management, graphical environments, and troubleshooting.

The objective is to provide a structured technical reference for users at different experience levels.

---

**Linux Toulfih — Designed for Linux Computing on Android.**

---


## Layer 02 — Installation & Deployment

### Linux Toulfih Installation Guide

This section describes the prerequisites and installation procedure for deploying Linux Toulfih on an Android device.

The installation process uses Termux as the primary execution environment and does not require root access.

#### 2.1 — Prerequisites

Before installing Linux Toulfih, ensure that the following requirements are satisfied.

1. **Android Device** — A compatible Android device is required.
2. **CPU Architecture** — The device must support the ARM64 (aarch64) architecture.
3. **Termux** — Termux must be installed using the official GitHub Releases repository.
   - Official source: https://github.com/termux/termux-app/releases
4. **Termux:X11** — Termux:X11 is required to run the graphical desktop environment.
   - Install the Android application manually from F-Droid:
   - https://f-droid.org/en/packages/com.termux.x11/
   - Termux:X11 is a separate Android application and is not automatically installed by the Linux Toulfih installation script.
5. **Android Developer Options** — Enable Developer Options in Android settings.
   - Locate the following option: **"Disable child process restrictions"**
   - Enable this option by disabling child process restrictions.
   - The exact location of this setting may vary depending on the Android device and manufacturer.
6. **Internet Connection and Storage** — An active internet connection and sufficient available storage are required to download and deploy the Linux environment.


#### 2.2 — One-Command Installation

Linux Toulfih provides an automated installation script that simplifies the deployment process.

Open Termux and execute the following command:

```bash
curl -sL https://raw.githubusercontent.com/Toulfih-dev/Linux-Toulfih/main/install.sh | bash
```

The installation script automatically downloads and configures the Linux Toulfih environment.

> **Important:** Termux:X11 is not installed automatically by this script. It must be installed separately before launching the graphical environment.

For security, users are encouraged to review the installation script before executing it.

#### 2.3 — Terminal Environment

After completing the installation, users can enter the Linux Toulfih terminal environment by executing:

```bash
toulfih
```

The command launches the Linux environment and provides access to the Debian terminal.

A successful launch displays a prompt similar to:

```bash
root@localhost:~#
```

At this point, the user can interact with the Linux environment through the command-line interface.


#### 2.4 — Graphical Desktop Environment

Linux Toulfih also provides a graphical desktop experience through XFCE.

To launch the graphical environment, execute:

```bash
toulfih xfce
```

After the startup process begins, open the Termux:X11 Android application.

The XFCE desktop environment should then appear on the device display.

> **Note:** The graphical environment requires Termux:X11 to be installed and available.

#### 2.5 — Installation Completion

After completing the installation and launching the desired environment, Linux Toulfih is ready for use.

Users can choose between two operating modes:

- **Terminal Mode:** A command-line Linux environment.
- **Graphical Mode:** An XFCE desktop environment displayed through Termux:X11.

The next documentation layer presents practical application testing and validation, demonstrating the compatibility of selected Linux desktop applications within Linux Toulfih.


## Layer 03 — Application Testing & Validation

#### 3.1 — Introduction

This section documents practical application compatibility tests performed within the Linux Toulfih environment.

The objective is to demonstrate the ability of Linux Toulfih to install and execute selected desktop applications originally designed for Linux desktop systems.

The tests focus on application installation, execution, graphical interface functionality, and practical usability.

The applications documented in this section include:

- Burp Suite Community Edition
- Visual Studio Code

All application screenshots included in this section must represent actual tests performed within Linux Toulfih.

#### 3.2 — Testing Environment

The documented application tests were performed using the following environment:

| Component | Configuration |
|-----------|---------------|
| Host OS | Android |
| CPU Architecture | ARM64 |
| Linux Distribution | Debian 13 |
| Execution Layer | PRoot |
| Terminal Environment | Termux |
| Graphical Server | Termux:X11 |
| Desktop Environment | XFCE |

Application compatibility may vary depending on device hardware, available memory, and software dependencies.


#### 3.3 — Visual Studio Code

**Application Overview**

Visual Studio Code is a source-code editor developed by Microsoft.

It provides programming and development capabilities through an extensible interface, integrated terminal, debugging tools, and extensions.

**Installation**

Download the ARM64 Debian package directly from the official Microsoft distribution server:

```bash
wget -O code-arm64.deb https://update.code.visualstudio.com/latest/linux-deb-arm64/stable
```

Verify the package architecture:

```bash
dpkg-deb -f code-arm64.deb Architecture
```

Install the downloaded package:

```bash
apt install ./code-arm64.deb
```

**Launching the Application**

Because Linux Toulfih runs through PRoot and the application is launched from a root environment, additional Chromium runtime arguments are required.

Execute:

```bash
code --no-sandbox --user-data-dir=/tmp/vscode-data
```

To open a specific project directory:

```bash
code .
```

**Test Result**

The application was successfully launched within the Linux Toulfih graphical environment.

![Visual Studio Code running inside Linux Toulfih](https://raw.githubusercontent.com/Toulfih-dev/Linux-Toulfih/main/vscode.jpg)


#### 3.4 — Burp Suite Community Edition

**Application Overview**

Burp Suite is a web application security testing platform developed by PortSwigger.

It provides tools for inspecting, intercepting, and analyzing HTTP and HTTPS traffic.

**Installation**

Download the Linux ARM64 installer from the official PortSwigger website:

https://portswigger.net/burp/communitydownload

Select the Linux ARM64 installer.

After downloading the installer, navigate to its directory and grant execution permissions:

```bash
chmod +x burpsuite_linux_arm64_v2026_12_4.sh
```

Execute the installer:

```bash
./burpsuite_linux_arm64_v2026_12_4.sh
```

Follow the installation instructions.

**Launching and Configuration**

After installation, launch Burp Suite from the graphical environment.

For its embedded browser, enable the following option when required:

**Allow Burp's browser to run without a sandbox**

This configuration is relevant to environments where the browser sandbox cannot operate normally, including certain PRoot configurations.

**Test Result**

Burp Suite Community Edition was successfully launched within Linux Toulfih.

The embedded browser and HTTP traffic interception functionality were tested.

![Burp Suite running inside Linux Toulfih](https://raw.githubusercontent.com/Toulfih-dev/Linux-Toulfih/main/burpsuite.jpg)


#### 3.5 — Application Testing Results

The following table summarizes the documented tests.

| Application | Installation | Execution |
|-------------|--------------|-----------|
| Visual Studio Code | Successful | Successful |
| Burp Suite Community Edition | Successful | Successful |

These results demonstrate that selected ARM64 Linux desktop applications can operate within the Linux Toulfih environment.

The results do not imply universal compatibility with every Linux application.

#### 3.6 — Conclusion

The tests presented in this section demonstrate the practical capabilities of Linux Toulfih beyond basic terminal operations.

By supporting selected desktop development and cybersecurity applications, Linux Toulfih provides Android users with access to additional Linux-based computing capabilities.

Further application tests may be added as compatibility is evaluated and verified.


## Layer 04 — Known Issues, Limitations & Troubleshooting

#### 4.1 — Introduction

Linux Toulfih is an evolving Linux distribution designed to provide a desktop Linux environment on Android devices. Despite its progress and successful application testing, the project still faces several technical challenges related to memory management, system resources, package dependencies, and hardware compatibility.

This section documents the main challenges encountered during development, explains their current status, and outlines areas where further engineering work is required.

#### 4.2 — Memory Consumption and Resource Management

Memory management has been one of the most difficult challenges throughout the development of Linux Toulfih.

Running a complete Linux desktop environment alongside Android services places considerable pressure on the device's available RAM. During development, excessive memory consumption caused instability and made the graphical environment difficult to use.

This issue was particularly challenging during testing and required considerable investigation. It was one of the most frustrating obstacles encountered during the project.

Although changing a setting in Android Developer Options resolved the previously observed graphical session crashes, memory efficiency remains an important area for improvement.

The objective is not simply to make the system launch successfully, but to achieve stable and efficient operation across a wider range of Android devices.

![Resource usage inside Linux Toulfih](https://raw.githubusercontent.com/Toulfih-dev/Linux-Toulfih/main/resources.jpg)

#### 4.3 — Graphical Session Stability

An earlier issue involved unexpected termination of the XFCE graphical session.

After investigating the problem, changing a setting in Android Developer Options related to child process restrictions resolved the observed session crashes in the tested environment.

This represents an important improvement in the project's stability. However, device-specific Android process-management behavior may still affect the experience on other devices.

#### 4.4 — Package Dependencies and Distribution Size

Linux Toulfih is relatively resource-intensive for a mobile environment, and its installed package set contributes to its overall storage requirements.

Reducing the number of installed packages or removing dependencies indiscriminately is not considered an acceptable solution.

A package that appears unnecessary to the base system may be required by an application installed later by the user. If that dependency is missing, the application may fail to start or request additional packages before it can operate correctly.

Therefore, the project must maintain a balance between:

- Installation size and storage consumption.
- Availability of essential system libraries and dependencies.
- Compatibility with applications users may install.
- Runtime memory consumption and overall performance.

The goal is to identify a deeper solution through dependency optimization, resource management, and architectural improvements rather than simply removing packages.

#### 4.5 — Architecture Compatibility

Currently, Linux Toulfih supports ARM64 (aarch64) devices.

32-bit ARM devices are not supported at this stage. Support for 32-bit architecture is planned for a future development phase.

Expanding architecture compatibility will require additional testing and adjustments to package availability, installation procedures, and application compatibility.

#### 4.6 — PRoot and Android Environment Limitations

Linux Toulfih operates in a PRoot-based userspace environment rather than running as an independent Linux operating system.

Consequently, certain capabilities are limited by Android and the underlying host kernel. Hardware access, kernel-level operations, and some system services may not behave as they would on a conventional Linux installation.

Some desktop environment warnings are also expected because services commonly available on a standard Linux system may not be present in the PRoot environment.

#### 4.7 — Development Challenges and Community Contribution

Improving Linux Toulfih requires more than reducing its package count. The project needs a sustainable approach to memory optimization, dependency management, and compatibility.

Contributions from developers with experience in Linux distributions, Debian packaging, ARM64 systems, memory optimization, and PRoot environments would be valuable.

Developers interested in helping improve the project's architecture, reduce resource consumption, or investigate a more fundamental solution to its memory challenges are welcome to contribute.

#### 4.8 — Current Development Priorities

The following areas remain important development priorities:

1. Investigating the root causes of high memory consumption.
2. Improving RAM efficiency without compromising application compatibility.
3. Balancing package availability against installation size.
4. Expanding support to 32-bit ARM devices.
5. Improving stability across different Android devices.
6. Optimizing the graphical desktop environment for mobile hardware.

#### 4.9 — Conclusion

Linux Toulfih has progressed from an experimental mobile Linux environment into a project capable of running a graphical desktop and selected desktop applications on Android.

However, memory efficiency and resource optimization remain significant engineering challenges.

The project's direction is to pursue fundamental technical improvements rather than superficial reductions in functionality. Achieving an effective balance between storage requirements, package completeness, memory consumption, and application compatibility is essential to making Linux Toulfih more practical for a wider range of devices.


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

### 4.11 — Memory, PRoot, and Android Limitations

- Full control over kernel memory parameters (such as `vm.swappiness`) is not possible inside PRoot due to Android SELinux restrictions.
- Memory efficiency depends on closing heavy applications and disabling unnecessary background services.
- On devices that support the Android Developer Option **"Disable child process restrictions"**, enabling it improves graphical session stability.
- Linux Toulfih currently supports ARM64 (aarch64) devices only.

## License

MIT
