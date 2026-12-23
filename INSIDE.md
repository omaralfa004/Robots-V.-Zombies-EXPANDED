# Robots vs Zombies (Miniclip / LeyouGames) — artifact map

**Provenance:** Flash Museum package `0a6fa0b9-3c34-4725-92bb-75043f504f91` ([game page](https://flashmuseum.net/game/robots-vs-zombies-3fk/)).  
**Primary binary:** `robotsvszombies.swf` (SHA-256 `aa23873f6d6cc4d54bdcfdb9a79d025d4fa6fbe0ba13bcc8d72a701ebfeea2c2`).

This is **not** official source code; it is a **decompiled view** of the shipped Flash client produced for local study (JPEXS FFDec 20.1.0).

---

## Fingerprint (binary)

| Property | Value |
|----------|--------|
| Container | zlib-compressed SWF (`CWS`), **Flash Player 9** |
| Stage | **760×570**, 24 fps |
| Decompressed size | ~5.1 MB |
| ActionScript | **AS3** (`FILEATTRIBUTES` AS3, **1× DoABC**) |
| Miniclip integration | `com.miniclip.*` (GameManager, sitelock, ads container) |
| Internal engine | **`com.eweb.gus`** (“GUS” RTS/TD framework) + `universals.gus` utilities |
| Save data | `flash.net.SharedObject` id `zombie.war.gus.1743290465` |
| Network flag | `use_network: false` on file attributes (offline client) |

**Embedded media (approx., via swfextract):** 45 standalone sounds, 411 embedded MP3 streams, 6 fonts, 1000+ exported bitmaps after decompile, heavy vector art (1000+ `DefineShape` tags).

**Secondary asset blob:** symbol classes reference `[Embed(source="/_assets/assets.swf", symbol="…")]` — art/animation for units and UI live in a nested SWF compiled into the main file.

---

## High-level architecture

```
Document (root MovieClip)
  → MiniclipGameManager.init + sitelock (miniclip.com, developers.miniclip.com, …)
  → load embedded assets.swf + UI skins (cn_ui_* MovieClips)
  → UI flow: UI_LOAD → UI_START → UI_SELECT_LEVEL → UI_MISSION / UI_INFO (battle HUD)
  → ControlSYS.gameStart → ControlLevel (waves, win/lose)
  → com.eweb.gus.supers.* (units, bullets, skills, economy)
  → com.eweb.gus.map.Map2$5D (lane/height map for movement)
```

**UI panels** (`com.eweb.gus.uis.uipanels`):

| Class | Role |
|-------|------|
| `UI_START` | Title / start |
| `UI_SELECT_LEVEL` | Mission picker (`select_1` … `select_8`) |
| `UI_MISSION` | Pre-mission briefing |
| `UI_INFO` | In-battle build bar, skills, money, wave preview |
| `UI_PAUSE` | Pause |
| `UI_HELP` | Help |
| `UI_LEVEL_WIN` / `UI_LEVEL_COMPLETE` / `UI_LEVEL_LOSE` | End states |
| `UI_LOAD` | Loading |
| `UI_ABOUTUS` | Credits |
| `UI_DBOX_SURE` | Confirm dialogs |

Localized UI clips use names like `cn_ui_关卡_选择` (Chinese assets); `Language.language` defaults to **`"cn"`** but `Language.as` also defines **English** strings for units/skills.

---

## Campaign & missions

From `Data.as` and `Level.as`:

- **`Data.level_max = 8`** — eight selectable missions in `UI_SELECT_LEVEL`.
- **Progression:** `Data.level_lock` gates missions; scores in `Data.jLevelScoreList` / `Data.scoreLevelData`.
- **Same map art for every mission:** `levelinfo` uses **`Level_b1`** for indices 0–8; difficulty is mostly **economy tuning** (starting money steps down from 1000 to 200, population cap 99, income tick 50 every 4 units — see `levelinfo` rows in `Level.as`).
- **Special case:** `Data.level == 8` triggers unique boss/logic branches in `UI_INFO` and `EBuild.as` (final mission).

**Zombie waves** (`JLineupDatas.as`):

- Per mission, **`_JLEVEL_{n}`** is an ordered list of **19 wave template IDs** (`1`…`19`), identical across `_JLEVEL_1` … `_JLEVEL_10` in this build.
- Each template **`_JENEMY_k`** is an array of spawn tuples: `["Enemy_8", offsetX, offsetY], …` — these are **zombie squad layouts** (class names `Enemy_*` here mean enemy units on the field, not player robots).
- Wave metadata includes AI role labels in Chinese (`lineupType`: anti-air, defense, attack, mech, …) and spawn budgets in `_money`.

**Player-facing “robots”** are also named `Enemy_1` … `Enemy_9` in data (overloaded naming): `Level.enemyInfo` defines **deployable unit stats** (cost, cooldown, population).

---

## Units, defenses, and bonuses

### Deployable units (`Level.enemyInfo`)

| ID | Symbol | Cost | Cooldown (frames×35?) | Pop |
|----|--------|------|------------------------|-----|
| 1 | Enemy_1 | 80 | 35 | 1 |
| 2 | Enemy_2 | 100 | 45 | 2 |
| 3 | Enemy_3 | 150 | 70 | 2 |
| 4 | Enemy_4 | 250 | 280 | 4 |
| 5 | Enemy_5 | 180 | 140 | 2 |
| 6 | Enemy_6 | 300 | 350 | 5 |
| 7 | Enemy_7 | 220 | 175 | 3 |
| 8 | Enemy_8 | 50 | 18 | 1 |
| 9 | Enemy_9 | 0 | 15 | 1 |

English display names are in `Language.as` (e.g. Machine Gunner, Rocket Soldier, Tank, …).

### Zombie types (`Zombie_1` … `Zombie_6`)

XP values in `Level.enemyXPObject` (1,2,3,5,4,10). Kill counts feed the post-mission score screen (`UI_LEVEL_WIN`).

### Structures & shop items (`Level.buildInfo` + per-level `block_*`)

- **Bonuses:** `Goods_1` … `Goods_6` (shop consumables / deployables).
- **Turrets:** `BuildGun_1`, `BuildGun_2`, `BuildGun_3`, `Build_1`.
- **Minefield:** `Level.mineFieldMoney = 500`.
- **Pre-placed props:** each `block_{0..8}` repeats the same three goods placements on the base map.

### Commander skills (`Level.skillInfo`)

| # | Symbol | XP cost | CD (frames) | EN name (from Language) |
|---|--------|---------|-------------|---------------------------|
| 1 | skill_1 | 20 | 24×20 | Defense Barrier |
| 2 | skill_2 | 40 | 24×35 | Air Support |
| 3 | skill_3 | 60 | 24×45 | Missile Attack |
| 4 | skill_4 | 300 | 24×60 | Holy Lightning |

Air strike uses `Plane_1` assets.

---

## Gameplay systems (where to edit)

| Concern | Primary classes |
|---------|------------------|
| Wave spawning / win | `ControlLevel`, `BornControl`, `JLineupDatas`, `JLevelEnemyDatas` |
| Unit behavior | `com.eweb.gus.supers.moves.criters.*`, `Allied.as`, `Enemy.as`, `AIControl` |
| Economy & HUD | `UI_INFO`, `TypeInfo`, `Gold`, `Data.gameInfo` |
| Pathing / lanes | `com.eweb.gus.map.Map2$5D`, `MapInfo` |
| Bullets / FX | `Bullet.as`, `ModelEffect`, many `特效_*` symbols |
| Difficulty | `Config.DIFFICULTY_EASY` / `Data.gameDifficulty` |
| Audio | `SFX_*` classes, `ControlSound` |

---

## Implications for expansion

1. **More missions without new art:** edit `levelinfo`, `JLineupDatas._JLEVEL_*`, and/or `JLevelEnemyDatas`; you can point later missions at `Level_f1` (present as a symbol) instead of reusing `Level_b1`.
2. **New units:** new `Enemy_N` MovieClips in `assets.swf`, rows in `enemyInfo`, strings in `Language.as`, and HUD wiring in `UI_INFO`.
3. **Polish / length:** wave list is data-driven (19 templates × 8 missions); repeating feel matches **same `Level_b1` + identical wave ID lists** across missions.
4. **Running modified SWF locally:** `Document.as` enforces **sitelock** to approved hostnames; for a local projector/Ruffle build you must patch `ControlStaticFunction.allowSite` / sitelock paths (observed allowed: `miniclip.com`, `developers.miniclip.com`, …).
5. **Legal:** Miniclip/Leyou/EWEB hold IP on art, audio, and code; decompilation is for personal understanding; redistribution of modified SWFs may still infringe even without monetization.

---

## Repo layout (this folder)

| Path | Contents |
|------|----------|
| `flashmuseum-game.zip` | Upstream museum package |
| `content.json` | Museum metadata (`platform: Flash`) |
| `robotsvszombies.swf` | Main game SWF |
| `fingerprint.json` | Machine-generated tag summary (`scripts/swf_fingerprint.py`) |
| `decompiled/scripts/` | Exported ActionScript (382 classes) |
| `decompiled/images/`, `sounds/`, `texts/`, `fonts/` | Extracted assets |
| `tools/ffdec/` | JPEXS FFDec jar (tooling; not part of the game) |

**Regenerate decompile:**

```bash
export PATH="/opt/homebrew/opt/openjdk@21/bin:$PATH"
java -jar tools/ffdec/ffdec.jar -export script,image,sound,text,font decompiled robotsvszombies.swf
```

**Download zip** (requires Referer):

```bash
curl -fsSL -H 'Referer: https://flashmuseum.net/game/robots-vs-zombies-3fk/' \
  -o flashmuseum-game.zip \
  'https://games.flashmuseum.net/0a6fa0b9-3c34-4725-92bb-75043f504f91.zip'
```
