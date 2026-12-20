# -*- coding: utf-8 -*-
"""Generate 6 bespoke original Codex Store icons (SVG for Web + 512x512 transparent PNG for Flutter + preview sheet)."""
from pathlib import Path
from PIL import Image, ImageDraw
import resvg_py

ROOT = Path(__file__).resolve().parent.parent
WEB_DIR = ROOT / "website" / "public" / "icons" / "store"
APP_DIR = ROOT / "assets" / "images" / "store"
PREVIEW_PATH = Path(r"C:\Users\aahme\.gemini\antigravity\brain\db42e071-c424-42e4-92f0-c9db1d283471\scratch\store_icons_preview.png")

WEB_DIR.mkdir(parents=True, exist_ok=True)
APP_DIR.mkdir(parents=True, exist_ok=True)

SVGS = {
    # 1. Core Balance Medallion — Minted Coral & Gold Codex Coin with Fountain Nib
    "codex_balance": """<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 128 128" fill="none">
  <defs>
    <linearGradient id="cb_rim" x1="16" y1="12" x2="112" y2="116" gradientUnits="userSpaceOnUse">
      <stop offset="0%" stop-color="#FDBA74"/>
      <stop offset="48%" stop-color="#F97316"/>
      <stop offset="100%" stop-color="#9A3412"/>
    </linearGradient>
    <linearGradient id="cb_face" x1="22" y1="18" x2="106" y2="110" gradientUnits="userSpaceOnUse">
      <stop offset="0%" stop-color="#FB923C"/>
      <stop offset="55%" stop-color="#F97316"/>
      <stop offset="100%" stop-color="#C2410C"/>
    </linearGradient>
    <linearGradient id="cb_gold" x1="40" y1="30" x2="90" y2="96" gradientUnits="userSpaceOnUse">
      <stop offset="0%" stop-color="#FAF7F2"/>
      <stop offset="55%" stop-color="#FDE68A"/>
      <stop offset="100%" stop-color="#F59E0B"/>
    </linearGradient>
    <radialGradient id="cb_sheen" cx="38%" cy="28%" r="55%">
      <stop offset="0%" stop-color="#FFFFFF" stop-opacity="0.42"/>
      <stop offset="100%" stop-color="#FFFFFF" stop-opacity="0"/>
    </radialGradient>
  </defs>
  <ellipse cx="64" cy="115" rx="38" ry="6" fill="#111317" fill-opacity="0.22"/>
  <circle cx="64" cy="62" r="50" fill="url(#cb_rim)"/>
  <circle cx="64" cy="62" r="44" fill="url(#cb_face)"/>
  <circle cx="64" cy="62" r="38" stroke="#FFF4DC" stroke-opacity="0.45" stroke-width="2" stroke-dasharray="5 3"/>
  <circle cx="64" cy="62" r="44" fill="url(#cb_sheen)"/>
  <!-- Open Folio Book Silhouette -->
  <path d="M35 76C42 71 54 71 64 78C74 71 86 71 93 76V84C86 79 74 79 64 86C54 79 42 79 35 84V76Z" fill="url(#cb_gold)"/>
  <!-- Sculpted Fountain Pen Nib -->
  <path d="M64 27L81 55L71 71H57L47 55L64 27Z" fill="url(#cb_gold)"/>
  <path d="M64 27V54" stroke="#9A3412" stroke-width="3" stroke-linecap="round"/>
  <circle cx="64" cy="57" r="4.5" fill="#9A3412"/>
  <!-- Highlight glint -->
  <path d="M96 24L98.5 30.5L105 33L98.5 35.5L96 42L93.5 35.5L87 33L93.5 30.5L96 24Z" fill="#FFF3D1"/>
</svg>""",

    # 2. 50 Codex Coin — Starter: Obsidian & Brushed Silver Literary Quill Token
    "coin_50": """<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 128 128" fill="none">
  <defs>
    <linearGradient id="c50_outer" x1="18" y1="14" x2="110" y2="112" gradientUnits="userSpaceOnUse">
      <stop offset="0%" stop-color="#E2E6EC"/>
      <stop offset="45%" stop-color="#8B95A5"/>
      <stop offset="100%" stop-color="#2D333D"/>
    </linearGradient>
    <linearGradient id="c50_inner" x1="24" y1="20" x2="104" y2="104" gradientUnits="userSpaceOnUse">
      <stop offset="0%" stop-color="#222738"/>
      <stop offset="60%" stop-color="#141824"/>
      <stop offset="100%" stop-color="#0E1017"/>
    </linearGradient>
    <linearGradient id="c50_nib" x1="48" y1="30" x2="80" y2="88" gradientUnits="userSpaceOnUse">
      <stop offset="0%" stop-color="#FAF7F2"/>
      <stop offset="55%" stop-color="#E5E0D8"/>
      <stop offset="100%" stop-color="#9CA3AF"/>
    </linearGradient>
  </defs>
  <ellipse cx="64" cy="115" rx="34" ry="5.5" fill="#0F1115" fill-opacity="0.22"/>
  <!-- Octagonal minted rim -->
  <path d="M44 14H84L112 42V82L84 110H44L16 82V42L44 14Z" fill="url(#c50_outer)"/>
  <path d="M47 21H81L105 45V79L81 103H47L23 79V45L47 21Z" fill="url(#c50_inner)"/>
  <path d="M49 27H79L99 47V77L79 97H49L29 77V47L49 27Z" stroke="#E2E6EC" stroke-opacity="0.22" stroke-width="1.8"/>
  <!-- Stylized Quill Feather & Nib -->
  <path d="M64 31L79 58L71 78H57L49 58L64 31Z" fill="url(#c50_nib)"/>
  <path d="M64 31V57" stroke="#0E1017" stroke-width="2.8" stroke-linecap="round"/>
  <circle cx="64" cy="60" r="4.2" fill="#F97316"/>
  <!-- Collar bar -->
  <rect x="53" y="81" width="22" height="6" rx="3" fill="url(#c50_nib)"/>
  <!-- Tiny silver sparkle -->
  <circle cx="92" cy="34" r="3" fill="#FFFFFF" fill-opacity="0.8"/>
</svg>""",

    # 3. 100 Codex Coin — Popular: Emerald & Petrol Twin Folio Medallions
    "coin_100": """<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 128 128" fill="none">
  <defs>
    <linearGradient id="c100_back" x1="16" y1="18" x2="88" y2="94" gradientUnits="userSpaceOnUse">
      <stop offset="0%" stop-color="#34D399"/>
      <stop offset="55%" stop-color="#0D8A6A"/>
      <stop offset="100%" stop-color="#064E3B"/>
    </linearGradient>
    <linearGradient id="c100_rim" x1="36" y1="24" x2="116" y2="112" gradientUnits="userSpaceOnUse">
      <stop offset="0%" stop-color="#FFE6A3"/>
      <stop offset="50%" stop-color="#D99B26"/>
      <stop offset="100%" stop-color="#8C590C"/>
    </linearGradient>
    <linearGradient id="c100_face" x1="42" y1="30" x2="108" y2="104" gradientUnits="userSpaceOnUse">
      <stop offset="0%" stop-color="#1FB58F"/>
      <stop offset="55%" stop-color="#0D6E5D"/>
      <stop offset="100%" stop-color="#073B3A"/>
    </linearGradient>
    <linearGradient id="c100_gem" x1="60" y1="44" x2="90" y2="90" gradientUnits="userSpaceOnUse">
      <stop offset="0%" stop-color="#FFF8DF"/>
      <stop offset="48%" stop-color="#F8CE6E"/>
      <stop offset="100%" stop-color="#CE871C"/>
    </linearGradient>
  </defs>
  <ellipse cx="66" cy="116" rx="42" ry="6" fill="#0B1316" fill-opacity="0.22"/>
  <!-- Back coin -->
  <circle cx="48" cy="54" r="36" fill="url(#c100_rim)"/>
  <circle cx="48" cy="54" r="31" fill="url(#c100_back)"/>
  <circle cx="48" cy="54" r="24" stroke="#FFF4D1" stroke-opacity="0.35" stroke-width="1.6"/>
  <!-- Front elevated coin -->
  <circle cx="74" cy="68" r="42" fill="url(#c100_rim)"/>
  <circle cx="74" cy="68" r="36.5" fill="url(#c100_face)"/>
  <circle cx="74" cy="68" r="30.5" stroke="#FFE8AE" stroke-opacity="0.45" stroke-width="1.8" stroke-dasharray="4 3"/>
  <!-- Open book pages -->
  <path d="M52 77C57 73 66 73 74 79C82 73 91 73 96 77V84C91 80 82 80 74 86C66 80 57 80 52 84V77Z" fill="url(#c100_gem)"/>
  <!-- Faceted Emerald-Gold Prism Crest -->
  <path d="M74 42L87 59L74 74L61 59L74 42Z" fill="url(#c100_gem)"/>
  <path d="M74 42L80 59L74 74L68 59L74 42Z" fill="#FFF8E3" fill-opacity="0.45"/>
  <!-- Sparkles -->
  <path d="M24 22L26.5 28.5L33 31L26.5 33.5L24 40L21.5 33.5L15 31L21.5 28.5L24 22Z" fill="#F8CE6E"/>
  <path d="M106 24L108 29L113 31L108 33L106 38L104 33L99 31L104 29L106 24Z" fill="#6EE7B7"/>
</svg>""",

    # 4. 500 Codex Coin — Best Seller: Petrol & Gold Collector's Triple-Coin Vault Crest
    "coin_500": """<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 128 128" fill="none">
  <defs>
    <linearGradient id="c500_gold" x1="16" y1="14" x2="112" y2="114" gradientUnits="userSpaceOnUse">
      <stop offset="0%" stop-color="#FFF2BD"/>
      <stop offset="48%" stop-color="#F2B840"/>
      <stop offset="100%" stop-color="#9C5B0B"/>
    </linearGradient>
    <linearGradient id="c500_petrol" x1="24" y1="20" x2="104" y2="106" gradientUnits="userSpaceOnUse">
      <stop offset="0%" stop-color="#1E87A5"/>
      <stop offset="55%" stop-color="#0E4D64"/>
      <stop offset="100%" stop-color="#072736"/>
    </linearGradient>
    <linearGradient id="c500_petrol_side" x1="10" y1="40" x2="60" y2="100" gradientUnits="userSpaceOnUse">
      <stop offset="0%" stop-color="#156B85"/>
      <stop offset="100%" stop-color="#06212E"/>
    </linearGradient>
  </defs>
  <ellipse cx="64" cy="116" rx="46" ry="6" fill="#071821" fill-opacity="0.24"/>
  <!-- Left & Right Vault Coins fanned behind -->
  <circle cx="31" cy="70" r="27" fill="url(#c500_gold)"/>
  <circle cx="31" cy="70" r="22" fill="url(#c500_petrol_side)"/>
  <circle cx="31" cy="70" r="16.5" stroke="#FFE9A8" stroke-opacity="0.38" stroke-width="1.5"/>
  <circle cx="97" cy="70" r="27" fill="url(#c500_gold)"/>
  <circle cx="97" cy="70" r="22" fill="url(#c500_petrol_side)"/>
  <circle cx="97" cy="70" r="16.5" stroke="#FFE9A8" stroke-opacity="0.38" stroke-width="1.5"/>
  <!-- Center Elevated Hero Collector Medallion -->
  <circle cx="64" cy="64" r="44" fill="#07202D" fill-opacity="0.22"/>
  <circle cx="64" cy="60" r="43" fill="url(#c500_gold)"/>
  <circle cx="64" cy="60" r="37" fill="url(#c500_petrol)"/>
  <circle cx="64" cy="60" r="31" stroke="#FFE9A8" stroke-opacity="0.55" stroke-width="1.8" stroke-dasharray="5 3"/>
  <!-- Ornate Literary Compass Star + Open Book -->
  <path d="M64 33L70.5 49.5L87 56L70.5 62.5L64 79L57.5 62.5L41 56L57.5 49.5L64 33Z" fill="url(#c500_gold)"/>
  <circle cx="64" cy="56" r="5" fill="#0E4D64"/>
  <path d="M44 76C50 72 57 72 64 77C71 72 78 72 84 76V82.5C78 78.5 71 78.5 64 83.5C57 78.5 50 78.5 44 82.5V76Z" fill="url(#c500_gold)"/>
  <!-- Floating golden stars -->
  <path d="M22 21L24.5 27.5L31 30L24.5 32.5L22 39L19.5 32.5L13 30L19.5 27.5L22 21Z" fill="#F2B840"/>
  <path d="M106 18L108.5 24.5L115 27L108.5 29.5L106 36L103.5 29.5L97 27L103.5 24.5L106 18Z" fill="#F2B840"/>
</svg>""",

    # 5. 1000 Codex Coin — Legendary (+40%): Imperial Signal Coral & 24K Gold Crowned Codex Treasure
    "coin_1000": """<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 128 128" fill="none">
  <defs>
    <linearGradient id="c1k_gold" x1="14" y1="8" x2="114" y2="116" gradientUnits="userSpaceOnUse">
      <stop offset="0%" stop-color="#FFF2B8"/>
      <stop offset="38%" stop-color="#F4B93B"/>
      <stop offset="76%" stop-color="#CC7B14"/>
      <stop offset="100%" stop-color="#874506"/>
    </linearGradient>
    <linearGradient id="c1k_coral" x1="26" y1="28" x2="102" y2="106" gradientUnits="userSpaceOnUse">
      <stop offset="0%" stop-color="#FB923C"/>
      <stop offset="50%" stop-color="#F97316"/>
      <stop offset="100%" stop-color="#C2410C"/>
    </linearGradient>
    <radialGradient id="c1k_glow" cx="50%" cy="56%" r="50%">
      <stop offset="0%" stop-color="#F97316" stop-opacity="0.34"/>
      <stop offset="100%" stop-color="#EA580C" stop-opacity="0"/>
    </radialGradient>
  </defs>
  <circle cx="64" cy="70" r="56" fill="url(#c1k_glow)"/>
  <ellipse cx="64" cy="119" rx="44" ry="5.5" fill="#1A0B07" fill-opacity="0.25"/>
  <!-- Sculpted golden laurel/folio wings behind -->
  <path d="M13 69C16 51 29 41 44 43L37 89C23 87 15 79 13 69Z" fill="url(#c1k_gold)" stroke="#9C560A" stroke-width="1.5"/>
  <path d="M115 69C112 51 99 41 84 43L91 89C105 87 113 79 115 69Z" fill="url(#c1k_gold)" stroke="#9C560A" stroke-width="1.5"/>
  <!-- Imperial Crown atop the seal -->
  <path d="M38 33L44 14L56 24L64 9L72 24L84 14L90 33H38Z" fill="url(#c1k_gold)" stroke="#9C560A" stroke-width="1.5" stroke-linejoin="round"/>
  <circle cx="64" cy="9" r="3.5" fill="#F97316"/>
  <circle cx="44" cy="14" r="3" fill="#F97316"/>
  <circle cx="84" cy="14" r="3" fill="#F97316"/>
  <!-- Outer filigree medal -->
  <circle cx="64" cy="71" r="42" fill="url(#c1k_gold)"/>
  <circle cx="64" cy="71" r="36" fill="url(#c1k_coral)"/>
  <circle cx="64" cy="71" r="30.5" stroke="#FFF3CC" stroke-opacity="0.6" stroke-width="2" stroke-dasharray="5 3"/>
  <!-- Grand Faceted Ruby-Gold Quill & Book Crest -->
  <path d="M64 44L80 65L71 80H57L48 65L64 44Z" fill="url(#c1k_gold)"/>
  <path d="M64 44L71 65L64 80L57 65L64 44Z" fill="#FFF8E2" fill-opacity="0.48"/>
  <circle cx="64" cy="66" r="4.5" fill="#9A3412"/>
  <path d="M42 85C49 80 57 80 64 86C71 80 79 80 86 85V92C79 87 71 87 64 93C57 87 49 87 42 92V85Z" fill="url(#c1k_gold)"/>
  <!-- Celestial Sparkles -->
  <path d="M18 26L21 33L28 36L21 39L18 46L15 39L8 36L15 33L18 26Z" fill="#F4B93B"/>
  <path d="M110 24L113 31L120 34L113 37L110 44L107 37L100 34L107 31L110 24Z" fill="#F4B93B"/>
</svg>""",

    # 6. Codex Premium — Sovereign Literary Quill Crown (Built to pop on Dark Obsidian & Light Cards)
    "codex_premium": """<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 128 128" fill="none">
  <defs>
    <linearGradient id="cp_bg" x1="16" y1="12" x2="112" y2="116" gradientUnits="userSpaceOnUse">
      <stop offset="0%" stop-color="#1E2232"/>
      <stop offset="100%" stop-color="#0E1017"/>
    </linearGradient>
    <linearGradient id="cp_gold" x1="24" y1="20" x2="104" y2="104" gradientUnits="userSpaceOnUse">
      <stop offset="0%" stop-color="#FAF7F2"/>
      <stop offset="45%" stop-color="#FBBF24"/>
      <stop offset="100%" stop-color="#EA580C"/>
    </linearGradient>
    <linearGradient id="cp_coral" x1="50" y1="48" x2="78" y2="88" gradientUnits="userSpaceOnUse">
      <stop offset="0%" stop-color="#FB923C"/>
      <stop offset="55%" stop-color="#F97316"/>
      <stop offset="100%" stop-color="#C2410C"/>
    </linearGradient>
  </defs>
  <!-- Rounded Squircle Crest Shield -->
  <rect x="12" y="12" width="104" height="104" rx="28" fill="url(#cp_bg)"/>
  <rect x="14" y="14" width="100" height="100" rx="26" stroke="url(#cp_gold)" stroke-width="3.5"/>
  <!-- Sovereign 3-Peak Literary Crown with Center Fountain-Nib Spire -->
  <path d="M29 84L24 44L47 60L64 26L81 60L104 44L99 84H29Z" fill="url(#cp_gold)"/>
  <!-- Center Nib Slit & Coral Gemstone -->
  <path d="M64 26V56" stroke="#151820" stroke-width="3" stroke-linecap="round"/>
  <path d="M64 56L74 68L64 80L54 68L64 56Z" fill="url(#cp_coral)"/>
  <path d="M64 56L69 68L64 80L59 68L64 56Z" fill="#FFD1B8" fill-opacity="0.38"/>
  <!-- Base Velvet Band -->
  <rect x="29" y="88" width="70" height="11" rx="5.5" fill="url(#cp_coral)"/>
  <rect x="35" y="91.5" width="58" height="3.5" rx="1.75" fill="#FFF2CC" fill-opacity="0.5"/>
  <!-- Crown Tip Pearls -->
  <circle cx="24" cy="41" r="4" fill="#FFF4CC"/>
  <circle cx="104" cy="41" r="4" fill="#FFF4CC"/>
  <circle cx="64" cy="24" r="4.5" fill="#FFF4CC"/>
</svg>""",
}


def main():
    thumbs = []
    for name, svg in SVGS.items():
        svg_path = WEB_DIR / f"{name}.svg"
        svg_path.write_text(svg.strip() + "\n", encoding="utf-8")

        png_bytes = resvg_py.svg_to_bytes(svg_string=svg, width=512, height=512)
        png_path = APP_DIR / f"{name}.png"
        png_path.write_bytes(png_bytes)
        print(f"[OK] {name:16s} -> SVG ({len(svg)} B) + PNG 512x512 ({len(png_bytes)} B)")
        thumbs.append((name, Image.open(png_path).convert("RGBA")))

    # Build a crisp 3x2 visual QA sheet on both Light & Dark swatches!
    sheet = Image.new("RGB", (1140, 820), (242, 242, 238))
    draw = ImageDraw.Draw(sheet)
    for idx, (name, im) in enumerate(thumbs):
        col, row = idx % 3, idx // 3
        x0, y0 = 30 + col * 365, 30 + row * 385
        bg = (20, 23, 29) if name == "codex_premium" else (255, 255, 255)
        draw.rounded_rectangle([x0, y0, x0 + 340, y0 + 360], radius=24, fill=bg, outline=(210, 210, 204), width=2)
        resized = im.resize((256, 256), Image.Resampling.LANCZOS)
        sheet.paste(resized, (x0 + 42, y0 + 32), resized)
        label_color = (245, 245, 240) if name == "codex_premium" else (24, 27, 34)
        draw.text((x0 + 110, y0 + 312), name, fill=label_color)
    sheet.save(PREVIEW_PATH, format="PNG")
    print(f"Saved preview sheet: {PREVIEW_PATH}")


if __name__ == "__main__":
    main()
