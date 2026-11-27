import json
import os
import glob

# Configuration
L10N_DIR = r"c:\flutter_projeler\hikaye_uygulamasi\hikaye_uygulamasi\lib\l10n"
NEW_KEYS = {
    # Existing from first pass
    "studioGain": "Gain",
    "studioReverb": "Reverb",
    "studioNoiseReduction": "Noise Reduction",
    "micSettings": "Mic Settings",
    "waveform": "Waveform",
    "fromYourVoice": "From Your Voice",
    "audioStory": "Audio Story",
    "listenNow": "Listen Now",
    
    # New additions from code review
    "podcastStudio": "Podcast Studio",
    "narrationUploadError": "Upload error",
    "narrationUploading": "Uploading narration...",
    "narrationUploadSuccess": "Narrated successfully!",
    "pleaseEnterChapterTitle": "Please enter a chapter title.",
    "pleaseRecordAudio": "Please record audio first.",
    "editAudioChapter": "Edit Audio Chapter",
    "newAudioChapter": "New Audio Chapter",
    "rerecordLabel": "Re-record",
    "sleepTimer": "Sleep Timer",
    "minutes": "Minutes",
    "microphonePermissionRequired": "Microphone permission required.",
    "effectRain": "Rain",
    "effectThunder": "Thunder",
    "effectFire": "Fire",
    "effectWind": "Wind",
    "effectCrowd": "Crowd",
    "effectPiano": "Piano",
    "added": "Added",
    "close": "Close",
    "speed": "Speed",
    "likeVerb": "Like"
}

TR_VALUES = {
    # Existing from first pass
    "studioGain": "Kazanç",
    "studioReverb": "Yankı",
    "studioNoiseReduction": "Gürültü Azaltma",
    "micSettings": "Mikrofon Ayarları",
    "waveform": "Ses Dalgası",
    "fromYourVoice": "Sizin Sesinizden",
    "audioStory": "Sesli Hikaye",
    "listenNow": "Şimdi Dinle",
    
    # New additions from code review
    "podcastStudio": "Podcast Stüdyosu",
    "narrationUploadError": "Yükleme hatası",
    "narrationUploading": "Seslendirme yükleniyor...",
    "narrationUploadSuccess": "Başarıyla seslendirildi!",
    "pleaseEnterChapterTitle": "Lütfen bölüm başlığı girin.",
    "pleaseRecordAudio": "Lütfen önce ses kaydı yapın.",
    "editAudioChapter": "Sesli Bölümü Düzenle",
    "newAudioChapter": "Yeni Sesli Bölüm",
    "rerecordLabel": "Tekrar Kaydet",
    "sleepTimer": "Uyku Zamanlayıcısı",
    "minutes": "Dakika",
    "microphonePermissionRequired": "Mikrofon izni gerekiyor.",
    "effectRain": "Yağmur",
    "effectThunder": "Gök Gürültüsü",
    "effectFire": "Ateş",
    "effectWind": "Rüzgar",
    "effectCrowd": "Kalabalık",
    "effectPiano": "Piyano",
    "added": "Eklendi",
    "close": "Kapat",
    "speed": "Hız",
    "likeVerb": "Beğen"
}

def update_arb_files():
    arb_files = glob.glob(os.path.join(L10N_DIR, "app_*.arb"))
    print(f"Found {len(arb_files)} ARB files.")

    for file_path in arb_files:
        filename = os.path.basename(file_path)
        lang_code = filename.split('_')[1].split('.')[0]
        
        try:
            with open(file_path, 'r', encoding='utf-8') as f:
                content = json.load(f)
            
            updated = False
            for key, value in NEW_KEYS.items():
                if key not in content:
                    # Use TR value for 'tr', otherwise EN value
                    if lang_code == 'tr':
                        content[key] = TR_VALUES.get(key, value)
                    elif lang_code == 'en':
                        content[key] = value
                    else:
                         # For other languages, use English as fallback 
                         # (Ideally would translate, but for now EN is safe placeholder)
                        content[key] = value 
                    updated = True
                else: 
                     # Update placeholders just in case
                     if "@" + key in content:
                        pass
            
            if updated:
                with open(file_path, 'w', encoding='utf-8') as f:
                    # Ensure indent=2 ensure consistent formatting
                    json.dump(content, f, indent=2, ensure_ascii=False)
                print(f"Updated {filename}")
            else:
                print(f"Skipped {filename} (all keys present)")
                
        except Exception as e:
            print(f"Error processing {filename}: {e}")

if __name__ == "__main__":
    update_arb_files()
