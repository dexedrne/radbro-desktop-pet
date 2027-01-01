# Radbro Desktop Pet changes

## 2.7.1 · Green’s sleeves

Green #3710’s sleeves now follow his arms while the sides of his shirt stay against his torso during waves, dances, throws, and landings.

## 2.7.0 · Five new moves

Right-click **Animations** for Hype Shuffle, Dab Freeze, Arm Roll, Moon Glide, and Victory Hop. Kick Rush has been removed. Music mode now cycles through ten routines before repeating.

Rebuild the native renderer with the app. On Windows, keep the matching `model.dll` beside the executable.

## 2.6.0 · Six new dances

Pick Hoedown, Robot, Disco Point, Barn Spin, Kick Rush or Side Swing under **Animations**. The original routine is still there as **Classic Dance**. Music mode shuffles through every new routine before repeating one. Grabs, waves and naps still take priority.

Rebuild the renderer alongside the app. Keep `dances.h` next to `model.c` when building.

## 2.5.0 · Ragdoll throws

Shake him, fling him off the floor or bank a shot off the ceiling. His arms and legs swing with the impact as he tumbles and bounces. Grab him midair for another throw, or pause before releasing for a gentle drop.

Rebuild the native renderer with this update. On Windows, keep the matching `model.dll` beside the executable.

## 2.4.0 · Dance to music

The pet dances in place during playback, even with wandering turned off. Open **Phrases & behavior** to toggle **Dance to music** independently of random dances. This uses local playback status or output levels and never opens the microphone.

## 2.3.1 · Across monitors

Drag Radbro between monitors, including screens above or to the left of your main display. Pause before letting go to drop him on the destination screen. A sideways fling can carry him across a shared edge.

## 2.3.0

Right-click **Phrases & behavior** to customize idle, click, landing, startup, and wake lines. Switch each group, hearts, automatic dances, and automatic naps on or off. Save changes locally or restore the defaults.

The pet leaves keyboard focus with the app underneath so you can keep copying and pasting. On Hyprland, use the updated window rule in the README to keep the settings dialogs focusable.

## 2.2.0

Right-click **Crypto** to see the BTC, ETH, or SOL price in USD. Set **Frequency** to 1, 5, 15, 30, or 60 minutes or **Only when asked**. Automatic updates rotate through one item per bubble.

Track a public wallet balance on Ethereum, Solana, or Bitcoin, or a token price on Ethereum or Solana. Each pet saves its watchlist locally. Public addresses go to the relevant data provider, and balances may appear on screen. Never enter a private key or seed phrase.

## 2.1.0

Six new Radbros join Green #3710 and Yellow #3704. Right-click **Radbro** to switch to Trucker Cap #96, Nobody #652, Straw Hat #667, Cowboy #723, Ghost #2564, or Violet #4764. Each character has all nine 3D animations.

![The eight Radbros](https://raw.githubusercontent.com/dexedrne/radbro-desktop-pet/main/docs/crew.gif)

### Running a packaged build

| Platform | How to launch |
| --- | --- |
| Windows x64 | Extract the entire ZIP. Run `RadbroPet.exe` with `model.dll` beside it. |
| Linux x64 | Extract the archive and run `./RadbroPet`. Wayland desktops need XWayland. |
| macOS | Extract the ZIP and open `RadbroPet.app`. |

The apps are unsigned. See the [README](https://github.com/dexedrne/radbro-desktop-pet#run-from-source) for source builds and Hyprland window settings.
