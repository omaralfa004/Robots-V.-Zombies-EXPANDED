#!/usr/bin/env python3
"""
Builds the complete animation suite for the Campaign 2 Boss (Siberian Monstrosity)
in play/sprites/siberian_monstrosity/ unified to the gritty, slightly muted 1x
pixel-art style of Walk & Death (200x144 cells, GROUND_Y = 131, CORE_X = 130.2).
"""
from pathlib import Path
import numpy as np
from PIL import Image, ImageDraw

ROOT = Path("/Users/alfa04/Desktop/R.V.Z - REA/artifacts/robots-vs-zombies-miniclip")
OUT_DIR = ROOT / "play" / "sprites" / "siberian_monstrosity"
BRAIN = Path("/Users/alfa04/.gemini/antigravity/brain/da3382ed-0d02-42b6-ba43-0bd074e54688")
BRAIN_OLD = Path("/Users/alfa04/.gemini/antigravity/brain/abed6d65-2635-4700-bbe5-959f5e63e8da")

WALK1_SRC = BRAIN / "siberian_monstrosity_walk_sheet_1797124536879.jpg"
WALK2_SRC = BRAIN / "sm_walk_sheet_4x2_1797126480025.jpg"
DEATH1_SRC = BRAIN / "siberian_monstrosity_death_sheet_1797124525767.jpg"
DEATH2_SRC = BRAIN / "siberian_monstrosity_death_part2_sheet_1797126472101.jpg"

CW, CH = 200, 144
GROUND_Y = 131
CORE_X = 130.2
TARGET_H = 110


def key_magenta_cell(cell_rgb: Image.Image) -> Image.Image:
    """Remove #FF00FF background (including enclosed armpit/chain pockets) + perimeter despill."""
    arr = np.array(cell_rgb.convert("RGB"), dtype=np.float32)
    r, g, b = arr[:, :, 0], arr[:, :, 1], arr[:, :, 2]
    mag_dist = np.sqrt((255.0 - r) ** 2 + g ** 2 + (255.0 - b) ** 2)
    bg_mask = (mag_dist < 115.0) | ((np.minimum(r, b) - g) > 55.0)

    p = np.pad(bg_mask, 2, mode="constant", constant_values=True)
    near_bg = (~bg_mask) & (
        p[:-4, 2:-2] | p[4:, 2:-2] | p[2:-2, :-4] | p[2:-2, 4:]
        | p[1:-3, 2:-2] | p[3:-1, 2:-2] | p[2:-2, 1:-3] | p[2:-2, 3:-1]
    )
    mag_excess = np.maximum(0.0, np.minimum(r, b) - g)
    despill = near_bg & (mag_excess > 12.0)
    r = np.where(despill, np.maximum(0, r - mag_excess * 0.92), r)
    b = np.where(despill, np.maximum(0, b - mag_excess * 0.92), b)

    alpha = np.where(bg_mask, 0.0, 255.0)
    alpha = np.where(near_bg & (mag_dist < 120.0), np.clip((mag_dist - 70.0) / 50.0, 0.0, 1.0) * 255.0, alpha)
    rgba = np.dstack([np.clip(r, 0, 255), np.clip(g, 0, 255), np.clip(b, 0, 255), np.clip(alpha, 0, 255)]).astype(np.uint8)
    return Image.fromarray(rgba)


def slice_4x2_normalized(src_path: Path, scale_ref_h: float = None):
    """Slice 4x2 sheet, compute single isotropic scale, and ground-lock to (CORE_X, GROUND_Y)."""
    im = Image.open(src_path).convert("RGB")
    sw, sh = im.size
    gw, gh = sw // 4, sh // 2

    raw_cells = []
    for r in range(2):
        for c in range(4):
            cell = im.crop((c * gw, r * gh, (c + 1) * gw, (r + 1) * gh))
            rgba = key_magenta_cell(cell)
            arr = np.array(rgba)
            ys, xs = np.where(arr[:, :, 3] > 80)
            cropped = rgba.crop((int(xs.min()), int(ys.min()), int(xs.max()) + 1, int(ys.max()) + 1))
            raw_cells.append(cropped)

    ref_h = scale_ref_h if scale_ref_h is not None else float(raw_cells[0].height)
    scale = TARGET_H / ref_h

    frames = []
    for cr in raw_cells:
        nw = max(1, int(round(cr.width * scale)))
        nh = max(1, int(round(cr.height * scale)))
        rs = cr.resize((nw, nh), Image.Resampling.NEAREST)
        arr = np.array(rs)
        arr[:, :, 3] = np.where(arr[:, :, 3] >= 115, 255, 0)
        rs_crisp = Image.fromarray(arr)

        ys, xs = np.where(arr[:, :, 3] > 0)
        cx_local = float(xs.mean())
        bottom_local = int(ys.max())

        px = max(0, min(CW - nw, int(round(CORE_X - cx_local))))
        py = max(0, min(CH - nh, int(round(GROUND_Y - bottom_local))))

        canvas = Image.new("RGBA", (CW, CH), (0, 0, 0, 0))
        canvas.alpha_composite(rs_crisp, (px, py))
        frames.append(canvas)
    return frames, ref_h


def restyle_to_walk_look(frames, walk_ref: Image.Image, pixel_factor: float = 0.80):
    """Match Ground Smash / Stand to Walk's muted palette and chunky 1x pixelation."""
    ref_arr = np.array(walk_ref).astype(np.float32)
    ref_m = ref_arr[:, :, 3] > 128
    ref_mean = ref_arr[ref_m, :3].mean(axis=0)
    ref_std = ref_arr[ref_m, :3].std(axis=0)

    f0_arr = np.array(frames[0]).astype(np.float32)
    f0_m = f0_arr[:, :, 3] > 128
    src_mean = f0_arr[f0_m, :3].mean(axis=0)
    src_std = np.maximum(1e-3, f0_arr[f0_m, :3].std(axis=0))

    pw, ph = int(round(CW * pixel_factor)), int(round(CH * pixel_factor))
    styled = []
    for fr in frames:
        # Step 1: pixelate via downsample -> NEAREST back to 200x144
        px_im = fr.resize((pw, ph), Image.Resampling.BILINEAR).resize((CW, CH), Image.Resampling.NEAREST)
        arr = np.array(px_im).astype(np.float32)
        arr[:, :, 3] = np.where(arr[:, :, 3] >= 115, 255.0, 0.0)
        m = arr[:, :, 3] > 0

        # Preserve bright white snow/ice burst pixels while matching monster body to Walk palette
        lum = (0.3 * arr[:, :, 0] + 0.59 * arr[:, :, 1] + 0.11 * arr[:, :, 2]) / 255.0
        is_bright_vfx = m & (lum > 0.84)
        body_m = m & (~is_bright_vfx)

        for c in range(3):
            mapped = (arr[body_m, c] - src_mean[c]) * (ref_std[c] / src_std[c]) + ref_mean[c]
            arr[body_m, c] = np.clip(mapped, 0, 255)
        styled.append(Image.fromarray(arr.astype(np.uint8)))
    return styled


def build_stand_frames(smash_f0_styled: Image.Image):
    """Build 8-frame idle breathing + eye/node pulse anchored to restyled smash f0."""
    arr0 = np.array(smash_f0_styled).astype(np.float32)
    r, g, b, a = arr0[:, :, 0], arr0[:, :, 1], arr0[:, :, 2], arr0[:, :, 3]
    lum = (0.3 * r + 0.59 * g + 0.11 * b) / 255.0
    node_mask = (a > 128) & (lum > 0.60) & (r > b + 8)
    pulse_curve = [0.0, 0.25, 0.65, 0.95, 1.0, 0.80, 0.45, 0.15]
    dy_curve = [0, 0, -1, -1, -1, -1, 0, 0]

    frames = []
    for i in range(8):
        p = pulse_curve[i]
        dy = dy_curve[i]
        cur = arr0.copy()
        cur[node_mask, 0] = np.clip(cur[node_mask, 0] + 18 * p, 0, 255)
        cur[node_mask, 1] = np.clip(cur[node_mask, 1] + 18 * p, 0, 255)
        cur[node_mask, 2] = np.clip(cur[node_mask, 2] + 8 * p, 0, 255)
        fr = Image.fromarray(cur.astype(np.uint8))
        if dy != 0:
            upper = fr.crop((0, 0, CW, GROUND_Y - 12))
            lower = fr.crop((0, GROUND_Y - 12, CW, CH))
            can = Image.new("RGBA", (CW, CH), (0, 0, 0, 0))
            can.alpha_composite(lower, (0, GROUND_Y - 12))
            can.alpha_composite(upper, (0, dy))
            fr = can
        frames.append(fr)
    return frames


def make_strip(frames):
    strip = Image.new("RGBA", (CW * len(frames), CH), (0, 0, 0, 0))
    for i, fr in enumerate(frames):
        strip.alpha_composite(fr, (i * CW, 0))
    return strip


def main():
    # 1. Walk: 12-frame extended heavy stride (interleaving Walk1 + Walk2 half-steps)
    w1, ref_h = slice_4x2_normalized(WALK1_SRC)
    w2, _ = slice_4x2_normalized(WALK2_SRC, scale_ref_h=ref_h)
    walk_12f = [w1[0], w2[0], w1[1], w2[1], w1[2], w2[2], w1[3], w2[3], w1[4], w1[5], w1[6], w1[7]]

    # 2. Death: 12-frame extended collapse (Death1 f0..f3 stagger->kneel + Death2 f0..f7 slam->corpse)
    d1, d_ref_h = slice_4x2_normalized(DEATH1_SRC)
    # Match Death2 scale to Death1 f3 (kneeling height)
    im_d2 = Image.open(DEATH2_SRC).convert("RGB")
    c0_d2 = key_magenta_cell(im_d2.crop((0, 0, im_d2.width // 4, im_d2.height // 2)))
    ys_d2, _ = np.where(np.array(c0_d2)[:, :, 3] > 80)
    d1_f3_ys, _ = np.where(np.array(d1[3])[:, :, 3] > 20)
    d1_f3_h = int(d1_f3_ys.max() - d1_f3_ys.min() + 1)
    d2_scale_ref = float(ys_d2.max() - ys_d2.min() + 1) * (TARGET_H / float(d1_f3_h))
    d2, _ = slice_4x2_normalized(DEATH2_SRC, scale_ref_h=d2_scale_ref)
    death_12f = d1[:4] + d2

    # 3. Ground Smash (12f) & Stand (8f) restyled to match Walk & Death pixelation + muted palette
    smash_raw_sh = Image.open(OUT_DIR / "ground_smash_sheet.png").convert("RGBA")
    smash_raw = [smash_raw_sh.crop((i * CW, 0, (i + 1) * CW, CH)) for i in range(12)]
    smash_12f = restyle_to_walk_look(smash_raw, w1[0], pixel_factor=0.80)
    stand_8f = build_stand_frames(smash_12f[0])

    # Save discrete sheets
    make_strip(stand_8f).save(OUT_DIR / "stand_sheet.png")
    make_strip(walk_12f).save(OUT_DIR / "walk_sheet.png")
    make_strip(smash_12f).save(OUT_DIR / "ground_smash_sheet.png")
    make_strip(death_12f).save(OUT_DIR / "death_sheet.png")

    d_last = np.array(death_12f[-1])
    ys, xs = np.where(d_last[:, :, 3] > 20)
    death_12f[-1].crop((int(xs.min()), int(ys.min()), int(xs.max()) + 1, int(ys.max()) + 1)).save(OUT_DIR / "casualty_1x.png")

    # 8x4 combined atlas (key frames)
    walk_8f = [walk_12f[i] for i in [0, 1, 3, 4, 6, 8, 10, 11]]
    smash_8f = [smash_12f[i] for i in [0, 1, 2, 3, 4, 5, 7, 11]]
    death_8f = [death_12f[i] for i in [0, 1, 3, 5, 6, 8, 10, 11]]
    atlas = Image.new("RGBA", (CW * 8, CH * 4), (0, 0, 0, 0))
    for r_idx, row_frames in enumerate([stand_8f, walk_8f, smash_8f, death_8f]):
        atlas.alpha_composite(make_strip(row_frames), (0, r_idx * CH))
    atlas.save(OUT_DIR / "sheet.png")

    # Contact sheet preview
    board = Image.new("RGBA", (CW * 12, CH * 4 + 64), (28, 32, 38, 255))
    dr = ImageDraw.Draw(board)
    for r_idx, (lbl, row_frames) in enumerate([
        ("STAND (8f)", stand_8f),
        ("WALK (12f)", walk_12f),
        ("GROUND SMASH (12f - Walk/Death Style)", smash_12f),
        ("DEATH (12f)", death_12f),
    ]):
        ry = r_idx * (CH + 16)
        dr.text((8, ry + 2), lbl, fill=(240, 220, 145, 255))
        for c_idx, fr in enumerate(row_frames):
            board.alpha_composite(fr, (c_idx * CW, ry + 14))
        dr.line([(0, ry + 14 + GROUND_Y), (CW * 12, ry + 14 + GROUND_Y)], fill=(80, 180, 255, 90))
    board.save(BRAIN / "siberian_monstrosity_animations_sheet.png")

    def save_gif(frames_list, path, dur=105):
        gfs = []
        for fr in frames_list:
            bg = Image.new("RGBA", (CW, CH), (34, 40, 48, 255))
            bg.alpha_composite(fr)
            gfs.append(bg.convert("RGB").resize((CW * 2, CH * 2), Image.Resampling.NEAREST))
        gfs[0].save(path, save_all=True, append_images=gfs[1:], duration=dur, loop=0)

    save_gif(stand_8f, BRAIN / "siberian_monstrosity_stand.gif", 125)
    save_gif(walk_12f, BRAIN / "siberian_monstrosity_walk.gif", 95)
    save_gif(smash_12f, BRAIN / "siberian_monstrosity_smash.gif", 115)
    save_gif(death_12f, BRAIN / "siberian_monstrosity_death.gif", 115)
    print("Saved unified 12f Walk, 12f Death, 12f Ground Smash, 8f Stand + GIFs.")


if __name__ == "__main__":
    main()
