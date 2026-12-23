#!/usr/bin/env python3
"""
Generates all Campaign 2 (Winter) building, turret, and mineral pit sprites in the
Variant 4 ("Snow-Clad Foundry + Rust Orange + Brass") palette.

Uses 2x native FFDec vector exports + continuous smooth HSV blending & piecewise-linear
tonal LUTs, morphological component despeckling, and perimeter halo stripping so there is
zero grain, zero stray seam specks, and clean crystal/panel detail.
"""
from collections import deque
import os
import numpy as np
from PIL import Image, ImageDraw, ImageFilter

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SP_2X = "/tmp/rvz_sprites_2x"
SP_1X = "/tmp/rvz_sprites_diag"
OUT_DIR = os.path.join(ROOT, "play", "sprites", "buildings_winter")
PREVIEW_DIR = "/Users/alfa04/.gemini/antigravity/brain/abed6d65-2635-4700-bbe5-959f5e63e8da"
os.makedirs(OUT_DIR, exist_ok=True)

HULL_V4 = [
    (0.00, (7, 7, 9)),
    (0.14, (28, 28, 32)),
    (0.36, (76, 78, 84)),
    (0.64, (148, 154, 160)),
    (0.86, (214, 220, 226)),
    (1.00, (248, 250, 252)),
]
TRIM_V4 = [
    (0.00, (10, 5, 3)),
    (0.20, (76, 30, 10)),
    (0.50, (160, 68, 20)),
    (0.80, (216, 104, 34)),
    (1.00, (244, 158, 76)),
]
BRASS_V4 = [
    (0.00, (12, 9, 4)),
    (0.32, (124, 82, 18)),
    (0.68, (214, 162, 48)),
    (1.00, (252, 224, 132)),
]
ORE_V4 = [
    (0.00, (18, 10, 5)),
    (0.25, (98, 42, 12)),
    (0.50, (166, 82, 24)),
    (0.72, (218, 130, 48)),
    (0.90, (246, 184, 98)),
    (1.00, (255, 228, 168)),
]
LIGHT_V4 = [
    (0.00, (16, 10, 4)),
    (0.30, (136, 78, 16)),
    (0.65, (228, 154, 44)),
    (1.00, (255, 228, 142)),
]
SMOKE_STOPS = [(0.0, (115, 122, 130)), (0.5, (175, 182, 190)), (1.0, (220, 226, 232))]
PULSE_CURVE = [0.0, 0.28, 0.65, 0.95, 1.0, 0.80, 0.45, 0.15]


def smoothstep(e0, e1, x):
    t = np.clip((x - e0) / (e1 - e0), 0.0, 1.0)
    return t * t * (3.0 - 2.0 * t)


def dilate(m, iters=1):
    res = m.copy()
    for _ in range(iters):
        p = np.pad(res, 1, mode="constant", constant_values=False)
        res = (
            res
            | p[:-2, 1:-1]
            | p[2:, 1:-1]
            | p[1:-1, :-2]
            | p[1:-1, 2:]
            | p[:-2, :-2]
            | p[:-2, 2:]
            | p[2:, :-2]
            | p[2:, 2:]
        )
    return res


def erode(m, iters=1):
    res = m.copy()
    for _ in range(iters):
        p = np.pad(res, 1, mode="constant", constant_values=False)
        res = res & p[:-2, 1:-1] & p[2:, 1:-1] & p[1:-1, :-2] & p[1:-1, 2:]
    return res


def keep_large_components(mask, min_area=18):
    h, w = mask.shape
    vis = np.zeros_like(mask)
    clean = np.zeros_like(mask)
    for y in range(h):
        for x in range(w):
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
                            if 0 <= ny < h and 0 <= nx < w and mask[ny, nx] and not vis[ny, nx]:
                                vis[ny, nx] = True
                                q.append((ny, nx))
                if len(comp) >= min_area:
                    for cy, cx in comp:
                        clean[cy, cx] = True
    return clean


def rgb_to_hsv_planes(arr):
    r, g, b = arr[:, :, 0], arr[:, :, 1], arr[:, :, 2]
    mx = np.maximum(np.maximum(r, g), b)
    mn = np.minimum(np.minimum(r, g), b)
    diff = mx - mn
    sat = np.where(mx > 1e-4, diff / (mx + 1e-4), 0.0)
    lum = 0.2126 * r + 0.7152 * g + 0.0722 * b
    hue = np.zeros_like(mx)
    m_nz = diff > 1e-4
    mr = m_nz & (mx == r)
    mg = m_nz & (mx == g) & (~mr)
    mb = m_nz & (~mr) & (~mg)
    hue[mr] = (60.0 * ((g[mr] - b[mr]) / diff[mr])) % 360.0
    hue[mg] = (60.0 * ((b[mg] - r[mg]) / diff[mg]) + 120.0) % 360.0
    hue[mb] = (60.0 * ((r[mb] - g[mb]) / diff[mb]) + 240.0) % 360.0
    return mx, sat, lum, hue


def hue_dist(h, center):
    d = np.abs(h - center)
    return np.minimum(d, 360.0 - d)


def sample_lut(t, stops):
    ts = np.array([s[0] for s in stops], dtype=np.float32)
    cs = np.array([s[1] for s in stops], dtype=np.float32) / 255.0
    out = np.zeros(t.shape + (3,), dtype=np.float32)
    for c in range(3):
        out[:, :, c] = np.interp(t, ts, cs[:, c])
    return out


def despeckled_red_weight(hue, sat, mx, exclude_mask=None, min_area=18):
    w_raw = smoothstep(36.0, 14.0, hue_dist(hue, 355.0)) * smoothstep(0.15, 0.36, sat) * smoothstep(0.09, 0.25, mx)
    if exclude_mask is not None:
        w_raw *= 1.0 - exclude_mask
    clean_r = keep_large_components(w_raw >= 0.34, min_area=min_area)
    m_r = erode(dilate(clean_r, 1), 1)
    im_r = Image.fromarray((m_r.astype(np.uint8) * 255)).filter(ImageFilter.GaussianBlur(radius=0.7))
    w_smooth = np.array(im_r).astype(np.float32) / 255.0
    out = np.clip(np.where(dilate(clean_r, 2), w_raw * 0.4 + w_smooth * 0.6, w_smooth), 0.0, 1.0)
    if exclude_mask is not None:
        out *= 1.0 - exclude_mask
    return out


def clean_perimeter_alpha(a, solid_thresh=0.72, smoke_mask=None, smoke_alpha=None):
    base_solid = (a > solid_thresh) if smoke_mask is None else ((a > solid_thresh) & (~smoke_mask))
    solid_core = keep_large_components(base_solid, 40)
    edge_keep = dilate(solid_core, 1)
    a_bldg = np.where(solid_core, np.maximum(a, 0.92), np.where(edge_keep, smoothstep(0.22, 0.75, a) * a, 0.0))
    if smoke_alpha is not None and smoke_mask is not None:
        return solid_core, np.where(smoke_mask & (~solid_core), smoke_alpha, np.maximum(a_bldg, smoke_alpha))
    return solid_core, a_bldg


def blur_mask(mask_bool, radius=0.55):
    return np.array(Image.fromarray((mask_bool.astype(np.uint8) * 255)).filter(ImageFilter.GaussianBlur(radius=radius))).astype(np.float32) / 255.0


def compose_variant4(
    src_arr,
    a_clean,
    w_red,
    w_light,
    w_green=None,
    w_ore=None,
    smoke_w=None,
    pulse_t=0.0,
    glow_strength=0.11,
    glow_rgb=(246, 148, 48),
):
    mx, sat, lum, _ = rgb_to_hsv_planes(src_arr)
    w_g = np.zeros_like(mx) if w_green is None else w_green
    w_o = np.zeros_like(mx) if w_ore is None else w_ore
    w_r = w_red * (1.0 - np.clip(w_light + w_o, 0.0, 1.0))

    sum_other = np.maximum(1e-6, w_r + w_g + w_o + w_light)
    scale = np.where(sum_other > 1.0, 1.0 / sum_other, 1.0)
    w_r *= scale
    w_g *= scale
    w_o *= scale
    w_l = w_light * scale
    w_hull = np.maximum(0.0, 1.0 - (w_r + w_g + w_o + w_l))

    t_base = np.clip(0.22 * lum + 0.78 * mx, 0.0, 1.0)
    t_ore = np.clip((0.55 * lum + 0.45 * mx) * 0.90, 0.0, 1.0)
    t_light = np.clip(t_base * 0.90 + 0.08 * pulse_t, 0.0, 1.0)

    rgb_out = (
        sample_lut(t_base, HULL_V4) * w_hull[:, :, None]
        + sample_lut(t_base, TRIM_V4) * w_r[:, :, None]
        + sample_lut(t_base, BRASS_V4) * w_g[:, :, None]
        + sample_lut(t_ore, ORE_V4) * w_o[:, :, None]
        + sample_lut(t_light, LIGHT_V4) * w_l[:, :, None]
    )
    if smoke_w is not None:
        c_smk = sample_lut(t_base, SMOKE_STOPS)
        rgb_out = rgb_out * (1.0 - smoke_w[:, :, None]) + c_smk * smoke_w[:, :, None]

    rgba = np.dstack([np.clip(rgb_out * 255, 0, 255), np.clip(a_clean * 255, 0, 255)]).astype(np.uint8)
    im = Image.fromarray(rgba)

    if glow_strength > 0:
        em_w = np.clip(w_o * smoothstep(0.45, 0.92, t_ore) + w_g * 0.50 + w_l, 0.0, 1.0)
        g_arr = np.zeros_like(rgba, dtype=np.float32)
        g_arr[:, :, 0], g_arr[:, :, 1], g_arr[:, :, 2] = glow_rgb
        g_arr[:, :, 3] = em_w * glow_strength * 255.0
        g_im = Image.fromarray(g_arr.astype(np.uint8)).filter(ImageFilter.GaussianBlur(radius=1.8))
        im = Image.alpha_composite(g_im, im)

    h, w = src_arr.shape[:2]
    return im.resize((w // 2, h // 2), Image.Resampling.LANCZOS)


def make_strip(frames):
    cw, ch = frames[0].size
    strip = Image.new("RGBA", (cw * len(frames), ch), (0, 0, 0, 0))
    for i, fr in enumerate(frames):
        strip.alpha_composite(fr, (i * cw, 0))
    return strip


def crisp_1x_raster(im_2x, target_1x_wh, smoke_mask_1x=None):
    """Downsample a 2x RGBA render to native 1x with crisp troop/zombie-matched raster edges."""
    fr1 = im_2x.resize(target_1x_wh, Image.Resampling.BILINEAR)
    arr1 = np.array(fr1).astype(np.float32)
    a1 = arr1[:, :, 3]
    a_body = np.where(a1 > 110, 255.0, np.where(a1 > 55, a1 * 1.4, 0.0))
    arr1[:, :, 3] = np.where(smoke_mask_1x, a1, np.clip(a_body, 0, 255)) if smoke_mask_1x is not None else np.clip(a_body, 0, 255)
    return Image.fromarray(arr1.astype(np.uint8)).filter(ImageFilter.UnsharpMask(radius=0.6, percent=80, threshold=4))


def warm_pulse_mask(base_arr):
    """Identify warm amber-gold vents/lights/crystals for subtle PULSE_CURVE animation."""
    r, g, b, a = base_arr[:, :, 0], base_arr[:, :, 1], base_arr[:, :, 2], base_arr[:, :, 3]
    lum = 0.2126 * r + 0.7152 * g + 0.0722 * b
    warm = np.clip((r - b) * 1.4, 0.0, 1.0) * (a > 0.7)
    m = warm * np.clip((lum - 0.50) / 0.40, 0.0, 1.0)
    return np.array(Image.fromarray((m * 255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(radius=1.5))).astype(np.float32) / 255.0


def apply_warm_pulse(base_arr, p_mask, p):
    m_arr = base_arr.copy()
    boost = (0.24 * p) * p_mask
    m_arr[:, :, 0] = np.clip(m_arr[:, :, 0] + boost * 1.0, 0.0, 1.0)
    m_arr[:, :, 1] = np.clip(m_arr[:, :, 1] + boost * 0.72, 0.0, 1.0)
    m_arr[:, :, 2] = np.clip(m_arr[:, :, 2] + boost * 0.25, 0.0, 1.0)
    return Image.fromarray((m_arr * 255).astype(np.uint8))


def build_hq_factory(hq_name, cell_wh, bbox_xy, out_name):
    cw, ch = cell_wh
    ox, oy = bbox_xy[0] * 2, bbox_xy[1] * 2
    hq = Image.open(os.path.join(ROOT, "sprites_src", f"{hq_name}_hq_2x_raw.png")).convert("RGBA")
    canvas = Image.new("RGBA", (cw * 2, ch * 2), (0, 0, 0, 0))
    canvas.alpha_composite(hq, (ox, oy))
    base_arr = np.array(canvas).astype(np.float32) / 255.0
    p_mask = warm_pulse_mask(base_arr)

    frames_1x = [crisp_1x_raster(apply_warm_pulse(base_arr, p_mask, p), (cw, ch)) for p in PULSE_CURVE]
    make_strip(frames_1x).save(os.path.join(OUT_DIR, out_name))
    return frames_1x, frames_1x[0]


def build_swf_factory(sprite_id, crop_2x, idle_fn, work_fn, out_name, extra_light_fn=None):
    c_idle = Image.open(f"{SP_2X}/{sprite_id}/{idle_fn}.png").convert("RGBA").crop(crop_2x)
    c_work = Image.open(f"{SP_2X}/{sprite_id}/{work_fn}.png").convert("RGBA").crop(crop_2x)
    arr_idle = np.array(c_idle).astype(np.float32) / 255.0
    arr_work = np.array(c_work).astype(np.float32) / 255.0

    solid_idle, a_clean = clean_perimeter_alpha(arr_idle[:, :, 3])
    diff_w = np.max(np.abs(arr_work[:, :, :3] - arr_idle[:, :, :3]), axis=2)
    work_lights_raw = solid_idle & (diff_w > 0.14)

    mx0, sat0, lum0, hue0 = rgb_to_hsv_planes(arr_idle)
    idle_dots = solid_idle & (lum0 > 0.85) & (sat0 < 0.25)
    if extra_light_fn is not None:
        idle_dots = idle_dots | (solid_idle & extra_light_fn(arr_idle))

    w_light_work = blur_mask(work_lights_raw | idle_dots, 0.5)
    w_light_idle = blur_mask(idle_dots, 0.5)
    arr_work_clean = arr_idle.copy()
    arr_work_clean[work_lights_raw] = arr_work[work_lights_raw]

    w_red = despeckled_red_weight(hue0, sat0, mx0)
    frames = []
    for p in PULSE_CURVE:
        src = arr_idle * (1.0 - p) + arr_work_clean * p
        w_l = np.clip(w_light_idle * (1.0 - p) + w_light_work * p, 0.0, 1.0)
        frames.append(compose_variant4(src, a_clean, w_red, w_l, pulse_t=p, glow_strength=0.08 + 0.05 * p))

    make_strip(frames).save(os.path.join(OUT_DIR, out_name))
    orig_clean = Image.fromarray(np.dstack([arr_idle[:, :, :3] * 255, a_clean * 255]).astype(np.uint8)).resize((c_idle.width // 2, c_idle.height // 2), Image.Resampling.LANCZOS)
    return frames, orig_clean


def build_mine_v4():
    crop_2x = (30, 440, 254, 700)  # 224x260 at 2x (112x130 display)
    W, H = 224, 260
    yy, xx = np.mgrid[0:H, 0:W]

    hq_path = os.path.join(ROOT, "sprites_src", "mine_hq_2x_raw.png")
    hq = Image.open(hq_path).convert("RGBA")
    ox, oy = 9, 108
    base_canvas = Image.new("RGBA", (W, H), (0, 0, 0, 0))
    base_canvas.alpha_composite(hq, (ox, oy))
    base_arr = np.array(base_canvas).astype(np.float32) / 255.0

    r, g, b, a = base_arr[:, :, 0], base_arr[:, :, 1], base_arr[:, :, 2], base_arr[:, :, 3]
    lum = 0.2126 * r + 0.7152 * g + 0.0722 * b
    warm = np.clip((r - b) * 1.4, 0.0, 1.0) * (a > 0.7)
    vat_center = np.exp(-((xx - (ox + 101)) ** 2 + (yy - (oy + 73)) ** 2) / (2 * 18.0 ** 2))
    pulse_mask = np.clip(warm * (0.45 * np.clip((lum - 0.45) / 0.45, 0, 1) + 0.75 * vat_center), 0.0, 1.0)
    pulse_mask = np.array(Image.fromarray((pulse_mask * 255).astype(np.uint8)).filter(ImageFilter.GaussianBlur(radius=1.5))).astype(np.float32) / 255.0

    w_smoke_zone = smoothstep(126.0, 110.0, yy) * smoothstep(104.0, 118.0, xx) * smoothstep(168.0, 152.0, xx) * smoothstep(8.0, 48.0, yy)
    behind_lip = (yy > 116) & (a > 0.5)

    src_nums = [38, 39, 40, 41, 42, 43, 44, 45]
    frames_2x = []
    orig_ref = None
    for i, fn in enumerate(src_nums):
        cim_orig = Image.open(f"{SP_1X}/DefineSprite_2144/{fn}.png").convert("RGBA").crop(crop_2x)
        if orig_ref is None:
            orig_ref = cim_orig.resize((112, 130), Image.Resampling.LANCZOS)

        # Shift smoke (+10, +5) so it emerges directly from the HQ Mine chimney at (131.5, 120)
        cim_smk = Image.open(f"{SP_1X}/DefineSprite_2144/{fn}.png").convert("RGBA").crop((crop_2x[0] - 10, crop_2x[1] - 5, crop_2x[2] - 10, crop_2x[3] - 5))
        s_arr = np.array(cim_smk).astype(np.float32) / 255.0
        smk_a = np.clip(s_arr[:, :, 3] * w_smoke_zone * 0.78, 0.0, 1.0)
        smk_lum = np.clip(0.55 + 0.35 * (1.0 - yy / 130.0), 0.55, 0.92)
        smk_rgba = np.dstack([smk_lum * 222, smk_lum * 228, smk_lum * 234, smk_a * 255]).astype(np.uint8)
        smk_im = Image.fromarray(smk_rgba).filter(ImageFilter.GaussianBlur(radius=0.8))
        smk_np = np.array(smk_im).astype(np.float32) / 255.0
        smk_np[behind_lip, 3] = 0.0
        smk_im_clean = Image.fromarray((smk_np * 255).astype(np.uint8))

        p = PULSE_CURVE[i]
        m_arr = base_arr.copy()
        boost = (0.22 * p) * pulse_mask
        m_arr[:, :, 0] = np.clip(m_arr[:, :, 0] + boost * 1.0, 0.0, 1.0)
        m_arr[:, :, 1] = np.clip(m_arr[:, :, 1] + boost * 0.72, 0.0, 1.0)
        m_arr[:, :, 2] = np.clip(m_arr[:, :, 2] + boost * 0.25, 0.0, 1.0)
        mine_im = Image.fromarray((m_arr * 255).astype(np.uint8))

        frame_2x = Image.alpha_composite(mine_im, smk_im_clean)
        frames_2x.append(frame_2x)

    # Downsample to native 1x (112x130) with crisp raster body edges (matching troop/zombie 1x sprites)
    is_smoke_1x = (np.mgrid[0:130, 0:112][0] < 58) & (np.mgrid[0:130, 0:112][1] >= 50) & (np.mgrid[0:130, 0:112][1] <= 86)
    frames_1x = [crisp_1x_raster(fr2, (112, 130), smoke_mask_1x=is_smoke_1x) for fr2 in frames_2x]

    make_strip(frames_1x).save(os.path.join(OUT_DIR, "goods_6_sheet.png"))
    return frames_1x, orig_ref


def build_goods7_v4():
    exp_dir = os.path.join(ROOT, "play", "sprites", "experimental_factory_anim")
    im1_2x = Image.open(os.path.join(exp_dir, "built_1.png")).convert("RGBA").resize((276, 310), Image.Resampling.BICUBIC)
    arr1 = np.array(im1_2x).astype(np.float32) / 255.0
    solid_1, a_clean = clean_perimeter_alpha(arr1[:, :, 3], solid_thresh=0.78)
    mx1, sat1, lum1, hue1 = rgb_to_hsv_planes(arr1)
    H, W = arr1.shape[:2]
    yy, xx = np.mgrid[0:H, 0:W]

    door_roi = smoothstep(56, 62, xx) * smoothstep(100, 94, xx) * smoothstep(220, 226, yy) * smoothstep(266, 260, yy)
    spire_roi = smoothstep(112, 118, xx) * smoothstep(154, 148, xx) * smoothstep(48, 54, yy) * smoothstep(94, 88, yy)

    w_red = despeckled_red_weight(hue1, sat1, mx1)
    cyan_mask = smoothstep(38, 16, hue_dist(hue1, 195.0)) * smoothstep(0.18, 0.42, sat1)
    w_light_base = np.clip((door_roi * 0.9 + spire_roi * cyan_mask) * solid_1 * (1.0 - w_red), 0.0, 1.0)

    frames = []
    for i in range(1, 9):
        imi = Image.open(os.path.join(exp_dir, f"built_{i}.png")).convert("RGBA").resize((276, 310), Image.Resampling.BICUBIC)
        arri = np.array(imi).astype(np.float32) / 255.0
        p = PULSE_CURVE[i - 1]
        src = arr1.copy()
        inside = solid_1 & (door_roi + spire_roi > 0.05)
        src[inside] = arri[inside]
        frames.append(
            crisp_1x_raster(
                compose_variant4(src, a_clean, w_red, w_light_base, pulse_t=p, glow_strength=0.10 + 0.05 * p).resize((276, 310), Image.Resampling.BICUBIC),
                (138, 155),
            )
        )

    make_strip(frames).save(os.path.join(OUT_DIR, "goods_7_sheet.png"))
    frames[0].save(os.path.join(OUT_DIR, "goods_7_hover.png"))

    pv = np.array(frames[0]).astype(np.float32)
    pa = pv[:, :, 3] / 255.0
    sil_pv = pa > 0.45
    edge_pv = dilate(sil_pv, 1) & (~erode(sil_pv, 1))
    pv_out = np.zeros_like(pv)
    pv_out[:, :, 0] = np.clip(pv[:, :, 0] * 0.48 + 135, 0, 255)
    pv_out[:, :, 1] = np.clip(pv[:, :, 1] * 0.48 + 132, 0, 255)
    pv_out[:, :, 2] = np.clip(pv[:, :, 2] * 0.48 + 128, 0, 255)
    pv_out[:, :, 3] = pv[:, :, 3] * 0.58
    rim_pv = np.zeros_like(pv, dtype=np.uint8)
    rim_pv[edge_pv] = [244, 158, 76, 165]
    rim_im = Image.fromarray(rim_pv).filter(ImageFilter.GaussianBlur(radius=1.2))
    Image.alpha_composite(rim_im, Image.fromarray(pv_out.astype(np.uint8))).save(os.path.join(OUT_DIR, "goods_7_preview.png"))

    orig_clean = Image.fromarray(np.dstack([arr1[:, :, :3] * 255, a_clean * 255]).astype(np.uint8)).resize((138, 155), Image.Resampling.LANCZOS)
    return frames, orig_clean


def build_turrets_and_gold():
    # BuildGun_1 (4 frames: idle, fire+1, fire+1, recoil-1) at 80x65 1x
    bg1_hq = Image.open(os.path.join(ROOT, "sprites_src", "buildgun_1_hq_2x_raw.png")).convert("RGBA")
    bg1_frames = []
    for idx, dx_1x in enumerate([0, 1, 1, -1]):
        c2x = Image.new("RGBA", (160, 130), (0, 0, 0, 0))
        c2x.alpha_composite(bg1_hq, (14 + dx_1x * 2, 14))
        if idx in (1, 2):
            # Subtle warm muzzle flash at barrel tip (x~138, y~86 in 2x)
            yy, xx = np.mgrid[0:130, 0:160]
            fl = np.exp(-((xx - 140) ** 2 + (yy - 86) ** 2) / (2 * 6.5 ** 2)) * (0.85 if idx == 1 else 0.55)
            fl_rgba = np.zeros((130, 160, 4), dtype=np.uint8)
            fl_rgba[:, :, 0] = 255
            fl_rgba[:, :, 1] = 215
            fl_rgba[:, :, 2] = 110
            fl_rgba[:, :, 3] = np.clip(fl * 255, 0, 255).astype(np.uint8)
            c2x = Image.alpha_composite(c2x, Image.fromarray(fl_rgba))
        bg1_frames.append(crisp_1x_raster(c2x, (80, 65)))
    make_strip(bg1_frames).save(os.path.join(OUT_DIR, "buildgun_1_sheet.png"))

    # BuildGun_2 (single 73x60 1x)
    bg2_hq = Image.open(os.path.join(ROOT, "sprites_src", "buildgun_2_hq_2x_raw.png")).convert("RGBA")
    c2_2x = Image.new("RGBA", (146, 120), (0, 0, 0, 0))
    c2_2x.alpha_composite(bg2_hq, (8, 10))
    bg2_v4 = crisp_1x_raster(c2_2x, (73, 60))
    bg2_v4.save(os.path.join(OUT_DIR, "buildgun_2.png"))

    # Gold_1 (single 97x116 1x, preserving soft rising smoke above y=62)
    cg = Image.open(f"{SP_2X}/DefineSprite_2102_Gold_1/1.png").convert("RGBA").crop((0, 0, 194, 232))
    arrg = np.array(cg).astype(np.float32) / 255.0
    Hg, Wg = arrg.shape[:2]
    yyg, xxg = np.mgrid[0:Hg, 0:Wg]
    w_smk_g = smoothstep(125.0, 95.0, yyg) * smoothstep(0.60, 0.30, arrg[:, :, 3])
    smk_lum = np.clip(0.55 + 0.25 * (1.0 - yyg / 125.0), 0.55, 0.85)
    smk_rgba = np.dstack([smk_lum * 215, smk_lum * 222, smk_lum * 228, np.clip(arrg[:, :, 3] * w_smk_g * 220, 0, 255)]).astype(np.uint8)
    smk_im = Image.fromarray(smk_rgba).filter(ImageFilter.GaussianBlur(radius=0.8))

    gold_hq = Image.open(os.path.join(ROOT, "sprites_src", "gold_1_hq_2x_raw.png")).convert("RGBA")
    gold_2x = Image.new("RGBA", (194, 232), (0, 0, 0, 0))
    gold_2x.alpha_composite(smk_im, (0, 0))
    gold_2x.alpha_composite(gold_hq, (14, 128))
    is_smoke_g_1x = np.mgrid[0:116, 0:97][0] < 62
    gold_v4 = crisp_1x_raster(gold_2x, (97, 116), smoke_mask_1x=is_smoke_g_1x)
    gold_v4.save(os.path.join(OUT_DIR, "gold_1.png"))

    return (bg1_frames, bg1_frames[0]), ([bg2_v4], bg2_v4), ([gold_v4], gold_v4)


def build_all():
    g1_f, g1_o = build_hq_factory("goods_1", (127, 135), (8, 8), "goods_1_sheet.png")
    g2_f, g2_o = build_hq_factory("goods_2", (131, 124), (9, 8), "goods_2_sheet.png")
    g3_f, g3_o = build_hq_factory("goods_3", (126, 136), (4, 10), "goods_3_sheet.png")
    g4_f, g4_o = build_hq_factory("goods_4", (67, 99), (8, 6), "goods_4_sheet.png")
    g6_f, g6_o = build_mine_v4()
    g7_f, g7_o = build_goods7_v4()
    (bg1_f, bg1_o), (bg2_f, bg2_o), (gold_f, gold_o) = build_turrets_and_gold()

    items = [
        ("Goods_1 (Light Arms)", g1_o, g1_f[0], g1_f[4]),
        ("Goods_2 (Heavy Arms)", g2_o, g2_f[0], g2_f[4]),
        ("Goods_3 (War Chariot)", g3_o, g3_f[0], g3_f[4]),
        ("Goods_4 (S&T Museum)", g4_o, g4_f[0], g4_f[4]),
        ("Goods_6 (Mine V4)", g6_o, g6_f[0], g6_f[4]),
        ("Goods_7 (Exp Factory)", g7_o, g7_f[0], g7_f[4]),
        ("BuildGun_1 (MG Turret)", bg1_o, bg1_f[0], bg1_f[2]),
        ("BuildGun_2 (AA Dome)", bg2_o, bg2_f[0], None),
        ("Gold_1 (Mineral Pit)", gold_o, gold_f[0], None),
    ]

    board = Image.new("RGBA", (1180, 780), (26, 29, 34, 255))
    dr = ImageDraw.Draw(board)
    x_c, y_c = 16, 16
    row_h = 0
    for label, im_o, im_idle, im_work in items:
        im_o_c = im_o.crop((0, max(0, im_o.height - 130), im_o.width, im_o.height)) if label.startswith("Goods_6") else im_o
        im_i_c = im_idle.crop((0, max(0, im_idle.height - 130), im_idle.width, im_idle.height)) if label.startswith("Goods_6") else im_idle
        im_w_c = im_work.crop((0, max(0, im_work.height - 130), im_work.width, im_work.height)) if (im_work and label.startswith("Goods_6")) else im_work
        bw = im_o_c.width + im_i_c.width + (im_w_c.width + 8 if im_w_c else 0) + 16
        if x_c + bw > 1165:
            x_c = 16
            y_c += row_h + 36
            row_h = 0
        dr.text((x_c, y_c), label, fill=(255, 232, 165, 255))
        board.alpha_composite(im_o_c, (x_c, y_c + 18))
        board.alpha_composite(im_i_c, (x_c + im_o_c.width + 8, y_c + 18))
        if im_w_c:
            board.alpha_composite(im_w_c, (x_c + im_o_c.width + im_i_c.width + 16, y_c + 18))
        row_h = max(row_h, im_i_c.height)
        x_c += bw + 26

    board = board.crop((0, 0, 1180, y_c + row_h + 24))
    out_board = os.path.join(PREVIEW_DIR, "buildings_v4_full_lineup.png")
    board.save(out_board)
    print("Saved full Variant 4 lineup:", out_board)


if __name__ == "__main__":
    build_all()
