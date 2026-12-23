#!/usr/bin/env python3
"""
Generates complete sprite animation frames for Enemy_13 (Mobile Fortress).
Maintains authentic 1998 PC RTS pre-rendered 3D / 16-bit dithered raster style.
States generated:
- stand (4 frames)
- walk (6 frames)
- s_attack1 (8 frames)
- deploy (6 frames)
- death / s_die1 (8 frames)
"""
import os
import math
from PIL import Image, ImageDraw, ImageEnhance, ImageChops
import numpy as np

BASE_PATH = 'artifacts/robots-vs-zombies-miniclip/play/sprites/enemy_13_mobile_fortress_sprite.png'
OUT_DIR = 'artifacts/robots-vs-zombies-miniclip/play/sprites/enemy_13_anim'
os.makedirs(OUT_DIR, exist_ok=True)

base = Image.open(BASE_PATH).convert('RGBA')
W, H = base.size # 115, 60

# Palette definitions
CRIMSON_BASE = (104, 24, 36, 255)
CRIMSON_MID  = (192, 40, 60, 255)
CRIMSON_HIGH = (240, 80, 95, 255)
IRON_DARK    = (20, 24, 28, 255)
IRON_MID     = (48, 56, 64, 255)
IRON_LIGHT   = (90, 105, 120, 255)
SPECULAR     = (255, 255, 255, 255)
CYAN_GLOW    = (0, 230, 255, 255)
CYAN_BRIGHT  = (180, 250, 255, 255)
FLASH_WHITE  = (255, 255, 245, 255)
FLASH_YELLOW = (255, 235, 70, 255)
FLASH_ORANGE = (255, 130, 20, 255)
FLASH_RED    = (200, 30, 15, 255)
EMBER_RED    = (220, 50, 20, 255)
SMOKE_DARK   = (30, 32, 35, 200)
SMOKE_MID    = (70, 75, 80, 160)
SMOKE_LIGHT  = (130, 135, 140, 110)

def draw_exhaust_wisp(draw, x, y, size=1.0, alpha=140):
    col = (SMOKE_LIGHT[0], SMOKE_LIGHT[1], SMOKE_LIGHT[2], int(alpha))
    col_d = (SMOKE_MID[0], SMOKE_MID[1], SMOKE_MID[2], int(alpha * 0.8))
    r = int(2 * size)
    draw.ellipse([x - r, y - r, x + r, y + r], fill=col)
    draw.ellipse([x - r - 1, y - r - 1, x, y], fill=col_d)

def draw_muzzle_flash(draw, cx, cy, radius=6):
    for r in range(radius, 0, -1):
        frac = r / radius
        if frac > 0.7:
            c = FLASH_ORANGE
        elif frac > 0.4:
            c = FLASH_YELLOW
        else:
            c = FLASH_WHITE
        draw.ellipse([cx - r, cy - int(r*0.7), cx + r, cy + int(r*0.7)], fill=c)
    # spikes
    draw.line([(cx - radius - 2, cy), (cx + radius + 4, cy)], fill=FLASH_WHITE, width=1)
    draw.line([(cx, cy - radius - 1), (cx, cy + radius + 1)], fill=FLASH_YELLOW, width=1)

def draw_shell_casing(draw, x, y, angle=0):
    draw.rectangle([x, y, x + 2, y + 4], fill=(220, 180, 50, 255), outline=(130, 100, 20, 255))

# -------------------------------------------------------------
# 1. STAND ANIMATION (4 frames)
# -------------------------------------------------------------
stand_frames = []
for i in range(4):
    f = base.copy()
    draw = ImageDraw.Draw(f)
    # Visor pulse at (51, 8)
    v_col = CYAN_BRIGHT if i in (1, 2) else CYAN_GLOW
    draw.point((51, 8), fill=v_col)
    draw.point((52, 8), fill=v_col)
    
    # Smokestack wisps at x=11, y=10 and x=17, y=12
    if i == 0:
        draw_exhaust_wisp(draw, 10, 8, size=1.0, alpha=100)
    elif i == 1:
        draw_exhaust_wisp(draw, 9, 6, size=1.3, alpha=130)
        draw_exhaust_wisp(draw, 16, 9, size=0.9, alpha=90)
    elif i == 2:
        draw_exhaust_wisp(draw, 7, 4, size=1.6, alpha=110)
        draw_exhaust_wisp(draw, 14, 7, size=1.2, alpha=120)
    elif i == 3:
        draw_exhaust_wisp(draw, 6, 3, size=1.8, alpha=70)
        draw_exhaust_wisp(draw, 12, 6, size=1.4, alpha=90)
    
    stand_frames.append(f)
    f.save(f'{OUT_DIR}/stand_{i+1}.png')

# -------------------------------------------------------------
# 2. WALK ANIMATION (6 frames)
# Continuous track rotation and subtle hull bounce
# -------------------------------------------------------------
walk_frames = []
for i in range(6):
    f = base.copy()
    # vertical bounce: dip on frames 1, 4
    y_off = 1 if i in (1, 4) else 0
    if y_off > 0:
        # shift upper hull 1px down
        hull_crop = f.crop((0, 0, W, 42))
        f.paste((0, 0, 0, 0), (0, 0, W, 42))
        f.paste(hull_crop, (0, 1), hull_crop)
    
    draw = ImageDraw.Draw(f)
    # Track link pin animation along bottom (y=58, x from 10 to 100)
    # Tread pin spacing is approx 6px
    shift = (i * 2) % 6
    for px in range(12 + shift, 98, 6):
        draw.point((px, 58), fill=IRON_LIGHT)
        draw.point((px + 1, 58), fill=SPECULAR)
        draw.point((px + 2, 58), fill=IRON_DARK)
    
    # Smokestack rhythmic exhaust puffs
    puff_x = 10 - i * 2
    puff_y = 8 - i * 1
    draw_exhaust_wisp(draw, puff_x, puff_y, size=1.2 + i*0.2, alpha=max(40, 160 - i*20))
    
    walk_frames.append(f)
    f.save(f'{OUT_DIR}/walk_{i+1}.png')

# -------------------------------------------------------------
# 3. S_ATTACK1 ANIMATION (8 frames)
# Staggered twin siege cannon recoil and muzzle flash
# -------------------------------------------------------------
attack_frames = []

# Crop individual barrels to animate recoil
# Top barrel: x: 62..112, y: 16..22
# Bottom barrel: x: 62..112, y: 22..28
top_barrel = base.crop((62, 16, 112, 22))
bottom_barrel = base.crop((62, 22, 112, 28))

for i in range(8):
    f = base.copy()
    draw = ImageDraw.Draw(f)
    
    # Frame 0: Anticipation (charging visor)
    if i == 0:
        draw.point((51, 8), fill=(255, 255, 255, 255))
        draw.point((52, 8), fill=CYAN_BRIGHT)
    
    # Frame 1: Top Cannon FIRE!
    elif i == 1:
        # Clear top barrel area and paste recoiled -6px
        f.paste((0, 0, 0, 0), (62, 16, 112, 22))
        f.paste(top_barrel, (56, 16), top_barrel)
        # Muzzle flash at barrel tip (106, 19)
        draw_muzzle_flash(draw, 113, 19, radius=8)
        # Recoil dust
        draw.ellipse([100, 56, 114, 59], fill=(200, 200, 190, 120))
    
    # Frame 2: Top recovering (-3px), Bottom Cannon FIRE!
    elif i == 2:
        # Top barrel at -3px
        f.paste((0, 0, 0, 0), (62, 16, 112, 22))
        f.paste(top_barrel, (59, 16), top_barrel)
        # Ejected casing from top cannon
        draw_shell_casing(draw, 68, 11)
        # Bottom barrel recoiled -6px
        f.paste((0, 0, 0, 0), (62, 22, 112, 28))
        f.paste(bottom_barrel, (56, 22), bottom_barrel)
        # Muzzle flash at bottom barrel tip (106, 25)
        draw_muzzle_flash(draw, 113, 25, radius=8)
        # Top muzzle smoke
        draw_exhaust_wisp(draw, 110, 19, size=1.5, alpha=160)
    
    # Frame 3: Bottom in full recoil (-6px), Top back in battery
    elif i == 3:
        # Bottom barrel at -6px
        f.paste((0, 0, 0, 0), (62, 22, 112, 28))
        f.paste(bottom_barrel, (56, 22), bottom_barrel)
        # Bottom muzzle flash dissipating to bright smoke
        draw.ellipse([110, 23, 118, 27], fill=FLASH_ORANGE)
        draw_exhaust_wisp(draw, 116, 24, size=2.0, alpha=180)
        draw_exhaust_wisp(draw, 114, 19, size=1.8, alpha=120)
        draw_shell_casing(draw, 73, 13)
    
    # Frame 4: Bottom recovering (-3px), ejecting second casing
    elif i == 4:
        # Bottom barrel at -3px
        f.paste((0, 0, 0, 0), (62, 22, 112, 28))
        f.paste(bottom_barrel, (59, 22), bottom_barrel)
        draw_shell_casing(draw, 68, 16)
        draw_exhaust_wisp(draw, 117, 24, size=2.2, alpha=130)
        draw_exhaust_wisp(draw, 116, 19, size=1.9, alpha=90)
    
    # Frame 5: Barrels in battery, smoke drifts
    elif i == 5:
        draw_exhaust_wisp(draw, 118, 23, size=2.4, alpha=90)
        draw_exhaust_wisp(draw, 116, 18, size=2.0, alpha=60)
        draw_shell_casing(draw, 74, 20)
    
    # Frame 6: Settling
    elif i == 6:
        draw_exhaust_wisp(draw, 119, 22, size=2.5, alpha=50)
    
    # Frame 7: Neutral battery
    elif i == 7:
        pass
        
    attack_frames.append(f)
    f.save(f'{OUT_DIR}/s_attack1_{i+1}.png')

# -------------------------------------------------------------
# 4. DEPLOY / Q_ATTACK1 ANIMATION (6 frames)
# Hydraulic lock, ramming plow anchors into road, fortress stance
# -------------------------------------------------------------
deploy_frames = []
plow_crop = base.crop((84, 34, 115, 60))

for i in range(6):
    f = base.copy()
    draw = ImageDraw.Draw(f)
    
    # Plow drops down 2-3px to lock into asphalt
    plow_y_off = min(3, i)
    f.paste((0, 0, 0, 0), (84, 34, 115, 60))
    f.paste(plow_crop, (84, 34 + plow_y_off), plow_crop)
    
    # Hydraulic steam blast under outriggers (x=80..95, y=50)
    if i in (2, 3):
        draw_exhaust_wisp(draw, 88, 52, size=1.4, alpha=160)
        draw_exhaust_wisp(draw, 96, 52, size=1.2, alpha=140)
    
    # In frames 4, 5: Deployed fortress suppression firing
    if i == 4:
        draw_muzzle_flash(draw, 113, 19, radius=6)
    elif i == 5:
        draw_muzzle_flash(draw, 113, 25, radius=6)
        draw_exhaust_wisp(draw, 114, 19, size=1.5, alpha=120)
    
    # Barricade ground anchor sparks
    if i >= 2:
        draw.point((108, 59), fill=FLASH_YELLOW)
        draw.point((112, 59), fill=FLASH_ORANGE)
    
    deploy_frames.append(f)
    f.save(f'{OUT_DIR}/deploy_{i+1}.png')

# -------------------------------------------------------------
# 5. S_DIE1 / DEATH ANIMATION (8 frames)
# Internal explosion -> massive fireball -> blackened charred hulk
# -------------------------------------------------------------
death_frames = []

# Pre-generate blackened burnt wreck chassis (matches Enemy_4/6 wreck style)
wreck = base.copy()
arr_w = np.array(wreck, dtype=float)
# Crush colors to charred dark iron / soot
alpha_mask = arr_w[:, :, 3] > 0
arr_w[alpha_mask, 0] = arr_w[alpha_mask, 0] * 0.15 + 15
arr_w[alpha_mask, 1] = arr_w[alpha_mask, 1] * 0.15 + 16
arr_w[alpha_mask, 2] = arr_w[alpha_mask, 2] * 0.15 + 18
wreck_base = Image.fromarray(np.clip(arr_w, 0, 255).astype(np.uint8))

for i in range(8):
    # Frame 0: Damage shock flash (white-hot silhouette)
    if i == 0:
        f = base.copy()
        arr_f = np.array(f, dtype=float)
        m = arr_f[:, :, 3] > 0
        arr_f[m, :3] = np.clip(arr_f[m, :3] * 1.6 + 60, 0, 255)
        f = Image.fromarray(arr_f.astype(np.uint8))
        draw = ImageDraw.Draw(f)
        draw_muzzle_flash(draw, 55, 25, radius=12)
    
    # Frame 1: Core rupture blast (bright expanding fireball)
    elif i == 1:
        f = base.copy()
        draw = ImageDraw.Draw(f)
        for r in range(18, 0, -2):
            c = FLASH_WHITE if r < 6 else (FLASH_YELLOW if r < 12 else FLASH_ORANGE)
            draw.ellipse([55 - r, 25 - int(r*0.8), 55 + r, 25 + int(r*0.8)], fill=c)
    
    # Frame 2: Massive tearing fireball engulfing turret
    elif i == 2:
        f = wreck_base.copy()
        draw = ImageDraw.Draw(f)
        # Giant blast ball
        for r in range(26, 0, -3):
            c = FLASH_WHITE if r < 8 else (FLASH_YELLOW if r < 16 else (FLASH_ORANGE if r < 22 else FLASH_RED))
            draw.ellipse([58 - r, 22 - int(r*0.85), 58 + r, 22 + int(r*0.85)], fill=c)
        # Flying shrapnel sparks
        draw.line([(55, 20), (35, 5)], fill=FLASH_YELLOW, width=1)
        draw.line([(60, 20), (85, 8)], fill=FLASH_ORANGE, width=1)
    
    # Frame 3: Secondary ammo explosion & expanding black smoke
    elif i == 3:
        f = wreck_base.copy()
        draw = ImageDraw.Draw(f)
        draw_exhaust_wisp(draw, 45, 12, size=3.5, alpha=220)
        draw_exhaust_wisp(draw, 65, 10, size=4.0, alpha=230)
        draw_exhaust_wisp(draw, 80, 16, size=3.0, alpha=200)
        # lingering fiery core
        draw.ellipse([50, 18, 68, 30], fill=FLASH_ORANGE)
        draw.ellipse([54, 21, 64, 27], fill=FLASH_YELLOW)
    
    # Frame 4: Fire collapses into dense rolling soot
    elif i == 4:
        f = wreck_base.copy()
        draw = ImageDraw.Draw(f)
        draw_exhaust_wisp(draw, 42, 8, size=4.0, alpha=200)
        draw_exhaust_wisp(draw, 62, 6, size=4.5, alpha=210)
        draw_exhaust_wisp(draw, 78, 12, size=3.5, alpha=180)
        # glowing breaches
        draw.point((54, 24), fill=EMBER_RED)
        draw.point((55, 24), fill=FLASH_ORANGE)
        draw.point((60, 26), fill=EMBER_RED)
    
    # Frame 5: Charred hulk revealed with rising smoke
    elif i == 5:
        f = wreck_base.copy()
        draw = ImageDraw.Draw(f)
        draw_exhaust_wisp(draw, 48, 8, size=3.0, alpha=160)
        draw_exhaust_wisp(draw, 65, 6, size=3.5, alpha=170)
        # glowing embers
        draw.point((54, 24), fill=EMBER_RED)
        draw.point((62, 25), fill=EMBER_RED)
        draw.point((70, 26), fill=EMBER_RED)
    
    # Frame 6: Smoldering wreck
    elif i == 6:
        f = wreck_base.copy()
        draw = ImageDraw.Draw(f)
        draw_exhaust_wisp(draw, 52, 6, size=2.5, alpha=120)
        draw_exhaust_wisp(draw, 66, 4, size=2.8, alpha=130)
        draw.point((55, 24), fill=EMBER_RED)
        draw.point((62, 25), fill=EMBER_RED)
    
    # Frame 7: Final permanent smoldering charred hulk
    elif i == 7:
        f = wreck_base.copy()
        draw = ImageDraw.Draw(f)
        draw_exhaust_wisp(draw, 56, 4, size=2.0, alpha=80)
        draw.point((55, 24), fill=EMBER_RED)
        
    death_frames.append(f)
    f.save(f'{OUT_DIR}/s_die1_{i+1}.png')

print('All 32 animation frames successfully generated and saved!')

# -------------------------------------------------------------
# 6. MASTER SPRITESHEET COMPILATION
# Rows:
# Row 1: Stand (4 frames)
# Row 2: Walk (6 frames)
# Row 3: Attack (8 frames)
# Row 4: Deploy (6 frames)
# Row 5: Death (8 frames)
# -------------------------------------------------------------
MAX_COLS = 8
sheet_w = MAX_COLS * W
sheet_h = 5 * H
sheet = Image.new('RGBA', (sheet_w, sheet_h), (0, 0, 0, 0))

rows = [
    ('Stand', stand_frames),
    ('Walk', walk_frames),
    ('Attack', attack_frames),
    ('Deploy', deploy_frames),
    ('Death', death_frames),
]

for row_idx, (name, frames) in enumerate(rows):
    for col_idx, frm in enumerate(frames):
        sheet.paste(frm, (col_idx * W, row_idx * H), frm)

sheet_path = f'{OUT_DIR}/enemy_13_mobile_fortress_spritesheet.png'
sheet.save(sheet_path)
print('Master spritesheet saved:', sheet_path)

# -------------------------------------------------------------
# 7. ANIMATED GIF EXPORTS (1x and 3x crisp)
# -------------------------------------------------------------
def save_gif(frames, path, duration=100, scale=1):
    scaled = []
    for frm in frames:
        if scale > 1:
            im = frm.resize((frm.width * scale, frm.height * scale), Image.Resampling.NEAREST)
        else:
            im = frm
        scaled.append(im)
    scaled[0].save(path, save_all=True, append_images=scaled[1:], duration=duration, loop=0, disposal=2)

save_gif(stand_frames, f'{OUT_DIR}/enemy_13_stand_3x.gif', duration=120, scale=3)
save_gif(walk_frames, f'{OUT_DIR}/enemy_13_walk_3x.gif', duration=90, scale=3)
save_gif(attack_frames, f'{OUT_DIR}/enemy_13_attack_3x.gif', duration=75, scale=3)
save_gif(deploy_frames, f'{OUT_DIR}/enemy_13_deploy_3x.gif', duration=100, scale=3)
save_gif(death_frames, f'{OUT_DIR}/enemy_13_death_3x.gif', duration=110, scale=3)
print('State GIFs saved.')

# -------------------------------------------------------------
# 8. MASTER SHOWCASE MONTAGE (Labeled with dark background)
# -------------------------------------------------------------
pad_x = 10
pad_y = 24
cell_w = W * 3
cell_h = H * 3
showcase_w = MAX_COLS * cell_w + pad_x * 2
showcase_h = 5 * (cell_h + pad_y) + pad_y

showcase = Image.new('RGB', (showcase_w, showcase_h), (24, 26, 30))
s_draw = ImageDraw.Draw(showcase)

for row_idx, (name, frames) in enumerate(rows):
    base_y = pad_y + row_idx * (cell_h + pad_y)
    s_draw.text((pad_x, base_y - 18), f'State: {name} ({len(frames)} frames)', fill=(255, 215, 0))
    for col_idx, frm in enumerate(frames):
        bx = pad_x + col_idx * cell_w
        by = base_y
        # Draw cell border
        s_draw.rectangle([bx - 1, by - 1, bx + cell_w, by + cell_h], outline=(50, 55, 65))
        # Upscale frame 3x nearest
        frm_3x = frm.resize((cell_w, cell_h), Image.Resampling.NEAREST)
        showcase.paste(frm_3x, (bx, by), frm_3x)
        s_draw.text((bx + 4, by + 4), f'#{col_idx+1}', fill=(180, 190, 200))

showcase_path = f'{OUT_DIR}/enemy_13_animation_showcase_3x.png'
showcase.save(showcase_path)
showcase.save('/Users/alfa04/.gemini/antigravity/brain/4af8a8cd-ae6a-4c2d-85f8-c494b4addf4c/enemy_13_animation_showcase_3x.png')
print('Showcase saved to:', showcase_path)
