#!/usr/bin/env python3
"""
Generates the Remastered Hovering Drone Defense Barrier Animation
for Enemy_13 (Mobile Fortress) on the winter bridge map:
1. Small flying drones that hover and establish the barrier (Top & Bottom Drones)
2. Retains the materialization sequence (pod -> extend -> unfold -> charge -> hover)
3. Energy barrier perfectly between the pylons (zero overlap onto drone hulls)
4. 100% authentic recycled raster particle effects from original game assets:
   - DefineSprite_294_枪口火光A (Muzzle flashes)
   - DefineSprite_191_特效_闪电 (Electric lightning shocks on zombies)
   - DefineSprite_223_特效_火花 (Impact spark bursts)
   - DefineSprite_267_特效_爆炸3 (Artillery hit explosions)
   - DefineSprite_97_特效_烟尘 (Pneumatic exhaust & blast smoke)
   - DefineSprite_2204_Shadow (Drop shadows)
"""
import os
import random
from PIL import Image, ImageDraw, ImageFilter, ImageEnhance
import numpy as np

BASE_SPRITE_PATH = 'artifacts/robots-vs-zombies-miniclip/play/sprites/enemy_13_mobile_fortress_sprite.png'
OUT_DIR = 'artifacts/robots-vs-zombies-miniclip/play/sprites/enemy_13_anim'
BRAIN_DIR = '/Users/alfa04/.gemini/antigravity/brain/4af8a8cd-ae6a-4c2d-85f8-c494b4addf4c'
EXT_DIR = 'artifacts/robots-vs-zombies-miniclip/extracted/sprites'
os.makedirs(OUT_DIR, exist_ok=True)
os.makedirs(BRAIN_DIR, exist_ok=True)

# -------------------------------------------------------------
# 1. LOAD BASE MAP & SPRITES
# -------------------------------------------------------------
bg_map = Image.open('artifacts/robots-vs-zombies-miniclip/play/level9/winter_map.jpg').convert('RGBA')
shadow_raw = Image.open(f'{EXT_DIR}/DefineSprite_2204_Shadow/1.png').convert('RGBA')

# Authentic game effect sprites
mf1_spr = Image.open(f'{EXT_DIR}/DefineSprite_294_枪口火光A/1.png').convert('RGBA')
mf2_spr = Image.open(f'{EXT_DIR}/DefineSprite_294_枪口火光A/2.png').convert('RGBA')

# Preload lightning shock frames
lt_frames = [Image.open(f'{EXT_DIR}/DefineSprite_191_特效_闪电/{i}.png').convert('RGBA') for i in [1, 3, 5, 7, 9, 11]]
# Preload spark burst frames
sp_frames = [Image.open(f'{EXT_DIR}/DefineSprite_223_特效_火花/{i}.png').convert('RGBA') for i in [1, 2, 3, 4, 5]]
# Preload explosion 3 frames
exp_frames = [Image.open(f'{EXT_DIR}/DefineSprite_267_特效_爆炸3/{i}.png').convert('RGBA') for i in [3, 5, 7, 10, 14, 18]]
# Preload smoke frames
smk_frames = [Image.open(f'{EXT_DIR}/DefineSprite_97_特效_烟尘/{i}.png').convert('RGBA') for i in [2, 4, 6, 8, 10, 12]]

# Fortress sprites (115x60 native, 0.75x engine scale)
FW, FH = int(115 * 0.75), int(60 * 0.75) # 86 x 45
fortress_walk1 = Image.open(f'{OUT_DIR}/walk_1.png').convert('RGBA').resize((FW, FH), Image.Resampling.LANCZOS)
fortress_walk2 = Image.open(f'{OUT_DIR}/walk_3.png').convert('RGBA').resize((FW, FH), Image.Resampling.LANCZOS)
fortress_deploy = Image.open(f'{OUT_DIR}/deploy_6.png').convert('RGBA').resize((FW, FH), Image.Resampling.LANCZOS)
fortress_fire1 = Image.open(f'{OUT_DIR}/s_attack1_2.png').convert('RGBA').resize((FW, FH), Image.Resampling.LANCZOS)
fortress_fire2 = Image.open(f'{OUT_DIR}/s_attack1_3.png').convert('RGBA').resize((FW, FH), Image.Resampling.LANCZOS)

# Zombie sprites
z1_sprite = Image.open('artifacts/robots-vs-zombies-miniclip/play/sprites/zombie_1_remaster_sprite.png').convert('RGBA').transpose(Image.FLIP_LEFT_RIGHT)
z3_sprite = Image.open('artifacts/robots-vs-zombies-miniclip/play/sprites/zombie_3_remaster_sprite.png').convert('RGBA').transpose(Image.FLIP_LEFT_RIGHT)
z4_sprite = Image.open('artifacts/robots-vs-zombies-miniclip/play/sprites/zombie_4_remaster_sprite.png').convert('RGBA').transpose(Image.FLIP_LEFT_RIGHT)

# -------------------------------------------------------------
# 2. GENERATE HOVERING BARRIER PROJECTOR DRONES
# -------------------------------------------------------------
def generate_drone_sprite(is_top=True, stage='hover', hover_dy=0):
    """
    is_top=True: Top Drone (downward emitter nozzle at y=22)
    is_top=False: Bottom Drone (upward emitter nozzle at y=6)
    stage: 'pod', 'extend', 'unfold', 'charge', 'hover'
    hover_dy: buoyancy vertical offset (-1, 0, 1)
    """
    W, H = 38, 28
    im = Image.new('RGBA', (W, H), (0, 0, 0, 0))
    d = ImageDraw.Draw(im)
    
    cx = W // 2 # 19
    cy = (H // 2) + hover_dy # 14 + dy
    
    # Authentic 1998 PC RTS pre-rendered 3D raster palette
    c_shadow = (16, 20, 26, 255)
    c_hull_dark = (32, 38, 50, 255)
    c_hull_mid = (58, 70, 90, 255)
    c_hull_hi = (100, 120, 145, 255)
    c_specular = (235, 245, 255, 255)
    
    c_blue_base = (20, 42, 96, 255)
    c_blue_mid = (37, 99, 235, 255)
    c_blue_hi = (96, 165, 250, 255)
    
    c_cyan_glow = (0, 225, 255, 255)
    c_white_core = (255, 255, 255, 255)
    
    if stage == 'pod':
        # Folded airborne drop pod
        if is_top:
            d.ellipse([cx - 5, cy - 8, cx + 5, cy + 6], fill=c_hull_dark)
            d.ellipse([cx - 4, cy - 7, cx + 4, cy + 5], fill=c_hull_mid)
            d.line([(cx - 2, cy - 5), (cx + 2, cy - 5)], fill=c_specular, width=1)
            # Thruster burst
            d.line([(cx - 2, cy - 9), (cx + 2, cy - 9)], fill=c_cyan_glow, width=1)
            d.point((cx, cy - 10), fill=c_white_core)
        else:
            d.ellipse([cx - 5, cy - 6, cx + 5, cy + 8], fill=c_hull_dark)
            d.ellipse([cx - 4, cy - 5, cx + 4, cy + 7], fill=c_hull_mid)
            d.line([(cx - 2, cy + 5), (cx + 2, cy + 5)], fill=c_specular, width=1)
            d.line([(cx - 2, cy + 9), (cx + 2, cy + 9)], fill=c_cyan_glow, width=1)
            d.point((cx, cy + 10), fill=c_white_core)
            
    elif stage == 'extend':
        # Wing spars extending halfway (width ~24)
        if is_top:
            d.ellipse([cx - 7, cy - 7, cx + 7, cy + 5], fill=c_hull_dark)
            d.ellipse([cx - 6, cy - 6, cx + 6, cy + 4], fill=c_hull_mid)
            d.polygon([(cx - 6, cy - 2), (cx - 12, cy + 2), (cx - 10, cy + 4), (cx - 5, cy + 2)], fill=c_hull_dark)
            d.polygon([(cx + 6, cy - 2), (cx + 12, cy + 2), (cx + 10, cy + 4), (cx + 5, cy + 2)], fill=c_hull_dark)
            d.line([(cx - 3, cy - 5), (cx + 3, cy - 5)], fill=c_specular, width=1)
            d.point((cx - 8, cy - 8), fill=c_cyan_glow)
            d.point((cx + 8, cy - 8), fill=c_cyan_glow)
        else:
            d.ellipse([cx - 7, cy - 5, cx + 7, cy + 7], fill=c_hull_dark)
            d.ellipse([cx - 6, cy - 4, cx + 6, cy + 6], fill=c_hull_mid)
            d.polygon([(cx - 6, cy + 2), (cx - 12, cy - 2), (cx - 10, cy - 4), (cx - 5, cy - 2)], fill=c_hull_dark)
            d.polygon([(cx + 6, cy + 2), (cx + 12, cy - 2), (cx + 10, cy - 4), (cx + 5, cy - 2)], fill=c_hull_dark)
            d.line([(cx - 3, cy + 5), (cx + 3, cy + 5)], fill=c_specular, width=1)
            d.point((cx - 8, cy + 8), fill=c_cyan_glow)
            d.point((cx + 8, cy + 8), fill=c_cyan_glow)
            
    elif stage in ('unfold', 'charge', 'hover'):
        # Fully unfolded hovering drone (width 36, height 26)
        if is_top:
            # 1. Main pod fuselage
            d.ellipse([cx - 11, cy - 7, cx + 11, cy + 4], fill=c_hull_dark)
            d.ellipse([cx - 10, cy - 6, cx + 10, cy + 3], fill=c_hull_mid)
            d.ellipse([cx - 7, cy - 5, cx + 7, cy + 1], fill=c_blue_base)
            d.ellipse([cx - 5, cy - 4, cx + 5, cy], fill=c_blue_mid)
            d.line([(cx - 4, cy - 3), (cx + 4, cy - 3)], fill=c_specular, width=1)
            
            # 2. Swept aerodynamic stabilizer winglets
            d.polygon([(cx - 9, cy - 2), (cx - 16, cy + 3), (cx - 14, cy + 5), (cx - 7, cy + 3)], fill=c_hull_dark)
            d.polygon([(cx + 9, cy - 2), (cx + 16, cy + 3), (cx + 14, cy + 5), (cx + 7, cy + 3)], fill=c_hull_dark)
            d.line([(cx - 16, cy + 3), (cx - 9, cy - 2)], fill=c_hull_hi, width=1)
            d.line([(cx + 16, cy + 3), (cx + 9, cy - 2)], fill=c_hull_hi, width=1)
            
            # 3. Top ion repulsor thrusters (providing hover lift)
            d.rectangle([cx - 8, cy - 9, cx - 4, cy - 6], fill=c_shadow)
            d.rectangle([cx + 4, cy - 9, cx + 8, cy - 6], fill=c_shadow)
            d.line([(cx - 7, cy - 9), (cx - 5, cy - 9)], fill=c_cyan_glow, width=1)
            d.line([(cx + 5, cy - 9), (cx + 7, cy - 9)], fill=c_cyan_glow, width=1)
            d.point((cx - 6, cy - 10), fill=c_white_core)
            d.point((cx + 6, cy - 10), fill=c_white_core)
            
            # 4. Downward High-Voltage Emitter Nozzle (bottom center, tip at cy + 8 = 22)
            d.rectangle([cx - 4, cy + 4, cx + 4, cy + 8], fill=c_shadow)
            d.line([(cx - 4, cy + 4), (cx - 4, cy + 8)], fill=c_hull_hi, width=1)
            d.line([(cx + 4, cy + 4), (cx + 4, cy + 8)], fill=c_hull_hi, width=1)
            # Emitter lens rim
            d.line([(cx - 3, cy + 8), (cx + 3, cy + 8)], fill=c_cyan_glow, width=1)
            d.point((cx, cy + 8), fill=c_white_core)
            
            if stage == 'charge':
                # Corona charge flare
                d.ellipse([cx - 4, cy + 6, cx + 4, cy + 10], outline=c_cyan_glow)
                
        else:
            # Bottom Drone: Emitter pointing UP (tip at cy - 8 = 6), Thrusters pointing DOWN
            # 1. Main pod fuselage
            d.ellipse([cx - 11, cy - 4, cx + 11, cy + 7], fill=c_hull_dark)
            d.ellipse([cx - 10, cy - 3, cx + 10, cy + 6], fill=c_hull_mid)
            d.ellipse([cx - 7, cy - 1, cx + 7, cy + 5], fill=c_blue_base)
            d.ellipse([cx - 5, cy, cx + 5, cy + 4], fill=c_blue_mid)
            d.line([(cx - 4, cy + 1), (cx + 4, cy + 1)], fill=c_specular, width=1)
            
            # 2. Swept aerodynamic stabilizer winglets
            d.polygon([(cx - 9, cy + 2), (cx - 16, cy - 3), (cx - 14, cy - 5), (cx - 7, cy - 3)], fill=c_hull_dark)
            d.polygon([(cx + 9, cy + 2), (cx + 16, cy - 3), (cx + 14, cy - 5), (cx + 7, cy - 3)], fill=c_hull_dark)
            d.line([(cx - 16, cy - 3), (cx - 9, cy + 2)], fill=c_hull_hi, width=1)
            d.line([(cx + 16, cy - 3), (cx + 9, cy + 2)], fill=c_hull_hi, width=1)
            
            # 3. Bottom ion repulsor thrusters (pointing down toward road)
            d.rectangle([cx - 8, cy + 6, cx - 4, cy + 9], fill=c_shadow)
            d.rectangle([cx + 4, cy + 6, cx + 8, cy + 9], fill=c_shadow)
            d.line([(cx - 7, cy + 9), (cx - 5, cy + 9)], fill=c_cyan_glow, width=1)
            d.line([(cx + 5, cy + 9), (cx + 7, cy + 9)], fill=c_cyan_glow, width=1)
            d.point((cx - 6, cy + 10), fill=c_white_core)
            d.point((cx + 6, cy + 10), fill=c_white_core)
            
            # 4. Upward High-Voltage Emitter Nozzle (top center, tip at cy - 8 = 6)
            d.rectangle([cx - 4, cy - 8, cx + 4, cy - 4], fill=c_shadow)
            d.line([(cx - 4, cy - 8), (cx - 4, cy - 4)], fill=c_hull_hi, width=1)
            d.line([(cx + 4, cy - 8), (cx + 4, cy - 4)], fill=c_hull_hi, width=1)
            # Emitter lens rim
            d.line([(cx - 3, cy - 8), (cx + 3, cy - 8)], fill=c_cyan_glow, width=1)
            d.point((cx, cy - 8), fill=c_white_core)
            
            if stage == 'charge':
                d.ellipse([cx - 4, cy - 10, cx + 4, cy - 6], outline=c_cyan_glow)
                
    return im

# Generate Drone Showcase Sheet at 3x scale
drone_stages = ['pod', 'extend', 'unfold', 'charge', 'hover']
d_showcase = Image.new('RGB', (38 * 3 * len(drone_stages) + 20, 28 * 3 * 2 + 50), (20, 22, 26))
ds_draw = ImageDraw.Draw(d_showcase)
ds_draw.text((10, 6), "Top Barrier Drones (Downward Emitter)", fill=(255, 215, 0))
ds_draw.text((10, 28 * 3 + 26), "Bottom Barrier Drones (Upward Emitter)", fill=(255, 215, 0))

for idx, stg in enumerate(drone_stages):
    t_im = generate_drone_sprite(is_top=True, stage=stg).resize((38 * 3, 28 * 3), Image.Resampling.NEAREST)
    b_im = generate_drone_sprite(is_top=False, stage=stg).resize((38 * 3, 28 * 3), Image.Resampling.NEAREST)
    x_off = 10 + idx * 38 * 3
    d_showcase.paste(t_im, (x_off, 22), t_im)
    d_showcase.paste(b_im, (x_off, 28 * 3 + 42), b_im)
    ds_draw.text((x_off + 4, 28 * 3 * 2 + 30), stg.capitalize(), fill=(180, 190, 200))

d_showcase.save(f'{OUT_DIR}/barrier_drones_showcase_3x.png')
d_showcase.save(f'{BRAIN_DIR}/barrier_drones_showcase_3x.png')
print("Barrier drones showcase sheet saved.")

# -------------------------------------------------------------
# 3. VERTICAL LIGHTNING GENERATOR (STRICTLY CLAMPED BETWEEN NOZZLES)
# -------------------------------------------------------------
def generate_bounded_lightning(w, h, top_xy, bot_xy, seed=None):
    """
    Generates crackling lightning beam STRICTLY bounded between top_xy[1] and bot_xy[1].
    Zero glow or beam pixels will exist above top_xy[1] or below bot_xy[1].
    """
    if seed is not None:
        random.seed(seed)
        
    x0, y0 = top_xy # (BX, Y_TOP_NOZZLE)
    x1, y1 = bot_xy # (BX, Y_BOT_NOZZLE)
    num_steps = 36
    
    pts = [(x0, y0)]
    for i in range(1, num_steps):
        t = i / float(num_steps)
        bx = x0 + (x1 - x0) * t
        by = y0 + (y1 - y0) * t
        # Jitter perpendicular to beam
        jitter = (random.random() - 0.5) * 8.0
        pts.append((bx + jitter, by))
    pts.append((x1, y1))
    
    # Layer for raw lightning
    raw_layer = Image.new('RGBA', (w, h), (0, 0, 0, 0))
    
    # 1. Outer cyan glow (Gaussian blur 5)
    glow_wide = Image.new('RGBA', (w, h), (0, 0, 0, 0))
    d_gw = ImageDraw.Draw(glow_wide)
    for i in range(len(pts)-1):
        d_gw.line([pts[i], pts[i+1]], fill=(0, 190, 255, 140), width=8)
    glow_wide = glow_wide.filter(ImageFilter.GaussianBlur(radius=5))
    
    # 2. Medium electric cyan core + branching forks
    glow_med = Image.new('RGBA', (w, h), (0, 0, 0, 0))
    d_gm = ImageDraw.Draw(glow_med)
    for i in range(len(pts)-1):
        d_gm.line([pts[i], pts[i+1]], fill=(130, 230, 255, 220), width=3)
        # Fork arcs strictly inside the open air
        if i in (6, 12, 18, 24, 30) and random.random() < 0.8:
            fx = pts[i][0] + (random.choice([-1, 1]) * random.randint(6, 15))
            fy = max(y0 + 6, min(y1 - 6, pts[i][1] + random.randint(-4, 6)))
            d_gm.line([pts[i], (fx, fy)], fill=(80, 220, 255, 190), width=2)
    glow_med = glow_med.filter(ImageFilter.GaussianBlur(radius=2))
    
    # 3. Razor-sharp pure white center arc
    core = Image.new('RGBA', (w, h), (0, 0, 0, 0))
    d_core = ImageDraw.Draw(core)
    for i in range(len(pts)-1):
        d_core.line([pts[i], pts[i+1]], fill=(255, 255, 255, 255), width=2)
        
    raw_layer.alpha_composite(glow_wide)
    raw_layer.alpha_composite(glow_med)
    raw_layer.alpha_composite(core)
    
    # STRICT BOUNDARY CLIPPING:
    # Zero pixels allowed above y0 or below y1!
    arr = np.array(raw_layer)
    arr[:int(y0), :, 3] = 0
    arr[int(y1)+1:, :, 3] = 0
    clipped_layer = Image.fromarray(arr)
    
    return clipped_layer

# -------------------------------------------------------------
# 4. COMPOSITING HELPERS FOR AUTHENTIC RASTER SPRITES
# -------------------------------------------------------------
def place_raster_effect(canvas, eff_img, cx, cy, anchor='center', scale=1.0):
    """Pastes authentic raster effect centered at cx, cy without vector drawing."""
    if scale != 1.0:
        nw = max(1, int(eff_img.width * scale))
        nh = max(1, int(eff_img.height * scale))
        spr = eff_img.resize((nw, nh), Image.Resampling.LANCZOS)
    else:
        spr = eff_img
        
    if anchor == 'center':
        x = cx - spr.width // 2
        y = cy - spr.height // 2
    elif anchor == 'bottom':
        x = cx - spr.width // 2
        y = cy - spr.height
    elif anchor == 'top':
        x = cx - spr.width // 2
        y = cy
    canvas.alpha_composite(spr, (int(x), int(y)))

def place_unit(canvas, spr, x, y, shadow=True, shadow_scale=0.85):
    if shadow:
        sw = int(spr.width * shadow_scale)
        sh = max(4, int(sw * 0.35))
        s_im = shadow_raw.resize((sw, sh), Image.Resampling.LANCZOS)
        canvas.alpha_composite(s_im, (x - sw // 2, y - sh // 2))
    canvas.alpha_composite(spr, (x - spr.width // 2, y - spr.height))

# -------------------------------------------------------------
# 5. GENERATE 14-FRAME FULL-ROAD BARRIER SEQUENCE
# -------------------------------------------------------------
TOTAL_FRAMES = 14
frames_map = []

FX_HALT = 280
BX = FX_HALT + 65 # 345

# Bridge Deck Geometry:
# Upper railing curb: y=196
# Lower bridge deck curb: y=374
# Top drone hovering pos: y_top = 192 (nozzle tip at y = 192 + 22 = 214)
# Bottom drone hovering pos: y_bot = 355 (nozzle tip at y = 355 + 6 = 361)
# Vertical barrier spans STRICTLY between y = 214 and y = 361 (height = 147 px)!
Y_TOP_BASE = 192
Y_BOT_BASE = 355
NOZZLE_TOP_Y = 214
NOZZLE_BOT_Y = 361

for frame_idx in range(TOTAL_FRAMES):
    canvas = bg_map.copy()
    lane_bot = 345
    lane_top = 270
    
    # -------------------------------------------------------------
    # A. MOBILE FORTRESS ADVANCE & ANCHORED SIEGE STANCE
    # -------------------------------------------------------------
    if frame_idx == 0:
        fx = 220
        f_spr = fortress_walk1
    elif frame_idx == 1:
        fx = 250
        f_spr = fortress_walk2
    elif frame_idx == 2:
        fx = FX_HALT
        f_spr = fortress_walk1
    elif frame_idx in (3, 4, 5, 6, 7, 8, 9):
        fx = FX_HALT
        f_spr = fortress_deploy
        # Authentic smoke puff during outrigger lockdown
        if frame_idx in (3, 4):
            place_raster_effect(canvas, smk_frames[(frame_idx - 3) * 2], fx - 10, lane_bot - 4, scale=1.4)
            place_raster_effect(canvas, smk_frames[(frame_idx - 3) * 2], fx + 16, lane_bot - 4, scale=1.4)
    elif frame_idx == 10:
        fx = FX_HALT
        f_spr = fortress_fire1 # Top cannon firing
    elif frame_idx == 11:
        fx = FX_HALT
        f_spr = fortress_fire2 # Bottom cannon firing
    else: # 12, 13
        fx = FX_HALT
        f_spr = fortress_deploy
        
    place_unit(canvas, f_spr, fx, lane_bot, shadow=True, shadow_scale=0.9)
    
    # -------------------------------------------------------------
    # B. HOVERING BARRIER DRONES MATERIALIZATION & BARRIER BEAM
    # -------------------------------------------------------------
    # Slight hover oscillation (+/- 1px) for lifelike buoyancy
    hover_dy = 1 if (frame_idx % 4 in (1, 2)) else 0
    
    y_top = Y_TOP_BASE + hover_dy
    y_bot = Y_BOT_BASE - hover_dy
    cur_nozzle_top = NOZZLE_TOP_Y + hover_dy
    cur_nozzle_bot = NOZZLE_BOT_Y - hover_dy
    
    if frame_idx == 4:
        # Stage 1: Pod arrival
        t_drone = generate_drone_sprite(is_top=True, stage='pod')
        b_drone = generate_drone_sprite(is_top=False, stage='pod')
        # Soft arrival shadow
        place_unit(canvas, b_drone, BX, y_bot + 24, shadow=True, shadow_scale=0.6)
        place_raster_effect(canvas, t_drone, BX, y_top + 14)
        place_raster_effect(canvas, b_drone, BX, y_bot + 14)
        # Thruster dust curls using authentic smoke sprite
        place_raster_effect(canvas, smk_frames[0], BX, 196, scale=1.2)
        place_raster_effect(canvas, smk_frames[0], BX, 376, scale=1.2)
        
    elif frame_idx == 5:
        # Stage 2: Wing spars extending
        t_drone = generate_drone_sprite(is_top=True, stage='extend')
        b_drone = generate_drone_sprite(is_top=False, stage='extend')
        place_raster_effect(canvas, t_drone, BX, y_top + 14)
        place_raster_effect(canvas, b_drone, BX, y_bot + 14)
        # Soft hover shadow under bottom drone
        place_raster_effect(canvas, shadow_raw.resize((24, 7)), BX, 376)
        
    elif frame_idx == 6:
        # Stage 3: Wings unfolding into hover configuration
        t_drone = generate_drone_sprite(is_top=True, stage='unfold')
        b_drone = generate_drone_sprite(is_top=False, stage='unfold')
        place_raster_effect(canvas, t_drone, BX, y_top + 14)
        place_raster_effect(canvas, b_drone, BX, y_bot + 14)
        place_raster_effect(canvas, shadow_raw.resize((26, 8)), BX, 376)
        
    elif frame_idx == 7:
        # Stage 4: Emitter apertures charging with cyan corona
        t_drone = generate_drone_sprite(is_top=True, stage='charge')
        b_drone = generate_drone_sprite(is_top=False, stage='charge')
        place_raster_effect(canvas, t_drone, BX, y_top + 14)
        place_raster_effect(canvas, b_drone, BX, y_bot + 14)
        place_raster_effect(canvas, shadow_raw.resize((28, 8)), BX, 376)
        
    elif frame_idx >= 8:
        # Stage 5: FULL-ROAD BARRIER ACTIVE!
        # Step 1: Draw bottom drone hover shadow on deck
        place_raster_effect(canvas, shadow_raw.resize((28, 8)), BX, 376)
        
        # Step 2: Draw lightning beam STRICTLY between nozzles (y=cur_nozzle_top to cur_nozzle_bot)
        top_emitter = (BX, cur_nozzle_top)
        bot_emitter = (BX, cur_nozzle_bot)
        lt_layer = generate_bounded_lightning(canvas.width, canvas.height, top_emitter, bot_emitter, seed=frame_idx * 29 + 11)
        canvas.alpha_composite(lt_layer)
        
        # Step 3: Draw hovering drones ON TOP of beam ends (guarantees ZERO overlap onto hulls!)
        t_drone = generate_drone_sprite(is_top=True, stage='hover', hover_dy=hover_dy)
        b_drone = generate_drone_sprite(is_top=False, stage='hover', hover_dy=-hover_dy)
        place_raster_effect(canvas, t_drone, BX, y_top + 14)
        place_raster_effect(canvas, b_drone, BX, y_bot + 14)

    # -------------------------------------------------------------
    # C. ZOMBIE HORDE (Advance & Barrier Collision)
    # -------------------------------------------------------------
    barrier_stop_x = BX + 16
    
    # Zombie 1 (Walker) on lower lane (lane_bot - 5)
    z1_x = max(barrier_stop_x, 620 - frame_idx * 32)
    place_unit(canvas, z1_sprite, z1_x, lane_bot - 5, shadow=True)
    
    # Zombie 3 (Berserker) on upper lane (lane_top)
    if frame_idx >= 1:
        z3_x = max(barrier_stop_x, 680 - (frame_idx - 1) * 36)
        place_unit(canvas, z3_sprite, z3_x, lane_top, shadow=True)
        
    # Zombie 4 (Bloated Tank) on upper lane
    if frame_idx >= 3:
        z4_x = max(barrier_stop_x + 55, 730 - (frame_idx - 3) * 22)
        place_unit(canvas, z4_sprite, z4_x, lane_top + 10, shadow=True)
        
    # -------------------------------------------------------------
    # D. BARRIER CONTACT ELECTRIC SHOCK (100% Authentic Game Sprites)
    # -------------------------------------------------------------
    if frame_idx >= 9:
        # Lower lane zombie shock: DefineSprite_191_特效_闪电 + DefineSprite_223_特效_火花
        lt_idx = (frame_idx - 9) % len(lt_frames)
        sp_idx = (frame_idx - 9) % len(sp_frames)
        place_raster_effect(canvas, lt_frames[lt_idx], barrier_stop_x + 4, lane_bot - 20, scale=0.85)
        place_raster_effect(canvas, sp_frames[sp_idx], barrier_stop_x + 2, lane_bot - 22, scale=0.7)
        
        # Upper lane zombie shock
        if z3_x <= barrier_stop_x + 6:
            lt_idx2 = (frame_idx - 8) % len(lt_frames)
            sp_idx2 = (frame_idx - 8) % len(sp_frames)
            place_raster_effect(canvas, lt_frames[lt_idx2], barrier_stop_x + 4, lane_top - 20, scale=0.85)
            place_raster_effect(canvas, sp_frames[sp_idx2], barrier_stop_x + 2, lane_top - 22, scale=0.7)

    # -------------------------------------------------------------
    # E. SIEGE CANNON SALVO & HIT IMPACT (100% Authentic Game Sprites)
    # -------------------------------------------------------------
    cannon_x = fx + int(113 * 0.75) - 43 # 321
    if frame_idx == 10:
        # Top cannon fires: DefineSprite_294_枪口火光A at muzzle
        place_raster_effect(canvas, mf1_spr, cannon_x + 10, lane_bot - 45 + 14, scale=1.3)
        # Shell detonation on Zombie 1: DefineSprite_267_特效_爆炸3 frame 3
        place_raster_effect(canvas, exp_frames[1], z1_x, lane_bot - 25, scale=0.45)
        
    elif frame_idx == 11:
        # Bottom cannon fires: DefineSprite_294_枪口火光A at muzzle
        place_raster_effect(canvas, mf1_spr, cannon_x + 10, lane_bot - 45 + 20, scale=1.3)
        # Heavy detonation on Zombie 3: DefineSprite_267_特效_爆炸3 frame 5
        place_raster_effect(canvas, exp_frames[2], z3_x, lane_top - 25, scale=0.5)
        # Secondary hit sparks
        place_raster_effect(canvas, sp_frames[2], z1_x + 6, lane_bot - 24, scale=0.9)
        
    elif frame_idx == 12:
        # Residual blast smoke and fireball collapse: DefineSprite_267_特效_爆炸3 frame 14
        place_raster_effect(canvas, exp_frames[4], z1_x, lane_bot - 25, scale=0.45)
        place_raster_effect(canvas, exp_frames[4], z3_x, lane_top - 25, scale=0.5)
        place_raster_effect(canvas, smk_frames[3], z1_x - 6, lane_bot - 28, scale=1.5)

    # Active bridge crop (x: 180..680, y: 175..400)
    bridge_crop = canvas.crop((180, 175, 680, 400))
    frames_map.append(bridge_crop)

print(f"Generated {len(frames_map)} remastered map animation frames.")

# Save 2x Crisp Animated GIF
frames_2x = [f.resize((f.width * 2, f.height * 2), Image.Resampling.NEAREST) for f in frames_map]
durations = [140, 140, 150, 150, 130, 130, 140, 180, 150, 150, 160, 160, 150, 450]

gif_path = f"{OUT_DIR}/mobile_fortress_barrier_deploy_map_2x.gif"
frames_2x[0].save(gif_path, save_all=True, append_images=frames_2x[1:], duration=durations, loop=0, disposal=2)
frames_2x[0].save(f"{BRAIN_DIR}/mobile_fortress_barrier_deploy_map_2x.gif", save_all=True, append_images=frames_2x[1:], duration=durations, loop=0, disposal=2)
print("Saved remastered 2x animated GIF:", gif_path)

# Save Sequenced 6-Phase Showcase Montage at 2x
key_indices = [1, 3, 5, 8, 10, 13]
cw = (680 - 180) * 2 # 1000
ch = (400 - 175) * 2 # 450
montage = Image.new('RGB', (cw, ch * len(key_indices) + len(key_indices) * 26), (18, 20, 24))
m_draw = ImageDraw.Draw(montage)

labels = [
    'Phase 1: Mobile Fortress Advances Along River Bridge Deck Lane',
    'Phase 2: Target Detected - Anchored Siege Stance Lockdown (Hydraulic Outriggers & Ramming Plow)',
    'Phase 3: Hovering Projector Drones Materialize & Unfold Aerodynamic Stabilizer Wings',
    'Phase 4: Full-Road Vertical Energy Barrier Ignites - Perfectly Contained Between Drone Emitter Apertures',
    'Phase 5: Zombie Horde Impacts Barrier - Authentic Shock Electricity & Muzzle Flashes Over Barrier',
    'Phase 6: Zombie Vanguard Decimated by High-Angle Artillery - Chokepoint Impenetrably Fortified'
]

for idx, k_idx in enumerate(key_indices):
    y_pos = idx * (ch + 26) + 22
    m_draw.text((12, y_pos - 18), labels[idx], fill=(255, 215, 0))
    montage.paste(frames_2x[k_idx], (0, y_pos))

montage_path = f"{OUT_DIR}/mobile_fortress_barrier_deployment_showcase.png"
montage.save(montage_path)
montage.save(f"{BRAIN_DIR}/mobile_fortress_barrier_deployment_showcase.png")
print("Saved remastered barrier deployment showcase montage:", montage_path)
