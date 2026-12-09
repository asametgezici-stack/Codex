# -*- coding: utf-8 -*-
"""Codex - Google Play Feature Graphic (1024x500) generator, EN + TR."""
import math
import random
from pathlib import Path

from PIL import Image, ImageDraw, ImageFilter, ImageFont

ROOT = Path(__file__).resolve().parent.parent
LOGO = ROOT / "assets" / "images" / "logo1.png"
OUT_DIR = ROOT / "store_metadata" / "feature_graphics"
OUT_DIR.mkdir(parents=True, exist_ok=True)

S = 2  # supersampling
W, H = 1024 * S, 500 * S
FONTS = Path("C:/Windows/Fonts")
F_BLACK = str(FONTS / "seguibl.ttf")
F_BOLD = str(FONTS / "segoeuib.ttf")
F_REG = str(FONTS / "segoeui.ttf")

CORAL = (232, 74, 39)
ORANGE = (255, 138, 61)
PETROL = (14, 77, 100)
DEEP = (6, 30, 40)
CREAM = (245, 245, 240)

TEXTS = {
    "en": {
        "lines": ["Read.", "Write.", "Listen."],
        "sub": ["Novels, audiobooks & interactive", "stories in 60 languages"],
        "chip": "Audio stories",
        "tag": "codexstories.com",
    },
    "tr": {
        "lines": ["Oku.", "Yaz.", "Dinle."],
        "sub": ["60 dilde roman, sesli kitap ve", "interaktif hikayeler"],
        "chip": "Sesli hikayeler",
        "tag": "codexstories.com",
    },
}


def font(path, size):
    return ImageFont.truetype(path, size * S)


def gradient_bg():
    base = Image.new("RGB", (W, H), DEEP)
    px = base.load()
    for y in range(H):
        for x in range(W):
            t = (x / W) * 0.55 + (y / H) * 0.45
            r = int(DEEP[0] + (PETROL[0] - DEEP[0]) * (1 - t) * 1.15)
            g = int(DEEP[1] + (PETROL[1] - DEEP[1]) * (1 - t) * 1.15)
            b = int(DEEP[2] + (PETROL[2] - DEEP[2]) * (1 - t) * 1.15)
            px[x, y] = (min(r, 255), min(g, 255), min(b, 255))
    return base.convert("RGBA")


def glow(size, center, radius, color, alpha, blur):
    layer = Image.new("RGBA", size, (0, 0, 0, 0))
    d = ImageDraw.Draw(layer)
    cx, cy = center
    d.ellipse((cx - radius, cy - radius, cx + radius, cy + radius), fill=color + (alpha,))
    return layer.filter(ImageFilter.GaussianBlur(blur))


def rounded(draw, box, r, fill=None, outline=None, width=1):
    draw.rounded_rectangle(box, radius=r, fill=fill, outline=outline, width=width)


def paste_rotated(base, layer, center, angle, scale=1.0):
    if scale != 1.0:
        layer = layer.resize((int(layer.width * scale), int(layer.height * scale)), Image.LANCZOS)
    rot = layer.rotate(angle, resample=Image.BICUBIC, expand=True)
    base.alpha_composite(rot, (int(center[0] - rot.width / 2), int(center[1] - rot.height / 2)))


def quote_card():
    w, h = 340 * S, 215 * S
    layer = Image.new("RGBA", (w + 80 * S, h + 80 * S), (0, 0, 0, 0))
    shadow = Image.new("RGBA", layer.size, (0, 0, 0, 0))
    ImageDraw.Draw(shadow).rounded_rectangle(
        (40 * S, 52 * S, 40 * S + w, 52 * S + h), 26 * S, fill=(0, 0, 0, 120)
    )
    layer.alpha_composite(shadow.filter(ImageFilter.GaussianBlur(14 * S)))
    d = ImageDraw.Draw(layer)
    rounded(d, (40 * S, 40 * S, 40 * S + w, 40 * S + h), 26 * S, fill=CREAM + (255,))
    d.text((70 * S, 28 * S), "\u201C", font=font(F_BLACK, 150), fill=CORAL)
    for i, ww in enumerate((230, 250, 160)):
        y = (122 + i * 28) * S
        rounded(d, (74 * S, y, (74 + ww) * S, y + 12 * S), 6 * S, fill=(190, 190, 182, 255))
    return layer


def node_graph():
    w, h = 330 * S, 250 * S
    layer = Image.new("RGBA", (w, h), (0, 0, 0, 0))
    d = ImageDraw.Draw(layer)
    root = (40 * S, 125 * S)
    mids = [(140 * S, 62 * S), (140 * S, 188 * S)]
    leaves = [(260 * S, 25 * S), (260 * S, 100 * S), (260 * S, 150 * S), (260 * S, 225 * S)]
    edges = [(root, mids[0]), (root, mids[1]),
             (mids[0], leaves[0]), (mids[0], leaves[1]),
             (mids[1], leaves[2]), (mids[1], leaves[3])]
    for a, b in edges:
        d.line((a, b), fill=CREAM + (150,), width=3 * S)
    for p, r, c in [(root, 17, CORAL)] + [(m, 14, ORANGE) for m in mids] + [(l, 11, CREAM) for l in leaves]:
        halo = glow(layer.size, p, r * S * 1.8, c, 110, 8 * S)
        layer.alpha_composite(halo)
        d.ellipse((p[0] - r * S, p[1] - r * S, p[0] + r * S, p[1] + r * S), fill=c + (255,))
    return layer


def audio_chip(label):
    w, h = 420 * S, 124 * S
    layer = Image.new("RGBA", (w, h), (0, 0, 0, 0))
    d = ImageDraw.Draw(layer)
    rounded(d, (0, 0, w - 1, h - 1), 62 * S, fill=(255, 255, 255, 34), outline=(255, 255, 255, 110), width=2 * S)
    cx, cy, r = 62 * S, h // 2, 38 * S
    d.ellipse((cx - r, cy - r, cx + r, cy + r), fill=CORAL + (255,))
    d.polygon([(cx - 11 * S, cy - 17 * S), (cx - 11 * S, cy + 17 * S), (cx + 19 * S, cy)], fill=(255, 255, 255, 255))
    heights = [22, 44, 30, 56, 36, 48, 26]
    x = 128 * S
    for hh in heights:
        rounded(d, (x, cy - hh * S // 2, x + 9 * S, cy + hh * S // 2), 4 * S, fill=CREAM + (235,))
        x += 17 * S
    d.text((x + 8 * S, cy - 20 * S), "", font=font(F_BOLD, 20), fill=CREAM)
    return layer


def build(lang):
    t = TEXTS[lang]
    img = gradient_bg()
    img.alpha_composite(glow((W, H), (int(W * 0.74), int(H * 0.52)), 330 * S, CORAL, 150, 120 * S))
    img.alpha_composite(glow((W, H), (int(W * 0.95), int(H * 0.05)), 220 * S, ORANGE, 70, 110 * S))
    img.alpha_composite(glow((W, H), (int(W * 0.02), int(H * 1.0)), 260 * S, (20, 130, 160), 70, 120 * S))

    rnd = random.Random(7)
    dots = Image.new("RGBA", (W, H), (0, 0, 0, 0))
    dd = ImageDraw.Draw(dots)
    for _ in range(70):
        x = rnd.randint(int(W * 0.42), W - 20)
        y = rnd.randint(10, H - 10)
        r = rnd.choice([2, 2, 3, 4]) * S
        dd.ellipse((x - r, y - r, x + r, y + r), fill=(255, 220, 190, rnd.randint(50, 150)))
    img.alpha_composite(dots)

    # logo
    logo = Image.open(LOGO).convert("RGBA")
    logo = logo.crop(logo.getbbox())
    lh = 285 * S
    logo = logo.resize((int(logo.width * lh / logo.height), lh), Image.LANCZOS)
    lc = (int(W * 0.675), int(H * 0.49))
    img.alpha_composite(glow((W, H), lc, 160 * S, ORANGE, 120, 60 * S))
    ring = Image.new("RGBA", (W, H), (0, 0, 0, 0))
    rd = ImageDraw.Draw(ring)
    rr = 180 * S
    rd.ellipse((lc[0] - rr, lc[1] - rr, lc[0] + rr, lc[1] + rr), outline=(255, 255, 255, 45), width=2 * S)
    rr2 = 215 * S
    rd.ellipse((lc[0] - rr2, lc[1] - rr2, lc[0] + rr2, lc[1] + rr2), outline=(255, 255, 255, 22), width=2 * S)
    img.alpha_composite(ring)
    img.alpha_composite(logo, (lc[0] - logo.width // 2, lc[1] - logo.height // 2))

    paste_rotated(img, quote_card(), (int(W * 0.885), int(H * 0.22)), -8, 0.62)
    paste_rotated(img, node_graph(), (int(W * 0.56), int(H * 0.19)), 0, 0.55)
    chip = audio_chip(t["chip"])
    paste_rotated(img, chip, (int(W * 0.865), int(H * 0.80)), 4, 0.62)

    # text
    d = ImageDraw.Draw(img)
    x0 = 70 * S
    y = 52 * S
    sizes = 82
    f_head = font(F_BLACK, sizes)
    for i, line in enumerate(t["lines"]):
        col = ORANGE if i == 2 else CREAM
        d.text((x0 + 3 * S, y + 4 * S), line, font=f_head, fill=(0, 0, 0, 90))
        d.text((x0, y), line, font=f_head, fill=col)
        y += int(sizes * 0.98) * S
    y += 16 * S
    f_sub = font(F_BOLD, 25)
    for line in t["sub"]:
        d.text((x0, y), line, font=f_sub, fill=(225, 235, 238, 255))
        y += 34 * S
    d.text((x0, 452 * S), t["tag"], font=font(F_BOLD, 19), fill=(255, 170, 120, 255))

    out = img.convert("RGB").resize((1024, 500), Image.LANCZOS)
    path = OUT_DIR / f"codex_feature_graphic_{lang}_1024x500.png"
    out.save(path, "PNG", optimize=True)
    return path


if __name__ == "__main__":
    for lg in ("en", "tr"):
        p = build(lg)
        im = Image.open(p)
        print(p, im.size, f"{p.stat().st_size / 1024:.0f} KB")
