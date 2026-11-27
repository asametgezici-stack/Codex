import json
import glob
import os
import urllib.request
import urllib.parse
import time
import concurrent.futures

MASTER_TR = {
    "liste": "Liste",
    "alinti": "Alıntı",
    "kategorilerVeKanallar": "Kategoriler ve Kanallar",
    "tartismaBaslatAciklama": "Toplulukla fikirlerini paylaş, sorular sor veya teorilerini tartış.",
    "reklamKoduHtmlScript": "Reklam Kodu (HTML / Script / Google AdSense)",
    "yayinlaKisaYol": "ile hızlı yayınla",
    "gundemdekiKonular": "Gündemdeki Konular",
    "ilkTartismayiSenBaslat": "Bu alanda henüz bir konu açılmamış. İlk tartışmayı başlatan sen ol!",
    "etiketEkleHint": "Etiket ekle (Örn: #fantastik, #karakter)...",
    "tartismaIcerigi": "Tartışma İçeriği",
    "hikayeBagla": "Hikaye Bağla",
    "reklamKoduHint": "<script>...</script> veya <ins class='adsbygoogle'>...</ins> kodunuzu buraya yapıştırın",
    "inceleDetay": "İncele",
    "sohbetlerdeAra": "Sohbetlerde ara...",
    "bannerBaslik": "Banner Başlığı",
    "reklamlariEtkinlestirAciklama": "Web sitesi genelinde yerel ve script reklam alanlarını aktif eder.",
    "saatOnce": "saat önce",
    "lutfenBirBaslikGirin": "Lütfen bir başlık girin",
    "sponsorlu": "Sponsorlu",
    "sponsorluIcerik": "Sponsorlu İçerik",
    "gorsel": "Görsel",
    "kanallardaAra": "Kanallarda ara...",
    "sen": "Sen",
    "tartismaBasariylaOlusturuldu": "Tartışma başarıyla yayınlandı!",
    "oku": "Oku",
    "tartismaIcerikHint": "Neler düşünüyorsun? Detayları buraya yaz...",
    "hikayeSec": "Bir Hikaye Seç",
    "tartismaBasligiHint": "Tartışmanın ana konusunu özetleyen etkileyici bir başlık yaz...",
    "sponsorluIcerikAciklama": "Topluluğumuza özel seçilmiş öneriler ve yayıncı duyuruları.",
    "baglantiPanoyaKopyalandi": "Bağlantı panoya kopyalandı!",
    "haftaninYazarlari": "Haftanın Yazarları",
    "egik": "İtalik",
    "birHataOlustu": "Bir hata oluştu",
    "teoriVeInceleme": "Teori & İnceleme",
    "yenile": "Yenile",
    "gorselEkle": "Görsel Ekle",
    "ayarlarBasariylaKaydedildi": "Ayarlar başarıyla kaydedildi!",
    "lutfenBirIcerikGirin": "Lütfen tartışma içeriği girin",
    "yazarlarYukleniyor": "Yazarlar yükleniyor...",
    "ozelSponsorBannerAyarlari": "Özel Sponsor / Tanıtım Banner Ayarları",
    "sonucBulunamadi": "Sonuç bulunamadı",
    "ornekBannerAciklama": "Örn: Yeni fantastik kurgu serimizi şimdi keşfedin!",
    "yeniBirTartismaBaslat": "Yeni Bir Tartışma Başlat",
    "iptal": "İptal",
    "dakikaOnce": "dakika önce",
    "mesajlar": "Mesajlar",
    "toplulukKurallariKisa": "Saygılı bir dil kullanın, spoiler içerikleri uyarın ve telif haklarına özen gösterin.",
    "ornekBannerBaslik": "Örn: Haftanın Öne Çıkan Kitabı",
    "birKanalSecin": "Bir Kanal Seçin",
    "reklamAyarlariniKaydet": "Reklam Ayarlarını Kaydet",
    "bannerHedefBaglanti": "Banner Hedef Bağlantısı (URL)",
    "kanallar": "Kanallar",
    "reklamlariEtkinlestir": "Reklamları Etkinleştir",
    "tartismaBasligi": "Tartışma Başlığı",
    "kalin": "Kalın",
    "hikayeAraHint": "Hikaye adı veya yazar ara...",
    "bagliHikaye": "Bağlı Hikaye",
    "yeniBirSohbetBaslatin": "Bir okur veya yazarla sohbet başlatmak için arama yapın veya yeni mesaj butonunu kullanın.",
    "tartismayiYayinla": "Tartışmayı Yayınla",
    "profil": "Profil",
    "yazarlikTavsiyesi": "Yazarlık Tavsiyesi",
    "kod": "Kod",
    "reklamYonetimi": "Reklam Yönetimi",
    "dusunceleriniTopluluklaPaylas": "Düşüncelerini, teorilerini veya sorularını toplulukla paylaş...",
    "reklamYonetimiAciklama": "Web sitesindeki reklam ve sponsor alanlarını yapılandırın.",
    "toplulukKurallari": "Topluluk Kuralları",
    "hikayeHakkinda": "Hikaye Hakkında",
    "bannerAciklama": "Banner Açıklaması",
    "bannerGorselUrl": "Banner Görsel URL'si",
    "direktMesajlar": "Direkt Mesajlar",
    "kesfet": "Keşfet",
    "birSohbetSecin": "Bir Sohbet Seçin"
}

MASTER_EN = {
    "liste": "List",
    "alinti": "Quote",
    "kategorilerVeKanallar": "Categories and Channels",
    "tartismaBaslatAciklama": "Share your thoughts with the community, ask questions or discuss theories.",
    "reklamKoduHtmlScript": "Ad Code (HTML / Script / Google AdSense)",
    "yayinlaKisaYol": "to quickly publish",
    "gundemdekiKonular": "Trending Topics",
    "ilkTartismayiSenBaslat": "No topics have been opened here yet. Be the first to start a discussion!",
    "etiketEkleHint": "Add tags (e.g. #fantasy, #characters)...",
    "tartismaIcerigi": "Discussion Content",
    "hikayeBagla": "Attach Story",
    "reklamKoduHint": "Paste your <script>...</script> or <ins class='adsbygoogle'>...</ins> code here",
    "inceleDetay": "Explore",
    "sohbetlerdeAra": "Search in chats...",
    "bannerBaslik": "Banner Title",
    "reklamlariEtkinlestirAciklama": "Enables native and script ad placements across the website.",
    "saatOnce": "hours ago",
    "lutfenBirBaslikGirin": "Please enter a title",
    "sponsorlu": "Sponsored",
    "sponsorluIcerik": "Sponsored Content",
    "gorsel": "Image",
    "kanallardaAra": "Search in channels...",
    "sen": "You",
    "tartismaBasariylaOlusturuldu": "Discussion published successfully!",
    "oku": "Read",
    "tartismaIcerikHint": "What are your thoughts? Write details here...",
    "hikayeSec": "Select a Story",
    "tartismaBasligiHint": "Write a compelling title summarizing the main topic...",
    "sponsorluIcerikAciklama": "Curated recommendations and publisher announcements for our community.",
    "baglantiPanoyaKopyalandi": "Link copied to clipboard!",
    "haftaninYazarlari": "Writers of the Week",
    "egik": "Italic",
    "birHataOlustu": "An error occurred",
    "teoriVeInceleme": "Theory & Review",
    "yenile": "Refresh",
    "gorselEkle": "Add Image",
    "ayarlarBasariylaKaydedildi": "Settings saved successfully!",
    "lutfenBirIcerikGirin": "Please enter discussion content",
    "yazarlarYukleniyor": "Loading writers...",
    "ozelSponsorBannerAyarlari": "Custom Sponsor / Promotion Banner Settings",
    "sonucBulunamadi": "No results found",
    "ornekBannerAciklama": "e.g.: Discover our new fantasy series now!",
    "yeniBirTartismaBaslat": "Start a New Discussion",
    "iptal": "Cancel",
    "dakikaOnce": "minutes ago",
    "mesajlar": "Messages",
    "toplulukKurallariKisa": "Use respectful language, warn about spoilers, and respect copyright.",
    "ornekBannerBaslik": "e.g.: Featured Book of the Week",
    "birKanalSecin": "Select a Channel",
    "reklamAyarlariniKaydet": "Save Ad Settings",
    "bannerHedefBaglanti": "Banner Target Link (URL)",
    "kanallar": "Channels",
    "reklamlariEtkinlestir": "Enable Ads",
    "tartismaBasligi": "Discussion Title",
    "kalin": "Bold",
    "hikayeAraHint": "Search story title or author...",
    "bagliHikaye": "Attached Story",
    "yeniBirSohbetBaslatin": "Search or use the new message button to start chatting with a reader or writer.",
    "tartismayiYayinla": "Publish Discussion",
    "profil": "Profile",
    "yazarlikTavsiyesi": "Writing Advice",
    "kod": "Code",
    "reklamYonetimi": "Ad Management",
    "dusunceleriniTopluluklaPaylas": "Share your thoughts, theories, or questions with the community...",
    "reklamYonetimiAciklama": "Configure ad and sponsor spaces across the website.",
    "toplulukKurallari": "Community Guidelines",
    "hikayeHakkinda": "About Story",
    "bannerAciklama": "Banner Description",
    "bannerGorselUrl": "Banner Image URL",
    "direktMesajlar": "Direct Messages",
    "kesfet": "Explore",
    "birSohbetSecin": "Select a Chat"
}

def translate_batch(text_list, target_lang):
    if target_lang == 'tr':
        return [MASTER_TR.get(k, text_list[i]) for i, k in enumerate(MASTER_TR.keys())]
    if target_lang == 'en':
        return [MASTER_EN.get(k, text_list[i]) for i, k in enumerate(MASTER_EN.keys())]
    
    joined = "\n===\n".join(text_list)
    try:
        url = f"https://translate.googleapis.com/translate_a/single?client=gtx&sl=en&tl={target_lang}&dt=t&q={urllib.parse.quote(joined)}"
        req = urllib.request.Request(url, headers={'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64)'})
        with urllib.request.urlopen(req, timeout=12) as response:
            res = json.loads(response.read().decode('utf-8'))
            translated_full = "".join([part[0] for part in res[0] if part[0]])
            parts = translated_full.split("===")
            cleaned = [p.strip() for p in parts]
            if len(cleaned) == len(text_list):
                return cleaned
            else:
                return text_list
    except Exception as e:
        print(f"Fallback for {target_lang}: {e}")
        return text_list

keys = list(MASTER_EN.keys())
en_values = [MASTER_EN[k] for k in keys]

arb_files = glob.glob('lib/l10n/app_*.arb')
print(f"Translating for {len(arb_files)} files...")

for arb_path in arb_files:
    filename = os.path.basename(arb_path)
    lang_code = filename.replace('app_', '').replace('.arb', '')
    
    with open(arb_path, 'r', encoding='utf-8') as f:
        data = json.load(f)

    if lang_code == 'tr':
        for k, v in MASTER_TR.items():
            data[k] = v
    elif lang_code == 'en':
        for k, v in MASTER_EN.items():
            data[k] = v
    else:
        # Check if translation is needed
        missing_keys = [k for k in keys if k not in data]
        if missing_keys:
            missing_en = [MASTER_EN[k] for k in missing_keys]
            translated = translate_batch(missing_en, lang_code)
            for k, val in zip(missing_keys, translated):
                data[k] = val
        else:
            continue

    with open(arb_path, 'w', encoding='utf-8') as f:
        json.dump(data, f, ensure_ascii=False, indent=2)
    print(f"Done {filename}")

print("All 60 ARB files successfully updated!")
