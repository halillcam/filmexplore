"""Ham uygulama görüntülerinden 1080x1920 Play Store görselleri üretir."""
import os, sys
from PIL import Image, ImageDraw, ImageFilter, ImageFont

SHOTS, OUT = sys.argv[1], sys.argv[2]
W, H = 1080, 1920
BG = (9, 13, 23)
PRIMARY = (139, 92, 246)
SECONDARY = (34, 211, 238)
MUTED = (165, 172, 190)
FONT_BLACK = "C:/Windows/Fonts/seguibl.ttf"
FONT_REG = "C:/Windows/Fonts/segoeui.ttf"
FONT_BOLD = "C:/Windows/Fonts/segoeuib.ttf"

CAPTIONS = {
    "tr": [
        ("1_home", "Binlerce filmi keşfet", "Trend, vizyondaki ve yakında çıkacak filmler tek yerde"),
        ("2_detail", "Her film hakkında her şey", "Fragman, oyuncular ve nerede izleneceği"),
        ("3_search", "Aradığın filmi saniyede bul", "Yazmaya başla, sonuçlar anında gelsin"),
        ("4_watchlist", "Kendi listeni oluştur", "Beğendiğin filmleri tek dokunuşla kaydet"),
        ("5_calendar", "İzleme planı yap", "Seçtiğin saatte hatırlatma bildirimi al"),
    ],
    "en": [
        ("1_home", "Discover thousands of movies", "Trending, now playing and upcoming in one place"),
        ("2_detail", "Everything about every movie", "Trailers, cast and where to watch"),
        ("3_search", "Find any movie in seconds", "Start typing and results appear instantly"),
        ("4_watchlist", "Build your own list", "Save movies you love with one tap"),
        ("5_calendar", "Plan your movie night", "Get a reminder at the time you choose"),
    ],
    "es": [
        ("1_home", "Descubre miles de películas", "Tendencias, en cartelera y próximos estrenos en un solo lugar"),
        ("2_detail", "Todo sobre cada película", "Tráilers, reparto y dónde verla"),
        ("3_search", "Encuentra cualquier película al instante", "Empieza a escribir y verás los resultados"),
        ("4_watchlist", "Crea tu propia lista", "Guarda las películas que te gustan con un toque"),
        ("5_calendar", "Planifica tu noche de cine", "Recibe un recordatorio a la hora que elijas"),
    ],
    "de": [
        ("1_home", "Tausende Filme entdecken", "Trends, aktuelle Kinofilme und Neuerscheinungen an einem Ort"),
        ("2_detail", "Alles über jeden Film", "Trailer, Besetzung und wo du ihn siehst"),
        ("3_search", "Jeden Film in Sekunden finden", "Einfach lostippen, die Ergebnisse kommen sofort"),
        ("4_watchlist", "Deine eigene Liste", "Lieblingsfilme mit einem Tippen speichern"),
        ("5_calendar", "Plane deinen Filmabend", "Werde zur gewählten Zeit erinnert"),
    ],
    "fr": [
        ("1_home", "Découvrez des milliers de films", "Tendances, à l'affiche et prochaines sorties au même endroit"),
        ("2_detail", "Tout sur chaque film", "Bandes-annonces, distribution et où le regarder"),
        ("3_search", "Trouvez un film en quelques secondes", "Commencez à taper, les résultats s'affichent aussitôt"),
        ("4_watchlist", "Créez votre propre liste", "Enregistrez vos films préférés en un geste"),
        ("5_calendar", "Planifiez votre soirée cinéma", "Recevez un rappel à l'heure de votre choix"),
    ],
    "ru": [
        ("1_home", "Тысячи фильмов в одном месте", "Популярное, сейчас в кино и скоро на экранах"),
        ("2_detail", "Всё о каждом фильме", "Трейлеры, актёры и где посмотреть"),
        ("3_search", "Найдите любой фильм за секунды", "Начните вводить — результаты появятся сразу"),
        ("4_watchlist", "Создайте свой список", "Сохраняйте любимые фильмы одним касанием"),
        ("5_calendar", "Планируйте киновечер", "Получайте напоминание в удобное время"),
    ],
    "it": [
        ("1_home", "Scopri migliaia di film", "Tendenze, film al cinema e prossime uscite in un unico posto"),
        ("2_detail", "Tutto su ogni film", "Trailer, cast e dove guardarlo"),
        ("3_search", "Trova qualsiasi film in pochi secondi", "Inizia a scrivere e i risultati arrivano subito"),
        ("4_watchlist", "Crea la tua lista", "Salva i film che ami con un tocco"),
        ("5_calendar", "Pianifica la serata film", "Ricevi un promemoria all'ora che scegli"),
    ],
}


def background():
    img = Image.new("RGB", (W, H), BG)
    glow = Image.new("RGB", (W, H), BG)
    d = ImageDraw.Draw(glow)
    d.ellipse((-350, -250, 650, 750), fill=(60, 36, 120))
    d.ellipse((560, 520, 1500, 1460), fill=(10, 80, 100))
    glow = glow.filter(ImageFilter.GaussianBlur(220))
    return Image.blend(img, glow, 0.9)


def wrap(draw, text, font, max_w):
    words, lines, line = text.split(), [], ""
    for w in words:
        test = f"{line} {w}".strip()
        if draw.textlength(test, font=font) <= max_w:
            line = test
        else:
            lines.append(line); line = w
    lines.append(line)
    if len(lines) == 2:  # iki satırı dengeli böl (tek kelimelik satır kalmasın)
        best = None
        for k in range(1, len(words)):
            a, b = " ".join(words[:k]), " ".join(words[k:])
            m = max(draw.textlength(a, font=font), draw.textlength(b, font=font))
            if m <= max_w and (best is None or m < best[0]):
                best = (m, [a, b])
        if best:
            lines = best[1]
    return lines


def gradient_bar(w, h):
    bar = Image.new("RGB", (w, h))
    for x in range(w):
        t = x / max(w - 1, 1)
        bar.paste(tuple(int(PRIMARY[i] * (1 - t) + SECONDARY[i] * t) for i in range(3)), (x, 0, x + 1, h))
    mask = Image.new("L", (w, h), 0)
    ImageDraw.Draw(mask).rounded_rectangle((0, 0, w - 1, h - 1), radius=h // 2, fill=255)
    return bar, mask


def phone(shot_path, width):
    shot = Image.open(shot_path).convert("RGB")
    scale = width / shot.width
    shot = shot.resize((width, int(shot.height * scale)), Image.LANCZOS)
    status_h = 46
    bezel, radius = 16, 64
    inner = Image.new("RGB", (width, shot.height + status_h), BG)
    inner.paste(shot, (0, status_h))
    d = ImageDraw.Draw(inner)
    f = ImageFont.truetype(FONT_BOLD, 24)
    d.text((44, 10), "9:41", font=f, fill=(235, 235, 240))
    # pil, sinyal
    bx = width - 84
    d.rounded_rectangle((bx, 16, bx + 40, 34), radius=5, outline=(235, 235, 240), width=2)
    d.rectangle((bx + 4, 20, bx + 30, 30), fill=(235, 235, 240))
    for k in range(4):
        h = 6 + k * 4
        d.rectangle((bx - 44 + k * 8, 34 - h, bx - 39 + k * 8, 34), fill=(235, 235, 240))
    d.ellipse((width // 2 - 11, 13, width // 2 + 11, 35), fill=(0, 0, 0))  # kamera deliği

    fw, fh = width + bezel * 2, inner.height + bezel * 2
    frame = Image.new("RGBA", (fw, fh), (0, 0, 0, 0))
    fd = ImageDraw.Draw(frame)
    fd.rounded_rectangle((0, 0, fw - 1, fh - 1), radius=radius + bezel, fill=(28, 33, 46, 255))
    fd.rounded_rectangle((2, 2, fw - 3, fh - 3), radius=radius + bezel - 2, outline=(70, 78, 98, 255), width=2)
    mask = Image.new("L", inner.size, 0)
    ImageDraw.Draw(mask).rounded_rectangle((0, 0, inner.width - 1, inner.height - 1), radius=radius, fill=255)
    frame.paste(inner, (bezel, bezel), mask)
    return frame


def compose(lang, key, title, subtitle):
    img = background().convert("RGBA")
    d = ImageDraw.Draw(img)

    bar, bmask = gradient_bar(120, 12)
    img.paste(bar, ((W - 120) // 2, 120), bmask)

    title_font = ImageFont.truetype(FONT_BLACK, 82)
    lines = wrap(d, title, title_font, W - 140)
    y = 168
    for line in lines:
        tw = d.textlength(line, font=title_font)
        d.text(((W - tw) / 2, y), line, font=title_font, fill=(255, 255, 255))
        y += 100
    sub_font = ImageFont.truetype(FONT_REG, 40)
    for line in wrap(d, subtitle, sub_font, W - 180):
        tw = d.textlength(line, font=sub_font)
        d.text(((W - tw) / 2, y + 24), line, font=sub_font, fill=MUTED)
        y += 54

    device = phone(os.path.join(SHOTS, f"{lang}_{key}.png"), 780)
    top = max(y + 70, 520)
    x = (W - device.width) // 2
    shadow = Image.new("RGBA", img.size, (0, 0, 0, 0))
    ImageDraw.Draw(shadow).rounded_rectangle(
        (x - 10, top + 30, x + device.width + 10, top + device.height + 40), radius=90,
        fill=(PRIMARY[0], PRIMARY[1], PRIMARY[2], 110))
    shadow = shadow.filter(ImageFilter.GaussianBlur(60))
    img = Image.alpha_composite(img, shadow)
    img.alpha_composite(device, (x, top)) if top + device.height <= H else img.paste(device, (x, top), device)

    os.makedirs(os.path.join(OUT, lang), exist_ok=True)
    path = os.path.join(OUT, lang, f"0{key}.png")
    img.convert("RGB").save(path, optimize=True)
    return path


for lang, items in CAPTIONS.items():
    for key, title, subtitle in items:
        print(compose(lang, key, title, subtitle))
