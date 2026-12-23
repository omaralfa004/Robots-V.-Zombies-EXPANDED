#!/usr/bin/env python3
"""
Assembles the production 1x horizontal sprite strips for Campaign 2's Boss Brute (Zombie_9)
in play/sprites/brute_boss_winter/:
  - stand_sheet.png   (4 frames,  288x60) -> canonical Stand anchor
  - walk_sheet.png    (12 frames, 864x60) -> heavy 2-step bipedal stride (6f step 1 + 6f step 2, 8 fps / 1.50s cycle)
  - attack_sheet.png  (12 frames, 864x60) -> 8f smooth cleave + 4f controlled recovery (48 ticks / 2.00s cycle)
  - death_sheet.png   (8 frames,  576x60) -> headless forward collapse beside axe
  - casualty_1x.png                       -> tight-cropped final corpse frame
"""
from pathlib import Path
import numpy as np
from PIL import Image, ImageDraw

ROOT = Path("/Users/alfa04/Desktop/R.V.Z - REA/artifacts/robots-vs-zombies-miniclip")
OUT_DIR = ROOT / "play" / "sprites" / "brute_boss_winter"
BRAIN = Path("/Users/alfa04/.gemini/antigravity/brain/150efd83-15c6-406c-895d-54335d96ed5c")
SCRATCH = BRAIN / "scratch"

STAND_1X_PATH = SCRATCH / "boss_brute_stand_1x.png"
WALK_S1_PATH = BRAIN / "boss_brute_walk_sheet_v3_1797451181906.jpg"
WALK_S2_P2_PATH = BRAIN / "boss_brute_walk_part2_4x2_1797449439187.jpg"
WALK_S2_P3_PATH = BRAIN / "boss_brute_walk_part3_sheet_1797449487337.jpg"
ATTACK_P1_PATH = BRAIN / "boss_brute_cleave_8f_sheet_v3_1797451178877.jpg"
ATTACK_P2_PATH = BRAIN / "boss_brute_recovery_4x2_1797451225981.jpg"
DEATH_PATH = BRAIN / "boss_brute_death_1797449392451.jpg"

CW, CH = 72, 60
GROUND_Y = 55
CORE_X = 33.5
TARGET_H = 46.0


def key_magenta_cell(cell_rgb: Image.Image) -> Image.Image:
    """Remove #FF00FF background & pink compression halo while preserving dark crimson blood."""
    arr = np.array(cell_rgb.convert("RGB"), dtype=np.float32)
    r, g, b = arr[:, :, 0], arr[:, :, 1], arr[:, :, 2]
    mag_dist = np.sqrt((255.0 - r) ** 2 + g ** 2 + (255.0 - b) ** 2)
    is_magenta_hue = (np.minimum(r, b) - g) > 48.0
    bg_mask = (mag_dist < 125.0) | is_magenta_hue

    p = np.pad(bg_mask, 1, mode="constant", constant_values=True)
    near_bg = (~bg_mask) & (
        p[:-2, 1:-1] | p[2:, 1:-1] | p[1:-1, :-2] | p[1:-1, 2:]
        | p[:-2, :-2] | p[:-2, 2:] | p[2:, :-2] | p[2:, 2:]
    )
    mag_excess = np.maximum(0.0, np.minimum(r, b) - g)
    despill = near_bg & (mag_excess > 10.0)
    r = np.where(despill, np.maximum(0.0, r - mag_excess * 0.95), r)
    b = np.where(despill, np.maximum(0.0, b - mag_excess * 0.95), b)

    alpha = np.where(bg_mask, 0.0, 255.0)
    alpha = np.where(near_bg & (mag_dist < 138.0), 0.0, alpha)
    rgba = np.dstack([np.clip(r, 0, 255), np.clip(g, 0, 255), np.clip(b, 0, 255), alpha]).astype(np.uint8)
    return Image.fromarray(rgba)


def slice_4x2_raw(path: Path):
    im = Image.open(path).convert("RGB")
    sw, sh = im.size
    gw, gh = sw // 4, sh // 2
    cells = []
    for r in range(2):
        for c in range(4):
            cell = im.crop((c * gw, r * gh, (c + 1) * gw, (r + 1) * gh))
            rgba = key_magenta_cell(cell)
            arr = np.array(rgba)
            ys, xs = np.where(arr[:, :, 3] > 80)
            cropped = rgba.crop((int(xs.min()), int(ys.min()), int(xs.max()) + 1, int(ys.max()) + 1))
            cells.append(cropped)
    return cells


def quantize_to_anchor_palette(frame_1x: Image.Image, palette_rgb: np.ndarray) -> Image.Image:
    """Snap soft JPEG-resampled pixels gently toward the canonical Stand 1x palette."""
    arr = np.array(frame_1x, dtype=np.float32)
    op = arr[:, :, 3] > 80
    if not np.any(op):
        return frame_1x
    pts = arr[op, :3]
    dists = np.sum((pts[:, None, :] - palette_rgb[None, :, :]) ** 2, axis=2)
    nearest_idx = np.argmin(dists, axis=1)
    nearest_rgb = palette_rgb[nearest_idx]
    min_d = np.sqrt(dists[np.arange(len(pts)), nearest_idx])
    blend = np.where(min_d < 42.0, 0.75, 0.35)[:, None]
    arr[op, :3] = np.clip(pts * (1.0 - blend) + nearest_rgb * blend, 0, 255)
    return Image.fromarray(arr.astype(np.uint8))


def normalize_cells(cells, scale: float, palette_rgb: np.ndarray, mode: str = "walk"):
    """Downsample cleanly with single isotropic scale, ground-lock to GROUND_Y, and core-X lock."""
    out = []
    for idx, cr in enumerate(cells):
        nw = max(1, int(round(cr.width * scale)))
        nh = max(1, int(round(cr.height * scale)))
        rs = cr.resize((nw, nh), Image.Resampling.BILINEAR)
        arr = np.array(rs)
        arr[:, :, 3] = np.where(arr[:, :, 3] >= 125, 255, 0)
        a = arr[:, :, 3] > 0
        p = np.pad(a, 1, mode="constant", constant_values=False)
        nbrs = (p[:-2, 1:-1].astype(int) + p[2:, 1:-1].astype(int) + p[1:-1, :-2].astype(int) + p[1:-1, 2:].astype(int))
        arr[a & (nbrs == 0), 3] = 0

        ys, xs = np.where(arr[:, :, 3] > 0)
        bottom_local = int(ys.max())
        if mode == "attack":
            # Lock rear planted boot sole (bottom_local - 2) to x=19 (Stand rear boot) so swinging axe never slides feet
            sole_row = xs[ys == bottom_local - 2]
            rear_local = int(sole_row.min()) if len(sole_row) else int(xs[ys >= bottom_local - 3].min())
            px = max(0, min(CW - nw, 19 - rear_local))
        elif mode == "death":
            if idx == 0:
                cx_local = float((xs.min() + xs.max()) * 0.5)
            else:
                cx_local = float(xs.min() + min(17.0, (xs.max() - xs.min()) * 0.42))
            px = max(0, min(CW - nw, int(round(CORE_X - cx_local))))
        else:
            cx_local = float((xs.min() + xs.max()) * 0.5)
            px = max(0, min(CW - nw, int(round(CORE_X - cx_local))))

        py = max(0, min(CH - nh, int(round(GROUND_Y - bottom_local))))

        canvas = Image.new("RGBA", (CW, CH), (0, 0, 0, 0))
        canvas.alpha_composite(Image.fromarray(arr), (px, py))
        out.append(quantize_to_anchor_palette(canvas, palette_rgb))
    return out


def make_strip(frames):
    strip = Image.new("RGBA", (CW * len(frames), CH), (0, 0, 0, 0))
    for i, fr in enumerate(frames):
        strip.alpha_composite(fr, (i * CW, 0))
    return strip


def main():
    OUT_DIR.mkdir(parents=True, exist_ok=True)
    stand_base = Image.open(STAND_1X_PATH).convert("RGBA")
    s_arr = np.array(stand_base, dtype=np.float32)
    s_op = s_arr[:, :, 3] > 80
    stand_colors = np.unique(s_arr[s_op, :3], axis=0)
    extra_colors = np.array([
        [154, 26, 28], [124, 18, 22], [76, 12, 16], [22, 12, 14],
        [210, 214, 222], [168, 174, 184], [118, 124, 134],
    ], dtype=np.float32)
    palette_rgb = np.vstack([stand_colors, extra_colors])

    stand_4f = [stand_base.copy() for _ in range(4)]

    # Walk 12f: single clean 2-step stride cycle matching RVZ 8 fps (125 ms/frame = 1.50s cycle)
    ws1_raw = slice_4x2_raw(WALK_S1_PATH)
    ws2_p2_raw = slice_4x2_raw(WALK_S2_P2_PATH)
    ws2_p3_raw = slice_4x2_raw(WALK_S2_P3_PATH)
    ws1 = normalize_cells(ws1_raw, TARGET_H / float(ws1_raw[0].height), palette_rgb, mode="walk")
    ws2_p2 = normalize_cells(ws2_p2_raw, TARGET_H / float(ws2_p2_raw[0].height), palette_rgb, mode="walk")
    ws2_p3 = normalize_cells(ws2_p3_raw, TARGET_H / float(ws2_p3_raw[7].height), palette_rgb, mode="walk")
    walk_12f = [
        ws1[0], ws1[1], ws1[3], ws1[4], ws1[6], ws1[7],
        ws2_p2[1], ws2_p2[2], ws2_p2[3], ws2_p2[4], ws2_p3[6], ws2_p3[7],
    ]

    # Attack 12f: 8f smooth cleave + 4f controlled recovery matching 48 SWF ticks (167 ms/frame = 2.00s cycle)
    atk1_raw = slice_4x2_raw(ATTACK_P1_PATH)
    atk2_raw = slice_4x2_raw(ATTACK_P2_PATH)
    atk1 = normalize_cells(atk1_raw, TARGET_H / float(atk1_raw[0].height), palette_rgb, mode="attack")
    atk2 = normalize_cells(atk2_raw, TARGET_H / float(atk2_raw[7].height), palette_rgb, mode="attack")
    atk_12f = [stand_base.copy()] + atk1[1:] + [atk2[1], atk2[2], atk2[4], atk2[5]]

    # Death 8f: scale anchored to Stand height on Cell 0
    die_raw = slice_4x2_raw(DEATH_PATH)
    die_8f = normalize_cells(die_raw, TARGET_H / float(die_raw[0].height), palette_rgb, mode="death")

    make_strip(stand_4f).save(OUT_DIR / "stand_sheet.png")
    make_strip(walk_12f).save(OUT_DIR / "walk_sheet.png")
    make_strip(atk_12f).save(OUT_DIR / "attack_sheet.png")
    make_strip(die_8f).save(OUT_DIR / "death_sheet.png")

    d_last = np.array(die_8f[-1])
    ys, xs = np.where(d_last[:, :, 3] > 20)
    die_8f[-1].crop((int(xs.min()), int(ys.min()), int(xs.max()) + 1, int(ys.max()) + 1)).save(OUT_DIR / "casualty_1x.png")

    # Export 3x animated GIFs matching exact in-game SWF tick timings (24 fps SWF):
    # - stand: 6 ticks/f = 250ms, walk: 3 ticks/f = 125ms (8 fps), attack: 4 ticks/f = 167ms, death: 3.5 ticks/f = 146ms
    anims = [
        ("stand",  stand_4f, 250),
        ("walk",   walk_12f, 125),
        ("attack", atk_12f,  167),
        ("death",  die_8f,   146),
    ]
    for key, flist, dur in anims:
        gfs = []
        for fr in flist:
            bg = Image.new("RGBA", (CW, CH), (34, 40, 48, 255))
            bg.alpha_composite(fr)
            gfs.append(bg.convert("RGB").resize((CW * 3, CH * 3), Image.Resampling.NEAREST))
        gfs[0].save(BRAIN / f"brute_boss_{key}.gif", save_all=True, append_images=gfs[1:], duration=dur, loop=0)

    rows_spec = [
        ("STAND (4f @ 250ms)", stand_4f),
        ("WALK 1..6 (Step 1, 125ms)", walk_12f[0:6]),
        ("WALK 7..12 (Step 2, 125ms)", walk_12f[6:12]),
        ("ATTACK 1..6 (Windup+Apex, 167ms)", atk_12f[0:6]),
        ("ATTACK 7..12 (Cleave+Recover, 167ms)", atk_12f[6:12]),
        ("DEATH (8f @ 146ms)", die_8f),
    ]
    sc = 2
    board = Image.new("RGBA", (CW * sc * 8, (CH * sc + 18) * len(rows_spec)), (30, 35, 42, 255))
    dr = ImageDraw.Draw(board)
    for r, (lbl, flist) in enumerate(rows_spec):
        ry = r * (CH * sc + 18)
        dr.text((6, ry + 2), lbl, fill=(240, 220, 160, 255))
        for c, fr in enumerate(flist):
            board.alpha_composite(fr.resize((CW * sc, CH * sc), Image.Resampling.NEAREST), (c * CW * sc, ry + 16))
        dr.line([(0, ry + 16 + GROUND_Y * sc), (CW * sc * 8, ry + 16 + GROUND_Y * sc)], fill=(80, 180, 255, 80))
    board.save(BRAIN / "brute_boss_all_frames.png")
    print("Saved stand (4f), walk (12f), attack (12f), death (8f) + exact-cadence GIFs + contact sheet!")


if __name__ == "__main__":
    main()
