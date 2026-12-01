#!/bin/python3
# -*- coding: UTF-8 -*-
"""
Dump Img_Icons (16x16 4bpp item/unit icons) out of the base ROM.

    Img_Icons @ 080F9D80 .. 080FED80 : 0x5000 bytes = 160 icons * 0x80 (2x2 tiles, linear, no TSA)
    Pal_Icons @ 080FED80 .. 080FEDC0 : 0x40 bytes   = 2 palettes (normal / grayed out)

Icons 0x70..0x77 and 0x7A..0x83 are drawn with the *second* palette
(Pal_Icons + 0x20), every other icon uses the first one.

Output:
    data/icon/icon_x00.4bpp ... icon_x9f.4bpp   (0x80 bytes each)
    data/icon/icon_x00.png   ... icon_x9f.png   (16x16, palette 0, 1 for 0x70..0x77 / 0x7a..0x83)
    data/icon/icon_x00.gbapal                 (0x20 bytes, palette 0, taken from icon_x00.png)
    data/icon/icon_x70.gbapal                 (0x20 bytes, palette 1, taken from icon_x70.png)
    data/icon/_icons_sheet.png                (contact sheet, for eyeballing)
"""

import sys, os
import numpy as np
from PIL import Image, ImageDraw

ROM       = "fe6-base.gba"
IMG_START = 0x0F9D80
IMG_END   = 0x0FED80
PAL_START = 0x0FED80
PAL_END   = 0x0FEDC0

ICON_SIZE = 0x80     # 16x16 @ 4bpp
ICON_W    = 16
ICON_H    = 16

# icons in these index ranges are drawn with the second palette of Pal_Icons
PAL2_RANGES = ((0x70, 0x77), (0x7A, 0x83))


def uses_pal2(i):
    return any(a <= i <= b for a, b in PAL2_RANGES)

OUT_DIR   = "data/icon"


def icon_name(i):
    return "icon_x%02x" % i


def read_palette(pal_bytes):
    pal = []
    for i in range(0, len(pal_bytes), 2):
        c = pal_bytes[i] | (pal_bytes[i + 1] << 8)
        pal.append(((c & 0x1F) << 3, ((c >> 5) & 0x1F) << 3, ((c >> 10) & 0x1F) << 3))
    return pal


def decode_4bpp(data):
    """0x80 bytes -> 16x16 index array (2x2 tiles, row major)."""
    px = np.zeros((ICON_H, ICON_W), dtype=np.uint8)
    tiles_x = ICON_W // 8
    for t in range(len(data) // 0x20):
        ty, tx = divmod(t, tiles_x)
        for y in range(8):
            for x in range(0, 8, 2):
                b = data[t * 0x20 + y * 4 + x // 2]
                px[ty * 8 + y, tx * 8 + x + 0] = b & 0x0F
                px[ty * 8 + y, tx * 8 + x + 1] = (b >> 4) & 0x0F
    return px


def encode_4bpp(px):
    """16x16 index array -> 0x80 bytes (inverse of decode_4bpp)."""
    out = bytearray()
    tiles_x = ICON_W // 8
    for t in range((ICON_W // 8) * (ICON_H // 8)):
        ty, tx = divmod(t, tiles_x)
        for y in range(8):
            for x in range(0, 8, 2):
                lo = px[ty * 8 + y, tx * 8 + x + 0] & 0x0F
                hi = px[ty * 8 + y, tx * 8 + x + 1] & 0x0F
                out.append((hi << 4) | lo)
    return bytes(out)


def pack_gbapal(pal):
    """[(r,g,b) * 16] -> 0x20 bytes of GBA 5bit-per-channel palette"""
    out = bytearray()
    for r, g, b in pal:
        c = ((r >> 3) & 0x1F) | (((g >> 3) & 0x1F) << 5) | (((b >> 3) & 0x1F) << 10)
        out.append(c & 0xFF)
        out.append(c >> 8)
    return bytes(out)


def save_icon(px, pal, path_png):
    img = Image.fromarray(px, mode="P")
    img.putpalette([v for rgb in pal for v in rgb])
    img.save(path_png)


def make_sheet(icons, path, cols=16, scale=3, pad=2, label=True):
    cell = ICON_W * scale
    step = cell + pad
    rows = (len(icons) + cols - 1) // cols
    header = 12 if label else 0
    W = cols * step + pad
    H = rows * (step + header) + pad

    sheet = Image.new("RGB", (W, H), (24, 24, 28))
    draw = ImageDraw.Draw(sheet)

    for i, (px, pal) in enumerate(icons):
        img = Image.fromarray(px, mode="P")
        img.putpalette([v for rgb in pal for v in rgb])
        img = img.convert("RGB").resize((cell, cell), Image.NEAREST)
        cx = pad + (i % cols) * step
        cy = pad + (i // cols) * (step + header) + header
        sheet.paste(img, (cx, cy))

        # icons in the second-palette group get a marker
        if uses_pal2(i):
            draw.rectangle([cx - 1, cy - 1, cx + cell, cy + cell], outline=(255, 120, 40))

        if label:
            draw.text((cx + 1, cy - 11), "%02X" % i, fill=(150, 200, 255))

    sheet.save(path)


def main(args):
    rom_path = args[1] if len(args) > 1 else ROM
    out_dir  = args[2] if len(args) > 2 else OUT_DIR

    with open(rom_path, "rb") as f:
        rom = f.read()

    img_all = rom[IMG_START:IMG_END]
    pal_all = rom[PAL_START:PAL_END]

    assert len(img_all) == IMG_END - IMG_START
    assert (IMG_END - IMG_START) % ICON_SIZE == 0
    count = (IMG_END - IMG_START) // ICON_SIZE

    pals = read_palette(pal_all)
    pal0 = pals[0:16]
    pal1 = pals[16:32]

    os.makedirs(out_dir, exist_ok=True)

    icons = []
    for i in range(count):
        data = img_all[i * ICON_SIZE:(i + 1) * ICON_SIZE]
        px = decode_4bpp(data)
        assert encode_4bpp(px) == data, "roundtrip mismatch at icon %d" % i

        pal = pal1 if uses_pal2(i) else pal0

        with open(os.path.join(out_dir, icon_name(i) + ".4bpp"), "wb") as f:
            f.write(data)
        save_icon(px, pal, os.path.join(out_dir, icon_name(i) + ".png"))
        icons.append((px, pal))

    make_sheet(icons, os.path.join(out_dir, "_icons_sheet.png"), cols=16, scale=3)

    # the palette lives next to the sprite it belongs to (cf. icon00.gbapal / icon2_00.gbapal);
    # .s picks them up with .incbin "....gbapal", 0, 0x20
    gbapal0 = pack_gbapal(pal0)
    gbapal1 = pack_gbapal(pal1)
    assert gbapal0 == pal_all[0x00:0x20], "palette 0 does not roundtrip"
    assert gbapal1 == pal_all[0x20:0x40], "palette 1 does not roundtrip"

    with open(os.path.join(out_dir, icon_name(0) + ".gbapal"), "wb") as f:
        f.write(gbapal0)
    with open(os.path.join(out_dir, icon_name(PAL2_RANGES[0][0]) + ".gbapal"), "wb") as f:
        f.write(gbapal1)

    # sanity: every extracted file, in order, must reproduce the ROM range
    joined = b"".join(open(os.path.join(out_dir, icon_name(i) + ".4bpp"), "rb").read() for i in range(count))
    assert joined == img_all, "concatenation does not match ROM"

    print("dumped %d icons (%#x bytes) -> %s/" % (count, len(img_all), out_dir))
    print("palette 1 (second pal) used by " + ", ".join("%#x..%#x" % r for r in PAL2_RANGES))


if __name__ == "__main__":
    main(sys.argv)
