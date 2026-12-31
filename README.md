# Milady Desktop Pet

A little Milady who lives on your desktop.

<img src="sprites/open.png" width="220" alt="Milady wearing a red fez">

## Download

- **Windows:** [MiladyPet.exe](https://github.com/luwei9111/milady-desktop-pet/raw/main/MiladyPet.exe)
- **Mac (macOS 12 or newer, Apple chip or Intel):** [MiladyPet-mac.zip](https://github.com/luwei9111/milady-desktop-pet/releases/latest/download/MiladyPet-mac.zip)
- **Linux (64-bit Intel/AMD):** [MiladyPet-linux-x64.tar.gz](https://github.com/luwei9111/milady-desktop-pet/releases/latest/download/MiladyPet-linux-x64.tar.gz)

### Quick install for Mac and Linux

Paste this into Terminal:

```sh
curl -fsSL https://raw.githubusercontent.com/luwei9111/milady-desktop-pet/main/install.sh | sh
```

It downloads the right version, checks that the file is intact, adds her to Applications (Mac) or your app menu (Linux), and starts her. No password needed. Installing this way skips the Mac warning about unsigned apps, so [read the script](install.sh) first if you'd like to see what it does.

To remove her:

```sh
curl -fsSL https://raw.githubusercontent.com/luwei9111/milady-desktop-pet/main/install.sh | sh -s -- --uninstall
```

### If your computer warns you

The apps aren't code-signed, so you may see a warning the first time you open a normal download.

- **Windows:** choose **More info**, then **Run anyway**.
- **Mac:** go to **System Settings > Privacy & Security** and choose **Open Anyway**.
- **Linux:** needs Ubuntu 22.04 or something equally recent. Extract the file and run `./MiladyPet`.

## What she does

- Breathes, blinks, wanders around and says things, many of them inspired by the [Remilia Wiki](https://wiki.remilia.org/Main_Page)
- **Click** her for hearts
- **Drag** her to pick her up, and let go to throw her
- **Right-click** for size, wandering, naps, always-on-top and quit
- Falls asleep when you've been away for 3 minutes (except on Linux with Wayland)
- Tells you when a new version is out (from version 1.3.0). Right-click her and choose **Get the update**

She checks GitHub for the newest version number when she starts and once a day after that. She connects to nothing else and keeps no data about you.

## Build it yourself

**Windows** (uses the C# compiler that comes with 64-bit Windows):

```powershell
powershell -ExecutionPolicy Bypass -File .\build.ps1
```

**Mac and Linux** (Python 3.9 to 3.13):

```sh
python3 -m venv venv
venv/bin/pip install PySide6-Essentials==6.8.3
venv/bin/python milady_pet.py
```

What she says on her own is in `quotes.txt`, one line each. Her faces are in `sprites/`.

The Mac and Linux versions use Qt through [PySide6](https://doc.qt.io/qtforpython-6/), under the LGPL.
