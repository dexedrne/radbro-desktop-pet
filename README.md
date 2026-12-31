# Radbro Desktop Pet

<img src="sprites/green-open.png" width="210" alt="Green-haired Radbro #3710"> <img src="sprites/yellow-happy.png" width="210" alt="Yellow-haired Radbro #3704">

Green-haired **#3710** starts on your desktop. Right-click the pet and choose **Radbro → Yellow #3704** to switch. You can switch back from the same menu.

Click for a wave and hearts. Drag to pick him up, then release while moving to throw him. Right-click to change size, toggle wandering or always-on-top, take a nap, or quit.

## Run from source

On Linux or macOS, use Python 3.9–3.13 from the repository directory.

```sh
python3 -m venv .venv
.venv/bin/python -m pip install PySide6-Essentials==6.8.3
.venv/bin/python radbro_pet.py
```

On Wayland, run with XWayland available for window positioning. Automatic naps are disabled there, and some compositors ignore always-on-top.

If Hyprland draws a rectangle around the pet, add this window rule to your Hyprland Lua configuration and run `hyprctl reload`.

```lua
hl.window_rule({ match = { class = "^Radbro$" }, border_size = 0, rounding = 0, no_blur = true, no_shadow = true, no_dim = true, no_anim = true, opacity = "1.0 override 1.0 override 1.0 override" })
```

On 64-bit Windows, open PowerShell in the repository directory.

```powershell
powershell -ExecutionPolicy Bypass -File .\build.ps1
.\RadbroPet.exe
```

Edit `quotes.txt` to change what the pet says. Rebuild after editing if using the Windows executable. The pet checks this fork's GitHub releases for updates at startup and daily, retrying after an hour if unavailable.

## Credits

Forked from [Milady Desktop Pet by luwei9111](https://github.com/luwei9111/milady-desktop-pet). The Radbro portraits and expression frames use the [Viral Public License](sprites/LICENSE). The macOS and Linux versions use Qt through [PySide6](https://doc.qt.io/qtforpython-6/) under the LGPL.
