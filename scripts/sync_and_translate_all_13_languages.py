import json
import os
import re
import sys
import time
import urllib.request
import urllib.parse
from concurrent.futures import ThreadPoolExecutor, as_completed

# Set UTF-8 output encoding for Windows terminal
if sys.platform == "win32":
    try:
        sys.stdout.reconfigure(encoding='utf-8')
        sys.stderr.reconfigure(encoding='utf-8')
    except Exception:
        pass

L10N_DIR = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), 'lib', 'l10n')

SUPPORTED_LANGS = [
    'tr', 'en', 'de', 'fr', 'es', 'it', 'pt', 'ru', 'zh', 'ja', 'ko', 'hi', 'ar'
]

NEW_KEYS = {
    # Popup announcements
    "popupAnnouncements": {
        "en": "Popup Announcements",
        "tr": "Açılış Pop-up Bildirimleri"
    },
    "popupAnnouncementsDesc": {
        "en": "Manage custom announcement popups displayed to users on app and web launch.",
        "tr": "Kullanıcıların uygulama ve web açılışında göreceği özel duyuru pencerelerini yönetin."
    },
    "newPopupAnnouncement": {
        "en": "New Popup Announcement",
        "tr": "Yeni Pop-up Duyuru"
    },
    "editPopupAnnouncement": {
        "en": "Edit Announcement",
        "tr": "Duyuruyu Düzenle"
    },
    "popupTitle": {
        "en": "Announcement Title",
        "tr": "Duyuru Başlığı"
    },
    "popupMessage": {
        "en": "Announcement Message",
        "tr": "Duyuru Metni"
    },
    "popupImageUrl": {
        "en": "Banner Image URL (Optional)",
        "tr": "Görsel Afiş URL'si (Opsiyonel)"
    },
    "popupButtonText": {
        "en": "Button Text",
        "tr": "Buton Metni"
    },
    "popupActionUrl": {
        "en": "Action Link (URL - Optional)",
        "tr": "Yönlendirme Linki (URL - Opsiyonel)"
    },
    "popupActiveDays": {
        "en": "Display Duration",
        "tr": "Yayın Süresi"
    },
    "popupPlatform": {
        "en": "Target Platform",
        "tr": "Platform"
    },
    "popupAllPlatforms": {
        "en": "All Platforms",
        "tr": "Tüm Platformlar"
    },
    "popupOnlyMobile": {
        "en": "Only Mobile",
        "tr": "Yalnızca Mobil"
    },
    "popupOnlyWeb": {
        "en": "Only Web",
        "tr": "Yalnızca Web"
    },
    "popupPublishNow": {
        "en": "Publish Now",
        "tr": "Hemen Yayına Al"
    },
    "popupAutoTranslateAll": {
        "en": "Translate to All Languages",
        "tr": "Tüm Dillere Çevir"
    },
    "popupAutoTranslateSuccess": {
        "en": "✨ Successfully auto-translated into 13 languages! Check the tabs to review.",
        "tr": "✨ 13 farklı dile başarıyla otomatik çevrildi! Sekmelere tıklayarak kontrol edebilirsiniz."
    },
    "popupPreview": {
        "en": "Preview",
        "tr": "Önizleme"
    },
    "popupPreviewMode": {
        "en": "Preview Mode (Admin Test)",
        "tr": "Önizleme Modu (Admin Testi)"
    },
    "popupStatistics": {
        "en": "Statistics",
        "tr": "İstatistikler"
    },
    "popupViews": {
        "en": "Views",
        "tr": "Görüntülenme"
    },
    "popupClicks": {
        "en": "Clicks",
        "tr": "Tıklama"
    },
    "popupCtr": {
        "en": "Click-Through Rate (CTR)",
        "tr": "Tıklama Oranı (CTR)"
    },
    "popupRemainingDays": {
        "en": "Remaining Duration",
        "tr": "Kalan Süre"
    },
    "popupUnlimited": {
        "en": "Unlimited / Indefinite",
        "tr": "Süresiz / Limitsiz"
    },
    "popupResetStats": {
        "en": "Reset Statistics",
        "tr": "İstatistikleri Sıfırla"
    },
    "popupDeleteConfirm": {
        "en": "Are you sure you want to delete this announcement?",
        "tr": "Bu duyuruyu silmek istediğinizden emin misiniz?"
    },
    "popupResetStatsConfirm": {
        "en": "Are you sure you want to reset statistical counters?",
        "tr": "İstatistik sayaçlarını sıfırlamak istediğinize emin misiniz?"
    },
    "popupNoAnnouncements": {
        "en": "No popup announcements added yet.",
        "tr": "Henüz hiç pop-up duyuru eklenmemiş."
    },
    "popupInspectNow": {
        "en": "Inspect Now",
        "tr": "Hemen İncele"
    },

    # Subscription notices
    "subscriptionMobileOnlyNotice": {
        "en": "To subscribe to the author and access premium content, please use the Codex mobile app.",
        "tr": "Yazara abone olmak ve özel içeriklere erişmek için lütfen Codex mobil uygulamasını kullanın."
    },
    "subscriptionRequiredNotice": {
        "en": "Subscription application is not approved or active.",
        "tr": "Abonelik başvurusu onaylanmamış veya aktif değil."
    },

    # Web Chat & Messaging
    "directMessages": {
        "en": "Direct Messages",
        "tr": "Direkt Mesajlar"
    },
    "selectChatToStart": {
        "en": "Select a conversation from the list to start chatting.",
        "tr": "Sohbete başlamak için soldaki listeden bir konuşma seçin."
    },
    "searchChats": {
        "en": "Search chats or users...",
        "tr": "Sohbetlerde veya kişilerde ara..."
    },
    "typeYourMessage": {
        "en": "Type a message...",
        "tr": "Bir mesaj yazın..."
    },
    "onlineNow": {
        "en": "Online",
        "tr": "Çevrimiçi"
    },
    "offline": {
        "en": "Offline",
        "tr": "Çevrimdışı"
    },

    # Admin Portal
    "adminPortal": {
        "en": "Codex Admin Portal",
        "tr": "Codex Yönetici Portalı"
    },
    "adminPortalSubtitle": {
        "en": "Complete system, content, and user management center",
        "tr": "Tüm sistem, içerik ve kullanıcı yönetim merkezi"
    }
}

def translate_text(text, target_lang, source_lang='en', retries=3):
    if not text or not str(text).strip():
        return text
    
    # Protect placeholders like {name}, {count}, {amount}
    placeholders = re.findall(r'\{[a-zA-Z0-9_]+\}', str(text))
    placeholder_map = {}
    protected_text = str(text)
    for i, ph in enumerate(placeholders):
        token = f"TOKENXYZ{i}XYZ"
        placeholder_map[token] = ph
        protected_text = protected_text.replace(ph, token)
    
    url = f"https://translate.googleapis.com/translate_a/single?client=gtx&sl={source_lang}&tl={target_lang}&dt=t&q={urllib.parse.quote(protected_text)}"
    req = urllib.request.Request(url, headers={'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64)'})
    
    for attempt in range(retries):
        try:
            with urllib.request.urlopen(req, timeout=6) as response:
                res_json = json.loads(response.read().decode('utf-8'))
                if res_json and len(res_json) > 0 and isinstance(res_json[0], list):
                    result = "".join([part[0] for part in res_json[0] if part and len(part) > 0 and isinstance(part[0], str)])
                    
                    # Restore placeholders safely using literal string replace
                    for token, ph in placeholder_map.items():
                        result = result.replace(token, ph)
                        result = result.replace(token.lower(), ph)
                        result = result.replace(token.upper(), ph)
                        # Remove spaces if Google Translate inserted them
                        spaced = token.replace("TOKENXYZ", "TOKEN XYZ ").replace("XYZ", " XYZ")
                        result = result.replace(spaced, ph)
                    
                    # Verify that all required placeholders exist in the translation
                    for ph in placeholders:
                        if ph not in result:
                            return text
                    return result
        except Exception as e:
            if attempt == retries - 1:
                # Return source text on final failure
                return text
            time.sleep(0.5)
            
    return text

def main():
    print(f"Loading ARB files from {L10N_DIR}...")
    
    # 1. Load English & Turkish template files
    en_path = os.path.join(L10N_DIR, 'app_en.arb')
    tr_path = os.path.join(L10N_DIR, 'app_tr.arb')
    
    with open(en_path, 'r', encoding='utf-8') as f:
        en_data = json.load(f)
    with open(tr_path, 'r', encoding='utf-8') as f:
        tr_data = json.load(f)
    
    # 2. Add new keys to en and tr
    for k, v in NEW_KEYS.items():
        en_data[k] = v['en']
        tr_data[k] = v['tr']
    
    # Load all other files
    all_data = {}
    for lang in SUPPORTED_LANGS:
        fpath = os.path.join(L10N_DIR, f'app_{lang}.arb')
        if os.path.exists(fpath):
            with open(fpath, 'r', encoding='utf-8') as f:
                all_data[lang] = json.load(f)
        else:
            all_data[lang] = {}
    
    all_data['en'] = en_data
    all_data['tr'] = tr_data
    
    # Gather all base keys (excluding @metadata keys)
    base_keys = []
    meta_keys = {}
    for k in en_data.keys():
        if k.startswith('@'):
            meta_keys[k] = en_data[k]
        else:
            base_keys.append(k)
    
    # Check if there are keys in other files not in en_data
    for lang, data in all_data.items():
        for k in data.keys():
            if not k.startswith('@') and k not in base_keys:
                base_keys.append(k)
                if f'@{k}' in data:
                    meta_keys[f'@{k}'] = data[f'@{k}']
    
    print(f"Total base keys to ensure across all 13 languages: {len(base_keys)}")
    
    # 3. For each language, find missing keys and translate them in parallel
    for lang in SUPPORTED_LANGS:
        data = all_data[lang]
        missing_keys = []
        for k in base_keys:
            if k not in data or data[k] is None or (isinstance(data[k], str) and not data[k].strip()):
                missing_keys.append(k)
        
        print(f"[{lang.upper()}] Missing {len(missing_keys)} keys. Translating...")
        
        if missing_keys:
            def translate_task(k):
                source_text = en_data.get(k, tr_data.get(k, ''))
                source_lang = 'en' if k in en_data else 'tr'
                
                if lang == 'en':
                    return k, source_text
                elif lang == 'tr' and k in tr_data:
                    return k, tr_data[k]
                
                translated = translate_text(source_text, lang, source_lang=source_lang)
                return k, translated
            
            with ThreadPoolExecutor(max_workers=12) as executor:
                futures = [executor.submit(translate_task, k) for k in missing_keys]
                for future in as_completed(futures):
                    k, translated = future.result()
                    data[k] = translated
        
        # 4. Construct final output with correct ordering and metadata
        final_dict = {}
        # Ensure @@locale is first if present
        if '@@locale' in data:
            final_dict['@@locale'] = data['@@locale']
        elif f'app_{lang}.arb' in os.listdir(L10N_DIR):
            final_dict['@@locale'] = lang
            
        for k in base_keys:
            final_dict[k] = data.get(k, en_data.get(k, tr_data.get(k, '')))
            meta_k = f'@{k}'
            if meta_k in meta_keys:
                final_dict[meta_k] = meta_keys[meta_k]
        
        # Save file
        out_path = os.path.join(L10N_DIR, f'app_{lang}.arb')
        with open(out_path, 'w', encoding='utf-8') as f:
            json.dump(final_dict, f, ensure_ascii=False, indent=2)
            
        print(f"[{lang.upper()}] Saved successfully: {len(base_keys)} keys to {out_path}")
        
    print("All 13 language files successfully translated and synchronized!")

if __name__ == '__main__':
    main()
