# CSBrower

A lightweight, cross-platform web browser built with **C# (.NET 10)** and **Qt 5.15 (QML / QtWebEngine)**.

## Prerequisites

### Linux & BSD
To run or build this software on Linux or BSD, you need to install **Qt 5.15** (with QML and WebEngine modules):

* **Ubuntu / Debian:**
  ```bash
  sudo apt install qtbase5-dev qtdeclarative5-dev qtwebengine5-dev qml-module-qtquick-controls2 qml-module-qtquick-layouts qml-module-qtwebengine
  ```

* **Arch Linux:**
  ```bash
  sudo pacman -S qt5-base qt5-declarative qt5-webengine qt5-quickcontrols2
  ```

* **FreeBSD:**
  ```bash
  sudo pkg install qt5-core qt5-declarative qt5-webengine qt5-quickcontrols2
  ```

* **Fedora / RHEL:**
  ```bash
  sudo dnf install qt5-qtbase-devel qt5-qtdeclarative-devel qt5-qtwebengine-devel qt5-qtquickcontrols2-devel
  ```

### Windows
If you are building from source on Windows, download **Qt 5.15.2** (`win64_msvc2019_64` with `qtwebengine`) and add its `bin` folder to your system `PATH` (pre-built `.exe` releases include the required libraries).

## Build & Run from Source

```bash
git clone https://github.com
cd CSBrower
dotnet run
```
