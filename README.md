# 🦍 TAGS

**Original gorilla-style VR fan game for Meta Quest 3 / 3S.**
Hand-push locomotion, 13 zones, bots, gamemodes, shop, pets, hand tracking, and the dark **ARKSIS MENU** with 1,392 working items.

> ⚠️ Unofficial fan game. **Not affiliated with Gorilla Tag or Another Axiom.** Original code, layout, and content.

## ⬇️ Download

**Download website:** https://muse.ai/s/download-fan-game-xqxs7knq5xfox0w/j7ewRSu9uHJVGDc5IC8wKfrBx-cPGsTFEElE6EIxj7s

Open the site in your Quest browser (or scan its QR code with the headset) and install the APK there. No computer, no sideloading.

Current version: **v6.2.0** (soundboard: favorites/recent/filters, subfolders, volume + BASS EQ + pitch + loop, stop-all).

## 📸 Screenshots

| Forest spawn | ARKSIS MENU |
|---|---|
| ![Forest spawn](screenshots/forest-spawn.png) | ![ARKSIS MENU](screenshots/arksis-menu.png) |

| Dino Valley | Robot Factory |
|---|---|
| ![Dino Valley](screenshots/dino-valley.png) | ![Robot Factory](screenshots/robot-factory.png) |

![Arms reach](screenshots/arms-reach.png)

*In-build screenshots, not concept art.*

## ✨ Features

- **Movement** — gorilla hand-push locomotion, long arms, knuckle hands glued to controllers
- **Hand tracking** — put controllers down and your real hands drive movement. Right pinch = press, left pinch = menu, fist = grip. Pick controllers up and it switches back automatically
- **13 zones** — Forest Hub, City Rooftops, Crystal Cave, Banana Beach, Underwater Dome, Snow Mountain, Volcano, Haunted Carnival, Sky Ruins, Pirate Bay, Space Base, Dino Valley, Robot Factory
- **17 gamemodes** — Tag Rush, Infection, Paintbrawl, Coin Rush, Lava Floor, Treasure Hunt, Balloon Pop, Ghost Boss Fight, and more
- **ARKSIS MENU** — 1,392 selectable items: PLAYER / ROOM / FUN-GUNS / VISUAL / QUESTS / SHOP / SOUNDBOARD / SETTINGS
- **Ghost Monke** — you turn invisible, a clone of you stays visible, bots chase the clone
- **Shop + ARKSIS COINS** — 79 cosmetics, 32 pets, trails, auras, hand items. No real money
- **Custom soundboard** — only *your* sounds: put .mp3/.wav/.ogg in `Download/ArksisSounds` (subfolders OK, `slot01`…`slot60` too), then SOUNDBOARD → Rescan. Favorites ★, recent, filter by name prefix (`meme_airhorn.mp3`), master **Volume −24…+6dB**, **BASS −12…+12dB** low-shelf EQ, pitch, loop, STOP ALL, now-playing HUD. Friends hear it if they have the same filename, with your volume/bass/pitch/loop
- **Private multiplayer** — host/join with room codes or LAN discovery, voice chat, synced cosmetics and soundboard. Max 8 players, private rooms only
- **Performance modes** — SETTINGS → Performance: Low / Medium / High, plus an FPS counter

### Multiplayer notes

- Every friend needs the **same version** of the game
- Same Wi-Fi: use Find LAN Rooms or the host's room code
- Different houses (internet): the host must forward **UDP 7777** on their router and share their public IP / code only with trusted friends. Some connections (CGNAT) can't host
- There is no public server or relay

## 🛠️ Editing the project

- Engine: **Godot 4.8**
- Open **`project.godot`** in Godot
- Almost all game code is in **`scripts/main.gd`**
- Press **F5** to run on PC: WASD + mouse, **M** opens the menu

### ⚠️ Build warning — read before exporting an APK

A **raw Godot APK export will fail in the headset** with an OpenXR / "HMD was not detected" alert, because the export can leave out the OpenXR loader and vendor plugin.

A working Quest APK must contain, inside the final file:

- `libopenxr_loader.so`
- `libgodotopenxrvendors.so`
- `classes2.dex`
- hand-tracking manifest entries (`oculus.software.handtracking`, `com.oculus.permission.HAND_TRACKING`)

Verify the APK contents before installing or sharing a build. If the loader is missing, the game will not start in VR even though the export "succeeded".

Also back up the project folder before big edits.

## 📄 License

No license yet — all rights reserved by the author for now. A license may be added later; until then, please don't redistribute the code or assets as your own.

The bundled Godot OpenXR Vendors plugin under `addons/godotopenxrvendors/` keeps its own licenses (see the `LICENSE` files in that folder).
