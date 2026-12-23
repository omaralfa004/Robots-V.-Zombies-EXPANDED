"""
Generates tailored Russian military uniform outfits for the Big Brute
(play/sprites/brute_winter/outfits/*.png) using the original Zombie_4
pixel silhouette, directional lighting, and rigged walk/punch parts:
  - imperial_captain_uniform (olive-khaki tunic, crimson/gold epaulettes, belt, jackboots)
  - russian_shinel_greatcoat (heavy slate-grey wool greatcoat, burgundy tabs, pewter brass)
  - winter_field_gymnasterka (sage-olive field tunic, mustard/crimson piping, dark boots)

Each uniform replaces the bare ripped tank top & exposed belly with a buttoned
stand-up collar coat, chest pocket flaps, buckled officer waist belt, flared
coat skirt, cuffed sleeves exposing giant green fists, breeches & tall jackboots.
"""
from pathlib import Path
import math
import numpy as np
from PIL import Image

import build_brute_punch as bp

ROOT = Path("/Users/alfa04/Desktop/R.V.Z - REA/artifacts/robots-vs-zombies-miniclip")
SHEET = ROOT / "play" / "sprites" / "brute" / "sheet.png"
OUT_DIR = ROOT / "play" / "sprites" / "brute_winter"
ART = Path("/Users/alfa04/.gemini/antigravity/brain/abed6d65-2635-4700-bbe5-959f5e63e8da")
CW, CH = 72, 60


UNIFORM_THEMES = {
    "imperial_captain_uniform": {
        "coat_rgb":   (146, 126, 78),
        "collar_rgb": (122, 104, 62),
        "piping_rgb": (164, 40, 40),
        "ep_rgb":     (178, 42, 40),
        "ep_gold":    (208, 172, 68),
        "btn_rgb":    (204, 168, 66),
        "belt_rgb":   (56, 34, 22),
        "pants_rgb":  (74, 66, 48),
        "boot_rgb":   (34, 26, 22),
        "cuff_rgb":   (112, 96, 58),
        "cuff_trim":  (164, 42, 42),
        "seed": 19,
    },
    "russian_shinel_greatcoat": {
        "coat_rgb":   (84, 92, 104),
        "collar_rgb": (64, 72, 84),
        "piping_rgb": (152, 38, 42),
        "ep_rgb":     (154, 42, 44),
        "ep_gold":    (188, 156, 70),
        "btn_rgb":    (188, 176, 118),
        "belt_rgb":   (36, 28, 26),
        "pants_rgb":  (46, 50, 58),
        "boot_rgb":   (24, 24, 28),
        "cuff_rgb":   (64, 70, 82),
        "cuff_trim":  (148, 42, 44),
        "seed": 41,
    },
    "imperial_guards_tunic": {
        "coat_rgb":   (52, 78, 64),
        "collar_rgb": (40, 60, 50),
        "piping_rgb": (168, 44, 44),
        "ep_rgb":     (174, 42, 42),
        "ep_gold":    (206, 170, 66),
        "btn_rgb":    (196, 162, 66),
        "belt_rgb":   (44, 28, 20),
        "pants_rgb":  (38, 46, 48),
        "boot_rgb":   (24, 22, 22),
        "cuff_rgb":   (40, 60, 50),
        "cuff_trim":  (178, 146, 62),
        "seed": 71,
    },
}


def recolor_lum(fa: np.ndarray, mask: np.ndarray, rgb_target, base_lum: float, lo=14, hi=232):
    rr, gg, bb = fa[:, :, 0], fa[:, :, 1], fa[:, :, 2]
    lum = (0.30 * rr + 0.59 * gg + 0.11 * bb) / max(1.0, base_lum)
    for c in range(3):
        fa[mask, c] = np.clip(rgb_target[c] * lum[mask], lo, hi)


def add_blood_wear(fa: np.ndarray, mask: np.ndarray, seed_val: int, anchor_xy):
    ys, xs = np.where(mask)
    if len(ys) == 0:
        return
    ax, ay = anchor_xy
    b1x = ax + ((seed_val % 5) - 2) * 1.1
    b1y = ay + 2.5
    b2x = ax - ((seed_val % 3) + 1) * 1.4
    b2y = ay + 6.5
    yy, xx = np.mgrid[0:CH, 0:CW]
    stains = mask & (
        (((xx - b1x) ** 2 + (yy - b1y) ** 2) <= 2.4)
        | (((xx - b2x) ** 2 + (yy - b2y) ** 2) <= 1.8)
    )
    fa[stains, 0] = np.clip(fa[stains, 0] * 0.52 + 44, 16, 118)
    fa[stains, 1] = np.clip(fa[stains, 1] * 0.28 + 6, 8, 34)
    fa[stains, 2] = np.clip(fa[stains, 2] * 0.28 + 8, 8, 38)


def apply_coat_insignia(fa: np.ndarray, coat_area: np.ndarray, cfg: dict, exclude_mask: np.ndarray):
    """Draw collar, piping, double epaulettes, placket buttons, chest pockets, leather belt, and coat hem."""
    yy, xx = np.mgrid[0:CH, 0:CW]
    valid = coat_area & (~exclude_mask)

    bottom_edge = coat_area.copy()
    bottom_edge[:-1, :] &= (~coat_area[1:, :])
    bottom_edge &= (yy >= 34) & (~exclude_mask)
    fa[bottom_edge, :3] = np.clip(np.array(cfg["coat_rgb"]) * 0.22, 14, 48)

    collar_m = valid & (xx >= 32) & (xx <= 45) & (yy >= 17) & (yy <= 21)
    recolor_lum(fa, collar_m, cfg["collar_rgb"], 105.0)
    fa[valid & (xx >= 33) & (xx <= 44) & (yy == 19), :3] = cfg["piping_rgb"]

    ep_near = valid & (yy >= 14) & (yy <= 18) & (xx >= 26) & (xx <= 33) & (yy >= 27 - 0.45 * xx) & (yy <= 30 - 0.45 * xx)
    ep_far = valid & (yy >= 20) & (yy <= 22) & (xx >= 44) & (xx <= 47)
    fa[ep_near | ep_far, :3] = cfg["ep_rgb"]
    ep_in = ep_near & (yy >= 28 - 0.45 * xx) & (yy <= 29 - 0.45 * xx) & (xx >= 27) & (xx <= 32)
    fa[ep_in, :3] = cfg["ep_gold"]

    for y in range(20, 39):
        cx = int(round(41.5 + 2.2 * math.sin((y - 20) / 18.0 * math.pi)))
        if 0 <= cx < CW and valid[y, cx]:
            fa[y, cx, :3] = np.clip(fa[y, cx, :3] * 0.62, 12, 180)
        if y in (22, 26, 29, 35) and 0 <= cx + 1 < CW and valid[y, cx + 1]:
            fa[y, cx + 1, :3] = cfg["btn_rgb"]

    for px0, px1, py_top in [(33, 37, 23), (45, 48, 23)]:
        flap = valid & (xx >= px0) & (xx <= px1) & (yy == py_top)
        fa[flap, :3] = np.clip(np.array(cfg["coat_rgb"]) * 1.06, 20, 230)
        p_rim = valid & (yy == py_top + 1) & (xx >= px0) & (xx <= px1)
        fa[p_rim, :3] = np.clip(np.array(cfg["coat_rgb"]) * 0.42, 14, 150)
        bx = (px0 + px1) // 2
        if valid[py_top + 1, bx]:
            fa[py_top + 1, bx, :3] = cfg["btn_rgb"]

    for x in range(21, 51):
        by_c = 31.2 + 0.06 * (x - 36)
        for y in range(29, 36):
            if not valid[y, x]:
                continue
            d = y - by_c
            if abs(d) <= 1.35:
                shade = 1.15 if d < -0.5 else (0.58 if d > 0.55 else 0.92)
                fa[y, x, :3] = np.clip(np.array(cfg["belt_rgb"]) * shade, 10, 140)
            elif 1.35 < d <= 2.2:
                fa[y, x, :3] = np.clip(fa[y, x, :3] * 0.65, 12, 200)
    buckle_m = valid & (xx >= 42) & (xx <= 45) & (yy >= 31) & (yy <= 33)
    fa[buckle_m, :3] = cfg["btn_rgb"]
    if valid[32, 43]:
        fa[32, 43, :3] = np.clip(np.array(cfg["belt_rgb"]) * 0.75, 12, 100)


def make_uniform_torso(torso_src: np.ndarray, cfg: dict) -> np.ndarray:
    """
    Tailor a full Russian military captain jacket over Brute's torso_src:
    keeps head + bloody jaw completely intact while transforming vest + exposed
    belly into a buttoned wool tunic with stand-up collar, epaulettes, pockets,
    buckled leather belt, and coat skirt.
    """
    fa = torso_src.copy()
    rr, gg, bb, aa = fa[..., 0], fa[..., 1], fa[..., 2], fa[..., 3]
    op = aa > 80
    yy, xx = np.mgrid[0:CH, 0:CW]

    is_blood = op & (rr >= gg + 16) & (rr >= bb + 16)
    is_vest = op & (bb >= gg + 2) & (gg >= 50) & (~is_blood)
    is_belly = op & (gg >= bb + 10) & (gg >= 55) & (yy >= 29) & (~is_blood)
    is_head = op & (yy <= 21) & (~is_vest) & (~is_belly)

    # Expand bottom skirt across the tiny torn-hem notch (x=28..38, y=34..39) so coat hangs continuously
    skirt_fill = np.zeros_like(op)
    for y in range(34, 40):
        for x in range(24, 49):
            if not op[y, x] and (y <= 37 or (32 <= x <= 46)):
                if np.any(op[max(0, y - 4) : y, x]) and (x >= 24 and x <= 48):
                    skirt_fill[y, x] = True
    for y, x in zip(*np.where(skirt_fill)):
        above_ys = np.where(op[:y, x])[0]
        if len(above_ys) > 0:
            src_y = int(above_ys[-1])
            lum_decay = 0.90 if y < 38 else 0.78
            fa[y, x, :3] = np.clip(fa[src_y, x, :3] * lum_decay, 18, 200)
            fa[y, x, 3] = 255

    coat_area = is_vest | is_belly | skirt_fill
    recolor_lum(fa, is_vest | skirt_fill, cfg["coat_rgb"], 112.0, lo=16, hi=228)
    recolor_lum(fa, is_belly, cfg["coat_rgb"], 108.0, lo=16, hi=228)

    apply_coat_insignia(fa, coat_area, cfg, is_head | is_blood)
    add_blood_wear(fa, coat_area & (~is_blood), cfg["seed"], (40.0, 25.0))
    fa[~coat_area] = 0
    return fa


def make_sleeved_arm(arm_arr: np.ndarray, shoulder_xy, sleeve_radius: float, cfg: dict, is_hanging_s0: bool = False) -> np.ndarray:
    """
    Wrap a tailored military uniform wool sleeve + trimmed cuff cleanly over
    the upper arm & elbow of a real Brute arm model, keeping the entire green
    muscular forearm & clenched fist opaque so it draws ON TOP of the coat/belt!
    """
    fa = arm_arr.copy()
    aa = fa[..., 3]
    op = aa > 60
    yy, xx = np.mgrid[0:CH, 0:CW]
    dist = np.hypot(xx - shoulder_xy[0], yy - shoulder_xy[1])

    if is_hanging_s0:
        in_sleeve = op & (yy <= 30)
        in_cuff = op & (yy >= 28) & (yy <= 30)
        in_trim = op & (yy == 28)
        below_cuff = op & (yy == 31)
    else:
        in_sleeve = op & (dist <= sleeve_radius)
        in_cuff = op & (dist >= sleeve_radius - 2.2) & (dist <= sleeve_radius)
        in_trim = op & (dist >= sleeve_radius - 2.2) & (dist <= sleeve_radius - 1.2)
        below_cuff = op & (dist > sleeve_radius) & (dist <= sleeve_radius + 1.1)

    recolor_lum(fa, in_sleeve, cfg["coat_rgb"], 108.0, lo=16, hi=222)
    recolor_lum(fa, in_cuff, cfg["cuff_rgb"], 104.0, lo=16, hi=200)
    recolor_lum(fa, in_trim, cfg["cuff_trim"], 108.0, lo=16, hi=200)
    # Subtle 1px cast shadow from sleeve cuff onto green forearm
    fa[below_cuff, :3] = np.clip(fa[below_cuff, :3] * 0.65, 14, 200)
    return fa


def make_uniform_leg(leg_arr: np.ndarray, cfg: dict, is_far: bool = False) -> np.ndarray:
    """Turn Brute leg into military riding breeches tucked into tall leather jackboots."""
    fa = leg_arr.copy()
    rr, gg, bb, aa = fa[..., 0], fa[..., 1], fa[..., 2], fa[..., 3]
    op = aa > 60
    yy, xx = np.mgrid[0:CH, 0:CW]

    is_green = op & (gg >= bb + 8) & (gg >= 40)
    # Breeches cover trouser thigh cleanly down to knee (y <= 47); tall jackboots cover ankle & boot (y >= 47)!
    is_pants = op & (~is_green) & (yy < 48)
    is_boot = op & ((yy >= 47) | is_green)
    is_boot_cuff = op & (yy == 47)

    dim = 0.86 if is_far else 1.0
    recolor_lum(fa, is_pants, tuple(int(c * dim) for c in cfg["pants_rgb"]), 44.0, lo=10, hi=190)
    # Tall dark leather jackboots preserving original calf/boot highlight/shadow curve!
    boot_base_lum = 82.0 if not is_far else 70.0
    recolor_lum(fa, is_boot, tuple(int(c * dim) for c in cfg["boot_rgb"]), boot_base_lum, lo=10, hi=130)
    # Slight boot top cuff rim
    fa[is_boot_cuff, :3] = np.clip(np.array(cfg["boot_rgb"]) * (1.25 * dim), 14, 96)
    fa[~(is_pants | is_boot)] = 0
    return fa


def make_die_uniform(slot_arr: np.ndarray, slot: int, cfg: dict) -> np.ndarray:
    """Overlay full Russian military tunic, belt, sleeve cuffs & jackboots on Brute death frames 20..27."""
    fa = slot_arr.copy()
    rr, gg, bb, aa = fa[..., 0], fa[..., 1], fa[..., 2], fa[..., 3]
    op = aa > 80
    yy, xx = np.mgrid[0:CH, 0:CW]

    is_blood = op & (rr >= gg + 16) & (rr >= bb + 16)
    is_vest = op & (bb >= gg + 2) & (gg >= 50) & (~is_blood)
    is_pants = op & (bb >= gg - 1) & (gg < 65) & (rr < 68) & (~is_vest) & (~is_blood)
    green = op & (gg >= bb + 10) & (gg >= 45) & (~is_blood)

    vys, vxs = np.where(is_vest)
    if len(vys) == 0:
        return np.zeros_like(slot_arr)
    vcx, vcy = float(np.mean(vxs)), float(np.mean(vys))

    # Feet/boots region sits near trouser ankles (within 9px of trouser max x/y on ground, away from head)
    pys, pxs = np.where(is_pants)
    is_boot = np.zeros_like(op)
    is_belly = np.zeros_like(op)
    if len(pys) > 0:
        pcx, pcy = float(np.mean(pxs)), float(np.mean(pys))
        # Belly lies right between vest center and pelvis center!
        mid_x, mid_y = (vcx + pcx) * 0.52, (vcy + pcy) * 0.52
        is_belly = green & (
            ((xx - mid_x) ** 2 + (yy - mid_y) ** 2) <= 9.5 ** 2
        )
        # Keep jaw/skull clean: exclude blood jaw neighborhood!
        blood_roi = is_blood & (xx <= (30 if slot >= 23 else 42))
        jys, jxs = np.where(blood_roi)
        if len(jys) > 0:
            jx, jy = float(np.mean(jxs)), float(np.mean(jys))
            is_belly &= (((xx - jx) ** 2 + (yy - jy) ** 2) >= 10.5 ** 2)
        # Feet are green pixels near pants outside belly & head (down/right of pants)
        dist_p = np.hypot(xx - pcx, yy - pcy)
        is_boot = green & (~is_belly) & (dist_p <= 14.5) & ((yy >= pcy - 2) | (xx >= pcx + 3))
        if len(jys) > 0:
            is_boot &= (((xx - jx) ** 2 + (yy - jy) ** 2) >= 10.5 ** 2)

    coat_area = is_vest | is_belly
    recolor_lum(fa, coat_area, cfg["coat_rgb"], 108.0, lo=16, hi=224)
    recolor_lum(fa, is_pants, cfg["pants_rgb"], 46.0, lo=10, hi=180)
    recolor_lum(fa, is_boot, cfg["boot_rgb"], 82.0, lo=10, hi=120)

    # Belt stripe dividing vest & pelvis/belly cleanly
    if len(pys) > 0:
        bx_m, by_m = (vcx + pcx) * 0.52, (vcy + pcy) * 0.52
        # Perpendicular axis to vest->pelvis vector
        vx, vy = pcx - vcx, pcy - vcy
        vn = max(1e-4, math.hypot(vx, vy))
        ux, uy = vx / vn, vy / vn
        proj = (xx - bx_m) * ux + (yy - by_m) * uy
        belt_m = coat_area & (np.abs(proj) <= 1.4)
        recolor_lum(fa, belt_m, cfg["belt_rgb"], 90.0, lo=10, hi=120)
        ep_m = coat_area & (proj <= -7.0) & (proj >= -9.0) & (xx <= vcx - 1.0)
        fa[ep_m, :3] = cfg["ep_rgb"]

    add_blood_wear(fa, coat_area, cfg["seed"], (vcx, vcy))
    keep = coat_area | is_pants | is_boot
    fa[~keep] = 0
    return fa


def build_uniform_sheet(oid: str, cfg: dict, orig_im: Image.Image, parts: dict) -> Image.Image:
    """Assemble full 28-frame Band 1 uniform overlay matching stand/walk/punch/die exact frames."""
    torso_clean_u = make_uniform_torso(parts["torso_clean"], cfg)
    torso_punch_u = make_uniform_torso(parts["torso_punch"], cfg)

    arm0_u = make_sleeved_arm(parts["arm_s0"], (29.0, 21.0), 10.5, cfg, is_hanging_s0=True)
    arm12_u = make_sleeved_arm(parts["arm_s12"], (28.0, 20.5), 11.5, cfg)
    arm13_u = make_sleeved_arm(parts["arm_s13"], (28.0, 19.5), 11.0, cfg)
    arm14_u = make_sleeved_arm(parts["arm_s14_up"], (32.5, 21.5), 12.5, cfg)

    pelvis_u = make_uniform_leg(parts["pelvis"], cfg, is_far=False)
    near_u = make_uniform_leg(parts["near_leg"], cfg, is_far=False)
    far_u = make_uniform_leg(parts["far_leg"], cfg, is_far=True)

    legs_stand_u = make_uniform_leg(parts["legs_stand"], cfg)
    legs_wide_u = make_uniform_leg(parts["legs_wide"], cfg)
    legs_coil_u = make_uniform_leg(parts["legs_coil"], cfg)
    legs_lunge_u = make_uniform_leg(parts["legs_lunge"], cfg)
    legs_map = {
        "legs_stand": legs_stand_u,
        "legs_wide": legs_wide_u,
        "legs_coil": legs_coil_u,
        "legs_lunge": legs_lunge_u,
    }

    sheet = Image.new("RGBA", (CW * 8, CH * 4), (0, 0, 0, 0))

    # 1) Stand frames 0..3: match slot 0 pose (with tiny native breath shift on 1..3 if any)
    for s in range(4):
        s_arr = np.array(orig_im.crop(((s % 8) * CW, (s // 8) * CH, ((s % 8) + 1) * CW, ((s // 8) + 1) * CH)), dtype=np.float32)
        dy_b = 0.0 if s in (0, 3) else 0.5
        c = Image.new("RGBA", (CW, CH), (0, 0, 0, 0))
        c.alpha_composite(bp.transform_part(legs_stand_u, (34.0, 44.0), (34.0, 44.0), 0.0))
        c.alpha_composite(bp.transform_part(torso_clean_u, (34.0, 37.0), (34.0, 37.0 + dy_b), 0.0))
        c.alpha_composite(bp.transform_part(arm0_u, (29.0, 21.0), (29.0, 21.0 + dy_b), 0.0))
        sheet.paste(c, ((s % 8) * CW, (s // 8) * CH))

    # 2) Full-stride walk frames 4..11 (exact keyframes matching build_brute_punch.py!)
    NH_PIV = (25.5, 40.5)
    FH_PIV = (39.5, 40.5)
    SH0 = (29.0, 21.0)
    walk_keyframes = [
        ((23.5, 39.8),  -9.0, (41.0, 41.0),  +4.0, 0.0,  1.0, 2.0, (30.0, 21.5), +13.0),
        ((29.5, 37.5),  +3.0, (36.5, 41.2),   0.0, 0.0,  1.5, 1.5, (29.5, 22.0),  +5.0),
        ((36.5, 38.2), +10.0, (30.5, 41.0),  -6.0, 0.5, -1.0, 1.0, (29.5, 20.5),  -8.0),
        ((40.5, 40.5),  +5.0, (25.0, 40.0), -10.0, 1.0,  0.5, 2.5, (29.8, 20.8), -11.0),
        ((38.5, 40.5),  +2.0, (27.0, 39.5),  -8.0, 0.5,  1.0, 2.0, (29.6, 21.0),  -6.0),
        ((33.0, 40.8),  -1.0, (32.5, 38.2),  +3.0, 0.0,  1.5, 1.5, (29.2, 21.8),  +1.0),
        ((27.5, 40.2),  -7.0, (38.5, 38.5),  +9.0, 0.0, -1.0, 1.5, (29.5, 20.2), +11.0),
        ((24.0, 39.8), -10.0, (41.0, 41.0),  +5.0, 0.0,  0.5, 2.0, (30.0, 21.0), +15.0),
    ]
    for i, wf in enumerate(walk_keyframes):
        (n_hip, n_ccw, f_hip, f_ccw, tdx, tdy, tdeg_cw, dst_sh, arm_ccw) = wf
        c = Image.new("RGBA", (CW, CH), (0, 0, 0, 0))
        c.alpha_composite(bp.transform_part(far_u, FH_PIV, f_hip, f_ccw))
        c.alpha_composite(bp.transform_part(pelvis_u, (32.0, 41.0), (32.0 + tdx, 41.0 + tdy * 0.5), 0.0))
        c.alpha_composite(bp.transform_part(near_u, NH_PIV, n_hip, n_ccw))
        c.alpha_composite(bp.transform_part(torso_clean_u, (34.0, 37.0), (34.0 + tdx, 37.0 + tdy), -tdeg_cw))
        c.alpha_composite(bp.transform_part(arm0_u, SH0, dst_sh, arm_ccw))
        s = 4 + i
        sheet.paste(c, ((s % 8) * CW, (s // 8) * CH))

    # 3) Heavy punch frames 12..19 (exact keyframes matching build_brute_punch.py!)
    SH12, SH13, SH14 = (28.0, 20.5), (28.0, 19.5), (32.5, 21.5)
    arms_u_map = {"arm_s0": arm0_u, "arm_s12": arm12_u, "arm_s13": arm13_u, "arm_s14_up": arm14_u}
    punch_keyframes = [
        ("legs_wide",   0,  0.0, -1.0,  0.5, -2.5, "arm_s12",     SH12, (27.5, 21.0), -14.0, 1.00,  0.0),
        ("legs_coil",  -1,  0.0, -2.5,  1.5, -4.5, "arm_s13",     SH13, (26.0, 21.0), -22.0, 1.00,  0.0),
        ("legs_lunge", -1, -0.5,  1.0,  0.0,  3.5, "arm_s14_ext", SH14, (32.5, 20.5), +22.0, 1.03, 14.0),
        ("legs_lunge",  1, -1.0,  4.0,  0.5,  7.0, "arm_s14_ext", SH14, (36.5, 21.5), +36.0, 1.06, 15.0),
        ("legs_lunge",  1, -0.5,  4.0,  1.5,  6.0, "arm_s14_ext", SH14, (36.0, 22.5), +28.0, 1.05, 14.0),
        ("legs_wide",   1,  0.0,  2.0,  1.0,  3.0, "arm_s14_ext", SH14, (32.5, 22.0),  +6.0, 1.01,  5.0),
        ("legs_wide",   0,  0.0,  1.0,  0.5,  1.0, "arm_s0",      SH0,  (30.0, 21.5), +13.0, 1.00,  0.0),
        ("legs_stand",  0,  0.0,  0.0,  0.0,  0.0, "arm_s0",      SH0,  (29.0, 21.0),  +2.0, 1.00,  0.0),
    ]
    for i, kf in enumerate(punch_keyframes):
        (legs_k, ldx, ldy, tdx, tdy, tdeg_cw, arm_k, src_sh, dst_sh, arm_ccw, ascale, wrist_extra) = kf
        c = Image.new("RGBA", (CW, CH), (0, 0, 0, 0))
        c.alpha_composite(bp.transform_part(legs_map[legs_k], (34.0, 44.0), (34.0 + ldx, 44.0 + ldy), 0.0))
        c.alpha_composite(bp.transform_part(torso_punch_u, (34.0, 37.0), (34.0 + tdx, 37.0 + tdy), -tdeg_cw))
        if arm_k == "arm_s14_ext":
            dx_w, dy_w = (49.5 - src_sh[0]) * ascale, (30.2 - src_sh[1]) * ascale
            rad = math.radians(-arm_ccw)
            wx = dst_sh[0] + dx_w * math.cos(rad) - dy_w * math.sin(rad)
            wy = dst_sh[1] + dx_w * math.sin(rad) + dy_w * math.cos(rad)
            c.alpha_composite(bp.transform_part(arm14_u, src_sh, dst_sh, arm_ccw, ascale))
            c.alpha_composite(bp.transform_part(
                parts["arm_s14_fist"], (51.5, 31.5),
                (wx + 0.8 * math.cos(rad), wy + 0.8 * math.sin(rad)),
                arm_ccw + wrist_extra, ascale + 0.02,
            ))
        else:
            c.alpha_composite(bp.transform_part(arms_u_map[arm_k], src_sh, dst_sh, arm_ccw, ascale))
        s = 12 + i
        sheet.paste(c, ((s % 8) * CW, (s // 8) * CH))

    # 4) Death frames 20..27
    for s in range(20, 28):
        s_arr = np.array(orig_im.crop(((s % 8) * CW, (s // 8) * CH, ((s % 8) + 1) * CW, ((s // 8) + 1) * CH)), dtype=np.float32)
        du = make_die_uniform(s_arr, s, cfg)
        sheet.paste(Image.fromarray(du.astype(np.uint8), "RGBA"), ((s % 8) * CW, (s // 8) * CH))

    return sheet


def export_brute_uniforms():
    orig_im = Image.open(SHEET).convert("RGBA")
    parts = bp.extract_parts(Image.open(bp.BAK).convert("RGBA"))
    bw, bh = CW * 8, CH * 4
    outfits_dir = OUT_DIR / "outfits"
    outfits_dir.mkdir(parents=True, exist_ok=True)
    # Remove old tank-top outfits so only the Russian military uniforms remain
    for old in outfits_dir.glob("*.png"):
        old.unlink()

    built = {}
    for oid, cfg in UNIFORM_THEMES.items():
        sh = build_uniform_sheet(oid, cfg, orig_im, parts)
        oatlas = Image.new("RGBA", (bw, bh * 3), (0, 0, 0, 0))
        oatlas.paste(sh, (0, bh))
        oatlas.save(outfits_dir / f"{oid}.png")
        built[oid] = sh
        print(f"Built Brute uniform: {oid}")

    # Render 4x audit strip comparing orig Brute vs all 3 Russian uniform Brutes (with hats!)
    body = Image.open(OUT_DIR / "body.png").convert("RGBA")
    hats = {
        "imperial_captain_uniform": "officer_cap",
        "russian_shinel_greatcoat": "ushanka_burgundy",
        "imperial_guards_tunic": "papakha_fur",
    }
    cols = [0, 4, 6, 7, 13, 15, 17, 22]
    audit = Image.new("RGBA", (CW * len(cols), CH * 4), (38, 42, 48, 255))
    # Row 0: Original Brute
    for ci, s in enumerate(cols):
        fr = orig_im.crop(((s % 8) * CW, (s // 8) * CH, ((s % 8) + 1) * CW, ((s // 8) + 1) * CH))
        audit.alpha_composite(fr, (ci * CW, 0))
    # Rows 1..3: 3 Uniform Brutes
    for ri, (oid, hid) in enumerate(hats.items(), start=1):
        hat_im = Image.open(OUT_DIR / "hats" / f"{hid}.png").convert("RGBA")
        merged = Image.new("RGBA", (bw, bh), (0, 0, 0, 0))
        merged.alpha_composite(body.crop((0, bh, bw, bh * 2)))
        merged.alpha_composite(built[oid])
        merged.alpha_composite(hat_im)
        for ci, s in enumerate(cols):
            fr = merged.crop(((s % 8) * CW, (s // 8) * CH, ((s % 8) + 1) * CW, ((s // 8) + 1) * CH))
            audit.alpha_composite(fr, (ci * CW, ri * CH))
    audit.resize((audit.width * 2, audit.height * 2), Image.Resampling.NEAREST).save(ART / "z4_uniform_audit.png")

    # Animated walk + punch GIF showing imperial_captain_uniform + ushanka_burgundy
    hat_ush = Image.open(OUT_DIR / "hats" / "ushanka_burgundy.png").convert("RGBA")
    demo_sheet = Image.new("RGBA", (bw, bh), (0, 0, 0, 0))
    demo_sheet.alpha_composite(body.crop((0, bh, bw, bh * 2)))
    demo_sheet.alpha_composite(built["imperial_captain_uniform"])
    demo_sheet.alpha_composite(hat_ush)
    gif_frames = []
    for s in list(range(4, 12)) + list(range(4, 12)) + list(range(12, 20)):
        bg = Image.new("RGBA", (CW, CH), (38, 42, 48, 255))
        bg.alpha_composite(demo_sheet.crop(((s % 8) * CW, (s // 8) * CH, ((s % 8) + 1) * CW, ((s // 8) + 1) * CH)))
        gif_frames.append(bg.convert("RGB").resize((CW * 3, CH * 3), Image.Resampling.NEAREST))
    gif_frames[0].save(ART / "z4_uniform_demo.gif", save_all=True, append_images=gif_frames[1:], duration=95, loop=0)
    print("Saved z4_uniform_audit.png and z4_uniform_demo.gif")


def export_brute_t2_uniforms():
    """
    Build brute_t2_winter (Salmon-skinned Axe Brute T2 in all 3 Russian military
    uniforms + locked officer hats), keeping the held bloody hatchet & arms visible.
    """
    import build_winter_packs as wp

    t2_sheet = ROOT / "play" / "sprites" / "brute_t2" / "sheet.png"
    t2_dir = ROOT / "play" / "sprites" / "brute_t2_winter"
    orig_im = Image.open(t2_sheet).convert("RGBA")
    frames = []
    yy, xx = np.mgrid[0:CH, 0:CW]

    for s in range(28):
        fa = np.array(orig_im.crop(((s % 8) * CW, (s // 8) * CH, ((s % 8) + 1) * CW, ((s // 8) + 1) * CH)), dtype=np.float32)
        rr, gg, bb, aa = fa[..., 0], fa[..., 1], fa[..., 2], fa[..., 3]
        op = aa > 80
        is_skin = op & (rr > gg + 24) & (gg > 50)
        is_blood = op & (rr >= gg + 22) & (gg <= 50)
        is_axe_steel = op & ((np.minimum(rr, np.minimum(gg, bb)) >= 132) | ((bb >= rr - 2) & (gg >= 95) & (rr < 165) & (~is_skin)))
        is_vest = op & (np.abs(rr - gg) <= 24) & (gg >= 55) & (~is_axe_steel) & (~is_skin) & (~is_blood)
        is_pants = op & (np.abs(rr - gg) <= 22) & (gg < 62) & (rr < 72) & (~is_vest) & (~is_axe_steel) & (~is_blood)

        if s < 20:
            skull_seed = is_skin & (xx >= 32) & (xx <= 54) & (yy >= 4) & (yy <= 20)
        else:
            blood_roi = is_blood & (xx <= (30 if s >= 23 else 42))
            jaw_cc = wp.largest_cc(blood_roi)
            if jaw_cc:
                jx, jy = float(np.mean([p[1] for p in jaw_cc])), float(np.mean([p[0] for p in jaw_cc]))
                skull_seed = is_skin & (((xx - jx) ** 2 + (yy - jy) ** 2) <= 9.5 ** 2)
            else:
                skull_seed = is_skin
        best = wp.largest_cc(skull_seed)
        hx = float(np.mean([p[1] for p in best])) if best else 42.0
        hy = float(np.mean([p[0] for p in best])) if best else 14.0
        frames.append({
            "slot": s, "orig": fa, "op": op, "skull_seed": skull_seed,
            "is_skin": is_skin, "is_blood": is_blood, "is_vest": is_vest,
            "is_pants": is_pants, "is_axe": is_axe_steel, "hx": hx, "hy": hy, "head_deg": 0.0,
        })

    wp.fit_head_rigid(frames, CW, CH, init_radius=8, allow_upright_nod=True)

    outfit_sheets = {}
    for oid, cfg in UNIFORM_THEMES.items():
        sh = Image.new("RGBA", (CW * 8, CH * 4), (0, 0, 0, 0))
        for f in frames:
            s = f["slot"]
            fa = f["orig"].copy()
            op = f["op"]
            # Protect held hatchet & swinging axe blade/shaft across all poses
            axe_guard = f["is_axe"].copy()
            if s < 12:
                # Stand/walk: diagonal wooden axe handle across belly -> right hip (30,34)->(47,42) + blade head
                vx, vy = 17.0, 8.0
                t = np.clip(((xx - 30.0) * vx + (yy - 34.0) * vy) / (vx * vx + vy * vy), 0.0, 1.0)
                shaft = np.hypot(xx - (30.0 + t * vx), yy - (34.0 + t * vy)) <= 2.3
                axe_guard |= shaft | ((xx >= 42) & (yy >= 38))
            elif 12 <= s < 20:
                # Attack cleave frames: keep arm/hand/axe blade clean
                axe_guard |= bp.dilate4(f["is_axe"])

            if s < 20:
                is_belly = f["is_skin"] & (yy >= 30) & (yy <= 40) & (xx >= 35) & (xx <= 50) & (~axe_guard)
                # Restrict upper arm sleeve on stand/walk (x<=33, y<=30); skip sleeve on overhead cleave 13..16 so axe swing stays crisp
                is_sleeve = f["is_skin"] & (xx >= 21) & (xx <= 33) & (yy >= 16) & (yy <= 30) & (~axe_guard) if (s < 13 or s > 16) else np.zeros_like(op)
                is_cuff = is_sleeve & (yy >= 28)
                is_trim = is_sleeve & (yy == 28)
                is_boots = f["is_skin"] & (yy >= 48) & (~axe_guard)
            else:
                is_belly = np.zeros_like(op)
                is_sleeve = np.zeros_like(op)
                is_cuff = np.zeros_like(op)
                is_trim = np.zeros_like(op)
                is_boots = np.zeros_like(op)

            coat_m = f["is_vest"] | is_belly
            recolor_lum(fa, coat_m, cfg["coat_rgb"], 98.0, lo=16, hi=224)
            recolor_lum(fa, is_sleeve, cfg["coat_rgb"], 118.0, lo=16, hi=220)
            recolor_lum(fa, is_cuff, cfg["cuff_rgb"], 110.0, lo=16, hi=200)
            recolor_lum(fa, is_trim, cfg["cuff_trim"], 112.0, lo=16, hi=200)
            recolor_lum(fa, f["is_pants"], cfg["pants_rgb"], 34.0, lo=10, hi=180)
            recolor_lum(fa, is_boots, cfg["boot_rgb"], 110.0, lo=10, hi=120)

            vys, vxs = np.where(coat_m)
            if len(vys) > 0:
                vcx, vcy = float(np.mean(vxs)), float(np.mean(vys))
                if s < 20:
                    apply_coat_insignia(fa, coat_m, cfg, axe_guard | f["is_blood"] | (yy <= 16))
                add_blood_wear(fa, coat_m & (~axe_guard), cfg["seed"], (vcx, vcy))

            keep = (coat_m | is_sleeve | f["is_pants"] | is_boots) & (~axe_guard)
            fa[~keep] = 0
            sh.paste(Image.fromarray(fa.astype(np.uint8), "RGBA"), ((s % 8) * CW, (s // 8) * CH))
        outfit_sheets[oid] = sh

    # Reuse crisp locked Brute hat pixel art from T1 hats scaled identically to T2 frames
    t1_hats_dir = OUT_DIR / "hats"
    # Build hat_sheets by reusing T1 pixel sprites stamped at T2 skull poses
    hat_sheets = {}
    for hid in ("ushanka_burgundy", "officer_cap", "papakha_fur"):
        t1_h = Image.open(t1_hats_dir / f"{hid}.png").convert("RGBA")
        hs = Image.new("RGBA", (CW * 8, CH * 4), (0, 0, 0, 0))
        # Crop slot 0 hat template from T1 at slot 0 head center (39.5, 11.4)
        h_fr0 = t1_h.crop((0, 0, CW, CH))
        ha = np.array(h_fr0)
        hys, hxs = np.where(ha[..., 3] > 80)
        if len(hys) > 0:
            hx_m, hy_m = float(np.mean(hxs)), float(np.mean(hys))
            box_im = h_fr0.crop((int(hxs.min()), int(hys.min()), int(hxs.max()) + 1, int(hys.max()) + 1))
            px_loc = hx_m - int(hxs.min())
            py_loc = hy_m - int(hys.min()) + 3.2
            for f in frames:
                fr_h = Image.new("RGBA", (CW, CH), (0, 0, 0, 0))
                wp.stamp_overlay(fr_h, (box_im, (px_loc, py_loc)), f["hx"], f["hy"], f["head_deg"], dy_off=-0.4, ox_mul=0.4)
                hs.paste(fr_h, ((f["slot"] % 8) * CW, (f["slot"] // 8) * CH))
        hat_sheets[hid] = hs

    wp.export_4band_pack(t2_dir, orig_im, CW, CH, outfit_sheets, hat_sheets)
    print("Built brute_t2_winter clean (axes & T2 uniforms).")


if __name__ == "__main__":
    export_brute_uniforms()
    export_brute_t2_uniforms()
