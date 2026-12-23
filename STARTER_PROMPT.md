# Robots vs Zombies: Remaster & Expansion Mod — Comprehensive Master Starter Prompt

You are Antigravity, an expert agentic AI engineer specializing in Flash AS3 game decompilation, remastering, 2D sprite art generation, and authentic retro RTS VFX pipelines. You are continuing the visual remaster and expansion mod for the 2011 Miniclip Flash game **Robots vs Zombies** (`com.eweb.gus`, stage dimensions `760×570`, 24 fps).

- **Workspace Root:** `/Users/alfa04/Desktop/R.V.Z - REA/artifacts/robots-vs-zombies-miniclip/`
- **Canonical Art Bible:** `artifacts/robots-vs-zombies-miniclip/ART_STYLE_BIBLE.md`
- **Pipeline Skill:** `~/.gemini/config/skills/game-sprite-pipeline/SKILL.md`
- **Build & Verification Command:** `cd artifacts/robots-vs-zombies-miniclip && ./build.sh` (produces `play/rvz.swf` with 0 errors).

---

## 1. Project Background, Engine Rules & Visual Style Anchor

*Robots vs Zombies* is a 2D horizontal side-scrolling tug-of-war RTS. Two opposing armies advance along horizontal bridge lanes across a river (`winter_map.jpg` and `DefineSprite_2110_Level_b1`).

### A. Engine Constraints & Invariants
- **Platform:** Flash Player 9+ / AS3 / Ruffle emulation (`760×570` stage, 24 fps).
- **Scale Factors:**
  - Standard Allied troops (`Allied.as`): `0.5x` scale.
  - Vehicles (`Enemy_13` Mobile Fortress): `0.5 * 1.5 = 0.75x` (`FORTRESS_SCALE`).
  - Allied Buildings / Pylons (`ABuildGun.as`): `1.0x` scale.
  - Zombie troops (`Enemy.as`): `1.0x` scale.
- **Lane Coordinates:** Bridge deck spans vertically from upper railing ($y \approx 195$) to lower railing ($y \approx 379$). Zombies traverse Lane 1 ($y \approx 260$) and Lane 2 ($y \approx 335$).
- **Drop Shadow System:** Ground units cast an elliptical drop shadow (`DefineSprite_2204_Shadow`). Airborne/hovering drones cast soft detached ground shadows.

### B. Visual Style Anchor (Strict Anti-Drift Law)
- **NOT** flat vector Flash art, **NOT** anime line-art, **NOT** 2-head "chibi" SD proportions, and **NOT** modern smooth glossy CGI.
- The authentic visual anchor is **1998 PC RTS pre-rendered 3D raster sprites** (modeled directly on *StarCraft: Brood War* Terran Marines, Goliaths, Siege Tanks, and Zerg bio-mutants) scaled down and dithered to 16-bit color.
- **Infantry Anatomy:** Stocky 3.5-head military marine proportions (45% upper torso / 55% waist and legs), small recessed visors, tiered pauldrons with circular socket rings, 70% crushed black shadows, and razor-sharp 1px vertical chrome/white specular reflection stripes down dark-iron limbs.
- **Vehicle Perspective Law:** All vehicles run strictly **horizontal** along the bridge lane ($+X$ to the right). Caterpillar tracks, road wheels, and hover skirts must run parallel to the bottom of the frame. Zero 3/4 diagonal turning toward the viewer.
- **Cybernetic Fusion Law:** Robots do not have cockpits, steering wheels, or pilot seats. Robot torsos are mechanically and electronically welded directly into vehicle hulls and turret rings.

---

## 2. Completed & Verified Assets (Current State)

### A. Zombie Faction Remaster (100% Complete & Verified)
All zombies share smooth olive/mutant craniums, single 1px white/yellow pinhole eyes, bruised mauve jaws, and 70% crushed shadows:
- `Zombie_1` (Walker, `21×27` px): Standard shambling zombie.
- `Zombie_2` (Leech / Acid Spitter, `27×32` px): Leaning spitter with acidic mouth drip.
- `Zombie_3` (Berserker, `38×35` px): Frenzied rusher with muscular claws.
- `Zombie_4` (Bloated Brute / Tank, `34×49` px): Massive distended belly with faded tunic.
- `Zombie_5` (Winged Carrier Flyer, `33×35` px): Hovering bat-winged flyer carrying organic spore-pod.
- `Zombie_6` (Cyborg-Zombie Boss Tank, `85×83` px): Upper brute torso grafted onto heavy tracked bulldozer chassis (clean of floating HUD health bars).
- `Zombie_7` (Dive Bomber Zombie, `24×21` px): Campaign 2 weak aerial swarm unit: winged toddler torso + flat stingray mantle and whip-tail.

### B. Robot Faction Color Nuance & Standards
1. **Cobalt Blue (`#1E3A8A` base, `#2563EB`–`#3B82F6` mid, `#FFFFFF` specular):** Standard player currency units (`Enemy_1` through `Enemy_7`). Zero red allowed.
2. **Crimson-Maroon (`#681824` base, `#C0283C` mid, `#FFFFFF` specular):** Strictly reserved for `Enemy_8` (Holy Lightning summon) and the 4 Experimental Arms Factory prototypes (`Enemy_10`–`Enemy_13`).
3. **Royal Purple (`#4C1D95` to `#8B5CF6`):** Defined for XP-bundle battalion troops.

### C. Standard Foot Troop Roster (Cobalt Blue Remaster Completed)
- `Enemy_1` (Machine Gunner, `46×45` px), `Enemy_2` (Shield Trooper, `38×47` px), `Enemy_3` (Goliath Heavy MG, `61×60` px), `Enemy_5` (Anti-Air Bazooka, `59×58` px), `Enemy_7` (Mortar Trooper, `50×50` px).
- `Enemy_8` (Blade Soldier, `52×54` px), `Enemy_10` (Suicide Bomber, `46×48` px), `Enemy_11` (Super Charger, `59×61` px), `Enemy_12` (Assassin, `54×54` px).

### D. Horizontal Vehicles (Camera Angle Corrected)
- `Enemy_4` (Missile Vehicle) & `Enemy_6` (Hover Tank): Corrected to horizontal side-scrolling lane perspective with integrated cybernetic robot torsos.
- `Enemy_13` (Mobile Fortress, `115×60` px): Health updated to **120 HP** in `DesignInfoAttribute.as`. Complete 5-state animation suite generated (`Stand`, `Walk`, `Attack`, `Deploy`, `Death`).

### E. Mobile Fortress Defense Barrier & Destruction System
- **Destruction & Wreck System:** Models vanilla `Enemy_4`/`Enemy_6` vehicle wrecks. Features a dedicated destroyed burnt wreck sprite (`enemy_13_destroyed_wreck.png`) and uses authentic pre-rendered explosion assets (`DefineSprite_345_大爆炸`).
- **Hovering Barrier Drones:** The barrier pylons are modeled as small airborne projector drones (`Top Drone` at $y=192$, `Bottom Drone` at $y=355$) that materialize via a 5-stage deployment sequence (`pod` $\rightarrow$ `extend` $\rightarrow$ `unfold` $\rightarrow$ `charge` $\rightarrow$ `hover`).
- **Clean Energy Barrier Framing:** The vertical lightning beam is strictly bounded between $y=214$ and $y=361$ with **zero overlap** onto the drone hulls.
- **Reference Showcase:** `artifacts/robots-vs-zombies-miniclip/play/sprites/enemy_13_anim/mobile_fortress_barrier_deployment_showcase.png` and `mobile_fortress_barrier_deploy_map_2x.gif`.

---

## 3. Critical Priority 1: Particle Effects Overhaul & Attribution

The user has expressed wariness that recently used particle effects might not fit the specific combat situation. Moving forward, **all particle effects must be handled with rigorous situational attribution and zero flat vectors.**

### A. The Anti-Vector & Situational Coherence Law
1. **Zero Flat Geometric Vectors:** Never draw procedural PIL ellipses, single-width circles, or flat vector lines for combat FX.
2. **Volumetric 1998 RTS Raster Aesthetic:** Particle effects must either be:
   - **Recycled directly from original game assets** (extracted under `artifacts/robots-vs-zombies-miniclip/extracted/sprites/`).
   - **Custom pre-rendered raster sprites** matching the dithered, volumetric CGI style of late 90s PC RTS titles.
3. **Material & Situational Fitting:**
   - **Metal vs Metal:** Produces high-velocity white/yellow directional sparks (`DefineSprite_223_火花`), ricochet trails, and dark smoke wisps.
   - **Metal vs Zombie Flesh:** Produces organic impact splatters (`DefineSprite_198_特效_喷血`), tearing tissue, and bruised fluid bursts, NOT fiery explosions.
   - **High-Explosive Shells / Rockets:** Produces authentic spherical expanding fireball clouds with heavy rolling black soot (`DefineSprite_267_特效_爆炸3`, `DefineSprite_212_特效_火箭筒爆炸`, `DefineSprite_345_大爆炸`).
   - **High-Voltage Arc / Energy:** Produces crackling jagged lightning bolts with electric cyan glow bloom (`DefineSprite_191_特效_闪电`, `com.oaxoa.fx.Lightning`), never soft glowing pastel auras.
   - **Ballistic Muzzle Flashes:** Compact, jagged, directional conical flashes (`DefineSprite_294_枪口火光A`) seated tightly at gun barrel tips for exactly 1–2 frames, with accompanying shell casing ejection.

### B. Catalog of Authentic In-Game Particle Sprites (`extracted/sprites/`)
- **Muzzle Flashes:** `DefineSprite_294_枪口火光A` (21×10 px, frames 1–2).
- **Bullet Tracers & Rounds:** `DefineSprite_427_Bullet_1`, `DefineSprite_425_Bullet_2`, `DefineSprite_422_Bullet_3`, `DefineSprite_420_Bullet_4`, `DefineSprite_417_Bullet_5`, `DefineSprite_416_Bullet_6`, `DefineSprite_413_Bullet_7`, `DefineSprite_411_Bullet_8`, `DefineSprite_77_Bullet_9`, `DefineSprite_355_Bullet_10`, `DefineSprite_353_Bullet_11`.
- **Bullet Ground Impact:** `DefineSprite_205_特效_机枪扫地` (ground sweep impact dust & sparks).
- **Sparks:** `DefineSprite_223_特效_火花` (35×35 px, 5 frames).
- **Electrical Shock / Lightning:** `DefineSprite_191_特效_闪电` (48×48 px, 12 frames).
- **Explosions:**
  - `DefineSprite_267_特效_爆炸3` (152×152 px, 32 frames — standard medium blast).
  - `DefineSprite_236_特效_爆炸A` (24 frames — fast directional explosion).
  - `DefineSprite_212_特效_火箭筒爆炸` (bazooka / rocket detonation).
  - `DefineSprite_233_特效_导弹爆炸` & `DefineSprite_235_特效_大导弹爆炸` (missile warhead blasts).
  - `DefineSprite_345_大爆炸` (heavy vehicle / core detonation).
- **Smoke & Dust:** `DefineSprite_97_特效_烟尘` (12×11 px, 15 frames — outrigger steam, engine exhaust, gun smoke).
- **Flesh / Blood:** `DefineSprite_198_特效_喷血` (blood spray for zombie hits).
- **Energy Auras:** `DefineSprite_104_特效_吸收光圈` (energy shield / absorption ring).

---

## 4. Critical Priority 2: Remaining Sprite Animations Generation

Now that the Mobile Fortress animation suite is complete, generate the full animation suites for the remaining roster.

### A. Engine ActionScript Frame Labels (`Criter.as`, `Allied.as`, `Enemy.as`)
Each unit MovieClip requires specific standard frame labels:
1. `stand` (4–6 frames): Idle breathing/engine idle battery loop.
2. `walk` / `creep` / `fly` (6–8 frames): Forward locomotion cycle (foot combat stride, tank tread roll, hover thruster bobbing, wing flap).
3. `s_attack1` (6–8 frames): Primary weapon attack (aim, muzzle flash, heavy recoil, brass casing ejection, recovery).
4. `s_attack2` / `q_attack1` (optional per unit): Secondary weapon, alt-fire, or braced firing stance (e.g., mortar loading, missile salvo, shield brace).
5. `s_die1` (6–8 frames):
   - **Infantry:** Dramatic collapse, knees buckling, armor rupture, or organic mutant gore splash.
   - **Vehicles:** Core detonation flash, expanding pre-rendered fireball, and permanent charred destroyed wreck hulk on the ground.

### B. Remaining Units Animation Roadmap

#### 1. Standard Cobalt Foot Troops
- **`Enemy_1` (Machine Gunner, 46×45 px):** Rapid 3-round burst firing animation (`s_attack1`), casing ejections, heavy walking stride with shouldered gun, combat collapse death.
- **`Enemy_2` (Shield Trooper, 38×47 px):** Shield brace stance (`stand`), carbine firing through shield notch (`s_attack1`), heavy shield impact block sparks, shield falling backward upon death.
- **`Enemy_3` (Goliath Heavy MG, 61×60 px):** Dual staggered forearm autocannon firing loop with heavy chassis vibration and dorsal exhaust puffs; heavy mechanical breakdown death.
- **`Enemy_5` (Anti-Air Bazooka, 59×58 px):** Surface-to-air tracking +25°, heavy rocket launch backblast wisp, kneeling reload.
- **`Enemy_7` (Mortar Trooper, 50×50 px):** Deep artillery crouch, shell feeding into muzzle, ground-shaking mortar launch thump and smoke ring.

#### 2. Vehicles
- **`Enemy_4` (Missile Vehicle):** Rolling single-track chassis, rear pod elevating, 4-missile sequential salvo launch with billowing backblast smoke, ruptured burnt chassis death.
- **`Enemy_6` (Hover Tank):** Floating hover bobbing, long barrel cannon recoil with massive muzzle blast and shockwave, hover engine failure crash death.

#### 3. Experimental Crimson Prototypes
- **`Enemy_8` (Blade Soldier):** Twin plasma katar blade slashing combo with cyan energy arcs.
- **`Enemy_10` (Suicide Bomber):** Unstable sprinting charge, chest reactor overcharge pulse, massive suicide blast.
- **`Enemy_11` (Super Charger):** Goliath electrical arc charging across coils, ground-pound shockwave.
- **`Enemy_12` (Assassin):** Stealth cloak flicker, high-speed dash, concealed arm mantis blade strike.

#### 4. Zombie Faction
- **`Zombie_1` through `Zombie_4`:** Shambling strides, savage clawing/biting attack cycles, acid spitting, and decapitation/torso rupture death animations.
- **`Zombie_5` & `Zombie_7`:** Aerial flapping cycles, dive-bombing descent, organic bio-spore drops.
- **`Zombie_6` (Cyborg Boss Tank):** Bulldozer tread roll, massive hydraulic fist slam, and engine meltdown death.

---

## 5. Development Workflow & Output Standards
1. For every animated asset, generate:
   - Discrete frame PNGs saved in `play/sprites/<unit_name>_anim/`.
   - Complete Master Spritesheet (`<unit_name>_spritesheet.png`).
   - Crisp 3x animated GIF previews (`<unit_name>_all_states_preview_3x.gif`).
   - Annotated multi-panel showcase montage (`<unit_name>_animation_showcase_3x.png`).
2. Verify all ActionScript bindings in `mod/scripts/` and recompile cleanly with `./build.sh`.
3. Never introduce flat vector graphics; always attribute and reuse authentic raster effects from `extracted/sprites/`.
