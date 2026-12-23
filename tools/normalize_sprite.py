#!/usr/bin/env python3
"""
normalize_sprite.py - True chroma-unmixing sprite normalizer for Robots vs Zombies.
Unmixes #FF00FF magenta or #00FF00 green background with zero edge fringe, strips
1px isolated speckles, preserves un-outlined cyan/red energy glows, crops bounds,
and downscales to native RvZ dimensions by height (recommended) or max(w, h).
"""
import os
import sys
import numpy as np
from PIL import Image, ImageEnhance


def normalize_sprite(input_path, output_path, target_dim=64, chroma_mode="magenta", dim_mode="max"):
    arr = np.array(Image.open(input_path).convert("RGBA"), dtype=np.float32)
    r, g, b, a = arr[:, :, 0], arr[:, :, 1], arr[:, :, 2], arr[:, :, 3]
    out = np.zeros_like(arr)
    visible = a > 0

    if chroma_mode in ("magenta", "auto"):
        # Match build_unit_from_sheets.py unmix thresholds so base & sheet frames share identical edges
        excess = np.minimum(r - g, b - g)
        bg = (~visible) | ((excess > 110) & (g < 115))
        edge = (~bg) & (excess > 24)
        fg = (~bg) & (~edge)
        out[fg] = arr[fg]
        if np.any(edge):
            m = np.clip((excess[edge] - 24.0) / 86.0, 0.0, 1.0)
            alpha = np.round(255.0 * (1.0 - m))
            keep = alpha >= 38
            denom = np.maximum(0.18, 1.0 - m)
            cr = np.clip(np.round((r[edge] - 255.0 * m) / denom), 0, 255)
            cg = np.clip(np.round(g[edge] / denom), 0, 255)
            cb = np.clip(np.round((b[edge] - 255.0 * m) / denom), 0, 255)
            out[edge] = np.stack([cr, cg, cb, np.where(keep, alpha, 0.0)], axis=-1)
    else:
        excess = g - np.maximum(r, b)
        bg = (~visible) | (excess > 110)
        edge = (~bg) & (excess > 20)
        fg = (~bg) & (~edge)
        out[fg] = arr[fg]
        if np.any(edge):
            m = np.clip((excess[edge] - 20.0) / 90.0, 0.0, 1.0)
            alpha = np.round(255.0 * (1.0 - m))
            keep = alpha >= 38
            denom = np.maximum(0.18, 1.0 - m)
            cg = np.clip(np.round((g[edge] - 255.0 * m) / denom), 0, 255)
            out[edge] = np.stack([r[edge], cg, b[edge], np.where(keep, alpha, 0.0)], axis=-1)

    res_arr = out.astype(np.uint8)
    # Strip 1px isolated chroma speckles (8-neighbor connectivity filter)
    pad = np.pad(res_arr[:, :, 3] > 30, 1, mode="constant")
    nbrs = (
        pad[:-2, :-2].astype(int) + pad[:-2, 1:-1].astype(int) + pad[:-2, 2:].astype(int) +
        pad[1:-1, :-2].astype(int) + pad[1:-1, 2:].astype(int) +
        pad[2:, :-2].astype(int) + pad[2:, 1:-1].astype(int) + pad[2:, 2:].astype(int)
    )
    res_arr[nbrs == 0] = 0

    img = Image.fromarray(res_arr)
    bbox = img.getbbox()
    if bbox:
        img = img.crop(bbox)

    w, h = img.size
    if w > 0 and h > 0 and target_dim > 0:
        ref = h if dim_mode == "height" else max(w, h)
        scale = target_dim / float(ref)
        img = img.resize((max(1, round(w * scale)), max(1, round(h * scale))), Image.Resampling.LANCZOS)

    rgb = ImageEnhance.Contrast(img.convert("RGB")).enhance(1.12)
    r_ch, g_ch, b_ch = rgb.split()
    _, _, _, a_ch = img.split()
    a_arr = np.array(a_ch)
    a_arr = np.where(a_arr < 64, 0, np.where(a_arr > 190, 255, a_arr)).astype(np.uint8)
    img = Image.merge("RGBA", (r_ch, g_ch, b_ch, Image.fromarray(a_arr)))

    os.makedirs(os.path.dirname(os.path.abspath(output_path)), exist_ok=True)
    img.save(output_path, "PNG")
    print(f"Normalized ({dim_mode}={target_dim}): {output_path} ({img.width}x{img.height} RGBA)")


if __name__ == "__main__":
    if len(sys.argv) < 3:
        print("Usage: python3 normalize_sprite.py <input> <output.png> [target_dim] [magenta|green] [max|height]")
        sys.exit(1)
    normalize_sprite(
        sys.argv[1],
        sys.argv[2],
        int(sys.argv[3]) if len(sys.argv) > 3 else 64,
        sys.argv[4] if len(sys.argv) > 4 else "magenta",
        sys.argv[5] if len(sys.argv) > 5 else "max",
    )
