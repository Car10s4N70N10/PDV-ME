"""Gera os icones do PDV M.E (azul c.rsoftware) nos tamanhos Android."""
from PIL import Image, ImageDraw, ImageFont
import os

SIZES = {"mdpi": 48, "hdpi": 72, "xhdpi": 96, "xxhdpi": 144, "xxxhdpi": 192}
BASE = os.path.join(os.path.dirname(__file__), "..", "app", "src", "main", "res")

for density, size in SIZES.items():
    folder = os.path.join(BASE, f"mipmap-{density}")
    os.makedirs(folder, exist_ok=True)
    img = Image.new("RGB", (size, size), (11, 79, 214))
    draw = ImageDraw.Draw(img)
    draw.rounded_rectangle(
        [size * 0.06, size * 0.06, size * 0.94, size * 0.94],
        radius=size * 0.18, fill=(8, 58, 158))
    try:
        font = ImageFont.truetype(
            "/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf", int(size * 0.30))
    except Exception:
        font = ImageFont.load_default()
    draw.text((size / 2, size / 2), "PDV", font=font, fill="white", anchor="mm")
    img.save(os.path.join(folder, "ic_launcher.png"))
print("icones gerados")
