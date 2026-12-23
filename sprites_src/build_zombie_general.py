#!/usr/bin/env python3
"""
Builds production 1x horizontal sprite strips & preview GIFs for Campaign 2-3's
bloodied, one-armed KS-23 **Zombie General** (play/sprites/zombie_general_winter/)
and normalizes the **USSR Support Zombie** master (play/sprites/ussr_support_winter/stand_1x.png).
"""
from pathlib import Path
import numpy as np
from PIL import Image

ROOT = Path("/Users/alfa04/Desktop/R.V.Z - REA/artifacts/robots-vs-zombies-miniclip")
OUT_GEN = ROOT / "play" / "sprites" / "zombie_general_winter"
OUT_SUP = ROOT / "play" / "sprites" / "ussr_support_winter"
BRAIN = Path("/Users/alfa04/.gemini/antigravity/brain/648ba785-9802-435a-8ab3-3ffd4804635f")

MASTER_GEN = BRAIN / "zombie_general_idle_master_1797819449932.jpg"
WALK_GEN = BRAIN / "zombie_general_walk_8frames_v2_1797819475747.jpg"
ATK_GEN = BRAIN / "zombie_general_ks23_attack_sheet_final_1797819494101.jpg"
SUMMON_GEN = BRAIN / "zombie_general_sky_shot_summon_sheet_v2_1797802310197.jpg"
DEATH_GEN = BRAIN / "zombie_general_bloodied_ks23_death_sheet_v2_1797802306889.jpg"
MASTER_SUP = BRAIN / "ussr_zombie_infantry_ks23_v3_1797802215627.jpg"
WALK_SUP = BRAIN / "ussr_zombie_ks23_walk_sheet_v2_1797875814235.jpg"
ATK_SUP = BRAIN / "ussr_zombie_ks23_attack_sheet_v2_1797875793573.jpg"
DEATH_SUP = BRAIN / "ussr_zombie_ks23_death_sheet_v3_1797875818591.jpg"

CW, CH = 112, 96
GROUND_Y = 90
CORE_X = 56.0
SCW, SCH = 80, 60
S_GROUND_Y = 54
S_CORE_X = 40.0
GEN_TARGET_H = 62.0  # 1.3x Big Brute (46-49px -> 60-64px)
SUP_TARGET_H = 34.0  # Compact USSR infantry troop slightly taller than base_zombie (27px)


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
    return [tight_crop(key_magenta(im.crop((c * gw, r * gh, (c + 1) * gw, (r + 1) * gh)))) for r in range(2) for c in range(4)]


def place_cells(cells, scale: float, mode: str, cw: int = CW, ch: int = CH, ground_y: int = GROUND_Y, core_x: float = CORE_X, rear_x: int = 78):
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

        if mode in ("attack", "summon"):
            sole_row = xs[ys >= bottom_local - 3]
            rear_local = int(sole_row.max()) if len(sole_row) else int(xs.max())
            px = max(0, min(cw - nw, rear_x - rear_local))
        else:
            cx_local = float((xs.min() + xs.max()) * 0.5)
            px = max(0, min(cw - nw, int(round(core_x - cx_local))))

        py = max(0, min(ch - nh, ground_y - bottom_local))
        canvas = Image.new("RGBA", (cw, ch), (0, 0, 0, 0))
        canvas.paste(Image.fromarray(arr), (px, py))

        ca = np.array(canvas)[:, :, 3] > 0
        if ca[0, :].any() or ca[-1, :].any() or ca[:, 0].any() or ca[:, -1].any():
            edge_touches.append((mode, idx))
        frames.append(canvas)
    return frames, edge_touches


def save_strip(frames, path: Path, cw: int = CW, ch: int = CH):
    strip = Image.new("RGBA", (cw * len(frames), ch), (0, 0, 0, 0))
    for i, f in enumerate(frames):
        strip.paste(f, (i * cw, 0))
    strip.save(path)


def save_gif(frames, path: Path, duration_ms: int, scale: int = 3, cw: int = CW, ch: int = CH):
    gif_frames = []
    for f in frames:
        bg = Image.new("RGBA", (cw * scale, ch * scale), (28, 33, 42, 255))
        bg.alpha_composite(f.resize((cw * scale, ch * scale), Image.Resampling.NEAREST))
        gif_frames.append(bg.convert("P", palette=Image.Palette.ADAPTIVE))
    gif_frames[0].save(path, save_all=True, append_images=gif_frames[1:], duration=duration_ms, loop=0, disposal=2)


def main():
    OUT_GEN.mkdir(parents=True, exist_ok=True)
    OUT_SUP.mkdir(parents=True, exist_ok=True)

    master = tight_crop(key_magenta(Image.open(MASTER_GEN)))
    walk_raw = slice_4x2(WALK_GEN)
    atk_raw = slice_4x2(ATK_GEN)
    summon_raw = slice_4x2(SUMMON_GEN)
    death_raw = slice_4x2(DEATH_GEN)

    # Stand (4f subtle breathing idle)
    s_scale = GEN_TARGET_H / master.height
    s0, t_s = place_cells([master], s_scale, "stand")
    s0 = s0[0]
    arr0 = np.array(s0)
    sb_arr = arr0.copy()
    sb_arr[1:GROUND_Y - 11, :, :] = arr0[:GROUND_Y - 12, :, :]
    sb_arr[0, :, :] = 0
    s_breath = Image.fromarray(sb_arr)
    stand_frames = [s0, s0, s_breath, s_breath]

    walk_frames, t_w = place_cells(walk_raw, GEN_TARGET_H / walk_raw[0].height, "walk")
    atk_frames, t_a = place_cells(atk_raw, GEN_TARGET_H / atk_raw[0].height, "attack")
    summon_frames, t_su = place_cells(summon_raw, GEN_TARGET_H / summon_raw[0].height, "summon")
    death_frames, t_d = place_cells(death_raw, GEN_TARGET_H / death_raw[0].height, "death")

    save_strip(stand_frames, OUT_GEN / "stand_sheet.png")
    save_strip(walk_frames, OUT_GEN / "walk_sheet.png")
    save_strip(atk_frames, OUT_GEN / "attack_sheet.png")
    save_strip(summon_frames, OUT_GEN / "summon_sheet.png")
    save_strip(death_frames, OUT_GEN / "death_sheet.png")
    tight_crop(death_frames[-1]).save(OUT_GEN / "casualty_1x.png")
    tight_crop(s0).save(OUT_GEN / "stand_1x.png")

    # USSR Support Zombie sheets & previews (stand, walk, attack, death)
    sup_raw = tight_crop(key_magenta(Image.open(MASTER_SUP)))
    sup_scale = SUP_TARGET_H / sup_raw.height
    sup_s0, ts_s = place_cells([sup_raw], sup_scale, "sup_stand", SCW, SCH, S_GROUND_Y, S_CORE_X, 54)
    sup_s0 = sup_s0[0]
    sarr = np.array(sup_s0)
    ssb = sarr.copy()
    ssb[1:S_GROUND_Y - 7, :, :] = sarr[:S_GROUND_Y - 8, :, :]
    ssb[0, :, :] = 0
    sup_stand = [sup_s0, sup_s0, Image.fromarray(ssb), Image.fromarray(ssb)]

    sw_raw = slice_4x2(WALK_SUP)
    sa_raw = slice_4x2(ATK_SUP)
    sd_raw = slice_4x2(DEATH_SUP)
    sup_walk, ts_w = place_cells(sw_raw, SUP_TARGET_H / sw_raw[0].height, "walk", SCW, SCH, S_GROUND_Y, S_CORE_X, 54)
    sup_atk, ts_a = place_cells(sa_raw, SUP_TARGET_H / sa_raw[0].height, "attack", SCW, SCH, S_GROUND_Y, S_CORE_X, 54)
    sup_death, ts_d = place_cells(sd_raw, SUP_TARGET_H / sd_raw[0].height, "death", SCW, SCH, S_GROUND_Y, S_CORE_X, 54)

    save_strip(sup_stand, OUT_SUP / "stand_sheet.png", SCW, SCH)
    save_strip(sup_walk, OUT_SUP / "walk_sheet.png", SCW, SCH)
    save_strip(sup_atk, OUT_SUP / "attack_sheet.png", SCW, SCH)
    save_strip(sup_death, OUT_SUP / "death_sheet.png", SCW, SCH)
    sup_1x = tight_crop(sup_s0)
    sup_1x.save(OUT_SUP / "stand_1x.png")
    tight_crop(sup_death[-1]).save(OUT_SUP / "casualty_1x.png")

    save_gif(sup_stand, BRAIN / "ussr_support_stand.gif", 220, 4, SCW, SCH)
    save_gif(sup_walk, BRAIN / "ussr_support_walk.gif", 130, 4, SCW, SCH)
    save_gif(sup_atk, BRAIN / "ussr_support_attack.gif", 120, 4, SCW, SCH)
    save_gif(sup_death, BRAIN / "ussr_support_death.gif", 150, 4, SCW, SCH)

    sup_rows = [sup_stand, sup_walk, sup_atk, sup_death]
    sup_sheet = Image.new("RGBA", (SCW * 8 * 2, SCH * len(sup_rows) * 2), (24, 28, 36, 255))
    for r, rf in enumerate(sup_rows):
        for c, f in enumerate(rf):
            sup_sheet.alpha_composite(f.resize((SCW * 2, SCH * 2), Image.Resampling.NEAREST), (c * SCW * 2, r * SCH * 2))
    sup_sheet.save(BRAIN / "ussr_support_all_frames.png")

    # Preview GIFs
    save_gif(stand_frames, BRAIN / "zombie_general_stand.gif", 220)
    save_gif(walk_frames, BRAIN / "zombie_general_walk.gif", 140)
    save_gif(atk_frames, BRAIN / "zombie_general_attack.gif", 120)
    save_gif(summon_frames, BRAIN / "zombie_general_summon.gif", 130)
    save_gif(death_frames, BRAIN / "zombie_general_death.gif", 160)

    # Full 5-row contact sheet (Stand, Walk, Attack, Summon Sky-Shot, Death)
    rows = [stand_frames, walk_frames, atk_frames, summon_frames, death_frames]
    sheet = Image.new("RGBA", (CW * 8 * 2, CH * len(rows) * 2), (24, 28, 36, 255))
    for r, rf in enumerate(rows):
        for c, f in enumerate(rf):
            sheet.alpha_composite(f.resize((CW * 2, CH * 2), Image.Resampling.NEAREST), (c * CW * 2, r * CH * 2))
    sheet.save(BRAIN / "zombie_general_all_frames.png")

    # Lineup vs real zombies (brute, brute_boss, Zombie General, USSR Support, siberian_monstrosity)
    sp = ROOT / "play" / "sprites"
    def first_cell(path, cols=8, rows=None):
        im = Image.open(path).convert("RGBA")
        cw = im.width // cols
        if rows:
            f = im.crop((0, 0, cw, im.height // rows))
        else:
            a = np.array(im)
            col0 = a[:, :cw, 3] > 60
            ys = np.where(col0.any(axis=1))[0]
            y0, y1 = ys[0], ys[0]
            while y1 + 1 < im.height and col0[y1 + 1].any(): y1 += 1
            f = im.crop((0, y0, cw, y1 + 1))
        return tight_crop(f).transpose(Image.Transpose.FLIP_LEFT_RIGHT)

    items = [
        first_cell(sp / "brute/sheet.png", cols=8),
        first_cell(sp / "brute_boss_winter/stand_sheet.png", cols=4, rows=1),
        tight_crop(s0),
        sup_1x,
        first_cell(sp / "siberian_monstrosity/stand_sheet.png", cols=8, rows=1),
    ]
    sc, pad = 3, 16
    lw = sum(i.width * sc + pad for i in items) + pad
    lh = max(i.height * sc for i in items) + pad * 2
    lineup = Image.new("RGBA", (lw, lh), (26, 30, 38, 255))
    x = pad
    for i in items:
        iu = i.resize((i.width * sc, i.height * sc), Image.Resampling.NEAREST)
        lineup.alpha_composite(iu, (x, lh - pad - iu.height))
        x += iu.width + pad
    lineup.save(BRAIN / "zombie_general_lineup.png")

    print(f"Built {OUT_GEN} (cell={CW}x{CH}, stand={tight_crop(s0).size}) & {OUT_SUP} (cell={SCW}x{SCH}, stand={sup_1x.size}) | edge_touches={t_s + t_w + t_a + t_su + t_d + ts_s + ts_w + ts_a + ts_d}")


if __name__ == "__main__":
    main()
