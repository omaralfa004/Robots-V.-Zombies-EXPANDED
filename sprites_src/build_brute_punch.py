"""
Rebuilds Brute (Zombie_4) walk cycle (slots 4..11, walk_1..8) with a true
alternating full-stride bipedal gait AND attack animation (slots 12..19,
s_attack1_1..8) with a smooth heavyweight punch, preserving 100% of the
original Brute pixel art models (torso, head, arms, legs) and 72x60 bounds.
"""
from pathlib import Path
import numpy as np
from PIL import Image

ROOT = Path("/Users/alfa04/Desktop/R.V.Z - REA/artifacts/robots-vs-zombies-miniclip")
BAK = ROOT / "sprites_src" / "zombie_4_anim_orig_backup.png"
SHEET = ROOT / "play" / "sprites" / "brute" / "sheet.png"
ART = Path("/Users/alfa04/.gemini/antigravity/brain/abed6d65-2635-4700-bbe5-959f5e63e8da")

CW, CH = 72, 60


def dilate4(m: np.ndarray) -> np.ndarray:
    out = m.copy()
    out[1:, :] |= m[:-1, :]
    out[:-1, :] |= m[1:, :]
    out[:, 1:] |= m[:, :-1]
    out[:, :-1] |= m[:, 1:]
    return out


def seg_corridor(xx, yy, pts, radii):
    """Build clean union-of-capsules ROI mask around exact arm bone segments."""
    m = np.zeros_like(xx, dtype=bool)
    for (ax, ay), (bx, by), (r0, r1) in zip(pts[:-1], pts[1:], zip(radii[:-1], radii[1:])):
        vx, vy = bx - ax, by - ay
        l2 = max(1e-4, vx * vx + vy * vy)
        t = np.clip(((xx - ax) * vx + (yy - ay) * vy) / l2, 0.0, 1.0)
        dist = np.hypot(xx - (ax + t * vx), yy - (ay + t * vy))
        rad = r0 * (1.0 - t) + r1 * t
        m |= (dist <= rad)
    return m


def extract_arm_cutout(slot_arr: np.ndarray, roi_mask: np.ndarray) -> np.ndarray:
    """
    Extract intact original green arm pixels + 1px dark rim strictly inside
    the arm corridor mask (never grabbing head, cheek, mouth, or belly).
    """
    rr, gg, bb, aa = slot_arr[..., 0], slot_arr[..., 1], slot_arr[..., 2], slot_arr[..., 3]
    is_green = (aa > 60) & (gg >= bb + 8) & (gg >= 40) & roi_mask
    # Keep dark outline/crease pixels touching green arm (excluding bluish vest & keeping inside slightly padded roi)
    roi_rim = dilate4(roi_mask)
    rim_cand = dilate4(is_green) & (~is_green) & (aa > 40) & roi_rim
    is_vest_pixel = (bb >= gg + 2) & (gg >= 48)
    is_brown_chin = (rr > gg + 4)
    is_rim = rim_cand & (~is_vest_pixel) & (~is_brown_chin) & (np.maximum(np.maximum(rr, gg), bb) < 92)
    mask = is_green | is_rim
    out = np.zeros_like(slot_arr)
    out[mask] = slot_arr[mask]
    return out


def extract_parts(orig_im: Image.Image):
    def get_slot(s):
        return np.array(orig_im.crop(((s % 8) * CW, (s // 8) * CH, ((s % 8) + 1) * CW, ((s // 8) + 1) * CH)), dtype=np.float32)

    s0 = get_slot(0)
    s12 = get_slot(12)
    s13 = get_slot(13)
    s14 = get_slot(14)
    yy, xx = np.mgrid[0:CH, 0:CW]

    # 1) Clean armless upper body (head + vest + belly, y <= 40)
    s0_green = (s0[..., 3] > 60) & (s0[..., 1] >= s0[..., 2] + 10) & (s0[..., 1] >= 45)
    near_arm_s0 = s0_green & (xx >= 24) & (xx <= 37) & (yy >= 17) & (yy <= 42)
    near_arm_s0_clean = dilate4(near_arm_s0) & (yy >= 18) & (yy <= 41) & (xx >= 25) & (xx <= 38)

    upper0 = s0.copy()
    upper0[yy > 40] = 0
    upper0[near_arm_s0_clean] = 0

    s14_shift = np.zeros_like(s14)
    s14_shift[:, :-1] = s14[:, 1:]
    torso = upper0.copy()
    patch_hole = (torso[..., 3] < 40) & (xx >= 26) & (xx <= 39) & (yy >= 20) & (yy <= 38)
    s14_vest_or_belly = (s14_shift[..., 3] > 80) & (
        ((s14_shift[..., 2] >= s14_shift[..., 1] + 2) & (s14_shift[..., 1] >= 50)) |
        ((yy >= 30) & (xx >= 35) & (xx <= 49))
    )
    take_s14 = patch_hole & s14_vest_or_belly
    torso[take_s14] = s14_shift[take_s14]

    # Inpaint tiny shoulder hole under deltoid cleanly from neighboring vest pixels
    for _ in range(8):
        hole = (torso[..., 3] < 80) & (xx >= 24) & (xx <= 36) & (yy >= 18) & (yy <= 35)
        ys, xs = np.where(hole)
        if len(ys) == 0:
            break
        for y, x in zip(ys, xs):
            nbrs = []
            for dy, dx in ((-1, 0), (1, 0), (0, -1), (0, 1)):
                ny, nx = y + dy, x + dx
                if 0 <= ny < CH and 0 <= nx < CW and torso[ny, nx, 3] > 140 and (torso[ny, nx, 2] >= torso[ny, nx, 1]):
                    nbrs.append(torso[ny, nx])
            if nbrs:
                torso[y, x] = np.mean(nbrs, axis=0)

    # Keep crisp original torso silhouette for walk (zero belly flap overhang!),
    # and add a 2px dark hem/belt bridge ONLY for heavy forward-lean punch frames.
    torso_clean = torso.copy()
    torso_punch = torso.copy()
    for x in range(18, 51):
        col_op = np.where(torso_punch[:41, x, 3] > 120)[0]
        if len(col_op) > 0:
            by = int(col_op.max())
            # Only extend vest/pants/dark hem pixels downwards, never bright green belly!
            is_belly_green = (torso_punch[by, x, 1] >= torso_punch[by, x, 2] + 10) and (torso_punch[by, x, 1] >= 75)
            fill_px = np.array([24, 26, 26, 255], dtype=np.float32) if is_belly_green else torso_punch[by, x]
            for dy_fill in (1, 2):
                ny = min(CH - 1, by + dy_fill)
                if torso_punch[ny, x, 3] < 80:
                    torso_punch[ny, x] = fill_px

    # Fill ONLY internal under-armpit seam pixels (x=28..33, y=20..26), preserving outer back singlet curvature!
    for y in range(20, 26):
        for x in range(28, 33):
            if torso_clean[y, x, 3] < 80:
                torso_clean[y, x] = np.array([76, 78, 96, 255], dtype=np.float32)
                torso_punch[y, x] = torso_clean[y, x]

    # 2) Far guard fist from slot 12
    far_fist = np.zeros_like(s12)
    ff_m = (s12[..., 3] > 40) & (xx >= 49) & (xx <= 58) & (yy >= 21) & (yy <= 31)
    far_fist[ff_m] = s12[ff_m]

    # 3) Clean lower legs/hips sets (y >= 36) from slots 0, 12, 13, 14
    def legs_from(slot_arr):
        la = slot_arr.copy()
        la[yy < 36] = 0
        return la

    legs_stand = legs_from(s0)
    hand_cut = (xx >= 30) & (xx <= 37) & (yy >= 36) & (yy <= 41) & (legs_stand[..., 1] >= legs_stand[..., 2] + 8)
    legs_stand[dilate4(hand_cut) & (yy <= 41) & (xx >= 30) & (xx <= 37)] = 0
    for y in range(37, 42):
        for x in range(30, 38):
            if legs_stand[y, x, 3] < 80 and legs_stand[min(CH - 1, y + 1), x, 3] > 140:
                legs_stand[y, x] = legs_stand[min(CH - 1, y + 1), x]

    legs_wide = legs_from(s12)
    legs_coil = legs_from(s13)
    legs_lunge = legs_from(s14)
    legs_lunge[(xx >= 53) & (yy < 40)] = 0

    # 3b) Independent near_leg, far_leg, and hip pelvis cutouts from slots 0 & 14 for full-stride walk
    # Solid dark-trouser hip bridge (y=36..44, x=22..43) so wide leg strides never open a waist slit or rear tail
    pelvis = np.zeros_like(s14)
    pel_m = (legs_lunge[..., 3] > 60) & (yy >= 36) & (yy <= 45) & (xx >= 22) & (xx <= 44) & (legs_lunge[..., 1] < legs_lunge[..., 2] + 10)
    pelvis[pel_m] = legs_lunge[pel_m]
    # Ensure upper waist bridge behind torso hem (y=36..41, x=22..42) is solidly filled with dark trouser slate
    bridge = (yy >= 36) & (yy <= 41) & (xx >= 22) & (xx <= 42) & (pelvis[..., 3] < 120)
    pelvis[bridge] = np.array([28, 30, 30, 255], dtype=np.float32)

    # Near leg (viewer-side brighter leg from slot 0: x=17..31, y=38..55, hip around (25.5, 40.5))
    near_leg = np.zeros_like(s0)
    is_green_hi = (legs_stand[..., 1] >= legs_stand[..., 2] + 8) & (yy <= 44)
    nl_m = (legs_stand[..., 3] > 60) & (xx >= 17) & (xx <= 31) & (yy >= 38) & (yy <= 55) & (~is_green_hi)
    near_leg[nl_m] = legs_stand[nl_m]
    near_leg[(xx == 31) & (yy >= 48)] = 0
    near_leg[(xx == 17) & (yy >= 46)] = 0

    # Far leg (back-side slightly deeper shaded leg from slot 0: x=35..50, y=38..54, hip around (39.5, 40.5))
    far_leg = np.zeros_like(s0)
    fl_m = (legs_stand[..., 3] > 60) & (xx >= 35) & (xx <= 50) & (yy >= 38) & (yy <= 54) & (~is_green_hi)
    far_leg[fl_m] = legs_stand[fl_m]
    fl_op = far_leg[..., 3] > 60
    far_leg[fl_op, :3] = np.clip(far_leg[fl_op, :3] * 0.85, 12, 255)

    # 4) Harvest REAL original arm models from slots 0, 12, 13, 14 with exact bone-corridor masks
    #    so zero head, cheek, mouth, or green belly pixels bleed into the rotating arm layers!
    roi_s0 = seg_corridor(xx, yy, [(29.0, 21.0), (31.5, 30.0), (34.0, 39.0)], [5.2, 4.1, 3.8]) & (~((xx >= 35) & (yy >= 31) & (yy <= 35)))
    roi_s12 = seg_corridor(xx, yy, [(28.0, 20.5), (28.0, 29.5), (35.5, 30.0)], [5.2, 4.5, 4.2]) & (yy <= 33)
    roi_s13 = seg_corridor(xx, yy, [(28.0, 19.5), (27.5, 27.5), (34.5, 27.0)], [5.2, 4.4, 4.2]) & (yy <= 32)
    # In slot 14, split forearm before wrist bend (t~0.75) and re-align intact s14 fist flush with forearm!
    roi_s14_up = (
        seg_corridor(xx, yy, [(32.5, 22.0), (43.5, 27.5), (50.0, 30.8)], [5.6, 5.4, 4.7])
        & (~((xx >= 37) & (yy <= 20)))
        & (~((xx <= 46) & (yy >= 30)))
    )
    roi_s14_fist = seg_corridor(xx, yy, [(50.2, 31.2), (56.5, 35.5)], [4.7, 4.5])

    arm_s0 = extract_arm_cutout(s0, roi_s0)
    arm_s12 = extract_arm_cutout(s12, roi_s12)
    arm_s13 = extract_arm_cutout(s13, roi_s13)
    arm_s14_up = extract_arm_cutout(s14, roi_s14_up)
    arm_s14_fist = extract_arm_cutout(s14, roi_s14_fist)

    return {
        "torso_clean": torso_clean,
        "torso_punch": torso_punch,
        "far_fist": far_fist,
        "legs_stand": legs_stand,
        "legs_wide": legs_wide,
        "legs_coil": legs_coil,
        "legs_lunge": legs_lunge,
        "pelvis": pelvis,
        "near_leg": near_leg,
        "far_leg": far_leg,
        "arm_s0": arm_s0,
        "arm_s12": arm_s12,
        "arm_s13": arm_s13,
        "arm_s14_up": arm_s14_up,
        "arm_s14_fist": arm_s14_fist,
    }


def transform_part(arr: np.ndarray, src_pivot_xy, dst_pivot_xy, ccw_deg: float, scale: float = 1.0) -> Image.Image:
    """
    Pivot-accurate rigid transform with 3x supersampling + clean alpha cutoff so
    real original arm/torso pixel models preserve muscle ridges, highlights & outline.
    """
    im = Image.fromarray(arr.astype(np.uint8), "RGBA")
    pad = 24
    big = Image.new("RGBA", (CW + pad * 2, CH + pad * 2), (0, 0, 0, 0))
    big.paste(im, (pad, pad))

    S = 3
    up = big.resize((big.width * S, big.height * S), Image.Resampling.NEAREST)
    px = (src_pivot_xy[0] + pad) * S
    py = (src_pivot_xy[1] + pad) * S

    if abs(scale - 1.0) > 0.005:
        # Scale around pivot
        sw = max(1, int(round(up.width * scale)))
        sh = max(1, int(round(up.height * scale)))
        up_s = up.resize((sw, sh), Image.Resampling.NEAREST)
        sc_canvas = Image.new("RGBA", up.size, (0, 0, 0, 0))
        npx = int(round(px - px * scale))
        npy = int(round(py - py * scale))
        sc_canvas.paste(up_s, (npx, npy))
        up = sc_canvas

    rot = up.rotate(ccw_deg, resample=Image.Resampling.BILINEAR, center=(px, py))
    dn = rot.resize(big.size, Image.Resampling.NEAREST)
    a = np.array(dn)
    a[..., 3] = np.where(a[..., 3] >= 120, 255, 0)

    # Shift from src_pivot to dst_pivot
    ox = int(round(dst_pivot_xy[0] - src_pivot_xy[0]))
    oy = int(round(dst_pivot_xy[1] - src_pivot_xy[1]))
    out = Image.new("RGBA", (CW, CH), (0, 0, 0, 0))
    out.paste(Image.fromarray(a, "RGBA"), (ox - pad, oy - pad))
    return out


def main():
    orig_im = Image.open(BAK).convert("RGBA")
    parts = extract_parts(orig_im)

    # Pivots of each real extracted arm model:
    # arm_s0:  shoulder (29.0, 21.0), hanging down
    # arm_s12: shoulder (28.0, 20.5), curled fist forward
    # arm_s13: shoulder (28.0, 19.5), tighter coiled fist
    # arm_s14: shoulder (32.5, 21.5), full arm extending down-right at ~-35 deg;
    #          rotating +35 deg CCW makes it aim DEAD HORIZONTAL right!
    SH0 = (29.0, 21.0)
    SH12 = (28.0, 20.5)
    SH13 = (28.0, 19.5)
    SH14 = (32.5, 21.5)

    NH_PIV = (25.5, 40.5)
    FH_PIV = (39.5, 40.5)

    # 8-frame full-stride bipedal walk cycle (slots 4..11, walk_1..8)
    # Planted weight-bearing soles remain nearly level on floor (y=54..55); swinging
    # legs lift cleanly (dy -2..3px) and pitch softly (-10..+10 deg) so boots never float awkwardly.
    # (near_hip, near_ccw, far_hip, far_ccw, tdx, tdy, tdeg_cw, dst_sh, arm_ccw, show_far_fist, far_off)
    walk_keyframes = [
        # 4 (walk_1): Contact A - far foot flat forward (x~41..50), near foot pushing off back (x~18..27)
        ((23.5, 39.8),  -9.0, (41.0, 41.0),  +4.0, 0.0,  1.0, 2.0, (30.0, 21.5), +13.0, False, ( 0, 0)),
        # 5 (walk_2): Down/Pass A - weight lowers onto far leg; near knee lifts & drives forward
        ((29.5, 37.5),  +3.0, (36.5, 41.2),   0.0, 0.0,  1.5, 1.5, (29.5, 22.0),  +5.0, False, ( 0, 0)),
        # 6 (walk_3): High Reach A - near leg strides forward in front of center; arm swings back
        ((36.5, 38.2), +10.0, (30.5, 41.0),  -6.0, 0.5, -1.0, 1.0, (29.5, 20.5),  -8.0, True,  (-5, 1)),
        # 7 (walk_4): Stomp Strike A - near foot stomps firmly forward (x~40..49), far foot extends back
        ((40.5, 40.5),  +5.0, (25.0, 40.0), -10.0, 1.0,  0.5, 2.5, (29.8, 20.8), -11.0, True,  (-4, 1)),
        # 8 (walk_5): Contact B - weight settles onto forward near foot; far foot lifts behind
        ((38.5, 40.5),  +2.0, (27.0, 39.5),  -8.0, 0.5,  1.0, 2.0, (29.6, 21.0),  -6.0, False, ( 0, 0)),
        # 9 (walk_6): Down/Pass B - near leg supports weight firmly; far knee lifts & drives forward
        ((33.0, 40.8),  -1.0, (32.5, 38.2),  +3.0, 0.0,  1.5, 1.5, (29.2, 21.8),  +1.0, False, ( 0, 0)),
        # 10 (walk_7): High Reach B - far leg strides forward out in front past near leg
        ((27.5, 40.2),  -7.0, (38.5, 38.5),  +9.0, 0.0, -1.0, 1.5, (29.5, 20.2), +11.0, False, ( 0, 0)),
        # 11 (walk_8): Stomp Strike B - far foot stomps flat forward (x~41..50), near trails back
        ((24.0, 39.8), -10.0, (41.0, 41.0),  +5.0, 0.0,  0.5, 2.0, (30.0, 21.0), +15.0, False, ( 0, 0)),
    ]

    new_sheet = orig_im.copy()
    walk_rendered = []
    for i, wf in enumerate(walk_keyframes):
        (n_hip, n_ccw, f_hip, f_ccw, tdx, tdy, tdeg_cw, dst_sh, arm_ccw, show_far, far_off) = wf
        canvas = Image.new("RGBA", (CW, CH), (0, 0, 0, 0))

        if show_far:
            ff_im = transform_part(parts["far_fist"], (53.0, 26.0), (53.0 + far_off[0], 26.0 + far_off[1]), 0.0)
            canvas.alpha_composite(ff_im)

        # Far leg -> Hip pelvis socket -> Near leg (clean z-order when striding past each other!)
        far_im = transform_part(parts["far_leg"], FH_PIV, f_hip, f_ccw)
        canvas.alpha_composite(far_im)

        pel_im = transform_part(parts["pelvis"], (32.0, 41.0), (32.0 + tdx, 41.0 + tdy * 0.5), 0.0)
        canvas.alpha_composite(pel_im)

        near_im = transform_part(parts["near_leg"], NH_PIV, n_hip, n_ccw)
        canvas.alpha_composite(near_im)

        torso_im = transform_part(parts["torso_clean"], (34.0, 37.0), (34.0 + tdx, 37.0 + tdy), -tdeg_cw)
        canvas.alpha_composite(torso_im)

        arm_im = transform_part(parts["arm_s0"], SH0, dst_sh, arm_ccw)
        canvas.alpha_composite(arm_im)

        s = 4 + i
        new_sheet.paste(canvas, ((s % 8) * CW, (s // 8) * CH))
        walk_rendered.append(canvas)

    # 8-frame heavy punch choreography preserving real arm models (slots 12..19)
    # (legs_k, ldx, ldy, tdx, tdy, tdeg_cw, arm_k, src_sh, dst_sh, arm_ccw_deg, arm_scale, wrist_extra_ccw, show_far, far_off)
    keyframes = [
        # 12: Windup Start - coiled bent arm (arm_s12) pulls slightly back & low behind hip
        ("legs_wide",   0,  0.0, -1.0,  0.5, -2.5, "arm_s12",     SH12, (27.5, 21.0), -14.0, 1.00,  0.0, True,  (-6,  1)),
        # 13: Deep Coil - tighter coiled arm (arm_s13) cocks hard behind back/shoulder
        ("legs_coil",  -1,  0.0, -2.5,  1.5, -4.5, "arm_s13",     SH13, (26.0, 21.0), -22.0, 1.00,  0.0, True,  (-5,  1)),
        # 14: Explosive Whip Forward - extending arm + aligned fist drive fast across chest
        ("legs_lunge", -1, -0.5,  1.0,  0.0,  3.5, "arm_s14_ext", SH14, (32.5, 20.5), +22.0, 1.03, 14.0, False, ( 0,  0)),
        # 15: FULL HEAVY IMPACT - horizontal arm + straight fist punch (no wrist cave-in!)
        ("legs_lunge",  1, -1.0,  4.0,  0.5,  7.0, "arm_s14_ext", SH14, (36.5, 21.5), +36.0, 1.06, 15.0, False, ( 0,  0)),
        # 16: Follow-Through - body weight carries slightly forward/down, fist stays locked
        ("legs_lunge",  1, -0.5,  4.0,  1.5,  6.0, "arm_s14_ext", SH14, (36.0, 22.5), +28.0, 1.05, 14.0, False, ( 0,  0)),
        # 17: Recoil - weight shifts back, heavy extended arm drops down-forward
        ("legs_wide",   1,  0.0,  2.0,  1.0,  3.0, "arm_s14_ext", SH14, (32.5, 22.0),  +6.0, 1.01,  5.0, False, ( 0,  0)),
        # 18: Swing Down - real hanging arm (arm_s0) swings down toward rest
        ("legs_wide",   0,  0.0,  1.0,  0.5,  1.0, "arm_s0",      SH0,  (30.0, 21.5), +13.0, 1.00,  0.0, False, ( 0,  0)),
        # 19: Settle to Ready - connects cleanly to stand_1 / walk_1
        ("legs_stand",  0,  0.0,  0.0,  0.0,  0.0, "arm_s0",      SH0,  (29.0, 21.0),  +2.0, 1.00,  0.0, False, ( 0,  0)),
    ]

    import math
    rendered_frames = []
    for i, kf in enumerate(keyframes):
        (legs_k, ldx, ldy, tdx, tdy, tdeg_cw, arm_k, src_sh, dst_sh, arm_ccw, ascale, wrist_extra, show_far, far_off) = kf
        canvas = Image.new("RGBA", (CW, CH), (0, 0, 0, 0))

        if show_far:
            ff_im = transform_part(parts["far_fist"], (53.0, 26.0), (53.0 + far_off[0], 26.0 + far_off[1]), 0.0)
            canvas.alpha_composite(ff_im)

        legs_im = transform_part(parts[legs_k], (34.0, 44.0), (34.0 + ldx, 44.0 + ldy), 0.0)
        canvas.alpha_composite(legs_im)

        torso_im = transform_part(parts["torso_punch"], (34.0, 37.0), (34.0 + tdx, 37.0 + tdy), -tdeg_cw)
        canvas.alpha_composite(torso_im)

        if arm_k == "arm_s14_ext":
            dx_w, dy_w = (49.5 - src_sh[0]) * ascale, (30.2 - src_sh[1]) * ascale
            rad = math.radians(-arm_ccw)
            wx = dst_sh[0] + dx_w * math.cos(rad) - dy_w * math.sin(rad)
            wy = dst_sh[1] + dx_w * math.sin(rad) + dy_w * math.cos(rad)
            # Nudge fist forward ~1px along arm axis so forearm overlaps cleanly with zero seam
            f_rad = math.radians(-(arm_ccw + wrist_extra * 0.4))
            up_im = transform_part(parts["arm_s14_up"], src_sh, dst_sh, arm_ccw, ascale)
            fist_im = transform_part(
                parts["arm_s14_fist"],
                (51.5, 31.5),
                (wx + 0.8 * math.cos(rad), wy + 0.8 * math.sin(rad)),
                arm_ccw + wrist_extra,
                ascale + 0.02,
            )
            canvas.alpha_composite(up_im)
            canvas.alpha_composite(fist_im)
        else:
            arm_im = transform_part(parts[arm_k], src_sh, dst_sh, arm_ccw, ascale)
            canvas.alpha_composite(arm_im)

        s = 12 + i
        new_sheet.paste(canvas, ((s % 8) * CW, (s // 8) * CH))
        rendered_frames.append(canvas)

    new_sheet.save(SHEET)
    print(f"Updated slots 4..19 (full-stride walk + rigid punch) on {SHEET}")

    wstrip = Image.new("RGBA", (CW * 8, CH * 2), (38, 42, 48, 255))
    for i in range(8):
        s = 4 + i
        old_fr = orig_im.crop(((s % 8) * CW, (s // 8) * CH, ((s % 8) + 1) * CW, ((s // 8) + 1) * CH))
        wstrip.alpha_composite(old_fr, (i * CW, 0))
        wstrip.alpha_composite(walk_rendered[i], (i * CW, CH))
    wstrip.resize((wstrip.width * 2, wstrip.height * 2), Image.Resampling.NEAREST).save(ART / "z4_walk_compare.png")

    strip = Image.new("RGBA", (CW * 8, CH * 2), (38, 42, 48, 255))
    for i in range(8):
        s = 12 + i
        old_fr = orig_im.crop(((s % 8) * CW, (s // 8) * CH, ((s % 8) + 1) * CW, ((s // 8) + 1) * CH))
        strip.alpha_composite(old_fr, (i * CW, 0))
        strip.alpha_composite(rendered_frames[i], (i * CW, CH))
    strip.resize((strip.width * 2, strip.height * 2), Image.Resampling.NEAREST).save(ART / "z4_punch_compare.png")

    # Preview full new walk loop (2 cycles) + punch loop cleanly!
    gif_frames = []
    for _ in range(2):
        for wf in walk_rendered:
            bg = Image.new("RGBA", (CW, CH), (38, 42, 48, 255))
            bg.alpha_composite(wf)
            gif_frames.append(bg.convert("RGB").resize((CW * 3, CH * 3), Image.Resampling.NEAREST))
    for rf in rendered_frames:
        bg = Image.new("RGBA", (CW, CH), (38, 42, 48, 255))
        bg.alpha_composite(rf)
        gif_frames.append(bg.convert("RGB").resize((CW * 3, CH * 3), Image.Resampling.NEAREST))
    gif_frames[0].save(ART / "z4_punch_preview.gif", save_all=True, append_images=gif_frames[1:], duration=95, loop=0)
    print("Saved z4_walk_compare.png, z4_punch_compare.png, and z4_punch_preview.gif")


if __name__ == "__main__":
    main()
