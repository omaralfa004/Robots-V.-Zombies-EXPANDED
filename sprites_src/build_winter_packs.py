"""
Builds all 6 Campaign 2 (Winter City) modular enemy sprite packs by non-destructively
splicing each original sprite sheet (zero art-style drift):
  - Humanoid (Zombie_1, Zombie_4): torn, bloodied, tattered Russian military garb & hats
  - Non-Human (Zombie_2, Zombie_3, Zombie_5, Zombie_7): tundra fur pelts & icy/frostbitten flourishes

Exports 4-band Criter.as-compatible atlases to play/sprites/zombie_<id>_winter/.
"""
from collections import deque
from pathlib import Path
import math
import numpy as np
from PIL import Image

BASE = Path("/Users/alfa04/Desktop/R.V.Z - REA/artifacts/robots-vs-zombies-miniclip/play/sprites")
ART = Path("/Users/alfa04/.gemini/antigravity/brain/abed6d65-2635-4700-bbe5-959f5e63e8da")


def largest_cc(mask: np.ndarray):
    H, W = mask.shape
    vis = np.zeros((H, W), dtype=bool)
    best = []
    for y in range(H):
        for x in range(W):
            if mask[y, x] and not vis[y, x]:
                q = deque([(y, x)])
                vis[y, x] = True
                comp = []
                while q:
                    cy, cx = q.popleft()
                    comp.append((cy, cx))
                    for dy in (-1, 0, 1):
                        for dx in (-1, 0, 1):
                            ny, nx = cy + dy, cx + dx
                            if 0 <= ny < H and 0 <= nx < W and mask[ny, nx] and not vis[ny, nx]:
                                vis[ny, nx] = True
                                q.append((ny, nx))
                if len(comp) > len(best):
                    best = comp
    return best


def recolor_lum(fa: np.ndarray, mask: np.ndarray, rgb_target, base_lum: float, lo=10, hi=238):
    rr, gg, bb = fa[:, :, 0], fa[:, :, 1], fa[:, :, 2]
    lum = (0.30 * rr + 0.59 * gg + 0.11 * bb) / max(1.0, base_lum)
    for c in range(3):
        fa[mask, c] = np.clip(rgb_target[c] * lum[mask], lo, hi)


def add_organic_blood_and_wear(fa: np.ndarray, mask: np.ndarray, cw: int, ch: int, seed_val: int, anchor_xy=None):
    """Apply cohesive 2-4px dried crimson bloodstains & hem wear (never static confetti)."""
    ys, xs = np.where(mask)
    if len(ys) == 0:
        return
    ax, ay = anchor_xy if anchor_xy else (float(np.mean(xs)), float(np.mean(ys)))
    # Place 2 organic blotch centers relative to torso/garment core
    b1x = ax + ((seed_val % 5) - 2) * 1.1
    b1y = ay + 1.5
    b2x = ax - ((seed_val % 3) + 1) * 0.9
    b2y = ay + 4.5
    yy, xx = np.mgrid[0:ch, 0:cw]
    stain1 = mask & (((xx - b1x) ** 2 + (yy - b1y) ** 2) <= 2.3)
    stain2 = mask & (((xx - b2x) ** 2 + (yy - b2y) ** 2) <= 1.9)
    stains = stain1 | stain2
    fa[stains, 0] = np.clip(fa[stains, 0] * 0.55 + 54, 14, 148)
    fa[stains, 1] = np.clip(fa[stains, 1] * 0.30 + 6,  8,  44)
    fa[stains, 2] = np.clip(fa[stains, 2] * 0.30 + 8,  8,  48)


def add_top_rim_frost(fa: np.ndarray, mask: np.ndarray, frost_rgb=(196, 232, 250)):
    """Tint ONLY upper-exposed edge pixels of a fur/wing mask for clean snow/ice rim lighting."""
    H, W = mask.shape
    rim = mask.copy()
    rim[1:, :] &= (~mask[:-1, :])
    fa[rim, 0] = np.clip(fa[rim, 0] * 0.45 + frost_rgb[0] * 0.55, 20, 245)
    fa[rim, 1] = np.clip(fa[rim, 1] * 0.45 + frost_rgb[1] * 0.55, 20, 250)
    fa[rim, 2] = np.clip(fa[rim, 2] * 0.45 + frost_rgb[2] * 0.55, 25, 255)


def fit_head_rigid(frames_raw, cw: int, ch: int, init_radius: int = 8, allow_upright_nod: bool = True, lock_ground_slots=(26, 27)):
    f0 = frames_raw[0]
    hx0, hy0 = int(round(f0["hx"])), int(round(f0["hy"]))
    R = init_radius
    lbl_patch = np.zeros((2 * R + 1, 2 * R + 1), dtype=np.uint8)
    for dy in range(-R, R + 1):
        for dx in range(-R, R + 1):
            y, x = hy0 + dy, hx0 + dx
            if 0 <= y < ch and 0 <= x < cw:
                if f0["skull_seed"][y, x]:
                    lbl_patch[dy + R, dx + R] = 100
                elif f0["is_blood"][y, x]:
                    lbl_patch[dy + R, dx + R] = 200
    lbl_im = Image.fromarray(lbl_patch, "L")

    rot_cache = {}
    for deg in range(-100, 26, 2):
        rim = lbl_im.resize((lbl_im.width * 3, lbl_im.height * 3), Image.Resampling.NEAREST).rotate(-deg, resample=Image.Resampling.NEAREST)
        rdn = np.array(rim.resize(lbl_im.size, Image.Resampling.NEAREST))
        w_map = np.zeros_like(rdn, dtype=np.float32)
        w_map[rdn >= 160] = 1.6
        w_map[(rdn >= 60) & (rdn < 160)] = 1.0
        w_map[rdn < 60] = -0.35
        rot_cache[deg] = w_map

    prev_deg = 0.0
    for f in frames_raw:
        s = f["slot"]
        hx, hy = int(round(f["hx"])), int(round(f["hy"]))
        yy, xx = np.mgrid[0:ch, 0:cw]
        near = ((xx - hx) ** 2 + (yy - hy) ** 2) <= float(R + 3) ** 2
        tgt = np.zeros((ch, cw), dtype=np.float32)
        tgt[f["skull_seed"] & near] = 1.0
        tgt[f["is_blood"] & near] = 1.5

        if s < 20:
            deg_range = [0]
        elif s == 20:
            deg_range = range(-8, 6, 2)
        else:
            lo = max(-92, int(round(prev_deg)) - 34)
            hi = min(-6, int(round(prev_deg)) + 4)
            deg_range = range(lo, hi + 1, 2)

        best_score = -1e9
        best_pose = (float(hx), float(hy), 0.0)
        for deg in deg_range:
            tmpl = rot_cache[deg]
            for oy in range(-2, 3):
                cy = hy + oy
                if cy - R < 0 or cy + R >= ch:
                    continue
                for ox in range(-2, 3):
                    cx = hx + ox
                    if cx - R < 0 or cx + R >= cw:
                        continue
                    patch = tgt[cy - R : cy + R + 1, cx - R : cx + R + 1]
                    score = float((patch * tmpl).sum()) - 0.05 * (ox * ox + oy * oy)
                    if score > best_score:
                        best_score = score
                        best_pose = (float(cx), float(cy), float(deg))

        f["hx"], f["hy"], f["head_deg"] = best_pose
        if allow_upright_nod and 13 <= s <= 16:
            f["head_deg"] = 4.0 if s in (14, 15) else 2.5
        prev_deg = best_pose[2] if s >= 21 else 0.0

    if len(frames_raw) >= 28:
        if frames_raw[24]["head_deg"] < -64.0:
            frames_raw[24]["head_deg"] = -58.0
        if frames_raw[25]["head_deg"] > -84.0:
            frames_raw[25]["head_deg"] = -86.0
        for fs in lock_ground_slots:
            frames_raw[fs]["head_deg"] = -90.0
            xs_c = np.where(frames_raw[fs]["skull_seed"])[1]
            if len(xs_c) > 0:
                frames_raw[fs]["hx"] = float(xs_c.min()) + max(3.5, R * 0.45)


def stamp_overlay(canvas: Image.Image, ov_spec, hx: float, hy: float, deg: float, dy_off: float = -0.2, ox_mul: float = 1.4) -> None:
    if ov_spec is None:
        return
    ov_im, (px, py) = ov_spec
    if abs(deg) > 1.5:
        pad = max(24, max(ov_im.size) + 12)
        bg = Image.new("RGBA", (pad, pad), (0, 0, 0, 0))
        bg.paste(ov_im, (int(round(pad / 2 - px)), int(round(pad / 2 - py))), ov_im)
        up = bg.resize((pad * 3, pad * 3), Image.Resampling.NEAREST).rotate(-deg, resample=Image.Resampling.NEAREST)
        dn = up.resize((pad, pad), Image.Resampling.NEAREST)
        arr = np.array(dn)
        arr[:, :, 3] = np.where(arr[:, :, 3] >= 128, 255, 0)
        dn = Image.fromarray(arr, "RGBA")
        rad = math.radians(deg)
        ox = ox_mul * math.sin(rad)
        oy = dy_off * math.cos(rad)
        canvas.alpha_composite(dn, (int(round(hx + ox - pad / 2)), int(round(hy + oy - pad / 2))))
    else:
        canvas.alpha_composite(ov_im, (int(round(hx - px)), int(round(hy + dy_off - py))))


def export_4band_pack(out_dir: Path, orig_sheet: Image.Image, cw: int, ch: int, outfits_dict: dict, hats_dict: dict) -> None:
    out_dir.mkdir(parents=True, exist_ok=True)
    (out_dir / "outfits").mkdir(exist_ok=True)
    (out_dir / "hats").mkdir(exist_ok=True)
    bw, bh = cw * 8, ch * 4

    body_atlas = Image.new("RGBA", (bw, bh * 4), (0, 0, 0, 0))
    body_atlas.paste(orig_sheet, (0, bh))
    body_atlas.save(out_dir / "body.png")

    for oid, coat_band in outfits_dict.items():
        oatlas = Image.new("RGBA", (bw, bh * 3), (0, 0, 0, 0))
        oatlas.paste(coat_band, (0, bh))
        oatlas.save(out_dir / "outfits" / f"{oid}.png")

    for hid, hat_sheet in hats_dict.items():
        hat_sheet.save(out_dir / "hats" / f"{hid}.png")


# ==============================================================================
# 1. ZOMBIE_1 (Winter Base Infantry - Torn Russian Military Garb + Hats)
# ==============================================================================
def build_zombie_1_winter():
    cw, ch = 48, 38
    orig = Image.open(BASE / "base_zombie" / "sheet.png").convert("RGBA")
    frames = []
    for s in range(28):
        fr = orig.crop(((s % 8) * cw, (s // 8) * ch, ((s % 8) + 1) * cw, ((s // 8) + 1) * ch))
        fa = np.array(fr, dtype=np.float32)
        rr, gg, bb, aa = fa[:, :, 0], fa[:, :, 1], fa[:, :, 2], fa[:, :, 3]
        op = aa > 80
        is_pants = op & (bb >= gg + 1) & (bb >= rr - 1) & (gg < 90)
        is_blood = op & (rr >= gg + 12) & (rr >= bb + 12)
        skull_seed = op & (gg >= 92) & (bb >= 55) & (~is_blood)
        best = largest_cc(skull_seed)
        hx = float(np.mean([p[1] for p in best])) if best else 24.0
        hy = float(np.mean([p[0] for p in best])) if best else 12.0
        yy, xx = np.mgrid[0:ch, 0:cw]
        near_head = ((xx - hx) ** 2 + (yy - (hy + 1.0)) ** 2) <= 5.5 ** 2
        is_head = op & (near_head | is_blood | skull_seed)
        pants_ys = np.where(is_pants)[0]
        p_bot = int(pants_ys.max()) if len(pants_ys) > 0 else 30
        is_foot = op & (~is_pants) & (~is_head) & (yy >= p_bot - 1) & (s < 20)
        is_shirt = op & (~is_pants) & (~is_head) & (~is_foot) & ((gg - bb >= 10) | (gg >= 38))
        sys_, sxs_ = np.where(is_shirt)
        if len(sys_) > 0:
            core = is_shirt & (xx <= int(sxs_.min()) + 7)
            cy_s, cx_s = np.where(core)
            tx = float(np.mean(cx_s)) if len(cx_s) > 0 else float(np.mean(sxs_))
            ty = float(np.mean(cy_s)) if len(cy_s) > 0 else float(np.mean(sys_))
            sh_y = float(np.percentile(cy_s, 10)) if len(cy_s) > 0 else float(sys_.min())
            wa_y = float(np.percentile(cy_s, 90)) if len(cy_s) > 0 else float(sys_.max())
        else:
            tx, ty, sh_y, wa_y = hx, hy + 8.0, hy + 5.0, hy + 12.0
        frames.append({
            "slot": s, "orig": fa, "op": op, "skull_seed": skull_seed,
            "is_head": is_head, "is_shirt": is_shirt, "is_pants": is_pants,
            "is_foot": is_foot, "is_blood": is_blood,
            "hx": hx, "hy": hy, "tx": tx, "ty": ty, "sh_y": sh_y, "wa_y": wa_y, "head_deg": 0.0,
        })
    fit_head_rigid(frames, cw, ch, init_radius=8)

    outfits_cfg = {
        "imperial_captain_torn": {
            "shirt_rgb": (144, 128, 82), "pants_rgb": (62, 58, 50), "boots_rgb": (32, 28, 26),
            "ep": (196, 48, 44), "btn": (198, 164, 68), "belt": (54, 34, 24), "drop": 0, "trim": None, "seed": 11,
        },
        "shinel_greatcoat": {
            "shirt_rgb": (74, 80, 88), "pants_rgb": (42, 46, 52), "boots_rgb": (22, 24, 28),
            "ep": (152, 42, 44), "btn": (156, 162, 170), "belt": (30, 30, 34), "drop": 3, "trim": (98, 106, 116), "seed": 23,
        },
        "tattered_gymnasterka": {
            "shirt_rgb": (132, 122, 92), "pants_rgb": (54, 52, 48), "boots_rgb": (28, 26, 26),
            "ep": (162, 140, 62), "btn": (176, 152, 72), "belt": (48, 34, 26), "drop": 0, "trim": None, "seed": 37,
        },
        "naval_frost_coat": {
            "shirt_rgb": (62, 78, 102), "pants_rgb": (38, 42, 48), "boots_rgb": (22, 24, 28),
            "ep": (178, 186, 196), "btn": (182, 166, 90), "belt": (32, 36, 44), "drop": 2, "trim": (148, 158, 168), "seed": 53,
        },
    }

    outfit_sheets = {}
    for oid, cfg in outfits_cfg.items():
        sheet = Image.new("RGBA", (cw * 8, ch * 4), (0, 0, 0, 0))
        for f in frames:
            s = f["slot"]
            fa = f["orig"].copy()
            gmask = f["is_shirt"] | f["is_pants"] | f["is_foot"]
            recolor_lum(fa, f["is_shirt"], cfg["shirt_rgb"], 68.0)
            recolor_lum(fa, f["is_pants"], cfg["pants_rgb"], 52.0)
            recolor_lum(fa, f["is_foot"],  cfg["boots_rgb"], 48.0)
            add_organic_blood_and_wear(fa, f["is_shirt"], cw, ch, cfg["seed"], (f["tx"], f["ty"]))
            add_top_rim_frost(fa, f["is_shirt"], frost_rgb=(178, 196, 212))

            if cfg["drop"] > 0 and s < 20:
                wy, tx_c = int(round(f["wa_y"])), int(round(f["tx"]))
                for dx in range(-3, 3):
                    px_x = tx_c + dx
                    if 0 <= px_x < cw and 0 <= wy < ch and fa[wy, px_x, 3] > 120:
                        base_c = fa[max(0, wy - 1), px_x, :3] * 0.88
                        j_drop = max(1, cfg["drop"] - (px_x % 2))
                        for st in range(1, j_drop + 1):
                            ny = wy + st
                            if ny < ch and fa[ny, px_x, 3] > 120:
                                is_hem = (st == j_drop) and cfg["trim"] is not None
                                fa[ny, px_x, :3] = np.clip(cfg["trim"] if is_hem else base_c, 10, 220)
                                gmask[ny, px_x] = True

            if s < 20:
                sx, sy, wy = int(round(f["tx"])), int(round(f["sh_y"])), int(round(f["wa_y"]))
                if 0 <= sy < ch and 0 <= sx - 1 < cw and f["is_shirt"][sy, max(0, sx - 1)]:
                    fa[sy, max(0, sx - 1), :3] = cfg["ep"]
                for dx in range(-2, 2):
                    bx = sx + dx
                    if 0 <= wy < ch and 0 <= bx < cw and f["is_shirt"][wy, bx]:
                        fa[wy, bx, :3] = cfg["belt"]
                my = int(round((sy + wy) * 0.5))
                if 0 <= my < ch and 0 <= sx + 1 < cw and f["is_shirt"][my, min(cw - 1, sx + 1)]:
                    fa[my, min(cw - 1, sx + 1), :3] = cfg["btn"]
            fa[~gmask] = 0
            sheet.paste(Image.fromarray(fa.astype(np.uint8), "RGBA"), ((s % 8) * cw, (s // 8) * ch))
        outfit_sheets[oid] = sheet

    def mk_ushanka():
        a = np.zeros((6, 10, 4), dtype=np.uint8)
        a[0, 2:8] = [42, 14, 18, 255]
        a[1, 1:9] = [92, 26, 32, 255]; a[1, 2:6] = [122, 40, 46, 255]
        a[2, 1:9] = [78, 22, 28, 255]; a[2, 6:8] = [204, 166, 56, 255]; a[2, 7] = [194, 42, 42, 255]
        a[3, 1:9] = [56, 16, 20, 255]; a[3, 3:8] = [74, 20, 26, 255]
        a[4, 1:4] = [42, 12, 16, 255]
        a[1:4, 0] = [18, 12, 14, 255]; a[1:4, 9] = [18, 12, 14, 255]
        return Image.fromarray(a, "RGBA"), (5.0, 4.5)

    def mk_officer_cap():
        a = np.zeros((5, 11, 4), dtype=np.uint8)
        a[0, 2:9] = [52, 56, 42, 255]; a[0, 3:8] = [104, 110, 84, 255]
        a[1, 1:10] = [84, 90, 68, 255]; a[1, 2] = [58, 62, 46, 255]
        a[2, 1:9] = [148, 32, 36, 255]; a[2, 7] = [212, 178, 64, 255]
        a[3, 1:7] = [28, 30, 26, 255]; a[3, 7:11] = [18, 20, 24, 255]; a[3, 8:10] = [42, 46, 52, 255]
        a[1:3, 0] = [16, 18, 16, 255]
        return Image.fromarray(a, "RGBA"), (4.5, 4.0)

    def mk_papakha():
        a = np.zeros((7, 10, 4), dtype=np.uint8)
        a[0, 2:8] = [110, 30, 34, 255]; a[0, 4:6] = [165, 174, 184, 255]
        a[1, 1:9] = [92, 86, 80, 255]; a[1, 2:6] = [142, 138, 132, 255]
        a[2, 1:9] = [118, 112, 106, 255]; a[2, 3:7] = [168, 164, 158, 255]
        a[3, 1:9] = [84, 78, 74, 255]; a[3, 6] = [182, 42, 46, 255]
        a[4, 1:9] = [58, 54, 52, 255]
        a[1:5, 0] = [20, 20, 22, 255]; a[1:5, 9] = [20, 20, 22, 255]
        return Image.fromarray(a, "RGBA"), (5.0, 5.2)

    def mk_steel_helmet():
        a = np.zeros((6, 11, 4), dtype=np.uint8)
        a[0, 3:8] = [46, 54, 62, 255]
        a[1, 2:9] = [74, 84, 96, 255]; a[1, 4:8] = [128, 142, 158, 255]
        a[2, 1:10] = [66, 76, 88, 255]; a[2, 5:8] = [110, 124, 140, 255]
        a[3, 1:10] = [48, 56, 66, 255]; a[3, 0] = [22, 26, 30, 255]; a[3, 10] = [22, 26, 30, 255]
        a[4, 1:4] = [38, 44, 52, 255]
        return Image.fromarray(a, "RGBA"), (5.0, 4.2)

    hat_specs = {
        "ushanka_burgundy": mk_ushanka(),
        "officer_cap": mk_officer_cap(),
        "papakha_fur": mk_papakha(),
        "steel_helmet": mk_steel_helmet(),
    }
    hat_sheets = {}
    for hid, hspec in hat_specs.items():
        hs = Image.new("RGBA", (cw * 8, ch * 4), (0, 0, 0, 0))
        for f in frames:
            fr_h = Image.new("RGBA", (cw, ch), (0, 0, 0, 0))
            stamp_overlay(fr_h, hspec, f["hx"], f["hy"], f["head_deg"], dy_off=-0.2)
            hs.paste(fr_h, ((f["slot"] % 8) * cw, (f["slot"] // 8) * ch))
        hat_sheets[hid] = hs

    export_4band_pack(BASE / "frostbite_winter", orig, cw, ch, outfit_sheets, hat_sheets)
    print("Built frostbite_winter clean.")


# ==============================================================================
# 2. ZOMBIE_4 (Winter Russian Brute - Ripped Military Tunics + Oversized Hats)
# ==============================================================================
def build_zombie_4_winter():
    cw, ch = 72, 60
    orig = Image.open(BASE / "brute" / "sheet.png").convert("RGBA")
    frames = []
    for s in range(28):
        fr = orig.crop(((s % 8) * cw, (s // 8) * ch, ((s % 8) + 1) * cw, ((s // 8) + 1) * ch))
        fa = np.array(fr, dtype=np.float32)
        rr, gg, bb, aa = fa[:, :, 0], fa[:, :, 1], fa[:, :, 2], fa[:, :, 3]
        op = aa > 80

        is_blood = op & (rr >= gg + 16) & (rr >= bb + 16)
        is_vest = op & (bb >= gg + 3) & (bb >= rr - 2) & (gg >= 55) & (~is_blood)
        is_pants = op & (bb >= gg - 1) & (gg < 65) & (rr < 68) & (~is_vest) & (~is_blood)
        green_skin = op & (gg >= bb + 12) & (gg >= 65) & (~is_blood)
        yy, xx = np.mgrid[0:ch, 0:cw]
        if s < 20:
            # Upright stand/walk/punch: restrict skull ROI so raised arm/shoulder NEVER steals head anchor
            skull_seed = green_skin & (xx >= 32) & (xx <= 54) & (yy >= 4) & (yy <= 20)
            best = largest_cc(skull_seed)
            hx = float(np.mean([p[1] for p in best])) if best else 44.0
            hy = float(np.mean([p[0] for p in best])) if best else 16.0
        else:
            # Death frames 20..27: Brute falls to the left; restrict blood-jaw search left of dust splatters on 23..27
            blood_roi = is_blood & (xx <= (30 if s >= 23 else 42))
            jaw_cc = largest_cc(blood_roi)
            if jaw_cc:
                jx = float(np.mean([p[1] for p in jaw_cc]))
                jy = float(np.mean([p[0] for p in jaw_cc]))
                skull_seed = green_skin & (((xx - jx) ** 2 + (yy - jy) ** 2) <= 9.5 ** 2)
                best = largest_cc(skull_seed)
                if best:
                    hx = float(np.mean([p[1] for p in best]))
                    hy = float(np.mean([p[0] for p in best]))
                else:
                    hx, hy = jx, jy - 2.0
            else:
                skull_seed = green_skin
                hx, hy = 22.0, 40.0
        frames.append({
            "slot": s, "orig": fa, "op": op, "skull_seed": skull_seed,
            "is_vest": is_vest, "is_pants": is_pants, "is_blood": is_blood,
            "hx": hx, "hy": hy, "head_deg": 0.0,
        })
    fit_head_rigid(frames, cw, ch, init_radius=8, allow_upright_nod=False)

    # Override frames 0..19 with EXACT rigid torso-head kinematics matching build_brute_punch.py
    # so headwear moves identically with the skull during stand, walk, and heavy punch (zero slip!).
    hx0, hy0 = frames[0]["hx"], frames[0]["hy"]
    stand_xforms = [(0.0, 0.0, 0.0), (0.0, 0.4, 0.0), (0.0, 0.5, 0.0), (0.0, 0.2, 0.0)]
    walk_xforms = [
        (0.0,  1.0, 2.0), (0.0,  1.5, 1.5), (0.5, -1.0, 1.0), (1.0,  0.5, 2.5),
        (0.5,  1.0, 2.0), (0.0,  1.5, 1.5), (0.0, -1.0, 1.5), (0.0,  0.5, 2.0),
    ]
    punch_xforms = [
        (-1.0, 0.5, -2.5), (-2.5, 1.5, -4.5), (1.0, 0.0, 3.5), (4.0, 0.5, 7.0),
        ( 4.0, 1.5,  6.0), ( 2.0, 1.0,  3.0), (1.0, 0.5, 1.0), (0.0, 0.0, 0.0),
    ]
    all_upright = stand_xforms + walk_xforms + punch_xforms
    piv_x, piv_y = 34.0, 37.0
    for s_idx, (tdx, tdy, tdeg_cw) in enumerate(all_upright):
        rad = math.radians(tdeg_cw)
        rx = (hx0 - piv_x) * math.cos(rad) - (hy0 - piv_y) * math.sin(rad)
        ry = (hx0 - piv_x) * math.sin(rad) + (hy0 - piv_y) * math.cos(rad)
        frames[s_idx]["hx"] = piv_x + tdx + rx
        frames[s_idx]["hy"] = piv_y + tdy + ry
        frames[s_idx]["head_deg"] = tdeg_cw

    outfits_cfg = {
        "torn_imperial_tunic": {
            "vest_rgb": (140, 122, 74), "pants_rgb": (54, 50, 44),
            "ep": (196, 48, 44), "btn": (198, 164, 68), "seed": 19,
        },
        "ripped_greatcoat_vest": {
            "vest_rgb": (66, 74, 84), "pants_rgb": (36, 40, 46),
            "ep": (162, 46, 48), "btn": (136, 128, 102), "seed": 41,
        },
        "bloodied_field_blouse": {
            "vest_rgb": (148, 140, 122), "pants_rgb": (48, 46, 42),
            "ep": (164, 138, 62), "btn": (142, 124, 72), "seed": 71,
        },
    }
    outfit_sheets = {}
    for oid, cfg in outfits_cfg.items():
        sheet = Image.new("RGBA", (cw * 8, ch * 4), (0, 0, 0, 0))
        for f in frames:
            s = f["slot"]
            fa = f["orig"].copy()
            gmask = f["is_vest"] | f["is_pants"]
            recolor_lum(fa, f["is_vest"], cfg["vest_rgb"], 115.0)
            recolor_lum(fa, f["is_pants"], cfg["pants_rgb"], 48.0)

            vys, vxs = np.where(f["is_vest"])
            if len(vys) > 0:
                vx_mid = float(np.mean(vxs))
                vy_mid = float(np.mean(vys))
                add_organic_blood_and_wear(fa, f["is_vest"], cw, ch, cfg["seed"], (vx_mid + 4.0, vy_mid + 2.0))

                if s < 22:
                    vy_top = int(vys.min()) + 2
                    for dx in range(-4, -1):
                        px_x = int(round(vx_mid)) + dx - 2
                        if 0 <= vy_top < ch and 0 <= px_x < cw and f["is_vest"][vy_top, px_x]:
                            fa[vy_top, px_x, :3] = cfg["ep"]
                    for dy_b in (5, 10, 15):
                        by = vy_top + dy_b
                        bx = int(round(vx_mid)) + 5
                        if 0 <= by < ch and 0 <= bx < cw and f["is_vest"][by, bx]:
                            fa[by, bx, :3] = cfg["btn"]
            fa[~gmask] = 0
            sheet.paste(Image.fromarray(fa.astype(np.uint8), "RGBA"), ((s % 8) * cw, (s // 8) * ch))
        outfit_sheets[oid] = sheet

    def mk_brute_ushanka():
        a = np.zeros((7, 12, 4), dtype=np.uint8)
        a[0, 2:10] = [38, 12, 16, 255]
        a[1, 1:11] = [94, 26, 32, 255]; a[1, 2:7] = [126, 42, 48, 255]
        a[2, 1:11] = [78, 22, 28, 255]; a[2, 7:10] = [206, 168, 58, 255]; a[2, 8] = [196, 42, 42, 255]
        a[3, 1:11] = [58, 16, 20, 255]; a[3, 4:10] = [74, 20, 26, 255]
        a[4, 1:5] = [44, 12, 16, 255]
        a[5, 1:4] = [36, 10, 14, 255]
        a[1:5, 0] = [18, 12, 14, 255]; a[1:4, 11] = [18, 12, 14, 255]
        return Image.fromarray(a, "RGBA"), (6.0, 4.5)

    def mk_brute_cap():
        a = np.zeros((6, 13, 4), dtype=np.uint8)
        a[0, 2:11] = [52, 56, 42, 255]; a[0, 3:10] = [108, 114, 86, 255]
        a[1, 1:12] = [84, 90, 68, 255]
        a[2, 1:11] = [152, 32, 36, 255]; a[2, 8:10] = [214, 180, 66, 255]
        a[3, 1:8] = [26, 28, 24, 255]; a[3, 8:13] = [18, 20, 24, 255]; a[3, 9:12] = [44, 48, 54, 255]
        a[1:3, 0] = [16, 18, 16, 255]
        return Image.fromarray(a, "RGBA"), (5.5, 4.2)

    def mk_brute_papakha():
        a = np.zeros((8, 12, 4), dtype=np.uint8)
        a[0, 2:10] = [112, 32, 36, 255]; a[0, 5:7] = [175, 182, 192, 255]
        a[1, 1:11] = [92, 86, 80, 255]; a[1, 2:7] = [146, 142, 136, 255]
        a[2, 1:11] = [122, 116, 110, 255]; a[2, 4:8] = [172, 168, 162, 255]
        a[3, 1:11] = [84, 78, 74, 255]; a[3, 8] = [184, 42, 46, 255]
        a[4, 1:11] = [58, 54, 52, 255]
        a[1:5, 0] = [20, 20, 22, 255]; a[1:5, 11] = [20, 20, 22, 255]
        return Image.fromarray(a, "RGBA"), (6.0, 5.4)

    hat_specs = {
        "ushanka_burgundy": mk_brute_ushanka(),
        "officer_cap": mk_brute_cap(),
        "papakha_fur": mk_brute_papakha(),
    }
    hat_sheets = {}
    for hid, hspec in hat_specs.items():
        hs = Image.new("RGBA", (cw * 8, ch * 4), (0, 0, 0, 0))
        for f in frames:
            fr_h = Image.new("RGBA", (cw, ch), (0, 0, 0, 0))
            stamp_overlay(fr_h, hspec, f["hx"], f["hy"], f["head_deg"], dy_off=-0.4, ox_mul=0.4)
            hs.paste(fr_h, ((f["slot"] % 8) * cw, (f["slot"] // 8) * ch))
        hat_sheets[hid] = hs

    export_4band_pack(BASE / "brute_winter", orig, cw, ch, outfit_sheets, hat_sheets)
    from build_brute_uniform import export_brute_uniforms
    export_brute_uniforms()
    print("Built brute_winter clean (tailored Russian military uniforms).")


# ==============================================================================
# 3. NON-HUMAN WINTER PACKS (Tundra Fur + Icy, Frostbitten Flourishes)
# ==============================================================================
def build_tundra_nonhuman_pack(unit_folder: str, out_folder: str, cw: int, ch: int, mode: str, orig_sheet_name: str = "sheet.png", pelt_themes: dict = None, preserve_blade: bool = False):
    geom_src = Image.open(BASE / unit_folder / "sheet.png").convert("RGBA")
    orig_body = Image.open(BASE / unit_folder / orig_sheet_name).convert("RGBA")
    frames = []
    for s in range(28):
        fr = geom_src.crop(((s % 8) * cw, (s // 8) * ch, ((s % 8) + 1) * cw, ((s // 8) + 1) * ch))
        fa = np.array(fr, dtype=np.float32)
        body_fr = np.array(orig_body.crop(((s % 8) * cw, (s // 8) * ch, ((s % 8) + 1) * cw, ((s // 8) + 1) * ch)), dtype=np.float32)
        rr, gg, bb, aa = fa[:, :, 0], fa[:, :, 1], fa[:, :, 2], fa[:, :, 3]
        op = aa > 80

        if mode == "wraith":
            is_scarf = op & (rr > gg + 12) & (rr > bb + 6)
            skull_seed = op & (gg >= 110) & (bb >= 115)
            is_blood = np.zeros_like(op)
        elif mode == "runner":
            skull_seed = op & (rr >= 130) & (gg >= 90) & (bb < 90)
            is_scarf = np.zeros_like(op)
            is_blood = np.zeros_like(op)
        else:
            is_blood = op & (rr >= gg + 12) & (rr >= bb + 12)
            skull_seed = op & (gg >= 80) & (bb >= 45) & (~is_blood)
            is_scarf = op & ((bb > rr + 2) | ((gg > 28) & (gg < 85) & (rr < 85)))

        best = largest_cc(skull_seed)
        hx = float(np.mean([p[1] for p in best])) if best else cw * 0.5
        hy = float(np.mean([p[0] for p in best])) if best else ch * 0.3
        # Full head mask (protects face/eye/jaw from ruff/garb recolor!)
        yy, xx = np.mgrid[0:ch, 0:cw]
        guard_r = 7.0 if mode == "runner" else 5.5
        is_head_guard = op & ((((xx - hx) ** 2 + (yy - (hy + 1.0)) ** 2) <= guard_r ** 2) | skull_seed)
        if mode == "runner":
            is_scarf = op & (~is_head_guard) & (rr >= gg + 30) & (gg < 95) & (rr > 100)
        frames.append({
            "slot": s, "orig": fa, "body_src": body_fr, "op": op, "skull_seed": skull_seed,
            "is_head_guard": is_head_guard, "is_scarf": is_scarf, "is_blood": is_blood,
            "hx": hx, "hy": hy, "head_deg": 0.0,
        })
    fit_head_rigid(frames, cw, ch, init_radius=7, allow_upright_nod=False)

    if pelt_themes is None:
        pelt_themes = {
            "arctic_white_fur":  ((204, 214, 224), (96, 146, 186), (210, 240, 255)),
            "timber_wolf_pelt":  ((148, 138, 126), (86, 126, 162), (206, 236, 255)),
            "glacial_frostbite": ((134, 182, 214), (48, 70, 92),   (198, 236, 255)),
        }
    is_t2_palette = orig_sheet_name != "sheet.png"
    outfit_sheets = {}
    for oid, theme_tuple in pelt_themes.items():
        fur_rgb, body_ice_rgb = theme_tuple[0], theme_tuple[1]
        rim_rgb = theme_tuple[2] if len(theme_tuple) > 2 else (198, 236, 255)
        sheet = Image.new("RGBA", (cw * 8, ch * 4), (0, 0, 0, 0))
        for f in frames:
            s = f["slot"]
            # Use geometric masks from T1 sheet while sampling source pixels/luminance from target sheet (T1 or T2)!
            geom = f["orig"]
            fa = f["body_src"].copy()
            rr, gg, bb = geom[:, :, 0], geom[:, :, 1], geom[:, :, 2]
            op = f["op"] & (fa[:, :, 3] > 80)
            yy, xx = np.mgrid[0:ch, 0:cw]

            if mode == "wraith":
                recolor_lum(fa, f["is_scarf"], fur_rgb, 76.0 if is_t2_palette else 88.0)
                tail_m = op & (~f["is_scarf"]) & (~f["is_head_guard"]) & (gg < 120)
                recolor_lum(fa, tail_m, body_ice_rgb, 62.0 if is_t2_palette else 75.0)
                add_top_rim_frost(fa, f["is_scarf"], rim_rgb)
                gmask = f["is_scarf"] | tail_m
            elif mode == "runner":
                loin_m = op & (~f["is_head_guard"]) & (~f["is_scarf"]) & (np.minimum(rr, np.minimum(gg, bb)) >= 105) & (yy > ch * 0.45)
                fur_m = f["is_scarf"] | loin_m
                recolor_lum(fa, fur_m, fur_rgb, 72.0 if is_t2_palette else 78.0)
                limbs_m = op & (~f["is_head_guard"]) & (yy > ch * 0.62) & (rr < 85) & (gg < 85)
                limb_target = (46, 54, 72) if is_t2_palette else (42, 66, 90)
                recolor_lum(fa, limbs_m, limb_target, 45.0)
                if preserve_blade:
                    gmask = fur_m | limbs_m
                else:
                    # Keep T1 machete blade cold icy silver-blue (no dotted rim snow on Nightmare!)
                    blade_m = op & (~f["is_head_guard"]) & (xx > f["hx"] + 2) & (bb >= rr - 4) & (gg >= 90)
                    recolor_lum(fa, blade_m, (152, 226, 255), 140.0)
                    gmask = fur_m | limbs_m | blade_m
            else:
                ruff_m = op & (~f["is_head_guard"]) & (((xx - (f["hx"] - 3.5)) ** 2 + (yy - (f["hy"] + 7.5)) ** 2) <= 5.5 ** 2)
                wings_m = op & (~f["is_head_guard"]) & (~ruff_m) & ((xx < f["hx"] - 2) | (bb > rr + 3))
                recolor_lum(fa, ruff_m, fur_rgb, 65.0)
                recolor_lum(fa, wings_m, body_ice_rgb, 56.0 if is_t2_palette else 65.0)
                add_top_rim_frost(fa, ruff_m | wings_m, rim_rgb)
                if mode == "flyer_bomb":
                    bomb_m = f["is_blood"] & (~f["is_head_guard"]) & (yy > ch * 0.55)
                    bomb_col = (196, 114, 140) if (is_t2_palette and body_ice_rgb[0] > body_ice_rgb[2]) else (124, 210, 245)
                    recolor_lum(fa, bomb_m, bomb_col, 80.0)
                    gmask = ruff_m | wings_m | bomb_m
                else:
                    gmask = ruff_m | wings_m

            fa[~gmask] = 0
            sheet.paste(Image.fromarray(fa.astype(np.uint8), "RGBA"), ((s % 8) * cw, (s // 8) * ch))
        outfit_sheets[oid] = sheet

    # Non-human enemies do not wear headwear (tundra fur + icy flourishes only)
    hats_dir = BASE / out_folder / "hats"
    if hats_dir.exists():
        for old_h in hats_dir.glob("*.png"):
            old_h.unlink()
    hat_sheets = {}

    export_4band_pack(BASE / out_folder, orig_body, cw, ch, outfit_sheets, hat_sheets)
    print(f"Built {out_folder} clean.")


def build_zombie_1_t2_winter():
    """Reuse T1 Zombie_1 winter garments & hats directly over T2 crimson-skinned body."""
    import shutil
    cw, ch = 48, 38
    t2_body = Image.open(BASE / "base_zombie" / "sheet_t2.png").convert("RGBA")
    t1_dir = BASE / "frostbite_winter"
    t2_dir = BASE / "frostbite_t2_winter"
    t2_dir.mkdir(parents=True, exist_ok=True)
    bw, bh = cw * 8, ch * 4
    body_atlas = Image.new("RGBA", (bw, bh * 4), (0, 0, 0, 0))
    body_atlas.paste(t2_body, (0, bh))
    body_atlas.save(t2_dir / "body.png")
    for sub in ("outfits", "hats"):
        dst = t2_dir / sub
        dst.mkdir(exist_ok=True)
        for p in (t1_dir / sub).glob("*.png"):
            shutil.copy2(p, dst / p.name)
    print("Built frostbite_t2_winter clean.")


def compose_preview(pack_dir: Path, cw: int, ch: int, oid: str, hid) -> Image.Image:
    body = Image.open(pack_dir / "body.png").convert("RGBA")
    outfit = Image.open(pack_dir / "outfits" / f"{oid}.png").convert("RGBA")
    bw, bh = cw * 8, ch * 4
    merged = Image.new("RGBA", (bw, bh), (0, 0, 0, 0))
    merged.alpha_composite(body.crop((0, bh, bw, bh * 2)))
    merged.alpha_composite(outfit.crop((0, bh, bw, bh * 2)))
    if hid is not None:
        hat = Image.open(pack_dir / "hats" / f"{hid}.png").convert("RGBA")
        merged.alpha_composite(hat.crop((0, 0, bw, bh)))
    return merged


def main():
    build_zombie_1_winter()
    build_zombie_4_winter()
    build_tundra_nonhuman_pack("wraith", "wraith_winter", 54, 42, "wraith")
    build_tundra_nonhuman_pack("nightmare", "nightmare_winter", 62, 52, "runner")
    build_tundra_nonhuman_pack("aerial_zombie", "aerial_zombie_winter", 58, 52, "flyer_bomb")
    build_tundra_nonhuman_pack("aerial_zombie_2", "aerial_zombie_2_winter", 64, 72, "flyer_dive")

    rows_spec = [
        ("base_zombie", "frostbite_winter", 48, 38, [("imperial_captain_torn", "ushanka_burgundy"), ("shinel_greatcoat", "papakha_fur"), ("naval_frost_coat", "officer_cap")]),
        ("brute", "brute_winter", 72, 60, [("imperial_captain_uniform", "ushanka_burgundy"), ("russian_shinel_greatcoat", "officer_cap"), ("imperial_guards_tunic", "papakha_fur")]),
        ("wraith", "wraith_winter", 54, 42, [("arctic_white_fur", None), ("timber_wolf_pelt", None), ("glacial_frostbite", None)]),
        ("nightmare", "nightmare_winter", 62, 52, [("timber_wolf_pelt", None), ("arctic_white_fur", None), ("glacial_frostbite", None)]),
        ("aerial_zombie", "aerial_zombie_winter", 58, 52, [("arctic_white_fur", None), ("glacial_frostbite", None), ("timber_wolf_pelt", None)]),
        ("aerial_zombie_2", "aerial_zombie_2_winter", 64, 72, [("glacial_frostbite", None), ("arctic_white_fur", None), ("timber_wolf_pelt", None)]),
    ]
    cell_w, cell_h = 74, 74
    audit = Image.new("RGBA", (cell_w * 4, cell_h * len(rows_spec)), (38, 42, 48, 255))
    for r_i, (orig_dir, w_dir, cw, ch, combos) in enumerate(rows_spec):
        orig_sh = Image.open(BASE / orig_dir / "sheet.png").convert("RGBA")
        ox = (cell_w - cw) // 2
        oy = cell_h - ch - 2
        audit.alpha_composite(orig_sh.crop((0, 0, cw, ch)), (ox, r_i * cell_h + oy))
        for c_i, (oid, hid) in enumerate(combos, start=1):
            sh = compose_preview(BASE / w_dir, cw, ch, oid, hid)
            audit.alpha_composite(sh.crop((0, 0, cw, ch)), (c_i * cell_w + ox, r_i * cell_h + oy))
    audit.resize((audit.width * 3, audit.height * 3), Image.Resampling.NEAREST).save(ART / "winter_packs_audit.png")

    gw, gh = cell_w * 6, 76
    loaded_primary = [
        (cw, ch, compose_preview(BASE / w_dir, cw, ch, combos[0][0], combos[0][1]))
        for (_, w_dir, cw, ch, combos) in rows_spec
    ]
    gif_frames = []
    for s in list(range(4, 12)) + list(range(12, 20)):
        fr_can = Image.new("RGBA", (gw, gh), (38, 42, 48, 255))
        for i, (cw, ch, sh) in enumerate(loaded_primary):
            fr = sh.crop(((s % 8) * cw, (s // 8) * ch, ((s % 8) + 1) * cw, ((s // 8) + 1) * ch))
            fr_can.alpha_composite(fr, (i * cell_w + (cell_w - cw) // 2, gh - ch - 2))
        gif_frames.append(fr_can.convert("RGB").resize((gw * 2, gh * 2), Image.Resampling.NEAREST))
    gif_frames[0].save(ART / "winter_packs_demo.gif", save_all=True, append_images=gif_frames[1:], duration=105, loop=0)
    from build_brute_uniform import export_brute_t2_uniforms
    build_zombie_1_t2_winter()
    export_brute_t2_uniforms()
    t2_pelts = {
        "crimson_frost_pelt": ((212, 220, 230), (104, 140, 176), (222, 244, 255)),
        "obsidian_wolf_pelt": ((152, 140, 128), (68, 88, 118),   (176, 206, 232)),
        "blood_glacier_pelt": ((168, 198, 224), (112, 56, 76),   (206, 176, 196)),
    }
    build_tundra_nonhuman_pack("wraith", "wraith_t2_winter", 54, 42, "wraith", "sheet_t2.png", t2_pelts)
    build_tundra_nonhuman_pack("nightmare", "nightmare_t2_winter", 62, 52, "runner", "sheet_t2.png", t2_pelts, preserve_blade=True)
    build_tundra_nonhuman_pack("aerial_zombie", "aerial_zombie_t2_winter", 58, 52, "flyer_bomb", "sheet_t2.png", t2_pelts)
    build_tundra_nonhuman_pack("aerial_zombie_2", "aerial_zombie_2_t2_winter", 64, 72, "flyer_dive", "sheet_t2.png", t2_pelts)

    t2_rows = [
        ("Zombie_1 T2", "base_zombie/sheet_t2.png", "frostbite_t2_winter", 48, 38, [("imperial_captain_torn", "ushanka_burgundy"), ("shinel_greatcoat", "papakha_fur"), ("naval_frost_coat", "officer_cap")]),
        ("Zombie_4 T2", "brute_t2/sheet.png", "brute_t2_winter", 72, 60, [("imperial_captain_uniform", "ushanka_burgundy"), ("russian_shinel_greatcoat", "officer_cap"), ("imperial_guards_tunic", "papakha_fur")]),
        ("Zombie_2 T2", "wraith/sheet_t2.png", "wraith_t2_winter", 54, 42, [("crimson_frost_pelt", None), ("obsidian_wolf_pelt", None), ("blood_glacier_pelt", None)]),
        ("Zombie_3 T2", "nightmare/sheet_t2.png", "nightmare_t2_winter", 62, 52, [("obsidian_wolf_pelt", None), ("crimson_frost_pelt", None), ("blood_glacier_pelt", None)]),
        ("Zombie_5 T2", "aerial_zombie/sheet_t2.png", "aerial_zombie_t2_winter", 58, 52, [("crimson_frost_pelt", None), ("blood_glacier_pelt", None), ("obsidian_wolf_pelt", None)]),
        ("Zombie_7 T2", "aerial_zombie_2/sheet_t2.png", "aerial_zombie_2_t2_winter", 64, 72, [("blood_glacier_pelt", None), ("crimson_frost_pelt", None), ("obsidian_wolf_pelt", None)]),
    ]
    from PIL import ImageDraw
    tcw, tch = 82, 82
    hdr_h = 20
    t2_can = Image.new("RGBA", (tcw * 5, hdr_h + tch * len(t2_rows)), (32, 36, 42, 255))
    td = ImageDraw.Draw(t2_can)
    headers = ["T2 Enemy", "Original T2", "Variant 1", "Variant 2", "Variant 3"]
    for ci, htxt in enumerate(headers):
        td.text((ci * tcw + 6, 4), htxt, fill=(240, 220, 140, 255))
    td.line([(0, hdr_h - 1), (tcw * 5, hdr_h - 1)], fill=(75, 82, 94, 255))
    for r_i, (lbl, orig_rel, w_dir, cw, ch, combos) in enumerate(t2_rows):
        ry = hdr_h + r_i * tch
        td.line([(0, ry + tch - 1), (tcw * 5, ry + tch - 1)], fill=(54, 60, 70, 255))
        td.text((6, ry + tch // 2 - 5), lbl, fill=(220, 228, 240, 255))
        orig_sh = Image.open(BASE / orig_rel).convert("RGBA")
        ox = tcw + (tcw - cw) // 2
        oy = ry + tch - ch - 4
        t2_can.alpha_composite(orig_sh.crop((0, 0, cw, ch)), (ox, oy))
        for c_i, (oid, hid) in enumerate(combos, start=2):
            sh = compose_preview(BASE / w_dir, cw, ch, oid, hid)
            t2_can.alpha_composite(sh.crop((0, 0, cw, ch)), (c_i * tcw + (tcw - cw) // 2, oy))
    t2_can.resize((t2_can.width * 2, t2_can.height * 2), Image.Resampling.NEAREST).save(ART / "winter_t2_table.png")
    print("Saved polished winter_packs_audit.png, winter_packs_demo.gif, and winter_t2_table.png")


if __name__ == "__main__":
    main()
