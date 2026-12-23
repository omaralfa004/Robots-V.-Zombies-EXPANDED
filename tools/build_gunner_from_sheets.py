#!/usr/bin/env python3
"""
Slices, chroma-unmixes, scale-normalizes, and ground-aligns the generated
4x2 Gunner (Enemy_1) sprite sheets into engine-ready RGBA frames, spritesheet,
casualty sprite, and 3x preview GIFs/showcase.
"""

import os
import shutil
import numpy as np
from PIL import Image, ImageDraw, ImageEnhance

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), ".."))
PLAY_SPRITES = os.path.join(ROOT, "play", "sprites")
OUT_DIR = os.path.join(PLAY_SPRITES, "enemy_1_anim")
BRAIN_ARTIFACTS = "/Users/alfa04/.gemini/antigravity/brain/7bcc6382-e322-43fd-9e1f-8e02bc84f410"

WALK_SHEET = os.path.join(BRAIN_ARTIFACTS, "gunner_walk_sheet_1794520272810.jpg")
ATTACK_SHEET = os.path.join(BRAIN_ARTIFACTS, "gunner_attack_sheet_1794520273976.jpg")
DEATH_SHEET = os.path.join(BRAIN_ARTIFACTS, "gunner_death_sheet_v3_1794520326258.jpg")
BASE_SPRITE_PATH = os.path.join(PLAY_SPRITES, "enemy_1_blue_sprite.png")

CANVAS_W, CANVAS_H = 68, 60
GROUND_Y = 54  # Consistent deck baseline in 68x60 canvas
CENTER_X = 30  # Consistent horizontal anchor


def unmix_magenta_cell(cell_img):
    """True chroma-unmixing for #FF00FF magenta background (handles JPEG compression)."""
    img = cell_img.convert("RGBA")
    arr = np.array(img, dtype=np.float32)
    r, g, b, a = arr[:, :, 0], arr[:, :, 1], arr[:, :, 2], arr[:, :, 3]

    magenta_excess = np.minimum(r - g, b - g)
    out = np.zeros_like(arr)

    # Pure background
    bg_mask = (magenta_excess > 110) & (g < 115)
    # Fringe / anti-aliased edge
    edge_mask = (~bg_mask) & (magenta_excess > 24)
    # Solid foreground
    fg_mask = (~bg_mask) & (~edge_mask)

    out[fg_mask] = arr[fg_mask]

    if np.any(edge_mask):
        m = np.clip((magenta_excess[edge_mask] - 24.0) / 86.0, 0.0, 1.0)
        alpha = np.round(255.0 * (1.0 - m))
        keep = alpha >= 38
        denom = np.maximum(0.18, 1.0 - m)
        clean_r = np.clip(np.round((r[edge_mask] - 255.0 * m) / denom), 0, 255)
        clean_g = np.clip(np.round(g[edge_mask] / denom), 0, 255)
        clean_b = np.clip(np.round((b[edge_mask] - 255.0 * m) / denom), 0, 255)

        edge_rgba = np.stack([clean_r, clean_g, clean_b, np.where(keep, alpha, 0.0)], axis=-1)
        out[edge_mask] = edge_rgba

    res = Image.fromarray(out.astype(np.uint8), "RGBA")
    # Remove isolated 1-2px JPEG dust
    res_arr = np.array(res)
    alpha_ch = res_arr[:, :, 3]
    # Simple neighbor check to drop isolated 1px specks
    pad = np.pad(alpha_ch > 30, 1, mode="constant")
    nbrs = (
        pad[:-2, :-2].astype(int) + pad[:-2, 1:-1].astype(int) + pad[:-2, 2:].astype(int) +
        pad[1:-1, :-2].astype(int) + pad[1:-1, 2:].astype(int) +
        pad[2:, :-2].astype(int) + pad[2:, 1:-1].astype(int) + pad[2:, 2:].astype(int)
    )
    res_arr[nbrs == 0] = 0
    res = Image.fromarray(res_arr, "RGBA")

    bbox = res.getbbox()
    if bbox:
        res = res.crop(bbox)
    return res


def slice_4x2_sheet(sheet_path):
    """Slices a 4x2 sprite sheet along minimum-foreground valleys so no limbs are clipped."""
    im = Image.open(sheet_path).convert("RGBA")
    arr = np.array(im)
    red, grn, blu = arr[:, :, 0].astype(int), arr[:, :, 1].astype(int), arr[:, :, 2].astype(int)
    fg = np.minimum(red - grn, blu - grn) < 85

    h, w = fg.shape
    row_proj = fg.sum(axis=1)
    mid_y = int(np.argmin(row_proj[h // 2 - 90:h // 2 + 90]) + h // 2 - 90)

    cells = []
    for y0, y1 in [(0, mid_y), (mid_y, h)]:
        col_proj = fg[y0:y1, :].sum(axis=0)
        splits = [0]
        for k in [1, 2, 3]:
            approx = (w * k) // 4
            win = col_proj[max(0, approx - 90):min(w, approx + 90)]
            s = int(np.argmin(win) + max(0, approx - 90))
            splits.append(s)
        splits.append(w)

        for c in range(4):
            x0, x1 = splits[c], splits[c + 1]
            cell_crop = im.crop((x0, y0, x1, y1))
            cells.append(unmix_magenta_cell(cell_crop))

    return cells


def place_on_canvas(sprite, target_scale, align="bottom", dx=0, dy=0):
    """Downscales sprite cleanly and places it on the 68x60 canvas."""
    nw = max(1, round(sprite.width * target_scale))
    nh = max(1, round(sprite.height * target_scale))
    resized = sprite.resize((nw, nh), Image.Resampling.LANCZOS)

    # Slight contrast boost to match vanilla crispness
    rgb = ImageEnhance.Contrast(resized.convert("RGB")).enhance(1.08)
    r, g, b = rgb.split()
    _, _, _, a = resized.split()
    # Crisp alpha threshold for pixel-art sharpness
    a_arr = np.array(a)
    a_arr = np.where(a_arr < 64, 0, np.where(a_arr > 190, 255, a_arr)).astype(np.uint8)
    resized = Image.merge("RGBA", (r, g, b, Image.fromarray(a_arr)))

    canvas = Image.new("RGBA", (CANVAS_W, CANVAS_H), (0, 0, 0, 0))
    px = int(round(CENTER_X - nw / 2 + dx))
    if align == "bottom":
        py = int(round(GROUND_Y - nh + dy))
    else:
        py = int(round(GROUND_Y - nh + dy))
    canvas.alpha_composite(resized, (px, py))
    return canvas


def build_stand_frames(base_sprite):
    """4-frame combat idle using canonical enemy_1_blue_sprite.png."""
    frames = []
    # Subtle 1px breathing / visor pulse
    for i, (dy, visor_boost) in enumerate([(0, 1.0), (-1, 1.15), (-1, 1.25), (0, 1.05)]):
        canvas = Image.new("RGBA", (CANVAS_W, CANVAS_H), (0, 0, 0, 0))
        sp = base_sprite.copy()
        if visor_boost > 1.0:
            arr = np.array(sp, dtype=np.float32)
            # Subtle highlight on dusty rose-tan visor area (y: 6..12, x: 16..24)
            v_region = arr[6:12, 16:24]
            mask = (v_region[:, :, 3] > 100) & (v_region[:, :, 0] > 95)
            v_region[mask, :3] = np.clip(v_region[mask, :3] * visor_boost, 0, 255)
            sp = Image.fromarray(arr.astype(np.uint8), "RGBA")
        px = CENTER_X - sp.width // 2
        py = GROUND_Y - sp.height + dy
        canvas.alpha_composite(sp, (px, py))
        frames.append(canvas)
    return frames


def main():
    os.makedirs(OUT_DIR, exist_ok=True)
    base_sprite = Image.open(BASE_SPRITE_PATH).convert("RGBA")

    print("Slicing and unmixing Walk, Attack, and Death sheets...")
    walk_cells = slice_4x2_sheet(WALK_SHEET)
    attack_cells = slice_4x2_sheet(ATTACK_SHEET)
    death_cells = slice_4x2_sheet(DEATH_SHEET)

    # Calibrate scale from base_sprite height (45px) vs first attack frame height
    # Attack frame 1 is the neutral standing pose
    ref_h = attack_cells[0].height
    base_scale = base_sprite.height / float(ref_h)
    print(f"Calibrated scale: {base_scale:.4f} (cell ref_h={ref_h} -> {base_sprite.height}px)")

    # 1. Stand (4 frames)
    stand_frames = build_stand_frames(base_sprite)

    # 2. Walk (8 frames)
    # Subtle vertical bobbing on down/up poses while keeping feet planted on GROUND_Y
    walk_frames = []
    for idx, cell in enumerate(walk_cells):
        # Frame 2 & 6 are crouch/absorption (slightly shorter height -> bottom align naturally drops head!)
        walk_frames.append(place_on_canvas(cell, base_scale, align="bottom", dx=0, dy=0))

    # 3. Attack (8 frames)
    # Note: frames 2,3,5,6 have muzzle flash or smoke extending right/up, so align by left-edge/body!
    attack_frames = []
    f1_w = round(attack_cells[0].width * base_scale)
    f1_left = CENTER_X - f1_w // 2
    for idx, cell in enumerate(attack_cells):
        nw = max(1, round(cell.width * base_scale))
        nh = max(1, round(cell.height * base_scale))
        resized = cell.resize((nw, nh), Image.Resampling.LANCZOS)
        rgb = ImageEnhance.Contrast(resized.convert("RGB")).enhance(1.08)
        r, g, b = rgb.split()
        _, _, _, a = resized.split()
        a_arr = np.array(a)
        a_arr = np.where(a_arr < 64, 0, np.where(a_arr > 190, 255, a_arr)).astype(np.uint8)
        resized = Image.merge("RGBA", (r, g, b, Image.fromarray(a_arr)))

        canvas = Image.new("RGBA", (CANVAS_W, CANVAS_H), (0, 0, 0, 0))
        # Anchor left edge of back pauldron near f1_left so muzzle flash / smoke expands rightward!
        px = min(f1_left, CANVAS_W - nw)
        py = GROUND_Y - nh
        canvas.alpha_composite(resized, (px, py))
        attack_frames.append(canvas)

    # 4. Death (8 frames)
    # Fix frame 6 (index 5) orientation so body slams flat onto deck (shoulders left, feet right)
    f6 = death_cells[5]
    death_cells[5] = f6.rotate(-135, expand=True, resample=Image.Resampling.BICUBIC)

    death_frames = []
    for idx, cell in enumerate(death_cells):
        # Frames 1-3 upright/buckling, 4-5 airborne fall, 6-8 flat on deck
        dy = -3 if idx in (3, 4) else 0
        dx = -2 * idx if idx >= 2 else 0
        dx = max(-10, dx)
        death_frames.append(place_on_canvas(cell, base_scale, align="bottom", dx=dx, dy=dy))

    # Save discrete PNGs
    for i, f in enumerate(stand_frames, 1):
        f.save(os.path.join(OUT_DIR, f"stand_{i}.png"))
    for i, f in enumerate(walk_frames, 1):
        f.save(os.path.join(OUT_DIR, f"walk_{i}.png"))
    for i, f in enumerate(attack_frames, 1):
        f.save(os.path.join(OUT_DIR, f"s_attack1_{i}.png"))
    for i, f in enumerate(death_frames, 1):
        f.save(os.path.join(OUT_DIR, f"s_die1_{i}.png"))

    # Save dedicated casualty / death sprite (frame 8 tight cropped)
    casualty = death_frames[-1]
    bbox = casualty.getbbox()
    casualty_tight = casualty.crop(bbox) if bbox else casualty
    for path in [
        os.path.join(OUT_DIR, "enemy_1_death_sprite.png"),
        os.path.join(OUT_DIR, "enemy_1_casualty.png"),
        os.path.join(BRAIN_ARTIFACTS, "enemy_1_death_sprite.png"),
    ]:
        casualty_tight.save(path)

    # Build 3x Animated GIFs
    scale = 3
    fps = 10
    dur = int(1000 / fps)

    def save_gif(f_list, path, loop=0):
        scaled = [f.resize((f.width * scale, f.height * scale), Image.Resampling.NEAREST) for f in f_list]
        scaled[0].save(path, save_all=True, append_images=scaled[1:], duration=dur, loop=loop, disposal=2)

    save_gif(stand_frames, os.path.join(OUT_DIR, "enemy_1_stand_3x.gif"))
    save_gif(walk_frames, os.path.join(OUT_DIR, "enemy_1_walk_3x.gif"))
    save_gif(attack_frames, os.path.join(OUT_DIR, "enemy_1_attack_3x.gif"))
    save_gif(death_frames, os.path.join(OUT_DIR, "enemy_1_death_3x.gif"), loop=1)

    # Master Spritesheet (8 cols x 4 rows)
    sheet = Image.new("RGBA", (8 * CANVAS_W, 4 * CANVAS_H), (0, 0, 0, 0))
    for col, f in enumerate(stand_frames):
        sheet.alpha_composite(f, (col * CANVAS_W, 0 * CANVAS_H))
    for col, f in enumerate(walk_frames):
        sheet.alpha_composite(f, (col * CANVAS_W, 1 * CANVAS_H))
    for col, f in enumerate(attack_frames):
        sheet.alpha_composite(f, (col * CANVAS_W, 2 * CANVAS_H))
    for col, f in enumerate(death_frames):
        sheet.alpha_composite(f, (col * CANVAS_W, 3 * CANVAS_H))

    for path in [
        os.path.join(OUT_DIR, "enemy_1_spritesheet.png"),
        os.path.join(BRAIN_ARTIFACTS, "enemy_1_spritesheet.png"),
    ]:
        sheet.save(path)

    # 4-Quadrant All-States Preview GIF (3x)
    qw, qh = CANVAS_W * scale, CANVAS_H * scale
    comp_w, comp_h = qw * 2 + 30, qh * 2 + 60
    preview_frames = []
    for step in range(8):
        comp = Image.new("RGBA", (comp_w, comp_h), (22, 27, 34, 255))
        draw = ImageDraw.Draw(comp)
        draw.text((15, 8), "STAND (COMBAT IDLE)", fill=(147, 197, 253, 255))
        draw.text((qw + 25, 8), "WALK (8-FRAME STRIDE)", fill=(147, 197, 253, 255))
        draw.text((15, qh + 38), "ATTACK (2-BURST FIRE)", fill=(252, 211, 77, 255))
        draw.text((qw + 25, qh + 38), "DEATH (ROBOTIC DESTRUCTION)", fill=(248, 113, 113, 255))

        comp.alpha_composite(stand_frames[step % 4].resize((qw, qh), Image.Resampling.NEAREST), (15, 26))
        comp.alpha_composite(walk_frames[step].resize((qw, qh), Image.Resampling.NEAREST), (qw + 25, 26))
        comp.alpha_composite(attack_frames[step].resize((qw, qh), Image.Resampling.NEAREST), (15, qh + 56))
        comp.alpha_composite(death_frames[step].resize((qw, qh), Image.Resampling.NEAREST), (qw + 25, qh + 56))
        preview_frames.append(comp)

    preview_path = os.path.join(OUT_DIR, "enemy_1_all_states_preview_3x.gif")
    preview_frames[0].save(preview_path, save_all=True, append_images=preview_frames[1:],
                           duration=dur, loop=0, disposal=2)
    shutil.copy2(preview_path, os.path.join(BRAIN_ARTIFACTS, "enemy_1_all_states_preview_3x.gif"))

    # Showcase Contact Sheet (3x)
    showcase = sheet.resize((sheet.width * scale, sheet.height * scale), Image.Resampling.NEAREST)
    sc_bg = Image.new("RGBA", (showcase.width + 120, showcase.height + 60), (18, 22, 28, 255))
    sc_draw = ImageDraw.Draw(sc_bg)
    sc_draw.text((15, 10), "GUNNER (ENEMY_1) FINISHED ANIMATION SUITE (3X)", fill=(255, 255, 255, 255))
    sc_draw.text((15, 45 + 0 * CANVAS_H * scale), "STAND (1-4)", fill=(147, 197, 253, 255))
    sc_draw.text((15, 45 + 1 * CANVAS_H * scale), "WALK (1-8)", fill=(147, 197, 253, 255))
    sc_draw.text((15, 45 + 2 * CANVAS_H * scale), "ATTACK (1-8)", fill=(252, 211, 77, 255))
    sc_draw.text((15, 45 + 3 * CANVAS_H * scale), "DEATH (1-8)", fill=(248, 113, 113, 255))
    sc_bg.alpha_composite(showcase, (100, 40))

    sc_path = os.path.join(OUT_DIR, "enemy_1_animation_showcase_3x.png")
    sc_bg.save(sc_path)
    shutil.copy2(sc_path, os.path.join(BRAIN_ARTIFACTS, "enemy_1_animation_showcase_3x.png"))

    for g in ["enemy_1_stand_3x.gif", "enemy_1_walk_3x.gif", "enemy_1_attack_3x.gif", "enemy_1_death_3x.gif"]:
        shutil.copy2(os.path.join(OUT_DIR, g), os.path.join(BRAIN_ARTIFACTS, g))

    print("Done! Built all finished Gunner animations and previews.")


if __name__ == "__main__":
    main()
