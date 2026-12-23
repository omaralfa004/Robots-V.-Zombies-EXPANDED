#!/usr/bin/env python3
"""
Generates the authentic Full-Road Vertical Defense Barrier Deployment animation
for Enemy_13 (Mobile Fortress) on the winter bridge map:
- Anchored Siege Stance (hydraulic outriggers clamp into pavement, ramming plow drops, exhaust vents)
- Full-Road Barrier Deploy (BuildGun_3 pylons anchor at top curb y=195 and bottom curb y=379)
- Vertical Electric Lightning Beam (exact com.oaxoa.fx.Lightning electric cyan/white crackling arc from y=235 to y=334)
- Zombie horde collision against vertical barrier across both lanes
- Fortress high-angle siege cannon bombardment over the barrier
"""
import os
import random
from PIL import Image, ImageDraw, ImageFilter, ImageEnhance
import numpy as np

BASE_SPRITE_PATH = 'artifacts/robots-vs-zombies-miniclip/play/sprites/enemy_13_mobile_fortress_sprite.png'
OUT_DIR = 'artifacts/robots-vs-zombies-miniclip/play/sprites/enemy_13_anim'
BRAIN_DIR = '/Users/alfa04/.gemini/antigravity/brain/4af8a8cd-ae6a-4c2d-85f8-c494b4addf4c'
EXT_DIR = 'artifacts/robots-vs-zombies-miniclip/extracted/sprites'

# Load map and base assets
bg_map = Image.open('artifacts/robots-vs-zombies-miniclip/play/level9/winter_map.jpg').convert('RGBA')
shadow_raw = Image.open(f'{EXT_DIR}/DefineSprite_2204_Shadow/1.png').convert('RGBA')

# Load BuildGun_3 frames (72x184 when cropped to bbox 91, 72, 163, 256)
def get_bg3_crop(frame_num):
    p = f'{EXT_DIR}/DefineSprite_2171_BuildGun_3/{frame_num}.png'
    im = Image.open(p).convert('RGBA')
    return im.crop((91, 72, 163, 256))

bg3_pod = get_bg3_crop(33)
bg3_extend = get_bg3_crop(34)
bg3_unfold = get_bg3_crop(36)
bg3_stand = get_bg3_crop(1)

# Fortress sprites (115x60 native)
# Engine scale is FORTRESS_SCALE = 0.5 * 1.5 = 0.75x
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

def place_obj(canvas, spr, x, y, shadow=True, shadow_scale=0.85):
    if shadow:
        sw = int(spr.width * shadow_scale)
        sh = max(4, int(sw * 0.35))
        s_im = shadow_raw.resize((sw, sh), Image.Resampling.LANCZOS)
        canvas.alpha_composite(s_im, (x - sw // 2, y - sh // 2))
    canvas.alpha_composite(spr, (x - spr.width // 2, y - spr.height))

def generate_vertical_lightning(w, h, top_xy, bot_xy, seed=None):
    if seed is not None:
        random.seed(seed)
    x0, y0 = top_xy
    x1, y1 = bot_xy
    num_steps = 38
    
    pts = [(x0, y0)]
    for i in range(1, num_steps):
        t = i / float(num_steps)
        bx = x0 + (x1 - x0) * t
        by = y0 + (y1 - y0) * t
        jitter = (random.random() - 0.5) * 9.0
        pts.append((bx + jitter, by))
    pts.append((x1, y1))
    
    # 1. Outer diffuse cyan glow (Gaussian blur 7)
    glow_wide = Image.new('RGBA', (w, h), (0, 0, 0, 0))
    d_gw = ImageDraw.Draw(glow_wide)
    for i in range(len(pts)-1):
        d_gw.line([pts[i], pts[i+1]], fill=(0, 190, 255, 150), width=9)
    glow_wide = glow_wide.filter(ImageFilter.GaussianBlur(radius=6.5))
    
    # 2. Medium electric cyan core + branch forks
    glow_med = Image.new('RGBA', (w, h), (0, 0, 0, 0))
    d_gm = ImageDraw.Draw(glow_med)
    for i in range(len(pts)-1):
        d_gm.line([pts[i], pts[i+1]], fill=(140, 235, 255, 230), width=4)
        # Authentic Oaxoa branch forks (children arcs)
        if i in (7, 14, 21, 28) and random.random() < 0.85:
            fx = pts[i][0] + (random.choice([-1, 1]) * random.randint(7, 16))
            fy = pts[i][1] + random.randint(-5, 7)
            d_gm.line([pts[i], (fx, fy)], fill=(90, 225, 255, 200), width=2)
            # Fork tip spark
            if random.random() < 0.5:
                fx2 = fx + (random.choice([-1, 1]) * random.randint(4, 8))
                fy2 = fy + random.randint(-2, 4)
                d_gm.line([(fx, fy), (fx2, fy2)], fill=(180, 245, 255, 180), width=1)
    glow_med = glow_med.filter(ImageFilter.GaussianBlur(radius=2.2))
    
    # 3. Razor-sharp pure white center core
    core = Image.new('RGBA', (w, h), (0, 0, 0, 0))
    d_core = ImageDraw.Draw(core)
    for i in range(len(pts)-1):
        d_core.line([pts[i], pts[i+1]], fill=(255, 255, 255, 255), width=2)
        
    # Emitter nozzle discharge coronas
    for ep in [top_xy, bot_xy]:
        d_core.ellipse([ep[0]-4, ep[1]-4, ep[0]+4, ep[1]+4], fill=(255, 255, 255, 255))
        d_gm.ellipse([ep[0]-7, ep[1]-7, ep[0]+7, ep[1]+7], fill=(0, 230, 255, 230))
        d_gw.ellipse([ep[0]-14, ep[1]-14, ep[0]+14, ep[1]+14], fill=(0, 170, 255, 170))
        
    layer = Image.new('RGBA', (w, h), (0, 0, 0, 0))
    layer.alpha_composite(glow_wide)
    layer.alpha_composite(glow_med)
    layer.alpha_composite(core)
    return layer

TOTAL_FRAMES = 14
frames_map = []

# Tactical Positions:
# Mobile Fortress advances along lane 2 (y=345) and anchors at fx = 280
# Deployable barrier pylons anchor at bx = 345, y = 379
FX_HALT = 280
BX = FX_HALT + 65 # 345

for frame_idx in range(TOTAL_FRAMES):
    canvas = bg_map.copy()
    draw = ImageDraw.Draw(canvas)
    lane_bot = 345
    lane_top = 270
    
    # -------------------------------------------------------------
    # 1. MOBILE FORTRESS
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
    elif frame_idx in (3, 4, 5, 6, 7):
        fx = FX_HALT
        f_spr = fortress_deploy
        # Pneumatic steam puff during outrigger lockdown
        if frame_idx in (3, 4):
            draw.ellipse([fx - 16, lane_bot - 8, fx - 4, lane_bot], fill=(230, 240, 255, 160))
            draw.ellipse([fx + 14, lane_bot - 8, fx + 26, lane_bot], fill=(230, 240, 255, 160))
    elif frame_idx in (8, 9):
        fx = FX_HALT
        f_spr = fortress_deploy
    elif frame_idx == 10: # Top cannon fire
        fx = FX_HALT
        f_spr = fortress_fire1
    elif frame_idx == 11: # Bottom cannon fire
        fx = FX_HALT
        f_spr = fortress_fire2
    else: # 12, 13
        fx = FX_HALT
        f_spr = fortress_deploy
        
    place_obj(canvas, f_spr, fx, lane_bot, shadow=True, shadow_scale=0.9)
    
    # -------------------------------------------------------------
    # 2. FULL-ROAD VERTICAL BARRIER (BuildGun_3 + Lightning)
    # -------------------------------------------------------------
    # BuildGun_3 crop bbox is 72x184. Top-left is at (BX - 31, 195)
    # Top emitter nozzle: (BX, 235)
    # Bottom emitter nozzle: (BX, 334)
    bg3_x = BX - 31
    bg3_y = 195
    top_emitter = (BX, 235)
    bot_emitter = (BX, 334)
    
    if frame_idx == 4:
        # Pylon pods landing at top curb (y=195) and bottom curb (y=379)
        canvas.alpha_composite(bg3_pod, (bg3_x, bg3_y))
        # Touchdown dust curls at granite curbs
        draw.ellipse([BX - 12, 190, BX + 12, 198], fill=(220, 225, 230, 140))
        draw.ellipse([BX - 12, 372, BX + 12, 380], fill=(220, 225, 230, 140))
    elif frame_idx == 5:
        # Pylons extending hydraulic masts
        canvas.alpha_composite(bg3_extend, (bg3_x, bg3_y))
    elif frame_idx == 6:
        # Pylons unfolding ballistic armor shielding
        canvas.alpha_composite(bg3_unfold, (bg3_x, bg3_y))
    elif frame_idx == 7:
        # Pylons locked, high-voltage capacitor charging corona
        canvas.alpha_composite(bg3_stand, (bg3_x, bg3_y))
        draw.ellipse([BX - 8, 227, BX + 8, 243], fill=(0, 220, 255, 170))
        draw.ellipse([BX - 8, 326, BX + 8, 342], fill=(0, 220, 255, 170))
        draw.line([top_emitter, bot_emitter], fill=(210, 245, 255, 130), width=1)
    elif frame_idx >= 8:
        # Full stand structure anchored from curb to curb
        canvas.alpha_composite(bg3_stand, (bg3_x, bg3_y))
        # Active vertical electric lightning beam spanning across both lanes (y=235 to y=334)!
        lt_layer = generate_vertical_lightning(canvas.width, canvas.height, top_emitter, bot_emitter, seed=frame_idx * 23 + 7)
        canvas.alpha_composite(lt_layer)
        
    # -------------------------------------------------------------
    # 3. ZOMBIE HORDE (Advance & Barrier Collision)
    # -------------------------------------------------------------
    barrier_wall_x = BX + 14
    
    # Zombie 1 (Walker) on lower lane (lane_bot - 5)
    z1_target_x = max(barrier_wall_x, 620 - frame_idx * 32)
    place_obj(canvas, z1_sprite, z1_target_x, lane_bot - 5, shadow=True)
    
    # Zombie 3 (Berserker) on upper lane (lane_top)
    if frame_idx >= 1:
        z3_target_x = max(barrier_wall_x, 680 - (frame_idx - 1) * 36)
        place_obj(canvas, z3_sprite, z3_target_x, lane_top, shadow=True)
        
    # Zombie 4 (Bloated Tank) on upper lane behind Berserker
    if frame_idx >= 3:
        z4_target_x = max(barrier_wall_x + 60, 730 - (frame_idx - 3) * 22)
        place_obj(canvas, z4_sprite, z4_target_x, lane_top + 10, shadow=True)
        
    # -------------------------------------------------------------
    # 4. BARRIER IMPACT DISCHARGES (Electric stun sparks on zombies)
    # -------------------------------------------------------------
    if frame_idx >= 9:
        # Lower lane impact at z1 (y ≈ 330)
        draw.ellipse([barrier_wall_x - 4, lane_bot - 26, barrier_wall_x + 14, lane_bot - 10], fill=(0, 240, 255, 190))
        draw.line([(barrier_wall_x - 2, lane_bot - 18), (barrier_wall_x + 15, lane_bot - 20)], fill=(255, 255, 255, 255), width=2)
        draw.point((barrier_wall_x + 17, lane_bot - 24), fill=(255, 255, 200, 255))
        draw.point((barrier_wall_x + 16, lane_bot - 12), fill=(255, 255, 200, 255))
        
        # Upper lane impact at z3 (y ≈ 270)
        if z3_target_x <= barrier_wall_x + 6:
            draw.ellipse([barrier_wall_x - 4, lane_top - 28, barrier_wall_x + 14, lane_top - 12], fill=(0, 240, 255, 190))
            draw.line([(barrier_wall_x - 2, lane_top - 20), (barrier_wall_x + 15, lane_top - 22)], fill=(255, 255, 255, 255), width=2)
            draw.point((barrier_wall_x + 17, lane_top - 26), fill=(255, 255, 200, 255))
            
    # -------------------------------------------------------------
    # 5. SIEGE CANNON BOMBARDMENT (Frames 10, 11, 12)
    # -------------------------------------------------------------
    if frame_idx == 10:
        # Top cannon shell blast hitting Zombie 1
        draw.ellipse([z1_target_x - 10, lane_bot - 32, z1_target_x + 10, lane_bot - 12], fill=(255, 200, 40, 210))
        draw.ellipse([z1_target_x - 5, lane_bot - 27, z1_target_x + 5, lane_bot - 17], fill=(255, 255, 240, 255))
    elif frame_idx == 11:
        # Bottom cannon shell blast hitting Zombie 3 / vanguard
        draw.ellipse([z3_target_x - 12, lane_top - 34, z3_target_x + 12, lane_top - 10], fill=(255, 160, 30, 220))
        draw.ellipse([z3_target_x - 6, lane_top - 28, z3_target_x + 6, lane_top - 16], fill=(255, 255, 240, 255))
    elif frame_idx == 12:
        # Heavy smoke cloud over decimated zombie front
        draw.ellipse([z1_target_x - 14, lane_bot - 35, z1_target_x + 14, lane_bot - 8], fill=(80, 85, 95, 180))
        draw.ellipse([z3_target_x - 16, lane_top - 38, z3_target_x + 16, lane_top - 6], fill=(80, 85, 95, 180))

    # Crop to active bridge section (x: 180..680, y: 175..400)
    bridge_crop = canvas.crop((180, 175, 680, 400))
    frames_map.append(bridge_crop)

print(f"Generated {len(frames_map)} map animation frames.")

# Save 2x GIF
frames_2x = [f.resize((f.width * 2, f.height * 2), Image.Resampling.NEAREST) for f in frames_map]
durations = [140, 140, 150, 150, 130, 130, 140, 180, 150, 150, 160, 160, 150, 450]

gif_path = f"{OUT_DIR}/mobile_fortress_barrier_deploy_map_2x.gif"
frames_2x[0].save(gif_path, save_all=True, append_images=frames_2x[1:], duration=durations, loop=0, disposal=2)
frames_2x[0].save(f"{BRAIN_DIR}/mobile_fortress_barrier_deploy_map_2x.gif", save_all=True, append_images=frames_2x[1:], duration=durations, loop=0, disposal=2)
print("Saved 2x animated GIF:", gif_path)

# Save Sequenced Showcase Montage (6 key phases at 2x)
key_indices = [1, 3, 5, 8, 10, 13]
cw = (680 - 180) * 2 # 1000
ch = (400 - 175) * 2 # 450
montage = Image.new('RGB', (cw, ch * len(key_indices) + len(key_indices) * 26), (18, 20, 24))
m_draw = ImageDraw.Draw(montage)

labels = [
    'Phase 1: Mobile Fortress Advances Along River Bridge Deck Lane',
    'Phase 2: Target Detected - Anchored Siege Stance Lockdown (Hydraulic Outriggers & Ramming Plow)',
    'Phase 3: Deployable Projector Pylons (BuildGun_3) Anchor into Top (y=195) & Bottom (y=379) Curbs',
    'Phase 4: Full-Road Vertical Defense Barrier Ignites - Authentic Electric Cyan/White Lightning Arc',
    'Phase 5: Zombie Horde Impacts Barrier Across Both Lanes - Heavy Siege Cannon Barrage Fires Over Barrier',
    'Phase 6: Zombie Vanguard Decimated by High-Angle Artillery - Chokepoint Impenetrably Fortified'
]

for idx, k_idx in enumerate(key_indices):
    y_pos = idx * (ch + 26) + 22
    m_draw.text((12, y_pos - 18), labels[idx], fill=(255, 215, 0))
    montage.paste(frames_2x[k_idx], (0, y_pos))

montage_path = f"{OUT_DIR}/mobile_fortress_barrier_deployment_showcase.png"
montage.save(montage_path)
montage.save(f"{BRAIN_DIR}/mobile_fortress_barrier_deployment_showcase.png")
print("Saved barrier deployment showcase montage:", montage_path)
