# Robots vs Zombies Remaster — Architecture & Optimization Anchor

> Lightweight re-anchoring reference capturing the project's runtime architecture, asset layout, and the rationale behind the performance refactor and folder cleanup (2026-11-30).

## 1. Build & Runtime Essentials

- **Base SWF (source of truth for vanilla vectors, sounds, timelines):** `robotsvszombies.swf` (3.7 MB). Any original vanilla sprite can always be re-extracted via `tools/ffdec/ffdec.jar`, so `extracted/` (84 MB) and `cursor_handoff/` (21 MB) are redundant.
- **Compiler:** `./build.sh` runs `java -jar tools/ffdec/ffdec.jar -importScript robotsvszombies.swf play/rvz.swf mod/scripts` and fails on any `error|exception|failed|severe` output.
  - **FFDec AS3 Compiler Invariant:** Never name new local variables `_locN_` inside modified methods (collides with FFDec slot allocation for `paramN`), and avoid default parameter values on newly added helper methods.
- **Playable Directory (`play/`):** Served over HTTP (`python3 -m http.server 8099` from `play/`). Contains `index.html`, `rvz.swf`, `ruffle/`, `level9/` (`winter_map.jpg`, `winter_fore.png`), and `sprites/`.
- **Original AS3 Reference:** `decompiled/` (15 MB) is retained so original-vs-mod diffs remain instant.

---

## 2. Unit Roster & Asset Layout

All 22 active combat units render external remastered bitmaps via `Criter.as` (`_customBitmap`), packed into **1 sprite sheet PNG per unit** (`play/sprites/<folder>/sheet.png`) plus pre-baked Tier-2 / bundle-tint sheets (`sheet_t2.png`, `sheet_purple.png`) so startup fires ~30 HTTP requests instead of ~680 and triggers zero 404s or mid-battle CPU pixel loops.

| Unit ID | Name | Folder | Animations | Notes |
|---|---|---|---|---|
| `Enemy_1..8` | Vanilla Robots (Gunner, Shield, Goliath, Missile, AA, Tank, Mortar, Blade) | `enemy_1..8_anim` | `stand(4)`, `walk(8)`, `s_attack1(8)`, `s_die1(8)` (+ `c_attack1(8)` on 1–5) | `Enemy_6` (Tank) includes coaxial secondary MG barrel + flash on `s_attack1_6..8`; `Enemy_1..8` have pre-baked `sheet_purple.png` for bundle tint |
| `Enemy_10` | Suicide Bomber | `enemy_10_anim` | `stand(4)`, `walk(8)`, `s_attack1(8)`, `s_die1(8)` | Experimental Factory (`Goods_7`), 30s CD |
| `Enemy_11` | Super Charger | `enemy_11_anim` | `stand(4)`, `walk(8)`, `s_attack1(8)`, `c_attack1(8)`, `s_die1(8)` | 15 HP, 40s CD, triggers 3.5s 2× attack speed buff; attack frames leg-anchored to `stand_1` |
| `Enemy_12` | Assassin | `enemy_12_anim` | `stand(4)`, `walk(8)`, `s_attack1(8)`, `s_die1(8)` | 20s CD; uses 4-card red target selection UI (`UI_INFO._targetCards`) + glowing red mark |
| `Enemy_13` | Mobile Fortress | `enemy_13_anim` | `stand(4)`, `walk(8)`, `s_attack1(8)`, `s_die1(8)`, `deploy(6)` + `drones/*.png` | 60s CD, 0.4 dmg/shot; uses terrain-projected 2.5D deployment reticle UI + drone energy barrier (`ABuildGun`) |
| `Enemy_14` | Axe Vanguard | `enemy_14_anim` | `stand(4)`, `walk(10)`, `s_attack1(8)`, `s_die1(8)` | Heavy Arms (`Goods_2`), 70 HP, 8 dmg single-tick, 8s CD, `1.1x` scale (`attack 1.1x`, `die 1.05x` match) |
| `Enemy_15` | Vehicle Platoon | `enemy_15_anim` | `stand(4)`, `walk(8)`, `s_attack1(8)`, `s_die1(12)` | War Chariot (`Goods_3`), 55 HP, 100 range, 10-shot burst, spawns `2× Enemy_1 + 1× Enemy_2` on death |
| `Zombie_1..7` | Zombies + Boss + Dive Bomber | `zombie_1..7_anim`, `zombie_4_t2_anim` | `stand(4)`, `walk(8)`, `s_attack1(8)`, `s_die1(8)` | Pre-baked Tier-2 sheets: `Zombie_1` (`bloodred`), `Zombie_2` (`wraith_grey` + blood-red tail gradient), `Zombie_3` (`nightmare_grey`), `Zombie_5` (`gargoyle_t2`); `Zombie_4` uses dedicated `zombie_4_t2_anim` |

**Other Live Runtime Assets:**
- `sprites/bottom_hud_v7_frame.png` (`760×126`, anchored at `(0, 444)`)
- `sprites/level_b1_testv.jpg` (Campaign 1 Test V map with bottom-right canyon pad lowered to `y = 461`)
- `sprites/level_b1_left_fore.png` (left doorway cyan rim trimmed clear of `BuildGun_1`)
- `sprites/experimental_factory_anim/preview_green.png` (`0.28` alpha + outer green glow) & `built_1..8.png`
- `sprites/enemy_13_anim/drones/drone_{top,bot}_{pod,unfold,hover,extend,charge}.png`
- `level9/winter_map.jpg`, `level9/winter_fore.png`

---

## 3. Approved Optimization & Refactor Decisions (Rationale & Invariants)

1. **Zero-copy single-faction targeting (`Criter.findEnemyAction`, `getFlyEnemy`, `getLandEnemy`, `ControlStaticFunction.getEnemy`):**
   - *Why:* Previously every unit called `Array.concat()` on the whole opposing unit list every tick (2× per frame at 2× speed) and invoked `sortOn()` even on 1-element results, causing heavy GC churn with 80–150 active units.
   - *Invariant:* When `_enemyitem.length == 1`, iterate `_enemyitem[0].manage.item` directly without allocating; only call `sortOn` when `results.length > 1`.
2. **Cached static `GlowFilter` & `ColorTransform` + dirty-checking (`Criter.updateCustomSprite`):**
   - *Why:* Previously allocated new `GlowFilter` and `ColorTransform` objects every frame per unit (forcing Ruffle GPU filter re-blur every tick) and wiped `filters = []` on `this`, which erased Super Charger's purple glow.
   - *Invariant:* Reuse static `MARK_GLOW`, `TELEPORT_GLOW`, `CHARGE_GLOW`, `IDENTITY_CT`; only assign `.filters` or `.colorTransform` when the logical state key changes (`_lastFilterState`, `_lastCtKey`).
3. **Disable rendering of hidden original Flash `_view` (`_view.visible = false`):**
   - *Why:* Keeping `_view.visible = true; _view.alpha = 0` forced Ruffle to walk and composite invisible vector MovieClips behind every remastered PNG unit.
   - *Invariant:* `_view.visible = false` keeps `_view` on the display list so timeline frames (`_mc.currentFrame`, `_view.currentLabel`) and `hitTestObject` still evaluate normally while skipping vector rendering. (Verify `SuperObject`/`Bullet` collision depends on `_view["hit"]` or `myX`/`myY` — `Bullet` uses `myX/myY/myZ` math, not visual pixels.)
4. **Pre-baked Tier-2 & bundle-tint sprite sheets (zero runtime `getPixel32`/`setPixel32`):**
   - *Why:* Lazy per-pixel ActionScript loops (`getRecoloredBitmap`) froze frames mid-battle whenever a new Tier-2 zombie type attacked or died.
   - *Invariant:* All pixel-recolor formulas (`bloodred`, `wraith_grey`, `nightmare_grey`, `gargoyle_t2`, `purple`) are baked offline into `sheet_t2.png` / `sheet_purple.png` using the exact same luminance/channel math. `getRecoloredBitmap` is kept only for `JLaser` (`red` tint, 2 bitmaps total) or pre-baked as well so combat runs zero pixel loops.
5. **Diff-checked `ControlStaticFunction.depthManager()`:**
   - *Why:* Calling `setChildIndex()` on all 100+ children every 3 frames dirtied the entire display list even when draw order was unchanged.
   - *Invariant:* Reuse a static `_depthList` array and only call `setChildIndex(child, idx)` when `getChildIndex(child) != idx`.
6. **Dead code removal:**
   - Delete `CustomSpriteAnimator.as` (224-line unused clone of `Criter.as`), orphaned Winter HUD helpers/constants in `UI_INFO.as` (`TROOP_COLORS`, `ICON_SCALE`, `PANEL_X`, `PANEL_Y`, `addWinterIcon`), unused `Allied.zombieAhead()`, and hot-path `trace()` calls.
7. **Cached HUD transforms in `UI_INFO.rushViewEvent()`:**
   - *Why:* Previously allocated 13 `new ColorTransform()` objects every frame for `skill_1..4` and `_JENEMY_1..9`.
   - *Invariant:* Cache static `DIM_CT` / `NORMAL_CT` and only assign when `.enabled` flips.
8. **Single-sheet sprite packing & 404 elimination (`Criter.preloadAll()`):**
   - *Why:* ~680 concurrent PNG `Loader` requests on startup queued browser connections and triggered 404s for non-existent `c_attack1` frames.
   - *Invariant:* Each unit loads 1 `sheet.png` (and 1 `sheet_t2.png` / `sheet_purple.png` where applicable) and slices frames via `BitmapData.copyPixels` into `_cache[unit][key]`. Individual frame PNGs in `play/sprites/*_anim/` are replaced by their packed sheets.
9. **Playable asset pruning (`play/sprites/`, `play/level9/`):**
   - Delete unreferenced GIFs (`9.8 MB`), showcase/sheet/casualty/unbuilt PNGs (`11.5 MB`), `play/sprites/anchors/` (`2.6 MB`), `enemy_15a/b/c_anim/` (`850 KB`), loose `*_sprite.png`, `hud_v7_lock_*.png`, and unused `level9/` previews (`~3 MB`).
10. **Root scratch folder pruning & compact vanilla reference:**
    - Delete `extracted/` (`84 MB`) and `cursor_handoff/` (`21 MB`).
    - Save a tiny compressed vanilla sprite contact sheet (`refs/vanilla_sprites_ref.jpg`, <200 KB) before deleting `extracted/` so visual references remain handy alongside `robotsvszombies.swf` and `decompiled/`.
