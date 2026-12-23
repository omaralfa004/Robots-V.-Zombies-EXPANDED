#!/usr/bin/env python3
"""
Builds production 1x horizontal sprite strips & preview GIFs for Campaign 2-3's
General Boss (play/sprites/general_boss_winter/) anchored to the locked-in
general_boss_left_simplified_v2_1797687215640.jpg master (1.52x Big Brute height).
"""
from pathlib import Path
import numpy as np
from PIL import Image

ROOT = Path("/Users/alfa04/Desktop/R.V.Z - REA/artifacts/robots-vs-zombies-miniclip")
OUT_DIR = ROOT / "play" / "sprites" / "general_boss_winter"
BRAIN = Path("/Users/alfa04/.gemini/antigravity/brain/648ba785-9802-435a-8ab3-3ffd4804635f")

MASTER_PATH = BRAIN / "general_boss_true_left_45deg_iso_v3_1797781401457.jpg"
WALK_PATH = BRAIN / "general_boss_walk_sheet_4x2_v2_1797781483258.jpg"
ATK_V2_PATH = BRAIN / "general_boss_melee_smash_sheet_v2_1797781501746.jpg"
DEATH_PATH = BRAIN / "general_boss_death_spritesheet_4x2_1797781466108.jpg"

CW, CH = 112, 84
GROUND_Y = 78
CORE_X = 56.0
TARGET_H = 70.0  # 1.52x Big Brute (46px)


def key_magenta(rgb_img: Image.Image) -> Image.Image:
    arr = np.array(rgb_img.convert("RGB"), dtype=np.float32)
    r, g, b = arr[:, :, 0], arr[:, :, 1], arr[:, :, 2]
    mag_dist = np.sqrt((255.0 - r) ** 2 + g ** 2 + (255.0 - b) ** 2)
    is_magenta = (np.minimum(r, b) - g) > 48.0
    bg = (mag_dist < 125.0) | is_magenta

    p = np.pad(bg, 1, mode="constant", constant_values=True)
    near_bg = (~bg) & (
        p[:-2, 1:-1] | p[2:, 1:-1] | p[1:-1, :-2] | p[1:-1, 2:]
        | p[:-2, :-2] | p[:-2, 2:] | p[2:, :-2] | p[2:, 2:]
    )
    mag_excess = np.maximum(0.0, np.minimum(r, b) - g)
    despill = near_bg & (mag_excess > 10.0)
    r = np.where(despill, np.maximum(0.0, r - mag_excess * 0.95), r)
    b = np.where(despill, np.maximum(0.0, b - mag_excess * 0.95), b)
    alpha = np.where(bg | (near_bg & (mag_dist < 138.0)), 0.0, 255.0)
    return Image.fromarray(np.dstack([np.clip(r, 0, 255), np.clip(g, 0, 255), np.clip(b, 0, 255), alpha]).astype(np.uint8))


def tight_crop(rgba: Image.Image) -> Image.Image:
    ys, xs = np.where(np.array(rgba)[:, :, 3] > 80)
    return rgba.crop((int(xs.min()), int(ys.min()), int(xs.max()) + 1, int(ys.max()) + 1))


def slice_4x2(path: Path):
    im = Image.open(path).convert("RGB")
    gw, gh = im.width // 4, im.height // 2
    cells = []
    for r in range(2):
        for c in range(4):
            cells.append(tight_crop(key_magenta(im.crop((c * gw, r * gh, (c + 1) * gw, (r + 1) * gh)))))
    return cells


def place_cells(cells, scale: float, mode: str = "walk"):
    frames = []
    edge_touches = []
    for idx, cr in enumerate(cells):
        nw = max(1, int(round(cr.width * scale)))
        nh = max(1, int(round(cr.height * scale)))
        rs = cr.resize((nw, nh), Image.Resampling.BILINEAR)
        arr = np.array(rs)
        arr[:, :, 3] = np.where(arr[:, :, 3] >= 125, 255, 0)
        ys, xs = np.where(arr[:, :, 3] > 0)
        bottom_local = int(ys.max())

        if mode == "attack":
            # Pin rear (right-side) planted boot sole to x=78 so punching arm left (-X) never slides rear foot
            sole_row = xs[ys >= bottom_local - 3]
            rear_local = int(sole_row.max()) if len(sole_row) else int(xs.max())
            px = max(0, min(CW - nw, 80 - rear_local))
        elif mode == "death":
            cx_local = float((xs.min() + xs.max()) * 0.5)
            px = max(0, min(CW - nw, int(round(CORE_X - cx_local))))
        else:
            cx_local = float((xs.min() + xs.max()) * 0.5)
            px = max(0, min(CW - nw, int(round(CORE_X - cx_local))))

        py = max(0, min(CH - nh, GROUND_Y - bottom_local))
        canvas = Image.new("RGBA", (CW, CH), (0, 0, 0, 0))
        canvas.paste(Image.fromarray(arr), (px, py))

        ca = np.array(canvas)[:, :, 3] > 0
        if ca[0, :].any() or ca[-1, :].any() or ca[:, 0].any() or ca[:, -1].any():
            edge_touches.append((mode, idx))
        frames.append(canvas)
    return frames, edge_touches


def save_strip(frames, path: Path):
    strip = Image.new("RGBA", (CW * len(frames), CH), (0, 0, 0, 0))
    for i, f in enumerate(frames):
        strip.paste(f, (i * CW, 0))
    strip.save(path)


def save_gif(frames, path: Path, duration_ms: int, scale: int = 3):
    gif_frames = []
    for f in frames:
        bg = Image.new("RGBA", (CW * scale, CH * scale), (28, 33, 42, 255))
        f_up = f.resize((CW * scale, CH * scale), Image.Resampling.NEAREST)
        bg.alpha_composite(f_up)
        gif_frames.append(bg.convert("P", palette=Image.Palette.ADAPTIVE))
    gif_frames[0].save(
        path, save_all=True, append_images=gif_frames[1:],
        duration=duration_ms, loop=0, disposal=2
    )


def main():
    OUT_DIR.mkdir(parents=True, exist_ok=True)
    master = tight_crop(key_magenta(Image.open(MASTER_PATH)))
    walk_raw = slice_4x2(WALK_PATH)
    atk_v2 = slice_4x2(ATK_V2_PATH)
    death_raw = slice_4x2(DEATH_PATH)

    # Single isotropic scale across all states anchored to master height (70px)
    scale = TARGET_H / master.height

    # Stand: 4-frame subtle breathing idle from master
    stand_base, t_s = place_cells([master], scale, mode="stand")
    s0 = stand_base[0]
    arr0 = np.array(s0)
    upper = arr0[:GROUND_Y - 12, :, :]
    s_breath_arr = arr0.copy()
    s_breath_arr[1:GROUND_Y - 11, :, :] = upper
    s_breath_arr[0, :, :] = 0
    s_breath = Image.fromarray(s_breath_arr)
    stand_frames = [s0, s0, s_breath, s_breath]

    # Walk: 8 frames using walk sheet's own scale relative to its frame 0 height so gait stays matched
    walk_scale = TARGET_H / walk_raw[0].height
    walk_frames, t_w = place_cells(walk_raw, walk_scale, mode="walk")

    # Attack: smooth 7-frame arc skipping swapped-arm raw frame 3 (no frozen duplicate hold frame)
    atk_seq = [atk_v2[0], atk_v2[1], atk_v2[2], atk_v2[4], atk_v2[5], atk_v2[6], atk_v2[7]]
    atk_scale = TARGET_H / atk_v2[0].height
    atk_frames, t_a = place_cells(atk_seq, atk_scale, mode="attack")

    # Death: 8 frames scaled consistently with Frame 0
    death_scale = TARGET_H / death_raw[0].height
    death_frames, t_d = place_cells(death_raw, death_scale, mode="death")

    save_strip(stand_frames, OUT_DIR / "stand_sheet.png")
    save_strip(walk_frames, OUT_DIR / "walk_sheet.png")
    save_strip(atk_frames, OUT_DIR / "attack_sheet.png")
    save_strip(death_frames, OUT_DIR / "death_sheet.png")
    tight_crop(death_frames[-1]).save(OUT_DIR / "casualty_1x.png")

    # Save preview GIFs in artifact dir
    save_gif(stand_frames, BRAIN / "general_boss_stand.gif", 220)
    save_gif(walk_frames, BRAIN / "general_boss_walk.gif", 140)
    save_gif(atk_frames, BRAIN / "general_boss_attack.gif", 115)
    save_gif(death_frames, BRAIN / "general_boss_death.gif", 170)

    # Full contact sheet (4 rows x 8 cols @ 2x)
    sheet = Image.new("RGBA", (CW * 8 * 2, CH * 4 * 2), (24, 28, 36, 255))
    for r, row_frames in enumerate([stand_frames, walk_frames, atk_frames, death_frames]):
        for c, f in enumerate(row_frames):
            sheet.alpha_composite(f.resize((CW * 2, CH * 2), Image.Resampling.NEAREST), (c * CW * 2, r * CH * 2))
    sheet.save(BRAIN / "general_boss_all_frames.png")

    touches = t_s + t_w + t_a + t_d
    print(f"Built sheets in {OUT_DIR} | cell={CW}x{CH} | edge_touches={touches}")


if __name__ == "__main__":
    main()
