# Player-purchasable catalog (Miniclip Robots vs Zombies)

Use these **IDs** when describing level 9 or balance changes.  
**Money ($)** = `Data.gameInfo.money`. **XP** = `Data.gameInfo.xp` (earned from kills; spent on skills and optional wave-call buttons).

HUD button names match `UI_INFO` (`select_8` = eighth training slot, etc.).

---

## A. Robot troops ($ + population)

Train only after the right **factory** is built (see §B). Each train costs **$**, uses **population**, and triggers a **cooldown** (factory animates; CD length = third number in `Level.enemyInfo`, in frame-ticks at 24 fps).

| HUD | Code | English name | $ | Pop | CD (raw) | HP | Role (from strings + data) |
|-----|------|--------------|---|-----|----------|-----|----------------------------|
| `select_8` | `Enemy_8` | Blade Soldier | 50 | 1 | 18 | 45 | Fast, tough; low damage; melee-style |
| `select_1` | `Enemy_1` | Machine Gunner | 80 | 1 | 35 | 8 | Fast; can hit air; weak |
| `select_2` | `Enemy_2` | Shield Soldier | 100 | 2 | 45 | 10 | Tanky; slow |
| `select_3` | `Enemy_3` | Goliath | 150 | 2 | 70 | 40 | Heavy MG; anti-air; slow |
| `select_5` | `Enemy_5` | Anti-air Infantry | 180 | 2 | 140 | 10 | Strong vs flyers; long range |
| `select_7` | `Enemy_7` | Mortar Soldier | 220 | 3 | 175 | 8 | Long range AoE; slow |
| `select_4` | `Enemy_4` | Missile Vehicle | 250 | 4 | 280 | 15 | Anti-air king; expensive |
| `select_6` | `Enemy_6` | Tank | 300 | 5 | 350 | 25 | Armor + AoE; expensive |
| `select_9` | `Enemy_9` | Unknown Army | 0 | 1 | 15 | — | Placeholder / joke unit; not in normal factory unlocks |

**Factory unlocks (which `select_*` buttons work):**

| Factory built | Unlocks troop IDs |
|---------------|-------------------|
| `Goods_1` Light Arms Factory | 8, 1, 2 (Blade, MG, Shield) |
| `Goods_2` Heavy Arms Factory | 3, 5, 7 (Goliath, AA, Mortar) |
| `Goods_3` War Chariot Factory | 4, 6 (Missile vehicle, Tank) |

Every mission also **pre-places** `Goods_1`, `Goods_5`, `Goods_6` on the base (`Level.block_*`) — you start with light factory + two other structures on the map.

---

## B. Buildings & factories ($, one-time)

| HUD | Code / symbol | English name | $ | Effect |
|-----|-----------------|--------------|---|--------|
| `buy_0` | `Goods_1` | Light Arms Factory | **0** | Place factory → unlock Blade / MG / Shield |
| `buy_1` | `Goods_2` | Heavy Arms Factory | **1000** | Unlock Goliath / AA / Mortar; removes `olck_1` |
| `buy_2` | `Goods_3` | War Chariot Factory | **1500** | Unlock Missile vehicle / Tank; removes `olck_2` |
| `buy_3` | `Goods_4` | S&T Museum | **400** | Unlocks commander **skills** (§D); removes `olck_3` |
| `buy_4` | `BuildGun_1` | Howitzer Fort | **550** | Placeable emplacement; area howitzer (`DesignInfo` ranged) |
| `buy_5` | `BuildGun_2` | Flame Fort | **300** | Placeable emplacement; flame jet AoE |

`Goods_5` / `Goods_6` on the map: **`Goods_6`** is the **mine** (see §C). **`Goods_5`** is a fixed base structure (art in `assets.swf`; not bought from HUD).

---

## C. Extra mines ($)

| HUD | Cost | Effect |
|-----|------|--------|
| `mine_1` … `mine_4` | **$500** each (`Level.mineFieldMoney`) | Places another `Goods_6` mine; ticks **+$income** every 120 frames (`Data.gameInfo.addMoney`, set per mission in `levelinfo`) |

Up to **four** mine slots on the HUD; each can only be bought once per match.

---

## D. Commander skills (XP, requires S&T Museum)

Requires `buy_3` / `Goods_4` built. **`skill_1`** also needs **≥2** Howitzer forts (`ABuildGun` check).

| HUD | Code | English name | XP cost | CD (frames ≈ 24×N) | Effect (summary) |
|-----|------|--------------|---------|---------------------|------------------|
| `skill_1` | `skill_1` | Defense Barrier | 20 | 24×20 | Barrier blocks zombies |
| `skill_2` | `skill_2` | Air Support | 40 | 24×35 | Plane strike (`Plane_1`) |
| `skill_3` | `skill_3` | Missile Attack | 60 | 24×45 | Ground missiles |
| `skill_4` | `skill_4` | Holy Lightning | 300 | 24×60 | Heavy beam / nuke-style hit |

---

## E. Squad queue bundles ($, one click)

Spawns **multiple** troops if you can afford each unit’s $ + pop (no bundle discount).

| HUD | English name | Spawns (troop IDs) | Units |
|-----|--------------|-------------------|--------|
| `item_1` | Light Arms Queue | 8, 1, 2 | Blade + MG + Shield |
| `item_2` | Heavy Arms Queue | 3, 5, 7 | Goliath + AA + Mortar |
| `item_3` | War Chariot Queue | 4, 6 | Missile vehicle + Tank |

---

## F. Reinforcement wave buttons (XP) — zombie **formations you call in**

Right-side **`_JENEMY_1` … `_JENEMY_19`** (mission wave preview). Click spends **XP** (`JLineupDatas._money`) and spawns that **preset squad** of robots from the left (`armySOS`).  
Cooldown **24×60** frames after use.

| Wave ID | XP cost | Theme (EN name in `Language.as`) |
|---------|---------|-----------------------------------|
| `_JENEMY_1` | 60 | Defense Corps I |
| `_JENEMY_2` | 150 | Defense Corps II |
| `_JENEMY_3` | 270 | Defense Corps III |
| `_JENEMY_4` | 132 | Mixed Corps I |
| `_JENEMY_5` | 333 | Mixed Corps II |
| `_JENEMY_6` | 342 | Mixed Corps III |
| `_JENEMY_7` | 162 | Anti-air Corps I |
| `_JENEMY_8` | 150 | Anti-air Corps II |
| `_JENEMY_9` | 387 | Anti-air Corps III |
| `_JENEMY_10`–`19` | 60–387 | Escalating mixed compositions (see `JLineupDatas.as`) |

*(Costs are `base × 3` in `_money`.)*

---

## G. Opponents (not bought — for mission design)

**Zombie types** (`Zombie_1`…`Zombie_6`): spawned by mission scripts (`JLevelEnemyDatas`, `BornControl`). HP highlights: Z1=10, Z2=15, Z3=50, Z4=300, Z5=40 (flying), Z6=**6000** boss.

**Enemy wave templates** in `JLineupDatas._JENEMY_*` use the same `Enemy_*` symbols as **robot squads** in data files — the engine reuses art for AI zombie groups in some templates.

---

## H. Mission economy defaults (for level 9 tuning)

Per mission row in `Level.levelinfo`: `[id, map, music, popCap, start$, income$, incomeInterval]`.

| Mission | Map | Start $ | Income / tick | Pop cap |
|---------|-----|---------|---------------|---------|
| 1 | `Level_b1` | 1000 | 50 | 99 |
| 2 | `Level_b1` | 800 | 50 | 99 |
| … | … | … | … | … |
| 8 | `Level_b1` | 200 | 50 | 99 |

All eight missions share **`Level_b1`** geometry today.

---

## How to describe level 9 to me

Examples that map cleanly to files:

- *“Mission 9 on `Level_f1`, start $600, income 60, 19 waves but waves 10–15 are all air (Zombie_5) + Mixed Corps III calls.”*
- *“Unlock Heavy factory cheaper ($750); new wave template `_JENEMY_20` that's two tanks + missile vehicle.”*
- *“Boss after wave 15: double Zombie_6 with 50% HP reduction on player turrets.”*
