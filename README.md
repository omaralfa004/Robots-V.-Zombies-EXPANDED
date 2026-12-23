# Robots vs Zombies: Expanded

An expanded, browser-playable Flash/Ruffle edition of *Robots vs Zombies* featuring a new **Campaign 2: Winter City** (Levels 9–12), new units and bosses, rebalanced economy and waves, custom sprite sheets, and an in-game **Original Game** toggle that restores 1-to-1 vanilla Campaign 1 stats.

## Play Locally

Serve the `play/` directory over HTTP (required by Ruffle to load `rvz.swf` and sprite sheets):

```bash
cd play
python3 -m http.server 8768 --bind 127.0.0.1
```

Then open [http://127.0.0.1:8768/](http://127.0.0.1:8768/) in your browser.

## What's New

- **Campaign 2 — Winter City (Levels 9–12):**
  - Custom winter city map, snow-covered base buildings, and modular winter zombie variants with Tier 2 spawns.
  - **C2-1 (Level 9):** Winter Brute Boss (`Zombie_9`).
  - **C2-2 (Level 10):** Escalating counter-attack waves with Tier 2 surges.
  - **C2-3 (Level 11):** **Zombie General** (`Zombie_10`, `1,500` HP, 1 XP/dmg) wielding a one-handed KS-23 shotgun and firing sky-shots to summon squads of **USSR Support** troops (`Zombie_11`).
  - **C2-4 (Level 12):** **Siberian Monstrosity** (`Zombie_8`, `3,000` HP, 1 XP/dmg) finale.
- **Expanded Arsenal & Modes:**
  - Additional units (Experimental Arms Factory, Assassin, Mobile Fortress, Axe Vanguard, Vehicle Platoon) and Mine Surge skill.
  - **Original Game / Default** mode toggle on Level Select: switching to **Original Game** restores original Campaign 1 troop stats, costs, pop cap, and disables Tier 2 spawns.
  - All 12 levels unlocked out of the box, fixed global mute button, and cleaned-up completion / game-over screens.

## Building From Source

Requires **Java 21** (e.g. Homebrew `openjdk@21`). To recompile `mod/scripts/` into `play/rvz.swf`:

```bash
./build.sh
```

`build.sh` injects `mod/scripts/` into `robotsvszombies.swf` using the bundled JPEXS Free Flash Decompiler (`tools/ffdec/ffdec.jar`) and outputs `play/rvz.swf`.

## Repository Layout

- `play/` — Self-contained browser build (`index.html`, `rvz.swf`, self-hosted `ruffle/`, `sprites/`, `level9/`).
- `mod/scripts/` — ActionScript 3 source overrides compiled into `play/rvz.swf`.
- `sprites_src/` — Sprite-sheet build scripts and high-res building masters.
- `tools/` — Bundled `ffdec` compiler and sprite normalization utilities.
- `docs/` — Art style bible, animation framework, asset catalog, and balance baseline notes.
- `robotsvszombies.swf` — Base SWF used by `./build.sh`.
