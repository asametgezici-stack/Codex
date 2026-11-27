import os
from PIL import Image

logo_path = r"assets\images\logo1.png"
if not os.path.exists(logo_path):
    print("Logo not found at", logo_path)
    exit(1)

img = Image.open(logo_path).convert("RGBA")

targets = [
    (r"web\favicon.png", (64, 64)),
    (r"web\icons\Icon-192.png", (192, 192)),
    (r"web\icons\Icon-512.png", (512, 512)),
    (r"web\icons\Icon-maskable-192.png", (192, 192)),
    (r"web\icons\Icon-maskable-512.png", (512, 512)),
    (r"build\web\favicon.png", (64, 64)),
    (r"build\web\icons\Icon-192.png", (192, 192)),
    (r"build\web\icons\Icon-512.png", (512, 512)),
    (r"build\web\icons\Icon-maskable-192.png", (192, 192)),
    (r"build\web\icons\Icon-maskable-512.png", (512, 512)),
]

for target_path, size in targets:
    os.makedirs(os.path.dirname(target_path), exist_ok=True)
    resized = img.resize(size, Image.Resampling.LANCZOS)
    resized.save(target_path, "PNG")
    print(f"Saved {target_path} ({size[0]}x{size[1]})")

print("All icons successfully generated from Codex logo!")
