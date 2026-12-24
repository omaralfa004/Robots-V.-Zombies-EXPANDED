# Robots vs Zombies: Expanded

<p align="center">
  <img src="docs/media/title_screen.png" alt="Robots vs Zombies: Expanded Title Screen" width="760">
</p>

<p align="center">
  <a href="https://robots-vs-zombies-expanded.vercel.app">
    <img src="https://img.shields.io/badge/PLAY%20IN%20BROWSER-Instant%20Web%20Version-2ea44f?style=for-the-badge&logo=vercel" alt="Play in Browser on Vercel">
  </a>
  &nbsp;
  <a href="https://github.com/omaralfa004/Robots-V.-Zombies-EXPANDED/releases/latest">
    <img src="https://img.shields.io/badge/DOWNLOAD%20DESKTOP-Windows%20%7C%20macOS%20%7C%20Linux-e05d44?style=for-the-badge&logo=github" alt="Download Desktop App">
  </a>
</p>

### Play Instantly — No Setup Needed
- **Play right now in your browser (fastest, zero OS warnings):** **[https://robots-vs-zombies-expanded.vercel.app](https://robots-vs-zombies-expanded.vercel.app)**
- **Install as a zero-warning desktop app (PWA):** Open the browser link above and click **Install App** (Chrome/Edge) or **Share → Add to Dock** (Safari on macOS) to get a standalone app window with the Red Blade Soldier icon and offline play — no Gatekeeper or SmartScreen popups.
- **Download the standalone native desktop app:** **[Latest GitHub Releases](https://github.com/omaralfa004/Robots-V.-Zombies-EXPANDED/releases/latest)** (`.exe` for Windows, `.dmg` for macOS Apple Silicon or Intel, `.AppImage`/`.deb` for Linux)

> [!IMPORTANT]
> **macOS First-Launch Command (Required for Unsigned Indie App):**
> After dragging **Robots vs Zombies Expanded** into Applications, run this command **once** in Terminal so macOS Gatekeeper lets the downloaded app open cleanly:
> ```bash
> xattr -dr com.apple.quarantine "/Applications/Robots vs Zombies Expanded.app"
> ```
> *(Or open **System Settings → Privacy & Security → Open Anyway** after your first launch attempt. On Windows, click **More info → Run anyway** if SmartScreen prompts.)*

An expanded, standalone desktop & browser edition of the classic Flash lane-defense strategy game ***Robots vs Zombies*** — featuring a brand-new **Campaign 2: Winter City (Levels 9–12)**, **6 new robot units**, an **Experimental Arms Factory**, **Turbo Mines & Mine Surge**, **modular Soviet winter zombies**, **3 custom multi-phase bosses**, rebalanced waves & economy, and an in-game **Original Game** toggle that restores 1-to-1 vanilla Campaign 1 stats.

---

## Gameplay Showcase

### Full Pixel-Art Sprite Overhaul (Before & After)
Every original robot, vehicle, zombie, and boss has been rebuilt with crisp custom pixel-art sprite sheets — complete with **Tier 2 crimson zombie variants** and **Purple & Red elite squad skins**.

<p align="center">
  <img src="docs/media/sprite_before_after.png" alt="Sprite Overhaul: Original vs Expanded" width="760">
</p>

### Campaign 2: Winter City
Fight across a snowed-in Soviet industrial highway with custom snow-covered base buildings, modular winter zombie outfits & headgear, Tier 2 surges, and dive-bombing aerial threats.

<p align="center">
  <img src="docs/media/battle_winter_city.png" alt="Campaign 2: Winter City Battle" width="760">
</p>

### C2-3 Boss — The Zombie General & USSR Support
At `<10%` enemy base HP in **C2-3 (Level 11)**, the bloodied, one-armed **Zombie General** storms the highway wielding a **KS-23 shotgun** single-handed — blasting frontline robots at close range and firing sky-shots every 20 seconds to summon squads of armed **USSR Support** infantry.

<p align="center">
  <img src="docs/media/boss_zombie_general.png" alt="C2-3 Boss: Zombie General and USSR Support" width="760">
</p>

### C2-4 Finale — The Siberian Monstrosity
The Campaign 2 climax in **C2-4 (Level 12)** unleashes the **Siberian Monstrosity** (`3,000 HP`: `2,000` cyan armor + `1,000` red HP) — a towering mutated titan delivering heavy cleaving ground smashes while calling in relentless SOS reinforcements.

<p align="center">
  <img src="docs/media/boss_siberian_monstrosity.png" alt="C2-4 Boss: Siberian Monstrosity" width="760">
</p>

---

## Expanded Robot Arsenal

Six new specialized units join the original roster alongside the **Experimental Arms Factory** (`$1,000` — *"Unlocks Suicide Bomber, Super Charger, Assassin and Mobile Fortress"*), **Turbo Mines** (*"Produces $75 per yield (+$25 bonus)"*), and the **Mine Surge** skill (`65 XP` — *"Every mine pays double for its next 2 payouts"*).

<p align="center">
  <img src="docs/media/roster_new_troops.png" alt="Expanded Robot Arsenal Showcase" width="100%">
</p>

### Dramatic Unit Breakdown — Allied Forces

| Unit | Cost / Pop | Core Stats | In-Game Intel (`Language.as`) | Battlefield Role |
| :--- | :---: | :---: | :--- | :--- |
| **Suicide Bomber** | `$200` / `1` | `45 HP` • `SPD 2.5` | *"Runs at Blade Soldier speed. Explodes like a Missile Attack bomb when hit"* | High-speed breach breaker. Sprints into dense Winter Tier 2 clumps and detonates on contact to erase clustered pushes. |
| **Super Charger** | `$450` / `1` | `15 HP` • `RNG 150` | *"On arrival, every robot attacks 2x faster for 3.5 seconds"* | Force-multiplier overdrive. Drops onto the field and doubles the fire rate of your entire army for a devastating 3.5s burn window against bosses. |
| **Assassin** | `$100` / `1` | `45 HP` • `SPD 6.0` | *"Mark zombies (4 pts; heavies alone). Hunts them, then kneels as decoy"* | Precision executioner. Ignores aggro while blitzing player-marked priority targets (Brutes, fliers, specialists), then kneels to draw fire. |
| **Mobile Fortress** | `$500` / `6` | `120 HP` • `RNG 170` | *"Deploys a drone barrier and fires twin guns. Needs Experimental Factory"* | Rolling citadel. Anchors the highway with twin deployable shield drones and sustained dual-cannon suppression. |
| **Axe Vanguard** | `$325` / `3` | `70 HP` • `DMG 8` | *"Heavy melee vanguard that cleaves zombies. Needs Heavy Arms Factory"* | Frontline executioner. Replaces fragile shields with heavy armor and wide melee cleaves that shred swarms in close quarters. |
| **Vehicle Platoon** | `$350` / `5` | `55 HP` • `RNG 125` | *"Armored truck that deploys 3 troops on death. Needs War Chariot Factory"* | Armored shock transport. Dual-weapon assault truck that spills 3 combat troops onto the road the moment its hull breaks. |

---

## Winter City Undead & Bosses

Campaign 2 introduces a dynamically assembled **Modular Winter Horde** (weathered greatcoats, pelts, ushankas, officer caps, and fast crimson **Tier 2** variants), explosive **Dive Bomber** fliers, and three bespoke end-stage bosses.

<p align="center">
  <img src="docs/media/roster_new_zombies.png" alt="Winter City Undead and Bosses Showcase" width="100%">
</p>

### Dramatic Unit Breakdown — Enemy Forces

| Threat | Stage | Core Stats | Combat Breakdown |
| :--- | :---: | :---: | :--- |
| **Winter Modular Horde** | C2-1 – C2-4 | `Z1 14` • `Z2 22` • `Z3 65` • `Z4 260 HP` | Dynamically layered Soviet winter outfits, fur pelts, and headgear — escalating into crimson **Tier 2** surges on timed per-minute schedules and counter-attacks. |
| **Dive Bomber** (`Zombie_7`) | C2-1 – C2-4 | `35 HP` • `SPD 0.85` • `Dive 95px` | Swoops down from the air onto ground squads and rolls a 1-in-3 chance to trigger an explosive AoE detonation (`20 dmg` blast radius). |
| **Winter Brute Boss** (`Zombie_9`) | C2-1 (`L9`) | `1,000 HP` • `2.0x` • `1 XP/dmg` | Decapitated cleaver juggernaut guarding the Winter City approach with heavy double-hit swings (`14.4` base damage) and no shield bar. |
| **Zombie General** (`Zombie_10`) | C2-3 (`L11`) | `1,500 HP` • `No Shield` • `RNG 40` • `1 XP/dmg` | Bloodied, one-armed Soviet commander gripping a **KS-23 shotgun** single-handed (`18` base dmg, `2` shake). Fires a sky-shot 4s after arrival and every 20s thereafter to call in **3× USSR Support**. |
| **USSR Support** (`Zombie_11`) | C2-3 Summon | `45 HP` • `SPD 0.75` • `RNG 40` • `3 XP` | Bloodied zombified Soviet infantry armed with short-range KS-23 shotguns (`4` base dmg). Features a custom explosive dismemberment death animation. |
| **Siberian Monstrosity** (`Zombie_8`) | C2-4 (`L12`) | `3,000 HP` (`2K Armor + 1K HP`) • `1 XP/dmg` | Colossal mutated finale boss with `65px` cleaving ground smashes (`22` base dmg, `4` shake) and periodic `armySOS` reinforcement waves. |

---

## Modes & Quality-of-Life Improvements

- **Default / Winter City Mode:** Full expanded roster, rebalanced troop costs (`Machine Gunner $75`, `Shield Soldier $110`, `Missile Vehicle $275`, `Anti-Air Infantry $175`, `Tank $325`), Tier 2 waves, and all 12 levels unlocked from the start.
- **Original Game Toggle:** Switch to **Original Game** on the Level Select screen to restore 1-to-1 vanilla Campaign 1 troop stats, costs, pop cap (`99`), and disable Tier 2 spawns.
- **Polish & Fixes:** Global mute properly silences all UI click & combat SFX, cleaned-up Game Over & Level Complete screens, and crisp 4:3 pixel-art rendering.

---

## Desktop App (Windows, macOS, Linux)

A self-contained Electron desktop application lives in `desktop/` and bundles `play/` + Ruffle completely offline via a fixed `app://rvz/` origin (so saves persist across launches with no browser or local server required).

### Download Installers (GitHub Releases)
Once a `v*` release tag is published, download native installers directly from the [Releases](https://github.com/omaralfa004/Robots-V.-Zombies-EXPANDED/releases) page:
- **Windows:** Installer `.exe` & Portable `.exe`
- **macOS:** `.dmg` & `.zip`
- **Linux:** `.AppImage` & `.deb`

### Run or Build Locally

```bash
cd desktop
npm install
npm start           # Launch desktop app locally
npm run build:mac   # Build macOS .dmg & .zip
npm run build:win   # Build Windows installer & portable .exe
npm run build:linux # Build Linux .AppImage & .deb
```

Automated 3-OS builds are configured in `.github/workflows/build-desktop.yml` (triggered on any `v*` tag push or manual **Actions → Build Desktop Releases → Run workflow** dispatch).

---

## Play in Browser (Locally)

Serve the `play/` directory over HTTP (required by Ruffle to load `rvz.swf` and sprite sheets):

```bash
cd play
python3 -m http.server 8768 --bind 127.0.0.1
```

Then open [http://127.0.0.1:8768/](http://127.0.0.1:8768/) in your browser.

---

## Building the SWF From Source

Requires **Java 21** (e.g. Homebrew `openjdk@21`). To recompile `mod/scripts/` into `play/rvz.swf`:

```bash
./build.sh
```

`build.sh` injects `mod/scripts/` into `robotsvszombies.swf` using the bundled JPEXS Free Flash Decompiler (`tools/ffdec/ffdec.jar`) and writes `play/rvz.swf`.

## Repository Layout

- `desktop/` — Cross-platform Electron wrapper (`main.js`, `package.json`, `build/icon.png`) for Windows, macOS, and Linux.
- `.github/workflows/build-desktop.yml` — Automated 3-OS release builder.
- `play/` — Self-contained browser build (`index.html`, `rvz.swf`, self-hosted `ruffle/`, `sprites/`, `level9/`).
- `mod/scripts/` — ActionScript 3 source overrides compiled into `play/rvz.swf`.
- `sprites_src/` — Sprite-sheet build scripts and high-res building masters.
- `tools/` — Bundled `ffdec` compiler and sprite normalization utilities.
- `docs/` — Art style bible, animation framework, asset catalog, balance baseline, and README showcase media (`docs/media/`).
- `robotsvszombies.swf` — Base SWF used by `./build.sh`.
