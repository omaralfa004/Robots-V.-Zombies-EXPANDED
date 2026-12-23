# Robots vs Zombies — Official Art Style Bible & Sprite Generation Playbook

**Status:** Canonical v4 Reference (Updated with Unified ~25–30° Vehicle 3/4 Angle, Visor Class Markers, Non-Hover `Enemy_6` Walker Spec, Zero Baked Projectiles, and Priority Audit)  
**Target Engine:** Flash Player 9+ / Ruffle (`com.eweb.gus`, `760×570` stage, 24 fps, `Allied.as` robot scale `0.5x`, `Enemy.as` zombie scale `1.0x`)

---

## 1. The Journey to the Refined Art Style (Anti-Drift Retrospective)

1. **Phase 0 — Blind Vector/Anime Hallucination (Failed):**
   - *Mistake:* Generating sprites from text prompts without inspecting the extracted SWF frames produced 7-head-tall, flat-colored comic/vector mechs.
   - *Fix:* Inspected all extracted bitmaps in `extracted/sprites/DefineSprite_*` and confirmed *Robots vs Zombies* uses **pre-rendered 3D raster sprites** (modeled after 1998 *StarCraft: Brood War* Terran Marines, Firebats, Zealots, Siege Tanks, and Zerg/Undead bio-mutants).
2. **Phase 1 — Over-Correction into 2-Head "Chibi" Proportions (Failed):**
   - *Mistake:* Prompting for *"2-head chibi/SD proportions and bulbous spherical pauldrons"* caused balloon shoulder spheres with bubble-gum highlight dots, giant fishbowl visors, stubby Lego-tube legs, and mid-grey cartoon line-art.
   - *Fix:* Established the true **stocky 3.5-head military marine anatomy** (45% upper body / 55% waist-and-legs vertical split), small recessed visor, tiered pauldrons with a recessed circular center socket ring, and crushed dark shadows with 1px vertical chrome leg reflection stripes.
3. **Phase 2 — Pre-Rendered 3D Match with Silhouette-Distinct Posing (`Enemy_10`–`Enemy_13`, Locked):**
   - *Breakthrough:* Conditioning `generate_image` on reference anchors locked the dithered 16-bit texture across units.
4. **Phase 3 — Faction-Specific Zombie Rules (`Zombie_7` v1 → v2, Locked):**
   - *Fix:* A 6× pixel audit of vanilla `Zombie_1`–`Zombie_6` established that RvZ zombies are **dark, murky pre-rendered bio-mutants**: smooth, featureless bulbous swamp-olive craniums (`#5C644C`–`#7A8268`) with a **single stark 1px white-yellow pinhole eye (`#F0F4D8`)** above a **bruised dark reddish-mauve jaw/neck (`#52363A`)**, stubby dark-charcoal (`#101410`) reaching mitts, 65–70% crushed `#080C08` black shadows, and mutated silhouettes (`Zombie_2` slug-body, `Zombie_5` bat-winged flyer, `Zombie_6` cyborg-zombie tank boss, `Zombie_7` winged toddler-stingray).
5. **Phase 4 — Perspective, Color Nuance, and Character Identity (Current Standard):**
   - *The Trap of Reusing One Static Body:* Reusing a single static body anchor (`Enemy_10`) for every troop resulted in "gun-swapped" clones lacking character, with arms disconnected from weapons, flat eye-level angles, and matte monochrome palettes.
   - *The Solution:*
     - **Perspective & Camera:** Explicitly mandate the raised 3/4 isometric perspective (`35–40°` elevation angle matching the game map).
     - **Color-Nuance Re-Anchoring:** Codify troop colors by factory/source: **Blue** for standard player-currency troops (`Enemy_1`–`Enemy_8`), **Purple** for XP-bundle troops, and **Crimson** reserved exclusively for the Experimental Arms Factory (`Enemy_10`, `Enemy_11`, `Enemy_12`, `Enemy_13`).
     - **Armor Classes & Pose-From-Premise:** Give each troop distinct armor bulk and let the tool/weapon drive the entire dynamic posture.

---

## 2. Global Camera & Perspective Specification (Mandatory Rule)

All game sprites must be rendered in the **perspective they are seen in-game**:
- **Camera Elevation Angle:** **Raised 3/4 top-down isometric view (`35°–40°` elevation)**, precisely matching the perspective of the bridge lane and hexagonal pads in `DefineSprite_2110_Level_b1` and `winter_map.jpg`.
- **Viewing Orientation:**
  - Characters face toward the **RIGHT (`+X`)**, with their torso and armor turned **`30°` toward the viewer** (three-quarter profile).
  - The **tops of the pauldrons, shoulders, and helmet crown must be visible** from above.
  - The head/cowl sits slightly sunk between the elevated shoulder plates.
  - Legs are naturally **foreshortened** rather than viewed flat at eye-level.
  - Footing sits on a tilted ground ellipse, ready to align with the bridge's drop shadow (`DefineSprite_2204_Shadow`).

### Vehicle Camera & Unified 3/4 Angle Law
- **Unified Vehicle Perspective (`Enemy_4`, `Enemy_6`, `Enemy_13`, `Zombie_6`):** All tracked and walker vehicles must uniformly adopt a **~25°–30° right-facing (`+X`) 3/4 isometric elevation**—less steep diagonally than the `enemy_13_crimson_mobile_fortress_iso` draft, and **never** flat 2D side-on.
- **Top & Side Readability:** Show the top deck plates, engine grilles, and turret collar rings clearly from above while keeping the vehicle's forward heading aligned naturally with the right-moving road lane (`+X`).
- **Visor Class Markers:**
  - Standard infantry (`Enemy_1`, `Enemy_2`, `Enemy_5`, `Enemy_7`): recessed dusty rose-tan slit visor (`#8E7574`).
  - Heavy / Melee class markers (`Enemy_3` Goliath, `Enemy_8` Blade Soldier): **glowing blue** visor.
  - Vehicle operators (`Enemy_4`, `Enemy_6`, `Enemy_13`): **glowing white** visor.

### Robot-Vehicle Mechanical Integration Law (No Human-Style "Piloting")
- **Fused Cybernetic Integration:** Robots do NOT "pilot" vehicles like humans do! There are no steering wheels, control levers, cockpit seats, or pedal pedals.
- **Hardwired Mechanical Fusion:** The robot unit is directly fused, bolted, and hardwired into the vehicle's armored hull—functioning as a robotic centaur / Dreadnought chassis.
- **Seamless Interface:** Heavy armored collars, hydraulic swivel rings, reinforced bulkheads, and thick conduit cables weld the robot's waist/torso directly into the turret or hull chassis.
- **Integrated Arms & Controls:** The robot's arms do not hold steering controls; they are integrated directly into weapon aiming linkages, fire-control servos, ammunition loading feeds, or secondary weapon mounts.

### Engine Scaling & In-Game Footprint Law (Allied 0.5x vs Enemy 1.0x)
- **Engine Scaling Architecture:**
  - In `Allied.as` line 28, the Flash engine applies `param1.scaleX = param1.scaleY = 0.5;` to every allied robot MovieClip.
  - In `Enemy.as`, zombies are rendered at native `1.0x` scale (`scaleX = -1` for horizontal mirroring to face left).
  - Therefore, a 46px tall robot MovieClip renders on the 760×570 game stage at **`23px` tall**, matching the 27px height of `Zombie_1` Walker!
- **In-Game Rendered Dimensions Table (Stage 760×570):**
  - `Enemy_1` (Machine Gunner): MovieClip `46×45` px &rarr; In-Game: **`23×22` px**
  - `Enemy_2` (Shield Trooper): MovieClip `38×47` px &rarr; In-Game: **`19×24` px**
  - `Enemy_3` (Goliath Heavy MG): MovieClip `61×60` px &rarr; In-Game: **`31×30` px**
  - `Enemy_4` (Missile Vehicle): MovieClip `68×68` px &rarr; In-Game: **`34×34` px**
  - `Enemy_5` (AA Bazooka): MovieClip `59×58` px &rarr; In-Game: **`30×29` px**
  - `Enemy_6` (Tank / Quad-Legged Siege Walker): MovieClip `110×74` px &rarr; In-Game: **`55×37` px**
  - `Enemy_7` (Mortar Trooper): MovieClip `50×50` px &rarr; In-Game: **`25×25` px**
  - `Enemy_8` (Blade Soldier): MovieClip `52×54` px &rarr; In-Game: **`26×27` px**
  - `Enemy_10` (Suicide Bomber): MovieClip `46×48` px &rarr; In-Game: **`23×24` px**
  - `Enemy_11` (Super Charger): MovieClip `59×61` px &rarr; In-Game: **`30×31` px**
  - `Enemy_12` (Assassin): MovieClip `54×54` px &rarr; In-Game: **`27×27` px**
  - `Enemy_13` (Mobile Fortress): MovieClip `115×60` px *(NOTE: `Allied.as:44` currently applies `FORTRESS_SCALE = 0.75`, NOT `0.5x`, so `115×60` renders at `86×45` px unless `FORTRESS_SCALE` is lowered to `0.5` when wiring `CustomSpriteAnimator.as`!)*
  - `Zombie_1` (Walker): Native: **`21×27` px**
  - `Zombie_4` (Bloated Brute Tank): Native: **`34×49` px**
  - `Zombie_6` (Boss Tank): Native: **`85×78` px** *(excluding the ~16px baked HUD bars in vanilla `85×94`)*
- **Bridge Lane Elevation Bounds (`ControlLevel.as`):**
  - Bridge roadway span: `X = 220` (left base ramp) to `X = 600` (right zombie bank).
  - Upper Lane Y-track: `Y = 280–290`.
  - Lower Lane Y-track: `Y = 320–335`.
  - When compositing mockups or in-game previews, never scale robot sprites to 1.0x on the stage; always apply the 0.5x engine scale factor so troops fit properly within the bridge lane boundaries.

---

## 3. Troop Color Nuance & Faction Hierarchy (Canonical Law)

Color defines troop acquisition and tactical role in *Robots vs Zombies*:

| Color Tier | Armor Palette Specification | Assigned Units | In-Game Lore / Acquisition |
| :--- | :--- | :--- | :--- |
| **Cobalt Blue** (Standard Currency) | **Vibrant, glossy Cobalt/Navy Blue armor plates** (`#1E3A8A` base, `#2563EB` to `#3B82F6` mid, `#93C5FD` to `#FFFFFF` sharp specular highlights) with dark gunmetal chassis and chrome leg trim. | `Enemy_1` (Machine Gunner)<br>`Enemy_2` (Shield Trooper)<br>`Enemy_3` (Goliath Heavy MG)<br>`Enemy_4` (Missile Vehicle)<br>`Enemy_5` (Anti-Air Bazooka)<br>`Enemy_6` (Quad-Legged Siege Walker)<br>`Enemy_7` (Mortar Trooper)<br>`Enemy_8` (Blade Soldier) | **Standard Military Production:** Recruited using standard in-game player currency (`$`) from standard production lines. |
| **Royal Purple** (XP Bundles) | **Deep, glossy Royal Purple / Amethyst armor plates** (`#4C1D95` base, `#7C3AED` to `#8B5CF6` mid, `#C4B5FD` sharp specular highlights) with dark gunmetal trim. | Specialized veteran lineup unlocks / XP-purchased battalion deployments. | **Elite XP Deployments:** Unlocked and deployed using earned player XP bundles. |
| **Glossy Crimson** (Exclusive / Experimental) | **Deep, rich, glossy Crimson-Maroon armor plates** (`#681824` base, `#9E2438` to `#C0283C` mid, `#E86878` sharp pink-crimson specular hotspot) with dark circular socket ring `#1E0E12`. | `Enemy_10` (Suicide Bomber)<br>`Enemy_11` (Super Charger)<br>`Enemy_12` (Assassin)<br>`Enemy_13` (Mobile Fortress) | **Experimental Arms Factory:** Crimson is **strictly reserved** for the cutting-edge Experimental Arms Factory prototypes (`Enemy_10`–`Enemy_13`). Standard troops must NEVER use crimson! |

---

## 4. Robot Armor Classes & Pose-From-Premise Architecture

Troops are no longer built from a single cloned marine frame. Each troop belongs to a distinct armor class with unique stature and silhouette:

### A. The 5 Robot Armor Classes

1. **Standard Marine Class (`Enemy_1`, `Enemy_5`, `Enemy_7`):**
   - Balanced, stocky 3.5-head marine anatomy.
   - Agile combat frame with distinct tool-specific postures.
2. **Bulwark Heavy-Defensive Class (`Enemy_2`):**
   - **`15%` wider and stockier stature**, heavier chest-plating, lowered center of gravity in a solid defensive crouch.
   - Giant curved ballistic tower shield clamped to the leading arm.
3. **Goliath Heavy-Weapon Platform Class (`Enemy_3`, `Enemy_11`):**
   - **Taller and significantly broader**, massive reinforced double-pauldrons, heavy dorsal exhaust smokestacks / capacitor pylons.
   - Dual heavy weapon barrels integrated directly into forearm mounts.
4. **Lancer Melee/Predator Chassis Class (`Enemy_8`, `Enemy_12`):**
   - Leaner, taller, hunched cybernetic brawler chassis.
   - Distinct predatory forward lunge, serrated/ribbed forearm gauntlets with projecting energy blades.
5. **Fused Cybernetic Vehicle Class (`Enemy_4`, `Enemy_6`, `Enemy_13`):**
   - Seamless "robot-hull fusion" architecture: the robot torso is physically and electronically fused into the vehicle chassis (robotic centaur / dreadnought design). Zero human-style cockpits, seats, steering wheels, or foot pedals.
   - Heavy armored collar ring, hydraulic swivel joint, and armored conduits mechanically merge the robot's waist directly into the tank hull.
   - Arms are integrated into weapon fire-control, targeting linkages, or ammunition feeds.
   - `Enemy_4`: Fused Cobalt Blue robot torso (**glowing white visor**) atop a compact **~25°–30° right-facing 3/4** single-track tankette with rear-mounted angled rocket launcher pod. Attack FX show muzzle blast/backblast/smoke only (no baked airborne rockets; Flash spawns missiles).
   - `Enemy_6`: Non-hover **siege tank** (`DefineSprite_2644_Enemy_6`), anchored to its **Death animation look** and `Enemy_4`'s dimensional 2.5D rendering, with a **larger chassis** maintaining the vanilla SWF **~65% hull / 35% operator mass ratio**. Features **4 short bell-shaped hydraulic drum pods directly under the skirt** (yellow-green `#A4C639` bands, horizontal alternating piston-pod slide—**NOT hover flames/jets, NOT dog-leg knees**), a heavy cannon-like telescoping barrel pointing straight right (`+X`), and a fused Cobalt Blue operator with a **glowing white visor**. During Attack, hull and operator stay stable while **only the cannon barrel compresses/recoils slightly** (no standing-troop body recoil, no clipped front barrel; Flash `q_attack1` spawns missiles).
   - `Enemy_13`: Massive Crimson robot upper dreadnought (**glowing white visor**) fused directly into a heavy tracked siege fortress with angled front dozer ram and dual heavy siege cannons. **Must be rendered in the exact same ~25°–30° right-facing 3/4 isometric elevation** (less steep diagonally than `enemy_13_crimson_mobile_fortress_iso`, never flat 2D side-profile) and dimensional 2.5D styling as `Enemy_4`, using dynamically rendered 8-frame destruction anchored to `Enemy_4`'s death sequence.

### B. The Pose-From-Premise Rule
- **Every pose must be designed around the tool/weapon that defines the unit's premise.**
- **No dangling or disconnected limbs:** Every visible arm must be actively aiming, gripping, bracing, loading, or lunging with the weapon.
- If a limb is not needed, it is realistically occluded behind the weapon or armor mass—never hanging idly at the side.

### C. Reference Strategy & Cropped Swatches (Anti-Cloning Protection)
To completely prevent the image generator from cloning an anchor's static body pose across different troops, **never pass a full-body character image as a generic style reference**:
1. **Primary Structural Anchor:** Pass the unit's exact 4× vanilla crop (`play/sprites/anchors/enemy_X_tight_4x.png`) to lock in the true silhouette, weapon posture, and stature.
2. **Material & Palette Swatch:** Pass only the focused material crop:
   - For Standard Currency Troops (`Enemy_1`–`Enemy_8`): [`style_swatch_cobalt_blue.jpg`](file:///Users/alfa04/Desktop/R.V.Z%20-%20REE/artifacts/robots-vs-zombies-miniclip/play/sprites/anchors/style_swatch_cobalt_blue.jpg) (provides glossy cobalt-blue reflections, specular highlights, and dark-iron chassis without posture bias).
   - For Experimental Arms Factory Units (`Enemy_10`–`Enemy_13`): [`style_swatch_crimson.jpg`](file:///Users/alfa04/Desktop/R.V.Z%20-%20REE/artifacts/robots-vs-zombies-miniclip/play/sprites/anchors/style_swatch_crimson.jpg).
   - For Zombies (`Zombie_1`–`Zombie_7`): [`zombie_7_dive_bomber_v2_anchor.jpg`](file:///Users/alfa04/Desktop/R.V.Z%20-%20REE/artifacts/robots-vs-zombies-miniclip/play/sprites/anchors/zombie_7_dive_bomber_v2_anchor.jpg).

---

## 5. Faction-Specific DOs and DON'Ts Checklist

### A. Robot Troop Faction (`Enemy_1`–`Enemy_13`)

| Category | DO (Mandatory) | DON'T (Strictly Forbidden) |
| :--- | :--- | :--- |
| **Perspective** | Render at **raised 3/4 top-down isometric view (`35°–40°` elevation)**. Show tops of shoulders and helmet crown; foreshorten legs. | **Never** draw head-on at eye-level or flat 2D side view. |
| **Colors** | Use **Cobalt Blue (`#2563EB`)** for standard currency troops (`Enemy_1`–`8`), **Royal Purple (`#7C3AED`)** for XP troops, and **Crimson (`#9E2438`)** ONLY for Experimental units (`Enemy_10`–`13`). | **Never** give standard currency troops crimson/red armor! |
| **Finish** | Render **1998 StarCraft: Brood War pre-rendered 3D CGI raster shading**—soft metallic bevels, crushed charcoal shadows, and crisp 1–2px specular highlight streaks (`#FFFFFF` or light blue/pink). | **Never** use thick black ink outlines, comic/vector lineart, cel-shading, mobile-game cartoon illustration, or flat chalky matte finishes. |
| **Visors & Weapons** | Keep the compact recessed marine helmet/visor silhouette of `Enemy_1`/`Enemy_4`/`Enemy_6` and align horizontal weapons (`Enemy_1`, `Enemy_3`, `Enemy_6`, `Enemy_13`) **dead-horizontal (`+X`, `0°`)** with the bridge road lane. | **Never** draw giant Halo/Mandalorian T-visors or tilt horizontal cannons steeply downward (~15–20°). |
| **Posing** | Let the **weapon drive the pose**: rifle shouldered with cheek against stock, bazooka hoisted tracking air targets, mortar operator kneeling and feeding shells. | **Never** paste a floating gun over an idle standing character with dangling arms. |
| **Proportions** | Vary stature by **Armor Class** (Standard, Bulwark, Goliath, Lancer, Vehicle). | **Never** clone one marine body across the entire roster. |

### B. Undead / Bio-Mutant Zombie Faction (`Zombie_1`–`Zombie_7`)

| Category | DO (Mandatory) | DON'T (Strictly Forbidden) |
| :--- | :--- | :--- |
| **Cranium & Face** | Render a **smooth, rounded, disproportionately large bulbous cranium** in desaturated swamp-olive (`#5C644C`–`#7A8268`), a **single stark glowing 1px white-yellow pinhole eye (`#F0F4D8`)**, and a **dark bruised reddish-mauve lower jaw/neck (`#52363A`)**. | **Never** draw detailed RPG dungeon-skeleton skulls with individual white teeth, nasal cavities, or cartoon zombie eyeballs. |
| **Body & Hands** | Use **65–70% crushed swamp-black shadows (`#080C08`–`#181E16`)**, 2–3 thick vertical olive bars suggesting ribs, and **short, stubby dark-charcoal (`#101410`) reaching mitts/claws**. | **Never** draw bright neon-green skin, 10 individual anatomical rib bones, or 5-fingered human hands. |
| **Clothing & Mutation** | Use **dark charcoal-violet (`#34323E`)** tattered trousers on bipeds (`Zombie_1`, `Zombie_4`), or organic bio-mutant anatomy (`Zombie_2` slug tail, `Zombie_3` crimson dorsal flesh-crest + bone cleaver, `Zombie_5` bat-wings + flesh-sack bomb, `Zombie_6` cyborg-tank boss, `Zombie_7` winged toddler + stingray mantle). | **Never** draw modern stitched blue denim jeans with pockets, belt buckles, or clean human shoes. |
| **Health Bars** | Keep all unit sprites **100% free of floating HUD health/shield bars** (clean of the baked bars in vanilla `Zombie_6`). | **Never** bake red/cyan UI health bars into a unit sprite PNG. |

---

## 6. Master Troop Blueprint Table (Color, Class, Pose & Perspective)

| Unit ID | Name | Color Tier | Armor Class | 4× Anchor | Perspective, Pose & Weapon Blueprint |
| :--- | :--- | :--- | :--- | :--- | :--- |
| `Enemy_1` | **Machine Gunner** | **Cobalt Blue** | Standard | `enemy_1_tight_4x.png` (`53×46`) | Raised 3/4 view (`35°` elevation): aggressive forward-leaning combat stride facing right. **Rifle shouldered high** with cheek pressed near the receiver, right hand on the trigger grip and left gauntlet clamped tight around the ribbed handguard aiming right/slightly upward. Glossy cobalt-blue pauldrons (`#2563EB`) with hard specular shine, dark-iron legs with chrome vertical highlights. |
| `Enemy_2` | **Shield Trooper** | **Cobalt Blue** | Bulwark | `enemy_2_tight_4x.png` (`45×47`) | Raised 3/4 view (`35°` elevation): **Bulwark stature (`15%` wider, heavily armored crouch)**. Leading front arm clamps a **massive, curved, heavy cobalt-blue ballistic tower shield (`#1E3A8A` to `#3B82F6` with bright vertical specular ridge and riveted steel rim)** protecting from shoulder to boot. Rear arm braces a compact blackened-steel carbine firing through a reinforced side notch in the shield. |
| `Enemy_3` | **Goliath (Heavy MG)** | **Cobalt Blue** | Goliath | `enemy_3_tight_4x.png` (`62×61`) | Raised 3/4 view (`35°` elevation): **Taller and broader heavy frame** with **glowing blue visor** class marker. Twin heavy dark-iron dorsal exhaust smokestacks rising behind massive blue pauldrons. Wide, planted heavy legs. **Dual heavy kinetic autocannon barrels mounted at staggered heights** (one upper shoulder-level, one lower hip-level) with bright silver specular streaks along the barrels. |
| `Enemy_4` | **Missile Vehicle** | **Cobalt Blue** | Vehicle | `enemy_4_tight_4x.png` (`59×62`) | **~25°–30° right-facing 3/4 isometric elevation**: **Light tankette architecture**. Prominent blue-armored marine gunner (**glowing white visor**, ~50% of unit height) operating from an open cockpit atop a compact **single-pair caterpillar-treaded chassis** (3 road wheels visible inside dark steel tracks). An **angled multi-tube rocket launcher box pod** is mounted on a rear mast above/behind his head pointing upward-right (`~20°`), with twin deck machine guns forward. Attack FX = muzzle/backblast/smoke only (no baked airborne rockets). |
| `Enemy_5` | **Anti-Air Trooper** | **Cobalt Blue** | Standard | `enemy_5_tight_4x.png` (`59×53`) | Raised 3/4 view (`35°` elevation): Wide braced surface-to-air tracking stance, torso turned toward viewer. Hoisting a **heavy blackened-steel anti-air flak bazooka (`#182024` with top optical sight and flared muzzle bell)** across his right shoulder, head tucked tight against the tube aiming steeply upward-right (`~25°`) to track aerial zombies, both gauntlets locked on the grips. |
| `Enemy_6` | **Tank (Siege)** | **Cobalt Blue** | Vehicle | `enemy_6_tight_4x.png` (`105×80`) | **~25°–30° right-facing 3/4 isometric elevation**, anchored to its **Death animation look** and `Enemy_4`'s 2.5D shading, with a **larger chassis** (~65% hull / 35% operator mass ratio). Blue-armored gunner (**glowing white visor**) rises from an open circular turret collar in a sloped dark-gunmetal hull, armed with a **heavy cannon-like telescoping barrel** pointing straight right (`+X`). Supported by **four short bell-shaped hydraulic drum pods with yellow-green (`#A4C639`) bands** directly under the skirt, sliding horizontally in alternation (NO hover flames, NO dog-leg knees). Attack = stable chassis/operator, barrel-only compression recoil (no clipped muzzle, no baked missiles). |
| `Enemy_7` | **Mortar Trooper** | **Cobalt Blue** | Standard | `enemy_7_tight_4x.png` (`60×49`) | Raised 3/4 view (`35°` elevation): **Kneeling artillery crew stance** (left knee planted on ground, body low). Operating a **heavy wide-bore blackened-steel siege mortar tube angled at `45°` on a dark-iron A-frame bipod**. Left gauntlet firmly braces the barrel tube, while the right gauntlet is poised at the muzzle dropping a heavy mortar shell into the tube. A low shell crate sits at his knee. |
| `Enemy_8` | **Blade Soldier** | **Cobalt Blue** | Lancer | `enemy_8_tight_4x.png` (`49×54`) | Raised 3/4 view (`35°` elevation): **Standard Cobalt Blue Melee Unit**. Compact ~3.5-head hunched brawler anchored to Gunner (`Enemy_1`) rendering—head sunk between glossy cobalt-blue shoulder pauldrons (`#1E3A8A`–`#3B82F6` with crisp top-left white specular rim), chest/forearm blue highlights, dark-slate legs with chrome stripes, **glowing blue visor slit** class marker, and twin glowing cyan-white plasma katar blades (`~52×52` px). |
| `Enemy_10` | **Suicide Bomber** | **Glossy Crimson** | Standard | `enemy_1_tight_4x.png` (`53×46`) | **Experimental Arms Factory Prototype:** Leaning-forward combat charge facing right, hoisting a heavy blackened-steel cylindrical demolition warhead with worn olive-yellow bands and glowing thermal core slung over his shoulder. |
| `Enemy_11` | **Super Charger** | **Glossy Crimson** | Goliath | `enemy_3_tight_4x.png` (`62×61`) | **Experimental Arms Factory Prototype:** Heavy marine frame with twin dorsal Tesla coil pylons arcing with cyan electricity, operating a two-handed industrial Tesla shock cannon. |
| `Enemy_12` | **Assassin** | **Glossy Crimson** | Lancer | `enemy_12_tight` (`~55×58` px) | **Experimental Arms Factory Prototype:** Taller, leaner stylized ~4.5-head cyber-ninja robot anchored strictly to Gunner (`Enemy_1`) pre-rendered 3D raster shading (zero realistic human anatomy, zero black comic outlines). Streamlined glossy crimson-maroon armor highlights (`#681824`–`#C0283C` + `#FFFFFF`/`#E86878` specular rim) on angular pauldrons, chest, helmet visor, forearms, and greaves over dark slate limbs; wields a **single long glowing cyan-white laser blade**. |
| `Enemy_13` | **Mobile Fortress** | **Glossy Crimson** | Vehicle | `enemy_4_blue_sprite.png` (3/4 hull anchor) | **War Chariot Factory Prototype:** **~25°–30° right-facing 3/4 isometric elevation** (less steep diagonally than `enemy_13_crimson_mobile_fortress_iso`, never flat side-view). Heavy tracked siege fortress chassis with visible top deck, twin heavy siege cannon barrels, angled 3/4 front dozer siege plow, and Glossy Crimson-armored turret operator (**glowing white visor**). Destruction sequence must use dynamically rendered frames anchored to `Enemy_4`'s explosion & scorched-wreck sequence (retiring the legacy procedural overlay). |

---

## 7. Master Zombie Blueprint Table

| Zombie ID | Name | 4× Vanilla Anchor | Native Target Size | Canonical Remaster Specification |
| :--- | :--- | :--- | :--- | :--- |
| `Zombie_1` | **Standard Walker** | `zombie_1_tight_4x.png` (`19×27`) | `~20×27` px | Hunched, emaciated shambling undead walker facing right: smooth bulbous desaturated swamp-olive cranium (`#5C644C`–`#8A9270`), **single 1px white-yellow pinhole eye (`#F0F4D8`)**, bruised dark-mauve jaw (`#52363A`), 2–3 vertical olive rib bars over a `#080C08` crushed-black torso cavity, short stubby dark-charcoal (`#101410`) reaching arms, and tattered **dark charcoal-violet (`#34323E`) trousers** over gaunt dark legs. |
| `Zombie_2` | **Mutant Leech/Spitter** | `zombie_2_tight_4x.png` (`21×32`) | `~21×32` px | Tall, slender, **legless** bio-mutant zombie facing right: elongated smooth bulbous head in **sickly desaturated blue-teal (`#486E66` mid, `#7CA49C` highlight)** with a bright white pinhole eye (`#F0F8F4`), a **bloated dark bruised-crimson/maroon (`#5A2C38`) throat sac**, stubby dark-charcoal reaching claws, and a **slimy, undulating, serpentine dark-teal slug/leech lower body tapering into twin dark tail tendrils** (zero human legs). |
| `Zombie_3` | **Cleaver Berserker** | `zombie_3_tight_4x.png` (`29×38`) | `~29×38` px | Fast, aggressive rust-brown mutant zombie facing right: smooth bulbous cranium in **decayed rust-tan / ochre-brown (`#7A5842` mid, `#C8B888` bright brow/eye highlight)**, a **fleshy, jagged crimson-red (`#982830`) mutated dorsal fin/parasite crest** erupting from its upper back/shoulder, tattered pale-grey loincloth/shorts over thin dark legs, and a **long, jagged dark-iron/bone butcher cleaver blade (`#787C74` edge over `#141814` core)** thrust forward to the right. |
| `Zombie_4` | **Bloated Tank/Brute** | `zombie_4_tight_4x.png` (`29×49`) | `~30×49` px | Massive, obese, hulking zombie brute facing right: rounded olive-green head (`#687444`) with a glowing yellow-white pinhole eye and a **wide, distended, blood-stained crimson-brown (`#7A3224`) gaping maw/chin**, wearing a **torn, sleeveless faded slate-blue/lavender (`#686C82`) industrial tunic/vest** stretched tight over a **huge, swollen belly**, thick olive-green (`#687444`) muscular right arm hanging at its side, dark charcoal pants, and thick stumpy olive-green elephantine feet. |
| `Zombie_5` | **Winged Carrier Flyer** | `zombie_5_tight_4x.png` (`28×35`) | `~28×35` px | Full-sized aerial flying zombie hovering/gliding right: hunched olive-khaki body (`#4E563E`), smooth bulbous head with a **single stark white pinhole eye (`#F0F4D8`)** and bruised mauve jaw (`#5A3C42`), **large arched tattered olive-green bat wings (`#646C54` membrane with `#080C08` ribs)** rising high above its back, thin pitch-black (`#080C08`) legs dangling behind, and **two long vertical olive-green arms hanging straight down clutching a dark blood-red/brown (`#4A2224`) organic spore-pod / flesh-bomb** at the bottom. |
| `Zombie_6` | **Cyborg-Zombie Boss Tank** | `zombie_6_tight_4x.png` (`85×94`) | `~85×78` px *(no HUD bars)* | Biomechanical boss abomination facing right (mirroring the robot vehicles!): a **massive, muscular olive-green (`#586442`) giant zombie upper torso** with a narrow elongated head, glowing yellow-white eye, blood-red jaw (`#682628`), heavy steel shoulder/forearm armor on its right arm, and a **massive multi-barrel dark-iron rotary minigun cannon (`#384044`) grafted directly onto its extended left arm**, fused at the waist into a **hulking blackened-iron (`#141A1C`) industrial bulldozer/tank chassis riding on dual sets of heavy caterpillar treads** with a protruding front hull cannon (**NO floating red/cyan health bars!**). |
| `Zombie_7` | **Dive Bomber Zombie** | `zombie_5_tight_4x.png` (`28×35`) | `24×21` px (**Locked v2**) | Weak aerial swarm zombie smaller in stature than `Zombie_5`: **winged zombie-toddler upper body** (oversized smooth bulbous swamp-olive head, 1px white pinhole eye, dark mauve jaw, stubby dark reaching arms, compact bat wings) fused into a **flat diamond stingray mantle and whip-tail**. |

---

## 8. Generation Priority Order & Active Critique Audit

1. **Priority Order (Option A):**
   - **Phase 1 — Campaign 1 Robots (`Enemy_1`–`Enemy_8`):** Fix & finish all 8 core Campaign 1 troops first.
   - **Phase 2 — Campaign 1 Zombies (`Zombie_1`–`Zombie_6`):** Complete & verify all Campaign 1 zombie suites (`Zombie_6` Boss Tank in ~25–30° 3/4 iso).
   - **Phase 3 — Expansion (`Enemy_10`–`Enemy_13`, `Zombie_7`):** Complete `Enemy_13` Mobile Fortress (~25–30° 3/4 iso + dynamic death) and remaining expansion units.

2. **Known Troop Audit Findings to Resolve:**
   - `Enemy_3` (Goliath): Update visor to **glowing blue** class marker; verify zero scale/squash drift.
   - `Enemy_4` (Missile Vehicle): Standardize operator visor to **glowing white**; fix Walk base squash & stretch; remove baked airborne rockets from `s_attack1_3..4` (muzzle/backblast/smoke only).
   - `Enemy_5` (AA Bazooka): Fix Walk/Attack/Death scale jumps & muzzle clipping using `2×2` wide-gutter sheets + isotropic single-scale lock.
   - `Enemy_6` (Tank): **Rebuilt.** Gate 1 base + Walk (horizontal drum-pod slide) + Attack (barrel-only recoil) + Death (operator destroyed by f3, scorched wreck). Remaining queue starts at `Enemy_4` Attack/Death.
   - `Enemy_8` (Blade Soldier): Standardize visor to **glowing blue** class marker.
   - `Enemy_13` (Mobile Fortress): Re-render in unified **~25°–30° right-facing 3/4 isometric elevation** (less steep than `enemy_13_crimson_mobile_fortress_iso`), **glowing white** operator visor, and dynamically rendered destruction anchored to `Enemy_4`.

---

## 9. Building Sprite Generation Playbook (`Goods_1` / `Goods_2` Painterly Style)

Validated on **Experimental Arms Factory v4** (`112×115` px) alongside **Barracks (`Goods_1`, `115×123`)** and **Heavy Arms Factory (`Goods_2`, `119×112`)**.

### A. Design & Style Cues (What Makes Original Buildings Read Authentic)
1. **Loose Painterly Digital Gouache (Zero Vector/Ink Lines):**
   - Original buildings have **zero black ink outlines**, **zero fine rivets**, and **zero thin panel lines** inside the silhouette.
   - Forms are sculpted with **broad, loose brushstrokes** and soft edges where deep shadows merge directly into the silhouette.
2. **Extreme Cyan-vs-Navy Chiaroscuro (Campaign 1 Lighting):**
   - **Shadows:** Deep crushed navy-black (`#030816`) across undersides and shadowed faces.
   - **Key Light (Top-Left 45°):** Broad, intense electric cyan (`#00F0FF`) rim highlights along top-left edges, pipe rims, and dome crowns.
   - **Body & Focal Colors:** Saturated cobalt blue (`#1040B0`) sloped armor blocks paired with a single hot crimson-red (`#B81824`) focal reactor dome/tower. *(Note: Campaign 2 winter lighting will re-tune ambient/rim temperature separately.)*
3. **Asymmetric Industrial Foundry Silhouette:**
   - Cluster 3–4 **uneven smokestacks/exhaust pipes** on the back-left, an imposing **crimson focal reactor/spire** on the upper-right/center, and heavy sloped armor blocks below—never symmetrical sci-fi towers and never floating neon hologram rings.
4. **Clustered Organic Footing (No Flat Square Baseplate):**
   - Cylindrical steel landing feet and tanks/pipes must cluster organically straight out of the main hull—never sit on a flat square floor slab.

### B. Reproduction Pipeline Steps
1. **Gate 1 Base Generation (1:1 on `#FF00FF`):** Condition `image-generator` directly on `extracted/sprites/DefineSprite_2157_Goods_2/1.png` and `extracted/sprites/DefineSprite_2160_Goods_1/1.png`, explicitly banning black ink outlines, panel lines, rivets, square slabs, and hologram rings.
2. **Height Normalization:** Run `python3 tools/normalize_sprite.py <raw.jpg> <norm.png> 115 magenta height` (or slightly taller, e.g., `125–135px` for grander/higher-cost structures like the Experimental Arms Factory).
3. **Unbuilt Ghost Derivation:** Generate the matching unbuilt site directly from `<norm.png>` by desaturating to a semi-transparent (`55%` alpha) teal-gray silhouette and adding a `MaxFilter(5)` neon-green (`#4BE678`, `85%` alpha) outer outline matching the unbuilt ghosts in `extracted/sprites/DefineSprite_2039_cn_ui_info/1.png`.
4. **1× Lineup Check:** Composite side-by-side at `1×` stage scale next to tight-cropped `Goods_1` and `Goods_2` before generating idle/active animations or wiring into the SWF.
