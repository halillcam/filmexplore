"""Ekran görüntüleri için örnek SharedPreferences (web: localStorage) verisi üretir."""
import json, sys, urllib.request, urllib.parse, datetime, os

env_path, out_dir = sys.argv[1], sys.argv[2]
KEY = json.load(open(env_path))["TMDB_API_KEY"]
LANGS = {"tr": "tr-TR", "en": "en-US"}
WATCHLIST = [693134, 157336, 872585, 155, 27205, 569094, 545611, 324857, 496243]
WATCHED = [157336]


def get(path, **q):
    q.update(api_key=KEY)
    url = f"https://api.themoviedb.org/3{path}?{urllib.parse.urlencode(q)}"
    return json.load(urllib.request.urlopen(url, timeout=20))


def to_movie(j):
    return {
        "id": j["id"], "title": j.get("title") or "", "poster_path": j.get("poster_path"),
        "backdrop_path": j.get("backdrop_path"), "overview": j.get("overview") or "",
        "release_date": j.get("release_date") or None, "vote_average": j.get("vote_average") or 0,
        "genre_ids": j.get("genre_ids") or [g["id"] for g in j.get("genres", [])],
    }


now = datetime.datetime.now().replace(second=0, microsecond=0)
for code, tmdb_lang in LANGS.items():
    watch = [to_movie(get(f"/movie/{mid}", language=tmdb_lang)) for mid in WATCHLIST]
    upcoming = get("/movie/upcoming", language=tmdb_lang, region="TR" if code == "tr" else "US")["results"]
    upcoming = [m for m in upcoming if m.get("poster_path")][:3]
    times = [now + datetime.timedelta(days=1, hours=21 - now.hour),
             now + datetime.timedelta(days=3, hours=20 - now.hour, minutes=30 - now.minute),
             now + datetime.timedelta(days=6, hours=21 - now.hour, minutes=15 - now.minute)]
    schedule = [{"movie": to_movie(m), "scheduled_at": t.isoformat(), "watched": False,
                 "reminder_title": "", "reminder_body": ""} for m, t in zip(upcoming, times)]
    for mid in WATCHED:
        schedule.append({"movie": to_movie(get(f"/movie/{mid}", language=tmdb_lang)),
                         "scheduled_at": (now - datetime.timedelta(days=2)).replace(hour=21, minute=0).isoformat(),
                         "watched": True, "reminder_title": "", "reminder_body": ""})
    prefs = {
        "selected_language": code, "language_selected": True, "has_seen_onboarding": True,
        "categories_selected": True, "selected_categories": ["28", "878", "12", "53"],
        "notifications_enabled": True, "theme_mode": "dark",
        "watchlist_v1": json.dumps(watch, ensure_ascii=False),
        "schedule_items_v2": json.dumps(schedule, ensure_ascii=False),
    }
    # shared_preferences_web: anahtar 'flutter.' önekli, değer JSON kodlu.
    storage = {f"flutter.{k}": json.dumps(v, ensure_ascii=False) for k, v in prefs.items()}
    json.dump(storage, open(os.path.join(out_dir, f"seed_{code}.json"), "w", encoding="utf-8"),
              ensure_ascii=False)
    print(code, [m["title"] for m in watch][:3], [s["movie"]["title"] for s in schedule])
