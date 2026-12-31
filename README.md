# Radbro Desktop Pet

A little 3D Radbro who runs across your desktop, waves when you click him, and occasionally breaks into a dance.

![All eight animated Radbros, from green-haired #3710 to violet-haired #4764](docs/crew.gif)

**Green #3710** greets you with “gm bro” at launch. Right-click him and open **Radbro** to pick another character. You can switch at any time without restarting.

| Character | Character |
| --- | --- |
| Green #3710 | Yellow #3704 |
| Trucker Cap #96 | Nobody #652 |
| Straw Hat #667 | Cowboy #723 |
| Ghost #2564 | Violet #4764 |

[Prices and watchlists](#prices-and-watchlists) · [Windows setup](#windows-x64) · [Linux and macOS setup](#linux-and-macos) · [Hyprland tips](#wayland-and-hyprland) · [Release notes](RELEASE_NOTES.md)

## Play with Radbro

| What you want | What to do |
| --- | --- |
| Say hi | Click him for a wave, a reply, and six hearts. |
| Pick him up | Hold the left mouse button and drag across the shared edge between monitors. Pause briefly before releasing to avoid a throw. |
| Throw him | Flick and release. He falls, bounces, and lands. |
| Park him on Linux | Drag to a spot on either monitor, pause, then release. This turns off wandering. |
| Let him roam again | Right-click → **Wander around**. He walks short distances and runs longer ones. |
| Pick a move | Right-click → **Animations** → **Wave**, **Dance**, or **Cheer**. |
| Resize him | Right-click → **Size** → **Small**, **Medium**, or **Large**. |
| Put him to sleep | Right-click → **Take a nap**. Click him to wake him up. |
| Change window behavior | Right-click → **Always on top**. |
| Close the app | Right-click → **Bye (quit)**. |

On Windows and macOS, letting go drops Radbro to the bottom of the monitor under your pointer. On Linux, a gentle release leaves him where you put him.

## Prices and watchlists

Right-click the pet and open **Crypto**. Choose **BTC price**, **ETH price**, or **SOL price** for a USD quote now.

- **Frequency** sets the time between bubbles. Choose 1, 5, 15, 30, or 60 minutes, or **Only when asked**. The default is 15 minutes. Each bubble covers one item, rotating through the three coins and your saved watches.
- **Track wallet** accepts a public Ethereum, Solana, or Bitcoin mainnet address. The pet reports its native ETH, SOL, or confirmed BTC balance. Token holdings and total portfolio value are excluded.
- **Track token** accepts an Ethereum contract or Solana mint address. The pet shows the USD price from the matching DEX Screener pool with the most reported liquidity.
- **Watching** lists saved addresses in abbreviated form. Select one to **Check now** or **Remove** it. A new address is saved after its first successful lookup.

Settings are local to each pet and computer. Prices and balances can appear on your screen. Choose **Only when asked** to stop automatic lookups. Never enter a private key or recovery phrase.

[Coinbase](https://docs.cdp.coinbase.com/coinbase-app/track-apis/prices) supplies spot prices. Lookups send the public address to the relevant provider, [PublicNode](https://ethereum-rpc.publicnode.com/) for Ethereum, [Solana RPC](https://solana.com/docs/rpc/http/getbalance) for Solana, [Blockstream](https://github.com/Blockstream/esplora/blob/master/API.md) for Bitcoin, or [DEX Screener](https://docs.dexscreener.com/api/reference) for tokens. The pets never connect to a wallet or sign transactions.

## Run from source

[Download the source ZIP](https://github.com/dexedrne/radbro-desktop-pet/archive/refs/heads/main.zip) and extract it, or clone the repository with Git.

```sh
git clone https://github.com/dexedrne/radbro-desktop-pet.git
cd radbro-desktop-pet
```

Run the commands below from the folder containing `model.c`. The [installer](install.sh) needs packaged files from [GitHub Releases](https://github.com/dexedrne/radbro-desktop-pet/releases). If there are no downloads there, use the source instructions below.

### Windows x64

Install LLVM and make sure `clang` and `lld-link` are on your PATH. The build also uses the .NET Framework C# compiler. Open PowerShell in the project folder.

```powershell
powershell -ExecutionPolicy Bypass -File .\build.ps1
.\RadbroPet.exe
```

Keep **RadbroPet.exe** and **model.dll** in the same folder. After the first build, double-click the executable to launch him again.

### Linux and macOS

Use Python 3.9–3.13 and a C compiler. On Linux, the build enables GPU rendering when `pkg-config` finds the OpenGL and EGL development files. Otherwise it builds the software renderer. On macOS, the build uses the Xcode command line tools.

```sh
./build-model.sh
python3 -m venv .venv
.venv/bin/python -m pip install PySide6-Essentials==6.8.3
.venv/bin/python radbro_pet.py
```

To launch again, run only the last command. If you see an error about a missing `model.so`, rerun `./build-model.sh` from the project folder.

### Wayland and Hyprland

Radbro uses XWayland for window positioning. Automatic naps are disabled on Wayland, and some compositors ignore **Always on top**. You can still start a nap from the menu.

<details>
<summary>Remove the box, shadow, or blur around Radbro on Hyprland</summary>

Add this rule to your Hyprland Lua configuration. It applies only to the Radbro window.

```lua
hl.window_rule({
    match = { class = "^Radbro$", title = "^Radbro$" },
    no_focus = true,
    border_size = 0,
    rounding = 0,
    no_blur = true,
    no_shadow = true,
    no_dim = true,
    no_anim = true,
    opacity = "1.0 override 1.0 override 1.0 override"
})
```

Run `hyprctl reload` to apply it.

</details>

## Make him yours

Right-click the pet and choose **Phrases & behavior**. Edit **Idle**, **Click**, **Landing**, **Startup**, or **Wake**. Enter one phrase per line, up to 60 characters. Turn a category off to keep its lines for later. A blank list stays silent.

Toggle **Hearts**, **Auto dances**, or **Auto naps** independently. You can still start an animation or take a nap from the menu. Choose **Save** to apply changes immediately. **Restore defaults** resets the whole panel once you save. Each app stores its own preferences on this computer.

To silence scheduled price and wallet updates, choose **Crypto → Frequency → Only when asked**. For a custom build, [quotes.txt](quotes.txt) supplies the default idle lines.

All eight characters use [rigged 3D models](models/README.md) with nine animations each. The [renderer](model.c) blends between poses as Radbro moves. The [Windows app](RadbroPet.cs) and [Linux and macOS app](radbro_pet.py) share the same models.

## Updates and credits

Radbro checks this fork’s GitHub releases at startup and once a day, retrying after an hour if the check fails. **Get the update** opens the release page in your browser.

Forked from [Milady Desktop Pet by luwei9111](https://github.com/luwei9111/milady-desktop-pet). The Radbro models, animations, and artwork use the [Viral Public License](sprites/LICENSE). Linux and macOS use Qt through [PySide6](https://doc.qt.io/qtforpython-6/) under the LGPL.
