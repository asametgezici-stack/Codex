# -*- coding: utf-8 -*-
"""Generate Google Play Store metadata for ALL 83 official Play Store locales (Codex 4.0)."""
import concurrent.futures
import html
import json
import re
import time
import urllib.parse
import urllib.request
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
OUT_PATH = ROOT / "store_metadata" / "play_store_metadata.json"
NOTES_TXT_PATH = ROOT / "play_store_release_notes" / "whats_new_all_83_languages.txt"
OUT_PATH.parent.mkdir(parents=True, exist_ok=True)
NOTES_TXT_PATH.parent.mkdir(parents=True, exist_ok=True)

# Handcrafted literary titles for ALL 83 official Google Play Store locales (<= 30 chars)
TITLES = {
    "en-US": "Codex - Read & Write",
    "en-GB": "Codex - Read & Write",
    "en-AU": "Codex - Read & Write",
    "en-CA": "Codex - Read & Write",
    "en-IN": "Codex - Read & Write",
    "en-SG": "Codex - Read & Write",
    "en-ZA": "Codex - Read & Write",
    "tr-TR": "Codex - Oku & Yaz",
    "de-DE": "Codex - Lesen & Schreiben",
    "fr-FR": "Codex - Lire & Écrire",
    "fr-CA": "Codex - Lire & Écrire",
    "es-ES": "Codex - Leer y Escribir",
    "es-419": "Codex - Leer y Escribir",
    "es-US": "Codex - Leer y Escribir",
    "it-IT": "Codex - Leggi e Scrivi",
    "pt-BR": "Codex - Ler e Escrever",
    "pt-PT": "Codex - Ler e Escrever",
    "nl-NL": "Codex - Lezen & Schrijven",
    "ru-RU": "Codex - Читай и пиши",
    "uk": "Codex - Читай та пиши",
    "pl-PL": "Codex - Czytaj i pisz",
    "cs-CZ": "Codex - Čti a piš",
    "sk": "Codex - Čítaj a píš",
    "ro": "Codex - Citește și scrie",
    "hu-HU": "Codex - Olvass és írj",
    "bg": "Codex - Чети и пиши",
    "hr": "Codex - Čitaj i piši",
    "sr": "Codex - Читај и пиши",
    "sl": "Codex - Beri in piši",
    "el-GR": "Codex - Διάβασε & Γράψε",
    "sq": "Codex - Lexo & Shkruaj",
    "sv-SE": "Codex - Läs & Skriv",
    "no-NO": "Codex - Les & Skriv",
    "da-DK": "Codex - Læs & Skriv",
    "fi-FI": "Codex - Lue & Kirjoita",
    "et": "Codex - Loe & Kirjuta",
    "lt": "Codex - Skaityk ir rašyk",
    "lv": "Codex - Lasi un raksti",
    "ca": "Codex - Llegeix i escriu",
    "be": "Codex - Чытай і пішы",
    "eu-ES": "Codex - Irakurri eta idatzi",
    "gl-ES": "Codex - Ler e escribir",
    "is-IS": "Codex - Lestu og skrifaðu",
    "mk-MK": "Codex - Читај и пишувај",
    "rm": "Codex - Leger & Scriver",
    "ar": "Codex - اقرأ واكتب",
    "fa": "Codex - بخوان و بنویس",
    "iw-IL": "Codex - קרא וכתוב",
    "ur": "Codex - پڑھیں اور لکھیں",
    "az-AZ": "Codex - Oxu və Yaz",
    "hy-AM": "Codex - Կարդա և գրիր",
    "kk": "Codex - Оқы және жаз",
    "ky-KG": "Codex - Оку жана жаз",
    "ka-GE": "Codex - წაიკითხე და წერე",
    "mn-MN": "Codex - Унших ба бичих",
    "hi-IN": "Codex - पढ़ें और लिखें",
    "bn-BD": "Codex - পড়ুন ও লিখুন",
    "ta-IN": "Codex - படி & எழுது",
    "te-IN": "Codex - చదవండి & రాయండి",
    "mr-IN": "Codex - वाचा आणि लिहा",
    "gu": "Codex - વાંચો અને લખો",
    "kn-IN": "Codex - ಓದಿ ಮತ್ತು ಬರೆಯಿರಿ",
    "ml-IN": "Codex - വായിക്കൂ എഴുതൂ",
    "pa": "Codex - ਪੜ੍ਹੋ ਅਤੇ ਲਿਖੋ",
    "ne-NP": "Codex - कथा पढ्नु र लेख्नु",
    "si-LK": "Codex - කියවන්න සහ ලියන්න",
    "zh-CN": "Codex - 阅读与创作",
    "zh-TW": "Codex - 閱讀與創作",
    "zh-HK": "Codex - 閱讀與創作",
    "ja-JP": "Codex - 読む・書く",
    "ko-KR": "Codex - 읽기 & 쓰기",
    "id": "Codex - Baca & Tulis",
    "ms": "Codex - Baca & Tulis",
    "fil": "Codex - Magbasa at Magsulat",
    "vi": "Codex - Đọc & Viết",
    "th": "Codex - อ่านและเขียน",
    "km-KH": "Codex - អាន និងសរសេរ",
    "lo-LA": "Codex - ອ່ານ ແລະ ຂຽນ",
    "my-MM": "Codex - ဖတ်ပြီး ရေးပါ",
    "af": "Codex - Lees & Skryf",
    "sw": "Codex - Soma na Andika",
    "am": "Codex - አንብብ እና ጻፍ",
    "zu": "Codex - Funda futhi Ubhale",
}

SHORT_EN = "Read, listen & write novels, audio & interactive stories in 60 languages."
SHORT_TR = "60 dilde roman, sesli kitap ve interaktif hikayeler oku, dinle ve yaz."
SHORT_RM = "Legia, taidla e scriva romans ed istorgias en 60 linguas."

# Comprehensive Codex 4.0 full description (kept <= 2750 chars in EN so all translations stay cleanly <= 4000 chars)
FULL_EN = """Welcome to Codex (codexstories.com) — the next-generation reading, listening, and storytelling platform built for book lovers, audio fans, and authors across 60 languages.

Discover original novels, experience interactive branching adventures, listen to narrated audio stories, or create and publish your own universe from a complete mobile and web studio.

THREE IMMERSIVE STORY FORMATS
- Written Novels & Serials: Explore fantasy, romance, mystery, thriller, sci-fi, historical fiction, drama, poetry, classics, and short stories with custom typography, dark/light/sepia themes, offline reading, and clean PDF export.
- Audio Stories & Studio-Quality Audio Studio: Record chapters or Author Voice Notes with a 3-2-1 countdown, real-time audio waveform, studio voice enhancement, noise reduction, and custom audio uploads, plus smooth background listening.
- Interactive Branching Stories: Shape the plot with every decision. Authors can build branching chapters effortlessly with choice previews and reader path analytics.

COMPLETE WRITER STUDIO & STORY WORLD
- Distraction-Free Editor: Manage drafts, serials, completed books, chapter version history, scheduled publishing, and co-authoring with shared credit.
- Story World & Bonus Lore: Build lore encyclopedias, character profiles, interactive relationship maps, character quizzes, spoiler shields, and Lore Pass bonus content.
- Growth & Insights: Track reading and writing streaks, join timed marathons, run reader polls, and view rich chapter engagement analytics.

BOOK CLUBS, QUOTES & MODERN COMMUNITY
- Redesigned Book Clubs: Join themed clubs featuring live reading sprints, community polls, spoiler tags, announcements, and password-protected private rooms.
- Unified Inline Comments: Highlight any line while reading to quote it directly in the comment sheet, reply in threads, and react together.
- Modern Direct Chat: Message friends and fellow readers with real-waveform voice notes, emoji reactions, swipe replies, and instant story teaser sharing.
- Quote Studio & Cody's: Design 4:5 and 1:1 literary quote cards, publish short text or audio teasers (Cody's), climb monthly leaderboards, unlock collectible profile frames, and explore your Codex Wrapped stats.

CREATOR ECONOMY, CODEX PREMIUM & SYNC
- Support independent writers with Codex Coins, paid chapters, Lore Pass, writer subscriptions, and one-tap tips.
- Upgrade to Codex Premium for ad-free reading and listening, monthly bonus Coins, offline downloads, and an exclusive badge.
- Library, reading history, bookmarks, and drafts stay synced seamlessly across mobile and https://codexstories.com.

SECURITY, YOUTH PROTECTION & LIVE SUPPORT
- Full 60-language interface and auto-translated Updates & News hub.
- Built-in 13-17 youth safety protections: private follow lists, mature content shields, stricter messaging and club safeguards, tag muting, blocking, and automated moderation.
- Categorized Help & Live Support Center right inside the app whenever you need assistance.

Download Codex 4.0 today — read, listen, write, and share your worlds."""

FULL_TR = """Codex'e (codexstories.com) hoş geldiniz — 60 dilde okurlar, sesli kitap tutkunları ve yazarlar için sıfırdan yenilenen yeni nesil hikaye okuma, dinleme ve yazma platformu.

Özgün romanları keşfedin, kararlarınıza göre yönlenen interaktif maceralara atılın, stüdyo kalitesinde sesli hikayeler dinleyin veya eksiksiz yazar stüdyosuyla kendi evreninizi kurup yayınlayın.

ÜÇ FARKLI HİKAYE DENEYİMİ
- Yazılı Romanlar & Seriler: Fantastik, romantik, gizem, polisiye, bilim kurgu, gerilim, dram, şiir, dünya klasikleri ve kısa öyküleri özelleştirilebilir yazı tipleri, açık/koyu/sepya temalar, çevrimdışı okuma ve PDF dışa aktarma desteğiyle okuyun.
- Sesli Hikayeler & Stüdyo Kalitesinde Ses Stüdyosu: 3-2-1 geri sayım, sese duyarlı canlı dalga formu, stüdyo ses iyileştirme, arka plan gürültü azaltma ve dışarıdan ses kaydı yükleme ile bölüm seslendirin ya da Yazarın Sesli Notunu ekleyin; arka planda kesintisiz dinleyin.
- İnteraktif Dallanan Hikayeler: Her seçiminiz hikayenin kaderini belirler. Yazarlar için sadeleştirilmiş interaktif stüdyo, seçim önizlemesi ve okur tercih analizleriyle dallanan hikayeler kurgulayın.

EKSİKSİZ YAZAR STÜDYOSU VE HİKAYE DÜNYASI
- Odaklı Bölüm Editörü: Taslakları, serileri, tamamlanan kitapları, bölüm sürüm geçmişini, zamanlanmış yayınlamayı ve ortak yazarlığı tek yerden yönetin.
- Hikaye Dünyası & Ekstra Evren İçerikleri: Karakter kartları, interaktif ilişki haritaları, karakter testleri, spoiler kalkanı ve Lore Pass ile hikayenizin evrenini zenginleştirin.
- Büyüme & Detaylı Analitik: 16 haftalık okuma serisi ısı haritası, yazma maratonları, okur anketleri ve bölüm bazlı etkileşim analizleriyle gelişiminizi takip edin.

KİTAP KULÜPLERİ, ALINTI STÜDYOSU VE MODERN TOPLULUK
- Yenilenen Kitap Kulüpleri: Canlı okuma sprintleri, kulüp anketleri, ||spoiler|| gizleme etiketleri, duyurular ve şifreli özel odalarla okurlarla buluşun.
- Birleşik Satır İçi Yorumlar: Okurken dilediğiniz cümleyi seçerek zarif yorum ekranında alıntılı yorum yapın, beğenin, yanıtlayın ve tartışın.
- Modern Sohbet Deneyimi: Canlı dalga formlu sesli notlar, emoji tepkileri, kaydırarak yanıtlama ve hikaye fragmanı paylaşımıyla anlık iletişim kurun.
- Alıntı Stüdyosu & Cody's: 4:5 ve 1:1 estetik alıntı kartları tasarlayın, yazılı veya sesli Cody's paylaşımları yapın, aylık liderlik tablosunda yükselin, koleksiyonluk profil çerçeveleri kazanın ve Codex Wrapped özetinizi keşfedin.

YAZAR EKONOMİSİ, CODEX PREMIUM VE TAM SENKRONİZASYON
- Codex Coin, ücretli bölümler, Lore Pass, yazar abonelikleri ve tek dokunuşla bahşişlerle bağımsız yazarları destekleyin.
- Reklamsız okuma ve dinleme, aylık bonus Coin, çevrimdışı indirme ve özel rozet için Codex Premium'a katılın.
- Kütüphaneniz, okuma geçmişiniz, yer imleriniz ve taslaklarınız mobil ile https://codexstories.com arasında eş zamanlı senkronize olur.

GÜVENLİK, GENÇ KORUMA VE CANLI DESTEK
- 60 dilde eksiksiz arayüz ve cihaz dilinize otomatik çevrilen Yenilikler & Haberler merkezi.
- 13-17 yaş genç kullanıcı güvenliği: gizli takipçi/takip listeleri, yetişkin içerik kalkanı, güçlendirilmiş mesajlaşma ve kulüp koruması, etiket sessize alma, engelleme ve gelişmiş moderasyon.
- Kategorize edilmiş Yardım ve Canlı Destek Merkezi ile ihtiyacınız olan her an doğrudan destek ekibine ulaşın.

Codex 4.0'ı hemen indirin — okuyun, dinleyin, yazın ve hayal dünyanızı herkesle paylaşın."""

FULL_RM = """Bainvegni tar Codex (codexstories.com) — la plattafurma moderna da leger, taidlar e scriver per amaturs da cudeschs ed auturs en 60 linguas.

Scuvra romans originals, aventuras interactivas, istorgias auditivas en qualitad da studio u publitgescha tes agen mund litterar sin mobil e web.

TRAIS FORMATS D'ISTORGIAS
- Romans e serias: Fantasia, romantica, misteri, thriller, scienza-ficziun, poesia e classichers cun tipografia persunalisabla, modus stgir/cler, lectura offline ed export PDF.
- Istorgias auditivas & Studio d'audio: Registra chapitels u notas vocalas cun countdown 3-2-1, unda sonora live, meglieraziun vocala, reducziun da canera ed upload d'audio.
- Istorgias interactivas: Mintga decisiun mida il decurs ed avra novas vias e fins.

STUDIO D'AUTURS & MUND DA L'ISTORGIA
- Editur concentrad cun istorgia da versiuns, publicaziun planisada e co-auturs.
- Mund da l'istorgia cun profils da caracter, chartas da relaziuns, quiz, protecziun cunter spoilers e cuntegn bonus.
- Analitica, serias da lectura e da scriver, maratons ed enquistas per lecturs.

CLUBS DA CUDESCHS & COMMUNITAD MODERNA
- Clubs da cudeschs cun sprints da lectura, enquistas, etichettas da spoiler e stanzas privatas protegidas cun pled-clav.
- Commentaris unifitgads directamain vi dal text tschernì cun respostas e likes.
- Chat modern cun notas vocalas, reacziuns, respostas ed annunzias d'istorgias.
- Studio da citats, Cody's, classamentas mensilas, Codex Wrapped e rammadas da profil.

ECONOMIA D'AUTURS, CODEX PREMIUM & SEGIRTAD
- Sustegna auturs independents cun Codex Coins, chapitels, abunaments e trinkgeld.
- Codex Premium per leger e taidlar senza reclama cun avantatgs exclusivs.
- Sincronisaziun cumpletta cun https://codexstories.com.
- Protecziun da giuvenils (13-17 onns), segirtad rinforzada, moderaziun ed agid live categorisà en l'app.

Stgargia Codex 4.0 oz e parta tes munds cun lecturs sin l'entir mund."""

# Google Play Release Notes: strictly <= 500 chars across ALL 83 languages!
RELEASE_NOTES_EN = (
    "Codex 4.0 — Major Redesign!\n"
    "• Book Clubs: reading sprints, polls, spoiler tags & locked rooms\n"
    "• Audio Studio: live waveform, voice mixing & custom audio upload\n"
    "• Unified paragraph comments & modernized chat with voice notes\n"
    "• Revamped Interactive Stories, Story World, Quote Cards & Growth Hub\n"
    "• Live Support Center & enhanced security + 13-17 youth safety"
)

RELEASE_NOTES_TR = (
    "Codex 4.0 — En Büyük Güncellememiz!\n"
    "• Yenilenen Kitap Kulüpleri: okuma sprintleri, anketler, spoiler etiketi ve şifreli özel odalar\n"
    "• Stüdyo kalitesinde Ses Stüdyosu: canlı dalga formu, ses iyileştirme ve dışarıdan ses yükleme\n"
    "• Metin seçmeli birleşik satır içi yorumlar ve sesli notlu modern sohbet\n"
    "• Yenilenen İnteraktif Hikayeler, Hikaye Dünyası, Alıntı Stüdyosu, Cody's ve Büyüme Merkezi\n"
    "• Kategorili Canlı Destek ve güçlendirilmiş güvenlik + 13-17 yaş genç koruma"
)

RELEASE_NOTES_RM = (
    "Codex 4.0 — Gronda actualisaziun!\n"
    "• Clubs da cudeschs: sprints da lectura, enquistas, spoilers e stanzas serradas\n"
    "• Studio d'audio: unda live, meglieraziun vocala ed upload d'audio\n"
    "• Commentaris unifitgads vi dal text e chat modern cun notas vocalas\n"
    "• Istorgias interactivas, Mund da l'istorgia, Studio da citats & Growth Hub\n"
    "• Agid live categorisà, segirtad rinforzada e protecziun da giuvenils 13-17"
)

SUB_TITLE_EN = "Codex Premium"
SUB_DESC_EN = "Ad-free reading, listening & exclusive Codex member benefits."
SUB_BENEFITS_EN = [
    "Ad-free reading across all stories",
    "Monthly bonus Codex Coins included",
    "Unlimited offline chapter downloads",
    "Exclusive Premium profile badge",
]

SUB_TITLE_TR = "Codex Premium"
SUB_DESC_TR = "Reklamsız okuma, dinleme ve özel Codex üyelik ayrıcalıkları."
SUB_BENEFITS_TR = [
    "Tüm hikayelerde reklamsız okuma",
    "Her ay bonus Codex Coin hediyesi",
    "Sınırsız çevrimdışı bölüm indirme",
    "Özel Premium profil rozeti",
]

SUB_DESC_RM = "Leger e taidlar senza reclama cun avantatgs exclusivs da Codex."
SUB_BENEFITS_RM = [
    "Leger senza reclama en tut las istorgias",
    "Codex Coins bonus mintga mais",
    "Downloads offline illimitads",
    "Insignia exclusiva da profil Premium",
]

# Map ALL 83 Google Play BCP-47 locales -> Google Translate tl code
GTX_LANG_MAP = {
    "en-US": "en", "en-GB": "en", "en-AU": "en", "en-CA": "en", "en-IN": "en", "en-SG": "en", "en-ZA": "en",
    "tr-TR": "tr",
    "rm": "rm",
    "de-DE": "de",
    "fr-FR": "fr", "fr-CA": "fr",
    "es-ES": "es", "es-419": "es", "es-US": "es",
    "it-IT": "it",
    "pt-BR": "pt", "pt-PT": "pt",
    "nl-NL": "nl",
    "ru-RU": "ru",
    "uk": "uk",
    "pl-PL": "pl",
    "cs-CZ": "cs",
    "sk": "sk",
    "ro": "ro",
    "hu-HU": "hu",
    "bg": "bg",
    "hr": "hr",
    "sr": "sr",
    "sl": "sl",
    "el-GR": "el",
    "sq": "sq",
    "sv-SE": "sv",
    "no-NO": "no",
    "da-DK": "da",
    "fi-FI": "fi",
    "et": "et",
    "lt": "lt",
    "lv": "lv",
    "ca": "ca",
    "be": "be",
    "eu-ES": "eu",
    "gl-ES": "gl",
    "is-IS": "is",
    "mk-MK": "mk",
    "ar": "ar",
    "fa": "fa",
    "iw-IL": "iw",
    "ur": "ur",
    "az-AZ": "az",
    "hy-AM": "hy",
    "kk": "kk",
    "ky-KG": "ky",
    "ka-GE": "ka",
    "mn-MN": "mn",
    "hi-IN": "hi",
    "bn-BD": "bn",
    "ta-IN": "ta",
    "te-IN": "te",
    "mr-IN": "mr",
    "gu": "gu",
    "kn-IN": "kn",
    "ml-IN": "ml",
    "pa": "pa",
    "ne-NP": "ne",
    "si-LK": "si",
    "zh-CN": "zh-CN",
    "zh-TW": "zh-TW",
    "zh-HK": "zh-TW",
    "ja-JP": "ja",
    "ko-KR": "ko",
    "id": "id",
    "ms": "ms",
    "fil": "tl",
    "vi": "vi",
    "th": "th",
    "km-KH": "km",
    "lo-LA": "lo",
    "my-MM": "my",
    "af": "af",
    "sw": "sw",
    "am": "am",
    "zu": "zu",
}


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
    # Restore Serbian Cyrillic transliterations of placeholder tokens & domain
    for pat, rep in [
        (r"ЗКСЦДКС\s*ПРМ|ЗКСЦДКСПРМ", "Codex Premium"),
        (r"ЗКСЦДКС\s*ВРП|ЗКСЦДКСВРП", "Codex Wrapped"),
        (r"ЗКСЦДКС\s*ЦНС|ЗКСЦДКСЦНС", "Codex Coins"),
        (r"ЗКСЦДКС\s*ЦН|ЗКСЦДКСЦН", "Codex Coin"),
        (r"ЗКСЦДИС", "Cody's"),
        (r"ЗКСЛОРЕП", "Lore Pass"),
        (r"ЗКСЦДКС", "Codex"),
        (r"хттпс://цодексториес\.цом", "https://codexstories.com"),
        (r"цодексториес\.цом", "codexstories.com"),
    ]:
        text = re.sub(pat, rep, text, flags=re.I)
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
            time.sleep(0.8 * (2 ** attempt))
    raise last_err


def clean_text(s: str) -> str:
    s = html.unescape(s)
    s = s.replace("& amp;", "&").replace("&amp;", "&")
    s = re.sub(r"https?://\s*codexstories\s*\.\s*com", "https://codexstories.com", s, flags=re.I)
    s = re.sub(r"codexstories\s*\.\s*com", "codexstories.com", s, flags=re.I)
    return s.strip()


def clamp_short(s: str, limit: int = 80) -> str:
    s = clean_text(s).replace("\n", " ")
    s = re.sub(r"\s+", " ", s).strip()
    if len(s) <= limit:
        return s
    cut = s[: limit - 1]
    if " " in cut and len(cut.rsplit(" ", 1)[0]) >= 35:
        cut = cut.rsplit(" ", 1)[0].rstrip(",.;:- ")
    return cut[:limit]


def clamp_benefit(s: str, limit: int = 40) -> str:
    s = clean_text(s).replace("\n", " ")
    s = re.sub(r"\s+", " ", s).strip()
    if len(s) <= limit:
        return s
    cut = s[:limit]
    if " " in cut and len(cut.rsplit(" ", 1)[0]) >= 18:
        cut = cut.rsplit(" ", 1)[0].rstrip(",.;:- ")
    return cut[:limit]


def clamp_release_notes(s: str, limit: int = 500) -> str:
    s = clean_text(s)
    # Normalize bullet formatting cleanly
    lines = [re.sub(r"\s+", " ", ln).strip() for ln in s.splitlines() if ln.strip()]
    joined = "\n".join(lines)
    if len(joined) <= limit:
        return joined
    # If slightly over 500 chars, tighten cleanly line by line from the end without mid-word breaks
    while len(joined) > limit and len(lines) > 2:
        # Try shortening the longest bullet first by dropping trailing parenthetical or clause
        idx = max(range(1, len(lines)), key=lambda i: len(lines[i]))
        ln = lines[idx]
        if len(ln) > 45:
            cut = ln[: len(ln) - 12]
            if " " in cut:
                cut = cut.rsplit(" ", 1)[0].rstrip(",.;:-+&/ ")
            lines[idx] = cut
        else:
            lines.pop()
        joined = "\n".join(lines)
    if len(joined) > limit:
        cut = joined[: limit - 1]
        if " " in cut:
            cut = cut.rsplit(" ", 1)[0].rstrip(",.;:- ")
        return cut[:limit]
    return joined


def clamp_full(s: str, limit: int = 3980) -> str:
    s = clean_text(s)
    if len(s) <= limit:
        return s
    # Drop from end on clean paragraph/line boundary
    lines = s.splitlines()
    while len("\n".join(lines)) > limit and len(lines) > 1:
        lines.pop()
    res = "\n".join(lines).strip()
    if len(res) <= limit:
        return res
    return res[:limit].rstrip()


def translate_full(tl: str) -> str:
    paras = FULL_EN.split("\n\n")
    # Split in 3 chunks so GTX stays fast, faithful, and preserves every heading/bullet
    n = len(paras)
    c1 = "\n\n".join(paras[: n // 3])
    c2 = "\n\n".join(paras[n // 3 : (2 * n) // 3])
    c3 = "\n\n".join(paras[(2 * n) // 3 :])
    p1 = gtx_translate(tl, c1)
    p2 = gtx_translate(tl, c2)
    p3 = gtx_translate(tl, c3)
    return clamp_full(p1 + "\n\n" + p2 + "\n\n" + p3, 3980)


def translate_language_group(tl: str):
    if tl == "en":
        return {
            "shortDescription": SHORT_EN,
            "fullDescription": FULL_EN,
            "releaseNotes": RELEASE_NOTES_EN,
            "subDescription": SUB_DESC_EN,
            "subBenefits": SUB_BENEFITS_EN,
        }
    if tl == "tr":
        return {
            "shortDescription": SHORT_TR,
            "fullDescription": FULL_TR,
            "releaseNotes": RELEASE_NOTES_TR,
            "subDescription": SUB_DESC_TR,
            "subBenefits": SUB_BENEFITS_TR,
        }
    if tl == "rm":
        return {
            "shortDescription": SHORT_RM,
            "fullDescription": FULL_RM,
            "releaseNotes": RELEASE_NOTES_RM,
            "subDescription": SUB_DESC_RM,
            "subBenefits": SUB_BENEFITS_RM,
        }
    short_tr = clamp_short(gtx_translate(tl, SHORT_EN), 80)
    full_tr = translate_full(tl)
    rn_tr = clamp_release_notes(gtx_translate(tl, RELEASE_NOTES_EN), 500)
    sub_desc_tr = clamp_short(gtx_translate(tl, SUB_DESC_EN), 80)
    benefits_joined = "\n||||\n".join(SUB_BENEFITS_EN)
    b_raw = gtx_translate(tl, benefits_joined)
    b_parts = [clamp_benefit(p, 40) for p in b_raw.split("||||") if p.strip()]
    if len(b_parts) != len(SUB_BENEFITS_EN):
        b_parts = [clamp_benefit(gtx_translate(tl, b), 40) for b in SUB_BENEFITS_EN]
    return {
        "shortDescription": short_tr,
        "fullDescription": full_tr,
        "releaseNotes": rn_tr,
        "subDescription": sub_desc_tr,
        "subBenefits": b_parts,
    }


def main():
    assert set(TITLES.keys()) == set(GTX_LANG_MAP.keys()), "TITLES and GTX_LANG_MAP mismatch!"
    for loc, title in TITLES.items():
        assert len(title) <= 30, f"Title too long for {loc}: {title!r} ({len(title)})"
        assert "&amp;" not in title and "& amp;" not in title, f"Bad entity in {loc}"

    assert len(SHORT_EN) <= 80 and len(SHORT_TR) <= 80 and len(SHORT_RM) <= 80
    assert len(FULL_EN) <= 4000 and len(FULL_TR) <= 4000 and len(FULL_RM) <= 4000
    assert len(RELEASE_NOTES_EN) <= 500 and len(RELEASE_NOTES_TR) <= 500 and len(RELEASE_NOTES_RM) <= 500

    unique_tls = sorted(set(GTX_LANG_MAP.values()))
    print(f"Translating {len(unique_tls)} unique language groups for {len(TITLES)} Play Store locales...")
    cache = {}
    with concurrent.futures.ThreadPoolExecutor(max_workers=6) as ex:
        futs = {ex.submit(translate_language_group, tl): tl for tl in unique_tls}
        for fut in concurrent.futures.as_completed(futs):
            tl = futs[fut]
            cache[tl] = fut.result()

    listings = {}
    for loc, title in TITLES.items():
        tl = GTX_LANG_MAP[loc]
        tr = cache[tl]
        assert len(tr["releaseNotes"]) <= 500, f"Release notes too long for {loc}: {len(tr['releaseNotes'])}"
        assert len(tr["fullDescription"]) <= 4000, f"Full desc too long for {loc}: {len(tr['fullDescription'])}"
        assert len(tr["shortDescription"]) <= 80, f"Short desc too long for {loc}: {len(tr['shortDescription'])}"
        listings[loc] = {
            "title": title,
            "shortDescription": tr["shortDescription"],
            "fullDescription": tr["fullDescription"],
            "releaseNotes": tr["releaseNotes"],
            "subTitle": "Codex Premium",
            "subDescription": tr["subDescription"],
            "subBenefits": tr["subBenefits"],
        }

    payload = {
        "packageName": "com.codex.story.official",
        "releaseVersionName": "4.0.0",
        "releaseVersionCode": 80,
        "details": {
            "defaultLanguage": "en-US",
            "contactWebsite": "https://codexstories.com",
            "contactEmail": "codexappco@gmail.com",
        },
        "localeCount": len(listings),
        "listings": listings,
    }
    with open(OUT_PATH, "w", encoding="utf-8") as f:
        json.dump(payload, f, ensure_ascii=False, indent=2)

    # Also export Play Console XML-tag release notes text for easy inspection
    with open(NOTES_TXT_PATH, "w", encoding="utf-8") as f:
        for loc, item in listings.items():
            f.write(f"<{loc}>\n{item['releaseNotes']}\n</{loc}>\n\n")

    print(f"Saved {len(listings)} locales to {OUT_PATH}")
    print(f"Exported release notes bundle to {NOTES_TXT_PATH}")
    max_t = max(len(v["title"]) for v in listings.values())
    max_s = max(len(v["shortDescription"]) for v in listings.values())
    max_f = max(len(v["fullDescription"]) for v in listings.values())
    min_f = min(len(v["fullDescription"]) for v in listings.values())
    max_r = max(len(v["releaseNotes"]) for v in listings.values())
    min_r = min(len(v["releaseNotes"]) for v in listings.values())
    print(
        f"Bounds: title<={max_t}/30 | short<={max_s}/80 | "
        f"full={min_f}..{max_f}/4000 | releaseNotes={min_r}..{max_r}/500"
    )


if __name__ == "__main__":
    main()
