# -*- coding: utf-8 -*-
"""Generate unified App Store Connect metadata (all 39 official App Store locales) for Codex 4.0.0."""
import concurrent.futures
import html
import json
import re
import time
import urllib.parse
import urllib.request
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
PLAY_META_PATH = ROOT / "store_metadata" / "play_store_metadata.json"
OUT_PATH = ROOT / "store_metadata" / "app_store_metadata.json"

# Exact mapping: all 39 official App Store Connect locales -> Play Store locale + Google Translate code
ASC_TO_PLAY = {
    "en-US": ("en-US", "en"),
    "en-GB": ("en-GB", "en"),
    "en-AU": ("en-AU", "en"),
    "en-CA": ("en-CA", "en"),
    "tr": ("tr-TR", "tr"),
    "ar-SA": ("ar", "ar"),
    "ca": ("ca", "ca"),
    "cs": ("cs-CZ", "cs"),
    "da": ("da-DK", "da"),
    "de-DE": ("de-DE", "de"),
    "el": ("el-GR", "el"),
    "es-ES": ("es-ES", "es"),
    "es-MX": ("es-419", "es"),
    "fi": ("fi-FI", "fi"),
    "fr-CA": ("fr-CA", "fr"),
    "fr-FR": ("fr-FR", "fr"),
    "he": ("iw-IL", "iw"),
    "hi": ("hi-IN", "hi"),
    "hr": ("hr", "hr"),
    "hu": ("hu-HU", "hu"),
    "id": ("id", "id"),
    "it": ("it-IT", "it"),
    "ja": ("ja-JP", "ja"),
    "ko": ("ko-KR", "ko"),
    "ms": ("ms", "ms"),
    "nl-NL": ("nl-NL", "nl"),
    "no": ("no-NO", "no"),
    "pl": ("pl-PL", "pl"),
    "pt-BR": ("pt-BR", "pt"),
    "pt-PT": ("pt-PT", "pt"),
    "ro": ("ro", "ro"),
    "ru": ("ru-RU", "ru"),
    "sk": ("sk", "sk"),
    "sv": ("sv-SE", "sv"),
    "th": ("th", "th"),
    "uk": ("uk", "uk"),
    "vi": ("vi", "vi"),
    "zh-Hans": ("zh-CN", "zh-CN"),
    "zh-Hant": ("zh-TW", "zh-TW"),
}

# Handcrafted clean subtitles (<= 30 chars, Apple policy safe)
SUBTITLES = {
    "en-US": "Novels, Audio & Interactive",
    "en-GB": "Novels, Audio & Interactive",
    "en-AU": "Novels, Audio & Interactive",
    "en-CA": "Novels, Audio & Interactive",
    "tr": "Roman, Sesli & İnteraktif",
    "ar-SA": "روايات وقصص صوتية وتفاعلية",
    "ca": "Novel·les, Àudio i Ficcions",
    "cs": "Romány, Audio a Interaktivní",
    "da": "Romaner, Lyd & Interaktiv",
    "de-DE": "Romane, Audio & Interaktiv",
    "el": "Μυθιστορήματα, Ήχος & Ιστορίες",
    "es-ES": "Novelas, Audio e Interactivo",
    "es-MX": "Novelas, Audio e Interactivo",
    "fi": "Romaanit, Ääni & Interaktiivi",
    "fr-CA": "Romans, Audio & Interactif",
    "fr-FR": "Romans, Audio & Interactif",
    "he": "רומנים, שמע וסיפורים",
    "hi": "उपन्यास, ऑडियो और कहानियाँ",
    "hr": "Romani, Audio i Interaktivno",
    "hu": "Regények, Hang & Interaktív",
    "id": "Novel, Audio & Interaktif",
    "it": "Romanzi, Audio e Interattivi",
    "ja": "小説・音声・選択式ストーリー",
    "ko": "소설, 오디오 & 인터랙티브",
    "ms": "Novel, Audio & Interaktif",
    "nl-NL": "Romans, Audio & Interactief",
    "no": "Romaner, Lyd & Interaktiv",
    "pl": "Powieści, Audio i Interaktywne",
    "pt-BR": "Romances, Áudio e Interativos",
    "pt-PT": "Romances, Áudio e Interativos",
    "ro": "Romane, Audio și Interactiv",
    "ru": "Романы, аудио и интерактив",
    "sk": "Romány, Audio a Interaktívne",
    "sv": "Romaner, Ljud & Interaktivt",
    "th": "นิยาย เสียง และเรื่องโต้ตอบ",
    "uk": "Романи, аудіо та інтерактив",
    "vi": "Tiểu thuyết, Audio & Tương tác",
    "zh-Hans": "小说、有声与互动故事",
    "zh-Hant": "小說、有聲與互動故事",
}

KEYWORDS_EN = "novels,stories,audiobooks,interactive,fiction,books,reading,writing,fantasy,romance,ebook,bookclub"
KEYWORDS_TR = "roman,hikaye,sesli kitap,interaktif,kitap,okuma,yazma,fantastik,romantik,edebiyat,şiir,kulüp"

PROMO_EN = "Codex 4.0 is here! Studio-grade Audio Studio, redesigned Book Clubs, unified inline comments, Story World & 60-language sync with codexstories.com."
PROMO_TR = "Codex 4.0 yayında! Stüdyo kalitesinde Ses Stüdyosu, yenilenen Kitap Kulüpleri, birleşik satır içi yorumlar ve codexstories.com ile 60 dilde senkron."

WHATS_NEW_EN = """Welcome to Codex 4.0 — our biggest update yet!

NEW DESIGN & READING EXPERIENCE
• Fresh editorial design across Home, Library, Reading History, Writer Studio, and Settings.
• Unified Inline Paragraph Comments: highlight any passage while reading to quote it directly in the redesigned comment sheet, like, reply in threads, and report content effortlessly.
• Clean Unicode PDF export and smoother chapter reading across all 60 languages.

STUDIO-QUALITY AUDIO STUDIO & VOICE NOTES
• Record narrated chapters or Author Voice Notes with a 3-2-1 countdown, live sound-reactive waveform, studio voice enhancement, and background noise reduction.
• Upload your own audio files directly and enjoy the redesigned synchronized audio story player.

REDESIGNED BOOK CLUBS & MODERN CHAT
• Book Clubs now feature live reading sprints, polls, spoiler tags (||spoiler||), announcements, and password-protected private rooms.
• Modernized Direct Messaging with real-waveform voice notes, emoji reactions, swipe replies, and instant story teaser sharing.

WRITER STUDIO, STORY WORLD & COMMUNITY GROWTH
• Simplified Interactive Branching Stories studio with choice previews and reader path analytics.
• Expanded Story World with relationship maps, character quizzes, spoiler shields, and Lore Pass bonus content.
• Upgraded Quote Studio (4:5 & 1:1 shareable cards), audio & fan Cody's, Codex Wrapped, monthly leaderboards, collectible profile frames, and a 16-week reading streak heatmap.
• New categorized Help & Live Support Center built right into the app.

SECURITY, PRIVACY & STABILITY
• Strengthened security architecture with server-verified private club rooms, enhanced moderation, and stronger account protections.
• Upgraded 13-17 youth safety protections including private follower/following lists, mature content shields, and stricter messaging & club safeguards.
• Faster startup, smoother navigation, and major stability improvements across mobile and codexstories.com."""

WHATS_NEW_TR = """Codex 4.0 yayında — bugüne kadarki en büyük güncellememiz!

YENİ TASARIM VE OKUMA DENEYİMİ
• Ana Sayfa, Kütüphane, Okuma Geçmişi, Yazar Stüdyosu ve Ayarlar baştan sona yenilendi.
• Birleşik Satır İçi Yorumlar: okurken dilediğiniz metni seçerek zarif yorum ekranında alıntılı yorum yapın, beğenin, yanıtlayın ve anında bildirin.
• Gelişmiş Unicode PDF dışa aktarma ve 60 dilin tamamında eksiksiz yerelleştirme.

STÜDYO KALİTESİNDE SES STÜDYOSU VE SESLİ NOTLAR
• 3-2-1 geri sayım, sese duyarlı canlı dalga formu, stüdyo ses iyileştirme ve arka plan gürültü azaltma ile bölüm seslendirin veya Yazarın Sesli Notunu kaydedin.
• Dışarıdan kendi ses kayıtlarınızı yükleyin ve yenilenen senkron sesli hikaye oynatıcısıyla kesintisiz dinleyin.

YENİLENEN KİTAP KULÜPLERİ VE MODERN SOHBET
• Kitap Kulüplerine canlı okuma sprintleri, anketler, ||spoiler|| gizleme etiketleri, duyurular ve şifreli özel odalar eklendi.
• Canlı dalga formlu sesli notlar, emoji tepkileri, kaydırarak yanıtlama ve hikaye fragmanı paylaşımıyla modern sohbet deneyimi.

YAZAR STÜDYOSU, HİKAYE DÜNYASI VE BÜYÜME MERKEZİ
• Sadeleştirilmiş İnteraktif Hikaye stüdyosu, seçim önizlemesi ve okur tercih analizleri.
• İlişki haritaları, karakter testleri, spoiler kalkanı ve Lore Pass ile genişletilen Hikaye Dünyası.
• Gelişmiş Alıntı Stüdyosu (4:5 ve 1:1 kartlar), sesli ve hayran Cody's paylaşımları, Codex Wrapped, aylık liderlik tabloları, koleksiyonluk profil çerçeveleri ve 16 haftalık okuma serisi ısı haritası.
• Uygulama içi kategorize edilmiş Yardım ve Canlı Destek Merkezi.

GÜVENLİK, GİZLİLİK VE KARARLILIK
• Sunucu doğrulamalı özel kulüp odaları, gelişmiş moderasyon ve güçlendirilmiş hesap güvenliği.
• 13-17 yaş genç kullanıcılar için gizli takipçi/takip listeleri, yetişkin içerik kalkanı ve sıkı mesajlaşma & kulüp korumaları.
• Daha hızlı açılış, akıcı geçişler ve mobil ile codexstories.com genelinde kapsamlı kararlılık iyileştirmeleri."""

SUB_DESC_EN = "Ad-free reading, monthly Coins & Premium badge."
SUB_DESC_TR = "Reklamsız okuma, aylık Coin & Premium rozet."


BRAND_TOKENS = [
    ("Codex Premium", "ZXCDXPRM"),
    ("Codex Wrapped", "ZXCDXWRP"),
    ("Codex Coins", "ZXCDXCNS"),
    ("Codex Coin", "ZXCDXCN"),
    ("Cody's", "ZXCDYS"),
    ("Lore Pass", "ZXLOREP"),
    ("Codex", "ZXCDX"),
]


def protect_brands(text: str) -> str:
    for src, tok in BRAND_TOKENS:
        text = text.replace(src, tok)
    return text


def restore_brands(text: str) -> str:
    for src, tok in BRAND_TOKENS:
        text = re.sub(re.escape(tok), src, text, flags=re.I)
    return text


def gtx_translate(tl: str, text: str) -> str:
    protected = protect_brands(text)
    url = (
        "https://translate.googleapis.com/translate_a/single?client=gtx&sl=en&tl="
        + urllib.parse.quote(tl)
        + "&dt=t&q="
        + urllib.parse.quote(protected)
    )
    last_err = None
    for attempt in range(4):
        try:
            req = urllib.request.Request(url, headers={"User-Agent": "Mozilla/5.0"})
            with urllib.request.urlopen(req, timeout=25) as resp:
                data = json.loads(resp.read().decode("utf-8"))
            out = "".join(part[0] for part in data[0] if part and isinstance(part[0], str))
            return restore_brands(html.unescape(out)).strip()
        except Exception as e:
            last_err = e
            time.sleep(0.7 * (2 ** attempt))
    raise last_err


def clamp_keywords(raw: str, limit: int = 100) -> str:
    raw = html.unescape(raw).replace("،", ",").replace("、", ",").replace(";", ",")
    parts = [re.sub(r"\s+", " ", p).strip().lower() for p in raw.split(",") if p.strip()]
    seen = set()
    kept = []
    cur = 0
    for p in parts:
        if p in seen or len(p) > 30:
            continue
        add_len = len(p) + (1 if kept else 0)
        if cur + add_len > limit:
            continue
        seen.add(p)
        kept.append(p)
        cur += add_len
    return ",".join(kept)[:limit]


def clamp_text(s: str, limit: int) -> str:
    s = html.unescape(s).replace("& amp;", "&").replace("&amp;", "&")
    s = re.sub(r"\s+", " ", s).strip()
    if len(s) <= limit:
        return s
    cut = s[:limit]
    if " " in cut and len(cut.rsplit(" ", 1)[0]) >= limit // 2:
        cut = cut.rsplit(" ", 1)[0].rstrip(",.;:- ")
    return cut[:limit]


def translate_whats_new(tl: str) -> str:
    paras = WHATS_NEW_EN.split("\n\n")
    mid = len(paras) // 2
    p1 = gtx_translate(tl, "\n\n".join(paras[:mid]))
    p2 = gtx_translate(tl, "\n\n".join(paras[mid:]))
    wn = html.unescape(p1 + "\n\n" + p2).replace("&amp;", "&").strip()
    wn = re.sub(r"codexstories\s*\.\s*com", "codexstories.com", wn, flags=re.I)
    return wn[:3950]


def translate_group(tl: str):
    if tl == "en":
        return {
            "keywords": KEYWORDS_EN,
            "promotionalText": PROMO_EN,
            "whatsNew": WHATS_NEW_EN,
            "iapDescTemplate": "Get {AMOUNT} Codex Coins for chapters & tips",
            "subDesc": SUB_DESC_EN,
        }
    if tl == "tr":
        return {
            "keywords": KEYWORDS_TR,
            "promotionalText": PROMO_TR,
            "whatsNew": WHATS_NEW_TR,
            "iapDescTemplate": "{AMOUNT} Codex Coin ile yazarları destekle",
            "subDesc": SUB_DESC_TR,
        }
    kw = clamp_keywords(gtx_translate(tl, KEYWORDS_EN), 100)
    promo = clamp_text(gtx_translate(tl, PROMO_EN), 170)
    promo = re.sub(r"codexstories\s*\.\s*com", "codexstories.com", promo, flags=re.I)
    wn = translate_whats_new(tl)
    iap_raw = gtx_translate(tl, "Get 77777 ZXBRAND for chapters & tips")
    iap_raw = html.unescape(iap_raw).replace("&amp;", "&")
    iap_raw = re.sub(r"ZXBRAND", "Codex Coin", iap_raw, flags=re.I)
    iap_raw = iap_raw.replace("77,777", "{AMOUNT}").replace("77.777", "{AMOUNT}").replace("77 777", "{AMOUNT}").replace("77777", "{AMOUNT}")
    if "{AMOUNT}" not in iap_raw:
        iap_raw = "{AMOUNT} Codex Coin"
    if len(iap_raw.replace("{AMOUNT}", "1000")) > 45:
        iap_raw = clamp_text(iap_raw.replace("{AMOUNT}", "1000"), 45).replace("1000", "{AMOUNT}")
    if "{AMOUNT}" not in iap_raw:
        iap_raw = "{AMOUNT} Codex Coin"
    sub_d = clamp_text(gtx_translate(tl, SUB_DESC_EN), 55)
    return {
        "keywords": kw,
        "promotionalText": promo,
        "whatsNew": wn,
        "iapDescTemplate": iap_raw,
        "subDesc": sub_d,
    }


def main():
    play_meta = json.loads(PLAY_META_PATH.read_text(encoding="utf-8"))["listings"]
    unique_tls = sorted(set(v[1] for v in ASC_TO_PLAY.values()))
    print(f"Translating {len(unique_tls)} language groups for {len(ASC_TO_PLAY)} official App Store locales...")
    cache = {}
    with concurrent.futures.ThreadPoolExecutor(max_workers=6) as ex:
        futs = {ex.submit(translate_group, tl): tl for tl in unique_tls}
        for fut in concurrent.futures.as_completed(futs):
            cache[futs[fut]] = fut.result()

    out = {}
    for asc_loc, (play_loc, tl) in ASC_TO_PLAY.items():
        p = play_meta[play_loc]
        tr = cache[tl]
        name = p["title"]
        sub = SUBTITLES[asc_loc]
        assert len(name) <= 30, f"Name too long {asc_loc}: {name!r} ({len(name)})"
        assert len(sub) <= 30, f"Subtitle too long {asc_loc}: {sub!r} ({len(sub)})"
        assert len(tr["keywords"]) <= 100, f"Keywords too long {asc_loc}"
        assert len(tr["promotionalText"]) <= 170, f"Promo too long {asc_loc}"
        assert len(p["fullDescription"]) <= 4000, f"Desc too long {asc_loc}"
        assert len(tr["whatsNew"]) <= 4000, f"WhatsNew too long {asc_loc}"
        assert len(tr["iapDescTemplate"].replace("{AMOUNT}", "1000")) <= 45, f"IAP desc too long {asc_loc}"
        assert len(tr["subDesc"]) <= 55, f"Sub desc too long {asc_loc}"

        out[asc_loc] = {
            "name": name,
            "subtitle": sub,
            "privacyPolicyUrl": "https://codexstories.com/privacy",
            "supportUrl": "https://codexstories.com/help",
            "marketingUrl": "https://codexstories.com",
            "keywords": tr["keywords"],
            "promotionalText": tr["promotionalText"],
            "description": p["fullDescription"],
            "whatsNew": tr["whatsNew"],
            "iapDescTemplate": tr["iapDescTemplate"],
            "subDesc": tr["subDesc"],
        }

    OUT_PATH.write_text(json.dumps(out, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    print(f"Saved {len(out)} App Store locales to {OUT_PATH}")
    print(
        f"Max bounds: name={max(len(v['name']) for v in out.values())}/30 | "
        f"sub={max(len(v['subtitle']) for v in out.values())}/30 | "
        f"kw={max(len(v['keywords']) for v in out.values())}/100 | "
        f"promo={max(len(v['promotionalText']) for v in out.values())}/170 | "
        f"desc={max(len(v['description']) for v in out.values())}/4000 | "
        f"whatsNew={max(len(v['whatsNew']) for v in out.values())}/4000 | "
        f"iapDesc={max(len(v['iapDescTemplate'].replace('{AMOUNT}','1000')) for v in out.values())}/45 | "
        f"subDesc={max(len(v['subDesc']) for v in out.values())}/55"
    )


if __name__ == "__main__":
    main()
