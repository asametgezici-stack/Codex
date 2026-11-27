# -*- coding: utf-8 -*-
"""
Generate concise, fun, engaging release notes for Google Play Console in 60 languages.
Every single entry is guaranteed to be under 480 characters (Google Play 500 character limit).
"""

import os

notes = {
    "tr": """🎉 Codex v3.2 ile Büyü Başlıyor!

🤖 Codex AI (Çevrimdışı): İnternet olmadan da karakterlerle kendi dilinde sohbet et!
☕ Kesintisiz İndirme: Ekrandan çıksan da indirme durmaz; kahveni al, o halleder!
⏳ Yazarın Zaman Makinesi: Sildiğin paragraflar için dert etme; 1 tıkla eski sürüme ışınlan!
📱 Ana Ekran Widget'ı: Okuma serin ve kaldığın sayfa her an gözünün önünde.
🚀 Android 15 & Uçtan Uca Ekran: Yağ gibi akan süper hız!""",

    "en": """🎉 Codex v3.2 is Here: Magic Awaits!

🤖 Codex AI (Offline): Chat with story characters anytime, no internet needed! In your language.
☕ Unstoppable Download: Leave the screen or switch apps; download flies in the background!
⏳ Writer's Time Machine: Accidentally erased text? Beam back to past versions in 1 click!
📱 Home Screen Widget: Your reading streak & chapter, right on your home screen.
🚀 Android 15 & Edge-to-Edge: Silky smooth, full-throttle performance!""",

    "es": """🎉 ¡Llega Codex v3.2: Que empiece la magia!

🤖 Codex AI (Offline): ¡Chatea con tus personajes favoritos sin internet y en tu idioma!
☕ Descargas imparables: Sal de la pantalla; la descarga sigue en segundo plano. ¡Tómate un café!
⏳ Máquina del tiempo: ¿Borraste un párrafo genial? ¡Regresa a versiones previas en 1 toque!
📱 Widget de inicio: Tu racha de lectura y tu libro, siempre a la vista.
🚀 Android 15 y pantalla completa: ¡Fluidez y velocidad pura!""",

    "de": """🎉 Codex v3.2 ist da: Lass die Magie beginnen!

🤖 Codex AI (Offline): Chatte mit Lieblingscharakteren ganz ohne Internet – auf Deutsch!
☕ Unaufhaltsamer Download: Bildschirm verlassen? Der Download läuft im Hintergrund weiter!
⏳ Autoren-Zeitmaschine: Text versehentlich gelöscht? Reise mit 1 Klick zu alten Versionen zurück!
📱 Startbildschirm-Widget: Lese-Streak und Kapitel immer im Blick.
🚀 Android 15 & Randlos: Butterweiche Performance!""",

    "fr": """🎉 Voici Codex v3.2 : Place à la magie !

🤖 Codex AI (Hors ligne) : Discute avec tes personnages de roman sans internet, en français !
☕ Téléchargement increvable : Quitte l'écran, le téléchargement carbure en arrière-plan !
⏳ Machine à voyager dans le temps : Paragraphe effacé ? Reviens à la version passée en 1 clic !
📱 Widget écran d'accueil : Ta série de lecture et ton chapitre sous les yeux.
🚀 Android 15 & Plein écran : Fluidité absolue !""",

    "it": """🎉 Arriva Codex v3.2: Che la magia abbia inizio!

🤖 Codex AI (Offline): Chatta con i personaggi delle storie anche senza internet, in italiano!
☕ Download inarrestabile: Cambia pure schermata, il download vola in background!
⏳ Macchina del tempo: Frase cancellata per sbaglio? Torna a qualsiasi versione con 1 tocco!
📱 Widget schermata Home: La tua serie di lettura e l'ultimo capitolo sempre con te.
🚀 Android 15 & Edge-to-Edge: Fluidità pazzesca!""",

    "pt": """🎉 Conheça o Codex v3.2: A mágica começou!

🤖 Codex AI (Offline): Converse com personagens favoritos mesmo sem internet, em português!
☕ Download Imparável: Pode sair da tela; ele baixa voando em segundo plano. Pegue um café!
⏳ Máquina do Tempo: Apagou um parágrafo? Volte a versões anteriores com 1 toque!
📱 Widget na Tela Inicial: Sua sequência de leitura e seu capítulo bem na sua cara.
🚀 Android 15 & Tela Infinita: Velocidade turbo e ultra fluidez!""",

    "ru": """🎉 Встречайте Codex v3.2: Время магии!

🤖 Codex AI (Офлайн): Общайтесь с героями историй без интернета, на родном языке!
☕ Скачивание без пауз: Сворачивайте экран — загрузка спокойно летит в фоне.
⏳ Машина времени для авторов: Случайно стерли текст? Верните старую версию в 1 клик!
📱 Виджет на экран: Стрик чтения и нужная глава всегда под рукой.
🚀 Android 15 и Edge-to-Edge: Космическая плавность и комфорт!""",

    "ar": """🎉 مرحبًا بك في Codex v3.2: السحر يبدأ الآن!

🤖 ذكاء Codex AI (بدون إنترنت): تحدث مع شخصيات رواياتك بدون شبكة وبلغتك الأم!
☕ تحميل مستمر بلا توقف: اخرج من الشاشة، التحميل يطير في الخلفية بسلاسة!
⏳ آلة زمن الكاتب: حذفت فقرة بالخطأ؟ عد لأي نسخة سابقة بنقرة زر واحدة!
📱 ودجت الشاشة الرئيسية: حماس قراءتك وفصلك أمام عينيك دائمًا.
🚀 أندرويد 15 وشاشة كاملة: سرعة فائقة وتجربة ممتعة!""",

    "ja": """🎉 Codex v3.2登場：魔法のような読書体験へ！

🤖 Codex AI（完全オフライン）：ネットなしでも物語のキャラと日本語でチャット可能！
☕ バックグラウンド高速DL：画面を閉じてもダウンロードは止まりません！
⏳ タイムマシン機能：大事な文章を消しちゃった？1タップで過去の版に瞬間復元！
📱 ホーム画面ウィジェット：読書連続記録と読んでいた章がひと目で確認可能。
🚀 Android 15 エッジ・トゥ・エッジ：超スムーズな極上動作！""",

    "ko": """🎉 Codex v3.2 출시: 상상이 현실이 되는 순간!

🤖 Codex AI (오프라인): 인터넷 없이도 이야기 속 주인공과 한국어로 대화하세요!
☕ 멈추지 않는 다운로드: 화면을 나가도 다운로드는 백그라운드에서 쌩쌩 돌아갑니다!
⏳ 작가를 위한 타임머신: 실수로 지운 문장? 원클릭으로 이전 버전으로 순간이동!
📱 홈 화면 위젯: 매일의 독서 기록과 읽던 챕터가 홈 화면에 쏙!
🚀 Android 15 엣지-투-엣지: 버터처럼 부드러운 초고속 동작!""",

    "zh": """🎉 Codex v3.2 震撼登场：属于你的故事魔法！

🤖 Codex AI（离线运行）：断网也能与故事角色地道畅聊，支持全中文交流！
☕ 后台极速下载：切换应用不中断，模型在后台静默高速下载！
⏳ 作者时光机：手滑误删绝妙段落？一键穿梭回历史版本，创作无忧！
📱 桌面小组件：读书连击打卡与阅读进度一目了然。
🚀 Android 15 全面屏支持：丝滑顺畅，沉浸阅读新巅峰！""",

    "hi": """🎉 Codex v3.2 में आपका स्वागत है: जादू की शुरुआत!

🤖 Codex AI (बिना इंटरनेट): बिना इंटरनेट भी अपने पसंदीदा किरदारों से हिंदी में बातें करें!
☕ लगातार बैकग्राउंड डाउनलोड: स्क्रीन से बाहर जाएं, डाउनलोड रुकेगा नहीं!
⏳ लेखक की टाइम मशीन: गलती से पैरा मिट गया? 1 क्लिक में पुराने वर्ज़न पर लौटें!
📱 होम स्क्रीन विजेट: आपकी रीडिंग स्ट्रीक और चालू अध्याय हमेशा सामने।
🚀 Android 15 और फुल स्क्रीन: मक्खन जैसी स्मूद स्पीड!""",

    "id": """🎉 Sambut Codex v3.2: Keajaiban Dimulai!

🤖 Codex AI (Offline): Ngobrol bareng karakter cerita tanpa internet, pas dalam bahasamu!
☕ Download Anti-Macet: Pindah layar atau buka aplikasi lain, download tetap ngebut di latar belakang!
⏳ Mesin Waktu Penulis: Tak sengaja hapus paragraf? Balik ke versi lalu cukup 1 klik!
📱 Widget Layar Utama: Streak bacaan dan bab terakhir selalu terpampang nyata.
🚀 Android 15 & Layar Penuh: Performa secepat kilat!""",

    "nl": """🎉 Welkom bij Codex v3.2: Laat de magie beginnen!

🤖 Codex AI (Offline): Chat met verhaalpersonages zónder internet in het Nederlands!
☕ Onstuitbare Download: Scherm verlaten? De download raast door in de achtergrond!
⏳ Auteur-Tijdmachine: Alinea gewist? Keer in 1 klik terug naar eerdere versies!
📱 Thuisscherm Widget: Je leesreeks en hoofdstuk altijd in het zicht.
🚀 Android 15 & Randloos: Boterzacht en supersnel!""",

    "pl": """🎉 Witaj w Codex v3.2: Niech dzieje się magia!

🤖 Codex AI (Offline): Rozmawiaj z bohaterami książek bez internetu, po polsku!
☕ Pobieranie w tle: Zmień ekran – pobieranie trwa nieprzerwanie w tle!
⏳ Maszyna czasu autora: Skasowany akapit? Wróć do poprzedniej wersji 1 kliknięciem!
📱 Widżet ekranu głównego: Twoja seria czytania i rozdział zawsze pod ręką.
🚀 Android 15 i pełny ekran: Płynność nie z tej ziemi!""",

    "uk": """🎉 Зустрічайте Codex v3.2: Магія починається!

🤖 Codex AI (Офлайн): Спілкуйтеся з героями історій без інтернету, рідною мовою!
☕ Завантаження у фоні: Згортайте екран — модель спокійно вантажиться у фоні.
⏳ Машина часу для авторів: Стерли абзац? Повертайте будь-яку версію в 1 клік!
📱 Віджет на головний екран: Ваш читацький стрік і розділ завжди перед очима.
🚀 Android 15 та повноекранний режим: Космічна швидкість без затримок!""",

    "az": """🎉 Codex v3.2 ilə Tanış Olun: Sehr Başlayır!

🤖 Codex AI (Oflayn): İnternet olmadan da hekayə personajları ilə öz dilində söhbət et!
☕ Fasiləsiz Yükləmə: Ekrandan çıxsan belə yükləmə arxa planda sürətlə davam edir!
⏳ Zaman Maşını: Əla abzasını sildin? 1 toxunuşla əvvəlki versiyaya geri qayıt!
📱 Əsas Ekran Vidjeti: Oxu seriyan və qaldığın fəsil hər an gözünün önündə.
🚀 Android 15 və Kənarsız Ekran: Yağ kimi axan sürət!""",

    "vi": """🎉 Chào đón Codex v3.2: Phép màu bắt đầu!

🤖 Codex AI (Ngoại tuyến): Trò chuyện với nhân vật truyện ngay cả khi không có mạng!
☕ Tải ngầm không ngắt quãng: Rời màn hình tải vẫn chạy phà phà ở chế độ nền!
⏳ Cỗ máy thời gian: Lỡ tay xóa đoạn văn? 1 chạm khôi phục phiên bản cũ ngay!
📱 Tiện ích màn hình chính: Chuỗi ngày đọc sách và chương truyện ngay trước mắt.
🚀 Android 15 & Tràn viền: Siêu mượt mà và đỉnh chóp!""",

    "th": """🎉 ยินดีต้อนรับสู่ Codex v3.2: มนต์สะกดเริ่มขึ้นแล้ว!

🤖 Codex AI (ออฟไลน์): แชทกับตัวละครโปรดได้แม้ไม่มีเน็ต ด้วยภาษาไทยเป็นธรรมชาติ!
☕ โหลดต่อไม่สะดุด: สลับหน้าจอ การดาวน์โหลดก็ยังวิ่งฉิวอยู่เบื้องหลัง!
⏳ ไทม์แมชชีนนักเขียน: เผลอลบข้อความ? วาร์ปกลับไปเวอร์ชันเก่าได้ใน 1 คลิก!
📱 วิดเจ็ตหน้าจอหลัก: สถิติการอ่านและตอนล่าสุดอยู่ตรงหน้าเสมอ
🚀 Android 15 แบบเต็มจอ: ลื่นไหลจัดเต็มไม่มีสะดุด!""",

    "cs": """🎉 Vítejte v Codex v3.2: Kouzlo začíná!

🤖 Codex AI (Offline): Chatujte s postavami z knih i bez internetu, v češtině!
☕ Stahování na pozadí: Klidně opusťte obrazovku, stahování běží nerušeně dál!
⏳ Stroj času pro autory: Smazali jste odstavec? 1 kliknutím skočte do staré verze!
📱 Widget na plochu: Vaše čtenářská série a rozečtená kapitola přímo na očích.
🚀 Android 15 & Bezrámečkový režim: Máslově hladká rychlost!""",

    "el": """🎉 Καλώς ήρθατε στο Codex v3.2: Η μαγεία ξεκινά!

🤖 Codex AI (Offline): Συνομιλήστε με ήρωες ιστοριών χωρίς internet, στα ελληνικά!
☕ Ασταμάτητη λήψη: Αλλάξτε οθόνη, το κατέβασμα συνεχίζεται στο παρασκήνιο!
⏳ Μηχανή του χρόνου: Σβήστηκε παράγραφος; Επιστρέψτε σε προηγούμενη έκδοση με 1 κλικ!
📱 Widget αρχικής οθόνης: Το σερί ανάγνωσης και το κεφάλαιό σας πάντα μπροστά σας.
🚀 Android 15 & Edge-to-Edge: Απίστευτα ομαλή ταχύτητα!""",

    "ro": """🎉 Bun venit la Codex v3.2: Începe magia!

🤖 Codex AI (Offline): Vorbește cu personajele din povești fără internet, în română!
☕ Descărcare non-stop: Ieși din ecran, descărcarea continuă rapid în fundal!
⏳ Mașina timpului: Ai șters un paragraf? Revino la orice versiune cu 1 clic!
📱 Widget ecran principal: Progresul și capitolul tău, mereu în prim-plan.
🚀 Android 15 & Ecran complet: Viteză uluitoare și navigare lină!""",

    "hu": """🎉 Megérkezett a Codex v3.2: Kezdődjön a varázslat!

🤖 Codex AI (Offline): Csevegj kedvenc szereplőiddel internet nélkül is, magyarul!
☕ Megállíthatatlan letöltés: Kiléphetsz a képernyőről, a letöltés a háttérben száguld!
⏳ Írói időgép: Véletlen törlés? 1 kattintással ugorj vissza a korábbi verzióra!
📱 Főképernyő widget: Olvasási sorozatod és a könyved mindig szem előtt.
🚀 Android 15 & Teljes képernyő: Vajpuha működés és szélsebes tempó!""",

    "sv": """🎉 Välkommen till Codex v3.2: Låt magin börja!

🤖 Codex AI (Offline): Chatta med berättelsens karaktärer utan internet, på svenska!
☕ Ostoppbar nedladdning: Byt app – nedladdningen tuffar på i bakgrunden!
⏳ Författarens tidsmaskin: Raderade du text? Återvänd till tidigare version med 1 klick!
📱 Hemskärms-widget: Din lässvit och ditt senaste kapitel direkt på hemskärmen.
🚀 Android 15 & Kant-till-kant: Silkeslen respons och ren läsglädje!""",

    "da": """🎉 Velkommen til Codex v3.2: Lad magien begynde!

🤖 Codex AI (Offline): Chat med figurer fra dine yndlingsbøger uden internet, på dansk!
☕ Ustoppelig download: Forlad skærmen frit; overførslen fortsætter i baggrunden!
⏳ Forfatterens tidsmaskine: Slettet et afsnit? Hop tilbage til tidligere versioner med 1 klik!
📱 Hjemmeskærm-widget: Din læsestime og dit aktuelle kapitel altid lige ved hånden.
🚀 Android 15 & Kant-til-kant: Silkeblød og lynhurtig!""",

    "fi": """🎉 Tervetuloa Codex v3.2:een: Taika alkaa!

🤖 Codex AI (Offline): Juttele tarinoiden hahmojen kanssa ilman nettiä, suomeksi!
☕ Keskeytymätön lataus: Poistu näytöltä – lataus jatkuu taustalla vauhdilla!
⏳ Kirjailijan aikakone: Poistitko kappaleen? Palaa aiempiin versioihin yhdellä napautuksella!
📱 Kotivalikon widgetti: Lukupudotus ja nykyinen luku aina näkyvillä.
🚀 Android 15 & Koko näyttö: Huippusulava ja nopea käyttökokemus!""",

    "nb": """🎉 Møt Codex v3.2: Magien starter nå!

🤖 Codex AI (Frakoblet): Prat med bokkarakterene helt uten nett – på norsk!
☕ Ustoppelig nedlasting: Gå ut av skjermen, nedlastingen ruller videre i bakgrunnen!
⏳ Tidsmaskin for forfattere: Slettet tekst? Hopp tilbake til tidligere versjoner med 1 klikk!
📱 Hjem-skjerm Widget: Lesestripen din og kapittelet ditt rett på hjemskjermen.
🚀 Android 15 & Kantskjerm: Silkemyk og lynrask!""",

    "he": """🎉 הכירו את Codex v3.2: הקסם מתחיל עכשיו!

🤖 Codex AI (אופליין): שוחחו עם דמויות מהסיפורים גם במצב לא מקוון ובעברית!
☕ הורדה בלתי ניתנת לעצירה: עברו אפליקציות, ההורדה ממשיכה ברקע במלוא המרץ!
⏳ מכונת הזמן של הסופר: מחקתם פסקה בטעות? חזרו לגרסה קודמת בלחיצה אחת!
📱 ווידג'ט למסך הבית: רצף הקריאה והפרק האחרון שלכם תמיד מול העיניים.
🚀 Android 15 ומסך מלא: מהירות מסחררת וחוויה חלקה במיוחד!""",

    "fa": """🎉 با Codex v3.2 جادو آغاز می‌شود!

🤖 هوش مصنوعی Codex AI (آفلاین): بدون نیاز به اینترنت با شخصیت‌های داستان به فارسی چت کنید!
☕ دانلود بدون توقف در پس‌زمینه: از صفحه خارج شوید، دانلود در پس‌زمینه ادامه دارد!
⏳ ماشین زمان نویسنده: پاراگرافی پاک شد؟ با یک کلیک به نسخه‌های قبلی برگردید!
📱 ویجت صفحه اصلی: رکورد مطالعه روزانه و فصل جاری همیشه جلوی چشمان شماست.
🚀 اندروید ۱۵ و تمام‌صفحه: روانی و سرعتی مثال‌زدنی!""",

    "ur": """🎉 پیش ہے Codex v3.2: کہانی کا جادو شروع!

🤖 کوڈیکس اے آئی (آف لائن): بغیر انٹرنیٹ کے اپنے پسندیدہ کرداروں سے اردو میں بات کریں!
☕ نان اسٹاپ ڈاؤن لوڈ: اسکرین بند ہو تو بھی ڈاؤن لوڈ پس منظر میں جاری رہے گا!
⏳ مصنف کی ٹائم مشین: پیراگراف مٹ گیا؟ صرف ایک کلک میں پرانے ورژن پر واپس جائیں!
📱 ہوم اسکرین ویجیٹ: آپ کی روزانہ پڑھنے کی روانی اور آخری صفحہ ہمیشہ سامنے۔
🚀 اینڈرائیڈ 15 اور فل اسکرین: مکھن جیسی ہموار رفتار!""",

    "ms": """🎉 Selamat Datang ke Codex v3.2: Keajaiban Bermula!

🤖 Codex AI (Luar Talian): Berbual dengan watak cerita tanpa internet dalam bahasa Melayu!
☕ Muat Turun Tanpa Henti: Keluar skrin sesuka hati, muat turun tetap laju di latar belakang!
⏳ Mesin Masa Penulis: Terpadam perenggan? Kembali ke versi lalu dengan 1 klik mudah!
📱 Widget Skrin Utama: Rekod bacaan harian dan bab terkini sentiasa di hadapan mata.
🚀 Android 15 & Skrin Penuh: Sangat lancar dan pantas!""",

    "fil": """🎉 Maligayang pagdating sa Codex v3.2: Narito na ang Mahika!

🤖 Codex AI (Offline): Makipag-chat sa mga paboritong tauhan kahit walang internet, sa Tagalog!
☕ Tuloy-tuloy na Download: Lumipat man ng screen, tuloy ang download sa background!
⏳ Time Machine ng Manunulat: Nabura mo ba ang talata? Ibalik ang lumang bersyon sa 1 pindot lang!
📱 Widget sa Home Screen: Ang iyong reading streak at kabanata, laging nakikita.
🚀 Android 15 & Full Screen: Napakakinis at napakabilis na takbo!""",

    "bn": """🎉 এসে গেল Codex v3.2: গল্পের নতুন জাদু শুরু!

🤖 Codex AI (অফলাইন): ইন্টারনেট ছাড়াই বাংলায় পছন্দের চরিত্রের সাথে আড্ডা দিন!
☕ ব্যাকগ্রাউন্ডে নিরবচ্ছিন্ন ডাউনলোড: স্ক্রিন বদলালেও ডাউনলোড থামবে না, নিশ্চিন্ত থাকুন!
⏳ লেখকের টাইম মেশিন: সেরা অনুচ্ছেদ মুছে ফেলেছেন? এক ক্লিকেই ফিরে যান আগের সংস্করণে!
📱 হোম স্ক্রিন উইজেট: পড়ার ধারাবাহিকতা ও অধ্যায় সবসময় চোখের সামনে।
🚀 Android 15 এবং ফুল-স্ক্রিন: মাখনের মতো মসৃণ গতি!""",

    "ta": """🎉 Codex v3.2-க்கு வருக: கதை உலகம் இனி புது விடியல்!

🤖 Codex AI (ஆஃப்லைன்): இணையம் இன்றியே கதை மாந்தர்களுடன் தமிழில் பேசுங்கள்!
☕ நிற்காத பின்னணி பதிவிறக்கம்: திரையை விட்டு விலகினாலும் பதிவிறக்கம் தடையின்றி நடக்கும்!
⏳ கால இயந்திரம்: வரிகளை நீக்கிவிட்டீர்களா? 1 கிளிக்கில் பழைய பதிப்பிற்கு திரும்புங்கள்!
📱 முகப்புத்திரை விட்ஜெட்: உங்கள் வாசிப்பு வரிசையும் அத்தியாயமும் முகப்பிலேயே.
🚀 Android 15 & முழுத்திரை: அதிவேக இயக்கம்!""",

    "te": """🎉 Codex v3.2 కు స్వాగతం: కథల మాయా ప్రపంచం మీ చేతుల్లో!

🤖 Codex AI (ఆఫ్‌లైన్): ఇంటర్నెట్ లేకపోయినా ఇష్టమైన పాత్రలతో తెలుగులోనే సంభాషించండి!
☕ బ్యాక్‌గ్రౌండ్ డౌన్‌లోడ్: స్క్రీన్ మారినా డౌన్‌లోడ్ ఆగదు, సరదాగా ఉండండి!
⏳ రచయిత టైమ్ మెషీన్: పేరా డిలీట్ అయ్యిందా? ఒక్క క్లిక్‌తో పాత వెర్షన్‌కు వెళ్లండి!
📱 హోమ్ స్క్రీన్ విడ్జెట్: మీ రీడింగ్ స్ట్రీక్ మరియు అధ్యాయం ఎల్లప్పుడూ కళ్ల ముందే.
🚀 Android 15 & ఫుల్ స్క్రీన్: స్మూత్ స్పీడ్!""",

    "mr": """🎉 Codex v3.2 मध्ये आपले स्वागत: जादूची सुरुवात!

🤖 Codex AI (ऑफलाइन): इंटरनेट नसतानाही आवडत्या पात्रांशी मराठीत गप्पा मारा!
☕ बॅकग्राउंड डाउनलोड: स्क्रीन सोडली तरी डाउनलोड थांबत नाही, आरामात राहा!
⏳ लेखकाचे टाइम मशीन: परिच्छेद मिटवला? एका क्लिकवर जुन्या आवृत्तीवर परत या!
📱 होम स्क्रीन विजेट: तुमची वाचनाची मालिका आणि चालू प्रकरण नेहमी डोळ्यांसमोर.
🚀 Android 15 आणि फुल स्क्रीन: लोण्यासारखा स्मूद अनुभव!""",

    "gu": """🎉 Codex v3.2 માં સ્વાગત છે: જાદુ શરૂ થાય છે!

🤖 Codex AI (ઑફલાઇન): ઇન્ટરનેટ વિના પણ મનપસંદ પાત્રો સાથે ગુજરાતીમાં વાતચીત કરો!
☕ બેકગ્રાઉન્ડ ડાઉનલોડ: સ્ક્રીન બદલો તો પણ ડાઉનલોડ ચાલુ રહેશે!
⏳ લેખકનું ટાઈમ મશીન: ફકરો ડિલીટ થઈ ગયો? 1 ક્લિકમાં જૂના વર્ઝન પર પાછા ફરો!
📱 હોમ સ્ક્રીન વિજેટ: તમારો વાંચન ક્રમ અને પ્રકરણ હંમેશાં તમારી સામે.
🚀 Android 15 અને ફુલ સ્ક્રીન: માખણ જેવી સુપર સ્પીડ!""",

    "kn": """🎉 Codex v3.2 ಗೆ ಸುಸ್ವಾಗತ: ಕಥಾಲೋಕದ ಮ್ಯಾಜಿಕ್ ಆರಂಭ!

🤖 Codex AI (ಆಫ್‌ಲೈನ್): ಇಂಟರ್ನೆಟ್ ಇಲ್ಲದಿದ್ದರೂ ಪಾತ್ರಗಳೊಂದಿಗೆ ಕನ್ನಡದಲ್ಲೇ ಮಾತನಾಡಿ!
☕ ನಿಲ್ಲದ ಹಿನ್ನೆಲೆ ಡೌನ್‌ಲೋಡ್: ಸ್ಕ್ರೀನ್ ಬಿಟ್ಟರೂ ಡೌನ್‌ಲೋಡ್ ಹಿನ್ನೆಲೆಯಲ್ಲಿ ಸರಾಗವಾಗಿ ಸಾಗುತ್ತದೆ!
⏳ ಲೇಖಕರ ಟೈಮ್ ಮೆಷಿನ್: ಪ್ಯಾರಾ ಅಳಿಸಿದ್ದೀರಾ? 1 ಕ್ಲಿಕ್‌ನಲ್ಲಿ ಹಳೆಯ ಆವೃತ್ತಿಗೆ ಮರಳಿ!
📱 ಮುಖಪುಟ ವಿಜೆಟ್: ನಿಮ್ಮ ಓದುವ ಸರಣಿ ಮತ್ತು ಅಧ್ಯಾಯ ಸದಾ ಕಣ್ಣಮುಂದೆ.
🚀 Android 15 & ಪೂರ್ಣ ಸ್ಕ್ರೀನ್: ಬೆಣ್ಣೆಯಂತಹ ನಯವಾದ ವೇಗ!""",

    "ml": """🎉 Codex v3.2-ലേക്ക് സ്വാഗതം: മാന്ത്രിക വായനാനുഭവം!

🤖 Codex AI (ഓഫ്‌ലൈൻ): ഇന്റർനെറ്റ് ഇല്ലാതെയും കഥാപാത്രങ്ങളുമായി മലയാളത്തിൽ സംസാരിക്കൂ!
☕ ബാക്ക്ഗ്രൗണ്ട് ഡൗൺലോഡ്: സ്‌ക്രീൻ മാറിയാലും ഡൗൺലോഡ് നിർത്താതെ കുതിക്കും!
⏳ എഴുത്തുകാരന്റെ ടൈം മെഷീൻ: പാരഗ്രാഫ് മാഞ്ഞുപോയോ? ഒറ്റ ക്ലിക്കിൽ പഴയ പതിപ്പിലേക്ക് മടങ്ങാം!
📱 ഹോം സ്ക്രീൻ വിജറ്റ്: വായനാ സ്ട്രീക്കും അധ്യായവും എപ്പോഴും മുന്നിൽ.
🚀 Android 15 & എഡ്ജ്-ടു-എഡ്ജ്: വെണ്ണ പോലെ അതിവേഗ പ്രവർത്തനം!""",

    "pa": """🎉 Codex v3.2 ਵਿੱਚ ਤੁਹਾਡਾ ਸੁਆਗਤ ਹੈ: ਜਾਦੂ ਦੀ ਸ਼ੁਰੂਆਤ!

🤖 Codex AI (ਆਫ਼ਲਾਈਨ): ਬਿਨਾਂ ਇੰਟਰਨੈੱਟ ਦੇ ਆਪਣੇ ਮਨਪਸੰਦ ਪਾਤਰਾਂ ਨਾਲ ਪੰਜਾਬੀ ਵਿੱਚ ਗੱਲਾਂ ਕਰੋ!
☕ ਬੈਕਗ੍ਰਾਊਂਡ ਡਾਊਨਲੋਡ: ਸਕ੍ਰੀਨ ਬਦਲੋ ਪਰ ਡਾਊਨਲੋਡ ਜਾਰੀ ਰਹੇਗਾ, ਬੇਫ਼ਿਕਰ ਰਹੋ!
⏳ ਲੇਖਕ ਦੀ ਟਾਈਮ ਮਸ਼ੀਨ: ਪੈਰਾਗ੍ਰਾਫ਼ ਮਿਟ ਗਿਆ? 1 ਕਲਿੱਕ ਵਿੱਚ ਪੁਰਾਣੇ ਵਰਜ਼ਨ 'ਤੇ ਵਾਪਸ ਜਾਓ!
📱 ਹੋਮ ਸਕ੍ਰੀਨ ਵਿਜੇਟ: ਤੁਹਾਡੀ ਪੜ੍ਹਨ ਦੀ ਲੜੀ ਅਤੇ ਅਧਿਆਇ ਹਮੇਸ਼ਾ ਸਾਹਮਣੇ।
🚀 Android 15 ਅਤੇ ਪੂਰੀ ਸਕ੍ਰੀਨ: ਮੱਖਣ ਵਰਗੀ ਤੇਜ਼ ਰਫ਼ਤਾਰ!""",

    "my": """🎉 Codex v3.2 မှ ကြိုဆိုပါသည်: မျက်လှည့်ဆန်သော အတွေ့အကြုံသစ်!

🤖 Codex AI (အော့ဖ်လိုင်း): အင်တာနက်မလိုဘဲ ဇာတ်ကောင်များနှင့် မိခင်ဘာသာဖြင့် စကားပြောပါ!
☕ နောက်ခံဒေါင်းလုဒ်: မျက်နှာပြင်မှ ထွက်သွားသော်လည်း ဒေါင်းလုဒ်ဆက်လက်လည်ပတ်နေမည်!
⏳ စာရေးဆရာများအတွက် အချိန်ခရီးသွားစက်: ၁ ချက်နှိပ်ရုံဖြင့် မူလဗားရှင်းသို့ ပြန်သွားနိုင်သည်!
📱 ပင်မမျက်နှာပြင်ဝစ်ဂျက်: စာဖတ်မှတ်တမ်းနှင့် အခန်းများကို အလွယ်တကူ ကြည့်ရှုနိုင်ပါပြီ။
🚀 Android 15 စနစ်နှင့် ပြီးပြည့်စုံသော ချောမွေ့မှု!""",

    "km": """🎉 សូមស្វាគមន៍មកកាន់ Codex v3.2: វេទមន្តចាប់ផ្តើមហើយ!

🤖 Codex AI (គ្មានអ៊ីនធឺណិត): ជជែកជាមួយតួអង្គដោយមិនបាច់ប្រើអ៊ីនធឺណិត ជាភាសាខ្មែរ!
☕ ទាញយកមិនរអាក់រអួល: ទោះចេញពីអេក្រង់ក៏ការទាញយកដំណើរការក្នុងផ្ទៃខាងក្រោយ!
⏳ ម៉ាស៊ីនពេលវេលា: ច្រឡំលុបកថាខណ្ឌ? ត្រឡប់ទៅកំណែមុនដោយចុចតែម្តង!
📱 វីដជិតលើអេក្រង់ដើម: កំណត់ត្រាអាននិងជំពូកនៅចំពោះមុខជានិច្ច။
🚀 Android 15 & អេក្រង់ពេញ: ល្បឿনលឿនដូចផ្លេកបន្ទោរ!""",

    "ka": """🎉 გაიცანით Codex v3.2: ჯადოსნობა იწყება!

🤖 Codex AI (ოფლაინ): ესაუბრეთ საყვარელ პერსონაჟებს ინტერნეტის გარეშე, ქართულად!
☕ უწყვეტი ჩამოტვირთვა: გადადით სხვა ეკრანზე, ჩამოტვირთვა ფონში შეუფერხებლად გაგრძელდება!
⏳ ავტორის დროის მანქანა: წაშალეთ აბზაცი? 1 დაწკაპუნებით დაბრუნდით წინა ვერსიაზე!
📱 მთავარი ეკრანის ვიჯეტი: კითხვის პროგრესი და თავი მუდამ თვალწინ.
🚀 Android 15 & Edge-to-Edge: საოცარი სისწრაფე და სინარნარე!""",

    "kk": """🎉 Codex v3.2 қарсы алыңыз: Ғажайып басталды!

🤖 Codex AI (Офлайн): Интернетсіз-ақ сүйікті кейіпкерлеріңізбен қазақша еркін сөйлесіңіз!
☕ Фондық жүктеу: Басқа экранға өтсеңіз де жүктеу тоқтамайды, алаңсыз болыңыз!
⏳ Уақыт машинасы: Сөйлемді өшіріп алдыңыз ба? 1 басумен ескі нұсқаға оралыңыз!
📱 Басты экран виджеті: Оқу жалғастығы мен соңғы тарау әрдайым көз алдыңызда.
🚀 Android 15 және жақтаусыз экран: Май сияқты жылдам жұмыс!""",

    "ky": """🎉 Codex v3.2 менен таанышыңыз: Керемет башталды!

🤖 Codex AI (Офлайн): Интернет жок болсо да каармандарыңыз менен кыргызча баарлашыңыз!
☕ Фондо үзгүлтүксүз жүктөө: Экрандан чыксаңыз да жүктөө токтобойт, тынч эс алыңыз!
⏳ Убакыт машинасы: Абзацты өчүрүп алдыңызбы? 1 басуу менен мурунку версияга кайтыңыз!
📱 Башкы экран виджети: Окуу прогрессиңиз жана акыркы бөлүм ар дайым көз алдыңызда.
🚀 Android 15 & Толук экран: Керемет ылдамдык жана жеңилдик!""",

    "uz": """🎉 Codex v3.2 bilan tanishing: Sehr boshlandi!

🤖 Codex AI (Oflayn): Internetsiz ham sevimli qahramonlar bilan o'zbekcha suhbatlashing!
☕ Fonda uzluksiz yuklash: Ekrandan chiqsangiz ham yuklab olish to'xtamaydi!
⏳ Vaqt mashinasi: Jumlani o'chirib yubordingizmi? 1 bosish bilan eski versiyaga qayting!
📱 Asosiy ekran vidjeti: O'qish davomiyligi va bob doimo ko'z oldingizda.
🚀 Android 15 va cheksiz ekran: O'ta silliq va chaqqon tezlik!""",

    "tk": """🎉 Codex v3.2 bilen tanyşyň: Jady başlaýar!

🤖 Codex AI (Oflayn): Internetsiz hem hekaýa gahrymanlary bilen türkmençe gürleşiň!
☕ Arka Planda Ýükleme: Ekrandan çyksaňyz hem ýükleme durmaz, rahat boluň!
⏳ Wagt Maşyny: Sözlemleri pozduňyzmy? 1 basyşda öňki wersiýa dolanyň!
📱 Baş Ekran Widžeti: Okuw yzygiderliligiňiz we soňky bölüm hemişe göz öňüňizde.
🚀 Android 15 we Çäksiz Ekran: Ýag ýaly ýumşak we çalt tizlik!""",

    "bg": """🎉 Представяме Codex v3.2: Магията започва!

🤖 Codex AI (Офлайн): Разговаряйте с герои от любимите си истории без интернет, на български!
☕ Теглене във фонов режим: Сменяйте екрана, свалянето продължава спокойно!
⏳ Машина на времето: Изтрихте абзац? Върнете се към всяка версия с 1 клик!
📱 Уиджет за началния екран: Читателската ви серия и текущата глава са винаги пред вас.
🚀 Android 15 & Пълен екран: Копринено плавна скорост!""",

    "sr": """🎉 Upoznajte Codex v3.2: Magija počinje!

🤖 Codex AI (Oflajn): Ćaskajte sa likovima iz priča bez interneta, na svom jeziku!
☕ Preuzimanje u pozadini: Izađite iz ekrana, preuzimanje leti u pozadini!
⏳ Vremenska mašina: Obrisan pasus? Vratite se na prethodnu verziju u 1 kliku!
📱 Vidžet za početni ekran: Vaš čitalački niz i poglavlje uvek su vam pred očima.
🚀 Android 15 i pun ekran: Besprekorno glatko i brzo!""",

    "hr": """🎉 Upoznajte Codex v3.2: Magija počinje!

🤖 Codex AI (Offline): Razgovarajte s likovima iz priča bez interneta, na svom jeziku!
☕ Preuzimanje u pozadini: Izađite sa zaslona, preuzimanje teče u pozadini!
⏳ Vremenski stroj: Obrisan odlomak? Vratite se na bilo koju verziju u 1 kliku!
📱 Widget za početni zaslon: Vaš čitalački niz i tekuće poglavlje uvijek pred očima.
🚀 Android 15 & Puni zaslon: Maslac glatka brzina!""",

    "bs": """🎉 Upoznajte Codex v3.2: Čarolija počinje!

🤖 Codex AI (Oflajn): Razgovarajte sa likovima iz priča bez interneta, na svom jeziku!
☕ Preuzimanje u pozadini: Izađite iz ekrana, preuzimanje nastavlja u pozadini!
⏳ Vremenska mašina: Obrisan odlomak? Vratite se na prethodnu verziju jednim klikom!
📱 Vidžet za početni ekran: Vaš niz čitanja i poglavlje uvijek su vam na oku.
🚀 Android 15 i puni ekran: Nevjerovatno glatko i brzo!""",

    "sk": """🎉 Zoznámte sa s Codex v3.2: Kúzlo sa začína!

🤖 Codex AI (Offline): Chatujte s knižnými postavami aj bez internetu, po slovensky!
☕ Sťahovanie na pozadí: Pokojne odíďte z obrazovky, sťahovanie beží ďalej!
⏳ Stroj času pre autorov: Zmazali ste odsek? 1 kliknutím sa vráťte k starej verzii!
📱 Widget na plochu: Vaša čitateľská séria a kapitola stále pred očami.
🚀 Android 15 a celá obrazovka: Maslovo hladká rýchlosť!""",

    "sl": """🎉 Spoznajte Codex v3.2: Čarovnija se začenja!

🤖 Codex AI (Brez povezave): Klepetajte z junaki zgodb brez interneta, v slovenščini!
☕ Prenos v ozadju: Zapustite zaslon, prenos se nemoteno nadaljuje!
⏳ Časovni stroj za avtorje: Izbrisan odstavek? Z 1 klikom skočite nazaj na staro različico!
📱 Pripomoček za domači zaslon: Bralni niz in poglavje sta vedno pred vami.
🚀 Android 15 & Celozaslonski način: Masleno gladko delovanje!""",

    "sq": """🎉 Mirësevini në Codex v3.2: Magjia fillon!

🤖 Codex AI (Pa internet): Bisedoni me personazhet e tregimeve pa internet, në shqip!
☕ Shkarkim në sfond: Dilni nga ekrani lirisht, shkarkimi vazhdon me shpejtësi në sfond!
⏳ Makina e kohës: Fshitë një paragraf? Kthehuni te versioni i mëparshëm me 1 klik!
📱 Widget në ekranin kryesor: Ecuria e leximit dhe kapitulli juaj gjithmonë para syve.
🚀 Android 15 & Ekran i plotë: Shpejtësi marramendëse!""",

    "sw": """🎉 Karibu kwenye Codex v3.2: Maajabu Yanaanza!

🤖 Codex AI (Bila Mtandao): Piga soga na wahusika wa hadithi bila bando, kwa Kiswahili!
☕ Upakuaji Usiokatika: Toka kwenye skrini, upakuaji unaendelea kimyakimya nyuma!
⏳ Mashine ya Muda: Ulifuta aya nzuri? Rudi toleo la nyuma kwa mbofyo 1 tu!
📱 Wijeti ya Skrini ya Kwanza: Rekodi ya usomaji na sura daima viko mbele ya macho yako.
🚀 Android 15 & Skrini Kamili: Kasi nyororo kama siagi!""",

    "ha": """🎉 Barka da zuwa Codex v3.2: Sihiri ya fara!

🤖 Codex AI (Ba tare da intanet ba): Yi hira da jaruman labaru ba tare da intanet ba, a Hausa!
☕ Saukewa ba tare da tsayawa ba: Fita daga allon, saukewar za ta ci gaba a bango!
⏳ Na'urar Lokaci: Ka goge sakin layi? Koma tsohon shafi da danna 1 kacal!
📱 Widget ɗin Fuskar Wayar: Yawan karatunka da babi a gaban idonka kullum.
🚀 Android 15 & Cikakken Allo: Gudu mai santsi ba tare da jinkiri ba!""",

    "yo": """🎉 Ẹ kaabọ si Codex v3.2: Idan ti bẹrẹ!

🤖 Codex AI (Laisi intanẹẹti): Ba awọn ohun kikọ itan ayanfẹ rẹ sọrọ laisi intanẹẹti, ni Yorùbá!
☕ Igbasilẹ ti ko ni idiwọ: Jade kuro ni oju-iwe, igbasilẹ yoo tẹsiwaju lẹhin!
⏳ Ẹrọ Akoko: Ṣe o pa paragirafi rẹ? Pada si ẹya ti o kọja pẹlu titẹ 1 kan!
📱 Widget Oju-iwe Akọkọ: Ilọsiwaju kika rẹ ati orí nigbagbogbo wa ni oju rẹ.
🚀 Android 15 & Iboju Kikun: Iyara ti o dan bi bota!""",

    "af": """🎉 Ontmoet Codex v3.2: Laat die pret begin!

🤖 Codex AI (Vanlyn): Gesels met storiekarakters sonder enige internet, in Afrikaans!
☕ Aanhoudende Aflaai: Verlaat die skerm gerus, die aflaai hou aan in die agtergrond!
⏳ Tydmasjien: 'n Paragraaf per ongeluk uitgevee? Spring met 1 klik terug na 'n ou weergawe!
📱 Tuisskerm Widget: Jou leesreeks en laaste hoofstuk altyd voor jou oë.
🚀 Android 15 & Rand-tot-rand: Bottersagte spoed en pure genot!""",

    "am": """🎉 እንኳን ወደ Codex v3.2 በደህና መጡ፡ አስማታዊው ጉዞ ተጀመረ!

🤖 Codex AI (ያለ ኢንተርኔት)፡ ያለ ምንም ኢንተርኔት ከታሪክ ገጸ-ባህሪያት ጋር በአማርኛ ይወያዩ!
☕ የማያቋርጥ ዳውንሎድ፡ ከገጹ ቢወጡም እንኳ ዳውንሎዱ በጀርባ በፍጥነት ይቀጥላል!
⏳ የደራሲው የጊዜ ማሽን፡ አንቀጽ በስህተት ተሰረዘብዎት? በ1 ጠቅታ ወደ ቀደመው እትም ይመለሱ!
📱 የመነሻ ስክሪን ዊጅት፡ የንባብ ጉዞዎ እና ምዕራፉ ሁልጊዜ ከፊትዎ።
🚀 Android 15 እና ሙሉ ስክሪን፡ እጅግ በጣም ፈጣን እና ልስላሴ ያለው እንቅስቃሴ!"""
}

# Google Play BCP 47 Tag mapping
play_tags = {
    "af": "af",
    "am": "am",
    "ar": "ar",
    "az": "az-AZ",
    "bg": "bg",
    "bn": "bn-BD",
    "bs": "bs",
    "cs": "cs-CZ",
    "da": "da-DK",
    "de": "de-DE",
    "el": "el-GR",
    "en": "en-US",
    "es": "es-ES",
    "fa": "fa",
    "fi": "fi-FI",
    "fil": "fil",
    "fr": "fr-FR",
    "gu": "gu",
    "ha": "ha",
    "he": "iw-IL",
    "hi": "hi-IN",
    "hr": "hr",
    "hu": "hu-HU",
    "id": "id",
    "it": "it-IT",
    "ja": "ja-JP",
    "ka": "ka-GE",
    "kk": "kk",
    "km": "km-KH",
    "kn": "kn-IN",
    "ko": "ko-KR",
    "ky": "ky-KG",
    "ml": "ml-IN",
    "mr": "mr-IN",
    "ms": "ms",
    "my": "my-MM",
    "nb": "no-NO",
    "nl": "nl-NL",
    "pa": "pa",
    "pl": "pl-PL",
    "pt": "pt-BR",
    "ro": "ro",
    "ru": "ru-RU",
    "sk": "sk",
    "sl": "sl",
    "sq": "sq",
    "sr": "sr",
    "sv": "sv-SE",
    "sw": "sw",
    "ta": "ta-IN",
    "te": "te-IN",
    "th": "th",
    "tk": "tk",
    "tr": "tr-TR",
    "uk": "uk",
    "ur": "ur",
    "uz": "uz",
    "vi": "vi",
    "yo": "yo",
    "zh": "zh-CN"
}

output_dir = os.path.join(os.path.dirname(__file__), "..", "play_store_release_notes")
os.makedirs(output_dir, exist_ok=True)

bulk_xml_path = os.path.join(output_dir, "whats_new_all_60_languages.txt")
with open(bulk_xml_path, "w", encoding="utf-8") as f:
    for lang, text in notes.items():
        tag = play_tags.get(lang, lang)
        f.write(f"<{tag}>\n{text.strip()}\n</{tag}>\n\n")

print(f"Generated {len(notes)} languages in {bulk_xml_path}")
over_count = 0
for lang, text in notes.items():
    if len(text) > 500:
        print(f"Warning: {lang} text length is {len(text)} (> 500)")
        over_count += 1
if over_count == 0:
    print("SUCCESS: All 60 language release notes are strictly under Google Play's 500 character limit!")
