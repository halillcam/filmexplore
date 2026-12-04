"""Play Store öne çıkan grafiği (1024x500, saydamlıksız PNG), 7 dilde.

Kullanım: python feature_graphic.py <ham_görüntü_klasörü> <proje_kökü>
Ham görüntüler capture.sh çıktısıdır: <dil>_1_home.png, <dil>_2_detail.png
"""
import os
import sys

from PIL import Image, ImageDraw, ImageFilter, ImageFont

SHOTS, ROOT = sys.argv[1], sys.argv[2]
OUT = os.path.join(ROOT, "store", "feature_graphic")
WORDMARK = os.path.join(ROOT, "assets", "filmexplore_logo.png")

W, H = 1024, 500
BG = (9, 13, 23)
PRIMARY = (139, 92, 246)
SECONDARY = (34, 211, 238)
FONT_BOLD = "C:/Windows/Fonts/segoeuib.ttf"

TAGLINES = {
    "tr": "Filmleri keşfet, izleme planını yap",
    "en": "Discover movies, plan your movie night",
    "es": "Descubre películas y planifica qué ver",
    "de": "Filme entdecken, Filmabende planen",
    "fr": "Découvrez des films, planifiez vos séances",
    "ru": "Открывайте фильмы и планируйте просмотр",
    "it": "Scopri film e pianifica la visione",
}


def background():
    base = Image.new("RGB", (W, H), BG)
    glow = Image.new("RGB", (W, H), BG)
    d = ImageDraw.Draw(glow)
    d.ellipse((-260, -260, 420, 380), fill=(70, 40, 140))
    d.ellipse((560, 150, 1300, 760), fill=(10, 85, 105))
    glow = glow.filter(ImageFilter.GaussianBlur(120))
    return Image.blend(base, glow, 0.85)


def phone(path, width):
    shot = Image.open(path).convert("RGB")
    shot = shot.resize((width, int(shot.height * width / shot.width)), Image.LANCZOS)
    bezel, radius = 7, 28
    fw, fh = width + bezel * 2, shot.height + bezel * 2
    frame = Image.new("RGBA", (fw, fh), (0, 0, 0, 0))
    fd = ImageDraw.Draw(frame)
    fd.rounded_rectangle((0, 0, fw - 1, fh - 1), radius=radius + bezel, fill=(28, 33, 46, 255))
    fd.rounded_rectangle((1, 1, fw - 2, fh - 2), radius=radius + bezel - 1, outline=(80, 88, 110, 255), width=2)
    mask = Image.new("L", shot.size, 0)
    ImageDraw.Draw(mask).rounded_rectangle((0, 0, shot.width - 1, shot.height - 1), radius=radius, fill=255)
    frame.paste(shot, (bezel, bezel), mask)
    return frame


def place(canvas, device, x, y, angle):
    rotated = device.rotate(angle, resample=Image.BICUBIC, expand=True)
    shadow = Image.new("RGBA", canvas.size, (0, 0, 0, 0))
    alpha = rotated.getchannel("A").point(lambda a: 120 if a else 0)
    tint = Image.new("RGBA", rotated.size, PRIMARY + (0,))
    tint.putalpha(alpha)
    shadow.paste(tint, (x + 6, y + 14), tint)
    canvas.alpha_composite(shadow.filter(ImageFilter.GaussianBlur(22)))
    canvas.alpha_composite(rotated, (x, y))


def fit_font(draw, text, max_w, size):
    while size > 18:
        font = ImageFont.truetype(FONT_BOLD, size)
        if draw.textlength(text, font=font) <= max_w:
            return font
        size -= 1
    return ImageFont.truetype(FONT_BOLD, size)


def wrap2(draw, text, font, max_w):
    if draw.textlength(text, font=font) <= max_w:
        return [text]
    words = text.split()
    best = None
    for k in range(1, len(words)):
        a, b = " ".join(words[:k]), " ".join(words[k:])
        m = max(draw.textlength(a, font=font), draw.textlength(b, font=font))
        if best is None or m < best[0]:
            best = (m, [a, b])
    return best[1]


def build(lang):
    img = background().convert("RGBA")

    # Sağ: iki eğik telefon (alttan taşar)
    place(img, phone(os.path.join(SHOTS, f"{lang}_2_detail.png"), 190), 770, 92, -6)
    place(img, phone(os.path.join(SHOTS, f"{lang}_1_home.png"), 200), 585, 52, 5)

    # Sol: yazı logosu
    logo = Image.open(WORDMARK).convert("RGBA")
    logo = logo.crop(logo.getbbox())
    lw = 430
    logo = logo.resize((lw, int(logo.height * lw / logo.width)), Image.LANCZOS)
    img.alpha_composite(logo, (58, 112))

    # Degrade çizgi + slogan
    d = ImageDraw.Draw(img)
    y = 112 + logo.height + 34
    for x in range(110):
        t = x / 109
        c = tuple(int(PRIMARY[i] * (1 - t) + SECONDARY[i] * t) for i in range(3))
        d.line((70 + x, y, 70 + x, y + 5), fill=c)
    font = fit_font(d, TAGLINES[lang], 1000, 36)
    lines = wrap2(d, TAGLINES[lang], font, 470)
    if len(lines) > 1 and max(d.textlength(l, font=font) for l in lines) > 470:
        font = fit_font(d, max(lines, key=len), 470, 36)
    y += 26
    for line in lines:
        d.text((70, y), line, font=font, fill=(240, 240, 248))
        y += int(font.size * 1.3)

    os.makedirs(OUT, exist_ok=True)
    path = os.path.join(OUT, f"feature_graphic_{lang}.png")
    img.convert("RGB").save(path, optimize=True)
    return path


for code in TAGLINES:
    print(build(code))
