# Radbro Desktop Pet

<img src="sprites/green-open.png" width="210" alt="Green-haired Radbro #3710"> <img src="sprites/yellow-happy.png" width="210" alt="Yellow-haired Radbro #3704">

Green-haired **#3710** starts on your desktop. Right-click the pet and choose **Radbro → Yellow #3704** to switch. You can switch back from the same menu.

Each pet is a textured 3D model with nine skeletal animations. Click for a wave and hearts, or right-click **Animations** to wave, dance or cheer. Radbro walks on short trips, runs on longer ones, hangs when picked up and lands after a throw.

On Linux, drag and release gently to park Radbro on either monitor. This pauses wandering. Turn **Wander around** back on to return to the bottom. Flick and release to throw. On Windows and macOS, releasing the pet lets him fall. Right-click to change size, toggle wandering or always-on-top, take a nap, or quit.

## Run from source

On Linux or macOS, use Python 3.9–3.13 and a C compiler. Linux builds use the GPU when pkg-config finds OpenGL and EGL development files. A software renderer handles other systems. From the repository directory run

```sh
./build-model.sh
python3 -m venv .venv
.venv/bin/python -m pip install PySide6-Essentials==6.8.3
.venv/bin/python radbro_pet.py
```

On Wayland, run with XWayland available for window positioning. Automatic naps are disabled there, and some compositors ignore always-on-top.

If Hyprland draws a rectangle around the pet, add this window rule to your Hyprland Lua configuration and run `hyprctl reload`.

```lua
hl.window_rule({ match = { class = "^Radbro$" }, border_size = 0, rounding = 0, no_blur = true, no_shadow = true, no_dim = true, no_anim = true, opacity = "1.0 override 1.0 override 1.0 override" })
```

On x64 Windows, keep `RadbroPet.exe` and `model.dll` together after extracting the zip. To build from source, install LLVM with `clang` and `lld-link` on PATH and open PowerShell in the repository directory.

```powershell
powershell -ExecutionPolicy Bypass -File .\build.ps1
.\RadbroPet.exe
```

Edit `quotes.txt` to change what the pet says. Rebuild after editing if using the Windows executable. The pet checks this fork's GitHub releases for updates at startup and daily, retrying after an hour if unavailable.

## Credits

Forked from [Milady Desktop Pet by luwei9111](https://github.com/luwei9111/milady-desktop-pet). The Radbro models, animation data and portraits use the [Viral Public License](sprites/LICENSE). The macOS and Linux versions use Qt through [PySide6](https://doc.qt.io/qtforpython-6/) under the LGPL.
