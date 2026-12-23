#!/usr/bin/env python3
"""
Unified RVZ sprite-sheet builder, Gate 1 anchor/lineup helper, and QA gate.
Supports 4x2 (16:9 landscape) and 2x2+2x2 wide-gutter sheets, strict isotropic
scaling, faction-aware core-X alignment locked to Stand, GROUND_Y locking,
CustomSpriteAnimator.as BOTTOM_PAD verification, and edge/geometry QA checks.
"""

import argparse
import glob
import os
import re
import sys
import numpy as np
from PIL import Image, ImageDraw, ImageEnhance

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), ".."))
PLAY_SPRITES = os.path.join(ROOT, "play", "sprites")
CUSTOM_ANIM_AS = os.path.join(ROOT, "mod", "scripts", "com", "eweb", "gus", "supers", "moves", "CustomSpriteAnimator.as")
LEGACY_BRAIN_ARTIFACTS = "/Users/alfa04/.gemini/antigravity/brain/7bcc6382-e322-43fd-9e1f-8e02bc84f410"
CUR_BRAIN_ARTIFACTS = "/Users/alfa04/.gemini/antigravity/brain/c93ccc0b-fa14-48c8-bc32-a9c367ebae2a"

# Units that stay planted at GROUND_Y during Stand (zero 1px levitation)
PLANTED_STAND_UNITS = {"enemy_4", "enemy_6", "enemy_7", "enemy_13", "zombie_6"}
CRIMSON_UNITS = {"enemy_10", "enemy_11", "enemy_12", "enemy_13"}

UNITS = {
    "enemy_1": {
        "base": "enemy_1_blue_sprite.png",
        "canvas": (68, 60, 54, 30),
        "walk": "gunner_walk_sheet_1794520272810.jpg",
        "attack": "gunner_attack_sheet_1794520273976.jpg",
        "c_attack1": ("blue_troopers_anti_air_4x4_sheet_final_1795474736232.jpg", 4, 4, 0, 8),
        "death": "gunner_death_sheet_v3_1794520326258.jpg",
        "death_patch": {5: "gunner_death_f6_v1_1795365323372.jpg"},
        "cal_source": "attack",
        "title": "ENEMY 1 (MACHINE GUNNER)",
    },
    "enemy_2": {
        "base": "enemy_2_blue_sprite.png",
        "canvas": (68, 62, 56, 30),
        "rigid_attack": True,
        "walk": "enemy_2_shield_trooper_walk_sheet_v2_1794614343204.jpg",
        "attack": "enemy_2_shield_trooper_attack_spritesheet_1794614326091.jpg",
        "c_attack1": ("blue_troopers_anti_air_4x4_sheet_final_1795474736232.jpg", 4, 4, 8, 16),
        "death": "enemy_2_death_sheet_1794614328198.jpg",
        "title": "ENEMY 2 (SHIELD TROOPER)",
    },
    "enemy_3": {
        "base": "enemy_3_blue_sprite.png",
        "canvas": (96, 84, 78, 42),
        "walk": ("enemy_3_sheet_v1_1795365293867.jpg", 4, 4, 0, 8),
        "attack": ("enemy_3_sheet_v1_1795365293867.jpg", 4, 4, 8, 16),
        "c_attack1": ("enemy_3_4_blue_anti_air_sheet_v2_1795474733217.jpg", 4, 4, 0, 8),
        "death": "enemy_3_death_sheet_v1_1795365295930.jpg",
        "sheet_scales": {"walk": 61.0 / 218.0, "attack": 61.0 / 244.0, "death": 61.0 / 340.0},
        "cal_source": "attack",
        "title": "ENEMY 3 (GOLIATH HEAVY MG)",
    },
    "enemy_4": {
        "base": "enemy_4_blue_sprite.png",
        "canvas": (132, 96, 88, 60),
        "lock_treads": True,
        "death_chunk_scales": [0.1720, 0.1615],
        "rigid_attack": True,
        "walk": "enemy_4_missile_vehicle_walk_sheet_1794666539512.jpg",
        "attack": ("enemy_4_11_attack_sheet_1795474699728.jpg", 4, 4, 0, 8),
        "c_attack1": ("enemy_3_4_blue_anti_air_sheet_v2_1795474733217.jpg", 4, 4, 8, 16),
        "death": [
            "enemy_4_death_part1_v1_1795302712445.jpg",
            "enemy4_death_part2_v1_1795302777980.jpg",
        ],
        "cal_source": "attack",
        "title": "ENEMY 4 (MISSILE VEHICLE)",
    },
    "enemy_5": {
        "base": "enemy_5_blue_sprite.png",
        "canvas": (96, 74, 68, 42),
        "walk": "enemy_5_walk_spritesheet_v2_1794626180942.jpg",
        "attack": ("enemy_5_attack_death_4x4_1795365292651.jpg", 4, 4, 0, 8),
        "death": ("enemy_5_attack_death_4x4_1795365292651.jpg", 4, 4, 8, 16),
        "sheet_scales": {"walk": 58.0 / 345.0},
        "cal_source": "attack",
        "title": "ENEMY 5 (ANTI-AIR BAZOOKA)",
    },
    "enemy_6": {
        "base": "enemy_6_blue_sprite.png",
        "canvas": (156, 114, 102, 70),
        "piston_walk_raw": "enemy_6_base_clean.jpg",
        "rigid_attack": True,
        "cal_source": "attack",
        "walk": [
            "enemy_6_walk_part1_v1_1795295458464.jpg",
            "enemy_6_walk_part2_v1_1795295522192.jpg",
        ],
        "attack": [
            "enemy_6_attack_part1_sheet_v1_1795295517487.jpg",
            "enemy_6_attack_part2_sheet_v1_1795302707365.jpg",
        ],
        "death": [
            "enemy_6_death_part1_sheet_1795295516954.jpg",
            "enemy6_death_part2_sheet_1795302709612.jpg",
        ],
        "title": "ENEMY 6 (QUAD-LEGGED SIEGE WALKER)",
    },
    "enemy_7": {
        "base": "enemy_7_blue_sprite.png",
        "canvas": (88, 76, 70, 38),
        "walk": "enemy_7_walk_sheet_v2_1794627386737.jpg",
        "attack": ("enemy_7_mortar_trooper_4x4_sheet_1795365295856.jpg", 4, 4, 0, 8),
        "death": ("enemy_7_mortar_trooper_4x4_sheet_1795365295856.jpg", 4, 4, 8, 16),
        "sheet_scales": {"walk": 48.0 / 348.0},
        "cal_source": "attack",
        "title": "ENEMY 7 (MORTAR TROOPER)",
    },
    "enemy_8": {
        "base": "enemy_8_remaster_sprite.png",
        "canvas": (88, 66, 60, 40),
        "walk": "blue_blade_soldier_walk_sheet_v2_1794584236857.jpg",
        "attack": "blue_blade_soldier_attack_sheet_1794584209929.jpg",
        "death": "blue_blade_soldier_death_spritesheet_clean_1794584233005.jpg",
        "cal_source": "attack",
        "title": "ENEMY 8 (BLADE SOLDIER)",
    },
    "enemy_10": {
        "base": "enemy_10_suicide_bomber_sprite.png",
        "canvas": (104, 66, 60, 52),
        "walk": ("enemy_10_sheet_4x4_v1_1795396389913.jpg", 4, 4, 0, 8),
        "attack": ("enemy_10_sheet_4x4_v1_1795396389913.jpg", 4, 4, 8, 16),
        "death": ("enemy_10_11_death_sheet_v1_1795396525440.jpg", 4, 4, 0, 8),
        "cal_source": "walk",
        "title": "ENEMY 10 (SUICIDE BOMBER)",
    },
    "enemy_11": {
        "base": "enemy_11_super_charger_sprite.png",
        "canvas": (96, 80, 74, 44),
        "walk": ("enemy_11_super_charger_4x4_v1_1795396392004.jpg", 4, 4, 0, 8),
        "attack": ("enemy_11_super_charger_4x4_v1_1795396392004.jpg", 4, 4, 8, 16),
        "c_attack1": ("enemy_4_11_attack_sheet_1795474699728.jpg", 4, 4, 8, 16),
        "death": ("enemy_10_11_death_sheet_v1_1795396525440.jpg", 4, 4, 8, 16),
        "cal_source": "walk",
        "title": "ENEMY 11 (SUPER CHARGER)",
    },
    "enemy_12": {
        "base": "enemy_12_assassin_sprite.png",
        "canvas": (86, 72, 66, 34),
        "walk": "crimson_assassin_walk_spritesheet_1794584214018.jpg",
        "attack": "crimson_assassin_attack_spritesheet_1794584219890.jpg",
        "death": "crimson_assassin_death_spritesheet_1794584217226.jpg",
        "cal_source": "attack",
        "title": "ENEMY 12 (ASSASSIN)",
    },
    "zombie_1": {
        "base": "zombie_1_remaster_sprite.png",
        "canvas": (48, 38, 34, 22),
        "walk": "zombie_1_walk_spritesheet_1794605967159.jpg",
        "attack": ("zombie_1_attack_death_sheet_v1_1795365514720.jpg", 4, 4, 0, 8),
        "death": ("zombie_1_attack_death_sheet_v1_1795365514720.jpg", 4, 4, 8, 16),
        "sheet_scales": {"walk": 27.0 / 320.0},
        "cal_source": "attack",
        "title": "ZOMBIE 1 (STANDARD WALKER)",
    },
    "zombie_2": {
        "base": "zombie_2_remaster_sprite.png",
        "canvas": (54, 42, 38, 26),
        "walk": ("zombie_2_sheet_4x4_1795365514254.jpg", 4, 4, 0, 8),
        "attack": ("zombie_2_sheet_4x4_1795365514254.jpg", 4, 4, 8, 16),
        "death": ("zombie_2_3_death_4x4_1795365597604.jpg", 4, 4, 0, 8),
        "cal_source": "attack",
        "title": "ZOMBIE 2 (MUTANT LEECH/SPITTER)",
    },
    "zombie_3": {
        "base": "zombie_3_remaster_sprite.png",
        "canvas": (62, 52, 48, 28),
        "walk": ("zombie_3_sheet_v1_1795365516122.jpg", 4, 4, 0, 8),
        "attack": ("zombie_3_sheet_v1_1795365516122.jpg", 4, 4, 8, 16),
        "death": ("zombie_2_3_death_4x4_1795365597604.jpg", 4, 4, 8, 16),
        "death_order": [0, 1, 2, 4, 3, 5, 6, 7],
        "cal_source": "attack",
        "title": "ZOMBIE 3 (CLEAVER BERSERKER)",
    },
    "zombie_4": {
        "base": "zombie_4_remaster_sprite.png",
        "canvas": (72, 60, 56, 34),
        "walk": ("zombie_4_sprite_sheet_v1_1795365520487.jpg", 4, 4, 0, 8),
        "attack": ("zombie_4_sprite_sheet_v1_1795365520487.jpg", 4, 4, 8, 16),
        "death": ("zombie_4_5_death_sheet_v1_1795365600048.jpg", 4, 4, 0, 8),
        "cal_source": "attack",
        "title": "ZOMBIE 4 (BLOATED BRUTE TANK)",
    },
    "zombie_5": {
        "base": "zombie_5_remaster_sprite.png",
        "canvas": (58, 52, 48, 28),
        "walk": ("zombie_5_sheet_v1_1795365525417.jpg", 4, 4, 0, 8),
        "attack": ("zombie_5_sheet_v1_1795365525417.jpg", 4, 4, 8, 16),
        "death": ("zombie_4_5_death_sheet_v1_1795365600048.jpg", 4, 4, 8, 16),
        "cal_source": "attack",
        "title": "ZOMBIE 5 (WINGED CARRIER FLYER)",
    },
    "zombie_6": {
        "base": "zombie_6_remaster_sprite.png",
        "canvas": (140, 112, 104, 66),
        "lock_treads": True,
        "rigid_attack": False,
        "walk": "zombie_6_walk_rigid",
        "attack": ("zombie_6_attack_death_sheet_v1_1795396390380.jpg", 4, 4, 0, 8),
        "death": ("zombie_6_attack_death_sheet_v1_1795396390380.jpg", 4, 4, 8, 16),
        "attack_chunk_scales": [0.3502],
        "death_chunk_scales": [0.3502],
        "cal_source": "attack",
        "title": "ZOMBIE 6 (BOSS TANK)",
    },
    "zombie_7": {
        "base": "zombie_7_dive_bomber_sprite.png",
        "canvas": (64, 72, 64, 30),
        "walk": ("zombie_7_dive_bomber_sheet_1795396399039.jpg", 4, 4, 0, 8),
        "attack": ("zombie_7_attack_melee_sheet_v1.jpg", 4, 2, 0, 8),
        "death": "zombie_7_death_sheet_1795396518592.jpg",
        "cal_source": "walk",
        "sheet_scales": {"attack": 0.1429},
        "title": "ZOMBIE 7 (DIVE BOMBER)",
    },
    "enemy_13": {
        "base": "enemy_13_mobile_fortress_sprite.png",
        "canvas": (152, 102, 94, 72),
        "lock_treads": True,
        "rigid_attack": True,
        "walk": "enemy_13_walk_rigid",
        "attack": [
            "enemy_13_attack_part1_v1_1795396518948.jpg",
            "enemy_13_attack_part2_v1_1795396521543.jpg",
        ],
        "death": [
            "enemy_13_death_p1_v1_1795396524706.jpg",
            "enemy_13_death_part2_sheet_1795396624307.jpg",
        ],
        "cal_source": "attack",
        "title": "ENEMY 13 (MOBILE FORTRESS)",
    },
}


def unit_faction(unit_key):
    if unit_key.startswith("zombie_"):
        return "zombie"
    if unit_key in CRIMSON_UNITS:
        return "crimson"
    return "cobalt"


def unit_as_name(unit_key):
    parts = unit_key.split("_")
    return f"{parts[0].capitalize()}_{parts[1]}"


def read_bottom_pads():
    """Parses BOTTOM_PAD entries from CustomSpriteAnimator.as so canvas padding never drifts."""
    pads = {}
    if not os.path.exists(CUSTOM_ANIM_AS):
        return pads
    text = open(CUSTOM_ANIM_AS, "r", encoding="utf-8").read()
    m = re.search(r"BOTTOM_PAD:Object\s*=\s*\{([^}]+)\}", text, re.S)
    if not m:
        return pads
    for name, val in re.findall(r'"([^"]+)"\s*:\s*(\d+)', m.group(1)):
        pads[name] = int(val)
    return pads


def resolve_sheet_path(path_or_list):
    """Resolves a sheet path (or list of 2x2 sheet paths) across workspace and artifact dirs."""
    if isinstance(path_or_list, (list, tuple)):
        return [resolve_sheet_path(p) for p in path_or_list]
    if os.path.isabs(path_or_list) and os.path.exists(path_or_list):
        return path_or_list
    for d in (
        os.path.join(ROOT, "cursor_handoff", "sheets"),
        CUR_BRAIN_ARTIFACTS,
        os.path.join(CUR_BRAIN_ARTIFACTS, "scratch"),
        LEGACY_BRAIN_ARTIFACTS,
        PLAY_SPRITES,
        ROOT,
    ):
        cand = os.path.join(d, path_or_list)
        if os.path.exists(cand):
            return cand
    raise FileNotFoundError(f"Sheet not found: {path_or_list}")


def unmix_magenta_cell(cell_img):
    """True chroma-unmixing for #FF00FF magenta with 1px isolated speckle removal."""
    arr = np.array(cell_img.convert("RGBA"), dtype=np.float32)
    r, g, b = arr[:, :, 0], arr[:, :, 1], arr[:, :, 2]
    magenta_excess = np.minimum(r - g, b - g)
    out = np.zeros_like(arr)

    bg_mask = (magenta_excess > 110) & (g < 115)
    edge_mask = (~bg_mask) & (magenta_excess > 24)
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
        # Prevent over-subtracted magenta on semi-transparent grey smoke from turning green
        neutral_smoke = (r[edge_mask] >= g[edge_mask]) & (b[edge_mask] >= g[edge_mask])
        clean_g = np.where(neutral_smoke, np.minimum(clean_g, np.round((clean_r + clean_b) * 0.5)), clean_g)
        out[edge_mask] = np.stack([clean_r, clean_g, clean_b, np.where(keep, alpha, 0.0)], axis=-1)

    res_arr = out.astype(np.uint8)
    pad = np.pad(res_arr[:, :, 3] > 30, 1, mode="constant")
    nbrs = (
        pad[:-2, :-2].astype(int) + pad[:-2, 1:-1].astype(int) + pad[:-2, 2:].astype(int) +
        pad[1:-1, :-2].astype(int) + pad[1:-1, 2:].astype(int) +
        pad[2:, :-2].astype(int) + pad[2:, 1:-1].astype(int) + pad[2:, 2:].astype(int)
    )
    res_arr[nbrs == 0] = 0
    res = Image.fromarray(res_arr)
    bbox = res.getbbox()
    return res.crop(bbox) if bbox else res


def slice_grid_sheet(sheet_path, cols=4, rows=2):
    """Slices a cols x rows sprite sheet along minimum-foreground valleys, stripping dark dividers."""
    im = Image.open(sheet_path).convert("RGBA")
    arr = np.array(im)

    is_dark = arr[:, :, :3].max(axis=2) < 40
    row_dark = is_dark.mean(axis=1) > 0.96
    col_dark = is_dark.mean(axis=0) > 0.96
    if np.any(row_dark) or np.any(col_dark):
        arr[row_dark, :] = [255, 0, 255, 255]
        arr[:, col_dark] = [255, 0, 255, 255]
        im = Image.fromarray(arr)

    red, grn, blu = arr[:, :, 0].astype(int), arr[:, :, 1].astype(int), arr[:, :, 2].astype(int)
    fg = np.minimum(red - grn, blu - grn) < 85
    h, w = fg.shape

    row_splits = [0]
    row_proj = fg.sum(axis=1)
    for r in range(1, rows):
        approx = (h * r) // rows
        lo, hi = max(0, approx - 100), min(h, approx + 100)
        win = row_proj[lo:hi]
        best = np.where(win <= int(win.min()) + 1)[0]
        row_splits.append(int(np.median(best)) + lo)
    row_splits.append(h)

    cells = []
    for r in range(rows):
        y0, y1 = row_splits[r], row_splits[r + 1]
        col_proj = fg[y0:y1, :].sum(axis=0)
        col_splits = [0]
        for c in range(1, cols):
            approx = (w * c) // cols
            lo, hi = max(0, approx - 100), min(w, approx + 100)
            win = col_proj[lo:hi]
            best = np.where(win <= int(win.min()) + 1)[0]
            col_splits.append(int(np.median(best)) + lo)
        col_splits.append(w)
        for c in range(cols):
            cells.append(unmix_magenta_cell(im.crop((col_splits[c], y0, col_splits[c + 1], y1))))
    return cells


def load_state_cells(spec):
    """Loads cells from a 4x2 sheet, a list of 2x2 sheets, or a bundled (path, cols, rows, start, end) tuple."""
    if isinstance(spec, tuple) and len(spec) == 5:
        path, cols, rows, start, end = spec
        return slice_grid_sheet(resolve_sheet_path(path), cols=cols, rows=rows)[start:end]
    resolved = resolve_sheet_path(spec)
    if isinstance(resolved, list):
        cells = []
        for p in resolved:
            cells.extend(slice_grid_sheet(p, cols=2, rows=2))
        return cells
    return slice_grid_sheet(resolved, cols=4, rows=2)


def register_chassis(cell, ref_sprite, s0, strip_frac=0.30, y_end_frac=1.0, scales=None):
    """Finds isotropic scale + offset that best overlays ref_sprite's rigid lower band [1-strip_frac : y_end_frac] onto cell."""
    ra = np.array(ref_sprite)[:, :, 3] > 128
    rh, rw = ra.shape
    ry0 = int(rh * (1.0 - strip_frac))
    ry1 = max(ry0 + 1, int(rh * y_end_frac))
    R = ra[ry0:ry1]
    sh, sw = R.shape
    r_sum = R.sum()
    best = (s0, 0, 0, -1.0)
    for s in (scales if scales is not None else s0 * np.arange(0.78, 1.14, 0.015)):
        nw, nh = max(1, round(cell.width * s)), max(1, round(cell.height * s))
        F = np.array(cell.resize((nw, nh), Image.Resampling.BILINEAR))[:, :, 3] > 128
        pad = sw
        Fp = np.pad(F, ((sh, sh), (pad, pad)))
        ys = range(sh + max(0, nh - int(nh * (strip_frac + 0.08))), sh + nh - sh + 3)
        for oy in ys:
            rows = Fp[oy:oy + sh]
            for ox in range(0, nw + pad):
                win = rows[:, ox:ox + sw]
                if win.shape != R.shape:
                    continue
                inter = np.count_nonzero(win & R)
                iou = inter / float(r_sum + np.count_nonzero(win) - inter)
                if iou > best[3]:
                    best = (s, ox - pad, oy - sh, iou)
    return best


def build_enemy_4_walk_cells(base_sprite):
    """Zero-API-call rigid hull + circulating perimeter track & rotating wheels for Enemy_4."""
    base_arr = np.array(base_sprite)
    outer_loop = (
        [(x, 54) for x in range(4, 64)]
        + [(65 - (y - 55) * 10 // 12, y) for y in range(55, 67)]
        + [(x, 67) for x in range(55, 11, -1)]
        + [(12 - (66 - y) * 10 // 12, y) for y in range(66, 54, -1)]
    )
    inner_loop = (
        [(x, 55) for x in range(5, 63)]
        + [(64 - (y - 56) * 9 // 11, y) for y in range(56, 66)]
        + [(x, 66) for x in range(54, 12, -1)]
        + [(13 - (65 - y) * 9 // 11, y) for y in range(65, 55, -1)]
    )
    outer_pixels = np.array([base_arr[y, x] for x, y in outer_loop])
    inner_pixels = np.array([base_arr[y, x] for x, y in inner_loop])
    wheel_centers = [(14, 62), (22, 62), (29, 62), (37, 62), (44, 62), (51, 62), (7, 59), (60, 59)]
    cells = []
    for i in range(8):
        arr = base_arr.copy()
        r_out = np.roll(outer_pixels, shift=i, axis=0)
        r_in = np.roll(inner_pixels, shift=i, axis=0)
        for (x, y), px in zip(outer_loop, r_out):
            arr[y, x] = px
        for (x, y), px in zip(inner_loop, r_in):
            arr[y, x] = px
        rot_k = -(i % 4)
        for cx, cy in wheel_centers:
            patch = base_arr[cy - 2 : cy + 3, cx - 2 : cx + 3].copy()
            if patch.shape[:2] == (5, 5):
                rot_patch = np.rot90(patch, k=rot_k)
                for dy in range(5):
                    for dx in range(5):
                        if (dy - 2) ** 2 + (dx - 2) ** 2 <= 4:
                            arr[cy - 2 + dy, cx - 2 + dx] = rot_patch[dy, dx]
        cells.append(Image.fromarray(arr))
    return cells


def _animate_tracked_walk_cells(base_sprite, track_loops, wheel_centers):
    """Circulate track-belt pixel loops and rotate 5x5 road-wheel patches clockwise over 8 walk frames."""
    base_arr = np.array(base_sprite)
    loop_pixels = [np.array([base_arr[y, x] for x, y in loop]) for loop in track_loops]
    cells = []
    for i in range(8):
        arr = base_arr.copy()
        for loop, pixels in zip(track_loops, loop_pixels):
            rolled = np.roll(pixels, shift=i, axis=0)
            for (x, y), px in zip(loop, rolled):
                arr[y, x] = px
        rot_k = -(i % 4)
        for cx, cy in wheel_centers:
            patch = base_arr[cy - 2 : cy + 3, cx - 2 : cx + 3].copy()
            if patch.shape[:2] == (5, 5):
                rot_patch = np.rot90(patch, k=rot_k)
                for dy in range(5):
                    for dx in range(5):
                        if (dy - 2) ** 2 + (dx - 2) ** 2 <= 4:
                            arr[cy - 2 + dy, cx - 2 + dx] = rot_patch[dy, dx]
        cells.append(Image.fromarray(arr))
    return cells


def build_zombie_6_walk_cells(base_sprite):
    """Zero-API-call rigid chassis + dual circulating track loops & rotating road wheels for Zombie_6 (85x83)."""
    left_outer = (
        [(x, 75) for x in range(1, 32)]
        + [(31, y) for y in range(76, 81)]
        + [(x, 81) for x in range(30, 0, -1)]
        + [(1, y) for y in range(80, 75, -1)]
    )
    right_outer = (
        [(x, 75) for x in range(36, 72)]
        + [(71, y) for y in range(76, 82)]
        + [(x, 82) for x in range(69, 36, -1)]
        + [(36, y) for y in range(81, 75, -1)]
    )
    wheel_centers = [(5, 78), (12, 78), (18, 78), (25, 78), (38, 78), (44, 78), (51, 78), (57, 78), (64, 78)]
    return _animate_tracked_walk_cells(base_sprite, [left_outer, right_outer], wheel_centers)


def build_enemy_13_walk_cells(base_sprite):
    """Zero-API-call rigid hull + circulating perimeter track & rotating road wheels for Enemy_13 (95x64)."""
    outer_loop = (
        [(x, 53) for x in range(16, 71)]
        + [(71, y) for y in range(54, 62)]
        + [(x, 62) for x in range(68, 21, -1)]
        + [(22 - (62 - y) * 18 // 12, y) for y in range(62, 50, -1)]
    )
    inner_loop = (
        [(x, 63) for x in range(66, 24, -1)]
    )
    wheel_centers = [(6, 50), (18, 55), (26, 59), (34, 59), (41, 59), (49, 59), (56, 59), (64, 59), (70, 55)]
    return _animate_tracked_walk_cells(base_sprite, [outer_loop, inner_loop], wheel_centers)


def build_enemy_6_piston_walk_cells(base_raw_path):
    """Matches vanilla DefineSprite_2511: 4 drum pods stay 100% vertical (0 deg tilt) and alternate rectilinear piston-lift + horizontal slide."""
    im = unmix_magenta_cell(Image.open(resolve_sheet_path(base_raw_path)).convert("RGBA"))
    # Pad back into original 1024x1024 coordinate frame for exact pod masks
    raw_im = Image.open(resolve_sheet_path(base_raw_path)).convert("RGBA")
    arr_full = np.array(raw_im)
    r, g, b = arr_full[:, :, 0].astype(int), arr_full[:, :, 1].astype(int), arr_full[:, :, 2].astype(int)
    bg = (np.minimum(r - g, b - g) > 110) & (g < 115)
    # Build clean unmixed full-size RGBA
    unmixed_crop = unmix_magenta_cell(raw_im)
    ys_fg, xs_fg = np.where(~bg)
    ox, oy = int(xs_fg.min()), int(ys_fg.min())
    full = Image.new("RGBA", raw_im.size, (0, 0, 0, 0))
    full.alpha_composite(unmixed_crop, (ox, oy))
    fa = np.array(full)
    h, w = fa.shape[:2]

    # Exact pod masks on 1024x1024 enemy_6_base_clean.jpg
    # Near-left (rear-near): x=244..444, y=678..904; Near-right (front-near): x=524..724, y=678..904
    # Far-left (rear-far): x=150..235, y=495..668; Far-right (front-far): x=768..845, y=500..668
    rn_box = (244, 678, 444, 904)
    fn_box = (524, 678, 724, 904)
    rf_box = (150, 495, 232, 668)
    ff_box = (772, 500, 845, 668)

    def extract_pod(box, dome_y_start=None):
        x0, y0, x1, y1 = box
        p = np.zeros_like(fa)
        p[y0:y1, x0:x1] = fa[y0:y1, x0:x1]
        if dome_y_start is not None:
            # Trim top corners of dome box above rounded shoulder (keep dark belly out of pod cutout)
            cx = (x0 + x1) * 0.5
            for y in range(y0, min(y0 + 36, y1)):
                t = (y - y0) / 36.0
                half_w = (x1 - x0) * (0.28 + 0.22 * (t ** 0.6))
                p[y, :int(cx - half_w)] = 0
                p[y, int(cx + half_w):] = 0
        return Image.fromarray(p)

    rn_pod = extract_pod(rn_box, dome_y_start=678)
    fn_pod = extract_pod(fn_box, dome_y_start=678)
    rf_pod = extract_pod(rf_box)
    ff_pod = extract_pod(ff_box)

    # Build clean hull layer with all 4 pods erased & belly seamlessly filled behind near pods
    hull_arr = fa.copy()
    # Erase far pods (behind hull)
    hull_arr[495:668, 150:218] = 0
    hull_arr[500:668, 785:845] = 0
    # Erase near pods below belly (y >= 752 -> transparent)
    hull_arr[752:904, 240:450] = 0
    hull_arr[752:904, 520:730] = 0
    # Fill vacated belly behind near pods (y=678..752) using clean middle belly strip (x=456..512)
    belly_sample = fa[678:752, 468:496].mean(axis=1, keepdims=True).astype(np.uint8)
    for x0, x1 in [(276, 428), (546, 704)]:
        for y in range(678, 752):
            # Only overwrite pixels that were opaque in original hull belly span
            # Taper bottom edge to match sloped armored belly silhouette
            t = max(0.0, (y - 728) / 24.0)
            lx = int(x0 + (24 * t if x0 < 400 else 0))
            rx = int(x1 - (24 * t if x0 > 400 else 0))
            hull_arr[y, lx:rx] = belly_sample[y - 678, 0]
            hull_arr[y, x0:lx] = 0
            hull_arr[y, rx:x1] = 0
    hull_im = Image.fromarray(hull_arr)

    # 8-frame rectilinear alternating piston cycle matching DefineSprite_2511 (0 deg tilt!)
    # Pair A = (Front-Near, Rear-Far); Pair B = (Rear-Near, Front-Far)
    # (ax, ay, bx, by, hull_dy) in 1024px units (~10px = 1 native px)
    phases = [
        (  0,   0,   0,   0,  0),  # f1: neutral planted
        ( 16, -24, -10,   0, -4),  # f2: Pair A lifts straight up & slides forward (+X), Pair B glides back
        ( 26, -10, -18,   0, -2),  # f3: Pair A reaches forward extension & descends
        ( 18,   0, -14,   0,  4),  # f4: Pair A plants firmly, hull weight settles 1px
        (  0,   0,   0,   0,  0),  # f5: neutral passing
        (-10,   0,  16, -24, -4),  # f6: Pair B lifts straight up & slides forward (+X), Pair A glides back
        (-18,   0,  26, -10, -2),  # f7: Pair B reaches forward extension & descends
        (-14,   0,  18,   0,  4),  # f8: Pair B plants firmly, hull settles
    ]

    cells = []
    for ax, ay, bx, by, hdy in phases:
        frame = Image.new("RGBA", (w, h), (0, 0, 0, 0))
        # Layer 1: far pods behind hull (Rear-Far = Pair A, Front-Far = Pair B)
        frame.alpha_composite(rf_pod, (ax, ay))
        frame.alpha_composite(ff_pod, (bx, by))
        # Layer 2: rigid hull & Gunner operator
        frame.alpha_composite(hull_im, (0, hdy))
        # Layer 3: near pods in front of belly (Front-Near = Pair A, Rear-Near = Pair B)
        frame.alpha_composite(rn_pod, (bx, by))
        frame.alpha_composite(fn_pod, (ax, ay))
        bb = frame.getbbox()
        cells.append(frame.crop(bb) if bb else frame)
    return cells


def find_core_cx(rgba_img, faction="cobalt"):
    """Faction-aware torso/hull X-centroid so muzzle blasts, blades, or reaching arms don't shift body."""
    arr = np.array(rgba_img)
    r, g, b, a = arr[:, :, 0].astype(int), arr[:, :, 1].astype(int), arr[:, :, 2].astype(int), arr[:, :, 3]
    if faction == "cobalt":
        mask = (a > 128) & (b - r > 35) & (b > 110)
        if np.sum(mask) >= 15:
            return int(round(np.mean(np.where(mask)[1])))
    elif faction == "crimson":
        mask = (a > 128) & (r - b > 40) & (r > 90) & (g < 80)
        if np.sum(mask) >= 15:
            return int(round(np.mean(np.where(mask)[1])))
    # Zombie or fallback: column-density weighted X (ignores thin outstretched arms/weapons)
    opaque = a > 160
    col_counts = opaque.sum(axis=0)
    if col_counts.max() > 0:
        dense = col_counts >= max(2, int(col_counts.max() * 0.45))
        xs = np.where(dense)[0]
        if len(xs) > 0:
            return int(round(np.average(xs, weights=col_counts[xs])))
    return rgba_img.width // 2


def place_on_canvas(sprite, unit_scale, cw, ch, gy, target_x, faction="cobalt", anchor_core=True):
    """Places sprite with single isotropic scale, Stand-locked core-X, and GROUND_Y. Reports overflow."""
    nw = max(1, round(sprite.width * unit_scale))
    nh = max(1, round(sprite.height * unit_scale))
    resized = sprite if unit_scale == 1.0 else sprite.resize((nw, nh), Image.Resampling.LANCZOS)

    if unit_scale != 1.0:
        rgb = ImageEnhance.Contrast(resized.convert("RGB")).enhance(1.06)
        r, g, b = rgb.split()
        _, _, _, a = resized.split()
        a_arr = np.array(a)
        a_arr = np.where(a_arr < 64, 0, np.where(a_arr > 190, 255, a_arr)).astype(np.uint8)
        resized = Image.merge("RGBA", (r, g, b, Image.fromarray(a_arr)))

    canvas = Image.new("RGBA", (cw, ch), (0, 0, 0, 0))
    if anchor_core:
        raw_px = target_x - find_core_cx(resized, faction=faction)
    else:
        raw_px = int(round(target_x - nw / 2))
    raw_py = gy - nh
    px = max(0, min(cw - nw, raw_px))
    py = max(0, min(ch - nh, raw_py))
    overflow = (px != raw_px) or (py != raw_py) or (nw > cw) or (nh > ch)
    canvas.alpha_composite(resized, (px, py))
    return canvas, overflow


def build_stand_frames(base_sprite, cw, ch, gy, cx, planted=False):
    dys = (0, 0, 0, 0) if planted else (0, -1, -1, 0)
    px = max(0, min(cw - base_sprite.width, cx - base_sprite.width // 2))
    frames = []
    for dy in dys:
        canvas = Image.new("RGBA", (cw, ch), (0, 0, 0, 0))
        py = max(0, min(ch - base_sprite.height, gy - base_sprite.height + dy))
        canvas.alpha_composite(base_sprite, (px, py))
        frames.append(canvas)
    return frames, px


def qa_check_unit(unit_key, named_frames, overflows, stand_frames, walk_frames, cw, ch, gy):
    """Verifies zero edge clipping, zero canvas overflow, Stand/Walk height consistency, and BOTTOM_PAD sync."""
    edge_touches = []
    for name, frame in named_frames:
        a = np.array(frame)[:, :, 3] > 20
        if not np.any(a):
            edge_touches.append((name, "EMPTY"))
            continue
        sides = []
        if np.any(a[:, 0]):
            sides.append("L")
        if np.any(a[:, cw - 1]):
            sides.append("R")
        if np.any(a[0, :]):
            sides.append("T")
        if np.any(a[ch - 1, :]):
            sides.append("B")
        if sides:
            edge_touches.append((name, "".join(sides)))

    # Height consistency across Stand and Walk
    stand_h = stand_frames[0].getbbox()[3] - stand_frames[0].getbbox()[1]
    walk_hs = [(f.getbbox()[3] - f.getbbox()[1]) for f in walk_frames if f.getbbox()]
    h_spread = (max(walk_hs) - min(walk_hs)) if walk_hs else 0
    drift_pct = (abs(np.mean(walk_hs) - stand_h) / max(1, stand_h) * 100.0) if walk_hs else 0.0

    # Cross-check CustomSpriteAnimator.as BOTTOM_PAD == ch - gy
    pads = read_bottom_pads()
    as_name = unit_as_name(unit_key)
    pad_val = ch - gy
    if as_name in pads and pads[as_name] != pad_val:
        print(f"[{unit_key}] QA WARN: CustomSpriteAnimator.as BOTTOM_PAD={pads[as_name]} != ch-gy={pad_val}", file=sys.stderr)
    elif as_name not in pads:
        print(f"[{unit_key}] NOTE: Add \"{as_name}\":{pad_val} to CustomSpriteAnimator.as BOTTOM_PAD + UNIT_FOLDERS before ./build.sh")

    if overflows:
        print(f"[{unit_key}] QA WARN canvas overflow/clamp on: {overflows}", file=sys.stderr)
    print(f"[{unit_key}] Geometry: stand_h={stand_h}px, walk_h={min(walk_hs)}..{max(walk_hs)}px (spread={h_spread}px, drift={drift_pct:.1f}%)")
    if edge_touches:
        print(f"[{unit_key}] QA FAIL edge_touch: {edge_touches}", file=sys.stderr)
        return False
    print(f"[{unit_key}] QA PASS: edge_touch=[] across {len(named_frames)} frames")
    return True


def save_gif(frames, path, duration_ms=110, scale=3):
    up = [f.resize((f.width * scale, f.height * scale), Image.Resampling.NEAREST) for f in frames]
    out_imgs = []
    for im in up:
        bg = Image.new("RGBA", im.size, (22, 24, 30, 255))
        bg.alpha_composite(im)
        out_imgs.append(bg.convert("P", palette=Image.Palette.ADAPTIVE, colors=255))
    out_imgs[0].save(path, save_all=True, append_images=out_imgs[1:], duration=duration_ms, loop=0)


def clean_stale_frames(out_dir):
    for pat in ("stand_*.png", "walk_*.png", "s_attack1_*.png", "s_die1_*.png"):
        for p in glob.glob(os.path.join(out_dir, pat)):
            os.remove(p)


def prep_anchor(base_png, out_png, scale=8, pad_ratio=0.35):
    """Gate 1 helper: upscales approved base 8x nearest-neighbor onto generous #FF00FF padding."""
    sp = Image.open(base_png).convert("RGBA")
    up = sp.resize((sp.width * scale, sp.height * scale), Image.Resampling.NEAREST)
    pw = int(round(up.width * pad_ratio))
    ph = int(round(up.height * pad_ratio))
    canvas = Image.new("RGBA", (up.width + 2 * pw, up.height + 2 * ph), (255, 0, 255, 255))
    canvas.alpha_composite(up, (pw, ph))
    os.makedirs(os.path.dirname(os.path.abspath(out_png)), exist_ok=True)
    canvas.convert("RGB").save(out_png)
    print(f"Saved {scale}x anchor ({canvas.width}x{canvas.height}): {out_png}")


def build_lineup(candidate_png, out_png, is_zombie=False, scale=3):
    """Gate 1 helper: 3x in-game scale lineup (0.5x robots vs 1.0x zombies) next to Enemy_1 & Zombie_1."""
    cand = Image.open(candidate_png).convert("RGBA")
    e1 = Image.open(os.path.join(PLAY_SPRITES, "enemy_1_blue_sprite.png")).convert("RGBA")
    z1 = Image.open(os.path.join(PLAY_SPRITES, "zombie_1_remaster_sprite.png")).convert("RGBA")

    def stage_render(im, engine_scale):
        return im.resize(
            (max(1, round(im.width * engine_scale * scale)), max(1, round(im.height * engine_scale * scale))),
            Image.Resampling.NEAREST,
        )

    items = [
        ("Enemy_1 (0.5x)", stage_render(e1, 0.5), f"{e1.width}x{e1.height}"),
        (f"Candidate ({'1.0x' if is_zombie else '0.5x'})", stage_render(cand, 1.0 if is_zombie else 0.5), f"{cand.width}x{cand.height}"),
        ("Zombie_1 (1.0x)", stage_render(z1, 1.0), f"{z1.width}x{z1.height}"),
    ]
    pad, gap = 24, 36
    max_h = max(im.height for _, im, _ in items)
    total_w = pad * 2 + sum(max(im.width, 110) for _, im, _ in items) + gap * (len(items) - 1)
    total_h = pad * 2 + max_h + 44
    canvas = Image.new("RGBA", (total_w, total_h), (26, 30, 38, 255))
    draw = ImageDraw.Draw(canvas)
    ground_y = total_h - 32
    draw.line([(pad // 2, ground_y), (total_w - pad // 2, ground_y)], fill=(90, 120, 150, 255), width=2)
    x = pad
    for label, im, dims in items:
        slot_w = max(im.width, 110)
        canvas.alpha_composite(im, (x + (slot_w - im.width) // 2, ground_y - im.height))
        draw.text((x, ground_y + 6), f"{label}\n{dims}", fill=(220, 230, 240, 255))
        x += slot_w + gap
    os.makedirs(os.path.dirname(os.path.abspath(out_png)), exist_ok=True)
    canvas.save(out_png)
    print(f"Saved 3x scale lineup: {out_png}")


def crop_sheet_frame(sheet_path, cols, rows, index_1based, out_png, pad_ratio=0.30):
    """Gate 2 helper: extracts a single frame (e.g. Frame 4 of Part 1 Death) onto #FF00FF to anchor Part 2."""
    cells = slice_grid_sheet(resolve_sheet_path(sheet_path), cols=cols, rows=rows)
    cell = cells[index_1based - 1]
    pw, ph = int(round(cell.width * pad_ratio)), int(round(cell.height * pad_ratio))
    canvas = Image.new("RGBA", (cell.width + 2 * pw, cell.height + 2 * ph), (255, 0, 255, 255))
    canvas.alpha_composite(cell, (pw, ph))
    os.makedirs(os.path.dirname(os.path.abspath(out_png)), exist_ok=True)
    canvas.convert("RGB").save(out_png)
    print(f"Extracted frame {index_1based}/{len(cells)} -> {out_png}")


def build_unit(unit_key, allow_qa_fail=False):
    cfg = UNITS[unit_key]
    cw, ch, gy, cx = cfg["canvas"]
    faction = unit_faction(unit_key)
    out_dir = os.path.join(PLAY_SPRITES, f"{unit_key}_anim")
    os.makedirs(out_dir, exist_ok=True)
    clean_stale_frames(out_dir)

    base_sprite = Image.open(os.path.join(PLAY_SPRITES, cfg["base"])).convert("RGBA")
    if unit_key == "enemy_4":
        walk_cells = build_enemy_4_walk_cells(base_sprite)
    elif unit_key == "zombie_6" and cfg.get("walk") == "zombie_6_walk_rigid":
        walk_cells = build_zombie_6_walk_cells(base_sprite)
    elif unit_key == "enemy_13" and cfg.get("walk") == "enemy_13_walk_rigid":
        walk_cells = build_enemy_13_walk_cells(base_sprite)
    elif unit_key == "enemy_6" and cfg.get("piston_walk_raw"):
        walk_cells = build_enemy_6_piston_walk_cells(cfg["piston_walk_raw"])
    else:
        walk_cells = load_state_cells(cfg["walk"])
    if unit_key == "zombie_6":
        # Row 1: uniform 256x256; Row 2: cut at exact tank-rear X boundaries [8, 263, 518, 773, 1024] so fireballs aren't chopped
        z6_sheet = Image.open(resolve_sheet_path(cfg["attack"][0])).convert("RGBA")
        cw_cell, ch_cell = z6_sheet.width // 4, z6_sheet.height // 4
        row2_xs = [8, 263, 518, 773, z6_sheet.width]
        attack_cells = [
            unmix_magenta_cell(z6_sheet.crop((c * cw_cell, 0, (c + 1) * cw_cell, ch_cell)))
            for c in range(4)
        ] + [
            unmix_magenta_cell(z6_sheet.crop((row2_xs[c], ch_cell, row2_xs[c + 1], 2 * ch_cell)))
            for c in range(4)
        ]
    else:
        attack_cells = load_state_cells(cfg["attack"])
    death_cells = load_state_cells(cfg["death"])
    for idx_patch, patch_path in cfg.get("death_patch", {}).items():
        patch_cell = unmix_magenta_cell(Image.open(resolve_sheet_path(patch_path)).convert("RGBA"))
        ref_w = death_cells[min(len(death_cells) - 1, idx_patch + 1)].width
        ps = ref_w / float(max(1, patch_cell.width))
        patch_cell = patch_cell.resize((max(1, round(patch_cell.width * ps)), max(1, round(patch_cell.height * ps))), Image.Resampling.LANCZOS)
        death_cells[idx_patch] = patch_cell
    if "death_order" in cfg:
        death_cells = [death_cells[i] for i in cfg["death_order"]]

    # Strictly isotropic scale (scale_x == scale_y). Optional sheet_scales overrides handle zoom deltas across separate calls.
    cal_src = cfg.get("cal_source", "walk")
    ref_cells = {"walk": walk_cells, "attack": attack_cells, "death": death_cells}[cal_src]
    default_scale = cfg.get("unit_scale", base_sprite.height / float(ref_cells[0].height))
    ss = cfg.get("sheet_scales", {})
    walk_scale = 1.0 if (unit_key == "enemy_4" or cfg.get("walk") in ("zombie_6_walk_rigid", "enemy_13_walk_rigid")) else (
        base_sprite.height / float(walk_cells[0].height) if (unit_key == "enemy_6" and cfg.get("piston_walk_raw")) else ss.get("walk", default_scale)
    )
    atk_scale = ss.get("attack", default_scale)
    death_scale = ss.get("death", default_scale)

    print(f"[{unit_key}] Isotropic scales ({faction}): walk={walk_scale:.4f}, atk={atk_scale:.4f}, death={death_scale:.4f}")

    planted = unit_key in PLANTED_STAND_UNITS
    stand_frames, stand_px = build_stand_frames(base_sprite, cw, ch, gy, cx, planted=planted)
    # Lock Walk & Attack horizontal core X to Stand's actual core X -> zero snap between Stand and Walk/Attack
    target_core_x = stand_px + find_core_cx(base_sprite, faction=faction)
    lock_treads = cfg.get("lock_treads", False)
    rigid_attack = cfg.get("rigid_attack", False)
    stand_py = gy - base_sprite.height

    def register_and_place(cells, s0, strip_frac=0.24, y_end_frac=0.94, chunk_scales=None):
        """Per-frame isotropic chassis/tread registration (debris-immune) onto Stand baseline."""
        ref_ry0 = int(base_sprite.height * (1.0 - strip_frac))
        out = []
        for idx, c in enumerate(cells):
            forced = chunk_scales[min(idx // 4, len(chunk_scales) - 1)] if chunk_scales else None
            s, ox, oy, iou = register_chassis(
                c, base_sprite, s0, strip_frac=strip_frac, y_end_frac=y_end_frac,
                scales=[forced] if forced else None,
            )
            nw, nh = max(1, round(c.width * s)), max(1, round(c.height * s))
            resized = c.resize((nw, nh), Image.Resampling.LANCZOS)
            rgb = ImageEnhance.Contrast(resized.convert("RGB")).enhance(1.06)
            a_arr = np.array(resized)[:, :, 3]
            a_arr = np.where(a_arr < 64, 0, np.where(a_arr > 190, 255, a_arr)).astype(np.uint8)
            resized = Image.merge("RGBA", (*rgb.split(), Image.fromarray(a_arr)))
            px, py = stand_px - ox, stand_py + ref_ry0 - oy
            canvas = Image.new("RGBA", (cw, ch), (0, 0, 0, 0))
            canvas.alpha_composite(resized, (px, py))
            ov = px < 0 or py < 0 or px + nw > cw or py + nh > ch
            out.append((canvas, ov, iou, s))
        return out

    def composite_rigid_attack(cells, s0, keep_upper_smoke=False):
        """Extracts ONLY muzzle flashes, backblast, and smoke from aligned Attack cells onto rigid stand_frames[0]."""
        base_canvas = stand_frames[0]
        base_arr = np.array(base_canvas)
        base_fg = base_arr[:, :, 3] > 64
        # Dilate base_fg (3px for zombie_6/enemy_4 to suppress recoil/edge halos, 1px otherwise) so alignment seams are never copied
        dil_iters = 3 if unit_key in ("zombie_6", "enemy_4") else 1
        dil_fg = base_fg.copy()
        for _ in range(dil_iters):
            pad_fg = np.pad(dil_fg, 1, mode="constant")
            dil_fg = (
                pad_fg[1:-1, 1:-1] | pad_fg[:-2, 1:-1] | pad_fg[2:, 1:-1] |
                pad_fg[1:-1, :-2] | pad_fg[1:-1, 2:]
            )
        placed = register_and_place(cells, s0, strip_frac=0.35, y_end_frac=0.98)
        out = []
        for i, (aligned, ov, iou, s) in enumerate(placed, 1):
            aa = np.array(aligned)
            # Keep VFX outside dilated base silhouette, OR bright warm/white weapon/muzzle glow inside silhouette
            warm_glow = (aa[:, :, 3] > 80) & (
                ((aa[:, :, 0].astype(int) - aa[:, :, 2].astype(int) > 30) & (aa[:, :, 0] > 140)) |
                ((aa[:, :, 0] > 215) & (aa[:, :, 1] > 190) & (aa[:, :, 2] > 130))
            )
            vfx_mask = ((aa[:, :, 3] > 20) & (~dil_fg)) | warm_glow
            if keep_upper_smoke:
                neutral_smoke = (
                    (aa[:, :, 3] > 80)
                    & (np.abs(aa[:, :, 0].astype(int) - aa[:, :, 2].astype(int)) < 28)
                    & (aa[:, :, 0] > 95)
                    & (np.abs(aa[:, :, :3].astype(int) - base_arr[:, :, :3].astype(int)).max(axis=2) > 30)
                )
                neutral_smoke[int(ch * 0.62):, :] = False
                vfx_mask |= neutral_smoke
            if unit_key == "zombie_6":
                # Strip cross-cell bleed behind the tank (left of hull center) and adjacent-cell tread corners
                vfx_mask[:, :stand_px + base_sprite.width // 2] = False
                vfx_mask[gy - 20:, stand_px + base_sprite.width - 4:] = False
            vfx_arr = np.zeros_like(aa)
            vfx_arr[vfx_mask] = aa[vfx_mask]
            comp = base_canvas.copy()
            comp.alpha_composite(Image.fromarray(vfx_arr))
            out.append((comp, ov, iou, s))
        return out

    overflows = []
    walk_frames, attack_frames, death_frames = [], [], []
    for i, c in enumerate(walk_cells, 1):
        rigid_w = unit_key == "enemy_4" or cfg.get("walk") in ("zombie_6_walk_rigid", "enemy_13_walk_rigid")
        f, ov = place_on_canvas(c, walk_scale, cw, ch, gy, cx if rigid_w else target_core_x, faction=faction, anchor_core=(not rigid_w))
        walk_frames.append(f)
        if ov:
            overflows.append(f"walk_{i}")

    if rigid_attack:
        for i, (f, ov, iou, s) in enumerate(composite_rigid_attack(attack_cells, atk_scale), 1):
            attack_frames.append(f)
            print(f"[{unit_key}] s_attack1_{i} (rigid-vfx): scale={s:.4f} chassis_iou={iou:.2f}")
            if ov:
                overflows.append(f"s_attack1_{i}")
    elif lock_treads and cfg.get("attack_chunk_scales"):
        stand_arr = np.array(stand_frames[0])
        stand_fg = stand_arr[:, :, 3] > 64
        for i, (f, ov, iou, s) in enumerate(register_and_place(attack_cells, atk_scale, strip_frac=0.20, y_end_frac=0.94, chunk_scales=cfg.get("attack_chunk_scales")), 1):
            if unit_key == "zombie_6":
                fa = np.array(f)
                # Strip any neighbor-cell bleed behind the boss's actual per-row rear silhouette
                for y in range(ch):
                    xs = np.where(stand_fg[y])[0]
                    cutoff = int(xs[0]) - 2 if len(xs) else stand_px + 20
                    fa[y, :max(0, cutoff), :] = 0
                # For f6/f7, f6's fireball overlapped f7's rear armor in the raw sheet; restore rear hull from stand_frames[0]
                if i in (6, 7):
                    fa[:, :stand_px + 34, :] = stand_arr[:, :stand_px + 34, :]
                fa[gy - 20:, stand_px + base_sprite.width - 2:, :] = 0
                f = Image.fromarray(fa)
            attack_frames.append(f)
            print(f"[{unit_key}] s_attack1_{i} (tread-locked): scale={s:.4f} tread_iou={iou:.2f}")
            if ov:
                overflows.append(f"s_attack1_{i}")
    else:
        for i, c in enumerate(attack_cells, 1):
            f, ov = place_on_canvas(c, atk_scale, cw, ch, gy, target_core_x, faction=faction, anchor_core=True)
            attack_frames.append(f)
            if ov:
                overflows.append(f"s_attack1_{i}")

    if lock_treads:
        for i, (f, ov, iou, s) in enumerate(register_and_place(death_cells, death_scale, strip_frac=0.20, y_end_frac=0.94, chunk_scales=cfg.get("death_chunk_scales")), 1):
            death_frames.append(f)
            print(f"[{unit_key}] s_die1_{i} (tread-locked): scale={s:.4f} tread_iou={iou:.2f}")
            if ov:
                overflows.append(f"s_die1_{i}")
    else:
        for i, c in enumerate(death_cells, 1):
            f, ov = place_on_canvas(c, death_scale, cw, ch, gy, cx, faction=faction, anchor_core=False)
            death_frames.append(f)
            if ov:
                overflows.append(f"s_die1_{i}")

    c_attack1_frames = []
    if cfg.get("c_attack1"):
        c_attack1_cells = load_state_cells(cfg["c_attack1"])
        c_atk_scale = ss.get("c_attack1", base_sprite.height / float(c_attack1_cells[0].height))
        if unit_key == "enemy_4":
            for i, (f, ov, iou, s) in enumerate(composite_rigid_attack(c_attack1_cells, c_atk_scale, keep_upper_smoke=True), 1):
                c_attack1_frames.append(f)
                print(f"[{unit_key}] c_attack1_{i} (rigid-vfx): scale={s:.4f} chassis_iou={iou:.2f}")
                if ov:
                    overflows.append(f"c_attack1_{i}")
        else:
            for i, c in enumerate(c_attack1_cells, 1):
                f, ov = place_on_canvas(c, c_atk_scale, cw, ch, gy, target_core_x, faction=faction, anchor_core=True)
                c_attack1_frames.append(f)
                if ov:
                    overflows.append(f"c_attack1_{i}")

    named = (
        [(f"stand_{i}.png", f) for i, f in enumerate(stand_frames, 1)]
        + [(f"walk_{i}.png", f) for i, f in enumerate(walk_frames, 1)]
        + [(f"s_attack1_{i}.png", f) for i, f in enumerate(attack_frames, 1)]
        + [(f"c_attack1_{i}.png", f) for i, f in enumerate(c_attack1_frames, 1)]
        + [(f"s_die1_{i}.png", f) for i, f in enumerate(death_frames, 1)]
    )
    qa_ok = qa_check_unit(unit_key, named, overflows, stand_frames, walk_frames, cw, ch, gy)

    for fname, f in named:
        f.save(os.path.join(out_dir, fname))

    casualty = death_frames[-1]
    bbox = casualty.getbbox()
    casualty_tight = casualty.crop(bbox) if bbox else casualty
    casualty_tight.save(os.path.join(out_dir, f"{unit_key}_casualty.png"))

    sheet = Image.new("RGBA", (8 * cw, 4 * ch), (0, 0, 0, 0))
    for r, row_frames in enumerate([stand_frames, walk_frames, attack_frames, death_frames]):
        for c, f in enumerate(row_frames):
            sheet.alpha_composite(f, (c * cw, r * ch))
    sheet.save(os.path.join(out_dir, f"{unit_key}_spritesheet.png"))

    scale = 3
    pad = 16
    row_h = ch * scale + 28
    sw, sh = 8 * cw * scale + pad * 2, 4 * row_h + pad * 2 + 26
    sc = Image.new("RGBA", (sw, sh), (22, 24, 30, 255))
    draw = ImageDraw.Draw(sc)
    draw.text((pad, 10), f"{cfg['title']} - 4-STATE ANIMATION SUITE (3x)", fill=(235, 240, 245, 255))
    labels = ["STAND (4f)", "WALK (8f)", "ATTACK (8f)", "DEATH (8f)"]
    for r, (lbl, row_frames) in enumerate(zip(labels, [stand_frames, walk_frames, attack_frames, death_frames])):
        ry = pad + 26 + r * row_h
        draw.text((pad, ry), lbl, fill=(140, 190, 255, 255))
        for c, f in enumerate(row_frames):
            up = f.resize((cw * scale, ch * scale), Image.Resampling.NEAREST)
            sc.alpha_composite(up, (pad + c * cw * scale, ry + 16))
    os.makedirs(CUR_BRAIN_ARTIFACTS, exist_ok=True)
    showcase_path = os.path.join(CUR_BRAIN_ARTIFACTS, f"{unit_key}_animation_showcase_3x.png")
    sc.save(showcase_path)
    save_gif(walk_frames, os.path.join(out_dir, f"{unit_key}_walk_3x.gif"), duration_ms=110)
    save_gif(attack_frames, os.path.join(out_dir, f"{unit_key}_attack_3x.gif"), duration_ms=100)
    save_gif(death_frames, os.path.join(out_dir, f"{unit_key}_death_3x.gif"), duration_ms=130)
    print(f"[{unit_key}] Saved {out_dir} & {showcase_path}")
    return qa_ok or allow_qa_fail


def main():
    p = argparse.ArgumentParser(description="Unified RVZ sprite builder & Gate 1/2 helpers.")
    p.add_argument("units", nargs="*", help="Unit keys to build (default: all UNITS)")
    p.add_argument("--allow-qa-fail", action="store_true", help="Exit 0 even if QA edge_touch fails")
    p.add_argument("--prep-anchor", nargs=2, metavar=("BASE_PNG", "OUT_PNG"), help="Create 8x #FF00FF reference anchor")
    p.add_argument("--lineup", nargs=2, metavar=("CANDIDATE_PNG", "OUT_PNG"), help="Create 3x scale lineup vs Enemy_1 & Zombie_1")
    p.add_argument("--zombie", action="store_true", help="Use 1.0x stage scale for --lineup candidate")
    p.add_argument("--crop-frame", nargs=5, metavar=("SHEET", "COLS", "ROWS", "IDX", "OUT_PNG"), help="Extract 1-based frame onto #FF00FF for Part 2 continuity")
    args = p.parse_args()

    if args.prep_anchor:
        prep_anchor(args.prep_anchor[0], args.prep_anchor[1])
        return
    if args.lineup:
        build_lineup(args.lineup[0], args.lineup[1], is_zombie=args.zombie)
        return
    if args.crop_frame:
        s, c, r, idx, out = args.crop_frame
        crop_sheet_frame(s, int(c), int(r), int(idx), out)
        return

    keys = args.units or list(UNITS.keys())
    ok = True
    for k in keys:
        ok = build_unit(k, allow_qa_fail=args.allow_qa_fail) and ok
    sys.exit(0 if ok else 1)


if __name__ == "__main__":
    main()
