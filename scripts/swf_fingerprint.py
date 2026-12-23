#!/usr/bin/env python3
"""Lightweight SWF tag scanner for fingerprinting (no external deps)."""
from __future__ import annotations

import json
import struct
import sys
import zlib
from collections import Counter
from pathlib import Path

TAG_NAMES = {
    0: "End",
    1: "ShowFrame",
    2: "DefineShape",
    3: "FreeCharacter",
    4: "PlaceObject",
    5: "RemoveObject",
    6: "DefineBits",
    7: "DefineButton",
    8: "JPEGTables",
    9: "SetBackgroundColor",
    10: "DefineFont",
    11: "DefineText",
    12: "DoAction",
    13: "DefineFontInfo",
    14: "DefineSound",
    15: "StartSound",
    16: "DefineButtonSound",
    17: "SoundStreamHead",
    18: "SoundStreamBlock",
    19: "DefineBitsLossless",
    20: "DefineBitsJPEG2",
    21: "DefineShape2",
    22: "DefineButtonCxform",
    23: "Protect",
    24: "FreeAll",
    25: "DefineShape3",
    26: "DefineText2",
    27: "DefineButton2",
    28: "DefineBitsJPEG3",
    29: "DefineBitsLossless2",
    30: "DefineEditText",
    31: "DefineSprite",
    32: "ProductInfo",
    33: "DefineFrameLabel",
    34: "DefineSound2",
    35: "DefineButtonCxform2",
    36: "DefineShape4",
    37: "DefineMorphShape",
    39: "DefineFont2",
    40: "DefineVideoStream",
    41: "DefineTextInput",
    42: "DefineBitsLossless3",
    43: "DefineBitsJPEG4",
    46: "DefineMorphShape2",
    48: "DefineFont3",
    56: "ExportAssets",
    57: "ImportAssets",
    58: "EnableDebugger",
    59: "DoInitAction",
    60: "DefineVideoFrame",
    61: "DefineFont4",
    64: "EnableDebugger2",
    65: "ScriptLimits",
    66: "SetTabIndex",
    69: "FileAttributes",
    70: "PlaceObject2",
    71: "RemoveObject2",
    73: "DefineShape5",
    74: "DefineBitsJPEG4",
    75: "DefineFont4",
    76: "DefineMorphShape2",
    77: "DefineSceneAndFrameLabelData",
    78: "DefineBinaryData",
    79: "DefineFontName",
    82: "DoABC",
    83: "DefineFont4",
    84: "DefineVideoStream",
    86: "DefineSceneAndFrameLabelData",
    87: "DefineBinaryData",
    88: "DefineFontName",
    90: "DefineScale9Grid",
    91: "SetMetadata",
    93: "DefineFontAlignZones",
    94: "CSMTextSettings",
    95: "DefineFont3",
    96: "SymbolClass",
    97: "Metadata",
    98: "DefineScalingGrid",
    99: "DoABC",
}


def read_rect_bits(data: bytes, bit_pos: int) -> tuple[int, int]:
    """Skip RECT bitfield; return (new_bit_pos, 0)."""
    if bit_pos // 8 >= len(data):
        return bit_pos, 0
    nbits = (data[bit_pos // 8] >> (7 - (bit_pos % 8))) & 0x1F
    bit_pos += 5
    bit_pos += nbits * 4 * 2  # xmin xmax ymin ymax as signed fields
    return bit_pos, nbits


def parse_header(raw: bytes) -> dict:
    sig = raw[:3].decode("latin-1", errors="replace")
    if sig not in ("FWS", "CWS", "ZWS"):
        raise ValueError(f"Not an SWF file (signature {sig!r})")
    version = raw[3]
    file_length = struct.unpack_from("<I", raw, 4)[0]
    body = raw[8:]
    if sig == "CWS":
        body = zlib.decompress(body)
    elif sig == "ZWS":
        body = zlib.decompress(body, wbits=-15)
    bit_pos = 0
    # RECT at start of body (bit-aligned)
    nbits = (body[0] >> 3) & 0x1F
    rect_bits = 5 + nbits * 4
    byte_pos = (rect_bits + 7) // 8
    frame_rate = struct.unpack_from("<H", body, byte_pos)[0] / 256.0
    frame_count = struct.unpack_from("<H", body, byte_pos + 2)[0]
    return {
        "signature": sig,
        "version": version,
        "file_length_declared": file_length,
        "decompressed_body_size": len(body),
        "frame_rate": frame_rate,
        "frame_count": frame_count,
        "body": body,
        "header_bytes_end": 8 + (len(raw) - 8 if sig == "FWS" else len(zlib.compress(b""))),  # noqa: E501
    }


def iter_tags(body: bytes):
    pos = 0
    # Skip RECT + frame rate + frame count (same as parse_header logic)
    nbits = (body[0] >> 3) & 0x1F
    rect_bits = 5 + nbits * 4
    pos = (rect_bits + 7) // 8 + 4
    while pos + 2 <= len(body):
        tag_hdr = struct.unpack_from("<H", body, pos)[0]
        pos += 2
        tag_type = tag_hdr >> 6
        length = tag_hdr & 0x3F
        if length == 0x3F:
            if pos + 4 > len(body):
                break
            length = struct.unpack_from("<I", body, pos)[0]
            pos += 4
        payload = body[pos : pos + length]
        pos += length
        yield tag_type, length, payload
        if tag_type == 0:
            break


def scan(path: Path) -> dict:
    raw = path.read_bytes()
    info = parse_header(raw)
    body = info.pop("body")
    counts: Counter[int] = Counter()
    abc_count = 0
    do_action = 0
    sprites = 0
    sounds = 0
    jpegs = 0
    fonts = 0
    binary_data = 0
    scene_data = False
    symbol_class = False
    file_attrs = None
    for tag_type, length, payload in iter_tags(body):
        counts[tag_type] += 1
        if tag_type in (12, 59):
            do_action += 1
        if tag_type in (82, 99):
            abc_count += 1
        if tag_type == 31:
            sprites += 1
        if tag_type in (14, 34):
            sounds += 1
        if tag_type in (6, 20, 21, 28, 43, 74):
            jpegs += 1
        if tag_type in (10, 13, 39, 48, 61, 75, 83):
            fonts += 1
        if tag_type in (78, 87):
            binary_data += 1
        if tag_type in (77, 86):
            scene_data = True
        if tag_type == 96:
            symbol_class = True
        if tag_type == 69 and len(payload) >= 4:
            file_attrs = {
                "use_network": bool(payload[0] & 0x01),
                "use_direct_blit": bool(payload[0] & 0x10),
                "use_gpu": bool(payload[0] & 0x20),
                "has_metadata": bool(payload[0] & 0x10),
            }
    actionscript = "AS3" if abc_count else ("AS1/AS2" if do_action else "unknown")
    top_tags = [
        {
            "tag": TAG_NAMES.get(t, f"tag_{t}"),
            "id": t,
            "count": c,
        }
        for t, c in counts.most_common(15)
    ]
    return {
        "path": str(path),
        "size_bytes": len(raw),
        "signature": info["signature"],
        "swf_version": info["version"],
        "frame_rate": info["frame_rate"],
        "frame_count": info["frame_count"],
        "actionscript": actionscript,
        "abc_tags": abc_count,
        "do_action_tags": do_action,
        "define_sprite_tags": sprites,
        "sound_tags": sounds,
        "jpeg_bitmap_tags": jpegs,
        "font_tags": fonts,
        "define_binary_data_tags": binary_data,
        "has_scene_and_frame_label_data": scene_data,
        "has_symbol_class": symbol_class,
        "file_attributes": file_attrs,
        "tag_counts_top": top_tags,
        "total_tags": sum(counts.values()),
    }


def main() -> None:
    path = Path(sys.argv[1] if len(sys.argv) > 1 else "robotsvszombies.swf")
    print(json.dumps(scan(path), indent=2))


if __name__ == "__main__":
    main()
