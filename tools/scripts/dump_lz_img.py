#!/bin/python3
#
# Dump an LZ77-compressed 4bpp image (no TSA) from fe6-base.gba into the
# assets this repo expects:
#
#   <out>.png      256-color indexed preview; 16 colors from the chosen
#                  16-color window of the palette, padded with zeros, and the
#                  sRGB/gAMA/pHYs chunks the other dumps use, so the file is
#                  byte-identical to the existing ones
#   <out>.4bpp     the decompressed tile data
#   <out>.4bpp.lz  the lz77 stream exactly as stored in the rom (4-byte aligned)
#
# The .4bpp / .4bpp.lz files are gitignored build artifacts: make rebuilds them
# from the .png through tools/gbagfx. Only the .png (and the palette .png, see
# --pal-out) is meant to be committed.
#
# Usage:
#   dump_lz_img.py <out> <img_addr> <pal_addr> [options]
#
#   --pal-idx N       16-color window of the palette used for <out>.png (default 0)
#   --tiles-x N       image width in tiles (default 32 -> 256 px)
#   --tiles-y N       image height in tiles (default 2 -> 16 px)
#   --pal-out NAME    also write NAME1.png .. NAME<n>.png, one per 16-color
#                     window, to be rebuilt into NAME1.gbapal .. by make
#   --pal-entries N   how many 16-color windows to write with --pal-out (default 1)
#
import argparse
import os
import struct
import sys
import zlib

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import lzss_lib

ROM_NAME = 'fe6-base.gba'


def rom_root():
    return os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..'))


def lz_stream_size(img_addr):
    """Size in bytes of the lz77 stream at img_addr, 4-byte aligned."""
    header = lzss_lib.copy_direct(img_addr, 4)
    if header[0] != 0x10:
        raise ValueError('no lz77 stream at 0x%08X (first byte 0x%02X)' % (img_addr, header[0]))

    dest_size = header[1] | (header[2] << 8) | (header[3] << 16)
    src = lzss_lib.copy_direct(img_addr, dest_size * 2)
    pos = 4
    produced = 0

    while produced < dest_size:
        flags = src[pos]
        pos += 1
        for _ in range(8):
            if flags & 0x80:
                b0, b1 = src[pos], src[pos + 1]
                pos += 2
                produced += (b0 >> 4) + 3
            else:
                pos += 1
                produced += 1
            flags = (flags << 1) & 0xFF
            if produced >= dest_size:
                break

    return (pos + 3) & ~3


def read_palette(pal_bytes, pal_idx):
    rgb = []
    base = pal_idx * 0x20
    if base + 0x20 > len(pal_bytes):
        raise ValueError('palette window %d is outside the %d bytes read'
                         % (pal_idx, len(pal_bytes)))
    for i in range(16):
        color = struct.unpack('<H', pal_bytes[base + i * 2:base + i * 2 + 2])[0]
        rgb.append(((color & 0x1F) << 3,
                    ((color >> 5) & 0x1F) << 3,
                    ((color >> 10) & 0x1F) << 3))
    return rgb


def png_chunk(typ, data):
    return struct.pack('>I', len(data)) + typ + data \
        + struct.pack('>I', zlib.crc32(typ + data) & 0xFFFFFFFF)


def write_indexed_png(path, width, height, indices, palette_rgb):
    rows = b''
    for y in range(height):
        rows += b'\x00' + bytes(indices[y * width:(y + 1) * width])

    plte = b''.join(bytes(c) for c in palette_rgb)
    plte += b'\x00' * (256 * 3 - len(plte))

    png = b'\x89PNG\r\n\x1a\n'
    png += png_chunk(b'IHDR', struct.pack('>IIBBBBB', width, height, 8, 3, 0, 0, 0))
    png += png_chunk(b'sRGB', b'\x00')
    png += png_chunk(b'gAMA', struct.pack('>I', 45455))
    png += png_chunk(b'PLTE', plte)
    png += png_chunk(b'pHYs', struct.pack('>IIB', 3779, 3779, 1))
    png += png_chunk(b'IDAT', zlib.compress(rows, 9))
    png += png_chunk(b'IEND', b'')

    with open(path, 'wb') as f:
        f.write(png)


def tile_indices(img, tiles_x, tiles_y):
    """Pixel indices, row-major tiles, low nibble first."""
    width = tiles_x * 8
    height = tiles_y * 8
    indices = []
    for y in range(height):
        for x in range(width):
            tile = (y // 8) * tiles_x + (x // 8)
            byte = img[tile * 0x20 + (y % 8) * 4 + (x % 8) // 2]
            indices.append((byte & 0x0F) if x % 2 == 0 else ((byte >> 4) & 0x0F))
    return indices


def main():
    parser = argparse.ArgumentParser(description=__doc__,
                                     formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument('out', help='output prefix, e.g. data/chaptertitle/Img_ChapterTitle_Ch3')
    parser.add_argument('img_addr', help='image symbol address, e.g. 0x30E1DC or Img_X')
    parser.add_argument('pal_addr', help='palette address, e.g. 0x3094F4 or Pal_X')
    parser.add_argument('--pal-idx', type=int, default=0,
                        help='16-color window of the palette used for <out>.png (default 0)')
    parser.add_argument('--tiles-x', type=int, default=32, help='width in tiles (default 32)')
    parser.add_argument('--tiles-y', type=int, default=2, help='height in tiles (default 2)')
    parser.add_argument('--pal-out', default=None,
                        help='also write <name>1.png .. <name>N.png, one per palette window')
    parser.add_argument('--pal-entries', type=int, default=1,
                        help='palette windows to write with --pal-out (default 1)')
    parser.add_argument('--allow-partial', action='store_true',
                        help='do not fail when the geometry does not cover the whole blob')
    args = parser.parse_args()

    out = os.path.abspath(args.out)
    pal_out = os.path.abspath(args.pal_out) if args.pal_out else None
    img_addr = int(eval(args.img_addr)) & 0x00FFFFFF
    pal_addr = int(eval(args.pal_addr)) & 0x00FFFFFF
    pal_entries = args.pal_entries if pal_out else 1

    os.chdir(rom_root())

    lz_size = lz_stream_size(img_addr)
    with open(out + '.4bpp.lz', 'wb') as f:
        f.write(lzss_lib.copy_direct(img_addr, lz_size))

    img = lzss_lib.lz77_decomp_data(img_addr)

    tiles = len(img) // 0x20
    expected = args.tiles_x * args.tiles_y
    if tiles != expected:
        pairs = ['%dx%d' % (t, tiles // t) for t in range(1, tiles + 1)
                 if tiles % t == 0]
        message = ('blob is %d tiles (%d bytes), --tiles-x %d --tiles-y %d covers %d.\n'
                   'the png tile count must match exactly, otherwise the .4bpp/.lz\n'
                   'make rebuilds from the png is a different size than the rom blob.\n'
                   'exact tile counts: %s'
                   % (tiles, len(img), args.tiles_x, args.tiles_y, expected,
                      ', '.join(pairs)))
        if args.allow_partial:
            print('warning: ' + message.replace('\n', '\n         '), file=sys.stderr)
        else:
            sys.exit(message)

    with open(out + '.4bpp', 'wb') as f:
        f.write(img)

    pal_bytes = lzss_lib.copy_direct(pal_addr, 0x20 * pal_entries)
    indices = tile_indices(img, args.tiles_x, args.tiles_y)
    width = args.tiles_x * 8
    height = args.tiles_y * 8

    write_indexed_png(out + '.png', width, height, indices,
                      read_palette(pal_bytes, args.pal_idx))

    print('%s.4bpp.lz  %d bytes (0x%X)' % (out, lz_size, lz_size))
    print('%s.4bpp     %d bytes' % (out, len(img)))
    print('%s.png      %dx%d, palette window %d of 0x%08X'
          % (out, width, height, args.pal_idx, pal_addr | 0x08000000))

    if pal_out:
        for i in range(pal_entries):
            name = '%s%d.png' % (pal_out, i + 1)
            write_indexed_png(name, width, height, indices, read_palette(pal_bytes, i))
            print('%s  palette window %d' % (name, i))


if __name__ == '__main__':
    main()
