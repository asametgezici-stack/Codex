# -*- coding: utf-8 -*-
import json
import os

arb_dir = r"c:\Projeler\Codex Surumler Kaynak Dosyalar\Codex_V3.1.13+42_Mac\lib\l10n"

# Translations for all 60 supported languages
translations = {
    "tr": {
        "pulseSixtyLanguagesLiterature": "60 Dilde Edebiyat",
        "pulseAudioStoriesAndNarration": "Sesli Hikaye & Anlatı",
        "pulseInteractiveAndCoAuthored": "İnteraktif & Çok Yazarlı",
        "pulseWriterAndReaderClubs": "Yazar & Okur Kulüpleri"
    },
    "en": {
        "pulseSixtyLanguagesLiterature": "Literature in 60 Languages",
        "pulseAudioStoriesAndNarration": "Audio Stories & Narration",
        "pulseInteractiveAndCoAuthored": "Interactive & Multi-Author",
        "pulseWriterAndReaderClubs": "Writer & Reader Clubs"
    },
    "de": {
        "pulseSixtyLanguagesLiterature": "Literatur in 60 Sprachen",
        "pulseAudioStoriesAndNarration": "Hörgeschichten & Erzählungen",
        "pulseInteractiveAndCoAuthored": "Interaktiv & Mehrere Autoren",
        "pulseWriterAndReaderClubs": "Autoren- & Leserclubs"
    },
    "fr": {
        "pulseSixtyLanguagesLiterature": "Littérature en 60 langues",
        "pulseAudioStoriesAndNarration": "Histoires audio et récits",
        "pulseInteractiveAndCoAuthored": "Interactif et multi-auteurs",
        "pulseWriterAndReaderClubs": "Clubs d'écrivains et de lecteurs"
    },
    "es": {
        "pulseSixtyLanguagesLiterature": "Literatura en 60 idiomas",
        "pulseAudioStoriesAndNarration": "Historias de audio y narraciones",
        "pulseInteractiveAndCoAuthored": "Interactivo y multiautor",
        "pulseWriterAndReaderClubs": "Clubes de escritores y lectores"
    },
    "it": {
        "pulseSixtyLanguagesLiterature": "Letteratura in 60 lingue",
        "pulseAudioStoriesAndNarration": "Storie audio e narrazioni",
        "pulseInteractiveAndCoAuthored": "Interattivo e multiautore",
        "pulseWriterAndReaderClubs": "Club di scrittori e lettori"
    },
    "pt": {
        "pulseSixtyLanguagesLiterature": "Literatura em 60 idiomas",
        "pulseAudioStoriesAndNarration": "Histórias em áudio e narrações",
        "pulseInteractiveAndCoAuthored": "Interativo e multiautor",
        "pulseWriterAndReaderClubs": "Clubes de escritores e leitores"
    },
    "ru": {
        "pulseSixtyLanguagesLiterature": "Литература на 60 языках",
        "pulseAudioStoriesAndNarration": "Аудиоистории и озвучка",
        "pulseInteractiveAndCoAuthored": "Интерактив и соавторство",
        "pulseWriterAndReaderClubs": "Клубы авторов и читателей"
    },
    "zh": {
        "pulseSixtyLanguagesLiterature": "60种语言的文学作品",
        "pulseAudioStoriesAndNarration": "有声故事与旁白",
        "pulseInteractiveAndCoAuthored": "互动与多作者共创",
        "pulseWriterAndReaderClubs": "作家与读者俱乐部"
    },
    "hi": {
        "pulseSixtyLanguagesLiterature": "60 भाषाओं में साहित्य",
        "pulseAudioStoriesAndNarration": "ऑडियो कहानियां और वर्णन",
        "pulseInteractiveAndCoAuthored": "इंटरैक्टिव और बहु-लेखक",
        "pulseWriterAndReaderClubs": "लेखक और पाठक क्लब"
    },
    "ja": {
        "pulseSixtyLanguagesLiterature": "60言語の文学",
        "pulseAudioStoriesAndNarration": "オーディオストーリー＆朗読",
        "pulseInteractiveAndCoAuthored": "インタラクティブ＆共著",
        "pulseWriterAndReaderClubs": "作家＆読者クラブ"
    },
    "ko": {
        "pulseSixtyLanguagesLiterature": "60개 언어의 문학",
        "pulseAudioStoriesAndNarration": "오디오 스토리 & 낭독",
        "pulseInteractiveAndCoAuthored": "인터랙티브 & 공동 저작",
        "pulseWriterAndReaderClubs": "작가 & 독자 클럽"
    },
    "ar": {
        "pulseSixtyLanguagesLiterature": "الأدب بـ 60 لغة",
        "pulseAudioStoriesAndNarration": "قصص صوتية وسرد",
        "pulseInteractiveAndCoAuthored": "تفاعلي ومتعدد المؤلفين",
        "pulseWriterAndReaderClubs": "نوادي الكتاب والقراء"
    },
    "id": {
        "pulseSixtyLanguagesLiterature": "Sastra dalam 60 Bahasa",
        "pulseAudioStoriesAndNarration": "Cerita Audio & Narasi",
        "pulseInteractiveAndCoAuthored": "Interaktif & Multi-Penulis",
        "pulseWriterAndReaderClubs": "Klub Penulis & Pembaca"
    },
    "fil": {
        "pulseSixtyLanguagesLiterature": "Panitikan sa 60 Wika",
        "pulseAudioStoriesAndNarration": "Mga Kwentong Audio at Salaysay",
        "pulseInteractiveAndCoAuthored": "Interactive at Maramihang May-akda",
        "pulseWriterAndReaderClubs": "Mga Samahan ng Manunulat at Mambabasa"
    },
    "vi": {
        "pulseSixtyLanguagesLiterature": "Văn học bằng 60 ngôn ngữ",
        "pulseAudioStoriesAndNarration": "Truyện âm thanh & Lời kể",
        "pulseInteractiveAndCoAuthored": "Tương tác & Đồng tác giả",
        "pulseWriterAndReaderClubs": "Câu lạc bộ Tác giả & Độc giả"
    },
    "th": {
        "pulseSixtyLanguagesLiterature": "วรรณกรรมใน 60 ภาษา",
        "pulseAudioStoriesAndNarration": "เรื่องเล่าเสียงและการบรรยาย",
        "pulseInteractiveAndCoAuthored": "อินเทอร์แอคทีฟและหลายนักเขียน",
        "pulseWriterAndReaderClubs": "ชมรมนักเขียนและนักอ่าน"
    },
    "ms": {
        "pulseSixtyLanguagesLiterature": "Kesusasteraan dalam 60 Bahasa",
        "pulseAudioStoriesAndNarration": "Cerita Audio & Narasi",
        "pulseInteractiveAndCoAuthored": "Interaktif & Pelbagai Penulis",
        "pulseWriterAndReaderClubs": "Kelab Penulis & Pembaca"
    },
    "az": {
        "pulseSixtyLanguagesLiterature": "60 Dildə Ədəbiyyat",
        "pulseAudioStoriesAndNarration": "Səsli Hekayə və Nəql",
        "pulseInteractiveAndCoAuthored": "İnteraktiv və Çoxmüəllifli",
        "pulseWriterAndReaderClubs": "Yazıçı və Oxucu Klubları"
    },
    "uz": {
        "pulseSixtyLanguagesLiterature": "60 tilda adabiyot",
        "pulseAudioStoriesAndNarration": "Ovozli hikoyalar va hikoya qilish",
        "pulseInteractiveAndCoAuthored": "Interaktiv va ko'p muallifli",
        "pulseWriterAndReaderClubs": "Yozuvchilar va kitobxonlar klublari"
    },
    "kk": {
        "pulseSixtyLanguagesLiterature": "60 тілдегі әдебиет",
        "pulseAudioStoriesAndNarration": "Аудио әңгімелер және баяндау",
        "pulseInteractiveAndCoAuthored": "Интерактивті және көп авторлы",
        "pulseWriterAndReaderClubs": "Жазушылар мен оқырмандар клубтары"
    },
    "ky": {
        "pulseSixtyLanguagesLiterature": "60 тилдеги адабият",
        "pulseAudioStoriesAndNarration": "Аудио аңгемелер жана баяндоо",
        "pulseInteractiveAndCoAuthored": "Интерактивдүү жана көп авторлуу",
        "pulseWriterAndReaderClubs": "Жазуучулар жана окурмандар клубдары"
    },
    "tk": {
        "pulseSixtyLanguagesLiterature": "60 dilde edebiýat",
        "pulseAudioStoriesAndNarration": "Sesli hekaýalar we gürrüň bermek",
        "pulseInteractiveAndCoAuthored": "Interaktiw we köp awtorly",
        "pulseWriterAndReaderClubs": "Ýazyjylar we okyjylar klublary"
    },
    "ka": {
        "pulseSixtyLanguagesLiterature": "ლიტერატურა 60 ენაზე",
        "pulseAudioStoriesAndNarration": "აუდიო ისტორიები და თხრობა",
        "pulseInteractiveAndCoAuthored": "ინტერაქტიული და მრავალავტორიანი",
        "pulseWriterAndReaderClubs": "მწერალთა და მკითხველთა კლუბები"
    },
    "pl": {
        "pulseSixtyLanguagesLiterature": "Literatura w 60 językach",
        "pulseAudioStoriesAndNarration": "Opowiadania audio i narracja",
        "pulseInteractiveAndCoAuthored": "Interaktywne i wieloautorskie",
        "pulseWriterAndReaderClubs": "Kluby pisarzy i czytelników"
    },
    "nl": {
        "pulseSixtyLanguagesLiterature": "Literatuur in 60 talen",
        "pulseAudioStoriesAndNarration": "Audioverhalen & Vertelling",
        "pulseInteractiveAndCoAuthored": "Interactief & Meerdere auteurs",
        "pulseWriterAndReaderClubs": "Schrijvers- & Lezersclubs"
    },
    "sv": {
        "pulseSixtyLanguagesLiterature": "Litteratur på 60 språk",
        "pulseAudioStoriesAndNarration": "Ljudberättelser & Berättande",
        "pulseInteractiveAndCoAuthored": "Interaktivt & Flera författare",
        "pulseWriterAndReaderClubs": "Författar- & Läsklubbar"
    },
    "nb": {
        "pulseSixtyLanguagesLiterature": "Litteratur på 60 språk",
        "pulseAudioStoriesAndNarration": "Lydhistorier og fortellinger",
        "pulseInteractiveAndCoAuthored": "Interaktivt og flere forfattere",
        "pulseWriterAndReaderClubs": "Forfatter- og leseklubber"
    },
    "da": {
        "pulseSixtyLanguagesLiterature": "Litteratur på 60 sprog",
        "pulseAudioStoriesAndNarration": "Lydhistorier og fortælling",
        "pulseInteractiveAndCoAuthored": "Interaktivt og flere forfattere",
        "pulseWriterAndReaderClubs": "Forfatter- og læseklubber"
    },
    "fi": {
        "pulseSixtyLanguagesLiterature": "Kirjallisuutta 60 kielellä",
        "pulseAudioStoriesAndNarration": "Äänitarinat ja kerronta",
        "pulseInteractiveAndCoAuthored": "Interaktiivinen ja useita kirjoittajia",
        "pulseWriterAndReaderClubs": "Kirjailija- ja lukijakerhot"
    },
    "cs": {
        "pulseSixtyLanguagesLiterature": "Literatura v 60 jazycích",
        "pulseAudioStoriesAndNarration": "Audiopříběhy a vyprávění",
        "pulseInteractiveAndCoAuthored": "Interaktivní a spoluautorské",
        "pulseWriterAndReaderClubs": "Kluby spisovatelů a čtenářů"
    },
    "ro": {
        "pulseSixtyLanguagesLiterature": "Literatură în 60 de limbi",
        "pulseAudioStoriesAndNarration": "Povești audio și narațiuni",
        "pulseInteractiveAndCoAuthored": "Interactiv și multiautor",
        "pulseWriterAndReaderClubs": "Cluburi de scriitori și cititori"
    },
    "hu": {
        "pulseSixtyLanguagesLiterature": "Irodalom 60 nyelven",
        "pulseAudioStoriesAndNarration": "Hangos történetek és elbeszélés",
        "pulseInteractiveAndCoAuthored": "Interaktív és több szerzős",
        "pulseWriterAndReaderClubs": "Írói és olvasói klubok"
    },
    "el": {
        "pulseSixtyLanguagesLiterature": "Λογοτεχνία σε 60 γλώσσες",
        "pulseAudioStoriesAndNarration": "Ηχητικές ιστορίες και αφήγηση",
        "pulseInteractiveAndCoAuthored": "Διαδραστικό και πολυσυγγραφικό",
        "pulseWriterAndReaderClubs": "Λέσχες συγγραφέων και αναγνωστών"
    },
    "he": {
        "pulseSixtyLanguagesLiterature": "ספרות ב-60 שפות",
        "pulseAudioStoriesAndNarration": "סיפורי שמע וקריינות",
        "pulseInteractiveAndCoAuthored": "אינטראקטיבי ומרובה מחברים",
        "pulseWriterAndReaderClubs": "מועדוני סופרים וקוראים"
    },
    "bn": {
        "pulseSixtyLanguagesLiterature": "৬০টি ভাষায় সাহিত্য",
        "pulseAudioStoriesAndNarration": "অডিও গল্প ও বর্ণনা",
        "pulseInteractiveAndCoAuthored": "ইন্টারেক্টিভ ও বহু-লেখক",
        "pulseWriterAndReaderClubs": "লেখক ও পাঠক ক্লাব"
    },
    "ur": {
        "pulseSixtyLanguagesLiterature": "60 زبانوں میں ادب",
        "pulseAudioStoriesAndNarration": "آڈیو کہانیاں اور بیان",
        "pulseInteractiveAndCoAuthored": "انٹرایکٹو اور کثیر المصنفین",
        "pulseWriterAndReaderClubs": "مصنفین اور قارئین کے کلب"
    },
    "fa": {
        "pulseSixtyLanguagesLiterature": "ادبیات به ۶۰ زبان",
        "pulseAudioStoriesAndNarration": "داستان‌های صوتی و روایت",
        "pulseInteractiveAndCoAuthored": "تعاملی و چند نویسنده‌ای",
        "pulseWriterAndReaderClubs": "باشگاه‌های نویسندگان و خوانندگان"
    },
    "uk": {
        "pulseSixtyLanguagesLiterature": "Література 60 мовами",
        "pulseAudioStoriesAndNarration": "Аудіоісторії та оповідання",
        "pulseInteractiveAndCoAuthored": "Інтерактивні та співавторські",
        "pulseWriterAndReaderClubs": "Клуби авторів та читачів"
    },
    "my": {
        "pulseSixtyLanguagesLiterature": "ဘာသာစကား ၆၀ ဖြင့် စာပေ",
        "pulseAudioStoriesAndNarration": "အသံဇာတ်လမ်းများနှင့် ဇာတ်ကြောင်းပြောပြခြင်း",
        "pulseInteractiveAndCoAuthored": "အပြန်အလှန်တုံ့ပြန်မှုနှင့် စာရေးဆရာပေါင်းစုံ",
        "pulseWriterAndReaderClubs": "စာရေးဆရာနှင့် စာဖတ်သူကလပ်များ"
    },
    "km": {
        "pulseSixtyLanguagesLiterature": "អក្សរសិល្ប៍ជា ៦០ ភាសា",
        "pulseAudioStoriesAndNarration": "រឿងជាសំឡេង និងការនិទាន",
        "pulseInteractiveAndCoAuthored": "អន្តរកម្ម និងអ្នកនិពន្ធច្រើនរូប",
        "pulseWriterAndReaderClubs": "ក្លឹបអ្នកនិពន្ធ និងអ្នកអាន"
    },
    "pa": {
        "pulseSixtyLanguagesLiterature": "60 ਭਾਸ਼ਾਵਾਂ ਵਿੱਚ ਸਾਹਿਤ",
        "pulseAudioStoriesAndNarration": "ਆਡੀਓ ਕਹਾਣੀਆਂ ਅਤੇ ਬਿਰਤਾਂਤ",
        "pulseInteractiveAndCoAuthored": "ਇੰਟਰਐਕਟਿਵ ਅਤੇ ਬਹੁ-ਲੇਖਕ",
        "pulseWriterAndReaderClubs": "ਲੇਖਕ ਅਤੇ ਪਾਠਕ ਕਲੱਬ"
    },
    "mr": {
        "pulseSixtyLanguagesLiterature": "६० भाषांमध्ये साहित्य",
        "pulseAudioStoriesAndNarration": "ऑडिओ कथा आणि कथन",
        "pulseInteractiveAndCoAuthored": "परस्परसंवादी आणि बहु-लेखक",
        "pulseWriterAndReaderClubs": "लेखक आणि वाचक क्लब"
    },
    "te": {
        "pulseSixtyLanguagesLiterature": "60 భాషల్లో సాహిత్యం",
        "pulseAudioStoriesAndNarration": "ఆడియో కథలు & వ్యాఖ్యానం",
        "pulseInteractiveAndCoAuthored": "ఇంటరాక్టివ్ & బహుళ రచయితలు",
        "pulseWriterAndReaderClubs": "రచయితలు & పాఠకుల క్లబ్‌లు"
    },
    "ta": {
        "pulseSixtyLanguagesLiterature": "60 மொழிகளில் இலக்கியம்",
        "pulseAudioStoriesAndNarration": "ஆடியோ கதைகள் & விவரிப்பு",
        "pulseInteractiveAndCoAuthored": "ஊடாடும் & பல எழுத்தாளர்கள்",
        "pulseWriterAndReaderClubs": "எழுத்தாளர்கள் & வாசகர்கள் கிளப்புகள்"
    },
    "gu": {
        "pulseSixtyLanguagesLiterature": "60 ભાષાઓમાં સાહિત્ય",
        "pulseAudioStoriesAndNarration": "ઓડિયો વાર્તાઓ અને વર્ણન",
        "pulseInteractiveAndCoAuthored": "ઇન્ટરેક્ટિવ અને બહુ-લેખક",
        "pulseWriterAndReaderClubs": "લેખક અને વાચક ક્લબ"
    },
    "kn": {
        "pulseSixtyLanguagesLiterature": "60 ಭಾಷೆಗಳಲ್ಲಿ ಸಾಹಿತ್ಯ",
        "pulseAudioStoriesAndNarration": "ಆಡಿಯೋ ಕಥೆಗಳು ಮತ್ತು ನಿರೂಪಣೆ",
        "pulseInteractiveAndCoAuthored": "ಸಂವಾದಾತ್ಮಕ ಮತ್ತು ಬಹು ಲೇಖಕರು",
        "pulseWriterAndReaderClubs": "ಲೇಖಕ ಮತ್ತು ಓದುಗರ ಕ್ಲಬ್‌ಗಳು"
    },
    "ml": {
        "pulseSixtyLanguagesLiterature": "60 ഭാഷകളിൽ സാഹിത്യം",
        "pulseAudioStoriesAndNarration": "ഓഡിയോ കഥകളും ആഖ്യാനവും",
        "pulseInteractiveAndCoAuthored": "ഇന്ററാക്ടീവ് & മൾട്ടി-ഓതർ",
        "pulseWriterAndReaderClubs": "എഴുത്തുകാരുടെയും വായനക്കാരുടെയും ക്ലബ്ബുകൾ"
    },
    "sw": {
        "pulseSixtyLanguagesLiterature": "Fasihi katika Lugha 60",
        "pulseAudioStoriesAndNarration": "Hadithi za Sauti na Simulizi",
        "pulseInteractiveAndCoAuthored": "Muingiliano na Waandishi Wengi",
        "pulseWriterAndReaderClubs": "Vilabu vya Waandishi na Wasomaji"
    },
    "ha": {
        "pulseSixtyLanguagesLiterature": "Adabi a cikin Harsuna 60",
        "pulseAudioStoriesAndNarration": "Labarun Audio da Labari",
        "pulseInteractiveAndCoAuthored": "Mu'amala da Marubuta Da Yawa",
        "pulseWriterAndReaderClubs": "Kungiyoyin Marubuta da Masu Karatu"
    },
    "yo": {
        "pulseSixtyLanguagesLiterature": "Litireso ni Awon Ede 60",
        "pulseAudioStoriesAndNarration": "Awon Itan Ohun ati Itan",
        "pulseInteractiveAndCoAuthored": "Ibanisoro ati Olukowe Pupo",
        "pulseWriterAndReaderClubs": "Awon Egbe Olukowe ati Oluka"
    },
    "am": {
        "pulseSixtyLanguagesLiterature": "ስነ-ጽሁፍ በ60 ቋንቋዎች",
        "pulseAudioStoriesAndNarration": "የድምጽ ታሪኮች እና ትረካዎች",
        "pulseInteractiveAndCoAuthored": "ተግባራዊ እና ባለብዙ-ደራሲ",
        "pulseWriterAndReaderClubs": "የደራሲያን እና የአንባቢዎች ክለቦች"
    },
    "af": {
        "pulseSixtyLanguagesLiterature": "Letterkunde in 60 Tale",
        "pulseAudioStoriesAndNarration": "Oudiostories en Vertellings",
        "pulseInteractiveAndCoAuthored": "Interaktief en Veelvuldige Outeurs",
        "pulseWriterAndReaderClubs": "Skrywers- en Lesersklubs"
    },
    "sr": {
        "pulseSixtyLanguagesLiterature": "Књижевност на 60 језика",
        "pulseAudioStoriesAndNarration": "Аудио приче и нарација",
        "pulseInteractiveAndCoAuthored": "Интерактивно и више аутора",
        "pulseWriterAndReaderClubs": "Клубови писаца и читалаца"
    },
    "hr": {
        "pulseSixtyLanguagesLiterature": "Književnost na 60 jezika",
        "pulseAudioStoriesAndNarration": "Audio priče i naracija",
        "pulseInteractiveAndCoAuthored": "Interaktivno i višeautorsko",
        "pulseWriterAndReaderClubs": "Klubovi pisaca i čitatelja"
    },
    "bs": {
        "pulseSixtyLanguagesLiterature": "Književnost na 60 jezika",
        "pulseAudioStoriesAndNarration": "Audio priče i naracija",
        "pulseInteractiveAndCoAuthored": "Interaktivno i višeautorsko",
        "pulseWriterAndReaderClubs": "Klubovi pisaca i čitalaca"
    },
    "bg": {
        "pulseSixtyLanguagesLiterature": "Литература на 60 езика",
        "pulseAudioStoriesAndNarration": "Аудио истории и разкази",
        "pulseInteractiveAndCoAuthored": "Интерактивно и многоавторско",
        "pulseWriterAndReaderClubs": "Клубове за писатели и читатели"
    },
    "sq": {
        "pulseSixtyLanguagesLiterature": "Letërsi në 60 Gjuhë",
        "pulseAudioStoriesAndNarration": "Tregime me Zë dhe Rrëfime",
        "pulseInteractiveAndCoAuthored": "Interaktive dhe me Shumë Autorë",
        "pulseWriterAndReaderClubs": "Klube të Shkrimtarëve dhe Lexuesve"
    },
    "sk": {
        "pulseSixtyLanguagesLiterature": "Literatúra v 60 jazykoch",
        "pulseAudioStoriesAndNarration": "Zvukové príbehy a rozprávanie",
        "pulseInteractiveAndCoAuthored": "Interaktívne a viacautorské",
        "pulseWriterAndReaderClubs": "Kluby spisovateľov a čitateľov"
    },
    "sl": {
        "pulseSixtyLanguagesLiterature": "Literatura v 60 jezikih",
        "pulseAudioStoriesAndNarration": "Zvočne zgodbe in pripovedovanje",
        "pulseInteractiveAndCoAuthored": "Interaktivno in večavtorsko",
        "pulseWriterAndReaderClubs": "Klubi pisateljev in bralcev"
    }
}

updated_count = 0
for lang, keys_dict in translations.items():
    file_path = os.path.join(arb_dir, f"app_{lang}.arb")
    if not os.path.exists(file_path):
        print(f"Warning: {file_path} not found!")
        continue
    
    with open(file_path, "r", encoding="utf-8") as f:
        data = json.load(f)
    
    # Add new keys
    for k, v in keys_dict.items():
        data[k] = v
    
    with open(file_path, "w", encoding="utf-8") as f:
        json.dump(data, f, ensure_ascii=False, indent=2)
    
    updated_count += 1

print(f"Successfully added pulse keys to {updated_count} ARB files.")
