# [[id:20261126T204837.033018][merge-cjk.py:1]]
"""Merge a CJK font's Chinese glyphs into monospace Latin fonts, scaled to
their grid.

Usage: merge-cjk.py CJK.ttf LATIN.ttf...

Each LATIN.ttf is rewritten in place.  Every code point of the blocks
Chinese uses (CHINESE) that CJK.ttf maps and it does not gets CJK.ttf's
glyph, decomposed and scaled by the ratio of
their advances for "a", so that a glyph one Latin column wide in CJK.ttf
is one column wide in LATIN.ttf and a full-width one two.  The scaling is
about the middle of CJK.ttf's ideographic em box (its VORG table's
vertical origin less half an em), which keeps an ideograph where it was in
the line.  The new glyphs have no hinting instructions; the Latin ones
keep theirs.  No timestamp is written: the output depends on the inputs
alone.
"""

import copy
import sys

from fontTools.pens.recordingPen import DecomposingRecordingPen
from fontTools.pens.transformPen import TransformPen
from fontTools.pens.ttGlyphPen import TTGlyphPen
from fontTools.ttLib import TTFont

# OS/2 code page bits 18 and 20: GB 2312 and Big5.
CJK_CODE_PAGES = (1 << 18) | (1 << 20)

# The blocks Chinese uses, less what in them is Japanese or Korean (kana,
# Hangul, their circled and squared forms).
CHINESE = [
    (0x2E80, 0x2FDF),    # CJK and Kangxi radicals
    (0x2FF0, 0x303F),    # ideographic description, CJK punctuation
    (0x3100, 0x312F),    # Bopomofo
    (0x3190, 0x31EF),    # kanbun, Bopomofo extended, CJK strokes
    (0x3200, 0x325F),    # enclosed CJK: parenthesized and circled
    (0x3280, 0x32CF),
    (0x3358, 0x33FF),    # CJK compatibility: units, dates
    (0x3400, 0x4DBF),    # Extension A
    (0x4DC0, 0x4DFF),    # Yijing hexagrams
    (0x4E00, 0x9FFF),    # unified ideographs
    (0xF900, 0xFAFF),    # compatibility ideographs
    (0xFE10, 0xFE1F),    # vertical forms
    (0xFE30, 0xFE6F),    # compatibility and small forms
    (0xFF00, 0xFF64),    # full-width forms (not half-width kana, Hangul)
    (0xFFE0, 0xFFEF),
    (0x20000, 0x3FFFF),  # Extensions B and later, supplements
]


def chinese(code):
    return any(low <= code <= high for low, high in CHINESE)


def advance(font, char):
    return font["hmtx"][font.getBestCmap()[ord(char)]][0]


def scaled_glyphs(cjk, latin_cmap, scale):
    """Return CJK's glyphs for the code points not in LATIN_CMAP, scaled.
    A list of (name, glyph, advance), and a map from code point to name."""
    upem = cjk["head"].unitsPerEm
    centre = (cjk["VORG"].defaultVertOriginY - upem / 2) if "VORG" in cjk else 0
    matrix = (scale, 0, 0, scale, 0, centre * (1 - scale))
    glyph_set = cjk.getGlyphSet()
    metrics = cjk["hmtx"].metrics
    names, glyphs, mapping = {}, [], {}
    for code, source in sorted(cjk.getBestCmap().items()):
        if code in latin_cmap or not chinese(code):
            continue
        if source not in names:
            recording = DecomposingRecordingPen(glyph_set)
            glyph_set[source].draw(recording)
            pen = TTGlyphPen(None)
            recording.replay(TransformPen(pen, matrix))
            names[source] = "cjk%05d" % len(glyphs)
            glyphs.append((names[source], pen.glyph(),
                           round(metrics[source][0] * scale)))
        mapping[code] = names[source]
    return glyphs, mapping


def merge(path, cjk, glyphs, mapping):
    font = TTFont(path, recalcTimestamp=False)
    glyf, hmtx = font["glyf"], font["hmtx"]
    order = list(font.getGlyphOrder()) + [name for name, _, _ in glyphs]
    # Into glyf's dictionary directly: its __setitem__ searches the glyph
    # order, a list, for each name.
    for name, glyph, width in glyphs:
        glyph = copy.deepcopy(glyph)
        glyph.recalcBounds(glyf)
        glyf.glyphs[name] = glyph
        hmtx[name] = (width, glyph.xMin if glyph.numberOfContours else 0)
    glyf.glyphOrder = order
    font.setGlyphOrder(order)
    for table in font["cmap"].tables:
        if table.isUnicode() and table.format != 14:
            for code, name in mapping.items():
                if table.format != 4 or code <= 0xFFFF:
                    table.cmap[code] = name
    os2 = font["OS/2"]
    os2.ulCodePageRange1 |= cjk["OS/2"].ulCodePageRange1 & CJK_CODE_PAGES
    os2.recalcUnicodeRanges(font)
    # xAvgCharWidth stays the Latin advance: Emacs takes its column width
    # from it.
    name = font["name"]
    for record in name.names:
        if record.nameID == 0:
            record.string = "%s; %s" % (record.toUnicode(),
                                        cjk["name"].getDebugName(0))
    if "DSIG" in font:
        del font["DSIG"]
    font.save(path)


def main(cjk_path, *latin_paths):
    cjk = TTFont(cjk_path)
    first = TTFont(latin_paths[0], lazy=True)
    scale = advance(first, "a") / advance(cjk, "a")
    latin_cmap = first.getBestCmap()
    glyphs, mapping = scaled_glyphs(cjk, latin_cmap, scale)
    for path in latin_paths:
        if TTFont(path, lazy=True).getBestCmap().keys() != latin_cmap.keys():
            sys.exit("%s maps other code points than %s"
                     % (path, latin_paths[0]))
        merge(path, cjk, glyphs, mapping)
    print("%s: %d glyphs, %d code points, scale %.3f, into %s"
          % (cjk_path, len(glyphs), len(mapping), scale,
             " ".join(latin_paths)))


if __name__ == "__main__":
    main(*sys.argv[1:])
# merge-cjk.py:1 ends here
