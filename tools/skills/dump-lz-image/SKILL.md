---
name: fe6-dump-lz-image
description: Dump an LZ77-compressed 4bpp image blob (no TSA) out of fe6-base.gba into the repo's PNG-centred asset form, wire the `.incbin` in the matching `data/*.s`, and prove the rebuild still byte-matches. Covers locating the symbol and its true stream length (the slice in the `.s` includes alignment padding), picking the right 16-color palette window, writing the indexed PNG that the other dumps use (PLTE padded to 256, sRGB/gAMA/pHYs), dumping the palette symbol as PNGs so `make` regenerates the `.gbapal`, and the round-trip checks (`png -> 4bpp -> lz` == ROM, `sha1sum -c fe6.sha1`). Use when a `data/*.s` still says `.incbin "fe6-base.gba", 0x…` for an image and you want a real PNG asset instead, or when a dumped PNG renders wrong / the rebuilt ROM stops matching.
---

# Dumping an LZ-compressed 4bpp image

Scope: plain **4bpp + LZ77** blobs that are blitted straight to VRAM, i.e. the
caller decompresses them and walks consecutive tiles. Chapter titles, prep
screen objects and UI pieces are all this shape.

Not this skill:

| Situation | Use |
|---|---|
| The image is drawn through a TSA / tilemap (`TmApplyTsa`, `Decompress` + `Tsa_*`) | `tools/scripts/dump_img.py` (takes img + tsa + pal) |
| Sprite sheets / portraits / icons with their own layout | `dump_one_sprite.py`, `dump-portraits.py`, `dump_icons.py` |
| Editing an image that already has a PNG | `fe6-rebuild`-style asset edit flow; here you only dump |

## 0. TL;DR

```sh
# 1. find the symbol and its address in the .s
sed -n '/Img_ChapterTitle_Ch3/,+2p' data/rodata_307544.s

# 2. dump the image (add --pal-out if the palette symbol itself is not dumped yet)
python3 tools/scripts/dump_lz_img.py data/chaptertitle/Img_ChapterTitle_Ch3 0x30E1DC 0x3094F4

# 3. point the .s at the dump
#      .incbin "data/chaptertitle/Img_ChapterTitle_Ch3.4bpp.lz"

# 4. rebuild and prove nothing else moved
make TOOLCHAIN=/opt/devkitpro/devkitARM
sha1sum -c fe6.sha1      # fe6.gba: OK
```

`*.4bpp`, `*.4bpp.lz` and `*.gbapal` are **gitignored build artifacts**
(`.gitignore` lines 65-70); `make` regenerates them from the PNG through
`tools/gbagfx`. Commit the PNG only.

## 1. Find the blob

Every not-yet-dumped image still sits in a `data/*.s` as a raw slice:

```asm
	.global Img_ChapterTitle_Ch3
Img_ChapterTitle_Ch3:	@ 0x30E1DC
	.incbin "fe6-base.gba", 0x30E1DC, 0x30E640 - 0x30E1DC
```

- The symbol address is the comment / first operand (`0x30E1DC`).
- The **slice length is not the stream length**: the slice runs to the next
  symbol and therefore includes the 4-byte alignment padding. The slice is
  `0x464`, the stream itself stops at `0x461`. Never trust the slice for a
  `cmp`; let the script compute the real end by decoding the stream and rounding
  up to 4 bytes. Known values:

| Symbol | Slice | Stream bytes used (4-byte aligned) | Padding |
|---|---|---|---|
| `Img_ChapterTitle_Ch1` | 0x3FC | 0x3FC | 1 byte |
| `Img_ChapterTitle_Ch2` | 0x420 | 0x420 | 0 |
| `Img_ChapterTitle_Ch3` | 0x464 | 0x464 | 3 bytes |

- The LZ header also tells you the decompressed size (`0x800` = 2048 here =
  32 tiles x 2 rows x 32 bytes), which is how you sanity-check the geometry.

## 2. Geometry

4bpp data is just consecutive 8x8 tiles, 32 bytes each, row-major; within a byte
the **low nibble is the left pixel**. There is no TSA, so the image is simply
`tiles_x * tiles_y`:

| Case | tiles_x | tiles_y | Pixels |
|---|---|---|---|
| Chapter title text | 32 | 2 | 256 x 16 |
| Default of the script | 32 | 2 | 256 x 16 |

If `decompressed_size != tiles_x * tiles_y * 32`, your geometry is wrong; look at
the caller (`PutChapterTitleTextTSA` just emits consecutive tile refs, so 1:1).
The dumper refuses to run in that case and prints the tile counts that divide the
blob exactly; `--allow-partial` turns it into a warning.

### Non-rectangular blobs

Not every blob is a clean grid. `Img_ChapterTitleBG1` decompresses to `0x1100` =
**136 tiles**, and its layout is

| tiles | content |
|---|---|
| 0..23, 32..55, 64..87, 96..119 | 4 rows of 24 live tiles |
| 24..31, 56..63, 88..95, 120..127 | 8 blank tiles at the end of each row |
| 128..135 | 8 more blank tiles |

i.e. a 24-tile-wide picture stored with a **32-tile stride** (the tile pool is
indexed straight by screen x, and the screen is 32 tiles wide), plus 8 trailing
blanks. `CHAPTER_TITLE_BG_TILES = 0x80` means the code only ever references the
first 128, but the rom stream still contains all 136 and the LZ length depends on
them:

| PNG canvas | tiles | recompressed LZ | vs rom slice (2012 B) |
|---|---|---|---|
| 256x32 (`32x4`) | 128 | 1984 B | too short, `sha1sum` fails |
| 256x64 (`32x8`) | 256 | 2464 B | too long |
| 136x64 (`17x8`) | 136 | 2012 B | matches |

So a blob like this can only be dumped on a canvas whose tile count divides 136
(`1x136 2x68 4x34 8x17 17x8 34x4 68x2 136x1`) — none of which keeps the 32-tile
stride, so the PNG is **not** a faithful picture, only a byte-exact carrier of
the tile array. For reading the pixels, render 32 tiles per row (`256x40` for
BG1, last row half empty) or apply the TSA.

## 3. Palette and the 16-color window

Find the palette the caller applies, not the one that "looks right". Chapter
titles use `Pal_ChapterTitleText` (`0x3094F4`), a 0x80-byte table of **four**
16-color windows, selected in `src/chapter_title.c`:

```c
pal_src = (flags & CHAPTER_TITLE_PAL_BG1) != 0 ? Pal_ChapterTitleBG1 : Pal_ChapterTitleText;
if (flags & CHAPTER_TITLE_PAL_UNSELECTED) pal_src += 0x10;
if (flags & CHAPTER_TITLE_PAL_HARD)       pal_src += 0x20;
```

`pal_src` is a `u16 const *`, so `+0x10` means **one whole window** (0x20 bytes),
not 16 bytes. Window index = `unselected | hard << 1`.

Dump each window as its own PNG so `make` can rebuild the `.gbapal` that the
`.incbin` slices (`Pal_ChapterTitleText1.gbapal`, `0, 0x20`, ...):

```sh
python3 tools/scripts/dump_lz_img.py data/chaptertitle/Img_ChapterTitle_Ch1 0x30D9C0 0x3094F4 \
    --pal-out data/chaptertitle/Pal_ChapterTitleText --pal-entries 4
```

Naming is per dump, just match whatever the `.s` says: chapter titles use
`<Pal>1..4`, prep dumps use `<Img>.gbapal` + `<Img>_pal2.gbapal`.

A window you only need for a preview can be dumped alone with `--pal-idx N`.

## 4. Run the dumper

```sh
python3 tools/scripts/dump_lz_img.py <out> <img_addr> <pal_addr> [options]
```

| Option | Meaning |
|---|---|
| `<out>` | output prefix, e.g. `data/chaptertitle/Img_ChapterTitle_Ch3` |
| `<img_addr>` | symbol address; accepts `0x30E1DC` or a bare `eval`-able expression |
| `<pal_addr>` | palette address, e.g. `0x3094F4` |
| `--pal-idx N` | which 16-color window `<out>.png` uses (default 0) |
| `--tiles-x/--tiles-y` | geometry (default 32 x 2) |
| `--pal-out NAME` | also write `NAME1.png .. NAMEn.png`, one per window |
| `--pal-entries N` | windows to write for `--pal-out` |

It writes `out.4bpp.lz` (ROM stream, 4-byte aligned), `out.4bpp` (decompressed)
and `out.png`. The PNG is 8-bit indexed, 16 colors padded to 256 entries, filter
0, with `sRGB` / `gAMA(45455)` / `pHYs(3779 ppm)` chunks — the same shape as the
existing dumps, so diffs stay readable. Only the pixels, the palette and the
chunk set matter; the IDAT zlib stream depends on the encoder, so a re-dump may
differ in those bytes alone (PNG is the source of truth, `gbagfx` re-encodes it
to the exact same tiles).

Palette values use `v5 << 3` (so `0x5355` -> `a8 d0 a0`). `gbagfx` instead
rescales with `v * 255 / 31`, so a PNG produced by
`gbagfx <4bpp> <png> -palette <gbapal>` will look "off by a few" and will not
match the repo files. Do not use it to create the source PNG.

## 5. Wire the `.s`

```asm
	.global Img_ChapterTitle_Ch3
Img_ChapterTitle_Ch3:	@ 0x30E1DC
	.incbin "data/chaptertitle/Img_ChapterTitle_Ch3.4bpp.lz"
```

Palettes that are dumped (and therefore no longer come from the base ROM) look
like this — one line per 16-color window, each sliced `0, 0x20`:

```asm
Pal_ChapterTitleText: @ 083094F4
	.incbin "data/chaptertitle/Pal_ChapterTitleText1.gbapal", 0, 0x20
	.incbin "data/chaptertitle/Pal_ChapterTitleText2.gbapal", 0, 0x20
	.incbin "data/chaptertitle/Pal_ChapterTitleText3.gbapal", 0, 0x20
	.incbin "data/chaptertitle/Pal_ChapterTitleText4.gbapal", 0, 0x20
```

The `.gbapal` files are 512 bytes (gbagfx always emits 256 entries); the `0, 0x20`
slice makes the extra zeros harmless.

## 6. Verify

```sh
# a) the lz file is the ROM slice, exactly
cmp data/chaptertitle/Img_ChapterTitle_Ch3.4bpp.lz \
    <(dd if=fe6-base.gba bs=1 skip=$((0x30E1DC)) count=1124 status=none)

# b) the PNG re-encodes to the same tiles the ROM decodes to
tools/gbagfx/gbagfx data/chaptertitle/Img_ChapterTitle_Ch3.png /tmp/x.4bpp
cmp /tmp/x.4bpp data/chaptertitle/Img_ChapterTitle_Ch3.4bpp

# c) gbagfx's LZ compressor is deterministic and reproduces the ROM stream
tools/gbagfx/gbagfx data/chaptertitle/Img_ChapterTitle_Ch3.4bpp /tmp/x.lz
cmp /tmp/x.lz data/chaptertitle/Img_ChapterTitle_Ch3.4bpp.lz

# d) the ROM still matches the base rom
touch data/chaptertitle/Img_ChapterTitle_Ch3.png   # force the png -> 4bpp -> lz chain
make TOOLCHAIN=/opt/devkitpro/devkitARM
sha1sum -c fe6.sha1
```

`git diff` should show **only** the `.s` `.incbin` lines plus new PNGs. If the
`.s` hunk touches anything else, you changed more than the asset.

No image viewer? Map the 4-bit indices onto an ASCII ramp such as
`" .:-=+*#%@"` (clamp 15 to 9) and print the grid — glyph-shaped noise means the
tile order and nibble order are right; diagonal smearing means you swapped the
nibbles; stripes every 8 pixels means your tile stride is off.

## 7. Pitfalls

| Symptom | Cause | Fix |
|---|---|---|
| `blob is N tiles (...), --tiles-x A --tiles-y B covers M` | the PNG canvas does not cover the whole blob (see "Non-rectangular blobs") | use one of the listed tile counts, or `--allow-partial` for a preview only |
| `libpng error: Invalid palette length` from `gbagfx -palette` | palette file is 512 bytes / 256 colors; gbagfx wants a single 16-color window | `head -c 32 Pal.gbapal > /tmp/p0.gbapal` |
| PNG colors off by a few (a8d0a0 vs acd5a4) | `gbagfx` rescales 5-bit as `v*255/31` | write the PNG with `v<<3` (the dumper does) |
| `FileNotFoundError: fe6-base.gba` | `lzss_lib` opens the ROM relative to CWD | run from the repo root; the dumper chdirs there itself |
| `arm-none-eabi-ld: error: no memory region specified for loadable section 'ewram_overlay_0'` | system binutils 2.34 vs the `NOLOAD` overlay regions in `fe6.lds`; unrelated to the asset | `make TOOLCHAIN=/opt/devkitpro/devkitARM` (binutils 2.41) |
| `cmp` on the `.lz` fails at the tail | you sliced the next-symbol boundary instead of the stream end | use the dumper's 4-byte-aligned length |
| `make` rebuilt nothing after deleting `.4bpp`/`.lz` | the PNG timestamp drives the `png -> 4bpp -> lz` chain; a deleted artifact alone is not always noticed | `touch <png> && make` |
| Rebuilt ROM differs in `sha1sum` only | some other file in the tree changed | `git status`, then diff the `.s` hunks before blaming the dump |

## 8. Worked example

`Img_ChapterTitle_Ch3` @ `0x30E1DC`, palette `Pal_ChapterTitleText` @ `0x3094F4`
(window 0), 256x16:

```sh
python3 tools/scripts/dump_lz_img.py data/chaptertitle/Img_ChapterTitle_Ch3 0x30E1DC 0x3094F4
# -> Img_ChapterTitle_Ch3.4bpp.lz   1124 bytes (0x464)
# -> Img_ChapterTitle_Ch3.4bpp      2048 bytes
# -> Img_ChapterTitle_Ch3.png       256x16
```

Result: `make` regenerates the same three files from the PNG, `fe6.gba` still
passes `sha1sum -c fe6.sha1`, and the PNG renders the chapter 3 title text.

Regression check for the dumper itself: run it for `Ch1` (`0x30D9C0`) and `Ch2`
(`0x30DDBC`). The `.4bpp` and `.4bpp.lz` outputs must be byte-identical to the
committed `Img_ChapterTitle_Ch1.*` / `Img_ChapterTitle_Ch2.*`, and the PNGs must
match pixel-for-pixel and palette-for-palette (IDAT bytes may differ).
