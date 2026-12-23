#!/usr/bin/env python3
"""
1. Generates authentic destruction animation for Enemy_13 using:
   - Dedicated Destroyed Wreck Sprite (modeled on vanilla Enemy_4 and Enemy_6 wrecks)
   - Real pre-rendered CGI explosion sprites from DefineSprite_345_大爆炸 & DefineSprite_236_特效_爆炸A
2. Generates Map-View Barrier Deployment Animation for Mobile Fortress on the bridge map:
   - Advance -> Plow Lockdown -> BuildGun_3 Barrier Deploy at x+45 -> Siege Bombardment over Barrier vs Zombies
"""
import os
from PIL import Image, ImageDraw, ImageEnhance, ImageChops
import numpy as np

BASE_SPRITE_PATH = 'artifacts/robots-vs-zombies-miniclip/play/sprites/enemy_13_mobile_fortress_sprite.png'
WRECK_PATH = 'artifacts/robots-vs-zombies-miniclip/play/sprites/enemy_13_anim/enemy_13_destroyed_wreck.png'
OUT_DIR = 'artifacts/robots-vs-zombies-miniclip/play/sprites/enemy_13_anim'
BRAIN_DIR = '/Users/alfa04/.gemini/antigravity/brain/4af8a8cd-ae6a-4c2d-85f8-c494b4addf4c'
EXT_DIR = 'artifacts/robots-vs-zombies-miniclip/extracted/sprites'

base = Image.open(BASE_SPRITE_PATH).convert('RGBA')
wreck = Image.open(WRECK_PATH).convert('RGBA')
W, H = base.size # 115, 60

# -------------------------------------------------------------
# 1. AUTHENTIC DESTRUCTION ANIMATION (8 frames)
# Using real game explosion sprite frames from DefineSprite_345_大爆炸
# -------------------------------------------------------------
ext_big = f'{EXT_DIR}/DefineSprite_345_大爆炸'

# 8 key animation frames
# Frame 1: Critical hit impact flash (white/cyan silhouette flare)
# Frame 2: Core rupture detonation (early fireball burst from turret)
# Frame 3: Massive expanding fireball (blowing commander and cannons off)
# Frame 4: Peak explosion cloud engulfing upper chassis
# Frame 5: Dense rolling black soot & fire collapse
# Frame 6: Heavy charcoal smoke parting over charred wreck
# Frame 7: Thinning smoke revealing glowing embers inside breach
# Frame 8: Final permanent destroyed wreck sprite
exp_frames_idx = [None, 3, 9, 18, 27, 36, 46, None]

death_frames = []

for i, f_num in enumerate(exp_frames_idx):
    if i == 0:
        # Critical shock flash
        f = base.copy()
        arr_f = np.array(f, dtype=float)
        m = arr_f[:, :, 3] > 0
        arr_f[m, :3] = np.clip(arr_f[m, :3] * 1.5 + 50, 0, 255)
        f = Image.fromarray(arr_f.astype(np.uint8))
        d = ImageDraw.Draw(f)
        # Small white impact core at turret collar
        d.ellipse([50, 16, 58, 24], fill=(255, 255, 255, 255))
        d.line([(45, 20), (63, 20)], fill=(255, 255, 220, 255), width=2)
        d.line([(54, 11), (54, 29)], fill=(255, 255, 220, 255), width=2)
    elif i in (1, 2):
        # Explosion tearing through alive sprite
        f = base.copy()
    else:
        # Fully transitioned to destroyed wreck sprite underneath
        f = wreck.copy()
        
    if f_num is not None:
        im_exp = Image.open(f'{ext_big}/{f_num}.png').convert('RGBA')
        # Scale to match mobile fortress scale (~0.62x)
        w_exp = int(im_exp.width * 0.62)
        h_exp = int(im_exp.height * 0.62)
        im_exp_scaled = im_exp.resize((w_exp, h_exp), Image.Resampling.LANCZOS)
        
        # Center explosion over turret breach (x=54, y=24)
        ex = 54 - w_exp // 2
        ey = 24 - h_exp // 2 - 4
        
        comp_layer = Image.new('RGBA', (W, H), (0, 0, 0, 0))
        comp_layer.paste(im_exp_scaled, (ex, ey))
        f.alpha_composite(comp_layer)
        
    death_frames.append(f)
    f.save(f'{OUT_DIR}/s_die1_{i+1}.png')

print('New authentic destruction frames generated!')

# Update master spritesheet with new authentic destruction frames
sheet = Image.open(f'{OUT_DIR}/enemy_13_mobile_fortress_spritesheet.png')
for col_idx, frm in enumerate(death_frames):
    sheet.paste(frm, (col_idx * W, 4 * H), frm)
sheet.save(f'{OUT_DIR}/enemy_13_mobile_fortress_spritesheet.png')
sheet.save(f'{BRAIN_DIR}/enemy_13_mobile_fortress_spritesheet.png')

# Save updated death GIF (1x and 3x)
def save_gif(frames, path, duration=110, scale=1):
    scaled = []
    for frm in frames:
        if scale > 1:
            im = frm.resize((frm.width * scale, frm.height * scale), Image.Resampling.NEAREST)
        else:
            im = frm
        scaled.append(im)
    scaled[0].save(path, save_all=True, append_images=scaled[1:], duration=duration, loop=0, disposal=2)

save_gif(death_frames, f'{OUT_DIR}/enemy_13_death_3x.gif', duration=110, scale=3)
save_gif(death_frames, f'{BRAIN_DIR}/enemy_13_death_authentic_3x.gif', duration=110, scale=3)

# -------------------------------------------------------------
# 2. MAP-VIEW BARRIER DEPLOYMENT ANIMATION (12 frames)
# Set on winter bridge lane:
# - Fortress advances (+X)
# - Reaches line, halts, drops plow
# - BuildGun_3 barrier deploys at x + 45
# - Zombies arrive and slam into barrier
# - Fortress fires siege barrages over barrier!
# -------------------------------------------------------------
bg_map = Image.open('artifacts/robots-vs-zombies-miniclip/play/level9/winter_map.jpg').convert('RGBA')
# Crop bridge deck area around lane 2 (x: 200..720, y: 250..370)
# Stage lane coordinates: y = 330
shadow_raw = Image.open(f'{EXT_DIR}/DefineSprite_2204_Shadow/1.png').convert('RGBA')

# Load BuildGun_3 barrier (bottom half with hazard stripes)
im_bg3_raw = Image.open(f'{EXT_DIR}/DefineSprite_2171_BuildGun_3/1.png').convert('RGBA')
# Crop barrier turret (hazard striped bunker)
barrier_crop = im_bg3_raw.crop((91, 166, 164, 256)) # 73x90
# Scale barrier to engine scale (0.5x)
bw = int(barrier_crop.width * 0.5)
bh = int(barrier_crop.height * 0.5)
barrier_sprite = barrier_crop.resize((bw, bh), Image.Resampling.LANCZOS)

# Load zombies
z1_sprite = Image.open('artifacts/robots-vs-zombies-miniclip/play/sprites/zombie_1_remaster_sprite.png').convert('RGBA').transpose(Image.FLIP_LEFT_RIGHT)
z3_sprite = Image.open('artifacts/robots-vs-zombies-miniclip/play/sprites/zombie_3_remaster_sprite.png').convert('RGBA').transpose(Image.FLIP_LEFT_RIGHT)
z4_sprite = Image.open('artifacts/robots-vs-zombies-miniclip/play/sprites/zombie_4_remaster_sprite.png').convert('RGBA').transpose(Image.FLIP_LEFT_RIGHT)

# Load fortress animation frames
fortress_walk1 = Image.open(f'{OUT_DIR}/walk_1.png')
fortress_walk2 = Image.open(f'{OUT_DIR}/walk_3.png')
fortress_deploy = Image.open(f'{OUT_DIR}/deploy_4.png')
fortress_fire1 = Image.open(f'{OUT_DIR}/s_attack1_2.png')
fortress_fire2 = Image.open(f'{OUT_DIR}/s_attack1_3.png')

# Engine scale for fortress is 0.5x
FW, FH = int(W * 0.5), int(H * 0.5)

def place_obj(canvas, spr, x, y, shadow=True):
    sw = int(spr.width * 0.85)
    sh = max(4, int(sw * 0.35))
    if shadow:
        s_im = shadow_raw.resize((sw, sh), Image.Resampling.LANCZOS)
        canvas.alpha_composite(s_im, (x - sw // 2, y - sh // 2))
    canvas.alpha_composite(spr, (x - spr.width // 2, y - spr.height))

map_frames = []

# Sequence: 12 frames
# F1: Fortress rolling at x=280
# F2: Fortress rolling at x=310
# F3: Fortress rolling at x=340
# F4: Fortress halts at x=350, drops ramming plow (hydraulic steam)
# F5: Barrier deploys at x=395 (x+45), dropping into deck
# F6: Barrier fully locked with hazard stripes; zombies appear at x=520, 580
# F7: Zombies slam into barrier; shield sparks; fortress locks twin cannons
# F8: Fortress fires top cannon! Muzzle flash & recoil over barrier
# F9: Fortress fires bottom cannon! Shell casing ejects, blast hits zombie front
# F10: Zombie staggered back; barrier holds firm
# F11: Smoke clears, fortress resets in battery behind barrier
# F12: Fortress locked in invincible frontline bunker stance

for frame_idx in range(12):
    frame_canvas = bg_map.copy()
    draw = ImageDraw.Draw(frame_canvas)
    lane_y = 330
    
    # 1. Fortress Position & State
    if frame_idx == 0:
        fx = 280
        f_spr = fortress_walk1.resize((FW, FH), Image.Resampling.LANCZOS)
    elif frame_idx == 1:
        fx = 310
        f_spr = fortress_walk2.resize((FW, FH), Image.Resampling.LANCZOS)
    elif frame_idx == 2:
        fx = 340
        f_spr = fortress_walk1.resize((FW, FH), Image.Resampling.LANCZOS)
    elif frame_idx == 3:
        fx = 350
        f_spr = fortress_deploy.resize((FW, FH), Image.Resampling.LANCZOS)
        # Hydraulic steam venting
        draw.ellipse([fx + 10, lane_y - 6, fx + 24, lane_y + 2], fill=(220, 230, 240, 160))
    elif frame_idx in (4, 5, 6, 7):
        fx = 350
        f_spr = fortress_deploy.resize((FW, FH), Image.Resampling.LANCZOS)
    elif frame_idx == 8:
        fx = 350
        f_spr = fortress_fire1.resize((FW, FH), Image.Resampling.LANCZOS)
    elif frame_idx == 9:
        fx = 350
        f_spr = fortress_fire2.resize((FW, FH), Image.Resampling.LANCZOS)
    else: # 10, 11
        fx = 350
        f_spr = fortress_deploy.resize((FW, FH), Image.Resampling.LANCZOS)
        
    place_obj(frame_canvas, f_spr, fx, lane_y)
    
    # 2. Barrier Position (x = fx + 45 = 395)
    bx = 395
    if frame_idx == 4:
        # Descending / deploying
        place_obj(frame_canvas, barrier_sprite, bx, lane_y - 8, shadow=False)
        draw.line([(bx - 8, lane_y - 4), (bx + 8, lane_y - 4)], fill=(0, 230, 255, 200), width=2)
    elif frame_idx >= 5:
        # Fully locked down
        place_obj(frame_canvas, barrier_sprite, bx, lane_y, shadow=True)
        # Impact shield glow on zombie contact (frames 6, 7, 8)
        if frame_idx in (6, 7):
            draw.ellipse([bx + 10, lane_y - 35, bx + 22, lane_y - 5], fill=(0, 200, 255, 120))
            draw.point((bx + 18, lane_y - 20), fill=(255, 255, 255, 255))
            draw.point((bx + 19, lane_y - 21), fill=(255, 255, 255, 255))
            
    # 3. Zombies Advancing
    # Walker z1
    z1_x = max(bx + 20, 620 - frame_idx * 28)
    place_obj(frame_canvas, z1_sprite, z1_x, lane_y)
    
    # Berserker z3
    if frame_idx >= 2:
        z3_x = max(bx + 50, 680 - (frame_idx - 2) * 32)
        place_obj(frame_canvas, z3_sprite, z3_x, lane_y - 20)
        
    # Bloated Tank z4
    if frame_idx >= 4:
        z4_x = max(bx + 90, 720 - (frame_idx - 4) * 20)
        place_obj(frame_canvas, z4_sprite, z4_x, lane_y + 10)
        
    # 4. Gun Salvo Shockwaves (frames 8, 9)
    if frame_idx == 8:
        # Cannon blast hits zombie 1
        draw.ellipse([z1_x - 6, lane_y - 24, z1_x + 6, lane_y - 12], fill=(255, 200, 50, 180))
    elif frame_idx == 9:
        # Zombie recoil flash
        draw.ellipse([z1_x - 10, lane_y - 28, z1_x + 10, lane_y - 8], fill=(255, 120, 20, 160))

    # Crop to active bridge section (x: 200..680, y: 220..370)
    bridge_crop = frame_canvas.crop((200, 220, 680, 370))
    map_frames.append(bridge_crop)

# Save Animated GIF (at 2x crisp nearest scale)
map_gif_2x = []
for mf in map_frames:
    m2 = mf.resize((mf.width * 2, mf.height * 2), Image.Resampling.NEAREST)
    map_gif_2x.append(m2)

gif_path = f'{OUT_DIR}/mobile_fortress_barrier_deploy_map_2x.gif'
map_gif_2x[0].save(gif_path, save_all=True, append_images=map_gif_2x[1:], duration=140, loop=0, disposal=2)
map_gif_2x[0].save(f'{BRAIN_DIR}/mobile_fortress_barrier_deploy_map_2x.gif', save_all=True, append_images=map_gif_2x[1:], duration=140, loop=0, disposal=2)
print('Map-view barrier deployment GIF saved:', gif_path)

# Save Sequenced Showcase Montage (6 selected key frames at 2x)
key_indices = [0, 2, 4, 6, 8, 11]
montage_w = (680 - 200) * 2
montage_h = (370 - 220) * 2
montage = Image.new('RGB', (montage_w, montage_h * len(key_indices) + len(key_indices) * 24), (20, 22, 26))
m_draw = ImageDraw.Draw(montage)

labels = [
    'Phase 1: Mobile Fortress Advancing Along Bridge Deck Lane',
    'Phase 2: Target Detected - Halting & Locking Front Ramming Plow',
    'Phase 3: Deploying Armored Barricade Barrier (BuildGun_3) at x + 45',
    'Phase 4: Zombie Horde Contacts Barrier - Shield Absorbs Assault',
    'Phase 5: High-Angle Siege Cannon Barrage Firing Over Protective Wall',
    'Phase 6: Fortified Frontline Defensive Chokepoint Held'
]

for idx, k_idx in enumerate(key_indices):
    y_pos = idx * (montage_h + 24) + 20
    m_draw.text((10, y_pos - 16), labels[idx], fill=(255, 215, 0))
    montage.paste(map_gif_2x[k_idx], (0, y_pos))

montage_path = f'{OUT_DIR}/mobile_fortress_barrier_deployment_showcase.png'
montage.save(montage_path)
montage.save(f'{BRAIN_DIR}/mobile_fortress_barrier_deployment_showcase.png')
print('Barrier deployment showcase saved:', montage_path)
