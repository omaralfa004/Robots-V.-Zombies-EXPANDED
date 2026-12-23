# Robots vs Zombies — Sprite Animation Framework

Codified from the validated **Gunner (`Enemy_1`)** and **Blade Soldier (`Enemy_8`)** animation pipelines. Every troop animation suite must follow this specification.

---

## 1. Core Standards (DOs and DON'Ts)

### ❌ Banned Shortcuts (DON'Ts)
- **DON'T Slice & Shift (No 2D Cutout Puppeting):** Never chop a static base sprite into body-part rectangles and rotate/translate them in 2D. Cutouts lack 3D foreshortening, tear at joints, and freeze specular highlights.
- **DON'T Substitute Procedural Geometry:** Never replace pre-rendered 3D armor with mathematical PIL ellipses, cylinders, or vector tubes.
- **DON'T Reuse Legacy 2011 Frames:** Never recolor old low-resolution SWF frames (`DefineSprite_1522`, etc.) as a substitute for the remastered unit asset.
- **DON'T Generate Unconstrained Single Frames:** Never prompt each frame independently from scratch—this causes silhouette drift and frame boiling.
- **DON'T Inject Code-Level Squash & Stretch:** Never apply per-row vertical scale overrides (`walk_row1_sy`, `walk_row2_sy`) or per-state scale hacks (`atk_scale`, `death_scale`) in `build_unit_from_sheets.py`—lock one isotropic `(scale, scale)` factor to the approved Gate 1 base.
- **DON'T Bake Airborne Projectiles into Attack Sheets:** Attack frames must contain muzzle flashes, backblast, casing ejects, and smoke ONLY—never airborne rockets/missiles/shells spawned by Flash (`DesignInfoFI.as`).
- **DON'T Drift Into Black-Ink Cartoon / Vector Lineart:** Never accept sheets with thick black outlines, cel-shading, mobile-game illustration style, giant T-visors, or downward-tilted cannons. Every sheet MUST match the **1998 StarCraft pre-rendered 3D CGI raster** look of `enemy_1_blue_sprite.png`, `enemy_4_blue_sprite.png`, and the restored `110×74` `enemy_6_blue_sprite.png`—always condition sheets directly on the unit's 8× nearest-neighbor `*_ref_8x.png` anchor, NEVER on a re-illustrated high-res redraw.
- **DON'T Bloat Frame Counts or Burn Retries:** Keep animations lean and punchy for 24 fps Flash playback (on 2s/3s), and instruct `image-generator` **1 shot only (do not self-retry)**—return `v1` immediately so the orchestrator inspects it and decides whether a retry is worth a quota slot.

### ✅ Mandatory Standards (DOs)
- **DO Match Sheet Aspect Ratio & Grid to Silhouette (Quota Efficiency Law):**
  - **Never generate `4×2` sheets in `1:1` square aspect ratio** (that squeezes each cell into a skinny `1:2` vertical strip and causes barrel/muzzle clipping).
  - Use **`16:9` landscape `4×2` grids (1 API call)** for infantry & compact/angled weapons (`Enemy_1, 2, 3, 5, 7, 8, 10, 11, 12`, `Zombie_1–5, 7`) — each cell is roughly square (`~344×384`), saving 50% quota vs `2×2`×2.
  - Reserve **two `16:9` landscape `2×2` sheets (wide-gutter)** strictly for wide horizontal vehicles (`Enemy_4`, `Enemy_6`, `Enemy_13`, `Zombie_6`, where `W > 1.3×H`) or multi-stage explosions that need extra margin.
  - **Part-2 Continuity Anchor:** When splitting an 8-frame animation across two `2×2` sheets (e.g., Death f1–4 + f5–8), run `python3 tools/build_unit_from_sheets.py --crop-frame <part1.jpg> 2 2 4 <f4_ref.png>` and pass Frame 4 as the reference for Part 2 so charred wreckage never flashes back to pristine armor.
  - **Zero-Call Rigid Tracked Walks:** Tracked vehicles (`Enemy_4`, `Enemy_13`, `Zombie_6`) do NOT need AI Walk sheets—circulate perimeter treads & rotate road wheels directly on the approved Gate 1 base (`0` API calls, `0` hull wobble). Only legged walkers (`Enemy_6`) and bipeds/mutants need AI Walk sheets.
- **DO Enforce Isometric & Camera Alignment:**
  - **Foot Troops:** Raised 3/4 top-down isometric perspective (35°–40° elevation), facing right (`+X`), torso angled ~30° toward viewer.
  - **Vehicles (`Enemy_4`, `Enemy_6`, `Enemy_13`, `Zombie_6`):** Uniform **~25°–30° right-facing (`+X`) 3/4 isometric elevation** (less steep diagonally than `enemy_13_crimson_mobile_fortress_iso`, never flat side-on).
- **DO Enforce Rigid-Body Vehicle Physics:** During Attack, vehicle chassis and fused operator stay stable; **only the cannon/launcher barrel recoils slightly by compressing** (zero standing-troop body recoil).
- **DO Preserve Faction DNA, Visor Class Markers & Lighting:** Top-left 45° directional key light, crisp 16-bit pre-rendered specular highlights, dusty rose-tan slit visors on standard infantry, **glowing blue** visors on Goliath (`Enemy_3`) and Blade (`Enemy_8`), and **glowing white** visors on vehicle operators (`Enemy_4`, `Enemy_6`, `Enemy_13`).
- **DO Ground-Lock & Stand-Locked Core-X Anchor Every Frame:** Align all standing, walking, and attacking frames to a single `GROUND_Y` baseline (zero 1px `Stand` bob on `PLANTED_STAND_UNITS`: `enemy_4, 6, 7, 13, zombie_6`) and lock Walk/Attack horizontal core-X to `stand_1`'s faction-aware core-X so units never jump horizontally between states.
- **DO Prefer Pixel-Locked Minimal-Delta FX for Stationary Vehicles, Buildings & Firing Loops:** When a unit's hull, building, or chassis does not change silhouette (e.g., building idle glows/steam, vehicle tread/wheel drive loops, turret/rifle muzzle flashes, hood fire), **lock the approved Gate 1 base sprite 100% pixel-identical** and composite only the localized FX delta (glows, vents, muzzle bursts, rotating treads, barrel recoil). Avoid regenerating the full sprite per frame with AI when only localized FX change—this eliminates diffusion boiling and scale drift.

---

## 2. Lean Frame Budget & Naming Convention

Every standard unit exports discrete RGBA PNGs into `play/sprites/enemy_<id>_anim/`:

| State | Files | Frame Count | Purpose |
| :--- | :--- | :---: | :--- |
| **Stand** | `stand_1.png` .. `stand_4.png` | 4 | Combat idle breathing (1px vertical lift + visor glint pulse) anchored directly to the canonical base sprite. |
| **Walk** | `walk_1.png` .. `walk_8.png` | 8 | Full-body 8-phase gait (heel strike, weight-absorption dip, passing knee swing, push-off apex, and opposite mirror). |
| **Attack** | `s_attack1_1.png` .. `s_attack1_8.png` | 8 | Weapon-driven attack cycle matching original SWF timing (e.g., 2-burst rifle fire or 2-hit plasma slash combo). |
| **Death** | `s_die1_1.png` .. `s_die1_8.png` | 8 | Unit-class mechanical destruction ending in a motionless resting wreck. |
| **Casualty** | `enemy_<id>_death_sprite.png`, `enemy_<id>_casualty.png` | 1 | Tight-cropped final frame (`s_die1_8.png`) for persistent battlefield wreckage. |

---

## 3. Robotic Destruction & Troop-Class Ground Rules

**All troops are mechanical robots. ZERO blood, ZERO organic gore.**
Destruction must depict only mechanical metal shards, severed wires/conduits, yellow-white electrical sparks, and grey/black combustion smoke. Original game particle assets (`DefineSprite_57`, `DefineSprite_97`, `DefineSprite_223`, `DefineSprite_294`, etc.) are retained for their original in-game VFX use cases.

| Troop Class | Required Death Mechanics |
| :--- | :--- |
| **Hand-Held Gun Infantry** (`Enemy_1`, `Enemy_2`, etc.) | Visor impact flare $\rightarrow$ head explodes into metal helmet shards, severed wires, and electrical sparks $\rightarrow$ headless chassis falls backward onto its back. |
| **Blade Soldiers** (`Enemy_8`) | Electrical overload $\rightarrow$ **entire top half** (head, pauldrons, torso, arms, blades) explodes into shrapnel, sparks, and smoke $\rightarrow$ severed lower half (pelvis + legs) buckles, slams onto the deck, and settles flat. |
| **Heavy Arms Factory Troops** | Lose arms, drop weapon (if applicable), and quickly fall to their knees. |
| **Experimental Arms Factory Troops** | Heads and arms blown off, pushed backward before falling onto their anterior. |
| **Vehicles** (`Enemy_4`, `Enemy_6`, `Enemy_13`) | Dynamically rendered 8-frame destruction sequence anchored on **`Enemy_4` (Missile Vehicle)** (electrical overload $\rightarrow$ turret/hull detonation with flying armor shrapnel & fire $\rightarrow$ billowing combustion smoke $\rightarrow$ scorched, blackened chassis wreck). Never use procedural static image overlays. |

---

## 4. Streamlined 4-Gate Production Pipeline

0. **Gate 0 — Vanilla SWF Spec & Baseline Inspection:**
   - Inspect `extracted/sprites/` and `DesignInfoFI.as` for exact frame counts, locomotion gait (e.g., `Enemy_6` alternating mechanical piston leg steps, not quadruped animal gait; `Enemy_4` single-track tankette), and projectile spawning (`q_attack1` missiles/shells spawned by Flash so Attack sheets never bake airborne projectiles).
1. **Gate 1 — Hero Base Frame (1:1 Isolated):**
   - Generate and approve the single canonical base sprite on solid `#FF00FF` before generating any animation sheets.
   - Normalize **by stature height** (`python3 tools/normalize_sprite.py <raw> <base.png> <target_h> magenta height`) so wide weapons never shrink or bloat character height (`46px` infantry, `60px` Goliath, `74px` Tank, `27px` Zombie_1, `38px` Zombie_3, `49px` Zombie_4, `78px` Zombie_6).
   - Verify scale next to `Enemy_1` (`0.5×`) & `Zombie_1` (`1.0×`) via `python3 tools/build_unit_from_sheets.py --lineup <base.png> <lineup.png> [--zombie]`.
   - Create the standardized padded 8× anchor via `python3 tools/build_unit_from_sheets.py --prep-anchor <base.png> <ref_8x.png>`.
2. **Gate 2 — Conditioned Motion & FX Sheets (Walk First, Raw Inspect Before Slicing):**
   - Generate **Walk first (1 call)** (or use zero-call tread circulation for tracked vehicles `Enemy_4, 13, Zombie_6`) and inspect before spawning Attack & Death.
   - Use **`16:9` landscape `4×2`** for infantry/long-weapons (1 call) and **`16:9` `2×2`×2** strictly for wide horizontal vehicles (`Enemy_4, 6, 13, Zombie_6`), using `--crop-frame` Frame 4 from Part 1 to anchor Part 2.
   - Sync Attack blast frames to `DesignInfoFI.as` + `CustomSpriteAnimator.as`:
     - **Looping attacks (`f8 → f1` seamless):** `Enemy_4` (`s_attack1`), `Enemy_6` (`s_attack1`/`q_attack1`), `Enemy_13`.
     - **One-shot stretched attacks:** `Enemy_5` launches at frame 8/95 (**f1–2** muzzle blast); `Enemy_7` fires mortar at frame 89/104 (f1–5 load, f6 brace, **f7 mortar blast**, f8 settle); `Enemy_1/2/3` burst on f2–6.
   - Always inspect raw `.jpg` sheets before slicing. Reject immediately if weapons teleport, colors flip, or cells clip.
3. **Gate 3 — Unified Isotropic Assembly & Automated QA ([`tools/build_unit_from_sheets.py`](tools/build_unit_from_sheets.py)):**
   - All units route through `tools/build_unit_from_sheets.py` (do not maintain separate `build_*_from_sheets.py` copies).
   - Enforces single isotropic scale (`scale_x == scale_y`, optional per-sheet isotropic `sheet_scales` only if two independent calls differ in zoom), Stand-locked faction-aware core-X anchoring, `PLANTED_STAND_UNITS` ground lock, stale-frame deletion, `edge_touch == []`, overflow checks, Stand/Walk height spread reporting, and `CustomSpriteAnimator.as` `BOTTOM_PAD == ch - gy` verification.
4. **Gate 4 — Runtime Wiring (`CustomSpriteAnimator.as` & `Allied.as`) & SWF Verification:**
   - Every new unit (`Enemy_10, 11, 13`, `Zombie_2..7`) must be registered in `CustomSpriteAnimator.as` (`UNIT_FOLDERS`, `BOTTOM_PAD = ch - gy`, `TOTAL_FRAMES`).
   - **Known SWF Gotchas:**
     - `Allied.as:44` sets `FORTRESS_SCALE = 0.75` for `Enemy_13` (not `0.5x`); reconcile `FORTRESS_SCALE` or `Enemy_13` canvas size before wiring.
     - `CustomSpriteAnimator.as:171` hardcodes `s_die1` at 3 SWF frames/step (24f total), so fast-dying units like `Zombie_3` (`stopframe` at frame 9 in `DesignInfoFI.as:230`) need `TOTAL_FRAMES`-scaled death stepping when wired.
   - Rebuild (`./build.sh`) and verify in the browser level preview (`play/index.html?unlock=9&cash=5000`).

