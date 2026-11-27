# -*- coding: utf-8 -*-
import json
import os

arb_dir = r"c:\Projeler\Codex Surumler Kaynak Dosyalar\Codex_V3.1.13+42_Mac\lib\l10n"

translations = {
    "tr": {
        "appleSignInAdminTitle": "Apple ile Giriş Yap",
        "appleSignInAdminSubtitle": "Web ve mobil kullanıcıları için Apple ile giriş seçeneğini göster veya gizle.",
        "secureAuthNote": "Güvenli ve şifreli giriş • Gizliliğiniz korunur"
    },
    "en": {
        "appleSignInAdminTitle": "Sign in with Apple",
        "appleSignInAdminSubtitle": "Show or hide the Sign in with Apple option for web and mobile users.",
        "secureAuthNote": "Secure & encrypted login • Your privacy is protected"
    },
    "de": {
        "appleSignInAdminTitle": "Mit Apple anmelden",
        "appleSignInAdminSubtitle": "Option 'Mit Apple anmelden' für Web- und Mobilnutzer ein- oder ausblenden.",
        "secureAuthNote": "Sichere & verschlüsselte Anmeldung • Ihre Privatsphäre ist geschützt"
    },
    "fr": {
        "appleSignInAdminTitle": "Se connecter avec Apple",
        "appleSignInAdminSubtitle": "Afficher ou masquer l'option Se connecter avec Apple pour les utilisateurs web et mobiles.",
        "secureAuthNote": "Connexion sécurisée et cryptée • Votre confidentialité est protégée"
    },
    "es": {
        "appleSignInAdminTitle": "Iniciar sesión con Apple",
        "appleSignInAdminSubtitle": "Mostrar u ocultar la opción de Iniciar sesión con Apple para usuarios web y móviles.",
        "secureAuthNote": "Inicio de sesión seguro y cifrado • Su privacidad está protegida"
    },
    "it": {
        "appleSignInAdminTitle": "Accedi con Apple",
        "appleSignInAdminSubtitle": "Mostra o nascondi l'opzione Accedi con Apple per utenti web e mobili.",
        "secureAuthNote": "Accesso sicuro e crittografato • La tua privacy è protetta"
    },
    "pt": {
        "appleSignInAdminTitle": "Iniciar sessão com a Apple",
        "appleSignInAdminSubtitle": "Mostrar ou ocultar a opção Iniciar sessão com a Apple para utilizadores web e móveis.",
        "secureAuthNote": "Início de sessão seguro e encriptado • A sua privacidade está protegida"
    },
    "ru": {
        "appleSignInAdminTitle": "Вход с помощью Apple",
        "appleSignInAdminSubtitle": "Показать или скрыть вход с помощью Apple для веб и мобильных пользователей.",
        "secureAuthNote": "Безопасный и зашифрованный вход • Ваша конфиденциальность защищена"
    },
    "zh": {
        "appleSignInAdminTitle": "通过 Apple 登录",
        "appleSignInAdminSubtitle": "为网页和移动端用户显示或隐藏通过 Apple 登录的选项。",
        "secureAuthNote": "安全加密登录 • 保护您的隐私"
    },
    "hi": {
        "appleSignInAdminTitle": "Apple के साथ साइन इन करें",
        "appleSignInAdminSubtitle": "वेब और मोबाइल उपयोगकर्ताओं के लिए Apple के साथ साइन इन विकल्प दिखाएं या छुपाएं।",
        "secureAuthNote": "सुरक्षित और एन्क्रिप्टेड लॉगिन • आपकी गोपनीयता सुरक्षित है"
    },
    "ja": {
        "appleSignInAdminTitle": "Appleでサインイン",
        "appleSignInAdminSubtitle": "ウェブおよびモバイルユーザー向けのAppleでサインインオプションを表示または非表示にします。",
        "secureAuthNote": "安全で暗号化されたログイン • プライバシーは保護されています"
    },
    "ko": {
        "appleSignInAdminTitle": "Apple로 로그인",
        "appleSignInAdminSubtitle": "웹 및 모바일 사용자를 위한 Apple 로그인 옵션을 표시하거나 숨깁니다.",
        "secureAuthNote": "안전하고 암호화된 로그인 • 개인정보 보호"
    },
    "ar": {
        "appleSignInAdminTitle": "تسجيل الدخول باستخدام Apple",
        "appleSignInAdminSubtitle": "إظهار أو إخفاء خيار تسجيل الدخول باستخدام Apple لمستخدمي الويب والجوال.",
        "secureAuthNote": "تسجيل دخول آمن ومشفر • خصوصيتك محمية"
    },
    "id": {
        "appleSignInAdminTitle": "Masuk dengan Apple",
        "appleSignInAdminSubtitle": "Tampilkan atau sembunyikan opsi Masuk dengan Apple untuk pengguna web dan seluler.",
        "secureAuthNote": "Login aman & terenkripsi • Privasi Anda terlindungi"
    },
    "fil": {
        "appleSignInAdminTitle": "Mag-sign in gamit ang Apple",
        "appleSignInAdminSubtitle": "Ipakita o itago ang opsyong Mag-sign in gamit ang Apple para sa mga gumagamit sa web at mobile.",
        "secureAuthNote": "Ligtas at naka-encrypt na pag-login • Protektado ang iyong privacy"
    },
    "vi": {
        "appleSignInAdminTitle": "Đăng nhập bằng Apple",
        "appleSignInAdminSubtitle": "Hiện hoặc ẩn tùy chọn Đăng nhập bằng Apple cho người dùng web và di động.",
        "secureAuthNote": "Đăng nhập an toàn & mã hóa • Quyền riêng tư của bạn được bảo vệ"
    },
    "th": {
        "appleSignInAdminTitle": "ลงชื่อเข้าใช้ด้วย Apple",
        "appleSignInAdminSubtitle": "แสดงหรือซ่อนตัวเลือกลงชื่อเข้าใช้ด้วย Apple สำหรับผู้ใช้เว็บและมือถือ",
        "secureAuthNote": "เข้าสู่ระบบอย่างปลอดภัยและเข้ารหัส • ความเป็นส่วนตัวของคุณได้รับการปกป้อง"
    },
    "ms": {
        "appleSignInAdminTitle": "Log masuk dengan Apple",
        "appleSignInAdminSubtitle": "Tunjukkan atau sembunyikan pilihan Log masuk dengan Apple untuk pengguna web dan mudah alih.",
        "secureAuthNote": "Log masuk selamat & disulitkan • Privasi anda dilindungi"
    },
    "az": {
        "appleSignInAdminTitle": "Apple ilə Giriş",
        "appleSignInAdminSubtitle": "Veb və mobil istifadəçilər üçün Apple ilə giriş seçimini göstərin və ya gizlədin.",
        "secureAuthNote": "Təhlükəsiz və şifrəli giriş • Məxfiliyiniz qorunur"
    },
    "uz": {
        "appleSignInAdminTitle": "Apple orqali kirish",
        "appleSignInAdminSubtitle": "Veb va mobil foydalanuvchilar uchun Apple orqali kirish opsiyasini ko'rsatish yoki yashirish.",
        "secureAuthNote": "Xavfsiz va shifrlangan kirish • Maxfiyligingiz himoyalangan"
    },
    "kk": {
        "appleSignInAdminTitle": "Apple арқылы кіру",
        "appleSignInAdminSubtitle": "Веб және мобильді пайдаланушылар үшін Apple арқылы кіру опциясын көрсету немесе жасыру.",
        "secureAuthNote": "Қауіпсіз және шифрланған кіру • Құпиялылығыңыз қорғалған"
    },
    "ky": {
        "appleSignInAdminTitle": "Apple менен кирүү",
        "appleSignInAdminSubtitle": "Веб жана мобилдик колдонуучулар үчүн Apple менен кирүү опциясын көрсөтүү же жашыруу.",
        "secureAuthNote": "Коопсуз жана шифрленген кирүү • Купуялыгыңыз корголгон"
    },
    "tk": {
        "appleSignInAdminTitle": "Apple bilen gir",
        "appleSignInAdminSubtitle": "Web we ykjam ulanyjylar üçin Apple bilen girmek opsiýasyny görkeziň ýa-da gizläň.",
        "secureAuthNote": "Ynamly we şifrlenen giriş • Gizlinligiňiz goralandyr"
    },
    "ka": {
        "appleSignInAdminTitle": "შესვლა Apple-ით",
        "appleSignInAdminSubtitle": "ვებ და მობილური მომხმარებლებისთვის Apple-ით შესვლის ვარიანტის ჩვენება ან დამალვა.",
        "secureAuthNote": "უსაფრთხო და დაშიფრული შესვლა • თქვენი კონფიდენციალურობა დაცულია"
    },
    "pl": {
        "appleSignInAdminTitle": "Zaloguj się przez Apple",
        "appleSignInAdminSubtitle": "Pokaż lub ukryj opcję logowania przez Apple dla użytkowników sieci i urządzeń mobilnych.",
        "secureAuthNote": "Bezpieczne i szyfrowane logowanie • Twoja prywatność jest chroniona"
    },
    "nl": {
        "appleSignInAdminTitle": "Inloggen met Apple",
        "appleSignInAdminSubtitle": "Optie 'Inloggen met Apple' tonen of verbergen voor web- en mobiele gebruikers.",
        "secureAuthNote": "Veilig & versleuteld inloggen • Uw privacy is beschermd"
    },
    "sv": {
        "appleSignInAdminTitle": "Logga in med Apple",
        "appleSignInAdminSubtitle": "Visa eller dölj alternativet Logga in med Apple för webb- och mobilanvändare.",
        "secureAuthNote": "Säker & krypterad inloggning • Din integritet är skyddad"
    },
    "nb": {
        "appleSignInAdminTitle": "Logg på med Apple",
        "appleSignInAdminSubtitle": "Vis eller skjul alternativet Logg på med Apple for nett- og mobilbrukere.",
        "secureAuthNote": "Sikker og kryptert pålogging • Personvernet ditt er beskyttet"
    },
    "da": {
        "appleSignInAdminTitle": "Log ind med Apple",
        "appleSignInAdminSubtitle": "Vis eller skjul muligheden Log ind med Apple for web- og mobilbrugere.",
        "secureAuthNote": "Sikker og krypteret login • Dit privatliv er beskyttet"
    },
    "fi": {
        "appleSignInAdminTitle": "Kirjaudu sisään Applella",
        "appleSignInAdminSubtitle": "Näytä tai piilota Kirjaudu sisään Applella -vaihtoehto verkko- ja mobiilikäyttäjille.",
        "secureAuthNote": "Turvallinen ja salattu kirjautuminen • Yksityisyytesi on suojattu"
    },
    "cs": {
        "appleSignInAdminTitle": "Přihlásit se přes Apple",
        "appleSignInAdminSubtitle": "Zobrazit nebo skrýt možnost Přihlásit se přes Apple pro uživatele webu a mobilních zařízení.",
        "secureAuthNote": "Bezpečné a šifrované přihlášení • Vaše soukromí je chráněno"
    },
    "ro": {
        "appleSignInAdminTitle": "Conectare cu Apple",
        "appleSignInAdminSubtitle": "Afișați sau ascundeți opțiunea Conectare cu Apple pentru utilizatorii web și mobili.",
        "secureAuthNote": "Autentificare sigură și criptată • Confidențialitatea dvs. este protejată"
    },
    "hu": {
        "appleSignInAdminTitle": "Bejelentkezés Apple-lel",
        "appleSignInAdminSubtitle": "A Bejelentkezés Apple-lel lehetőség megjelenítése vagy elrejtése a webes és mobilos felhasználók számára.",
        "secureAuthNote": "Biztonságos és titkosított bejelentkezés • Az adatai védve vannak"
    },
    "el": {
        "appleSignInAdminTitle": "Σύνδεση μέσω Apple",
        "appleSignInAdminSubtitle": "Εμφάνιση ή απόκρυψη της επιλογής Σύνδεση μέσω Apple για χρήστες ιστού και κινητών.",
        "secureAuthNote": "Ασφαλής & κρυπτογραφημένη σύνδεση • Το απόρρητό σας προστατεύεται"
    },
    "he": {
        "appleSignInAdminTitle": "התחבר עם Apple",
        "appleSignInAdminSubtitle": "הצג או הסתר את אפשרות ההתחברות עם Apple עבור משתמשי אינטרנט ומובייל.",
        "secureAuthNote": "התחברות מאובטחת ומוצפנת • הפרטיות שלך מוגנת"
    },
    "bn": {
        "appleSignInAdminTitle": "Apple দিয়ে সাইন ইন করুন",
        "appleSignInAdminSubtitle": "ওয়েব এবং মোবাইল ব্যবহারকারীদের জন্য Apple দিয়ে সাইন ইন বিকল্পটি দেখান বা লুকান।",
        "secureAuthNote": "নিরাপদ ও এনক্রিপ্ট করা লগইন • আপনার গোপনীয়তা সুরক্ষিত"
    },
    "ur": {
        "appleSignInAdminTitle": "Apple کے ساتھ سائن ان کریں",
        "appleSignInAdminSubtitle": "ویب اور موبائل صارفین کے لیے Apple کے ساتھ سائن ان کا اختیار دکھائیں یا چھپائیں۔",
        "secureAuthNote": "محفوظ اور خفیہ کردہ لاگ ان • آپ کی رازداری محفوظ ہے"
    },
    "fa": {
        "appleSignInAdminTitle": "ورود با Apple",
        "appleSignInAdminSubtitle": "نمایش یا پنهان کردن گزینه ورود با Apple برای کاربران وب و موبایل.",
        "secureAuthNote": "ورود امن و رمزگذاری شده • حریم خصوصی شما محفوظ است"
    },
    "uk": {
        "appleSignInAdminTitle": "Вхід через Apple",
        "appleSignInAdminSubtitle": "Показати або приховати параметр Вхід через Apple для користувачів веб-сайту та мобільних пристроїв.",
        "secureAuthNote": "Безпечний та зашифрований вхід • Ваша конфіденційність захищена"
    },
    "my": {
        "appleSignInAdminTitle": "Apple ဖြင့် အကောင့်ဝင်ပါ",
        "appleSignInAdminSubtitle": "ဝဘ်နှင့် မိုဘိုင်းအသုံးပြုသူများအတွက် Apple ဖြင့် အကောင့်ဝင်ရန် ရွေးချယ်ခွင့်ကို ပြပါ သို့မဟုတ် ဝှက်ပါ။",
        "secureAuthNote": "လုံခြုံပြီး ကုဒ်ဝှက်ထားသော အကောင့်ဝင်ခြင်း • သင့်ကိုယ်ရေးကိုယ်တာကို ကာကွယ်ထားပါသည်"
    },
    "km": {
        "appleSignInAdminTitle": "ចូលដោយប្រើ Apple",
        "appleSignInAdminSubtitle": "បង្ហាញ ឬលាក់ជម្រើស ចូលដោយប្រើ Apple សម្រាប់អ្នកប្រើប្រាស់គេហទំព័រ និងទូរស័ព្ទ។",
        "secureAuthNote": "ការចូលប្រើប្រាស់ដែលមានសុវត្ថិភាព និងបានអ៊ិនគ្រីប • ភាពឯកជនរបស់អ្នកត្រូវបានការពារ"
    },
    "pa": {
        "appleSignInAdminTitle": "Apple ਨਾਲ ਸਾਈਨ ਇਨ ਕਰੋ",
        "appleSignInAdminSubtitle": "ਵੈੱਬ ਅਤੇ ਮੋਬਾਈਲ ਉਪਭੋਗਤਾਵਾਂ ਲਈ Apple ਨਾਲ ਸਾਈਨ ਇਨ ਵਿਕਲਪ ਦਿਖਾਓ ਜਾਂ ਛੁਪਾਓ।",
        "secureAuthNote": "ਸੁਰੱਖਿਅਤ ਅਤੇ ਐਨਕ੍ਰਿਪਟਡ ਲੌਗਇਨ • ਤੁਹਾਡੀ ਗੋਪਨੀਯਤਾ ਸੁਰੱਖਿਅਤ ਹੈ"
    },
    "mr": {
        "appleSignInAdminTitle": "Apple सह साइन इन करा",
        "appleSignInAdminSubtitle": "वेब आणि मोबाइल वापरकर्त्यांसाठी Apple सह साइन इन पर्याय दर्शवा किंवा लपवा.",
        "secureAuthNote": "सुरक्षित आणि एनक्रिप्टेड लॉगिन • तुमची गोपनीयता सुरक्षित आहे"
    },
    "te": {
        "appleSignInAdminTitle": "Appleతో సైన్ ఇన్ చేయండి",
        "appleSignInAdminSubtitle": "వెబ్ మరియు మొబైల్ వినియోగదారుల కోసం Appleతో సైన్ ఇన్ ఎంపికను చూపండి లేదా దాచండి.",
        "secureAuthNote": "సురక్షితమైన & ఎన్‌క్రిప్ట్ చేయబడిన లాగిన్ • మీ గోప్యత రక్షించబడింది"
    },
    "ta": {
        "appleSignInAdminTitle": "Apple மூலம் உள்நுழைக",
        "appleSignInAdminSubtitle": "வலை மற்றும் மொபைல் பயனர்களுக்கான Apple மூலம் உள்நுழைவு விருப்பத்தைக் காண்பி அல்லது மறைக்கவும்.",
        "secureAuthNote": "பாதுகாப்பான & மறைகுறியாக்கப்பட்ட உள்நுழைவு • உங்கள் தனியுரிமை பாதுகாக்கப்படுகிறது"
    },
    "gu": {
        "appleSignInAdminTitle": "Apple સાથે સાઇન ઇન કરો",
        "appleSignInAdminSubtitle": "વેબ અને મોબાઇલ વપરાશકર્તાઓ માટે Apple સાથે સાઇન ઇન કરવાનો વિકલ્પ બતાવો અથવા છુપાવો.",
        "secureAuthNote": "સુરક્ષિત અને એન્ક્રિપ્ટેડ લૉગિન • તમારી ગોપનીયતા સુરક્ષિત છે"
    },
    "kn": {
        "appleSignInAdminTitle": "Apple ನೊಂದಿಗೆ ಸೈನ್ ಇನ್ ಮಾಡಿ",
        "appleSignInAdminSubtitle": "ವೆಬ್ ಮತ್ತು ಮೊಬೈಲ್ ಬಳಕೆದಾರರಿಗಾಗಿ Apple ನೊಂದಿಗೆ ಸೈನ್ ಇನ್ ಆಯ್ಕೆಯನ್ನು ತೋರಿಸಿ ಅಥವಾ ಮರೆಮಾಡಿ.",
        "secureAuthNote": "ಸುರಕ್ಷಿತ ಮತ್ತು ಎನ್‌ಕ್ರಿಪ್ಟ್ ಮಾಡಲಾದ ಲಾಗಿನ್ • ನಿಮ್ಮ ಗೌಪ್ಯತೆಯನ್ನು ರಕ್ಷಿಸಲಾಗಿದೆ"
    },
    "ml": {
        "appleSignInAdminTitle": "Apple ഉപയോഗിച്ച് സൈൻ ഇൻ ചെയ്യുക",
        "appleSignInAdminSubtitle": "വെബ്, മൊബൈൽ ഉപയോക്താക്കൾക്കായി Apple ഉപയോഗിച്ച് സൈൻ ഇൻ ചെയ്യുക എന്ന ഓപ്ഷൻ കാണിക്കുക അല്ലെങ്കിൽ മറയ്ക്കുക.",
        "secureAuthNote": "സുരക്ഷിതവും എൻക്രിപ്റ്റ് ചെയ്തതുമായ ലോഗിൻ • നിങ്ങളുടെ സ്വകാര്യത പരിരക്ഷിച്ചിരിക്കുന്നു"
    },
    "sw": {
        "appleSignInAdminTitle": "Ingia na Apple",
        "appleSignInAdminSubtitle": "Onyesha au ficha chaguo la Ingia na Apple kwa watumiaji wa wavuti na simu.",
        "secureAuthNote": "Kuingia salama na kusimbwa • Faragha yako inalindwa"
    },
    "ha": {
        "appleSignInAdminTitle": "Shiga da Apple",
        "appleSignInAdminSubtitle": "Nuna ko ɓoye zaɓin Shiga da Apple don masu amfani da yanar gizo da wayar hannu.",
        "secureAuthNote": "Shiga amintacce kuma rufaffiyar • Ana kiyaye sirrinku"
    },
    "yo": {
        "appleSignInAdminTitle": "Wọle pẹlu Apple",
        "appleSignInAdminSubtitle": "Ṣe afihan tabi tọju aṣayan Wọle pẹlu Apple fun awọn olumulo wẹẹbu ati alagbeka.",
        "secureAuthNote": "Wíwọlé to ni aabo ati ti a fi ẹnukò • Aṣiri rẹ wa ni aabo"
    },
    "am": {
        "appleSignInAdminTitle": "በ Apple ይግቡ",
        "appleSignInAdminSubtitle": "ለድር እና ለሞባይል ተጠቃሚዎች በ Apple የመግቢያ አማራጭን አሳይ ወይም ደብቅ።",
        "secureAuthNote": "ደህንነቱ የተጠበቀ እና የተመሰጠረ መግቢያ • የእርስዎ ግላዊነት የተጠበቀ ነው"
    },
    "af": {
        "appleSignInAdminTitle": "Meld aan met Apple",
        "appleSignInAdminSubtitle": "Wys of versteek die Meld aan met Apple-opsie vir web- en mobiele gebruikers.",
        "secureAuthNote": "Veilige en geënkripteerde aanmelding • Jou privaatheid word beskerm"
    },
    "sr": {
        "appleSignInAdminTitle": "Пријавите се путем Apple-а",
        "appleSignInAdminSubtitle": "Прикажите или сакријте опцију Пријавите се путем Apple-а за веб и мобилне кориснике.",
        "secureAuthNote": "Безбедно и шифровано пријављивање • Ваша приватност је заштићена"
    },
    "hr": {
        "appleSignInAdminTitle": "Prijava s Appleom",
        "appleSignInAdminSubtitle": "Prikažite ili sakrijte opciju Prijavi se s Appleom za web i mobilne korisnike.",
        "secureAuthNote": "Sigurna i šifrirana prijava • Vaša privatnost je zaštićena"
    },
    "bs": {
        "appleSignInAdminTitle": "Prijava s Appleom",
        "appleSignInAdminSubtitle": "Prikažite ili sakrijte opciju Prijavi se s Appleom za web i mobilne korisnike.",
        "secureAuthNote": "Sigurna i šifrovana prijava • Vaša privatnost je zaštićena"
    },
    "bg": {
        "appleSignInAdminTitle": "Вход с Apple",
        "appleSignInAdminSubtitle": "Показване или скриване на опцията Вход с Apple за уеб и мобилни потребители.",
        "secureAuthNote": "Сигурен и криптиран вход • Вашата поверителност е защитена"
    },
    "sq": {
        "appleSignInAdminTitle": "Hyni me Apple",
        "appleSignInAdminSubtitle": "Shfaqni ose fshihni opsionin Hyni me Apple për përdoruesit e uebit dhe celularit.",
        "secureAuthNote": "Hyrje e sigurt dhe e koduar • Privatësia juaj është e mbrojtur"
    },
    "sk": {
        "appleSignInAdminTitle": "Prihlásiť sa cez Apple",
        "appleSignInAdminSubtitle": "Zobraziť alebo skryť možnosť Prihlásiť sa cez Apple pre používateľov webu a mobilných zariadení.",
        "secureAuthNote": "Bezpečné a šifrované prihlásenie • Vaše súkromie je chránené"
    },
    "sl": {
        "appleSignInAdminTitle": "Prijava z Apple",
        "appleSignInAdminSubtitle": "Prikažite ali skrijte možnost Prijava z Apple za spletne in mobilne uporabnike.",
        "secureAuthNote": "Varna in šifrirana prijava • Vaša zasebnost je zaščitena"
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
    
    for k, v in keys_dict.items():
        data[k] = v
    
    with open(file_path, "w", encoding="utf-8") as f:
        json.dump(data, f, ensure_ascii=False, indent=2)
    
    updated_count += 1

print(f"Successfully added Apple Auth keys to {updated_count} ARB files.")
