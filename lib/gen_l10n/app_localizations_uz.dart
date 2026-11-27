// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Uzbek (`uz`).
class AppLocalizationsUz extends AppLocalizations {
  AppLocalizationsUz([String locale = 'uz']) : super(locale);

  @override
  String get appName => 'Kodeks';

  @override
  String get codyTitle => 'Kodi';

  @override
  String get codySubtitle => 'Surish orqali yangi hikoyalarni toping';

  @override
  String get publish => 'Nashr qilish';

  @override
  String get selectStoryOptional => '1. Hikoyani tanlang (ixtiyoriy)';

  @override
  String get noStoryNeeded =>
      'Siz postingizni hikoyaga bog\'lashingiz shart emas.';

  @override
  String get independentPost => 'Mustaqil post';

  @override
  String get selectColor => 'Rangni tanlang';

  @override
  String get sendMessage => 'Xabar sifatida yuborish';

  @override
  String codyShareText(String teaserText) {
    return '$teaserText\n\nMen bu ajoyib Kodini Codex ilovasida topdim! ✨\nHozir yuklab oling: play.google.com/store/apps/details?id=com.codex.story.official';
  }

  @override
  String get createCody => 'Cody yarating';

  @override
  String get livePreview => 'JONLI KOʻRISH';

  @override
  String get quoteHint => 'Bu yerda ajoyib iqtibos yozing...';

  @override
  String get gradientPresets => 'Gradientni oldindan sozlash';

  @override
  String get codySuccess => 'Kodi muvaffaqiyatli qo\'shildi! 🎉';

  @override
  String get codyEmpty => 'Hali Codys yo\'q.';

  @override
  String get saved => 'Saqlangan';

  @override
  String get savedTeasersSubtitle => 'Saqlangan postlaringiz';

  @override
  String get noSavedTeasers => 'Siz hali hech qanday postni saqlamagansiz.';

  @override
  String get readingList => 'O\'QISH RO\'YXATI';

  @override
  String get premiumMembership => 'Premium aʼzolik';

  @override
  String get premiumBenefit => 'Cheksiz o\'qish va yozish';

  @override
  String get readingHistory => 'Tarixni o\'qish';

  @override
  String get coinStore => 'Tangalar doʻkoni';

  @override
  String get dayMode => 'Kun tartibi';

  @override
  String get nightMode => 'Tungi rejimi';

  @override
  String get helpSupport => 'Yordam va qo‘llab-quvvatlash';

  @override
  String get shareApp => 'Ilovani ulashish';

  @override
  String get viewProfile => 'Profilni ko‘rish';

  @override
  String get shareAppText =>
      'Codex - Hikoya o\'qish va yozish platformasi\n\nMinglab hikoyalarni kashf eting, o\'zingiznikini yozing!\n\nhttps://play.google.com/store/apps/details?id=com.codex.story.official';

  @override
  String get discover => 'Kashf qiling';

  @override
  String get noDiscoverContent => 'Hali kashf qilinadigan kontent yo\'q.';

  @override
  String sharedTeaser(String title) {
    return 'Kodi ulashdi: $title';
  }

  @override
  String sentTo(String name) {
    return '$name manziliga yuborildi';
  }

  @override
  String get sendToFriend => 'Do\'stga yuboring';

  @override
  String get searchFriend => 'Do\'stlarni qidiring...';

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'Bekor qilish';

  @override
  String get delete => 'Oʻchirish';

  @override
  String error(String errorMessage) {
    return 'Xato: $errorMessage';
  }

  @override
  String get loading => 'Yuklanmoqda...';

  @override
  String get trendingStories => 'Ommabop hikoyalar 🔥';

  @override
  String get bestOfWeek => 'Haftaning eng yaxshisi';

  @override
  String get bestOfWeekDesc => 'Ko\'pchilik bu hafta o\'qiydi';

  @override
  String get hiddenGems => 'Yashirin toshlar';

  @override
  String get hiddenGemsDesc => 'Ochilish kutilmoqda';

  @override
  String get shortAndSweet => 'Qisqa va shirin';

  @override
  String get shortAndSweetDesc =>
      'Bir o\'tirishda tugatishingiz mumkin bo\'lgan hikoyalar';

  @override
  String get featuredCollections => 'Tanlangan kolleksiyalar';

  @override
  String get freshAuthors => 'YANGI MUALFOLAR 🌟';

  @override
  String get waitingToBeDiscovered => '💎 KASHF ETILISHINI KUTIB KELAMAN';

  @override
  String get whatsYourMood => 'Kayfiyatingiz qanday?';

  @override
  String get moodSad => 'Achinarli';

  @override
  String get moodExciting => 'Qiziqarli';

  @override
  String get moodRomantic => 'Romantik';

  @override
  String get moodScary => 'Qo\'rqinchli';

  @override
  String get moodRelaxing => 'Dam olish';

  @override
  String get moodMysterious => 'Sirli';

  @override
  String get moodFunny => 'Qiziqarli';

  @override
  String get processing => 'Qayta ishlanmoqda...';

  @override
  String get save => 'Saqlash';

  @override
  String get update => 'Yangilash';

  @override
  String get add => 'Qo\'shish';

  @override
  String get close => 'Yopish';

  @override
  String get send => 'Yuborish';

  @override
  String get share => 'Ulashish';

  @override
  String get message => 'Xabar';

  @override
  String get linkCopied => 'Havola vaqtinchalik xotiraga nusxalandi';

  @override
  String get edit => 'Tahrirlash';

  @override
  String get remove => 'O\'chirish';

  @override
  String get unknown => 'Noma\'lum';

  @override
  String get status => 'Status';

  @override
  String get reject => 'Rad etish';

  @override
  String get pay => 'To\'lash';

  @override
  String get price => 'Narxi';

  @override
  String get yes => 'Ha';

  @override
  String get no => 'Yo\'q';

  @override
  String get all => 'Hammasi';

  @override
  String loginFailed(String error) {
    return 'Kirish amalga oshmadi: $error';
  }

  @override
  String generalError(String message) {
    return 'Umumiy xato: $message';
  }

  @override
  String get googleUser => 'Google foydalanuvchisi';

  @override
  String get defaultBioReader => 'Salom, men yangi o\'quvchiman!';

  @override
  String get defaultBioWriter => 'Salom, men yangi yozuvchiman!';

  @override
  String get fillAllFields => 'Iltimos, barcha maydonlarni toʻldiring.';

  @override
  String get ageRestrictionError =>
      'Ushbu ilovadan foydalanish uchun siz kamida 13 yoshda bo\'lishingiz kerak.';

  @override
  String get unknownError => 'Xatolik yuz berdi, qayta urinib koʻring.';

  @override
  String get login => 'Kirish';

  @override
  String get signup => 'Roʻyxatdan oʻtish';

  @override
  String get email => 'Elektron pochta';

  @override
  String get invalidEmail => 'Siz noto‘g‘ri e-pochta manzilini kiritdingiz.';

  @override
  String get username => 'Foydalanuvchi nomi';

  @override
  String get usernameHint => 'Masalan: kitob qurti';

  @override
  String get usernameLengthError => 'Kamida 4 ta belgi.';

  @override
  String get usernameSpaceError => 'Boʻshliqlarni oʻz ichiga olmaydi.';

  @override
  String get password => 'Parol';

  @override
  String get passwordLengthError => 'Kamida 6 ta belgi.';

  @override
  String get gender => 'Jins';

  @override
  String get female => 'Ayol';

  @override
  String get male => 'Erkak';

  @override
  String get preferNotToSay => 'Aytmaslikni afzal ko\'ring';

  @override
  String get birthDate => 'Tug\'ilgan sana';

  @override
  String get select => 'Tanlang';

  @override
  String get or => 'yoki';

  @override
  String get google => 'Google';

  @override
  String get noAccountSignup => 'Hisobingiz yo\'qmi? Roʻyxatdan oʻtish';

  @override
  String get haveAccountLogin => 'Hisobingiz bormi? Kirish';

  @override
  String get oneLastStep => 'Oxirgi qadam! 🎉';

  @override
  String get completeInfoToContinue =>
      'Davom etish uchun maʼlumotlaringizni toʻldiring.';

  @override
  String get chooseUsername => 'Foydalanuvchi nomini tanlang';

  @override
  String get completeRegistration => 'Roʻyxatdan oʻtish';

  @override
  String get loginNeededTitle => 'Kirish shart';

  @override
  String get loginNeededSubtitle =>
      'Ushbu amalni bajarish uchun tizimga kirishingiz kerak.';

  @override
  String get signInWithGoogle => 'Google bilan kiring';

  @override
  String get signInWithApple => 'Apple bilan tizimga kiring';

  @override
  String get otherLoginOptions => 'Boshqa kirish opsiyalari';

  @override
  String get writerPortal => 'WRITER PORTAL';

  @override
  String get continuingStories => 'DAVOM ETILADI';

  @override
  String get completedStories => 'TUGLANDI';

  @override
  String get saving => 'saqlanmoqda...';

  @override
  String get storyPublished => 'HIKOYA nashr etildi!';

  @override
  String get draftCreated => 'LORAYA TUZILGAN!';

  @override
  String get writeNewStory => 'YANGI HIKOYA YOZING';

  @override
  String get noCompletedStories => 'Sizda hali tugallangan hikoyalar yoʻq.';

  @override
  String get noStoriesYet => 'Sizda hali hech qanday hikoya yo\'q.';

  @override
  String get untitled => 'UNOM YO\'Q';

  @override
  String get draft => 'LOSHA';

  @override
  String get createNewStory => 'YANGI HIKOYA YARATING';

  @override
  String get create => 'YARATING';

  @override
  String get selectCover => 'QOPQANI TANGLASH';

  @override
  String get storyTitleLabel => 'HIKOYA SAVOLI';

  @override
  String get categoriesLabel => 'KATEGORIYALAR (FAQAT 1 tasini tanlang)';

  @override
  String get selectCategory => 'KATEGORIYANI TANLASH';

  @override
  String get selectCategorySingle => 'TURUMNI TANLASH (FAQAT 1)';

  @override
  String get heroes => 'QAHRAMONLAR';

  @override
  String get addCharacterName => 'BARAKTER NOMI QO\'SHISH';

  @override
  String get targetAudience => 'MAQSADLI TOMOSHIENTLAR';

  @override
  String get adultLabel => 'VATTA (18+)';

  @override
  String get descriptionIntro => 'TAVSIF / KIRISH';

  @override
  String get writeIntroWithAI => 'AI bilan kirishni yozing';

  @override
  String get summaryHint =>
      'O\'quvchilarni qiziqtiradigan kirish yoki xulosa yozing...';

  @override
  String get addTagHint => 'Teg qo\'shish (Enter tugmasini bosing)';

  @override
  String get copyrights => 'MULLIB HUQUQLARI';

  @override
  String get copyrightType => 'MULLIB HUQUQ TURI';

  @override
  String get allRightsReserved => 'Barcha huquqlar himoyalangan';

  @override
  String get allRightsReservedDesc =>
      'Muallif ushbu asarga barcha huquqlarga ega. Uning hech bir qismini ruxsatisiz ko\'paytirish mumkin emas.';

  @override
  String get publicDomain => 'Jamoat mulki';

  @override
  String get publicDomainDesc =>
      'Bu asar mualliflik huquqi cheklovlaridan xoli. Har kim undan foydalanishi, o\'zgartirishi va tarqatishi mumkin.';

  @override
  String get creativeCommonsAttribution => 'Creative Commons (atribusiya)';

  @override
  String get creativeCommonsAttributionDesc =>
      'Boshqalar muallifga munosib baho berishlari sharti bilan ushbu asarni baham ko\'rishlari va moslashtirishlari mumkin.';

  @override
  String get creativeCommonsNonCommercial => 'Creative Commons (notijorat)';

  @override
  String get creativeCommonsNonCommercialDesc =>
      'Boshqalar bu ishni faqat notijorat maqsadlarda kredit bilan baham ko\'rishlari va moslashtirishlari mumkin.';

  @override
  String get copyrightAccept =>
      'Men mualliflik huquqi qoidalarini o\'qib chiqdim va mening hikoyamning original ekanligiga roziman.';

  @override
  String get aiRequirementWarning =>
      'Iltimos, AI uchun sarlavha, toifa va kamida bitta belgini kiriting.';

  @override
  String get aiGenerating => 'AI hikoyaning kirish qismini yozmoqda... 🤖';

  @override
  String get introCreated => 'Intro yaratildi! ✨';

  @override
  String get aiNoResponse => 'AI javob bera olmadi.';

  @override
  String get draftManagement => 'BOSHQARUV LOYASI';

  @override
  String get published => 'Nashr etilgan';

  @override
  String get completed => 'TUGLANDI';

  @override
  String get storyCompletedMsg =>
      'Hikoya TUGLANGAN deb belgilanadi.\nBu hikoya tugaganligini va yangi boblar kelmasligini ko\'rsatadi.\n\nHikoya \"Tugallandi\" yorlig\'iga o\'tadi.';

  @override
  String get storyContinuingMsg =>
      'Hikoya DAVOM ETGAN deb belgilanib, “Davom etayotgan” sahifasiga o‘tkaziladi.';

  @override
  String get completeStoryQuestion => 'Hikoya to\'liqmi?';

  @override
  String get continueStoryQuestion => 'Hikoya davom ettirilsinmi?';

  @override
  String get storyCompletedSuccess => 'Hikoya tugallandi! 🎉';

  @override
  String get storyReactivated => 'Hikoya qayta faollashtirildi.';

  @override
  String get editStoryDetails => 'Hikoya tafsilotlarini tahrirlash';

  @override
  String get isStoryPaidQuestion => 'Bu hikoya to\'lanadimi?';

  @override
  String get publishing => 'Chop etilmoqda...';

  @override
  String get storyPublishedSuccess => 'Hikoya chop etildi!';

  @override
  String get chapterUpdated => 'Bo\'lim yangilandi!';

  @override
  String get chapterAdded => 'Bo\'lim qo\'shildi';

  @override
  String get wordCountBonus => '🌟 1000+ so\'z! Olingan ballar.';

  @override
  String get chapterDeleted => 'Bo\'lim o\'chirildi.';

  @override
  String get deleteStoryQuestion => 'HIKOYA O‘CHIRILSINMI?';

  @override
  String get deleteStoryWarning =>
      'Bu amalni ortga qaytarib bo‘lmaydi.\n\n- Hikoya ma\'lumotlar bazasidan o\'chiriladi.\n- Barcha bo\'limlar o\'chiriladi.\n- Kitobxonlar kutubxonasidan olib tashlanadi.\n\nIshonchingiz komilmi?';

  @override
  String get yesDelete => 'Ha, o\'chirish';

  @override
  String get generalStats => 'UMUMIY STATTALAR';

  @override
  String get totalWords => 'JAMI SO\'ZLAR';

  @override
  String get totalComments => 'JAMI FILMLAR';

  @override
  String get totalLikes => 'JAMI LAYKLAR';

  @override
  String get readDuration => 'O‘QISH DAVDATI';

  @override
  String get chapterInteractionAnalysis =>
      'BO\'LMALARNING O\'zaro ta\'sirini tahlil qilish';

  @override
  String get mostRatedChapter => 'ENG BAHOLANGAN BOB';

  @override
  String get mostCommentedChapter => 'ENG KO\'P SHARX QILGAN BOB';

  @override
  String get scopeAnalysis => 'KO\'RMA TAHLILI';

  @override
  String get longestChapter => 'ENG UZUN BOB';

  @override
  String get shortestChapter => 'ENG QISQA BOB';

  @override
  String get noData => 'Maʼlumot yoʻq';

  @override
  String get noChaptersAdded => 'HECH QO‘SHIMCHA BO‘LMALAR.';

  @override
  String get scheduled => 'REJALDAGI';

  @override
  String get publishToAddChapters =>
      'BOBLAR QO\'SHISH UCHUN AVVAL HIKOYANI NOSOR QILING.';

  @override
  String get writeNewChapter => 'YANGI BOBNI YOZING';

  @override
  String get untitledChapter => 'Nomsiz bo\'lim';

  @override
  String get editorLoadError => 'Tahrirlovchini yuklashda xato';

  @override
  String get chapterUpper => 'BOB';

  @override
  String get aiWriterAssistant => '✨ AI yozuvchi yordamchisi';

  @override
  String get continueStory => 'Hikoyani davom ettirish';

  @override
  String get aiContinueDesc =>
      'Oldingi boblarni tahlil qiladi va davom ettiradi.';

  @override
  String get createDraftScene => 'Qoralama/sahna yarating';

  @override
  String get aiDraftDesc => 'Mavzu va belgilarni bering, sahna yarating.';

  @override
  String get fixGrammar => 'Grammatika va oqimni tuzatish';

  @override
  String get aiFixDesc => 'Joriy matnni tahrirlaydi.';

  @override
  String get sceneCreator => 'Sahna yaratuvchisi';

  @override
  String get sceneTopic => 'Sahna mavzusi / Voqea';

  @override
  String get sceneTopicHint => 'Masalan: Ahmad eski sandiqni topdi...';

  @override
  String get sceneCharacters => 'Sahnadagi qahramonlar';

  @override
  String get sceneCharactersHint => 'Masalan: Ahmad, Ayse...';

  @override
  String get aiReadingHistory => 'O\'tgan boblarni o\'qish va davom... 📖';

  @override
  String get storyContinued => 'Hikoya davom etdi! ✨';

  @override
  String get turkish => 'turkcha';

  @override
  String get english => 'Ingliz';

  @override
  String get russian => 'rus';

  @override
  String get german => 'nemis';

  @override
  String get french => 'frantsuz';

  @override
  String get spanish => 'ispancha';

  @override
  String get italian => 'italyancha';

  @override
  String get aiThinking => 'AI o\'ylaydi... 🤖';

  @override
  String get added => 'Qo\'shilgan';

  @override
  String get aiResults => 'AI natijalari';

  @override
  String get publishingOptions => 'Nashr qilish imkoniyatlari';

  @override
  String get publishNow => 'Hozir nashr qilish';

  @override
  String get publishNowDesc => 'Bo\'lim darhol ko\'rinadi.';

  @override
  String get schedulePublish => 'Nashrni rejalashtirish';

  @override
  String get schedulePublishDesc => 'Sana va vaqtni tanlash uchun aylantiring.';

  @override
  String get selectDate => 'Sana-ni tanlang';

  @override
  String get deleteChapter => 'Bo\'limni o\'chirish';

  @override
  String get deleteChapterConfirm =>
      'Haqiqatan ham bu bobni oʻchirib tashlamoqchimisiz?';

  @override
  String get draftSaved => 'Qoralama saqlandi.';

  @override
  String get editChapter => 'Bo\'limni tahrirlash';

  @override
  String get newChapter => 'Yangi bo\'lim';

  @override
  String get chapterTitleLabel => 'Bo\'lim sarlavhasi';

  @override
  String wordCount(int count) {
    return '$count So\'zlar';
  }

  @override
  String get attention => 'DIQQAT!';

  @override
  String get seederWarning =>
      'Bu ma\'lumotlar bazasiga 50 foydalanuvchi va yuzlab hikoyalarni qo\'shadi. Davom ettirilsinmi?';

  @override
  String get seederSuccess => 'Sinov maʼlumotlari muvaffaqiyatli yaratildi!';

  @override
  String get fixingData => 'Maʼlumotlar tuzatilmoqda... Iltimos, kuting.';

  @override
  String get dataFixed =>
      'Maʼlumotlar tuzatildi! Siz hozir qidirishingiz mumkin.';

  @override
  String get logoUpdated => 'LOGO YANGILANDI!';

  @override
  String get logoReset => 'SOVVUT LOGOGA SOZLASH.';

  @override
  String get paymentSuccess => 'TO\'LOV MUVAFFAQIYATLI.';

  @override
  String get requestRejected => 'SO\'ROV RAD ETILDI';

  @override
  String get userVerified =>
      'FOYDALANUVCHI TASHLAT ETDI! KO‘K SHAMOL BERILGAN.';

  @override
  String get featuredLimitError =>
      'KO\'RSATMA UCHUN FAQAT 5 TA KITOB QO\'SHISH MUMKIN.';

  @override
  String get addedToFeatured => 'KITOB KO\'RSATMAGA QO\'SHILDI!';

  @override
  String get removedFromFeatured => 'KITOB VITRONDAN O\'CHIRILDI!';

  @override
  String get addNewPackage => 'YANGI PAKET QO\'SHISH';

  @override
  String get editPackage => 'PAKETNI TAHRIRLASH';

  @override
  String get coinAmountHint => 'TANGA MUMKINTI (MIS: 100)';

  @override
  String get priceHint => 'NARX (TL) (MIS: 39,99)';

  @override
  String get deleteConfirmation => 'Tasdiqlashni o\'chirish';

  @override
  String get packageDeleteWarning => 'USHBU PAKET DO‘KONDAN O‘CHIRILADI.';

  @override
  String get adminPanel => 'ADMIN PANEL';

  @override
  String get dashboard => 'BOShQARISH BOSHQARMASI';

  @override
  String get sales => 'SOTISH';

  @override
  String get payments => 'TO\'LOVLAR';

  @override
  String get approvals => 'TASDIQLAR';

  @override
  String get store => 'DO‘KON';

  @override
  String get showcase => 'KO\'RMA';

  @override
  String get settings => 'SOZLAMALAR';

  @override
  String get generalStatus => 'UMUMIY STATUS';

  @override
  String get totalRevenue => 'UMUMIY DAROMAD';

  @override
  String get totalExpense => 'UMUMIY XARAJATLAR';

  @override
  String get netProfit => 'sof foyda';

  @override
  String get totalSales => 'UMUMIY SAVDOLAR';

  @override
  String get paidRequests => 'TO\'LIQ SO\'ROVLAR';

  @override
  String get databaseTools => 'MA\'LUMOTLAR BAZASI ASOBOTLARI';

  @override
  String get createTestData => 'TEST MA\'LUMOTLARI YARATISH (50 FOYDALANUVCHI)';

  @override
  String get fixData =>
      'MAVJUD MA\'LUMOTLARNI TUZLASH (Kalit so\'zlarni qo\'shish)';

  @override
  String get searchNameOrEmail => 'NOMI YOKI E-Pochta manzilini izlash';

  @override
  String get noRecordFound => 'HECH QANDAY YOZIB TOPIlmadi.';

  @override
  String get noRequests => 'MURAJAT YO\'Q.';

  @override
  String get noPendingRequests => 'HECH QURILMAGAN MUKARATLAR YO\'Q.';

  @override
  String get noEmail => 'E-Pochta YO\'Q';

  @override
  String get noPackagesAdd => 'PAKETLAR YO\'Q. QO\'SHISH (+)';

  @override
  String get codexCoin => 'CODEX COIN';

  @override
  String get searchBookTitle => 'KITOB NOMNI IZISH...';

  @override
  String get bookNotFound => 'KITOB TOPIlmadi.';

  @override
  String showcaseNumber(int number) {
    return 'Ko\'rgazma raqami: $number';
  }

  @override
  String get addToShowcase => 'KO\'RSATMAGA QO\'SHISH';

  @override
  String get full5of5 => 'TO\'LIQ (5/5)';

  @override
  String get appearanceLogo => 'Tashqi ko\'rinishi va logotipi';

  @override
  String get currentLogo => 'HOZIRGI LOGO';

  @override
  String get uploadLogo => 'LOGONI YUKLASH';

  @override
  String get resetToDefault => 'SUVGA SOZLASH';

  @override
  String logoSize(int size) {
    return 'LOGO oʻlchami: ${size}px';
  }

  @override
  String get themeColors => 'MAVZU RANGLARI';

  @override
  String get primaryColor => 'Asosiy rang';

  @override
  String get backgroundColor => 'FON RENGI';

  @override
  String get pickColor => 'Rangni tanlash';

  @override
  String get editorsChoice => 'MUHARRIR TANLOVI';

  @override
  String get readNow => 'HOZIR O\'QING';

  @override
  String get storiesOfTheDay => 'KUN HIKOYALARI 📅';

  @override
  String get completedStoriesSection => 'TUGLANGAN HIKOYALAR ✅';

  @override
  String get codexPicks => 'KODEKS TANLASHLARI ✨';

  @override
  String get immersiveStories => 'IMERSIV HIKOYALAR 😲';

  @override
  String get codexOriginals => 'KODEKS ASLI';

  @override
  String get popularTrend => 'MASHXUR VA TREND';

  @override
  String get browseCategories => 'KATEGORIYALARNI KO\'RING';

  @override
  String get homeTab => 'Uy';

  @override
  String get exploreTab => 'TASHLASH';

  @override
  String get writeTab => 'Yozing';

  @override
  String get libraryTab => 'KUTUBXONA';

  @override
  String get profileTab => 'PROFIL';

  @override
  String get codexAiEnabled => 'CODEX AI YOQILGAN';

  @override
  String get aiRequirementTitle => '💡 Tizim talablari';

  @override
  String get aiRequirementBody =>
      'Codex AI - bu hikoya qahramonlari bilan real vaqt rejimida muloqot qilish imkonini beruvchi yuqori samarali razvedka. Eng yaxshi tajriba uchun biz quyidagi xususiyatlarni tavsiya qilamiz:';

  @override
  String get aiWarningRisk =>
      '⚠️ Ogohlantirish: Talablardan past boʻlgan qurilmalarda kechikish yoki kutilmagan nosozliklar yuz berishi mumkin.';

  @override
  String get aiMinRam => '• Minimal 4 GB RAM (6 GB+ tavsiya etiladi)';

  @override
  String get aiGpuRequired => '• OpenCL qo\'llab-quvvatlovchi GPU';

  @override
  String get startAiChat => 'AI Chatni boshlang';

  @override
  String get writersOfWeek => 'HAFTA YAZISHLARI';

  @override
  String get mostActive => 'ENG FAOL';

  @override
  String get continueReading => 'O\'QISHDA DAVOM ETISH';

  @override
  String get whereYouLeftOff => 'Siz qoldirgan joy';

  @override
  String get noStories => 'Hozircha hikoyalar yoʻq.';

  @override
  String get writersFlow => 'Yozuvchilar oqimi';

  @override
  String get storyDownloading => 'Hikoya yuklab olinmoqda...';

  @override
  String get downloadComplete => 'Yuklab olish tugallandi!';

  @override
  String get deleteConfirmationTitle => 'Oʻchirilsinmi?';

  @override
  String get deleteConfirmationBody =>
      'Bu hikoya qurilmangizdan oʻchirib tashlanadi.';

  @override
  String get downloadsDeleted => 'Yuklashlar oʻchirildi.';

  @override
  String get addedToLibrary => 'Kutubxonaga qo\'shildi!';

  @override
  String get removedFromLibrary => 'Kutubxonadan olib tashlandi.';

  @override
  String get offlineWarning => 'Internet va hikoya yuklab olinmagan.';

  @override
  String get offlineSelectChapter => 'Oflayn rejim: Iltimos, bobni tanlang.';

  @override
  String get noChapters => 'Hali boblar yo\'q.';

  @override
  String get chapter => 'Bob';

  @override
  String get chapters => 'Boblar';

  @override
  String get chapterNotDownloaded => 'Ushbu bo\'lim yuklab olinmagan!';

  @override
  String get lockedChapter => 'Qulflangan bo\'lim';

  @override
  String get lockedContentWarning =>
      'Bu Codex Original kontentidir. Oʻqish uchun qulfni ochishingiz kerak.';

  @override
  String get unlock => 'Qulfni ochish';

  @override
  String get unlockCost => 'Narxi: 5 tanga';

  @override
  String get chapterUnlockedEnjoy => 'Bob ochildi! Rohatlaning.';

  @override
  String get insufficientCoins => 'Tangalar yetarli emas';

  @override
  String get insufficientCoinsBody =>
      'Balansingiz yetarli emas. Do\'konga boringmi?';

  @override
  String get goToStore => 'Do\'konga o\'ting';

  @override
  String get tipSent => 'Maslahat yuborildi!';

  @override
  String get supportAuthor => 'Yordamchi muallif';

  @override
  String get supportAuthorBody =>
      'Agar sizga ushbu hikoya yoqqan bo\'lsa, muallifni qo\'llab-quvvatlash uchun tangalar yuborishingiz mumkin.';

  @override
  String get likes => 'Yoqadi';

  @override
  String get comments => 'Fikrlar';

  @override
  String get views => 'ko\'rishlar';

  @override
  String get readingTime => 'min o\'qish';

  @override
  String get offlineMode => 'Oflayn rejim';

  @override
  String get storyDownloadedOfflineMsg =>
      'Bu hikoya yuklab olingan. Siz o\'qishni boshlashingiz mumkin.';

  @override
  String get deleteOfflineData => 'Hikoyani oʻchirish (oflayn maʼlumotlar)';

  @override
  String get noInternetOrStoryNotFound =>
      'Hech qanday internet yoki hikoya topilmadi.';

  @override
  String get author => 'Muallif';

  @override
  String get noSummary => 'Xulosa yo\'q.';

  @override
  String get summary => 'Xulosa';

  @override
  String get characters => 'Qahramonlar';

  @override
  String get adultWarning => 'VATTA (18+)';

  @override
  String get general => 'General';

  @override
  String get copyrightUnknown => 'Mualliflik huquqi noma\'lum';

  @override
  String get startReading => 'O\'qishni boshlang';

  @override
  String get youMayAlsoLike => 'Sizga ham yoqishi mumkin';

  @override
  String get cost5Coins => 'Narxi: 5 tanga';

  @override
  String get chapterUnlockedMsg => 'Bob ochildi! Rohatlaning.';

  @override
  String get tipSentMsg => 'Maslahat yuborildi!';

  @override
  String get downloadCompleteMsg => 'Yuklab olish tugallandi!';

  @override
  String get insufficientBalance => 'BALANS EMAS';

  @override
  String get tipSentSuccess => 'MASLAHAT YUBORILDI! 🎉';

  @override
  String get chapterLockedTitle => 'Bo\'lim qulflangan';

  @override
  String get chapterLockedDesc =>
      'Oʻqish uchun ushbu Codex Original bobini ochishingiz kerak.';

  @override
  String get unlockWith5Coins => '5 tanga bilan qulfni oching';

  @override
  String get addInlineComment => 'Inline izoh qo\'shing';

  @override
  String get commentedText => 'Sharhlangan matn:';

  @override
  String get yourComment => 'Sizning fikringiz:';

  @override
  String get writeYourOpinion => 'Fikringizni yozib qoldiring...';

  @override
  String get saveComment => 'Fikrni saqlash';

  @override
  String get inlineCommentSaved => 'Inline fikr saqlandi!';

  @override
  String get chapterComments => 'Bo\'lim sharhlari';

  @override
  String get inlineComments => 'Inline sharhlar';

  @override
  String get beFirstToComment => 'Birinchi bo\'lib fikr bildiring!';

  @override
  String get noInlineComments =>
      'Hozircha ichki sharhlar yoʻq. Bitta qo\'shish uchun matnni tanlang!';

  @override
  String get writeChapterComment => 'Fikringizni yozib qoldiring...';

  @override
  String get commentSent => 'Fikr yuborildi!';

  @override
  String get appearanceSettings => 'Tashqi ko\'rinish sozlamalari';

  @override
  String get theme => 'Mavzu';

  @override
  String get dayTheme => 'kun';

  @override
  String get sepiaTheme => 'Sepiya';

  @override
  String get nightTheme => 'Kecha';

  @override
  String get fontSize => 'Shrift hajmi';

  @override
  String get fontType => 'Shrift turi';

  @override
  String get defaultFont => 'Standart';

  @override
  String get serifFont => 'Serif';

  @override
  String get monospaceFont => 'Bir fazo';

  @override
  String get supportWriterTitle => 'Yozuvchini qo\'llab-quvvatlang 🎁';

  @override
  String get supportWriterDesc =>
      'Muallifga minnatdorchilik bildirish uchun tangalar yuboring.';

  @override
  String get editProfile => 'PROFILNI TAHRIRLASH';

  @override
  String get setProfilePic => 'Profil rasmini o\'rnatish';

  @override
  String get setCoverPic => 'Muqova rasmini o\'rnatish';

  @override
  String get usernameError =>
      'Foydalanuvchi nomi kamida 4 ta belgidan iborat boʻlishi va boʻsh joy boʻlmasligi kerak.';

  @override
  String get basicInfo => 'ASOSIY MA\'LUMOT';

  @override
  String get displayName => 'NOMNI KO\'RSATISH';

  @override
  String get usernameLabel => 'USERNAME';

  @override
  String get bioLabel => 'BIO';

  @override
  String get details => 'TAFsilotlar';

  @override
  String get location => 'JOYER';

  @override
  String get birthDateLabel => 'TUGʻILGAN KUNI (KK-AA-YYYY)';

  @override
  String get writingStyle => 'Yozish uslubi';

  @override
  String get website => 'WEB-SAYT';

  @override
  String get favGenre => 'Sevimli janr';

  @override
  String get updateFullStory => 'Toʻliq hikoyani yangilang';

  @override
  String get updated => 'Yangilandi!';

  @override
  String get writerWallet => 'Yozuvchi hamyon 💰';

  @override
  String get pleaseLogin => 'Iltimos, tizimga kiring.';

  @override
  String get walletNotFound => 'Hamyon maʼlumotlari topilmadi.';

  @override
  String get activateWallet => 'Wallet-ni faollashtirish';

  @override
  String get totalEarnings => 'Jami daromad';

  @override
  String get earned => 'Ishlagan';

  @override
  String get commission => 'Komissiya';

  @override
  String get net => 'to\'r';

  @override
  String get withdrawMoney => 'Pulni yechib olish';

  @override
  String get lastTransactions => 'Oxirgi operatsiyalar';

  @override
  String get noTransactions => 'Hozircha tranzaksiya yo‘q.';

  @override
  String get boughtChapter => 'bo\'limni sotib oldi';

  @override
  String get withdrawalRequest => 'Pul o\'tkazish talabi';

  @override
  String withdrawableAmount(double amount) {
    return 'Yechib olinadigan: $amount ₺';
  }

  @override
  String get fullName => 'To\'liq ism';

  @override
  String get iban => 'IBAN';

  @override
  String get amountTL => 'Miqdori (TL)';

  @override
  String get submitRequest => 'So‘rov yuborish';

  @override
  String get requestReceived => 'Pul o\'tkazish so\'rovi qabul qilindi!';

  @override
  String get newFollower => 'Yangi obunachi 🎉';

  @override
  String get startedFollowingYou => 'sizni kuzatishni boshladi!';

  @override
  String get unfollow => 'KUZATIB BERISH';

  @override
  String get follow => 'Kuzatish';

  @override
  String get weeklyRank => 'HAFTALIK MARTA';

  @override
  String youAreRanked(int rank) {
    return 'SIZ #$rank O\'RNATISHINGIZ';
  }

  @override
  String get readingStats => 'O\'QISH STATASI';

  @override
  String get words => 'SO\'ZLAR';

  @override
  String get books => 'KITOBLAR';

  @override
  String get points => 'BAXTA';

  @override
  String get streak => 'STREAK';

  @override
  String get badgeCollection => 'NIZNING TO\'PLAMI';

  @override
  String get favGenres => 'SEVIMLI JANRLAR';

  @override
  String get viewTable => 'JADVALNI KO\'RISH';

  @override
  String get stories => 'HIKOYALAR';

  @override
  String get boards => 'BOSHQARMASI';

  @override
  String get achievements => 'Yutuqlar';

  @override
  String get about => 'HAQIDA';

  @override
  String get addNewPhoto => 'YANGI FOTO QO‘SHISH';

  @override
  String get uploading => 'Yuklanmoqda...';

  @override
  String get boardEmpty => 'BOSH BOSH';

  @override
  String get sharePhoto => 'RASMNI ULOSING';

  @override
  String get writeDescription => 'Tavsif yozing...';

  @override
  String get fastUploadStarted => 'Tez yuklash boshlandi...';

  @override
  String get success => 'MUVAFFAQIYAT!';

  @override
  String get deletePhotoWarning =>
      'Bu surat panelingizdan butunlay oʻchirib tashlanadi.';

  @override
  String get photoDeleted => 'Surat oʻchirildi.';

  @override
  String get wordHunter => 'SO\'Z OVCHI';

  @override
  String get chapterBeast => 'HAYVONLI BOB';

  @override
  String get masterWriter => 'MASTUR YOZuvchi';

  @override
  String get wordWizard => 'SOʻZ SEHRORI';

  @override
  String get commentator => 'KOMMENTATOR';

  @override
  String get critic => 'TANIQIDAN';

  @override
  String get phenomenon => 'FENOMENON';

  @override
  String get explorer => 'EXPLORER';

  @override
  String get streakCatcher => 'STREAK CATCHER';

  @override
  String get librarian => 'KUTUBXONACHI';

  @override
  String noStoriesInCat(String category) {
    return '\'$category\' ichida hikoyalar yo\'q.';
  }

  @override
  String get messages => 'Xabarlar';

  @override
  String get noMessagesYet => 'Hali hech qanday xabar yo\'q.';

  @override
  String get searchUser => 'Foydalanuvchini qidirish...';

  @override
  String get userNotFound => 'Foydalanuvchi topilmadi';

  @override
  String get noChatHistory => 'Tarix yo\'q. Salom ayting! 👋';

  @override
  String get photoMessage => '📷 Surat';

  @override
  String get writeMessage => 'Xabar yozish...';

  @override
  String get rooms => 'Xonalar';

  @override
  String get pinnedMessages => 'Belgilangan xabarlar';

  @override
  String slowModeHint(int count) {
    return 'Sekin rejim faol (${count}s)';
  }

  @override
  String messageInRoomHint(String roomName) {
    return '${roomName}dagi xabar...';
  }

  @override
  String get searchMessagesHint => 'Xabarlarda qidirish...';

  @override
  String get channelType => 'Kanal turi';

  @override
  String get generalChannel => 'Umumiy (Har kim yozishi mumkin)';

  @override
  String get announcementChannel => 'Anons kanali';

  @override
  String get onlyAdminsCanPost => 'Faqat adminlar yozishi mumkin.';

  @override
  String get channelName => 'Kanal nomi';

  @override
  String get readingBuddy => 'O\'qish Do\'stim';

  @override
  String get matchModeClosed => 'Match rejimi yopildi';

  @override
  String get matchModeDesc =>
      'Siz bilan bir xil kitoblarni o\'qiyotgan odamlar bilan uchrashish uchun moslik tizimini yoqing.\n\nSizning suratlaringiz va qiziqishlaringiz kartangiz vazifasini bajaradi.';

  @override
  String get startMatching => 'Moslashni boshlang';

  @override
  String get whoAreYouLookingFor => 'Kimni qidiryapsiz?';

  @override
  String get everyone => 'Hamma';

  @override
  String get matchFound => '🔥 TOPILDI!';

  @override
  String matchedWith(String name) {
    return 'Siz $name bilan mos keldingiz!';
  }

  @override
  String get startChattingDesc =>
      'Siz chatni Xabarlar ekranida boshlashingiz mumkin.';

  @override
  String get keepSwiping => 'Surishda davom eting';

  @override
  String get writeMessageBtn => 'Xabar yozish';

  @override
  String get noOneLeft => 'Hozircha o‘yinlar qolmadi.';

  @override
  String noOneInCat(String category) {
    return '$category ichida hech kim topilmadi.';
  }

  @override
  String get resetHistoryRetry =>
      'Tarixni asl holatiga qaytarish va qayta urinish';

  @override
  String get sameBookReason => 'Xuddi shu kitobni o\'qish 📖';

  @override
  String get commonInterestsReason => 'Umumiy manfaatlar 🎭';

  @override
  String get discoverNewReason => 'Yangi kimnidir kashf eting 👋';

  @override
  String get myLibrary => 'MENING KUTUBXONAM';

  @override
  String get downloads => 'YUKLAMALAR';

  @override
  String get libraryEmpty =>
      'Kutubxona boʻsh.\nExplore-dan hikoyalar qo\'shing!';

  @override
  String get downloadsEmpty =>
      'Yuklashlar yoʻq.\nHikoya tafsilotlaridan yuklab olishingiz mumkin.';

  @override
  String get deletingAllNotifications =>
      'Barcha bildirishnomalar oʻchirilmoqda...';

  @override
  String get noNotificationsToDelete =>
      'Oʻchirish uchun bildirishnomalar yoʻq.';

  @override
  String notificationsDeletedSuccess(int count) {
    return '$count bildirishnomalari oʻchirildi.';
  }

  @override
  String deleteError(String error) {
    return 'Oʻchirishda xatolik: $error';
  }

  @override
  String get notifications => 'Bildirishnomalar';

  @override
  String get deleteAllConfirm => 'Hammasini o\'chirish';

  @override
  String get deleteAllWarning =>
      'Barcha bildirishnomalar o\'chiriladi. Ishonchingiz komilmi?';

  @override
  String get profileInfoMissing =>
      'Profil maʼlumotlari yetishmayapti. Bildirishnomani ro\'yxatdan o\'tkazish xatosi.';

  @override
  String get noNotifications => 'Hozircha bildirishnomalar yo‘q.';

  @override
  String get newChapterPrefix => 'Yangi bo\'lim:';

  @override
  String get newInlineCommentTitle => 'Yangi Inline Sharh 💬';

  @override
  String commentedOnSelection(String name) {
    return '$name tanlovingizga fikr bildirdi.';
  }

  @override
  String get deleteAccountWarning =>
      'Agar siz 30 kun ichida tizimga kirsangiz, hisobingizni tiklashingiz mumkin.\n30 kundan keyin barcha ma\'lumotlar DOIMIY O\'CHIRiladi.';

  @override
  String get continueBtn => 'DAVOM ETISH';

  @override
  String get securityCheck => 'XAVFSIZLIK TEKSHIRISHI';

  @override
  String get enterPasswordConfirm => 'Tasdiqlash uchun parolni kiriting.';

  @override
  String get verificationRequest => 'TASHLATISH SO\'ROV';

  @override
  String get verificationRequestDesc =>
      'Hisobingiz asl va diqqatga sazovor ekanligini tasdiqlaysizmi?\n\nAdministrator panelida so\'rov yaratiladi.';

  @override
  String get submitApplication => 'MUROJAATNI YUBORISH';

  @override
  String get applicationSent => 'Ilova muvaffaqiyatli yuborildi!';

  @override
  String get verifiedAccount => 'TASHLATILANGAN HISOB';

  @override
  String get applicationUnderReview => 'ILOVA koʻrib chiqilmoqda';

  @override
  String get requestVerification => 'TASHLATISHNI SO\'RASH';

  @override
  String get account => 'HISOB';

  @override
  String get logout => 'Chiqish';

  @override
  String get codexStore => 'Codex do\'koni 💎';

  @override
  String get webPaymentNotSupported => 'Veb-to‘lov qo‘llab-quvvatlanmaydi';

  @override
  String get useMobileForCoins =>
      'Tangalar sotib olish yoki reklamalarni tomosha qilish uchun mobil ilovamizdan foydalaning.';

  @override
  String get paymentFailed => 'Toʻlov amalga oshmadi.';

  @override
  String coinsLoadedSuccess(int amount) {
    return 'Muvaffaqiyat! $amount tangalar yuklandi.';
  }

  @override
  String get freeCoin => 'Bepul tanga';

  @override
  String get watchAdEarnCoin => 'Reklamani tomosha qiling, 1 tanga ishlang!';

  @override
  String get watch => 'KO\'RING';

  @override
  String get googlePlayPackages => 'Google Play paketlari';

  @override
  String get appStorePackages => 'App Store paketlari';

  @override
  String get productNotFound => 'Mahsulot topilmadi.';

  @override
  String get storeConnectionFailed => 'Doʻkonga ulanish amalga oshmadi.';

  @override
  String get leaderboard => 'Peshqadamlar jadvali 🏆';

  @override
  String get metricWord => 'So\'z';

  @override
  String get metricRating => 'Reyting';

  @override
  String get metricFollower => 'Izdosh';

  @override
  String shareImageText(String url) {
    return 'Buni Codex ilovasida tekshiring: $url';
  }

  @override
  String get ended => 'TUGADI';

  @override
  String get continueReadingBtn => 'O\'qishni davom ettiring';

  @override
  String get newMatchGreeting => 'Bu o\'yin! Salom ayting 👋';

  @override
  String get ongoing => 'Davom etilmoqda';

  @override
  String get newStory => 'Yangi Hikoya';

  @override
  String get categorySelectLabel => 'Kategoriya tanlash';

  @override
  String get youngAdult => 'Yosh kattalar';

  @override
  String get newAdult => 'Yangi kattalar';

  @override
  String get adult => 'Voyaga etgan';

  @override
  String get createStoryTitle => 'Hikoya yaratish';

  @override
  String get createButton => 'Yaratish';

  @override
  String get coverSelect => 'Muqova ni tanlang';

  @override
  String get pickCategory => 'Kategoriyani tanlang';

  @override
  String get addCharacterLabel => 'Belgi qo\'shish';

  @override
  String get targetAudienceLabel => 'Maqsadli auditoriya';

  @override
  String get descriptionIntroLabel => 'Kirish / Tavsif';

  @override
  String get aiIntroButton => 'AI bilan kirishni yozing';

  @override
  String get introHint => 'Hikoyangizni qisqacha tanishtiring...';

  @override
  String get addTagLabel => 'Teg qo\'shish';

  @override
  String get copyrightsLabel => 'Mualliflik huquqi';

  @override
  String get copyrightTypeLabel => 'Mualliflik huquqi turi';

  @override
  String get copyrightAcceptLabel =>
      'Men mualliflik huquqi va qoidalarni qabul qilaman.';

  @override
  String get searchHint => 'Kitob, mavzu yoki teg qidirish...';

  @override
  String categorySearchHint(String categoryName) {
    return '$categoryName ichida qidirish...';
  }

  @override
  String get works => 'Ishlar';

  @override
  String get woman => 'Ayol';

  @override
  String get man => 'Odam';

  @override
  String get startChatting => 'Suhbatni boshlash';

  @override
  String get matchScreenTitle => 'Mos ekran';

  @override
  String get filter => 'Filtr';

  @override
  String get noMatchesLeft => 'Hech qanday moslik qolmadi';

  @override
  String noMatchesFilter(String gender) {
    return '$gender ichida hech qanday moslik topilmadi';
  }

  @override
  String get resetHistory => 'Tarixni tiklash';

  @override
  String get notSpecified => 'Belgilanmagan';

  @override
  String get catAction => 'Harakat';

  @override
  String get catSciFi => 'Ilmiy-fantastik';

  @override
  String get catDystopia => 'Distopiya';

  @override
  String get catFantasy => 'Fantaziya';

  @override
  String get catTeen => 'Yoshlar uchun fantastika';

  @override
  String get catChickLit => 'ChickLit';

  @override
  String get catThriller => 'Triller';

  @override
  String get catMystery => 'Sir';

  @override
  String get catHorror => 'Dahshat';

  @override
  String get catWerewolf => 'Bo\'ri';

  @override
  String get catNonFiction => 'Badiiy bo\'lmagan';

  @override
  String get catHumor => 'Hazil';

  @override
  String get catParanormal => 'paranormal';

  @override
  String get catRomance => 'Romantika';

  @override
  String get catSpiritual => 'Ruhiy';

  @override
  String get catPoetry => 'She\'riyat';

  @override
  String get catHistorical => 'Tarixiy fantastika';

  @override
  String get catVampire => 'Vampir';

  @override
  String get catLiterary => 'Badiiy adabiyot';

  @override
  String get catFanfic => 'Fanfik';

  @override
  String get catDrama => 'Drama';

  @override
  String get catFuturistic => 'Futuristik';

  @override
  String get catClassics => 'Klassikalar';

  @override
  String get catBiography => 'Biografiya';

  @override
  String get catPhilosophy => 'Falsafa';

  @override
  String get catNovella => 'novella';

  @override
  String get cantStopReading => 'O\'qishni to\'xtatib bo\'lmaydi';

  @override
  String get home => 'Uy';

  @override
  String get explore => 'Tadqiq qiling';

  @override
  String get write => 'Yozing';

  @override
  String get library => 'Kutubxona';

  @override
  String get profile => 'Profil';

  @override
  String get writersOfTheWeek => 'Hafta yozuvchilari';

  @override
  String get downloaded => 'Yuklab olingan';

  @override
  String get emptyLibrary =>
      'Kutubxona boʻsh. Explore-dan yangi hikoyalar qo‘shing.';

  @override
  String get emptyDownloads => 'Hali hech qanday hikoya yuklab olinmagan.';

  @override
  String get sendTip => 'Maslahat yuborish';

  @override
  String get profileTitle => 'Profil';

  @override
  String get followers => 'obunachi';

  @override
  String get following => 'Kuzatish';

  @override
  String get readingLists => 'KOLEKSIYALAR';

  @override
  String get aboutMe => 'Men haqimda';

  @override
  String get joined => 'Qoʻshildi';

  @override
  String get logOut => 'Chiqish';

  @override
  String get deleteAccount => 'Hisobni o\'chirish';

  @override
  String get noWorksYet => 'Hali hech qanday asar ulashilmadi.';

  @override
  String get noReadingLists => 'Oʻqish roʻyxati hali yaratilmagan.';

  @override
  String get editProfileTitle => 'Profilni tahrirlash';

  @override
  String get changeProfilePhoto => 'Profil fotosuratini o\'zgartirish';

  @override
  String get changeCoverPhoto => 'Muqova fotosuratini o\'zgartirish';

  @override
  String get enterUsername => 'Foydalanuvchi nomini kiriting';

  @override
  String get bioHint => 'O\'zingizga qisqacha ta\'rif bering...';

  @override
  String get websiteHint => 'Veb-sayt yoki ijtimoiy tarmoq havolasi';

  @override
  String get locationHint => 'Shahar, mamlakat';

  @override
  String get saveChanges => 'O\'zgarishlarni saqlash';

  @override
  String get profileUpdated => 'Profil muvaffaqiyatli yangilandi!';

  @override
  String get uploadingImage => 'Rasm yuklanmoqda...';

  @override
  String get imageUploadError => 'Rasmni yuklashda xatolik yuz berdi.';

  @override
  String get enterValidUrl => 'Yaroqli URL manzilini kiriting.';

  @override
  String get createdBoards => 'Yaratilgan kengashlar';

  @override
  String get earnedBadges => 'Qabul qilingan nishonlar';

  @override
  String get totalPoints => 'Jami ball';

  @override
  String get userBio => 'Foydalanuvchi bio';

  @override
  String get noBadgesYet => 'Hozircha nishonlar olinmagan.';

  @override
  String get supportButton => 'Qo\'llab-quvvatlash';

  @override
  String get sendGift => 'Sovg\'a yuborish';

  @override
  String get gift => 'Sovg\'a';

  @override
  String get supportConfirmTitle => 'Yozuvchini qo\'llab-quvvatlash';

  @override
  String get supportConfirmMsg =>
      'Ushbu hikoyani qo\'llab-quvvatlash uchun tangalar yubormoqchimisiz?';

  @override
  String get giftSentThanks => 'Qo\'llab-quvvatlaganingiz uchun tashakkur! 🎁';

  @override
  String get onlineStatus => 'Onlayn';

  @override
  String get offlineStatus => 'Oflayn';

  @override
  String get typingStatus => 'Yozilmoqda...';

  @override
  String lastSeen(String time) {
    return 'Oxirgi koʻrish: $time';
  }

  @override
  String get typeSomething => 'Biror narsa yozing...';

  @override
  String get deleteChatTitle => 'Chatni oʻchirish';

  @override
  String get deleteChatConfirm =>
      'Bu chat butunlay oʻchirib tashlanadi. Ishonchingiz komilmi?';

  @override
  String get blockUserTitle => 'Foydalanuvchini bloklash';

  @override
  String get blockUserConfirm =>
      'Haqiqatan ham bu foydalanuvchini bloklamoqchimisiz?';

  @override
  String get muteNotifications => 'Bildirishnomalar ovozini oʻchirish';

  @override
  String get unmuteNotifications => 'Bildirishnomalar ovozini yoqish';

  @override
  String get yesterday => 'Kecha';

  @override
  String get audioMessage => 'Audio xabar';

  @override
  String get videoMessage => 'video';

  @override
  String get fileMessage => 'Fayl';

  @override
  String get markAllRead => 'Hammasini o\'qilgan deb belgilang';

  @override
  String get clearAll => 'Hammasini tozalash';

  @override
  String get notificationSettings => 'Bildirishnoma sozlamalari';

  @override
  String newFollowerNotif(String name) {
    return '$name sizni kuzatishni boshladi.';
  }

  @override
  String likedStoryNotif(String name, String storyTitle) {
    return '$name hikoyangiz yoqdi: $name';
  }

  @override
  String commentedNotif(String name) {
    return '$name hikoyangizga fikr bildirdi.';
  }

  @override
  String newChapterNotif(String storyTitle) {
    return 'Yangi bo\'lim';
  }

  @override
  String get systemMessage => 'Tizim xabari';

  @override
  String get earlier => 'Avvalroq';

  @override
  String get newNotif => 'Yangi';

  @override
  String get monthlyRank => 'Oylik reyting';

  @override
  String get allTimeRank => 'Hamma vaqt';

  @override
  String get topWriters => 'Eng yaxshi yozuvchilar';

  @override
  String get topReaders => 'Eng yaxshi kitobxonlar';

  @override
  String get rankColumn => 'Daraja';

  @override
  String get scoreColumn => 'Gol';

  @override
  String get userColumn => 'Foydalanuvchi';

  @override
  String get retention => 'Saqlash';

  @override
  String get audience => 'Tomoshabinlar';

  @override
  String get avgReadingTime => 'Oʻrtacha O\'qish vaqti';

  @override
  String get readerRetention => 'O\'quvchini saqlash';

  @override
  String get ageGroups => 'Yosh guruhlari';

  @override
  String get dailyReadsTitle => 'Kundalik o\'qishlar (oxirgi 14 kun)';

  @override
  String get noDailyData => 'Hozircha kunlik maʼlumotlar yoʻq.';

  @override
  String get dailyDataDesc =>
      'O\'qish boshlanishi bilan bu erda sanaga asoslangan grafikni ko\'rasiz.';

  @override
  String get noReadingData => 'Hozircha oʻqish maʼlumotlari yoʻq.';

  @override
  String get readingDataDesc =>
      'O\'quvchilar boblarni o\'qiyotganda grafik paydo bo\'ladi.';

  @override
  String get realReadingStats =>
      'Boblar bo\'yicha haqiqiy o\'qish statistikasi';

  @override
  String get noAudienceData => 'Auditoriya maʼlumotlari yetarli emas.';

  @override
  String get audienceDataDesc =>
      'Ma\'lumotlar auditoriya o\'sishi bilan paydo bo\'ladi.';

  @override
  String get writerSubscription => 'Yozuvchi obunasi';

  @override
  String get subscribe => 'OBUNA BO\'LING';

  @override
  String get subscribed => 'Obuna boʻlgan';

  @override
  String subscriptionInfo(int amount) {
    return 'Obuna: $amount tangalar / oy';
  }

  @override
  String get subscribeConfirm => 'Obuna bo\'lishni xohlaysizmi?';

  @override
  String subscribeDesc(String name, int amount) {
    return 'Oylik obuna bo\'lish orqali muallifni $name qo\'llab-quvvatlang.\n\nNarxi: $name tangalar';
  }

  @override
  String get insufficientCoinsSub => 'Balans yetarli emas. Do\'konga boringmi?';

  @override
  String get subscriptionSuccess => 'Muvaffaqiyatli obuna bo\'ldi!';

  @override
  String get subscriptionRevenue => 'Daromad ustunligidan foyda olish';

  @override
  String get shareQuote => 'Iqtibosni baham ko\'rish';

  @override
  String get shareAsImage => 'Rasm sifatida ulashing';

  @override
  String get shareOnInstagram => 'Ulashish';

  @override
  String quoteFromStory(String storyTitle) {
    return '$storyTitle dan iqtibos...';
  }

  @override
  String get codexOriginal => 'KODEKS ORIGINAL';

  @override
  String get subscriptionApply => 'Abonent mualliflik arizasi';

  @override
  String get subscriptionActive => 'Obuna faol';

  @override
  String get subscriptionPending => 'Obuna arizasi kutilmoqda';

  @override
  String get subscriptionDialogTitle => 'OBUNA BILAN ILOVA';

  @override
  String get subscriptionRequirementMsg =>
      'Daromad olish va obunalarni ochish uchun siz quyidagilarga javob berishingiz kerak:';

  @override
  String get subscriptionRequirement1 => 'Kamida 1 ta kitob nashr eting';

  @override
  String get subscriptionRequirement2 => '10 000 jami o\'qilgan';

  @override
  String get verificationRequirement3 => '1000 obunachi';

  @override
  String get verificationRequirementMsg =>
      'Tasdiqlangan nishon (Moviy belgi) uchun siz quyidagilarni bajarishingiz kerak:';

  @override
  String get verificationApply => 'Hisobni tekshirish uchun ariza';

  @override
  String get verificationPending => 'Tasdiqlash uchun ariza kutilmoqda';

  @override
  String get verificationActive => 'Tasdiqlangan hisob';

  @override
  String get sendApplication => 'MUROJAATNI YUBORISH';

  @override
  String get cleanupFeatured => 'Yaroqsiz yozuvlarni tozalang';

  @override
  String cleanupFeaturedSuccess(int count) {
    return '$count yaroqsiz yozuvlar tozalandi.';
  }

  @override
  String subscribeAuthorTitle(String name) {
    return '$name obuna bo\'ling!';
  }

  @override
  String get subscribeBenefit =>
      'Eksklyuziv tarkibga kiring va muallifingizni qo\'llab-quvvatlang.';

  @override
  String get startSubscription => 'OBUNANI BOSHLASH';

  @override
  String get searchPlaceholder => 'Kitob yoki muallifni qidiring...';

  @override
  String get noResultsFound => 'Hech qanday natija topilmadi';

  @override
  String get offlineSyncError =>
      'Oflayn maʼlumotlarni sinxronlash amalga oshmadi.';

  @override
  String get minWithdrawLimit => 'Minimal pul olish chegarasi';

  @override
  String get minWithdrawLimitShort => 'Min. Olib tashlash';

  @override
  String get insufficientLimit => 'Limit yetarli emas';

  @override
  String get giftAndSales => 'Sovg\'alar va bo\'limlarni sotish';

  @override
  String get subscriptionEarnings => 'Obuna daromadlari';

  @override
  String get grossEarnings => 'Yalpi daromad:';

  @override
  String get deductionRate => 'Chegirma stavkasi:';

  @override
  String get netEarnings => 'Sof daromad:';

  @override
  String get subscriptionIncome => 'Obuna daromadi';

  @override
  String get chapterSaleIncome => 'Sotish bo\'yicha daromad';

  @override
  String get unknownReader => 'Noma\'lum o\'quvchi';

  @override
  String get globalPaymentInfo => 'Swift / Payoneer / Wallet ID';

  @override
  String get sponsoredAd => 'Homiylik qilingan reklama';

  @override
  String get adDescription =>
      'Premium olish orqali reklamalarni olib tashlang!';

  @override
  String get lookNow => 'Hozir tekshiring';

  @override
  String crossedPathMsg(String roadName) {
    return 'Siz $roadName da yo\'llarni kesib o\'tdingiz';
  }

  @override
  String get reportUser => 'Foydalanuvchi haqida xabar berish';

  @override
  String get reportReasonDesc => 'Sababingizni ayting:';

  @override
  String get reason => 'Sabab...';

  @override
  String get userUnblocked => 'Foydalanuvchi blokdan chiqarildi.';

  @override
  String get youBlockedThisUser =>
      'Siz bu foydalanuvchini blokladingiz. Xabar yuborib bo\'lmadi.';

  @override
  String get editMessage => 'Tahrirlash';

  @override
  String get deleteMessage => 'Xabarni o\'chirish';

  @override
  String get replyMessage => 'Javob bering';

  @override
  String get messageDeleted => 'Bu xabar oʻchirildi';

  @override
  String get messageEdited => '(tahrirlangan)';

  @override
  String get you => 'Siz';

  @override
  String get privacyPolicyTitle => 'Maxfiylik siyosati';

  @override
  String get termsOfUseTitle => 'Foydalanish shartlari';

  @override
  String get privacyPolicyContent =>
      'MAXFIYLIK SIYoSATI VA MA\'LUMOTLARNI HIMOYALASH\nOxirgi yangilangan: 2025-yil 27-dekabr\n\n1. KIRISH\nCodex (\"Ilova\", \"Biz\"), foydalanuvchilarimiz (\"Foydalanuvchi\", \"Siz\") maxfiyligini himoya qilishga intiladi. Ushbu Maxfiylik siyosati bizning mobil ilovamizdan foydalanganda shaxsiy ma\'lumotlaringiz qanday to\'planishi, qayta ishlanishi, saqlanishi va almashishi haqida batafsil ma\'lumot beradi.\n\n2. TO\'PLANGAN MA\'LUMOTLAR\nXizmatlarimizni taqdim etish va yaxshilash uchun biz quyidagi turdagi ma\'lumotlarni yig\'amiz:\n\nA. Siz taqdim etgan ma\'lumotlar:\n• Hisob ma\'lumotlari: elektron pochta manzili, foydalanuvchi nomi, parol (shifrlangan) va ro\'yxatdan o\'tish paytida taqdim etilgan profil fotosurati.\n• Foydalanuvchi tarkibi (UGC): Yozilgan hikoyalar, kitoblar, boblar mazmuni, sharhlar, inline sharhlar va yaratilgan o‘qish ro‘yxatlari.\n• Muloqot: Yordam guruhimiz bilan yozishmalar.\n\nB. Avtomatik ravishda yig\'iladigan ma\'lumotlar:\n• Qurilma haqida ma\'lumot: Qurilma modeli, operatsion tizim versiyasi, noyob qurilma identifikatorlari (Device ID), IP manzili.\n• Foydalanish maʼlumotlari: Oʻqish davomiyligi, koʻrilgan sahifalar, bosishlar, oʻzaro taʼsirlar va ilova ichidagi navigatsiya tarixi.\n• Joylashuv maʼlumotlari: Umumiy joylashuv maʼlumotlari (mamlakat/shahar darajasi) tahlillar uchun ishlatilishi mumkin (aniq GPS kuzatuvi yoʻq).\n\n3. MA\'LUMOTLARDAN FOYDALANISH MAQSADI\nBiz to\'plangan ma\'lumotlardan quyidagi maqsadlarda foydalanamiz:\n• Xizmat ko\'rsatish: Asosiy xususiyatlarni ta\'minlash (hikoyalarni o\'qish/yozish).\n• Shaxsiylashtirish: Qiziqishlaringizga mos kitoblarni tavsiya qilish va tegishli reklamalarni ko‘rsatish.\n• Xavfsizlik: Firibgarlikning oldini olish, spam-kontentni bloklash va hisobga kirishni xavfsiz qilish.\n• Analytics: Ilova ish faoliyatini o‘lchash va xatolarni tuzatish uchun.\n• Yuridik majburiyatlar: yuridik so\'rovlarga javob berish.\n\n4. UCHUNCHI TARAF XIZMATLARI VA ALMASHISH\nIlovaning ishlashi uchun maʼlumotlaringiz quyidagi ishonchli uchinchi tomon xizmat koʻrsatuvchi provayderlar bilan boʻlishishi mumkin:\n\n• Google Firebase:\n  - Autentifikatsiya: Xavfsiz identifikatsiya autentifikatsiyasi uchun.\n  - Firestore & Storage: ma\'lumotlaringiz va rasmlaringizni bulutda saqlash uchun.\n  - Analytics: foydalanish statistikasini anonim tahlil qilish.\n  - Crashlytics: Ilova ishdan chiqish hisobotlarini tekshirish uchun.\n\n• Google AdMob:\n  - Ilovada moslashtirilgan reklamalarni taqdim etish uchun qurilma identifikatorlaridan (Reklama identifikatori) foydalanadi.\n\n5. MA\'LUMOTLAR XAVFSIZLIGI\nMaʼlumotlaringiz sanoat standartidagi xavfsizlik protokollari (SSL/TLS shifrlash) bilan himoyalangan va xavfsiz Firebase serverlarida saqlanadi. Biroq, internet orqali hech qanday uzatish 100% xavfsiz bo\'lishi mumkin emas.\n\n6. BOLALARNING MAXFIYLIGI\nIlovamiz 13 yoshgacha bo\'lgan bolalar uchun mo\'ljallanmagan. Agar biz 13 yoshgacha bo\'lgan bolaning shaxsiy ma\'lumotlarini ataylab to\'plaganimizni aniqlasak, uni darhol o\'chirib tashlaymiz.\n\n7. MA\'LUMOTLARNI O\'CHIRISh (Hisobni o\'chirish)\nFoydalanuvchilar istalgan vaqtda sozlamalardagi “Hisobni o‘chirish” opsiyasidan foydalanib, o‘z hisoblarini va barcha shaxsiy ma’lumotlarini butunlay o‘chirib tashlashlari mumkin. O\'chirish jarayoni qaytarilmaydi va barcha tarkib (hikoyalar, sharhlar) ma\'lumotlar bazasidan o\'chiriladi yoki anonimlashtiriladi.\n\n8. BIZGA BOG\'LANING\nAgar sizda ushbu siyosat bo\'yicha savollaringiz bo\'lsa, biz bilan bog\'laning:\nElektron pochta: hello@codexstories.com';

  @override
  String get termsOfUseContent =>
      'FOYDALANISH SHARTLARI (EULA)\nOxirgi yangilangan: 2025-yil 27-dekabr\n\n1. TOPARLAR VA QABUL\nUshbu Foydalanish shartlari Codex ilovasini (\"Foydalanuvchi\") va Codexni (\"Kompaniya\") yuklab olgan va ishlatadigan har bir kishi o\'rtasida majburiy shartnomadir. Ilovadan foydalanish orqali siz ushbu shartlarga rozilik bildirasiz.\n\n2. HISOB XAVFSIZLIGI\n• Foydalanuvchilar o\'z hisoblari xavfsizligi uchun shaxsan javobgardirlar.\n• Parol almashish qat\'iyan man etiladi.\n• Boshqalar nomidan akkauntlar yaratish yoki o\'zini o\'zi taqlid qilish mumkin emas.\n\n3. MAZMUNI SIYOSOSATI VA FOYDALANUVCHI XULQIYATI (UGC)\nCodex foydalanuvchilarga kontent yaratish imkonini beradi. Quyidagi harakatlar QAT\'IYAN TAQIQLANILGAN va hisobning doimiy yopilishiga (taqiqlanishiga) olib keladi:\n\nA. Taqiqlangan tarkib:\n• Nafrat nutqi: irqi, dini, jinsi, jinsiy orientatsiyasi yoki etnik kelib chiqishiga asoslangan kamsitish va haqorat.\n• Zo\'ravonlik va zo\'ravonlik: tahdidlar, ta\'qiblar, o\'z joniga qasd qilishga undash yoki haddan tashqari zo\'ravonlikni o\'z ichiga olgan matnlar.\n• Pornografiya: ochiq-oydin shahvoniy materiallar va bolalarga nisbatan zo\'ravonlik bilan bog\'liq har qanday kontent.\n• Noqonuniy faoliyat: giyohvand moddalar savdosi, qurol sotish yoki jinoyatga undash.\n\nB. Spam va manipulyatsiya:\n• Takroriy sharhlar, soxta o\'qishlar soni yoki tizimni manipulyatsiya qilish.\n\n4. Intellektual mulk va mualliflik huquqi\n• Muallif huquqlari: Kodeksda yozilgan hikoyalar va kitoblarning mualliflik huquqi 100% SIZGA tegishli. Codex sizning ishingiz ustidan hech qanday egalik huquqiga ega emasligini da\'vo qiladi.\n• Litsenziya berish: Ilovaga kontent yuklash orqali siz Codex-ga ushbu kontentni ilova ichida ko‘rsatish, nashr etish, targ‘ib qilish va saqlash uchun butun dunyo bo‘ylab royaltisiz litsenziya berasiz.\n• Mualliflik huquqining buzilishi: boshqa shaxsning ishini ruxsatsiz nusxalash (plagiat) taqiqlanadi. Huquqni buzuvchi kontent olib tashlanadi va takroriy huquqbuzarlarning hisoblari yopiladi.\n\n5. OBUNA VA VIRTUAL MAHSULOTLAR (tanga)\n• Tangalar tizimi: ilovada sotib olingan \"tangalar\" haqiqiy valyuta emas, balki virtual mahsulotlardir.\n• To‘lovni qaytarish siyosati: Raqamli tovarlarning tabiati tufayli tanga xaridlari qaytarilmaydi.\n• Daromad modeli: Mualliflar obuna tizimi orqali olingan to‘lovlarni Codex tomonidan belgilangan qoidalar va chegaralar doirasida talab qilishlari mumkin.\n\n6. Ogohlantirish\nIlova \"XUDDIGI\" taqdim etiladi. Codex uzluksiz yoki xatosiz ishlashni yoki barcha yo\'qotishlardan ma\'lumotlarni himoya qilishni kafolatlamaydi. Codex foydalanuvchi tomonidan baham ko\'rilgan kontent uchun javobgar emas.\n\n7. O\'ZGARISHLAR\nCodex ushbu shartlarni istalgan vaqtda yangilash huquqini o\'zida saqlab qoladi. Asosiy o\'zgarishlar ilova ichida xabar qilinadi.';

  @override
  String get genreTraveler => 'Janr sayohatchisi';

  @override
  String get marathonRunner => 'Marafon yuguruvchisi';

  @override
  String get speedReader => 'Tez o\'quvchi';

  @override
  String get libraryWorm => 'Kutubxona qurti';

  @override
  String get loyalReader => 'Sodiq kitobxon';

  @override
  String get consistencyKing => 'Muvofiqlik qiroli';

  @override
  String get bestSeller => 'Eng yaxshi sotuvchi';

  @override
  String get lordOfWords => 'So\'zlar Rabbiysi';

  @override
  String get firstStep => 'Birinchi qadam';

  @override
  String get sharer => 'Baham ko\'ruvchi';

  @override
  String get patron => 'Patron';

  @override
  String get founder => 'Taʼsischi aʼzosi';

  @override
  String get level => 'Daraja';

  @override
  String get locked => 'QULFLANGAN';

  @override
  String get writersOfTheDay => 'Kun yozuvchilari';

  @override
  String get noCommentsYet => 'Hozircha izohlar yo‘q.';

  @override
  String get storyWorld => 'Hikoyalar dunyosi';

  @override
  String get exploreStoryWorld => 'Hikoya dunyosini o\'rganing';

  @override
  String get worldAndGlossary => 'Dunyo va lug\'at';

  @override
  String get timeline => 'Vaqt jadvali';

  @override
  String get addCharacter => 'Belgi qo\'shish';

  @override
  String get editCharacter => 'Belgini tahrirlash';

  @override
  String get charNameLabel => 'Ism';

  @override
  String get charRoleLabel => 'Rol (masalan: bosh qahramon)';

  @override
  String get charDescLabel => 'Xususiyatlar / shaxsiyat';

  @override
  String get noCharactersYet => 'Hali hech qanday belgi qo\'shilmagan.';

  @override
  String get unnamed => 'Nomsiz';

  @override
  String get newEntry => 'Yangi kirish';

  @override
  String get termNameLabel => 'Termin nomi';

  @override
  String get descriptionLabel => 'Tavsif';

  @override
  String get typeLocation => 'Joylashuv';

  @override
  String get typeTerm => 'Muddati';

  @override
  String get typeLocationLabel => 'Joylashuv';

  @override
  String get typeTermLabel => 'Muddati';

  @override
  String get typeItem => 'Element';

  @override
  String get typeMagic => 'Sehrli';

  @override
  String get noDescription => 'Ta\'rif yo\'q.';

  @override
  String get addEvent => 'Tadbir qo\'shish';

  @override
  String get eventHint => 'Voqea haqida maslahat';

  @override
  String get addToPlaylist => 'Roʻyxatga qoʻshish';

  @override
  String get createPlaylist => 'Yangi ro\'yxat yaratish';

  @override
  String get playlistNameHint =>
      'Roʻyxat nomi (Masalan: Eng yaxshi dahshatli hikoyalar)';

  @override
  String get noPlaylists => 'Sizda roʻyxat yoʻq.';

  @override
  String get noPublicPlaylists =>
      'Bu foydalanuvchi uchun ochiq roʻyxatlar yoʻq.';

  @override
  String get addedToPlaylist => 'Roʻyxatga qoʻshildi';

  @override
  String get removedFromPlaylist => 'Roʻyxatdan oʻchirildi';

  @override
  String get deletePlaylistQuestion =>
      'Haqiqatan ham bu roʻyxatni oʻchirib tashlamoqchimisiz?';

  @override
  String get discussionTitle => 'Munozaralar';

  @override
  String get discussionPlaceholder => 'Fikrlaringizni baham ko\'ring...';

  @override
  String get globalFeed => 'Global';

  @override
  String get followingFeed => 'Kuzatish';

  @override
  String get repost => 'Repost';

  @override
  String get reply => 'Javob bering';

  @override
  String get loadMore => 'Ko\'proq yuklash';

  @override
  String characterLimit(int count) {
    return 'Qolganlari: $count';
  }

  @override
  String get reposted => 'Qayta joylashtirilgan';

  @override
  String get discussionDetailTitle => 'Muhokama tafsilotlari';

  @override
  String get discussionDeleted => 'Bu munozara oʻchirib tashlandi.';

  @override
  String get commentsTitle => 'Fikrlar';

  @override
  String get noComments => 'Hozircha izohlar yo‘q.';

  @override
  String get writeComment => 'Fikr yozing...';

  @override
  String replyingTo(String userName) {
    return '${userName}ga javob berish';
  }

  @override
  String get hintReply => 'Javob yozing...';

  @override
  String get hintComment => 'Fikr yozing...';

  @override
  String get selectStory => 'Hikoya ni tanlang';

  @override
  String get searchBook => 'Kitob qidirish...';

  @override
  String get noResults => 'Natija yoʻq.';

  @override
  String get anonymous => 'Anonim';

  @override
  String get emptyFollowing => 'Keyingi tasma boʻsh.';

  @override
  String get quoteShared => 'Iqtibos ulashildi!';

  @override
  String get quote => 'Iqtibos';

  @override
  String get quoteSubtitle => 'Izoh bilan baham ko\'ring';

  @override
  String get reportReason => 'Sababini bildiring...';

  @override
  String get writeSomething => 'Biror narsa yozing ...';

  @override
  String get authorLabel => 'Muallif';

  @override
  String get readButton => 'O\'QING';

  @override
  String shareText(String content) {
    return '$content \n\nCodex ilovasida ulashilgan.';
  }

  @override
  String get timeJustNow => 'Hozir';

  @override
  String timeMinutes(int count) {
    return '$count daqiqa oldin';
  }

  @override
  String timeHours(int count) {
    return '$count soat oldin';
  }

  @override
  String timeDays(int count) {
    return '$count kun oldin';
  }

  @override
  String get popularSearches => 'Ommabop qidiruvlar';

  @override
  String get discussionsTab => 'Munozaralar';

  @override
  String get booksTab => 'Kitoblar';

  @override
  String get noDiscussionFound => 'Mos keladigan muhokama topilmadi.';

  @override
  String get incomeSection => 'Daromad';

  @override
  String get blockUser => 'Bloklangan foydalanuvchilar';

  @override
  String get noBlockedUsers => 'Bloklangan foydalanuvchilar yo\'q.';

  @override
  String get unblockSuccess => 'Foydalanuvchi blokdan chiqarildi.';

  @override
  String get userBlocked => 'Foydalanuvchi bloklangan';

  @override
  String get reportSent => 'Hisobot yuborildi.';

  @override
  String get userBlockedDescription =>
      'Siz ushbu profilni ko\'ra olmaysiz, chunki siz ushbu foydalanuvchini bloklagansiz.';

  @override
  String get unblockUserCapital => 'BLOCK BERISH';

  @override
  String get addToList => 'Roʻyxatga qoʻshish';

  @override
  String get createNewList => 'Yangi ro\'yxat yaratish';

  @override
  String get listNameHint => 'Roʻyxat nomi (Masalan: qaygʻuli hikoyalar)';

  @override
  String get noListsYet => 'Sizda hali hech qanday roʻyxat yoʻq.';

  @override
  String get untitledList => 'Sarlavhasiz ro\'yxat';

  @override
  String get seeAll => 'Hammasini koʻrish';

  @override
  String get noTrendingTags => 'Hali trend teglari yo\'q';

  @override
  String get quickSearch => 'Tez qidiruv';

  @override
  String get trendingTitle => 'Siz uchun trend';

  @override
  String get confirmPassword => 'Yangi parolni tasdiqlang';

  @override
  String get passwordsDoNotMatch => 'Parollar mos kelmaydi.';

  @override
  String get usernameAlreadyExists =>
      'Foydalanuvchi nomi allaqachon olingan, boshqasini sinab ko\'ring.';

  @override
  String get googleAccountRestored => 'Eski hisob muvaffaqiyatli tiklandi.';

  @override
  String get ageRequiredForGoogle =>
      'Davom etish uchun tug‘ilgan kunni tanlang.';

  @override
  String get emailAlreadyInUse => 'Email allaqachon ishlatilmoqda.';

  @override
  String get weakPassword => 'Parol juda zaif.';

  @override
  String get passwordWrong => 'Noto\'g\'ri parol';

  @override
  String get logoutConfirmation => 'Haqiqatan ham tizimdan chiqmoqchimisiz?';

  @override
  String get pioneerBadge => 'Kashshof';

  @override
  String get pioneerBadgeDesc => 'Kodeksning dastlabki a\'zosi';

  @override
  String registrationRank(int rank) {
    return 'Ro\'yxatdan o\'tish darajasi: $rank';
  }

  @override
  String get verifiedBadge => 'Tasdiqlangan';

  @override
  String get verifiedBadgeDesc => 'Tasdiqlangan yozuvchi';

  @override
  String get wordHunterDesc => '10 000 ta soʻz topildi';

  @override
  String get chapterBeastDesc => '50 ta bo\'limni o\'qing';

  @override
  String get genreTravelerDesc => '5 xil janrda o\'qing';

  @override
  String get marathonRunnerDesc => '3 soat to\'xtovsiz o\'qing';

  @override
  String get speedReaderDesc => 'Bir kunda kitob tugatdi';

  @override
  String get libraryWormDesc => 'Kutubxonaga 20 ta kitob qo‘shildi';

  @override
  String get loyalReaderDesc => '7 kun ketma-ket tizimga kirgan';

  @override
  String get consistencyKingDesc => 'Bir oy davomida har kuni yozgan';

  @override
  String get bestSellerDesc => '1000 o\'quvchiga yetdi';

  @override
  String get lordOfWordsDesc => '100 000 dan ortiq so\'z yozgan';

  @override
  String get firstStepDesc => 'Birinchi hikoya nashr etildi';

  @override
  String get sharerDesc => 'Do\'stlar bilan 10 ta hikoyani baham ko\'rdi';

  @override
  String get patronDesc => 'Tangalar bilan muallifni qo\'llab-quvvatladi';

  @override
  String get founderDesc => 'Birinchi 100 a\'zodan biri';

  @override
  String get like => 'Kabi';

  @override
  String get nope => 'Yo\'q';

  @override
  String get superLike => 'Super Like';

  @override
  String get swipeLimitReached => 'Kundalik surish chegarasiga yetdi!';

  @override
  String get hour => 'soat';

  @override
  String get minute => 'min';

  @override
  String get second => 'sek';

  @override
  String get charImageLabel => 'Qahramon tasviri';

  @override
  String get editEntry => 'Yozuvni tahrirlash';

  @override
  String get type => 'Turi';

  @override
  String get noEntriesYet => 'Hali hech qanday yozuvlar yoʻq.';

  @override
  String get editEvent => 'Tadbirni tahrirlash';

  @override
  String get noEventsYet => 'Hozircha hech qanday tadbir yoʻq.';

  @override
  String get search => 'Qidiruv';

  @override
  String get matureContentInfo =>
      'Bu hikoyada kattalar uchun moʻljallangan kontent (zoʻravonlik, jargon yoki shahvoniylik) bormi?';

  @override
  String get freeChaptersCount => 'Bepul bo\'limlar soni';

  @override
  String get storyTitleHint => 'Hikoyangizga nom bering...';

  @override
  String get freeChaptersCountLabel => 'Bepul bo\'limlar soni';

  @override
  String get storySummaryHint => 'O\'quvchilarga qisqacha xulosa yozing.';

  @override
  String get trending => 'Trend';

  @override
  String get newLabel => 'YANGI';

  @override
  String get mostPopularWork => 'Eng mashhur ish';

  @override
  String get joinedAt => 'Qo\'shilgan';

  @override
  String get socialMedia => 'Ijtimoiy tarmoqlar';

  @override
  String get months => 'oylar';

  @override
  String get paymentMethodInfo => 'To\'lov usuli haqida ma\'lumot';

  @override
  String get paymentMethodHint => 'Toʻlov usulini tanlang yoki qoʻshing';

  @override
  String get systemDeduction => 'Tizim chegirmasi';

  @override
  String get popularFeed => 'Ommabop tasma';

  @override
  String get discussionSearchHint => 'Kitob, mavzu yoki teg qidirish...';

  @override
  String viewReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count javobni ko‘rish',
      one: '1 javobni ko‘rish',
    );
    return '$_temp0';
  }

  @override
  String storiesInList(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Hikoya',
      one: '1 Hikoya',
    );
    return '$_temp0';
  }

  @override
  String sharePlaylistMsg(String name, int count) {
    return '\'$name\' ro\'yxatini tekshiring! $name hikoyalarni o\'z ichiga oladi.';
  }

  @override
  String get sharePost => 'Ulashish';

  @override
  String get noDiscussions => 'Bu yerda tinch. Jimlikni buzing!';

  @override
  String get social => 'Ijtimoiy';

  @override
  String get system => 'Tizim';

  @override
  String get notificationsTitle => 'Bildirishnomalar';

  @override
  String get unblockUser => 'Blokdan chiqarish';

  @override
  String get charactersLabel => 'Belgilar';

  @override
  String get today => 'Bugun';

  @override
  String get startDiscussion => 'Munozarani boshlash';

  @override
  String get reportPost => 'Hisobot';

  @override
  String get legalSection => 'Huquqiy';

  @override
  String get noTrending => 'Hozircha trend yo\'q';

  @override
  String get amount => 'Miqdori';

  @override
  String get invalidFeaturedCleared => 'Yaroqsiz tanlangan yozuvlar tozalandi.';

  @override
  String get blockConfirmation =>
      'Haqiqatan ham bu foydalanuvchini bloklamoqchimisiz?';

  @override
  String get recommendationsForYou => 'Siz uchun tavsiyalar';

  @override
  String get noRecommendations => 'Hali tavsiyalar yo\'q.';

  @override
  String get noStoriesFound => 'Hech qanday hikoya topilmadi.';

  @override
  String get users => 'Foydalanuvchilar';

  @override
  String get searchForUsers => 'Foydalanuvchilarni qidirish uchun yozing...';

  @override
  String get noUsersFound => 'Hech qanday foydalanuvchi topilmadi.';

  @override
  String get requests => 'So\'rovlar';

  @override
  String get matches => 'Matchlar';

  @override
  String get noMatchesYet => 'Hali mos kelmadi.';

  @override
  String get selected => 'Tanlangan';

  @override
  String get mostLikedChapter => 'Eng ko\'p yoqqan bo\'lim';

  @override
  String get cantMessage => 'Xabar yuborib bo\'lmadi';

  @override
  String get copy => 'Nusxalash';

  @override
  String get addSection => 'Bo\'lim qo\'shish';

  @override
  String get popularTags => 'Ommabop teglar';

  @override
  String get writerStats => 'Yozuvchi statistikasi';

  @override
  String get mustLogin => 'Kirishingiz kerak';

  @override
  String get readyToExploreWorld =>
      'Yangi olamlarni kashf qilishga tayyormisiz?';

  @override
  String get viewWorld => 'Dunyoni ko\'rish';

  @override
  String get resume => 'Davom etish';

  @override
  String get finish => 'Tugatish';

  @override
  String get tags => 'Teglar';

  @override
  String get adultContentWarning => 'Kattalar uchun ogohlantirish (18+)';

  @override
  String get freeChapters => 'Bepul bo\'limlar';

  @override
  String get codexPremium => 'CODEX PREMIUM';

  @override
  String get proLabel => 'PRO';

  @override
  String get user => 'Foydalanuvchi';

  @override
  String get photoSent => '📸 Surat yuborildi';

  @override
  String get photoMessage2 => '📸 Surat';

  @override
  String get contentLoadError => 'Kontentni yuklashda xatolik yuz berdi.';

  @override
  String get paymentError => 'To\'lov xatosi';

  @override
  String get errorGeneric => 'Xato';

  @override
  String get storyLanguage => 'Hikoya tili';

  @override
  String get contentLanguagePref => 'Kontent tili afzalligi';

  @override
  String get contentLangDesc =>
      'Oʻrganish sahifasida qaysi tildagi kontentni koʻrishni xohlaysiz?';

  @override
  String get contentSection => 'MAZMUNI';

  @override
  String get chinese => 'Xitoy';

  @override
  String get hindi => 'hind';

  @override
  String get portuguese => 'portugal';

  @override
  String get japanese => 'yapon';

  @override
  String get arabic => 'arabcha';

  @override
  String get korean => 'koreys';

  @override
  String get sendFeedback => 'Fikr-mulohaza yuborish';

  @override
  String get feedbackPlaceholder => 'Xato, taklif yoki shikoyat yozing...';

  @override
  String get feedbackSent => 'Xabar yuborildi!';

  @override
  String get noFeedback => 'Hali hech qanday xabar yo\'q.';

  @override
  String get writeReply => 'Javobingizni yozing...';

  @override
  String get replySent => 'Javob yuborildi!';

  @override
  String get systemAndFeedback => 'Tizim';

  @override
  String get signature => 'Imzo';

  @override
  String get codexTeam => 'CODEX jamoasi';

  @override
  String get feedbackTitle => 'Fikr-mulohaza';

  @override
  String get feedbackSubtitle => 'Sizdan eshitmoqchimiz!';

  @override
  String get feedbackHint => 'Fikringizni shu yerga yozing...';

  @override
  String get feedbackError =>
      'Fikr-mulohaza yuborib bo‘lmadi. Keyinroq qayta urinib ko‘ring.';

  @override
  String get feedbackTypeLabel => 'Qayta aloqa turi';

  @override
  String get bugReport => 'Xatolik hisoboti';

  @override
  String get featureRequest => 'Xususiyat so\'rovi';

  @override
  String get generalFeedback => 'Umumiy fikr';

  @override
  String get selectFeedbackType => 'Fikr turini tanlang';

  @override
  String get feedbackTypeRequired => 'Fikr-mulohaza turi talab qilinadi.';

  @override
  String get yourMessage => 'Sizning xabaringiz';

  @override
  String get adminReply => 'Admin javobi';

  @override
  String get waitingForReply => 'Javob kutilmoqda...';

  @override
  String get updateAvailableTitle => 'Yangi yangilanish mavjud!';

  @override
  String get updateAvailableDesc =>
      'Yaxshiroq tajriba va yangi xususiyatlar uchun yangilanishni yuklab oling.';

  @override
  String get updateRequiredDesc =>
      'Ilovadan foydalanishni davom ettirish uchun ushbu yangilanishni oʻrnatishingiz kerak.';

  @override
  String get updateNowButton => 'Hozir yangilash';

  @override
  String get updateLaterButton => 'Keyinchalik';

  @override
  String get updateRequiredWarning => 'Bu yangilanish talab qilinadi';

  @override
  String get tutorialHomeWalletTitle => 'Hamyon va doʻkon';

  @override
  String get tutorialHomeWalletDesc =>
      'Codex Coin balansingizni ko\'ring va do\'kondan yangi tangalar sotib oling.';

  @override
  String get tutorialHomeNotificationsTitle => 'Bildirishnomalar';

  @override
  String get tutorialHomeNotificationsDesc =>
      'Hikoyalaringiz va yangi izdoshlaringiz haqida tezkor bildirishnomalarni oling.';

  @override
  String get tutorialHomeChatTitle => 'Xabarlar';

  @override
  String get tutorialHomeChatDesc =>
      'Boshqa yozuvchilar va kitobxonlar bilan xabar.';

  @override
  String get tutorialHomeForumTitle => 'Forum va muhokama';

  @override
  String get tutorialHomeForumDesc =>
      'Jamiyat bilan muloqot qilish va mavzularni muhokama qilish uchun bu yerdan foydalaning.';

  @override
  String get tutorialHomeWriteTitle => 'Hikoya yozing';

  @override
  String get tutorialHomeWriteDesc =>
      'O\'z hikoyangizni yaratish va uni dunyoga e\'lon qilish uchun ushbu tugmani bosing.';

  @override
  String get tutorialHomeProfileTitle => 'Mening profilim';

  @override
  String get tutorialHomeProfileDesc =>
      'Hikoyalar va profil sozlamalarini boshqarish uchun bu yerga kiring.';

  @override
  String get tutorialHomeMatchTitle => 'Yozuvchi mosligi';

  @override
  String get tutorialHomeMatchDesc =>
      'Yangi yozuvchilarni kashf qilish va ular bilan moslashish uchun ushbu tugmadan foydalaning! Keling, harakat qilaylik.';

  @override
  String get tutorialChatNewMsgTitle => 'Yangi xabar';

  @override
  String get tutorialChatNewMsgDesc => 'Yangi suhbatni shu yerdan boshlang.';

  @override
  String get tutorialChatSearchTitle => 'Qidiruv';

  @override
  String get tutorialChatSearchDesc => 'Mavjud chatlaringiz ichidan qidiring.';

  @override
  String get tutorialProfileEditTitle => 'Profilni tahrirlash';

  @override
  String get tutorialProfileEditDesc =>
      'Bu yerda bio, foydalanuvchi nomi va profil rasmlaringizni yangilang.';

  @override
  String get tutorialProfileSettingsTitle => 'Sozlamalar';

  @override
  String get tutorialProfileSettingsDesc =>
      'Ilova sozlamalari, maxfiylik sozlamalari va mavzuni shu yerda boshqaring.';

  @override
  String get tutorialSearchTitle => 'Keng qamrovli qidiruv';

  @override
  String get tutorialSearchDesc =>
      'Hikoya nomi, muallif yoki kalit so\'zlar bo\'yicha qidiring.';

  @override
  String get tutorialSearchCategoriesTitle => 'Kategoriyalar';

  @override
  String get tutorialSearchCategoriesDesc =>
      'Sizni qiziqtirgan janrlarni tanlash orqali hikoyalarni filtrlang.';

  @override
  String get tutorialDiscussionTitle => 'Munozara mavzulari';

  @override
  String get tutorialDiscussionDesc =>
      'Jamiyat bilan muloqot qilishingiz mumkin bo\'lgan joriy muhokamalarni ko\'ring.';

  @override
  String get tutorialDiscussionAddTitle => 'Yangi mavzu ochish';

  @override
  String get tutorialDiscussionAddDesc =>
      'O\'zingizning muhokama mavzuingizni boshlash uchun ushbu tugmadan foydalaning.';

  @override
  String get tutorialCoinPackagesTitle => 'Codex tanga paketlari';

  @override
  String get tutorialCoinPackagesDesc =>
      'Asl hikoyalarga kirish va yozuvchilarni qo\'llab-quvvatlash uchun tangalar oling.';

  @override
  String get tutorialCoinFreeTitle => 'Bepul tanga';

  @override
  String get tutorialCoinFreeDesc =>
      'Reklama yoki kunlik bonuslarni tomosha qilish orqali bepul tangalar ishlang.';

  @override
  String get tutorialLeaderboardFiltersTitle => 'Darajali filtrlar';

  @override
  String get tutorialLeaderboardFiltersDesc =>
      'Haftalik, oylik yoki har doimgi eng yaxshi narsalarni ko\'ring.';

  @override
  String get tutorialLeaderboardListTitle => 'Podium';

  @override
  String get tutorialLeaderboardListDesc =>
      'Ilovaning eng mashhur yozuvchilari va hikoyalarini kashf eting.';

  @override
  String get tutorialCreateStoryCoverTitle => 'Hikoya qopqog\'i';

  @override
  String get tutorialCreateStoryCoverDesc =>
      'O\'quvchilarni hayratda qoldirish uchun ajoyib muqova fotosuratini yuklang.';

  @override
  String get tutorialCreateStoryDetailsTitle => 'Hikoya tafsilotlari';

  @override
  String get tutorialCreateStoryDetailsDesc =>
      'Sarlavha, xulosa va janrlarni belgilash orqali hikoyangizni aniqlang.';

  @override
  String get tutorialWriteStatsTitle => 'Yozuvchi statistikasi';

  @override
  String get tutorialWriteStatsDesc =>
      'Hikoyalaringizning jami oʻqilganlar soni, yoqtirishlar va obunachilarni shu yerda kuzatib boring.';

  @override
  String get tutorialWriteCreateTitle => 'Yangi hikoya yaratish';

  @override
  String get tutorialWriteCreateDesc =>
      'Tasavvuringizni oching! Yangi hikoya yozishni boshlash uchun ushbu tugmadan foydalaning.';

  @override
  String get tutorialReadingSettingsTitle => 'Tashqi ko\'rinish sozlamalari';

  @override
  String get tutorialReadingSettingsDesc =>
      'Shrift o\'lchamini, turini va fon rangini xohlaganingizcha sozlang.';

  @override
  String get tutorialReadingTtsTitle => 'Ovozli o\'qish';

  @override
  String get tutorialReadingTtsDesc =>
      'Hikoyani tinglamoqchimisiz? Ushbu tugma bilan ovozli o\'qishni boshlang.';

  @override
  String get tutorialReadingLikeTitle => 'Yoqdi va izoh qoldiring';

  @override
  String get tutorialReadingLikeDesc =>
      'Muallifni qo‘llab-quvvatlash va fikr-mulohazalarini izohlarda baham ko‘rish uchun hikoyani yoqing.';

  @override
  String get tutorialMatchCardTitle => 'Yozuvchi kartalari';

  @override
  String get tutorialMatchCardDesc =>
      'Bu yerda yozuvchi profillari va mashhur hikoyalarni koʻring.';

  @override
  String get tutorialMatchLikeTitle => 'Kabi';

  @override
  String get tutorialMatchLikeDesc =>
      'Yozuvchini yoqtirish uchun o‘ngga suring yoki ushbu tugmani bosing.';

  @override
  String get tutorialMatchDislikeTitle => 'O\'tish';

  @override
  String get tutorialMatchDislikeDesc =>
      'Chapga suring yoki qiziqtirmasa, ushbu tugmani bosing.';

  @override
  String get tutorialMatchSuperLikeTitle => 'Super Like';

  @override
  String get tutorialMatchSuperLikeDesc =>
      'Juda yoqdimi? Diqqatni o\'ziga jalb qilish uchun super yoqadi!';

  @override
  String get tutorialSkip => 'OʻTKAZISH';

  @override
  String get tutorialContinueReadingTitle => 'O\'qishni davom ettiring';

  @override
  String get tutorialContinueReadingDesc =>
      'Hikoyalaringizni to\'xtagan joydan davom eting.';

  @override
  String get tutorialStoryCardsTitle => 'Hikoya kartalari';

  @override
  String get tutorialStoryCardsDesc =>
      'Oʻqishni boshlash yoki tafsilotlarni koʻrish uchun bosing.';

  @override
  String get tutorialLibraryTitle => 'Sizning kutubxonangiz';

  @override
  String get tutorialLibraryDesc =>
      'Saqlangan hikoyalar, yuklab olishlar va oʻqish roʻyxatiga shu yerda kiring.';

  @override
  String get tutorialMenuSettingsTitle => 'Menyu va Sozlamalar';

  @override
  String get tutorialMenuSettingsDesc =>
      'Ushbu menyuda sozlamalar, mavzu parametrlari, peshqadamlar jadvali va boshqalarni toping.';

  @override
  String get tutorialWelcomeTitle => 'Codex-ga xush kelibsiz!';

  @override
  String get tutorialWelcomeDesc =>
      'Keling, sizni ilova bilan tanishtiramiz. Davom etish yoki sayohatni oʻtkazib yuborish uchun istalgan joyga bosing.';

  @override
  String get totalLabel => 'jami';

  @override
  String get reactionsLabel => 'Reaksiyalar';

  @override
  String get voiceNotesLabel => 'Ovozli eslatmalar';

  @override
  String get recordLabel => 'Yozib olish';

  @override
  String get noVoiceNotes => 'Hozircha ovozli qaydlar yoʻq';

  @override
  String get firstVoiceNotePrompt => 'Birinchi ovozli yozuvni qoldiring!';

  @override
  String get microphonePermissionRequired => 'Mikrofonga ruxsat kerak';

  @override
  String get saveVoiceNote => 'Ovozli eslatmani saqlang';

  @override
  String paragraphRecordingLabel(int index) {
    return '$index paragraf uchun ovoz yozish';
  }

  @override
  String maxRecordingTime(String time) {
    return 'Maks $time';
  }

  @override
  String get startRecordingPrompt => 'Yozishni boshlash uchun tugmani bosing';

  @override
  String get voiceNoteUploadError => 'Ovozli qayd yuklanmadi';

  @override
  String get report => 'Hisobot';

  @override
  String get podcastStudio => 'Podkast studiyasi';

  @override
  String get soundEffects => 'Ovoz effektlari';

  @override
  String get startNarrationPrompt =>
      'Bobni hikoya qilishni boshlash uchun yozib olish tugmasini bosing';

  @override
  String get narrationUploading => 'Hikoya yuklanmoqda...';

  @override
  String get narrationUploadSuccess => 'Muvaffaqiyatli yuklandi!';

  @override
  String get narrationUploadError => 'Yuklab bo‘lmadi';

  @override
  String get selectNarration => 'Hikoya ni tanlang';

  @override
  String narratorLabel(String name) {
    return 'Hikoyachi: $name';
  }

  @override
  String get noNarrations => 'Hali rivoyatlar yo\'q';

  @override
  String get firstNarrationPrompt => 'Birinchi audiokitobni yozib oling!';

  @override
  String get pendingNarrationsEmpty => 'Kutilayotgan rivoyatlar yo\'q';

  @override
  String get approve => 'Tasdiqlash';

  @override
  String get nowPlaying => 'HOZIR O\'YNALAYMAN';

  @override
  String get sleepTimer => 'Uyqu taymeri';

  @override
  String minutesLabel(int minutes) {
    return '$minutes daqiqa';
  }

  @override
  String get endOfChapter => 'Bobning oxiri';

  @override
  String stopAfterMinutes(int minutes) {
    return '$minutes daqiqadan so\'ng to\'xtating';
  }

  @override
  String get newAudioChapter => 'Yangi audio bo\'lim';

  @override
  String get editAudioChapter => 'Bo\'limni tahrirlash';

  @override
  String get recordingStatusLabel => 'Yozilmoqda...';

  @override
  String get recordingCompleteLabel => 'Yozib olish tugallandi';

  @override
  String get rerecordLabel => 'Qayta yozib olish';

  @override
  String get readyToRecordLabel => 'Yozib olishga tayyor';

  @override
  String get startRecordingActionLabel =>
      'Yozishni boshlash uchun tugmani bosing';

  @override
  String get storyFormat => 'Hikoya formati';

  @override
  String get writtenStory => 'Yozma Hikoya';

  @override
  String get writeText => 'Matn sifatida yozing';

  @override
  String get audioStory => 'Audio hikoya';

  @override
  String get recordAudio => 'Audio sifatida yozib oling';

  @override
  String get audioStoryInfo =>
      'Hikoyangizni audio sifatida yozib olasiz. Har bir bobni mikrofon bilan o\'qishingiz mumkin.';

  @override
  String get effectRain => 'Yomg\'ir';

  @override
  String get effectThunder => 'Momaqaldiroq';

  @override
  String get effectWind => 'Shamol';

  @override
  String get effectFire => 'Yong\'in';

  @override
  String get effectOcean => 'Okean to\'lqinlari';

  @override
  String get effectBirds => 'Qushlar';

  @override
  String get effectFootsteps => 'Oyoq tovushlari';

  @override
  String get effectDoor => 'Eshik ochilishi';

  @override
  String get effectKnock => 'Eshik taqillatish';

  @override
  String get effectGlass => 'Shisha sindirish';

  @override
  String get effectSuspense => 'Shovqin';

  @override
  String get effectRomantic => 'Romantik';

  @override
  String get effectHappy => 'Baxtli';

  @override
  String get effectSad => 'Achinarli';

  @override
  String get effectHorror => 'Dahshat';

  @override
  String get effectCrowd => 'Olomon';

  @override
  String get effectCity => 'Shahar';

  @override
  String get effectForest => 'O\'rmon';

  @override
  String get anonymousLabel => 'Anonim';

  @override
  String get categoryNature => 'Tabiat';

  @override
  String get categoryAction => 'Harakat';

  @override
  String get categoryMusic => 'Musiqa';

  @override
  String get categoryAmbience => 'Atmosfera';

  @override
  String get pleaseEnterChapterTitle => 'Iltimos, bob sarlavhasini kiriting';

  @override
  String get pleaseRecordAudio => 'Iltimos, audio yozib oling';

  @override
  String get paragraph => 'paragraf';

  @override
  String get noPendingNarrations => 'Kutilayotgan rivoyatlar yo\'q';

  @override
  String effectsCount(int count) {
    return '$count effektlari';
  }

  @override
  String get studioGain => 'Daromad';

  @override
  String get studioReverb => 'Reverb';

  @override
  String get studioNoiseReduction => 'Shovqinni kamaytirish';

  @override
  String get micSettings => 'Mikrofon sozlamalari';

  @override
  String get waveform => 'To\'lqin shakli';

  @override
  String get fromYourVoice => 'Ovozingizdan';

  @override
  String get listenNow => 'Hozir tinglang';

  @override
  String get minutes => 'Daqiqalar';

  @override
  String get effectPiano => 'Pianino';

  @override
  String get speed => 'Tezlik';

  @override
  String get likeVerb => 'Kabi';

  @override
  String get studioRecording => 'Yozib olish';

  @override
  String get studioPaused => 'Pauza qilingan';

  @override
  String get studioResume => 'Davom etish';

  @override
  String get studioStop => 'To\'xtang';

  @override
  String get studioTrimStart => 'Trim Start';

  @override
  String get studioTrimEnd => 'Oxirini kesish';

  @override
  String get studioDeleteSegment => 'Segmentni o\'chirish';

  @override
  String get studioNoiseRemoval => 'Shovqinni olib tashlash';

  @override
  String get studioAudioCleaning => 'Audio tozalash';

  @override
  String get studioEffectsLibrary => 'Effektlar kutubxonasi';

  @override
  String get authorNote => 'Muallifning eslatmasi';

  @override
  String get listenAuthorNote => 'Muallif eslatmasini tinglang';

  @override
  String get addToCollection => 'To\'plamga qo\'shish';

  @override
  String get createCollection => 'To\'plam yaratish';

  @override
  String get collectionName => 'To\'plam nomi';

  @override
  String get myCollections => 'Mening kollektsiyalarim';

  @override
  String get readyToRecord => 'Yozib olishga tayyor';

  @override
  String get script => 'Skript';

  @override
  String get autoScroll => 'Avtomatik aylantirish';

  @override
  String get discardRecordingTitle => 'Yozishni bekor qilish';

  @override
  String get discardRecordingDesc => 'Yozuv tavsifini bekor qilish';

  @override
  String get uploadSuccess => 'Yuklash muvaffaqiyatli';

  @override
  String uploadFailed(String error) {
    return 'Yuklab bo‘lmadi';
  }

  @override
  String get narrationPublishedTitle => 'Hikoya nashr etilgan';

  @override
  String get narrationPublishedDesc => 'Hikoya nashr etilgan tavsif';

  @override
  String get micPermissionRequired => 'Mikrofonga ruxsat kerak';

  @override
  String get giftLabel => 'Sovg\'a yorlig\'i';

  @override
  String get bookmark => 'Xatcho‘p';

  @override
  String get bookmarkAdded => 'Xatcho‘p qo‘shildi';

  @override
  String get bookmarkRemoved => 'Xatcho‘p olib tashlandi';

  @override
  String get selectGift => 'Sovg\'ani tanlang';

  @override
  String giftSent(String name) {
    return 'Sovg\'a quyidagi manzilga yuborildi: $name';
  }

  @override
  String get premiumListening => 'Premium tinglash';

  @override
  String get noCollectionsYet => 'Hozircha to‘plamlar yo‘q.';

  @override
  String get createFirstCollection => 'Birinchi kollektsiyangizni yarating!';

  @override
  String storiesCount(int count) {
    return '$count hikoyalar';
  }

  @override
  String get addedToCollection => 'To\'plamga qo\'shildi';

  @override
  String get removedFromCollection => 'To\'plamdan olib tashlandi';

  @override
  String get reviewRecording => 'Yozishni ko\'rib chiqish';

  @override
  String get rerecord => 'Qayta yozib olish';

  @override
  String get exitRecordingTitle => 'Yozuvdan chiqish';

  @override
  String get exitRecordingMessage => 'Yozib olish xabaridan chiqish';

  @override
  String get effectAdded => 'Effekt qo\'shildi';

  @override
  String get cutRegions => 'Hududlarni kesish';

  @override
  String get recording => 'Yozib olish';

  @override
  String get ready => 'Tayyor';

  @override
  String get voiceNote => 'Ovozli eslatma';

  @override
  String get ecoCancellation => 'Ekologik bekor qilish';

  @override
  String get audioCompression => 'Audio siqish';

  @override
  String get scriptReading => 'O\'qish';

  @override
  String get scriptWriting => 'Yozish';

  @override
  String get scriptWritingHint => 'Skript yozish bo\'yicha maslahat';

  @override
  String get enterScriptHint => 'Skript maslahatini kiriting';

  @override
  String get audioEditor => 'Audio muharriri';

  @override
  String get trimAudio => 'Ovozni kesish';

  @override
  String get audioEffects => 'Audio effektlar';

  @override
  String get fadeEffects => 'Yong\'in effektlari';

  @override
  String get backgroundMusic => 'Fon musiqa';

  @override
  String get noiseReduction => 'Shovqinni kamaytirish';

  @override
  String get bassBoost => 'Bass kuchaytirish';

  @override
  String get reverb => 'Reverb';

  @override
  String get duration => 'Davomiyligi';

  @override
  String get applyChanges => 'O\'zgarishlarni qo\'llash';

  @override
  String get bgMusicRain => 'Yomg\'ir';

  @override
  String get bgMusicForest => 'O\'rmon';

  @override
  String get bgMusicPiano => 'pianino';

  @override
  String get bgMusicLofi => 'Lofi';

  @override
  String get bgMusicOcean => 'Okean';

  @override
  String get bgMusicCafe => 'Kafe';

  @override
  String get equalizer => 'Ekvalayzer';

  @override
  String get bass => 'Bass';

  @override
  String get treble => 'Trebl';

  @override
  String get reset => 'Qayta tiklash';

  @override
  String get addBookmark => 'Xatcho‘p qo‘shish';

  @override
  String get bookmarks => 'Xatcho‘plar';

  @override
  String get noBookmarks => 'Hozircha xatcho‘plar yo‘q.';

  @override
  String get downloadForOffline => 'Oflayn yuklab oling';

  @override
  String get downloading => 'Yuklab olinmoqda...';

  @override
  String get deleteDownload => 'Yuklashni o\'chirish';

  @override
  String get deleteDownloadConfirm => 'O\'chirish Yuklashni tasdiqlang';

  @override
  String get shareAtTime => 'Vaqtida ulashing';

  @override
  String get searchWord => 'Word qidiruvi';

  @override
  String get chapterTitle => 'Bo\'lim sarlavhasi';

  @override
  String get apply => 'Murojaat qiling';

  @override
  String get maxDistance => 'Maksimal masofa';

  @override
  String get defaultUserName => 'Foydalanuvchi';

  @override
  String get insufficientCoinsForSuperLike =>
      'Muharrir tanlovi uchun tangalar yetarli emas!';

  @override
  String get km => 'km';

  @override
  String get storyNotFound => 'Hikoya topilmadi';

  @override
  String get continueListening => 'Eshitishda davom eting';

  @override
  String get continueReadingPrefix => 'Siz ketgan joy:';

  @override
  String get startListening => 'TINGLASHNI BOSHLASH';

  @override
  String get minutesAbbr => 'min';

  @override
  String get audioNote => 'Audio eslatma';

  @override
  String get commentAction => 'Izoh';

  @override
  String get commentNotificationTitle => 'Hikoyangizga yangi izoh! ✍️';

  @override
  String quoteCommentNotificationBody(String username, String comment) {
    return '$username iqtibosga izoh berdi: \"$username\"';
  }

  @override
  String get tokenError => 'Token maʼlumotlari mavjud emas.';

  @override
  String get socialLikeNotifTitle => 'Yangi Like';

  @override
  String socialLikeNotifBody(String name, String postSnippet) {
    return '$name postingiz yoqdi: \"$name\"';
  }

  @override
  String get socialCommentNotifTitle => 'Yangi javob';

  @override
  String socialCommentNotifBody(String name, String commentText) {
    return '$name sizning postingizga javob berdi: \"$name\"';
  }

  @override
  String get socialQuoteNotifTitle => 'Iqtibos';

  @override
  String socialQuoteNotifBody(String name, String quoteText) {
    return '$name postingizdan iqtibos keltirdi: \"$name\"';
  }

  @override
  String get socialRepostNotifTitle => 'Qayta joylashtirilgan';

  @override
  String socialRepostNotifBody(String name) {
    return '$name postingizni qayta joylashtirdi.';
  }

  @override
  String get codexCoinRateTR => '1 Kodeks tangasi = 3,00 TL';

  @override
  String get codexCoinRateUSD => '1 Kodeks tangasi = 0,20';

  @override
  String codexCoinLabel(int amount) {
    return 'miqdori CODEX COIN';
  }

  @override
  String get adminPanelSubtitle => 'Boshqaruv va sozlamalar';

  @override
  String get loginRequired => 'Iltimos, tizimga kiring';

  @override
  String get noDrafts => 'Hech qanday qoralama topilmadi.';

  @override
  String get defaultShareText => 'Codex hikoyalaridan iqtibos...';

  @override
  String get requiredField => 'Bu maydon talab qilinadi';

  @override
  String get passwordMismatch => 'Parollar mos kelmaydi';

  @override
  String get other => 'Boshqa';

  @override
  String get postUpdated => 'Post yangilandi!';

  @override
  String get commentDeleted => 'Fikr oʻchirildi!';

  @override
  String get editComment => 'Fikrni tahrirlash';

  @override
  String get commentUpdated => 'Fikr yangilandi!';

  @override
  String get userBlockedYou => 'Bu foydalanuvchi sizni blokladi';

  @override
  String get unblock => 'Blokdan chiqarish';

  @override
  String get premiumSubscription => 'Codex Premium';

  @override
  String get premiumActive => 'FAOL';

  @override
  String get premiumFeatureNoAds => 'Reklamasiz tajriba';

  @override
  String get premiumFeatureMonthlyCoins => 'Har oyda 45 Kodeks tangalari';

  @override
  String get premiumFeatureBadge => 'Eksklyuziv premium nishon';

  @override
  String premiumExpiryDate(String date) {
    return 'Muddati tugaydi: $date';
  }

  @override
  String get purchaseButton => 'Sotib olish';

  @override
  String get restorePurchases => 'Xaridlarni tiklash';

  @override
  String get coinPackageSubtitle => 'Codex Coin to\'plami';

  @override
  String get premiumActivated => 'Premium aʼzolik faollashtirildi! 🎉';

  @override
  String get giftReceivedTitle => 'Sovg\'a olindi! 🎁';

  @override
  String giftReceivedBody(String senderName, String storyTitle, int amount) {
    return '$senderName sizga \"$senderName\" uchun $senderName tangalar yubordi!';
  }

  @override
  String get giftSentTitle => 'Sovg\'a yuborildi✅';

  @override
  String giftSentBody(String authorName, int amount) {
    return 'Siz $amount tangalarni muallif ${amount}ga yubordingiz.';
  }

  @override
  String get premiumActiveTitle => 'Premium faol! 🌟';

  @override
  String get premiumActiveBody =>
      'Codex Premium a\'zoligingiz muvaffaqiyatli faollashtirildi. Rahmat!';

  @override
  String get coinsLoadedTitle => 'Tangalar yuklandi 💰';

  @override
  String coinsLoadedBody(int amount) {
    return '$amount Tangalar hisobingizga qo‘shildi. Baxtli o\'qish!';
  }

  @override
  String get editorsChoiceDesc => 'Mutlaqo o\'qing, albatta tekshiring';

  @override
  String get channels => 'Kanallar';

  @override
  String get createChannel => 'Kanal yaratish';

  @override
  String get channelDesc => 'Tavsif';

  @override
  String get channelNameHint => 'Masalan: Kitob klubi';

  @override
  String get joinChannel => 'Kanalga qo\'shiling';

  @override
  String get channelMembers => 'A\'zolar';

  @override
  String get noChannels => 'Hozircha kanal yo‘q. Bir yarating!';

  @override
  String get createChannelTitle => 'Kanal yaratish';

  @override
  String get noPinnedMessages => 'Hech qanday mahkamlangan xabar yo\'q.';

  @override
  String pinnedBy(String senderName) {
    return '$senderName tomonidan mahkamlangan';
  }

  @override
  String slowModeActive(int seconds) {
    return 'Sekin rejim faol. Iltimos, ${seconds}s kuting.';
  }

  @override
  String get uploadingMedia => 'Media yuklanmoqda...';

  @override
  String get shareImage => 'Rasmni ulashish';

  @override
  String get shareVideo => 'Videoni ulashing';

  @override
  String get camera => 'Kamera';

  @override
  String get moderationSettings => 'Moderatsiya sozlamalari';

  @override
  String get slowMode => 'Sekin rejim';

  @override
  String slowModeCooldownDesc(int seconds) {
    return '${seconds}s xabarlar orasidagi kutish vaqti';
  }

  @override
  String get selectDuration => 'Davomiylikni tanlang';

  @override
  String userMutedFor(String duration) {
    return '$duration uchun foydalanuvchi ovozi o‘chirildi';
  }

  @override
  String get myProfile => 'Mening profilim';

  @override
  String get promoteToAdmin => 'Admin darajasiga ko\'taring';

  @override
  String get demoteAdmin => 'Administratorni olib tashlang';

  @override
  String get muteUser => 'Ovozsiz';

  @override
  String get kick => 'Tepmoq';

  @override
  String get ban => 'Taqiqlash';

  @override
  String get unpinMessage => 'Xabarni olib tashlash';

  @override
  String get pinMessage => 'PIN-xabar';

  @override
  String welcomeToRoom(String roomName) {
    return '# $roomName xonasiga xush kelibsiz!';
  }

  @override
  String get startConversation => 'Suhbatni boshlang.';

  @override
  String get typeToSearch => 'Qidirish uchun yozing';

  @override
  String noResultsFor(String query) {
    return '\"$query\" uchun hech qanday natija topilmadi';
  }

  @override
  String get changePassword => 'Parolni o\'zgartirish';

  @override
  String get oldPassword => 'Eski parol';

  @override
  String get newPassword => 'Yangi parol';

  @override
  String get passwordRequired => 'Parol talab qilinadi';

  @override
  String get incorrectPassword => 'Noto\'g\'ri parol';

  @override
  String get passwordUpdated => 'Parol muvaffaqiyatli yangilandi';

  @override
  String enterRoomPassword(String roomName) {
    return '#$roomName uchun parolni kiriting';
  }

  @override
  String get textChannels => 'MATNLI KANALLAR';

  @override
  String get createTextChannel => 'Matnli kanal yaratish';

  @override
  String get textChannel => 'Matn kanali';

  @override
  String get lockedChannel => 'Bloklangan kanal (shifrlangan)';

  @override
  String get editChannel => 'Kanalni tahrirlash';

  @override
  String get channelDescription => 'Kanal tavsifi';

  @override
  String get members => 'A\'ZOLAR';

  @override
  String get online => 'ONLAYN';

  @override
  String get offline => 'Oflayn';

  @override
  String get owner => 'Egasi';

  @override
  String get admin => 'Admin';

  @override
  String slowModeDesc(int seconds) {
    return 'A\'zolar har $seconds soniyada xabar yuborishlari mumkin.';
  }

  @override
  String get channelCreated => 'Kanal muvaffaqiyatli yaratildi';

  @override
  String get channelDeleted => 'Kanal oʻchirildi';

  @override
  String get deleteChannelConfirm =>
      'Haqiqatan ham bu kanalni oʻchirib tashlamoqchimisiz? Qaytarib bo‘lmaydi.';

  @override
  String get leaveChannelConfirm =>
      'Haqiqatan ham bu kanalni tark etmoqchimisiz?';

  @override
  String get messagePinned => 'Xabar mahkamlandi';

  @override
  String get messageUnpinned => 'Xabar olib tashlandi';

  @override
  String get searchChannels => 'Kanallarni qidirish';

  @override
  String get searchMembers => 'A\'zolarni qidirish';

  @override
  String get noMembers => 'Hech qanday aʼzo topilmadi';

  @override
  String get gallery => 'Galereya';

  @override
  String get copyText => 'Matnni nusxalash';

  @override
  String get readingListCreated => 'O\'qish ro\'yxati yaratildi';

  @override
  String get readingListDeleted => 'Oʻqish roʻyxati oʻchirildi';

  @override
  String get addToReadingList => 'O\'qish ro\'yxatiga qo\'shish';

  @override
  String get createReadingList => 'O\'qish ro\'yxatini yaratish';

  @override
  String get publicList => 'Ommaviy';

  @override
  String get privateList => 'Shaxsiy ro\'yxat';

  @override
  String get emptyReadingList => 'Bu oʻqish roʻyxati boʻsh';

  @override
  String get join => 'Qo\'shilish';

  @override
  String get required => 'Majburiy';

  @override
  String get closeSearch => 'Qidiruvni yopish';

  @override
  String readingListShareMessage(String listName, int count) {
    return 'Kodeksda tuzilgan \"$listName\" o\'qish ro\'yxatini tekshiring! $listName ajoyib hikoyalarni o\'z ichiga oladi.';
  }

  @override
  String readingListShareSubject(String listName) {
    return 'Mening Codex o\'qish ro\'yxatim: $listName';
  }

  @override
  String get noReadingListsCreated =>
      'Siz hali hech qanday roʻyxat yaratmagansiz.';

  @override
  String get noPublicReadingLists =>
      'Bu foydalanuvchi uchun ochiq roʻyxatlar yoʻq.';

  @override
  String get untitledCollection => 'Nomsiz to\'plam';

  @override
  String get shareList => 'Ulashish ro\'yxati';

  @override
  String get addMembers => 'A\'zolar qo\'shing';

  @override
  String get broadcastChannel => 'Eshittirish kanali';

  @override
  String get broadcastRoom => 'Eshittirish xonasi';

  @override
  String get onlyAdminsCanPostInRoom =>
      'Bu xonada faqat adminlar post yozishi mumkin.';

  @override
  String get roomCapacity => 'Xona sig\'imi';

  @override
  String get unlimited => 'Cheksiz';

  @override
  String usersCount(int count) {
    return '$count Foydalanuvchilar';
  }

  @override
  String get roomFull => 'Xona to\'la';

  @override
  String get joinRoom => 'Xonaga kirish';

  @override
  String chapterAge(String age) {
    return '$age bob';
  }

  @override
  String get synopsis => 'Konspekt';

  @override
  String get nextBook => 'Keyingi kitob';

  @override
  String get currentlyReading => 'Hozirda o\'qish';

  @override
  String get editorsChoiceAction => 'Muharrir tanlovi';

  @override
  String matchScore(int score) {
    return '%$score Moslik';
  }

  @override
  String get nearby => 'Yaqin-atrofda';

  @override
  String get editMatchProfile => 'Match profilini tahrirlash';

  @override
  String get photosMax5 => 'Rasmlar (maksimal 6)';

  @override
  String get booksReadCount => 'O\'qilgan kitoblar';

  @override
  String get favoriteBook => 'Sevimli Kitob';

  @override
  String get top10Books => 'Sevimli Kitoblar';

  @override
  String get bookLabel => 'Kitob';

  @override
  String get favGenresMax5 => 'Favorite Genres';

  @override
  String get max5GenresError => 'You can select up to 5 genres';

  @override
  String get matchBio => 'Biography';

  @override
  String get matchBioHint => 'Write a short bio for your match profile...';

  @override
  String get uploadAtLeastOnePhoto => 'You must upload at least 1 photo';

  @override
  String get profileSavedSuccess => 'Profile saved successfully';

  @override
  String get favoriteBooks => 'FAVORITE BOOKS';

  @override
  String get removeAdsDescription => 'Get Premium to remove ads!';

  @override
  String get premiumCTA => 'Check it Out';

  @override
  String get reasonSameFavBook => 'Same Favorite Book! 📖';

  @override
  String reasonCommonBooks(String books) {
    return 'Common Books: $books';
  }

  @override
  String reasonCommonGenres(String genres) {
    return 'Common Genres: $genres';
  }

  @override
  String get reasonReadingSameBook => 'Reading the Same Book 📖';

  @override
  String get reasonNewDiscovery => 'Discover Someone New 👋';

  @override
  String matchScoreCommon(String common) {
    return 'Common: $common';
  }

  @override
  String get initialMatchMessage => 'It\'s a Match! Say Hello 👋';

  @override
  String get legalDisclosureTitle => 'Legal Information and Disclaimer';

  @override
  String get legalHeaderWarning =>
      'Please read this legal information carefully before using the Codex platform. Make sure you understand all your rights and responsibilities before engaging in monetization, gifting, purchasing, and subscription activities on the platform.';

  @override
  String get legalTableOfContents => 'Table of Contents';

  @override
  String get legalEarningMechTitle => 'Earning Mechanism';

  @override
  String get legalEarningMechContent =>
      '1. EARNING MODEL FOR AUTHORS\n\nAs an author on the Codex platform, you can earn revenue through the following methods:\n\n• Locked Chapters: You can mark certain chapters of your story as premium content. Readers pay Coins to read these chapters.\n\n• Tips/Gifts: Readers can send you Coins directly if they enjoy your story.\n\n• Subscription Revenue: Codex Subscriber authors enjoy special benefits and receive a higher share of revenue.\n\n2. IMPORTANT NOTICES\n\n• Your earnings are calculated after platform commission is deducted.\n• There is a minimum withdrawal amount (check settings section).\n• Payment requests are processed within 7-14 business days.\n• Platform management approval may be required.\n\n3. LEGAL RESPONSIBILITY\n\n• You are responsible for your earned income.\n• You must fulfill your tax obligations.\n• Codex serves only as an intermediary platform.';

  @override
  String get legalGiftSystemTitle => 'Gift and Tipping System';

  @override
  String get legalGiftSystemContent =>
      '1. HOW THE GIFT SYSTEM WORKS\n\nReaders can support their favorite authors by sending Coins:\n\n• Minimum 1 Coin can be sent.\n• There is no maximum gift limit.\n• Sent gifts are NON-REFUNDABLE.\n\n2. FOR AUTHORS\n\n• 30% platform commission is deducted from gifts you receive.\n• The remaining amount is credited to your wallet.\n• You can initiate a withdrawal from your wallet.\n\n3. FOR READERS\n\n• Coin refunds CANNOT be made after sending a gift.\n• If you send a gift to the wrong person, the platform is not responsible.\n• Gift transactions are processed instantly.\n\n4. PLATFORM RESPONSIBILITY\n\n• Codex acts only as an intermediary in gift transactions between users.\n• Contact support team if a technical error occurs after sending a gift.\n• The platform does not guarantee gift refunds under any circumstances.';

  @override
  String get legalLockedContentTitle => 'Locked Content and Purchase Policy';

  @override
  String get legalLockedContentContent =>
      '1. WHAT IS LOCKED CONTENT?\n\nAuthors can mark certain chapters of their stories as \'Codex Original\'. These chapters:\n\n• Require readers to pay Coins to unlock.\n• Typically cost 5 Coins per chapter (author can adjust).\n• Are permanently accessible once unlocked.\n\n2. PURCHASE RULES\n\n• Locked chapters CANNOT BE REFUNDED after purchase.\n• You have unlimited access to the content.\n• Contact support team if you experience technical issues.\n\n3. COIN USAGE\n\n• Purchase transaction is instantly deducted from your Coin balance.\n• Transaction will not complete if there is insufficient balance.\n• You can use the Store section to purchase Coins.\n\n4. CONTENT QUALITY AND RESPONSIBILITY\n\n• Codex is NOT RESPONSIBLE for the quality of content produced by authors.\n• You can report content complaints to the support team.\n• The platform reserves the right to remove inappropriate content.';

  @override
  String get legalSubscriptionTitle => 'Subscription and Coin System';

  @override
  String get legalSubscriptionContent =>
      '1. CODEX COIN SYSTEM\n\nCoin is Codex platform\'s virtual currency:\n\n• Purchased with real money.\n• Used to unlock locked content.\n• Used to send tips to authors.\n• Coin purchases are NON-REFUNDABLE.\n\n2. PURCHASING COINS\n\n• Purchased through Google Play Store or App Store.\n• Mobile payment, credit card, or other payment methods can be used.\n• Purchased Coins are instantly loaded to your account.\n\n3. SUBSCRIPTION SYSTEM (FOR AUTHORS)\n\nAuthors can apply to become a \'Codex Subscriber Author\':\n\n• Platform management approval is required.\n• Subscriber authors benefit from lower commission rates.\n• Offers special badges and visibility advantages.\n\n4. IMPORTANT WARNINGS\n\n• Coins CANNOT BE CONVERTED to real money (only authors\' earnings can be withdrawn).\n• If you delete your account, unused Coins will NOT BE REFUNDED.\n• Your Coin balance has no expiration date.';

  @override
  String get legalCommissionTitle => 'Platform Commission';

  @override
  String get legalCommissionContent =>
      '1. COMMISSION RATES\n\nThe Codex platform takes commission from the following transactions:\n\n• From locked chapter sales: 30%\n• From tips/gift revenue: 30%\n• These rates may change (users will be notified in advance).\n\n2. COMMISSION CALCULATION\n\nExample:\n• A reader sends 10 Coins as a tip.\n• Platform commission: 3 Coins (30%)\n• Credited to author\'s wallet: 7 Coins\n\n3. WHY IS COMMISSION CHARGED?\n\n• Server costs\n• Application development and maintenance\n• Payment processing fees\n• Customer support and moderation\n• Security and data protection\n\n4. SUBSCRIPTION BENEFITS\n\nCommission rates are lower for Codex Subscriber Authors:\n\n• Standard commission: 30%\n• Subscriber author commission: 20% (can be determined after application)\n\n5. TRANSPARENCY\n\n• You can view commission details from your wallet screen.\n• Net earnings amount is shown for each transaction.';

  @override
  String get legalDisclaimerTitle => 'Disclaimer';

  @override
  String get legalDisclaimerContent =>
      '1. PLATFORM RESPONSIBILITY\n\nThe Codex platform:\n\n• Acts only as an INTERMEDIARY platform between users.\n• Is NOT RESPONSIBLE for content produced by users.\n• Only provides technical infrastructure for financial transactions between users.\n\n2. CONTENT RESPONSIBILITY\n\n• Authors declare that they own the copyrights to the content they produce.\n• Codex is NOT RESPONSIBLE for copyright-infringing content.\n• Reported content is reviewed and removed if necessary.\n\n3. PAYMENT AND FINANCIAL RESPONSIBILITY\n\n• The platform uses third-party services for payment transactions (Google Play, App Store).\n• The terms and conditions of these services apply.\n• Codex is not responsible for technical errors during payment transactions (but provides support).\n\n4. SERVICE INTERRUPTIONS\n\n• The platform may be temporarily out of service due to maintenance or emergencies.\n• Users will be notified in advance when possible.\n• The platform is not responsible for losses due to service interruptions.\n\n5. USER RESPONSIBILITIES\n\n• YOU are responsible for your account security.\n• Do not share your password with anyone.\n• Contact support team immediately in case of unauthorized access.\n\n6. LEGAL WARNINGS\n\n• Platform use is entirely at the user\'s own risk.\n• Codex makes no guarantees (service guarantee, earning guarantee, etc.).\n• The platform reserves the right to make changes as required by legal regulations.';

  @override
  String get legalTaxTitle => 'Tax Responsibility';

  @override
  String get legalTaxContent =>
      '1. USER TAX RESPONSIBILITY\n\n⚠️ IMPORTANT: Tax responsibility for ALL INCOME you earn through the Codex platform belongs to YOU.\n\n• The platform does NOT file tax returns on your behalf.\n• You MUST declare your earnings according to your local tax legislation.\n• Codex does NOT provide tax consulting services.\n\n2. INCOME DOCUMENTS\n\n• You can download your transaction history from your wallet screen.\n• These documents can be used for your tax declaration.\n• Contact support team for more detailed document requests.\n\n3. INTERNATIONAL USERS\n\n• You are obligated to comply with your country\'s tax laws.\n• Codex is NOT RESPONSIBLE for international tax regulations.\n• You may need to pay taxes according to the laws of the country where you earn income.\n\n4. TAX LIABILITY\n\n• You may need to become a taxpayer when you exceed a certain income threshold.\n• We recommend consulting your local tax office or a financial advisor on this matter.\n\n5. PLATFORM RECORDS\n\n• Codex may share information with tax authorities when legally required.\n• All your transactions are recorded.\n• Transparent and legal transactions are strongly recommended.\n\n6. RECOMMENDATIONS\n\n• Keep regular income-expense records.\n• Track your earnings in a separate account.\n• Get professional support on tax matters.\n• Fulfill your legal obligations on time.';

  @override
  String get legalRefundTitle => 'Refund Policy';

  @override
  String get legalRefundContent =>
      '1. GENERAL REFUND POLICY\n\n⚠️ VERY IMPORTANT: COINS and digital content purchased on the Codex platform are NON-REFUNDABLE.\n\nReasons:\n• Instant delivery of digital content\n• Consumed content cannot be returned\n• Platform operational sustainability\n\n2. NON-REFUNDABLE PRODUCTS\n\n• Purchased Coin packages\n• Unlocked story chapters\n• Sent tips/gifts\n• Used premium features\n\n3. EXCEPTIONAL CASES\n\nYou can request a refund only in the following situations:\n\n• If double payment was made due to technical error\n• If purchase transaction completed but content not delivered\n• If unauthorized transaction made from your account due to unauthorized access\n\n4. REFUND REQUEST PROCESS\n\nIf you have an exceptional situation:\n\n• Contact support team\n• Provide transaction details (date, amount, transaction ID)\n• Send screenshots and evidence\n• Response within 7-14 business days\n\n5. APP STORE / GOOGLE PLAY REFUNDS\n\n• Refund requests for Coin purchases must be made to the relevant store (App Store or Google Play).\n• Codex is subject to these stores\' refund policies.\n• Store policies may vary.\n\n6. OUR WARNING\n\nBefore making a purchase:\n• Carefully check what you are purchasing\n• Verify Coin amount and price\n• Remember that refunds cannot be made\n• Contact support team first if you have questions';

  @override
  String get legalUserRightsTitle => 'User Rights and Data Privacy';

  @override
  String get legalUserRightsContent =>
      '1. KVKK AND DATA PRIVACY\n\nCodex protects user data under KVKK (Personal Data Protection Law) and GDPR (European General Data Protection Regulation).\n\n• Your personal data is encrypted\n• Not shared with third parties without permission\n• Stored on secure servers\n\n2. USER RIGHTS\n\nYour rights as users:\n\n• Right to access your data\n• Right to request correction of data\n• Right to request deletion of data (\"Right to be Forgotten\")\n• Right to data portability\n• Right to object to automated decision-making processes\n\n3. DATA COLLECTION AND USE\n\nCodex collects the following data:\n\n• Account information (email, username)\n• Profile information (biography, photo)\n• Usage data (reading habits, likes)\n• Transaction history (purchases, earnings)\n\nThis data is used for:\n• Service provision and improvement\n• Personalized recommendation system\n• Security and fraud prevention\n• Fulfilling legal obligations\n\n4. COOKIES\n\n• The platform uses cookies to improve user experience\n• Essential cookies: Required for application functionality\n• Analytics cookies: Used for usage statistics\n• You can manage cookie preferences from settings\n\n5. ACCOUNT DELETION\n\nYou can delete your account at any time:\n\n• Use Settings > Delete Account option\n• Recovery possible within 30 days\n• ALL your data is PERMANENTLY deleted after 30 days\n• Unused Coin balance is NOT REFUNDED\n\n6. DATA SECURITY\n\nCodex protects your data by:\n\n• Using SSL/TLS encryption\n• Conducting regular security audits\n• Monitoring and blocking unauthorized access\n• Regularly applying security updates\n\n7. CONTACT US FOR SUPPORT\n\nFor questions about data privacy or your user rights:\n• In-app support system\n• Email: support@codexapp.com\n• For Privacy Policy: Settings > Privacy Policy\n\n8. POLICY CHANGES\n\n• Codex reserves the right to update this legal information\n• Users will be notified of significant changes\n• Regular review of this page is recommended';

  @override
  String get legalFooterText =>
      'This legal information explains your and the platform\'s rights and responsibilities while using the Codex platform. If you have any questions or concerns, please contact our support team.';

  @override
  String get legalLastUpdated => 'Last Updated: February 2026';

  @override
  String get legalAndDisclaimer => 'Legal and Disclaimer';

  @override
  String get noBioYet => 'No biography added yet.';

  @override
  String get currentPassword => 'Current Password';

  @override
  String get wrongPassword => 'Current password is wrong.';

  @override
  String get likedYourPost => 'liked your post';

  @override
  String get commentedOnYourPost => 'commented on your post';

  @override
  String get repliedToYourLine => 'replied to your line';

  @override
  String get sentYouAGift => 'sent you a gift';

  @override
  String get repostedYourPost => 'reposted your post';

  @override
  String get repliedToYourPost => 'replied to your post';

  @override
  String get mentionedYou => 'mentioned you';

  @override
  String get publishedANewStory => 'yangi hikoyasini nashr etdi';

  @override
  String get publishedANewChapter => 'yangi bobini chop etdi';

  @override
  String get codexChatTitle => 'Codex bilan suhbat';

  @override
  String get codexChatSubtitle => 'Qahramonlar bilan suhbat';

  @override
  String get codexChatBadge => 'AI';

  @override
  String get codexPreparing => 'Kodeks tayyorlanmoqda...';

  @override
  String get codexActivate => 'Codex-ni faollashtiring';

  @override
  String get codexLoadingInfo =>
      'Codex mexanizmi yuklab olinmoqda (~2,5 GB). Bu to\'liq oflayn foydalanish uchun bir martalik jarayon.';

  @override
  String get codexFirstTimeInfo =>
      'Ushbu belgi bilan suhbatlashish uchun telefoningizga Codex dvigatelini yuklab olishim kerak (~2,5 GB). Yuklab olingandan so\'ng, u 100% oflayn rejimda ishlaydi.';

  @override
  String get stopDownload => 'Yuklashni to\'xtatish';

  @override
  String get codexOfflineSupport =>
      'Yuklab olingandan keyin internet talab qilinmaydi';

  @override
  String get poweredByCodex => 'Codex tomonidan ishlab chiqilgan';

  @override
  String get aboutCodex => 'Codex haqida';

  @override
  String get codexDescription =>
      'Codex - bu Codex Story uchun maxsus ishlab chiqilgan xususiy AI dvigatelidir. Barcha ishlov berish to\'g\'ridan-to\'g\'ri qurilmangizda amalga oshiriladi.';

  @override
  String get codexLabelEngine => '🚀 Dvigatel';

  @override
  String get codexLabelPrivacy => '🔒 Maxfiylik';

  @override
  String get codexLabelInternet => '🌐 Internet';

  @override
  String get codexLabelChat => '💬 Suhbat';

  @override
  String get codexStatusUnlimitedChat => 'Cheksiz xabar almashish';

  @override
  String get codexStatusPrivacyInfo =>
      'Ma\'lumotlar hech qachon qurilmadan chiqmaydi';

  @override
  String get codexStatusNoInternet => 'Majburiy emas (to\'liq oflayn)';

  @override
  String get codexStatusCheckingDevice => 'Qurilma tekshirilmoqda...';

  @override
  String get codexStatusCheckingModel => 'Model fayli tekshirilmoqda...';

  @override
  String get codexStatusLoadingContext =>
      'Boblar va belgilar konteksti yuklanmoqda...';

  @override
  String get codexStatusStartingSession => 'Belgilar seansi boshlanmoqda...';

  @override
  String get codexToChatWith => 'bilan suhbatlashish';

  @override
  String codexChatHint(String characterName) {
    return '$characterName bilan suhbatlashing...';
  }

  @override
  String get codexModelNotReady =>
      'Model fayli topilmadi. Iltimos, avval yuklab oling.';

  @override
  String get storyWorldTitle => 'Hikoyalar dunyosi';

  @override
  String get charactersTab => 'Belgilar';

  @override
  String get glossaryTab => 'Lug\'at';

  @override
  String get timelineTab => 'Vaqt jadvali';

  @override
  String get factionsTab => 'Fraksiyalar';

  @override
  String get worldMapTab => 'Jahon xaritasi';

  @override
  String get relationMapTab => 'Aloqalar xaritasi';

  @override
  String get factionName => 'Fraksiya nomi';

  @override
  String get factionMotto => 'Shiori';

  @override
  String get factionMottoHint => 'Masalan: Birlik - bu kuch...';

  @override
  String get factionDescription => 'Tavsif';

  @override
  String get factionColor => 'Rang';

  @override
  String get factionMembers => 'A\'zolar';

  @override
  String get addFaction => 'Fraksiya qo\'shing';

  @override
  String get editFaction => 'Fraksiyani tahrirlash';

  @override
  String get noFactionsYet => 'Hozircha hech qanday fraksiya qo‘shilmagan.';

  @override
  String get selectMembers => 'A\'zolarni tanlang';

  @override
  String memberCount(int count) {
    return '$count A\'zolar';
  }

  @override
  String get addRelation => 'Aloqa qo\'shish';

  @override
  String get editRelation => 'Aloqani tahrirlash';

  @override
  String get relationType => 'Turi';

  @override
  String get relationRomantic => '❤️ Romantik';

  @override
  String get relationEnemy => '⚔️ Dushman';

  @override
  String get relationFamily => '👨‍👩‍👧 Oila';

  @override
  String get relationAlly => '🤝 Ally';

  @override
  String get relationRival => '🔥 Raqib';

  @override
  String get relationMentor => '🎓 Murabbiy';

  @override
  String get relationBetrayal => '💔 Xiyonat';

  @override
  String get relationServant => '🛡️ Xizmatkor';

  @override
  String get relationPolitical => '🏛️ Siyosiy';

  @override
  String get relationMysterious => '❓ Sirli';

  @override
  String get relationDescription => 'Tavsif';

  @override
  String get relationStrength => 'Aloqa kuchi';

  @override
  String get relationDirection => 'Yo\'nalish';

  @override
  String get oneWay => 'Bir yo\'l';

  @override
  String get twoWay => 'Ikki tomonlama';

  @override
  String get showAll => 'Hammasi';

  @override
  String get connections => 'ulanishlar';

  @override
  String get noRelationsYet =>
      'Hech qanday xarakter munosabatlari qo\'shilmagan.';

  @override
  String get selectCharacter => 'Belgini tanlang';

  @override
  String get fromCharacter => 'Kimdan';

  @override
  String get toCharacter => 'Kimga';

  @override
  String get characterStatus => 'Status';

  @override
  String get statusAlive => 'Tirik';

  @override
  String get statusDead => 'O\'lgan';

  @override
  String get statusMissing => 'Yo\'qolgan';

  @override
  String get statusUnknown => 'Noma\'lum';

  @override
  String get firstAppearance => 'Birinchi ko\'rinish';

  @override
  String get firstAppearanceHint => 'Masalan: 3-bob';

  @override
  String get personalityTraits => 'Shaxsiy xususiyatlar';

  @override
  String get addTrait => 'Xususiyatni qo\'shish';

  @override
  String get traitName => 'Xususiyat nomi';

  @override
  String get traitNameHint => 'Masalan: jasorat';

  @override
  String get traitValue => 'Qiymat (1-10)';

  @override
  String get characterGallery => 'Qahramonlar galereyasi';

  @override
  String get addImage => 'Rasm qo\'shish';

  @override
  String get characterProfile => 'Belgilar profili';

  @override
  String get worldMap => 'Jahon xaritasi';

  @override
  String get uploadMap => 'Xaritani yuklash';

  @override
  String get addPin => 'Pin qo\'shish';

  @override
  String get editPin => 'Pinni tahrirlash';

  @override
  String get pinTitle => 'Joy nomi';

  @override
  String get pinDescription => 'Joy tavsifi';

  @override
  String get noPinsYet => 'Hali hech qanday pin qo\'shilmagan.';

  @override
  String get noMapYet => 'Dunyo xaritasi hali yuklanmagan.';

  @override
  String get tapToAddPin => 'PIN qo\'shish uchun xaritaga teging';

  @override
  String get authorControls => 'Muallif nazorati';

  @override
  String get visibilitySettings => 'Koʻrinish sozlamalari';

  @override
  String get hideItem => 'Yashirish';

  @override
  String get showItem => 'Ko\'rsatish';

  @override
  String get spoilerProtection => 'Spoyler himoyasi';

  @override
  String get visibleAfterChapter => 'Bo\'limdan keyin ko\'rinadi';

  @override
  String get worldStats => 'Jahon statistikasi';

  @override
  String get hiddenItems => 'Yashirin elementlar';

  @override
  String get visibleItems => 'Ko\'rinadigan elementlar';

  @override
  String get exploreWorld => 'Dunyoni o\'rganing';

  @override
  String get worldBuilding => 'Dunyo qurilishi';

  @override
  String get noContentYet => 'Hech qanday kontent qo‘shilmagan.';

  @override
  String get writeToCreateStory => 'Hikoya yaratish uchun yozing';

  @override
  String get recordToCreateStory => 'Hikoya yaratish uchun yozib oling';

  @override
  String get voiceNoteManagementDesc =>
      'Hikoyangizga ovozli eslatma biriktirilgan. Nima qilishni xohlaysiz?';

  @override
  String get draftAutoLoaded => 'Qoralama avtomatik yuklandi';

  @override
  String get draftFound => 'Qoralama topildi';

  @override
  String get draftRestoreQuestion =>
      'Sizda saqlanmagan qoralama bor. Uni yuklamoqchimisiz?';

  @override
  String get noDelete => 'Yo\'q, o\'chirish';

  @override
  String get yesLoad => 'Ha, yuk';

  @override
  String get selectHint => 'Tanlang...';

  @override
  String get currentMembers => 'Hozirgi a\'zolar';

  @override
  String get charactersCount => 'Belgilarni hisoblash';

  @override
  String get wordCountLabel => 'So\'zlarni sanash';

  @override
  String get overview => 'Umumiy koʻrinish';

  @override
  String get analytics => 'Analitika';

  @override
  String get quickLook => 'Tez qarash';

  @override
  String get likesNoun => 'Yoqadi';

  @override
  String get commentsNoun => 'Fikrlar';

  @override
  String get libraryNoun => 'Kutubxona';

  @override
  String get authorNoteTab => 'Muallifning eslatmasi';

  @override
  String get storyTip => 'Hikoya maslahati';

  @override
  String get dashboardAuthorNoteDesc =>
      'Muqova tasviringiz yuqori sifatli ekanligiga ishonch hosil qiling. O\'quvchilar jozibador qopqoqlarni 40% ko\'proq bosing.';

  @override
  String get formatInteractive => 'Interaktiv hikoya';

  @override
  String get formatStandard => 'Standart';

  @override
  String get interactiveStoryDesc =>
      'O\'quvchilarning tanloviga asoslanib, shoxlangan yo\'llar va turli xil yakunlar bilan interaktiv fantastika yarating.';

  @override
  String get standardStoryDesc =>
      'An\'anaviy chiziqli o\'qish tajribasi bobma-bob yozilgan.';

  @override
  String get nodes => 'Tugunlar';

  @override
  String get roadmap => 'Yo\'l xaritasi';

  @override
  String get howToWriteInteractive => 'Interfaol hikoyani qanday yozish kerak?';

  @override
  String get howToWriteStep1Title => 'Boshlash tugunini yarating';

  @override
  String get howToWriteStep1Desc =>
      'Siz qo\'shgan birinchi tugun hikoyaning kirish nuqtasiga aylanadi.';

  @override
  String get howToWriteStep2Title => 'Hikoya matnini yozing';

  @override
  String get howToWriteStep2Desc =>
      'Tugun ichida o\'quvchi ko\'radigan paragraflarni yozing.';

  @override
  String get howToWriteStep3Title => 'Qaror variantlarini qo\'shing';

  @override
  String get howToWriteStep3Desc =>
      'O\'quvchi uchun \"Chapga o\'tish\", \"O\'ngga o\'tish\" kabi tugmalarni qo\'shing.';

  @override
  String get howToWriteStep4Title => 'Tugunlarni bir-biriga bog\'lash';

  @override
  String get howToWriteStep4Desc =>
      'Har bir qaror qaysi tugunga olib kelishini tanlang.';

  @override
  String get howToWriteStep5Title => 'Yakuniy nuqtalarni o\'rnating';

  @override
  String get howToWriteStep5Desc =>
      'Hikoya tugaydigan tugunlarni “Yakuniy nuqta” deb belgilang.';

  @override
  String get gotItClose => 'Tushundim, yaqin';

  @override
  String get totalNodes => 'Jami tugunlar';

  @override
  String get endPoints => 'Yakuniy nuqtalar';

  @override
  String get noChoiceNodes => 'Tanlov yo\'q';

  @override
  String get unlinkedOptions => 'Ulanmagan';

  @override
  String get fullyLinked => 'To\'liq bog\'langan';

  @override
  String get missingLink => 'Havola etishmayapti';

  @override
  String get noOptions => 'Tanlov yoʻq';

  @override
  String get endNode => 'Yakuniy tugun';

  @override
  String get unlinked => 'Ulanmagan';

  @override
  String get notSet => 'Belgilanmagan';

  @override
  String nodeOptions(int count) {
    return 'Variantlar: $count';
  }

  @override
  String get deleteNodeWarning =>
      'Haqiqatan ham bu tugunni va unga bog‘langan variantlarni o‘chirib tashlamoqchimisiz?';

  @override
  String get treeStartNode => 'Tugunni boshlash';

  @override
  String get treeNormalNode => 'Oddiy tugun';

  @override
  String get treeEndNode => 'Yakuniy tugun';

  @override
  String get treeWarning => 'Yo\'qolgan/Xato';

  @override
  String routeTo(String target) {
    return 'Maqsad: $target';
  }

  @override
  String get nodeEditor => 'Tugun muharriri';

  @override
  String get addNode => 'Yangi tugun qo\'shing';

  @override
  String get editNode => 'Tugunni tahrirlash';

  @override
  String get nodeTitle => 'Tugun sarlavhasi';

  @override
  String get nodeContent => 'Hikoya mazmuni';

  @override
  String get nodeTitleHint => 'Masalan: Qorong\'u o\'rmon';

  @override
  String get nodeContentHint =>
      'Hikoyaning bu qismida nima sodir bo\'ladi? Sahnani tasvirlab bering...';

  @override
  String get nodeIsEnd => 'Bu TUGASH nuqtasimi?';

  @override
  String get nodeIsEndDesc =>
      'Agar tanlansa, hech qanday variant berilmaydi va hikoya shu yerda tugaydi.';

  @override
  String get options => 'Variantlar';

  @override
  String get addOption => 'Variant qo\'shish';

  @override
  String get optionTextHint => 'Masalan: O\'rmonga chuqurroq boring';

  @override
  String get targetNodeNotSet => 'Maqsadli tugun sozlanmagan';

  @override
  String targetNodeSet(String target) {
    return 'Maqsad: $target';
  }

  @override
  String get selectTargetNode => 'Maqsadli tugunni tanlang';

  @override
  String get nodeStartStart => 'Qaytadan boshlash';

  @override
  String nodeTransitions(int count) {
    return '$count qadam';
  }

  @override
  String get decisionRequired => 'Qaror talab qilinadi:';

  @override
  String get noOptionForReader =>
      'Bu yerda o\'quvchi uchun hech qanday variant qo\'shilmagan.';

  @override
  String get optionNotLinked =>
      'Ushbu parametr hali hech qanday tugunga ulanmagan!';

  @override
  String get storyEnd => 'OXIRASI';

  @override
  String storyEndSteps(int count) {
    return 'Siz bu oxiriga $count qadamda erishdingiz!';
  }

  @override
  String get storyEndChoices =>
      'Sizning tanlovlaringiz sizni shu oxiriga yetakladi.';

  @override
  String get playAgainDiff => 'Turli xil tanlovlar bilan yana o\'ynang';

  @override
  String get badgeInteractive => 'INTERAKTİV';

  @override
  String get badgeDuet => 'DUET';

  @override
  String get badgeAudioBook => 'AUDIOKITOB';

  @override
  String get likeLoginRequired => 'Yoqtirish uchun tizimga kirishingiz kerak.';

  @override
  String get giftLoginRequired =>
      'Sovg\'a yuborish uchun tizimga kirishingiz kerak.';

  @override
  String giftSentSuccess(int amount) {
    return '$amount Tangalar muallifga yuborildi! Rahmat 🎉';
  }

  @override
  String giftSentError(String error) {
    return 'Sovg‘ani yuborib bo‘lmadi: $error';
  }

  @override
  String errorOccurred(String error) {
    return 'Xatolik yuz berdi: $error';
  }

  @override
  String get targetNodeNotFound => 'Maqsadli tugun topilmadi.';

  @override
  String get noDataFound => 'Hech qanday maʼlumot topilmadi.';

  @override
  String get goBack => 'Orqaga qaytish';

  @override
  String welcomeUser(String name) {
    return 'Xush kelibsiz, $name';
  }

  @override
  String get writeJourneyReady =>
      'Bugun mualliflik sayohatingizda nima qila olasiz?';

  @override
  String get coAuthors => 'Hammualliflar';

  @override
  String get addCoAuthor => 'Qo\'shish';

  @override
  String get noCoAuthorsYet => 'Hozircha hammualliflar yo‘q.';

  @override
  String get searchUserHint => 'Foydalanuvchi nomi bilan qidirish...';

  @override
  String get coAuthorInviteTitle => 'Hammuallif taklifi';

  @override
  String coAuthorInviteBody(String senderName, String storyTitle) {
    return '$senderName sizni \'$senderName\' hikoyasiga hammuallif sifatida qo\'shdi!';
  }

  @override
  String get unnamedStory => 'Nomisiz hikoya';

  @override
  String get anonymousWriter => 'Yozuvchi';

  @override
  String currentlyEditing(String name) {
    return 'Hozir tahrir qilinmoqda: $name';
  }

  @override
  String get unnamedCoAuthor => 'Hammuallif';

  @override
  String get codexOriginalsFreeChaptersInfo =>
      'Codex Originals uchun kamida 3 bobni bepul qoldirishni tavsiya qilamiz. Agar o\'quvchilar birinchi boblarni yoqtirsalar, ular hikoyaning qolgan qismini sotib olishni xohlashadi.';

  @override
  String get swipeUpForNextCody => 'Keyingi Cody\'s uchun tepaga suring';

  @override
  String get featuresSection => 'XUSUSIYATLARI';

  @override
  String get codexWrapped => 'Kodeks bilan o\'ralgan';

  @override
  String get codexWrappedDesc => 'Yillik o\'qish xulosangiz';

  @override
  String get readingChallenges => 'O\'qish muammolari';

  @override
  String get readingChallengesDesc => 'O\'qish maqsadlaringizni belgilang';

  @override
  String get writingStreak => 'Yozish chizig\'i';

  @override
  String get writingStreakDesc => 'Kundalik yozish odatingizni kuzatib boring';

  @override
  String get bookClubs => 'Kitob klublari';

  @override
  String get bookClubsDesc => 'Birgalikda o\'qing va muhokama qiling';

  @override
  String get writingMarathon => 'Yozish marafon';

  @override
  String get writingMarathonDesc => 'NaNoWriMo uslubidagi tadbirlar';

  @override
  String get wrappedLoading => 'Yilingizni sarhisob qilish...';

  @override
  String get wrappedNoData => 'Hozircha maʼlumotlar yetarli emas';

  @override
  String get wrappedNoDataDesc =>
      'Codex Wrapped-ni ochish uchun o\'qish va yozishni davom eting!';

  @override
  String get wrappedSwipe => 'Suring';

  @override
  String wrappedYourYear(int year) {
    return '$year Sizning yilingiz edi!';
  }

  @override
  String get wrappedStoriesRead => 'o\'qilgan hikoyalar';

  @override
  String get wrappedTopGenre => 'Eng yaxshi janr';

  @override
  String get wrappedTopGenreDesc => 'Yuragingizni o\'g\'irlagan janr';

  @override
  String get wrappedReadingTime => 'Jami o\'qish vaqti';

  @override
  String get wrappedReadingTimeDesc =>
      'hikoyalarga sho\'ng\'ish uchun sarflangan soatlar';

  @override
  String get wrappedWordsRead => 'So\'z marafon';

  @override
  String get wrappedWordsReadDesc => 'o\'qilgan so\'zlar';

  @override
  String get wrappedWriterSoul => 'Yozuvchining ruhi';

  @override
  String get wrappedWriterSoulDesc => 'yozilgan so\'zlar';

  @override
  String wrappedPercentile(int percentile) {
    return 'Siz eng yuqori $percentile%dasiz!';
  }

  @override
  String get wrappedPercentileDesc => 'Codex o\'quvchilari orasida';

  @override
  String get wrappedLongestStreak => 'Eng uzun chiziq';

  @override
  String get wrappedLongestStreakDesc => 'ketma-ket yozish kunlari - ajoyib!';

  @override
  String get quizTitle => 'Siz qaysi qahramonsiz?';

  @override
  String get quizDesc => 'Shaxsiyat testini topshiring!';

  @override
  String get quizYouAre => 'Siz...';

  @override
  String quizShareText(String name) {
    return 'Menda $name bor! Siz qaysi qahramonsiz? #Kodeks';
  }

  @override
  String get quizChatBtn => 'Chat';

  @override
  String get quoteStudioTitle => 'Iqtibos kartasi';

  @override
  String get quoteStudioShareBtn => 'Ulashish';

  @override
  String get quoteCardTitle => 'Iqtibos kartasi';

  @override
  String get quoteShare => 'Ulashish';

  @override
  String get challengesTitle => 'O\'qish muammolari';

  @override
  String get challengesEmpty => 'Hali hech qanday maqsadlar qo\'yilmagan';

  @override
  String get challengesEmptyDesc =>
      'Motivatsiyangizni oshirish uchun o\'qish maqsadlarini qo\'ying!';

  @override
  String get challengesAddGoal => 'Maqsad qo\'shish';

  @override
  String get challengesPickGoal => 'Maqsadni tanlang';

  @override
  String get challengesSetTarget => 'Maqsadingizni belgilang';

  @override
  String challengesGoalSet(int target) {
    return 'Maqsadlar: $target!';
  }

  @override
  String challengeYearlyBooks(int year) {
    return '$year O\'qish maqsadi';
  }

  @override
  String get challengeGenreExplorer => 'Janr Explorer';

  @override
  String get challengeNewAuthors => 'Yangi muallif kashfiyoti';

  @override
  String get challengeReadingMarathon => 'O\'qish marafoni';

  @override
  String get challengeChapterHunter => 'Ovchi bo\'limi';

  @override
  String get streakTitle => 'Yozish chizig\'i';

  @override
  String get streakDaysInRow => 'ketma-ket kunlar';

  @override
  String streakLongest(int days) {
    return 'Eng uzoq: $days kun';
  }

  @override
  String get streakCalendar => 'Kalendar yozish';

  @override
  String get streakDailyGoal => 'Kundalik maqsad';

  @override
  String get streakRecordStreak => 'Rekord chizig\'i';

  @override
  String get streakFreezing => 'Streak muzlab qoldi!';

  @override
  String get streakFreezingDesc =>
      'Bugun yozmagansiz. 10 tanga evaziga o\'z seriyangizni qutqaring!';

  @override
  String get streakRescue => 'Qutqarmoq';

  @override
  String get streakRescued => 'Streak qutqarildi! 🔥';

  @override
  String get streakNotEnoughCoins => 'Tangalar yetarli emas';

  @override
  String get streakLessLabel => 'Kamroq';

  @override
  String get streakMoreLabel => 'Batafsil';

  @override
  String get streakWords => 'So\'zlar';

  @override
  String get bookClubTitle => 'Kitob klublari';

  @override
  String get bookClubDiscover => 'Kashf qiling';

  @override
  String get bookClubMine => 'Mening klublarim';

  @override
  String get bookClubCreate => 'Klub yaratish';

  @override
  String get bookClubJoin => 'Qo\'shilish';

  @override
  String get bookClubJoined => 'Klubga qo\'shildi! 🎉';

  @override
  String get bookClubCreated => 'Klub yaratildi! 🎉';

  @override
  String get bookClubNoClubs =>
      'Hozircha klublar yo\'q. Birinchisini yarating!';

  @override
  String get bookClubNoJoined => 'Siz hali hech qaysi klubga qo\'shilmagansiz';

  @override
  String get bookClubName => 'Klub nomi';

  @override
  String get bookClubDescription => 'Tavsif';

  @override
  String get bookClubStoryId => 'Hikoya identifikatori (ixtiyoriy)';

  @override
  String bookClubMembers(int count) {
    return '$count a\'zolari';
  }

  @override
  String get liveReadingTitle => 'Jonli o\'qish';

  @override
  String get liveLabel => 'JONLI';

  @override
  String get liveListeners => 'tinglovchilar';

  @override
  String get liveYouAreReading => 'Siz o\'qiyapsiz';

  @override
  String get liveYouAreListening => 'Tinglash';

  @override
  String get liveReading => 'Siz o\'qiyapsiz';

  @override
  String get liveListening => 'Tinglash';

  @override
  String get liveWriteMsg => 'Xabar yozing...';

  @override
  String get liveChatHint => 'Xabar yozing...';

  @override
  String get liveSessionEnded => 'Sessiya tugadi';

  @override
  String get betaReaderTitle => 'Beta Readers-ni tanlang';

  @override
  String get betaReaderInfo =>
      'Tanlangan o‘quvchilar bobni chop etishdan oldin o‘qib, sharhlashlari mumkin. Siz 5 tagacha odamni tanlashingiz mumkin.';

  @override
  String betaReaderSend(int count) {
    return 'Yuborish ($count)';
  }

  @override
  String betaReaderSent(int count) {
    return '$count beta o\'quvchilariga yuborildi! 📬';
  }

  @override
  String get betaReaderNoFollowers => 'Hech qanday kuzatuvchi topilmadi';

  @override
  String get betaInviteTitle => '📝 Beta o\'qishga taklif';

  @override
  String betaInviteBody(String storyTitle, String chapterTitle) {
    return 'Siz \"$storyTitle\" — $storyTitle nashr etilishidan oldin o\'qishga taklif qilingansiz!';
  }

  @override
  String get marathonTitle => 'Yozish marafon';

  @override
  String get marathonStyle => 'NaNoWriMo uslubi';

  @override
  String get marathonActiveEvents => 'Faol voqealar';

  @override
  String get marathonLeaderboard => '🏆 Peshqadamlar';

  @override
  String get marathonNoEvents => 'Hozirda faol tadbirlar yo‘q';

  @override
  String get marathonComingSoon => 'Katta marafon noyabr oyida boshlanadi!';

  @override
  String get marathonJoin => 'Qo\'shilish';

  @override
  String marathonTargetWords(int target) {
    return 'Maqsad: $target so\'zlar';
  }

  @override
  String get marathonJoined => 'Siz marafonga qo\'shildingiz! ✍️';

  @override
  String get marathonWords => 'so\'zlar';

  @override
  String marathonTarget(int count) {
    return 'Maqsad: $count so\'zlar';
  }

  @override
  String marathonWordCount(int count) {
    return '$count so\'zlar';
  }

  @override
  String get giftChapterTitle => '🎁 Epizod sovg\'asi!';

  @override
  String get giftChapterPrice => '5 tanga uchun';

  @override
  String get giftSearchUser => 'Foydalanuvchini qidirish...';

  @override
  String get giftSendBtn => 'Yuborish 🎁';

  @override
  String get giftNotEnoughCoins => 'Tangalar yetarli emas';

  @override
  String get giftAlreadyOwned => 'Bu foydalanuvchi allaqachon ushbu bobga ega';

  @override
  String get giftNotifTitle => '🎁 Bo\'lim sovg\'asi!';

  @override
  String giftNotifBody(String sender, String chapter) {
    return '$sender sizga \"$sender\" bobini sovg\'a qildi!';
  }

  @override
  String get audioComments => 'Audio sharhlar';

  @override
  String get audioCommentsRecord => 'Yozib olish';

  @override
  String get audioCommentsStop => 'To\'xtang';

  @override
  String get audioCommentsEmpty =>
      'Hozircha audio izohlar yoʻq. Birinchi bo\'ling! 🎙️';

  @override
  String get audioCommentAdded => 'Audio fikr qo\'shildi!';

  @override
  String get spoilerLabel => '⚠️ Spoyler — Ochib berish uchun bosing';

  @override
  String purchaseBuyAll(int price) {
    return 'Hammasini sotib oling ($price tangalar)';
  }

  @override
  String get purchaseBuyAllDesc =>
      'Bir vaqtning o\'zida barcha bo\'limlarni oching';

  @override
  String get purchaseBuyAllTitle => 'Barcha bo\'limlarni sotib oling';

  @override
  String purchaseBuyAllConfirm(int price) {
    return '$price tangalar uchun barcha boblarni qulfdan chiqarasizmi? (20% chegirma!)';
  }

  @override
  String get purchaseBuyBtn => 'SOTIB OLISH';

  @override
  String get purchaseSuccess => 'Barcha bo\'limlar ochildi! 🎉';

  @override
  String get pdfExportTitle => 'PDF sifatida yuklab oling';

  @override
  String get pdfExportDesc => 'Hikoyani oflayn rejimda o\'qing';

  @override
  String get pdfGenerating => 'PDF yaratilmoqda...';

  @override
  String get pdfGenerateError => 'PDF yaratib bo\'lmadi';

  @override
  String get voiceMappingTitle => 'Ovozli xaritalash';

  @override
  String get voiceMappingSave => 'Saqlash';

  @override
  String get voiceMappingInfo =>
      'Har bir belgi uchun boshqa ovozni tanlang. TTS o\'qish paytida dialoglar xaritalangan ovoz bilan o\'qiladi.';

  @override
  String get voiceMappingSaved => 'Ovozli xaritalar saqlandi! 🎙️';

  @override
  String get voiceMappingNarrator => 'Hikoyachi';

  @override
  String get fanficLabel => 'Fantastika';

  @override
  String get fanficOriginalStory => 'Asl hikoya';

  @override
  String get fanficBadge => 'FAN FIKTSI';

  @override
  String get fanficCreateLabel => 'Bu fantaziyami?';

  @override
  String get fanficSelectOriginal => 'Asl hikoyani tanlang';

  @override
  String get storyViews => 'Koʻrishlar';

  @override
  String get storyLikes => 'Yoqadi';

  @override
  String get storyStatus => 'Status';

  @override
  String get storyCompleted => 'Bajarildi';

  @override
  String get storyOngoing => 'Davom etilmoqda';

  @override
  String get storyCopyright => 'Mualliflik huquqi';

  @override
  String get storyAllRightsReserved => 'Barcha huquqlar himoyalangan';

  @override
  String get storyTargetAudience => 'Maqsadli auditoriya';

  @override
  String get storyGeneral => 'General';

  @override
  String storyChapter(int num) {
    return '$num bob';
  }

  @override
  String get settingsLibrary => 'Kutubxona';

  @override
  String get editorPicksManagement => 'Tahririyat tanlovlarini boshqarish';

  @override
  String get editorPicksAddList => 'Roʻyxat qoʻshish';

  @override
  String get editorPicksCreateNew => 'Yangi yaratish';

  @override
  String get editorPicksShowOnHome => 'Uyda ko\'rsatish';

  @override
  String get editorPicksShowOnHomeSubtitle =>
      'Bu funksiya oʻchiq boʻlsa, tanlovlar bosh sahifada koʻrinmaydi.';

  @override
  String get editorPicksNoneYet => 'Hozircha muharrir tanlovi yo\'q';

  @override
  String get editorPicksGetStarted =>
      '“Roʻyxat qoʻshish” yoki “Yangi yaratish” bilan boshlang.';

  @override
  String get editorPicksUntitled => 'Sarlavhasiz';

  @override
  String get editorPicksUnknown => 'Noma\'lum';

  @override
  String editorPicksStoryCount(int count) {
    return '$count hikoyalar';
  }

  @override
  String get editorPicksDeactivate => 'Faolsizlantirish';

  @override
  String get editorPicksActivate => 'Faollashtirish';

  @override
  String get editorPicksChangePriority => 'Ustuvorlikni o\'zgartirish';

  @override
  String get editorPicksEdit => 'Tahrirlash';

  @override
  String get editorPicksDeleteLabel => 'Oʻchirish';

  @override
  String get editorPicksPriorityHint => 'Ustuvorlik (yuqori = yuqori)';

  @override
  String get editorPicksCancel => 'BEKOR';

  @override
  String get editorPicksSave => 'SAQLASH';

  @override
  String get editorPicksDeleteTitle => 'Tanlovni o\'chirish';

  @override
  String editorPicksDeleteConfirm(String title) {
    return '\"$title\" o\'chiriladi. Ishonchingiz komilmi?';
  }

  @override
  String get editorPicksDeleteButton => 'OʻCHIRISH';

  @override
  String get editorPicksImportPublicLists =>
      'Umumiy roʻyxatlarni import qilish';

  @override
  String get editorPicksNoPublicLists => 'Ommaviy oʻqish roʻyxati topilmadi';

  @override
  String get editorPicksUnnamed => 'Nomsiz';

  @override
  String editorPicksCreatorSubtitle(String creator, int count) {
    return '$creator • $creator hikoyalar';
  }

  @override
  String editorPicksAddedSuccess(String title) {
    return '\"$title\" muharrir tanloviga qo\'shildi!';
  }

  @override
  String get editorPicksDefaultCurator => 'Kodeks muharrirlari';

  @override
  String get editorPicksNewPickTitle => 'Yangi muharrir tanlovi';

  @override
  String get editorPicksTitleLabel => 'Sarlavha';

  @override
  String get editorPicksTitleHint => 'Yomg\'irli kunlar uchun...';

  @override
  String get editorPicksCuratorLabel => 'Muharrir nomi';

  @override
  String get editorPicksCoverUrlLabel => 'Muqova URL manzili (ixtiyoriy)';

  @override
  String get editorPicksTagsLabel => 'Teglar (vergul bilan ajratilgan)';

  @override
  String get editorPicksTagsHint => 'romantik, sarguzasht';

  @override
  String get editorPicksCreateButton => 'YARATING';

  @override
  String get editorPicksCreatedSuccess => 'Yangi tanlov yaratildi!';

  @override
  String get editorPicksEditTitle => 'Tanlovni tahrirlash';

  @override
  String get editorPicksCoverUrlShort => 'Muqova URL';

  @override
  String get editorPicksTagsShortLabel => 'Teglar (vergul)';

  @override
  String get editorPicksUpdateButton => 'YANGILANISH';

  @override
  String get editorPicksSectionTitle => 'Tahririyat tanlovlari';

  @override
  String get storyDnaTitle => 'Sizning hikoyangiz DNK';

  @override
  String get storyDnaSubtitle => 'O\'qish odatlaringiz';

  @override
  String get writerStories => 'Hikoyalar';

  @override
  String get writerReads => 'O\'qiydi';

  @override
  String get writerFollowers => 'Obunachilar';

  @override
  String get searchInStories => 'Hikoyalardan qidirish...';

  @override
  String get collaboratorsTab => 'Hamkorlar';

  @override
  String get quickActions => 'Tezkor harakatlar';

  @override
  String get previewAction => 'Ko‘rib chiqish';

  @override
  String get finishAction => 'Tugatish';

  @override
  String get continueAction => 'Davom eting';

  @override
  String get mapTab => 'Xarita';

  @override
  String get relationsTab => 'Aloqalar';

  @override
  String get detailedAnalysis => 'Batafsil tahlil';

  @override
  String get analyticsSubtitle =>
      'Hikoya ijrosi va tomoshabinlarni kashf eting.';

  @override
  String get editMetadata => 'Metadatani tahrirlash';

  @override
  String get markAsCompleted => 'Tugallangan deb belgilang';

  @override
  String get markAsOngoing => 'Davom etayotgan deb belgilang';

  @override
  String get dangerZone => 'Xavfli zona';

  @override
  String get deleteStoryPermanently => 'Hikoyani butunlay o\'chirish';

  @override
  String get globalRanking => 'GLOBAL RAYTING';

  @override
  String get newAudioChapterTitle => 'Yangi audio bo\'lim';

  @override
  String get untitledStory => 'Nomsiz';

  @override
  String get anAuthor => 'Muallif';

  @override
  String get tapToContinue => 'Davom etish uchun bosing';

  @override
  String get deleteDraft => 'Qoralamani oʻchirish';

  @override
  String get deleteDraftConfirm =>
      'Haqiqatan ham bu qoralama butunlay oʻchirib tashlansinmi?';

  @override
  String get deleteAction => 'Oʻchirish';

  @override
  String get analysisTab => 'Tahlil';

  @override
  String get notEnoughChaptersForAnalysis =>
      'Tahlil qilish uchun boblar yetarli emas.';

  @override
  String get engagementScore => 'Ishtirok etish balli';

  @override
  String get readingConsistency => 'O\'qishning izchilligi';

  @override
  String get chapterTransitionRate => 'Bo\'limga o\'tish darajasi (%)';

  @override
  String chapterPrefixShort(int number) {
    return 'Ch$number';
  }

  @override
  String get manageSubscription => 'Obunani boshqarish';

  @override
  String get mySubscribers => 'Mening obunachilarim';

  @override
  String get mySubscribersDesc => 'Obunachilaringizni ko\'ring';

  @override
  String get appearance => 'Tashqi ko\'rinish';

  @override
  String get mySubscriptionsTitle => 'Mening obunalarim';

  @override
  String get webVersionBeta => 'WEB VERSIYA (BETA)';

  @override
  String get webServer => 'Veb-server';

  @override
  String webServerRunning(String url) {
    return 'Ishlash: $url';
  }

  @override
  String get webServerDesc =>
      'Ish stoli brauzeringizdan hikoyalaringizni yozing';

  @override
  String get addressCopied => 'Manzil vaqtinchalik xotiraga nusxalandi!';

  @override
  String get webVersionTitle => 'Codex veb-versiyasi';

  @override
  String get betaLabel => 'BETA';

  @override
  String get webVersionDesc =>
      'Codex veb-versiyasi hozirda beta-versiyada va faol ishlab chiqilmoqda. Bu xususiyat faqat ilovadan foydalanuvchi mualliflar uchun mavjud.';

  @override
  String get whyWebVersion => 'Nima uchun veb-versiya?';

  @override
  String get webFeature1 =>
      'Katta ekranda qulay tarzda yozing — hikoyalaringizni yanada samaraliroq yozish uchun ish stolingizning keng ekrani va to‘liq klaviaturasidan foydalaning.';

  @override
  String get webFeature2 =>
      'Tezkor sinxronizatsiya — telefoningizda yoki internetda yozgan hamma narsa bir zumda boshqa platformada paydo bo\'ladi.';

  @override
  String get webFeature3 =>
      'Professional yozish tajribasi — kengroq muharrir, kengaytirilgan asboblar paneli va ish stoliga moslashtirilgan interfeys yordamida mualliflik tajribangizni keyingi bosqichga olib chiqing.';

  @override
  String get connectionInfo => 'Ulanish haqida ma\'lumot';

  @override
  String get connectionDesc =>
      'Yuqoridagi manzilni kompyuteringiz brauzerida oching. Telefoningiz va kompyuteringiz bir xil Wi-Fi tarmog\'ida bo\'lishi kerak.';

  @override
  String get betaWarning =>
      'Ba\'zi funksiyalar beta-versiyasida cheklangan bo\'lishi mumkin yoki kutilmagan xatolar yuzaga kelishi mumkin. U 13 xil tilni qo\'llab-quvvatlaydi, ammo tarjimalar etishmayotgan bo\'lishi mumkin. Sizning fikr-mulohazalaringiz biz uchun juda qimmatlidir.';

  @override
  String get okButton => 'OK';

  @override
  String get themeTitle => 'Mavzu';

  @override
  String get themeLight => 'Nur';

  @override
  String get themeDark => 'Qorong\'i';

  @override
  String get themeSystem => 'Tizim';

  @override
  String get chooseTheme => 'Mavzuni tanlang';

  @override
  String get followDeviceSetting => 'Qurilma sozlamalariga rioya qiling';

  @override
  String get brightTheme => 'Yorqin mavzu';

  @override
  String get darkThemeDesc => 'Qorong\'i mavzu';

  @override
  String get wrappedTotalReadTime => 'Umumiy o\'qish vaqti';

  @override
  String get wrappedReadHoursDesc => 'soatlar hikoyalarga sho\'ng\'idi';

  @override
  String get wrappedWordMarathon => 'So\'z marafon';

  @override
  String get wrappedAuthorSoul => 'Muallif Ruh';

  @override
  String get wrappedWordsWrittenDesc => 'yozilgan so\'zlar';

  @override
  String wrappedTopPercentile(int percentile) {
    return 'Yuqori $percentile%';
  }

  @override
  String get wrappedAmongReaders => 'Codex o\'quvchilari orasida';

  @override
  String wrappedStreakDays(int days) {
    return '$days kun';
  }

  @override
  String get wrappedStreakDesc => 'ketma-ket yozgan - ajoyib!';

  @override
  String get wrappedKeepExploring => 'Tadqiqotda davom eting!';

  @override
  String get challengeYearlyBooksDesc => 'Bu yil qancha hikoya o\'qiysiz?';

  @override
  String get challengeMonthlyGenres => 'Janr Explorer';

  @override
  String get challengeMonthlyGenresDesc =>
      'Bu oyda turli janrlardagi hikoyalarni o‘qing';

  @override
  String get challengeNewAuthorsDesc => 'Bu yil yangi mualliflarni kashf eting';

  @override
  String get challengeReadingHours => 'O\'qish marafoni';

  @override
  String get challengeReadingHoursDesc => 'Bu yil necha soat o\'qiysiz?';

  @override
  String get challengeChaptersRead => 'Ovchi bo\'limi';

  @override
  String get challengeChaptersReadDesc => 'Bu yil nechta bobni tugatasiz?';

  @override
  String get challengeTypeTitle1 => 'Yillik o\'qish maqsadi';

  @override
  String get challengeTypeTitle2 => 'Janr Explorer';

  @override
  String get challengeTypeTitle3 => 'Yangi muallif kashfiyoti';

  @override
  String get challengeTypeTitle4 => 'O\'qish marafoni';

  @override
  String get challengeTypeTitle5 => 'Ovchi bo\'limi';

  @override
  String get challengeTypeDesc1 => 'hikoyalarni o\'qing';

  @override
  String get challengeTypeDesc2 => 'turli janrlarni kashf eting';

  @override
  String get challengeTypeDesc3 => 'yangi mualliflarni kashf eting';

  @override
  String get challengeTypeDesc4 => 'o\'qish soatlari';

  @override
  String get challengeTypeDesc5 => 'boblarni tugatish';

  @override
  String get bookClubNotStarted => 'Hali boshlanmagan';

  @override
  String get bookClubDefaultName => 'Kitob klubi';

  @override
  String get bookClubWeek1 => '1-hafta';

  @override
  String get challengeDefault => 'qiyinchilik';

  @override
  String get challengeDefaultDesc => '';

  @override
  String get typing => 'Yozilmoqda...';

  @override
  String get startChatConversation =>
      'Suhbatni boshlash uchun birinchi xabarni yuboring.';

  @override
  String get chatBubblePost => 'Post';

  @override
  String get chatBubblePostNotFound => 'Post topilmadi';

  @override
  String get chatBubbleAnonymous => 'Anonim';

  @override
  String get chatBubbleStory => 'Hikoya';

  @override
  String get chatBubbleRead => 'O\'qing';

  @override
  String get errorLoadingContent => 'Kontentni yuklashda xatolik yuz berdi.';

  @override
  String get newLikeTitle => 'Yangi Like!';

  @override
  String chapterWithNumber(int number) {
    return '$number bob';
  }

  @override
  String get nextChapter => 'KEYINGI BOB';

  @override
  String get prevChapter => 'O‘NGI BOB';

  @override
  String get shareSelectedText => 'Tanlangan matnni ulashish';

  @override
  String get selectTextFirst => 'Avval matnni tanlang';

  @override
  String get shareAsDiscussionDescription =>
      'Muhokamalarda post sifatida baham ko\'ring';

  @override
  String get shareStoryToFriendDescription =>
      'Hikoyani xabar sifatida yuboring';

  @override
  String get selectTextToShare => 'Ulashish uchun matnni tanlang';

  @override
  String get autoArrange => 'Avtomatik tartibga solish';

  @override
  String get factionPowerInfluence => 'Quvvat va ta\'sir qiymatlari';

  @override
  String get factionPower => 'Quvvat';

  @override
  String get factionInfluence => 'Ta\'sir qilish';

  @override
  String get factionLeader => 'Fraksiya rahbari';

  @override
  String get factionLeaderRole => 'Rahbar';

  @override
  String get factionNoLeaderSelected => 'Rahbar tanlanmagan';

  @override
  String get factionNoLeader => 'Rahbar yo\'q';

  @override
  String get factionNoMembers => 'Bu fraksiyada hali hech kim yo‘q.';

  @override
  String factionPowerPercent(String value) {
    return 'Fraksiya kuchi: $value%';
  }

  @override
  String factionInfluencePercent(String value) {
    return 'Ta\'siri: $value%';
  }

  @override
  String factionLeaderName(String name) {
    return 'Rahbar: $name';
  }

  @override
  String get factionPowerLabel => 'Quvvat';

  @override
  String get factionInfluenceLabel => 'Ta\'sir qilish';

  @override
  String get timelineDateLabel => 'Sana / vaqt';

  @override
  String get mapLoadError => 'Xaritani yuklab bo‘lmadi (CORS / Network)';

  @override
  String get mapCartographyPanel => 'KARTOGRAFIYA PANELI';

  @override
  String get mapAllLocations => 'Barcha Joylar';

  @override
  String get mapNoLocationsFound => 'Hech qanday joy topilmadi.';

  @override
  String get mapPinLocationType => 'Joylashuv turi';

  @override
  String get mapPinDefault => 'Standart nuqta';

  @override
  String get mapPinCastle => 'Qal\'a / qal\'a';

  @override
  String get mapPinCity => 'Shahar / aholi punkti';

  @override
  String get mapPinForest => 'O\'rmon / mintaqa';

  @override
  String get mapPinDungeon => 'Zindon / yerto\'la';

  @override
  String get mapPinTemple => 'Ma\'bad / Muqaddas hudud';

  @override
  String get relationTreeView => 'Oila daraxti';

  @override
  String get relationNetworkView => 'Aloqa tarmog\'i';

  @override
  String generationLevel(int level) {
    return 'Avlod $level';
  }

  @override
  String get spouse => 'Turmush o\'rtog\'i';

  @override
  String get siblings => 'Birodarlar';

  @override
  String get descendants => 'Avlodlar';

  @override
  String get ancestors => 'Ajdodlar';

  @override
  String get familyTreeTab => 'Oila daraxti';

  @override
  String get moreFamilyTrees => 'Batafsil';

  @override
  String get createFamilyTree => 'Oila daraxtini yarating';

  @override
  String get familyTreeName => 'Familiya nomi';

  @override
  String get familyTreeNameHint => 'masalan Krouli oilasi';

  @override
  String get addFamilyMember => 'A\'zo qo\'shish';

  @override
  String get editFamilyMember => 'A\'zoni tahrirlash';

  @override
  String get memberName => 'Ism';

  @override
  String get memberNameHint => 'Shaxsning ismini kiriting';

  @override
  String get relatedTo => 'bilan bog\'liq';

  @override
  String get relationLabelTitle => 'Aloqa';

  @override
  String get relationLabelHint =>
      'masalan O\'g\'lim, qizim, turmush o\'rtog\'im, nevaram...';

  @override
  String get familyFounder => 'Oila asoschisi';

  @override
  String get noFamilyTreesYet => 'Hali oila daraxtlari yaratilmagan.';

  @override
  String get noMembersYet =>
      'Bu daraxtda hali aʼzolar yoʻq.\nTa\'sischini qo\'shish bilan boshlang.';

  @override
  String get deleteFamilyTree => 'Oila daraxtini o\'chirish';

  @override
  String get deleteMember => 'A\'zoni o\'chirish';

  @override
  String get familyTreeDeleteConfirm =>
      'Haqiqatan ham bu oila daraxti va uning barcha aʼzolarini oʻchirib tashlamoqchimisiz?';

  @override
  String get memberDeleteConfirm =>
      'Haqiqatan ham bu aʼzoni oʻchirib tashlamoqchimisiz?';

  @override
  String get familyTreeCreated => 'Oila daraxti yaratildi.';

  @override
  String get selectNone => 'Yo\'q (ildiz ajdodi)';

  @override
  String get founderLabel => 'asoschisi';

  @override
  String get swipeUpDiscover => 'Kashf qilish uchun tepaga suring';

  @override
  String get postSaved => 'Post saqlandi!';

  @override
  String get postUnsaved => 'Post saqlanganlardan olib tashlandi.';

  @override
  String dailySwipesRemaining(int count) {
    return 'Har kuni chapga surish: $count';
  }

  @override
  String get matchEveryone => 'Hamma';

  @override
  String sharedInterestWithEmoji(String genre, String emoji) {
    return 'Umumiy qiziqish: $genre $genre';
  }

  @override
  String get sharedFictionTaste => 'Birgalikda fantastika lazzati ✍️';

  @override
  String get authorCompatibility => 'Muallifga muvofiqligi ✨';

  @override
  String get itsAMatch => 'BU O\'YIN! 🎉';

  @override
  String get icebreakerPrompt =>
      'Muzqaymoq: Ulardan so\'rang:\n— Yozayotganda sizni ko‘proq nima ilhomlantiradi? ✍️';

  @override
  String get addBook => 'Kitob qo\'shish';

  @override
  String get matchProfilePreviewReason => 'Profilni oldindan koʻrish ✨';

  @override
  String get profileDefaultName => 'Ism';

  @override
  String get genrePsychology => 'Psixologiya';

  @override
  String get genrePersonalGrowth => 'Shaxsiy o\'sish';

  @override
  String get focusModeTitle => 'Fokus rejimi (Pomodoro)';

  @override
  String get focusModeTooltip => 'Fokus rejimi (Pomodoro)';

  @override
  String get focusModeDescription =>
      'O\'qish vaqtingizni belgilang va diqqatni jamlang. Vaqt tugashi bilan siz 25 XP olasiz!';

  @override
  String get focusModeComplete =>
      'Fokus rejimini muvaffaqiyatli yakunladingiz! Siz 25 XP ishladingiz.';

  @override
  String get focusModeCongrats => 'Tabriklaymiz!';

  @override
  String get focusModeClose => 'Yopish';

  @override
  String get focusModePause => 'Pauza';

  @override
  String get focusModeResume => 'Davom etish';

  @override
  String get focusModeStop => 'To\'xtang';

  @override
  String get focusModeTestLabel => '10 soniya (sinov rejimi)';

  @override
  String focusModeMinutes(int minutes) {
    return '$minutes Min';
  }

  @override
  String get messagesTab => 'Xabarlar';

  @override
  String get newDiscussion => 'YANGI MUHOKAZA';

  @override
  String get filters => 'FILTRLAR';

  @override
  String get allPosts => 'Barcha xabarlar';

  @override
  String get popularTopics => 'Mashhur mavzular';

  @override
  String get myPosts => 'Mening xabarlarim';

  @override
  String get communityFeed => 'Hamjamiyat tasmasi';

  @override
  String get searchDiscussionsHint => 'Muhokamalarni qidirish...';

  @override
  String get popupAnnouncements => 'Qalqib chiquvchi e\'lonlar';

  @override
  String get popupAnnouncementsDesc =>
      'Ilova va veb ishga tushirilganda foydalanuvchilarga ko\'rsatiladigan maxsus e\'lon qalqib chiquvchi oynalarini boshqaring.';

  @override
  String get newPopupAnnouncement => 'Yangi qalqib chiquvchi e\'lon';

  @override
  String get editPopupAnnouncement => 'E\'lonni tahrirlash';

  @override
  String get popupTitle => 'E\'lon sarlavhasi';

  @override
  String get popupMessage => 'E\'lon xabari';

  @override
  String get popupImageUrl => 'Banner tasvirining URL manzili (ixtiyoriy)';

  @override
  String get popupButtonText => 'Matn tugmasi';

  @override
  String get popupActionUrl => 'Harakat havolasi (URL - ixtiyoriy)';

  @override
  String get popupActiveDays => 'Ko\'rish davomiyligi';

  @override
  String get popupPlatform => 'Maqsadli platforma';

  @override
  String get popupAllPlatforms => 'Barcha platformalar';

  @override
  String get popupOnlyMobile => 'Faqat mobil';

  @override
  String get popupOnlyWeb => 'Faqat veb';

  @override
  String get popupPublishNow => 'Hozir nashr qilish';

  @override
  String get popupAutoTranslateAll => 'Barcha tillarga tarjima qiling';

  @override
  String get popupAutoTranslateSuccess =>
      '✨ 13 tilga muvaffaqiyatli avtomatik tarjima qilindi! Ko\'rib chiqish uchun yorliqlarni tekshiring.';

  @override
  String get popupPreview => 'Ko‘rib chiqish';

  @override
  String get popupPreviewMode => 'Ko‘rib chiqish rejimi (Administrator testi)';

  @override
  String get popupStatistics => 'Statistika';

  @override
  String get popupViews => 'Koʻrishlar';

  @override
  String get popupClicks => 'Bosishlar';

  @override
  String get popupCtr => 'Bosish tezligi (CTR)';

  @override
  String get popupRemainingDays => 'Qolgan muddat';

  @override
  String get popupUnlimited => 'Cheksiz / Cheksiz';

  @override
  String get popupResetStats => 'Statistikani tiklash';

  @override
  String get popupDeleteConfirm =>
      'Haqiqatan ham bu eʼlonni oʻchirib tashlamoqchimisiz?';

  @override
  String get popupResetStatsConfirm =>
      'Haqiqatan ham statistik hisoblagichlarni qayta tiklamoqchimisiz?';

  @override
  String get popupNoAnnouncements =>
      'Hali hech qanday qalqib chiquvchi e\'lon qo\'shilmagan.';

  @override
  String get popupInspectNow => 'Hozir tekshiring';

  @override
  String get subscriptionMobileOnlyNotice =>
      'Muallifga obuna bo\'lish va premium kontentga kirish uchun Codex mobil ilovasidan foydalaning.';

  @override
  String get subscriptionRequiredNotice =>
      'Obuna arizasi tasdiqlanmagan yoki faol emas.';

  @override
  String get directMessages => 'To\'g\'ridan-to\'g\'ri xabarlar';

  @override
  String get selectChatToStart =>
      'Suhbatni boshlash uchun ro\'yxatdan suhbatni tanlang.';

  @override
  String get searchChats => 'Chat yoki foydalanuvchilarni qidirish...';

  @override
  String get typeYourMessage => 'Xabar yozing...';

  @override
  String get onlineNow => 'Onlayn';

  @override
  String get adminPortal => 'Codex administrator portali';

  @override
  String get adminPortalSubtitle =>
      'To\'liq tizim, kontent va foydalanuvchilarni boshqarish markazi';

  @override
  String get creativeCommons => '';

  @override
  String get hikayeyiSil => 'Hikoyani o\'chirish';

  @override
  String get kullanicilarinCihazDilineGore =>
      'U foydalanuvchilarning qurilma tiliga ko\'ra emoji gullari bildirishnomalarini yuboradi.';

  @override
  String get profilBasariylaTamamlandi => 'Profil muvaffaqiyatli yakunlandi!';

  @override
  String get yetkisizErisim => '⛔ RUXSATSIZ KIRISH';

  @override
  String get yeniHikayeBaslat => 'Yangi hikoyani boshlang';

  @override
  String get profilinizinUstKismindaGorunecek =>
      'Profilingizning yuqori qismida paydo bo\'ladigan katta rasm. Tavsiya etilgan: 1500x500px';

  @override
  String get countKullaniciyaBildirimGonderildi =>
      '✅ Foydalanuvchilarni hisoblash uchun bildirishnoma yuborildi!';

  @override
  String get buHikayeYetiskinIcerik =>
      'Bu hikoya kattalar uchun kontentni o\'z ichiga oladi.';

  @override
  String get gider => 'XARAJAT';

  @override
  String get dugumKaydedildi => 'Tugun saqlanadi.';

  @override
  String get str1Bolum => '1 qism';

  @override
  String get yeniBolumYaz => 'Yangi bo\'lim yozing';

  @override
  String get hikayeYayinlansinMi => 'Hikoya nashr qilinsinmi?';

  @override
  String get kanalBulunamadi => 'Kanal topilmadi.';

  @override
  String get str7Gun1Hafta => '7 kun (1 hafta)';

  @override
  String get hataNexterror => 'Xato: keyingi.error';

  @override
  String get paraKazanmaSatinAlma => 'Pul topish, sotib olish va mas\'uliyat';

  @override
  String get istatistiklerSifirlandi => 'Statistikalar qayta tiklandi.';

  @override
  String get henuzYorumYoknilkYorumu =>
      'Hozircha sharhlar yo\'q.\\nBirinchi bo\'ling!';

  @override
  String get ellerSerbestAkilliKaydirma => 'Qo\'llarsiz Smart Scrolling';

  @override
  String get bolumBasligiYazin => 'Bo\'lim sarlavhasini yozing...';

  @override
  String get hikayeyiSil1 => 'HIKOYANI OʻCHIRISH';

  @override
  String get bosBolumEkle => 'Bo\'sh bo\'lim qo\'shing';

  @override
  String get kendiHikayenizeHediyeGonderemezsiniz =>
      'Siz o\'zingizning hikoyangizga sovg\'a yubora olmaysiz!';

  @override
  String get ortalamaOkumaSuresi => 'O\'RTA O\'QISH VAQTI';

  @override
  String get kapakFotografiGuncellendi => 'Muqova rasmi yangilandi!';

  @override
  String get buHikayeIcinHediye =>
      'Sovg\'a yuborish funksiyasi bu hikoya uchun faol emas.';

  @override
  String get henuzTartismaBulunmuyor => 'Hozircha muhokamalar yo‘q.';

  @override
  String get girisYapmalisiniz => 'Siz tizimga kirishingiz kerak.';

  @override
  String get sihirbazMaceraniziHazirladi =>
      'Sehrgar sizning sarguzashtingizni tayyorladi!';

  @override
  String get magazaUrunIdSku => 'Doʻkon mahsulot identifikatori (SKU)';

  @override
  String get tumKullanicilaraBildirimGonder =>
      'BARCHA FOYDALANUVCHILARGA XABARATNI YUBORING';

  @override
  String get bolumleriYonet => 'Bo\'limlarni boshqarish';

  @override
  String get girisYapmanizGerekiyor => 'Siz tizimga kirishingiz kerak';

  @override
  String get dugumEkledikcenyolHaritasiOtomatik =>
      'Tugunlarni qo\'shsangiz, yo\'l xaritasi avtomatik ravishda yaratiladi.';

  @override
  String get islemYapiliyor => 'Bitim amalga oshirilmoqda...';

  @override
  String get ulkeDagilimi => '🌍 MAMLAKATLAR BO\'YICHA TARQOTISHI';

  @override
  String get tarihformatdatedata => 'DATE: _formatDate(ma\'lumotlar[';

  @override
  String get metinKopyalandi => 'Matn nusxalandi';

  @override
  String get secenekI1Orn => 'Variant i + 1 (Masalan: Chapga siljitish)';

  @override
  String get profilFotografi => 'Profil fotosurati';

  @override
  String get sonGuncellenen => 'Oxirgi yangilangan';

  @override
  String get sesDosyasiBasariylaYuklendi =>
      'Audio fayl muvaffaqiyatli yuklandi.';

  @override
  String get buyut => 'kattalashtirish';

  @override
  String get hikayeBasariylaSilindi => 'Hikoya muvaffaqiyatli o\'chirildi.';

  @override
  String get henuzKullaniciDilVerisi =>
      'Hozircha foydalanuvchi tili haqida maʼlumot yoʻq.';

  @override
  String get codexYoneticiKonsolu => 'Codex administrator konsoli';

  @override
  String get str30Gun1Ay => '30 kun (1 oy)';

  @override
  String get sesEsleme => 'Ovozni moslashtirish';

  @override
  String get pleaseSelectAChannel => 'Iltimos, kanal rasmini tanlang';

  @override
  String get coinMiktari => 'TANGA MUMKINTI';

  @override
  String get siralamayiGuncelle => 'Reytingni yangilash';

  @override
  String get str2026CodexTumHaklari =>
      '© 2026 Kodeks. Barcha huquqlar himoyalangan.';

  @override
  String get oyunuzBasariylaKaydedildiHikayenin =>
      'Sizning ovozingiz muvaffaqiyatli qayd etildi! Hikoyaning taqdiri hal qilinmoqda.';

  @override
  String get gelir => 'Daromad';

  @override
  String get birMesajYazinGondermek =>
      'Xabar yozing... (Yuborish uchun Enter, yangi qator uchun Shift+Enter)';

  @override
  String get hesapGuvenligiVeKullanici =>
      'Hisobingiz xavfsizligi va foydalanuvchi sozlamalarini boshqaring.';

  @override
  String get profilFotografiGuncellendi => 'Profil rasmi yangilandi!';

  @override
  String get profiliGor => 'Profilga qarang';

  @override
  String get gelismisOzellikler => 'MUVOFIQ XUSUSIYATLAR';

  @override
  String get sekmeBulunamadi => 'Tab topilmadi';

  @override
  String get appleGirisHatasiE => 'Apple login xatosi: e';

  @override
  String get profiliGoruntule => 'Profilni ko‘rish';

  @override
  String get detayIcinTikla => 'Tafsilotlar uchun bosing';

  @override
  String get yapayZekaOzellikleriniTum =>
      'AI xususiyatlarini barcha foydalanuvchilar uchun yoqing/o‘chiring.';

  @override
  String get str1BuradanBasla => '1. BU YERDAN BOSHLASH';

  @override
  String get hesabinizdanCikisYapmakIstediginize =>
      'Haqiqatan ham hisobingizdan chiqmoqchimisiz?';

  @override
  String get ornekAlintiEkle => '🎲 Namuna taklifini qo\'shing';

  @override
  String get str3Gun => '3 kun';

  @override
  String get hikayeDallanmaHaritasi => 'Hikoya tarmoqlari xaritasi';

  @override
  String get enCokOkunan10 => 'Eng koʻp oʻqilgan 10 ta hikoya';

  @override
  String get yazarVeyaKullaniciAra =>
      'Muallif yoki foydalanuvchini qidiring...';

  @override
  String get buyuMaceraOkulVe => 'Sehr, sarguzasht, maktab va immersiv olamlar';

  @override
  String get ornCodex32Buyuk => 'Masalan: Codex 3.2 asosiy yangilanishi!';

  @override
  String get yeniBolumOlusturVe => 'Yangi bo\'lim yarating va o\'rnating';

  @override
  String get otomatikTaslakOlusturur =>
      'Avtomatik ravishda qoralamalarni yaratadi';

  @override
  String get yorumunuzuYazin => 'Fikringizni yozib qoldiring...';

  @override
  String get lutfenBirHikayeSecin => 'Iltimos, hikoya tanlang.';

  @override
  String get ucretliHikayeOlarakYayinlayin =>
      'Pulli hikoya sifatida nashr qilish';

  @override
  String get degistir => 'O\'zgartirish';

  @override
  String get languagesselectedlanguageDilindekiCountKullaniciya =>
      '✅ Xabarnoma [selectedLanguage] tillarida foydalanuvchilarni hisoblash uchun yuborildi!';

  @override
  String get oynatilacakDosyaBulunamadi => 'Oʻynaladigan fayl topilmadi';

  @override
  String get yoneticiPaneliniAc => 'Administrator panelini oching';

  @override
  String get siralama => 'Aranjirovka';

  @override
  String get henuzMesajinizYok => 'Sizda hali hech qanday xabar yo\'q';

  @override
  String get str10801620Onerilir => '1080×1620 tavsiya etiladi';

  @override
  String get okumaHizi => 'O\'qish tezligi';

  @override
  String get lutfenEnAzBir =>
      'Sarlavha va eʼlon matnini kamida bitta tilda toʻldiring.';

  @override
  String get yonlendirmeLinkiUrlTum =>
      'Yoʻnaltiruvchi havola (URL – barcha tillar uchun umumiy)';

  @override
  String get str14Gun2Hafta => '14 kun (2 hafta)';

  @override
  String get str10Bolum => '10 epizod';

  @override
  String get henuzCinsiyetVerisiBulunmuyor =>
      'Hozircha jinsga oid ma\'lumotlar yo\'q.';

  @override
  String get platformKurallariKullanimKosullari =>
      'Platforma qoidalari, foydalanish shartlari va maxfiylik siyosati.';

  @override
  String get hikayelerinizdeVeYorumlarinizdaGorunecek =>
      'Hikoyalaringiz va sharhlaringizda paydo bo\'ladigan dumaloq avatar.';

  @override
  String get sehirDagilimi => '🏙️ SHAHAR BO\'YICHA TARQOMATI';

  @override
  String get tumKullanicilaraBildirimGonderir =>
      'Barcha foydalanuvchilarga bildirishnoma yuboradi.';

  @override
  String get tumHayaletVerileriSiler =>
      'Barcha arvoh ma\'lumotlarini o\'chiradi va hisoblagichlarni haqiqiy ma\'lumotlarga sinxronlashtiradi.';

  @override
  String get altin => 'Oltin';

  @override
  String get enCokBegenilen => 'Eng Yoqqan';

  @override
  String get magazaUrunId => 'MAHSULOT identifikatori';

  @override
  String get enFazla2Secenek => 'Maksimal 2 ta variant';

  @override
  String get kisaBirAltNot =>
      'Siz qisqacha izoh yoki kontekst qo\'shishingiz mumkin.';

  @override
  String get kapakResmiSec => 'Muqova tasvirini tanlang';

  @override
  String get kullanicilaraGosterilecekDuyuruMetni =>
      'Foydalanuvchilarga ko\'rsatiladigan e\'lon matni...';

  @override
  String get buBolumuSilmekIstediginize =>
      'Haqiqatan ham bu boʻlimni oʻchirib tashlamoqchimisiz? Bu amalni ortga qaytarib bo‘lmaydi.';

  @override
  String get nasilYapilir => 'Qanday qilib?';

  @override
  String get dileOzelBildirim => 'TIL BO\'YICHA XUSUSIY ESLASH';

  @override
  String get fotografYuklenemediE => 'Surat yuklanmadi: e';

  @override
  String get yeniBolumOlusturulduVe =>
      'Yangi bo\'lim yaratildi va bog\'landi: placeholderTitle';

  @override
  String get kanalaHenuzMesajGonderilmemis =>
      'Kanalga hali hech qanday xabar yuborilmagan.';

  @override
  String get ozelBirArkaPlan =>
      'Maxsus fon rasmini yuklang yoki rang gradientlarini sozlang.';

  @override
  String get yeniDuyuru => 'YANGI E\'lon';

  @override
  String get str90Gun3Ay => '90 kun (3 oy)';

  @override
  String get duyuruSilindi => 'E\'lon o\'chirildi.';

  @override
  String get hataSnapshoterror => 'Xato: snapshot.error';

  @override
  String get yorumGonderilemedi => 'Fikrni yuborib bo‘lmadi.';

  @override
  String get duyuruyuSil => 'E\'lonni o\'chirish';

  @override
  String get buHikayeyeIlkYorumu => 'Ushbu hikoyani birinchi bo\'lib izohlang!';

  @override
  String get ilkBolumuYaz => 'Birinchi bobni yozing';

  @override
  String get gelismisDuzenleyici => 'Murakkab muharrir';

  @override
  String get bildirimIcerigi => 'Bildirishnomalar tarkibi';

  @override
  String get bolumBasligi => 'Bo\'lim nomi...';

  @override
  String get buHikayeninTelifHaklari =>
      'Ushbu hikoyaning mualliflik huquqi menga tegishli.';

  @override
  String get coinMiktari1 => 'Tangalar miqdori';

  @override
  String get sesEslemeleriKaydedildi => 'Ovozli moslik qayd etildi!';

  @override
  String get str3YazarNotuAciklama =>
      '3. Muallifning eslatmasi / tavsifi (ixtiyoriy)';

  @override
  String get kirpBaslangic => 'Trim Start';

  @override
  String get eserlerinizdenKazancEldeEdin =>
      'Asarlaringizdan pul ishlang, muallif maqomini oshiring va tadbirlarda ishtirok eting.';

  @override
  String get enCokOkunan => 'Eng ko\'p o\'qilgan';

  @override
  String get cokDilliPopupDuyuru =>
      '✅ Ko\'p tilli qalqib chiquvchi e\'lon muvaffaqiyatli chop etildi!';

  @override
  String get sesliOkumaTts => 'Ovozli o\'qish (TTS)';

  @override
  String get fiyatCurrencysym => 'PRICE (currencySym)';

  @override
  String get onizleTest => 'Ko‘rib chiqish (sinov)';

  @override
  String get ceviriHatasiE => 'Tarjima xatosi: e';

  @override
  String get hataE => 'Xato: e';

  @override
  String get sesDosyasiSecilirkenHata => 'Audio faylni tanlashda xatolik: e';

  @override
  String get konumAlinamadiE => 'Joylashuv aniqlanmadi: e';

  @override
  String get kayitSirasiVerileriniOnarir =>
      'Ta\'mirlash ketma-ketlik ma\'lumotlarini saqlaydi.';

  @override
  String get tumKullanicilaraBasariylaIletildi =>
      '✅ Barcha foydalanuvchilarga muvaffaqiyatli yetkazib berildi.';

  @override
  String get anaSayfayaDon => 'Bosh sahifaga qaytish';

  @override
  String get yeniSohbetBaslat => 'Yangi suhbatni boshlang';

  @override
  String get satis => 'SOTISH';

  @override
  String get vazgec => 'Bekor qilish';

  @override
  String get okuyucularinDikkatiniCekecekVurucu =>
      'O\'quvchilarning e\'tiborini tortadigan keskin jumla yoki iqtibos yozing.';

  @override
  String get reklamsizDeneyimOzelBolumler =>
      'Reklamasiz tajriba, eksklyuziv epizodlar va boshqalar uchun yangilang.';

  @override
  String get koleksiyonAdi => 'To\'plam nomi...';

  @override
  String get yeniYorum => 'Yangi izoh';

  @override
  String get hikayenizOkuyucularaGorunurHale =>
      'Sizning hikoyangiz o\'quvchilarga ko\'rinadi. Davom etishni xohlaysizmi?';

  @override
  String get kucult => 'kamaytirish';

  @override
  String get sistemOnarildiResult => '✅ Tizim ta\'mirlandi: natija[';

  @override
  String get topluSistemMesaji => 'Ommaviy tizim xabari';

  @override
  String get str365Gun1Yil => '365 kun (1 yil)';

  @override
  String get burasiHenuzBaglanmadi => 'Bu joy hali ulanmagan!';

  @override
  String get dileOzelTopluBildirim => 'Tilga oid ommaviy bildirishnoma';

  @override
  String get mesajIcerigi => 'Xabar mazmuni';

  @override
  String get ustaSeslendirmenlerdenDinleyebileceginizBolumler =>
      'Usta ovozli aktyorlardan tinglashingiz mumkin bo\'lgan epizodlar';

  @override
  String get ayarlarYakindaEklenecek => 'Tez orada sozlamalar qo\'shiladi';

  @override
  String get simdiYukselt => 'HOZIR YANGILASH';

  @override
  String get yorumBegenisi => 'Izoh Yoqdi';

  @override
  String get oynatmaHatasiE => 'Ijro etish xatosi: e';

  @override
  String get gorselAfisUrlIstege =>
      'Rasm/banner URL manzili (ixtiyoriy - Umumiy)';

  @override
  String get hemenBaslayalim => 'Keling, hozir boshlaymiz!';

  @override
  String get gecersizGorselUrl => '⚠️ Rasm URL manzili noto‘g‘ri';

  @override
  String get ileri => 'Oldinga';

  @override
  String get gumus => 'Kumush';

  @override
  String get yazarlar => 'Mualliflar';

  @override
  String get siteyeDon => 'Saytga qaytish';

  @override
  String get destekYaniti => 'Qo\'llab-quvvatlash javobi';

  @override
  String get kesifAkisindaAlintiPaylasin =>
      'Iqtiboslarni kashfiyot tasmasida baham ko\'ring';

  @override
  String get str1HikayeBaglantisiIstege => '1. Hikoya havolasi (ixtiyoriy)';

  @override
  String get usernameStreakGunSeri => '@username • 🔥 kunlik seriyali • ⭐ xp';

  @override
  String get aylikOtomatikYenilenir => 'Har oy avtomatik ravishda yangilanadi';

  @override
  String get ornIncele => 'Masalan: ko\'rib chiqish';

  @override
  String get yetiskinIcerik18 => 'Kattalar uchun kontent (18+)';

  @override
  String get yorumunuzGonderildi => 'Fikringiz yuborildi!';

  @override
  String get baskaBirHikayedenIlham => 'Boshqa hikoyadan ilhomlangan';

  @override
  String get baslikVeIcerikBos =>
      'Sarlavha va tarkib bo\'sh bo\'lishi mumkin emas!';

  @override
  String get lutfenOnceBirDilde =>
      'Iltimos, avval bir tilda sarlavha va xabarni yozing, keyin avtomatik tarjima qiling.';

  @override
  String get herkeseGonder => 'HAMMAGA YUBORING';

  @override
  String get kapakFotografi => 'Muqova fotosurati';

  @override
  String get cikar => 'QIZIQAT';

  @override
  String get henuzYasVerisiBulunmuyor =>
      'Hozircha yosh haqida ma\'lumot yo\'q.';

  @override
  String get baslikKlanguagenamesselectedlangtabSelectedlangtabtouppercase =>
      'Sarlavha (kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';

  @override
  String get lutfenBirAlintiVeya =>
      'Iltimos, iqtibos yoki tizer matnini kiriting.';

  @override
  String get mesajiniz => 'Sizning xabaringiz...';

  @override
  String get hataOlustuE => 'Xato yuz berdi: e';

  @override
  String get bildirimlerGonderiliyor => '🚀 Bildirishnomalar yuborilmoqda...';

  @override
  String get yalnizcaCodex => 'Faqat kodeks';

  @override
  String get toplulugunEnCokOkudugu =>
      'Jamiyat eng ko\'p o\'qiydigan va gapiradigan hikoyalar';

  @override
  String get ortakliktanCikar => 'Hamkorlikdan chiqish';

  @override
  String get bolumKaydedildi => 'Epizod yozib olingan';

  @override
  String get sistemYonetimiModerasyonFinans =>
      'Tizim boshqaruvi, moderatsiya, moliya va ko\'rgazma vositalariga kirish.';

  @override
  String get alintilandi => 'Iqtibos';

  @override
  String get dahaFazlaGor => 'Batafsil';

  @override
  String get sihirbazlaBaslaGiris2 =>
      'Sehrgar bilan boshlang (kirish + 2 ta yakun)';

  @override
  String get str1Gun => '1 kun';

  @override
  String get gorselGonder => 'Rasm yuborish';

  @override
  String get bekleyenAbonelikBasvurusuYok =>
      'OBUNA BO\'YICHA KO\'TMAGAN ILOVALAR YO\'Q.';

  @override
  String get sesliHikayelerAnlatilar => '🎙️ Audio hikoyalar va hikoyalar';

  @override
  String get bolumSilindi => 'Bo\'lim o\'chirildi';

  @override
  String get ornHarikaHaber => 'Masalan: Ajoyib yangilik! 🌸';

  @override
  String get hikayeniziDetaylandirinVeDunyayla =>
      'Hikoyangizni batafsil bayon qiling va uni dunyo bilan baham ko\'ring';

  @override
  String get hikayeleriniKesfetYazVe =>
      'Hikoyalaringizni kashf qiling, yozing va baham ko\'ring.';

  @override
  String get hikayeyiGoruntule => 'Hikoyani ko\'rish';

  @override
  String get bildirimBasligi => 'Bildirishnoma sarlavhasi';

  @override
  String get ornYeniBolumYayinlandi =>
      'Masalan: Yangi qism chiqdi, hozir o\'qing! 📖✨';

  @override
  String get toplulugunYeniParlayanYazarlari =>
      'Jamiyatning yangi yorqin yozuvchilari';

  @override
  String get silinecek => 'Oʻchirib tashlanadi';

  @override
  String get buPaneleErismekIcin =>
      'Ushbu panelga kirish uchun tizimga kirishingiz kerak.';

  @override
  String get str2AlintiTeaserMetni => '2. Iqtibos va Tizer matni';

  @override
  String get henuzAktifOkurVerisi => 'Hali faol oʻquvchi maʼlumotlari yoʻq.';

  @override
  String get tirnakIcineAl => '❝ Uni qo\'shtirnoq ichiga oling';

  @override
  String get ornBolum4 => 'Masalan: 4-bob';

  @override
  String get cokDilliDuyuruGuncellendi => '✅ Ko\'p tilli e\'lon yangilandi!';

  @override
  String get countKullaniciGuncellendiRepaired =>
      '✅ Foydalanuvchilar soni yangilangan, yoʻqolgan profili tuzatilgan!';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyen =>
      'Yuqori ballga ega yashirin marvaridlar kashf etilishini kutmoqda';

  @override
  String get fiyat => 'NARX (\\)';

  @override
  String get kirpBitisSil => 'Tugatish (oʻchirish)';

  @override
  String get kapsamliSistemOnarimi => 'Kompleks tizimni ta\'mirlash';

  @override
  String get romanVeyaOykuKurgusu => 'Roman yoki qisqa hikoya yarating';

  @override
  String get str4GorselDegradeTasarimi => '4. Vizual va gradient dizayn';

  @override
  String get henuzBolumEklenmemis => 'Hali hech qanday bo\'lim qo\'shilmagan.';

  @override
  String get lutfenBirAlintiVeya1 => 'Iltimos, iqtibos yoki izoh yozing.';

  @override
  String get teaserPaylas => 'Tizerni ulashing';

  @override
  String get monetizationAndResponsibilities =>
      'Pul topish, sotib olish va mas\'uliyat';

  @override
  String get voiceMappingsSaved => 'Ovozli moslik qayd etildi!';

  @override
  String get storyLinkOptional => '1. Hikoya havolasi (ixtiyoriy)';

  @override
  String get quoteTeaserTextTitle => '2. Iqtibos va Tizer matni';

  @override
  String get writeCatchySentenceOrQuote =>
      'O\'quvchilarning e\'tiborini tortadigan keskin jumla yoki iqtibos yozing.';

  @override
  String get authorNoteOptional =>
      '3. Muallifning eslatmasi / tavsifi (ixtiyoriy)';

  @override
  String get addShortNoteOrContext =>
      'Siz qisqacha izoh yoki kontekst qo\'shishingiz mumkin.';

  @override
  String get imageAndGradientDesign => '4. Vizual va gradient dizayn';

  @override
  String get uploadCustomBackgroundOrGradients =>
      'Maxsus fon rasmini yuklang yoki rang gradientlarini sozlang.';

  @override
  String get copyrightBelongsToMe =>
      'Ushbu hikoyaning mualliflik huquqi menga tegishli.';

  @override
  String get matureContent18 => 'Kattalar uchun kontent (18+)';

  @override
  String get storyContainsMatureContent =>
      'Bu hikoya kattalar uchun kontentni o\'z ichiga oladi.';

  @override
  String get exclusiveSeriesOnlyOnCodex =>
      'Siz faqat Codex-da o\'qishingiz mumkin bo\'lgan eksklyuziv seriyalar';

  @override
  String get mostReadAndDiscussedStories =>
      'Jamiyat eng ko\'p o\'qiydigan va gapiradigan hikoyalar';

  @override
  String get top10ReadStories => 'Eng koʻp oʻqilgan 10 ta hikoya';

  @override
  String get audioStoriesAndNarrations => '🎙️ Audio hikoyalar va hikoyalar';

  @override
  String get episodesNarratedByMasters =>
      'Usta ovozli aktyorlardan tinglashingiz mumkin bo\'lgan epizodlar';

  @override
  String get magicAdventureSchoolUniverses =>
      'Sehr, sarguzasht, maktab va immersiv olamlar';

  @override
  String get newShiningAuthorsOfCommunity =>
      'Jamiyatning yangi yorqin yozuvchilari';

  @override
  String get hiddenGemsWaitingToBeDiscovered =>
      'Yuqori ballga ega yashirin marvaridlar kashf etilishini kutmoqda';

  @override
  String get manageAccountSecurityPreferences =>
      'Hisobingiz xavfsizligi va foydalanuvchi sozlamalarini boshqaring.';

  @override
  String get earnFromWorksAndJoinEvents =>
      'Asarlaringizdan pul ishlang, muallif maqomini oshiring va tadbirlarda ishtirok eting.';

  @override
  String get platformRulesTermsPrivacy =>
      'Platforma qoidalari, foydalanish shartlari va maxfiylik siyosati.';

  @override
  String get accessAdminToolsAndFinance =>
      'Tizim boshqaruvi, moderatsiya, moliya va ko\'rgazma vositalariga kirish.';

  @override
  String get startNewStory => 'Yangi hikoyani boshlang';

  @override
  String get createNovelOrStoryPlot => 'Roman yoki qisqa hikoya yarating';

  @override
  String get shareQuoteInExploreFeed =>
      'Iqtiboslarni kashfiyot tasmasida baham ko\'ring';

  @override
  String get supportReply => 'Qo\'llab-quvvatlash javobi';

  @override
  String get invalidImageUrlWarning => '⚠️ Rasm URL manzili noto‘g‘ri';

  @override
  String get incomeHeader => 'Daromad';

  @override
  String get expenseHeader => 'KEDI';

  @override
  String get salesHeader => 'SOTISH';

  @override
  String get bulkSystemMessage => 'Ommaviy tizim xabari';

  @override
  String get sendsNotificationToAllUsers =>
      'Barcha foydalanuvchilarga bildirishnoma yuboradi.';

  @override
  String get languageSpecificBulkNotification =>
      'Tilga oid ommaviy bildirishnoma';

  @override
  String get sendsDecoratedNotificationsByLang =>
      'U foydalanuvchilarning qurilma tiliga ko\'ra emoji gullari bildirishnomalarini yuboradi.';

  @override
  String get updateRankings => 'Reytingni yangilash';

  @override
  String get repairsRecordOrderData =>
      'Ta\'mirlash ketma-ketlik ma\'lumotlarini saqlaydi.';

  @override
  String get comprehensiveSystemRepair => 'Kompleks tizimni ta\'mirlash';

  @override
  String get deletesGhostDataAndSyncsCounters =>
      'Barcha arvoh ma\'lumotlarini o\'chiradi va hisoblagichlarni haqiqiy ma\'lumotlarga sinxronlashtiradi.';

  @override
  String get coverPhotoLabel => 'Muqova fotosurati';

  @override
  String get coverPhotoDesc =>
      'Profilingizning yuqori qismida paydo bo\'ladigan katta rasm. Tavsiya etilgan: 1500x500px';

  @override
  String get profilePhotoLabel => 'Profil fotosurati';

  @override
  String get profilePhotoDesc =>
      'Hikoyalaringiz va sharhlaringizda paydo bo\'ladigan dumaloq avatar.';

  @override
  String get silverTier => 'kumush';

  @override
  String get goldTier => 'oltin';

  @override
  String get payAction => 'TO\'LOV';

  @override
  String get deleteStoryPermanentlyDesc =>
      'Bu amalni ortga qaytarib bo‘lmaydi. Sizning hikoyangiz, uning boblari va qahramonlari butunlay o\'chirib tashlanadi.';

  @override
  String get sendAction => 'YUBORISH';

  @override
  String get quotedLabel => 'Iqtibos';

  @override
  String get likesLabel => 'kabi';

  @override
  String get commentLikesLabel => 'Izoh Yoqdi';

  @override
  String get newReplyLabel => 'Yangi javob';

  @override
  String get chaptersHeader => 'BO\'LIMLAR';

  @override
  String get appearanceHeader => 'KOʻRISH';

  @override
  String get libraryNav => 'kutubxona';

  @override
  String get evetOkumaEkraninda => 'Ha! O\'qish ekranida';

  @override
  String get epikDunyalar => 'Epik dunyolar';

  @override
  String get kaldiginYerdenDevamEt => 'To\'xtatgan joyingizdan davom eting';

  @override
  String get zamanBirYanilsamaydiBiz =>
      'Vaqt illyuziya edi; Biz o\'sha xayolda adashgan ikki jon edik.';

  @override
  String get fiyatlandirmaAyarlariniDuzenlemekIcin =>
      'Narxlar sozlamalarini o\'zgartirish uchun siz avval muallif portalidan haq to\'langan asl asarni nashr qilgan bo\'lishingiz kerak.';

  @override
  String get danAlmakGerekebilirVeya =>
      'Siz uni asosiy ekrandan olishingiz kerak bo\'lishi mumkin';

  @override
  String get sifremiUnuttum => 'Parolimni unutdingizmi?';

  @override
  String get kalbimeDanisirim => 'Men yuragim bilan maslahatlashaman';

  @override
  String get hikayeDunyasiBirHikayenin =>
      'Hikoya olami - bu hikoya olami haqida batafsil ma\'lumot berishga imkon beruvchi maxsus bo\'lim. Unda uchta yorliq mavjud:\\n\\n• Qahramonlar: hikoyadagi qahramonlarning profili, xususiyatlari va munosabatlari.\\n• Dunyo va lugʻat: hikoyaga xos atamalar, joylar va tushunchalar.\\n• Vaqt jadvali: hikoyadagi voqealarning xronologik tartibi.\\n\\nHikoya tafsilotlari sahifasida.';

  @override
  String get tartismaCodex => 'Munozara - Kodeks';

  @override
  String chaptercountBolum(Object chapterCount) {
    return '$chapterCount bob';
  }

  @override
  String yazarlikRozetHatasiE(Object e) {
    return 'Mualliflik nishoni xatosi: $e';
  }

  @override
  String hivecacheservicekeypublicprofilewidgetuserid(
      Object HiveCacheService, Object widget) {
    return '$HiveCacheService.keyPublicProfile$HiveCacheService.userId';
  }

  @override
  String get performansMetrikleri => 'FOYDALANISH METRIKALARI';

  @override
  String get hikayeDiliniSecin => 'Hikoya tilini tanlang';

  @override
  String get maceraVeKesif => 'Sarguzasht va kashfiyot';

  @override
  String get baglanmadi => 'Ulanmagan!';

  @override
  String get islemIptalEdildi => 'Tranzaksiya bekor qilindi.';

  @override
  String get googlePlayStoreGuvenli => 'Google Play do\'konida xavfsiz to\'lov';

  @override
  String totallangsKayitliKullanici(Object totalLangs) {
    return '$totalLangs Roʻyxatdan oʻtgan foydalanuvchi';
  }

  @override
  String get bitisZamaniBaslangictanIleri =>
      'Tugash vaqti boshidan oldin bo\'lishi kerak!';

  @override
  String get kuslar => 'qushlar';

  @override
  String get ispanya => 'Ispaniya';

  @override
  String get ctrOrani => 'CTR darajasi';

  @override
  String get premium => 'Premium\\';

  @override
  String get hizliGecildi => 'BU TEZ';

  @override
  String unlockWithCoincostCoins(Object coinCost) {
    return '$coinCost tangalar bilan qulfni oching';
  }

  @override
  String eklenenWidgetcurrenteffectslength(Object widget) {
    return 'Qo\'shilgan: $widget.currentEffects!.uzunlik';
  }

  @override
  String arkaPlanMesajIsleyici(Object e) {
    return 'Fondagi xabarni qayta ishlash xatosi: $e';
  }

  @override
  String get topluAlimIndirimiTum =>
      'Ommaviy xarid uchun chegirma (butun kitob)';

  @override
  String get aytugCan => 'Aytug Can';

  @override
  String get empatiVeSefkat => 'Empatiya va hamdardlik';

  @override
  String get yetersizBakiyeVeyaBir =>
      'Pul yetarli emas yoki xatolik yuz berdi.';

  @override
  String get buBolumuSadeceAbonelerinize =>
      'Ushbu bo\'limni faqat obunachilaringiz uchun qiling.';

  @override
  String get codexCoinPackage => 'Codex Coin to\'plami';

  @override
  String get muzikZatenCaliyor => 'Musiqa allaqachon o\'ynalmoqda.';

  @override
  String profilecheckwrapperDebugUidcurrentuseruid(Object currentUser) {
    return '🔍 ProfileCheckWrapper disk raskadrovka: uid=$currentUser?.uid';
  }

  @override
  String get satisRaporlari => 'Sotish hisobotlari';

  @override
  String get subscriptionpricecoins => 'obunaPriceCoins';

  @override
  String get goToProfileSettings =>
      'Turk, ingliz va boshqa qo‘llab-quvvatlanadigan tillar o‘rtasida almashish uchun Profil > Sozlamalar > Til-ga o‘ting.';

  @override
  String get hakkimizda => 'Biz haqimizda';

  @override
  String get kategori => 'Turkum';

  @override
  String get guvendigimInsanlaraSorarim => 'Men ishongan odamlardan so\'rayman';

  @override
  String get kalpCarpintisi => 'Yurak urishi';

  @override
  String get sistemTemaAyarlari => 'Tizim va mavzu sozlamalari';

  @override
  String scrollspeedtostringasfixed1xHiz(Object scrollSpeed) {
    return '$scrollSpeed.toStringAsFixed(1)x Tezlik';
  }

  @override
  String platformfeeCoins(
      Object plataformaFee, Object plateformeFee, Object platformFee) {
    return '-$platformFee tangalar';
  }

  @override
  String get butonuylaErisebilirsiniz =>
      'Unga tugma yordamida kirishingiz mumkin.';

  @override
  String get epostayiGelenKutunuzdaGoremiyorsaniz =>
      'Agar siz pochta qutingizda xatni ko\'rmasangiz, iltimos, **Spam** jildini tekshiring.';

  @override
  String diffindaysgOnce(Object diff) {
    return '$diff.inDaysg oldin';
  }

  @override
  String get savastaHangiSilahiSecersin =>
      'Jangda qaysi qurolni tanlagan bo\'lardingiz?';

  @override
  String get insanSesiniOnPlana => 'Inson ovozini oldinga olib chiqadi';

  @override
  String get ilkHikayeniziOlusturmakIcin =>
      'Birinchi hikoyangizni yaratish uchun';

  @override
  String get aylikAbonelik => 'oylik obuna';

  @override
  String get gonderiniYenidenPaylasti => '] postingizni qayta ulashdi.';

  @override
  String get elaraYilmaz => 'Elara Yilmaz';

  @override
  String populerAkisHatasiE(Object e) {
    return 'Mashhur oqim xatosi: $e';
  }

  @override
  String get istatistiklerPerformans => 'Statistika va ishlash';

  @override
  String get butonunuKullanin => 'Tugmasini ishlating.';

  @override
  String get morRuya => 'Binafsha tush';

  @override
  String get ruyalarindaNeGorursun => 'Tushingizda nimani ko\'rasiz?';

  @override
  String get liderBenYonetirim => 'Rahbar - men rahbarlik qilaman';

  @override
  String get studyoYankisi => 'Studio Echo';

  @override
  String get yazarinMelekYatirimcisiOl =>
      'Muallifning farishtasi investoriga aylaning';

  @override
  String get str45CodexCoinsCredited =>
      '45 Codex tangalari har oy avtomatik ravishda hisobingizga tushadi.';

  @override
  String get ustCubuktakiZilIkonundan =>
      'Siz bildirishnomalarga yuqori paneldagi qo\'ng\'iroq belgisidan kirishingiz mumkin. Siz yangi obunachilar, epizodni yoqtirishlar, sharhlar va o\'yinlar kabi voqealar haqida bildirishnoma olasiz.';

  @override
  String get formatindanBiriniSecerekBolumlerinizi =>
      'Formatlardan birini tanlab, boblaringizni yozishni boshlang. Siz matnni kengaytirilgan boy matn muharriri yordamida formatlashingiz mumkin.';

  @override
  String get baskalariniKorumayaCalisirim =>
      'Men boshqalarni himoya qilishga harakat qilaman';

  @override
  String get hikayeninBuKisminiHenuz =>
      'Siz hali hikoyaning bu qismini yozmagansiz...';

  @override
  String get digerBelirtilmemis => 'Boshqa / Aniqlanmagan';

  @override
  String get hikayeTamamlandiMi => 'Hikoya tugallanganmi?';

  @override
  String errorFetchingProfileE(Object e) {
    return 'Profilni olishda xatolik: $e';
  }

  @override
  String get profilAyarlarHesapYonetimi =>
      'Hisobingizni Profil > Sozlamalar > Hisobni boshqarish orqali butunlay o‘chirib tashlashingiz mumkin. Oʻchirish uchun parolni tekshirish talab qilinadi. Bu harakatni qaytarib boʻlmaydi va barcha hikoyalaringiz, sharhlaringiz va maʼlumotlaringiz butunlay oʻchirib tashlanadi.';

  @override
  String get abonelikBasarili => 'Obuna muvaffaqiyatli!';

  @override
  String get esi => 'xotini';

  @override
  String get sirlar => 'sirlari';

  @override
  String get enKaliteliGorunumIcin =>
      'Eng yaxshi sifatli ko\'rinish uchun biz 1:1 nisbatda (Kvadrat) va kamida 1080x1080 piksel o\'lchamdagi rasmni tanlashni tavsiya qilamiz.';

  @override
  String get rusca => '🇷🇺 Ruscha (Russkiy)';

  @override
  String get kisaAciklamaSinopsisBlurb => 'Qisqacha tavsif (Sinopsis / Blurb)';

  @override
  String get kalkisaSonOnSaniye =>
      'Uchishgacha o\'n soniya. Dunyo pastda bir oz ko\'k nuqta bo\'lguncha orqaga qaramadim. Biz tirik qolgan oxirgi odamlar edik.';

  @override
  String get ogle => 'peshin';

  @override
  String get eserUcretlendirmesi => 'Ish narxi';

  @override
  String itemremainingdaysGun(Object item) {
    return '$item.qolgan kunlar';
  }

  @override
  String get birYereBaglanmadiSecmek =>
      'HECH QAYERGA ULANMAGAN (Tanlash uchun bosing)';

  @override
  String get hikayeninMelekYatirimcilariPatron =>
      'Hikoyaning farishta investorlari (Boss devori)';

  @override
  String get yonetimPaneli => 'Boshqaruv paneli';

  @override
  String get dogrulamaEpostasiTekrarGonderildi =>
      'Tasdiqlash xati yana yuborildi. Iltimos, pochta qutingizni tekshiring.';

  @override
  String get yeniProfilCercevenAktif => 'Yangi profil ramkangiz faol!';

  @override
  String get karanlikOrmanaDogruKossun => 'U qorong\'u o\'rmon tomon yugursin';

  @override
  String get yasSiniri => 'Yosh chegarasi';

  @override
  String get kategori1 => 'CATEGORIYA *';

  @override
  String get seftali => '🍑 Shaftoli';

  @override
  String coinsCoin(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get basarili => 'muvaffaqiyatli';

  @override
  String get ispanyolcaEs => 'Ispan (ES)';

  @override
  String get tumReklamlarKaldirilirKesintisiz =>
      'Barcha reklamalar olib tashlanadi, uzluksiz o\'qish tajribasi.';

  @override
  String get ortalamaOkunmaHikaye => 'O\'RTA O\'QISHLAR / HIKOYALAR';

  @override
  String get derinSulardaGecenBir =>
      'Chuqur suvlarda omon qolish uchun kurash.';

  @override
  String get cevrimici => ') • Onlayn';

  @override
  String get gecmistenSil => 'Tarixdan oʻchirish';

  @override
  String get sosyalMedyaBaglantilar => 'Ijtimoiy tarmoqlar va havolalar';

  @override
  String chaptertitleYayindaHemenOkumaya(Object chapterTitle) {
    return '$chapterTitle jonli efirda! Hozir o\'qishni boshlang.';
  }

  @override
  String get userProfileSynced => '👤 Foydalanuvchi profili sinxronlashtirildi';

  @override
  String get kapakResmi => 'MUQOQA TASVIR';

  @override
  String nameProfilCodex(Object name, Object nombre, Object nome) {
    return '$name - Profil - Kodeks';
  }

  @override
  String get yazili => 'yozilgan';

  @override
  String get tartismaKonusu => 'Muhokama mavzusi';

  @override
  String get googlePlayUzerinden => 'Google Play orqali';

  @override
  String
      widgetstorytitleWidgetchaptertitlenformatdurationpositionDakikasindanDinlenlink(
          Object formatDuration, Object link, Object widget) {
    return '$widget.storyTitle - $widget.chapterTitle dan tinglang\\n$widget(_pozitsiya):\\n$widget';
  }

  @override
  String discountTopluIndirim(Object Rabatt, Object de, Object desconto,
      Object descuento, Object discount, Object sconto) {
    return '%$discount Ommaviy chegirma';
  }

  @override
  String paragraphsidxtotaldwell(Object idx) {
    return 'paragraflar.$idx.totalDwell';
  }

  @override
  String get hikayeBasligi => 'Hikoya nomi';

  @override
  String get hizSpeed => 'Tezlik';

  @override
  String get yeniMesajYaz => 'Yangi xabar yozish';

  @override
  String get yildizTozuGunlukleri => 'Yulduzli chang yilnomalari';

  @override
  String get affederimHerkesHataYapar => 'Kechirasiz, hamma xato qiladi';

  @override
  String get topluBildirimGonder => 'Ommaviy xabarnomani yuborish';

  @override
  String profilepicuserid(Object ID, Object userId) {
    return 'profil_rasm_$userId';
  }

  @override
  String get gizemliAdaIlkAdim => 'Sirli orol: Birinchi qadam';

  @override
  String matchprofilesuseridfilenamejpg(Object fileName, Object userId) {
    return 'match_profiles/$userId/$userId.jpg';
  }

  @override
  String get bildirimIzniVerildi => 'Bildirishnomaga ruxsat berildi!';

  @override
  String get magarayaSaklan => 'g\'orga yashirinish';

  @override
  String get arabic1 => 'arabcha';

  @override
  String get kitapOkurArastirmaYaparim =>
      'Men kitob o\'qiyman va tadqiqot qilaman.';

  @override
  String chapterpriceCoinsChapter(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice tangalar / bob';
  }

  @override
  String formatcountviewsOkunma(Object formatCount) {
    return '$formatCount(ko\'rishlar) Ko\'rishlar';
  }

  @override
  String get earnedcoins => 'qozongan tangalar';

  @override
  String get birHikayeninDetaySayfasinda => 'Hikoyaning batafsil sahifasida';

  @override
  String get arkadaslarimlaVakitGeciririm =>
      'Men do\'stlarim bilan vaqt o\'tkazaman';

  @override
  String get geriBildirimlerIletisim => 'Fikr va aloqa';

  @override
  String get aylikAbonelikUcretiCodex => 'Oylik obuna toʻlovi (Codex Coin):';

  @override
  String topluBildirimSilmeHatasi(Object e) {
    return 'Ommaviy bildirishnomalarni oʻchirishda xatolik (baʼzilari allaqachon oʻchirilgan boʻlishi mumkin): \\$e';
  }

  @override
  String get butonunaTiklayarakYeniBir =>
      'Tugmani bosish orqali yangi hikoya yaratishingiz mumkin. Hikoyangizga sarlavha, muqova rasmi, toifa, teglar va xarakter ma\'lumotlarini qo\'shing. Keyin';

  @override
  String get satinAlmalarGeriYukleniyor => 'Xaridlar tiklanmoqda...';

  @override
  String get bolumlerHalinde => 'bo\'limlarda';

  @override
  String get okumaEkranininAltKismindaki =>
      'O\'qish ekranining pastki qismidagi sharh belgisini bosish orqali epizod haqida fikr bildirishingiz mumkin. Shuningdek, siz matndagi paragrafni tanlashingiz va to\'g\'ridan-to\'g\'ri o\'sha bo\'limga ichki sharh qoldirishingiz mumkin.';

  @override
  String errorSyncingUserProfile(Object e) {
    return '❌ Foydalanuvchi profilini sinxronlashda xatolik yuz berdi: $e';
  }

  @override
  String silentSyncStatsError(Object e) {
    return 'Ovozsiz sinxronlash statistikasi xatosi: $e';
  }

  @override
  String get haftalikLiderlikTablosu => 'Haftalik peshqadamlar';

  @override
  String get toplamBegeni => 'Jami yoqtirishlar';

  @override
  String get okuyucuSeviyeGruplariRpg => 'O\'QITUVCHI DARAJASI GURUHLARI (RPG)';

  @override
  String get ingilizceEn => 'Ingliz (EN)';

  @override
  String get dunyayiDegistirenBirBulusla =>
      'Dunyoni o\'zgartirgan ixtiro bilan';

  @override
  String get mutluDonus => 'Baxtli qaytish';

  @override
  String get terkSayisi => 'Chiqib ketishlar soni';

  @override
  String get karanlikSular => 'Qorong\'u suvlar';

  @override
  String get studyoMikseri => 'Studiya mikser';

  @override
  String get golgeSehir => 'Shadow City';

  @override
  String get hikayeBasariylaYayinlandi => 'Hikoya muvaffaqiyatli chop etildi!';

  @override
  String get zirveOdakClimax => 'SUMMIT FOCUS (CLIMAX)';

  @override
  String get okumayaHazirMisin => 'O\'qishga tayyormisiz?';

  @override
  String get hikayeniziBirlikteYazabileceginizVeya =>
      'Hikoyangizni yozishingiz yoki tahrirlashingiz mumkin bo\'lgan hammualliflarni qo\'shing.';

  @override
  String kullaniciAdiDegisikligiKisitli(
      Object days, Object giorni, Object jours) {
    return 'Foydalanuvchi nomini o\'zgartirish cheklangan. $days dan keyin siz yangi nom tanlashingiz mumkin.';
  }

  @override
  String get oldumSenHangiKaraktersin =>
      'men bo\'ldim]! Siz qaysi qahramonsiz? #Kodeks';

  @override
  String get evreninSonKiyisindaDurdugumda =>
      'Men koinotning oxirgi chekkasida turganimda, orqaga qaraydigan hech narsa qolmadi.';

  @override
  String get kitaplar => 'KITOBLAR';

  @override
  String userProfileCachedCacheduserusername(Object cachedUser) {
    return '👤 Foydalanuvchi profili keshlangan: $cachedUser.username';
  }

  @override
  String get codexCoinUygulamaIci =>
      'Codex Coin - bu ilova ichidagi virtual valyuta. Quyidagi yo‘llar bilan pul ishlashingiz mumkin:\\n\\n• Kundalik kirish\\n• Hikoyalar o‘qish\\n• Fikr bildirish\\n• Yutuq nishonlarini qo‘lga kiritish\\n• Peshqadamlar ro‘yxatida yuqori o‘rinni egallash\\n\\nShuningdek, Coin Store\\n';

  @override
  String get ikonunaTiklayarakYazaraCoin =>
      'Belgini bosish orqali muallifga tanga uchini yuborishingiz mumkin. Bu muallifni qo‘llab-quvvatlashning ajoyib usuli.';

  @override
  String get tumVerileriToplarim => 'Men barcha ma\'lumotlarni yig\'aman';

  @override
  String get matchBenzerOkumaZevklerine =>
      'Match - bu sizga o\'xshash o\'qish didiga ega bo\'lgan boshqa o\'quvchilar bilan moslashish imkonini beruvchi ijtimoiy xususiyatdir. Siz boshqa foydalanuvchilarni Tinderga o\'xshash surish interfeysi bilan yoqtirishingiz yoki o\'tkazishingiz mumkin. Agar o\'zaro yoqtirish bo\'lsa, sizga mos keladi va siz to\'g\'ridan-to\'g\'ri suhbatni boshlashingiz mumkin. Filtr sozlamalari orqali siz o\'zingiz yoqtirgan janr va til mezonlarini belgilashingiz mumkin.';

  @override
  String get populer => 'MASHXUR';

  @override
  String get dunya => 'dunyo';

  @override
  String get henuzOkurKarariEklemediniznen =>
      'Siz hali oʻquvchi qarorini qoʻshmagansiz.\\nSiz koʻpi bilan 2 xil usulni qoʻshishingiz mumkin.';

  @override
  String audioplayerOlusturulamadiE(Object e) {
    return 'AudioPlayer yaratib bo‘lmadi: $e';
  }

  @override
  String get abonelikGooglePlayUzerinden =>
      'Obuna Google Play orqali boshqariladi. Yaroqlilik muddati tugashidan kamida 24 soat oldin bekor qilinmasa, u avtomatik ravishda yangilanadi.';

  @override
  String get buyu => 'sehr';

  @override
  String get yuksekOnemliBildirimler => 'Yuqori muhim bildirishnomalar';

  @override
  String get isimsiz => 'Sarlavhasiz';

  @override
  String get belcika => 'Belgiya';

  @override
  String get ucretlendirmeBasariylaGuncellendi =>
      'Narxlar muvaffaqiyatli yangilandi! 🎉';

  @override
  String get wirHabenEinenBesttigungslink =>
      'E-pochta orqali eng yaxshi havolani yuboring. Bitte überprüfen Sie Ihren Posteingang (and Spam-Ordner) va Sie auf den Link-ni bosing.';

  @override
  String get degradeRengiSecin => 'Gradient rangini tanlang';

  @override
  String get yazardanOzel => '📖 Muallifdan maxsus';

  @override
  String get ozelLinkUrlHttps => 'Maxsus havola URL manzili (https://...)';

  @override
  String get etiketler => 'TAGS';

  @override
  String sistemOnarildiResult1(
      Object result, Object resultado, Object risultato) {
    return '✅ Tizim ta\'mirlandi: $result[';
  }

  @override
  String get hemenHareketeGecerim => 'Men darhol chora ko\'raman';

  @override
  String hikayeAramaHatasiE(Object e) {
    return 'Hikoya qidirish xatosi: $e';
  }

  @override
  String get bildirim => 'bildirishnoma';

  @override
  String get hayattaEnOnemliDegerin =>
      'Hayotdagi eng muhim qadriyatingiz nima?';

  @override
  String get buBolumSadeceYazarin =>
      'Ushbu bo\'lim faqat muallifning obunachilari uchundir. Uni o\'qish uchun muallifga obuna bo\'lishingiz kerak.';

  @override
  String yorumunaYanitVerdiContent(Object content) {
    return '] sharhga javob berdi: $content';
  }

  @override
  String hivecacheservicekeyuserprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyUserProfile$HiveCacheService';
  }

  @override
  String get iconInTheReading =>
      'Muallifga tanga uchini yuborish uchun o\'qish ekranidagi belgi. Bu\\';

  @override
  String get epostaHenuzDogrulanmamisLutfen =>
      'Email hali tasdiqlanmagan. Iltimos, pochta qutingizdagi havolani bosing.';

  @override
  String get engellediginizKullanicilariListeleyinVe =>
      'Siz bloklagan foydalanuvchilarni roʻyxatlang va boshqaring.';

  @override
  String get gozlerimiOndanAlamiyordumYagmur =>
      'Undan ko‘zimni uzolmadim. Bu yomg\'irda faqat ikkimiz edik va vaqt to\'xtagandek edi.';

  @override
  String get podcastStudyosuHikayeniziSesli =>
      'Podcast Studio - bu sizning hikoyangizni audio bilan yozib olish imkonini beruvchi professional vositadir. Siz audio yozib olishingiz, uni to\'xtatib turishingiz, markerlar qo\'shishingiz, tezlikni sozlashingiz va yozishingizni tahrirlashingiz mumkin. Yozib olingan tovushlar hikoyangizning qismlariga ovozli hikoya sifatida qo\'shilishi mumkin.';

  @override
  String get sifirlamaMailiGonderilemedi => 'Qayta tiklash xati yuborilmadi:';

  @override
  String hataLogsnfailstacktrace(
      Object failStackTrace, Object logs, Object registros) {
    return 'Xato: $logs\\n$logs';
  }

  @override
  String get tamamlandi => 'Bajarildi!';

  @override
  String get instagramKullaniciAdi => 'Instagram foydalanuvchi nomi';

  @override
  String get reenviarEmailDeVerificaco => 'Reenviar e-mail ham tasdiqlanadi';

  @override
  String arkaPlandaMesajAlindi(Object message) {
    return 'Xabar fonda qabul qilindi: $message.messageId';
  }

  @override
  String get chatOlusturmaHatasiKullanici =>
      'Chat yaratish xatosi: foydalanuvchi maʼlumotlari topilmadi';

  @override
  String birthdateprofiledata(Object profileData) {
    return '- tug\'ilgan sana=$profileData![';
  }

  @override
  String justAudioPluginBulunamadi(Object e) {
    return 'Shunchaki Audio plagin topilmadi: $e';
  }

  @override
  String get profildekiKanalAdi => 'Profildagi kanal nomi';

  @override
  String get yonet => 'Boshqarish';

  @override
  String get yazarAdiVeyaKullanici =>
      'Muallif nomi yoki foydalanuvchi nomini kiriting';

  @override
  String get hikayeAyarlariMetaVerileri =>
      'Hikoya sozlamalari va metamaʼlumotlar';

  @override
  String get toplulukGundemi => 'Jamiyat kun tartibi';

  @override
  String get userProfileSynced1 => '✅ Foydalanuvchi profili sinxronlashtirildi';

  @override
  String munakasaAramaHatasiE(Object e) {
    return 'Argument qidirish xatosi: $e';
  }

  @override
  String get hikayenizTamamlandiysaBuSecenegi =>
      'Agar hikoyangiz tugallangan bo\'lsa, ushbu parametrni yoqing.';

  @override
  String countKullanici(int count, String pct) {
    return '$count foydalanuvchilar (%$count)';
  }

  @override
  String get caylak => 'yangi o\'yinchi';

  @override
  String get baslangicSecildiIlerletip => 'Boshlash tanlandi. avans';

  @override
  String get onayladiginizdaBelirtilenMiktarCuzdaninizdan =>
      'Tasdiqlaganingizdan so\'ng, ko\'rsatilgan miqdor hamyoningizdan yechib olinadi. Sizning yordamingiz to\'g\'ridan-to\'g\'ri muallifga yetib boradi!';

  @override
  String get muzikServisiKullanilamiyorAtlaniyor =>
      'Musiqa xizmati mavjud emas - o\'tkazib yuborildi.';

  @override
  String girdiDosyasiBulunamadiInputpath(Object inputPath) {
    return 'Kirish fayli topilmadi: $inputPath';
  }

  @override
  String get zatenBirKanalinizVar =>
      'Sizda allaqachon kanal bor. Siz faqat bitta kanal yaratishingiz mumkin.';

  @override
  String get enAktifKullanicilarOkuma =>
      '⏱️ ENG FAOL FOYDALANUVCHILAR VA O\'QISH VAQTI';

  @override
  String get toplamBolum => 'JAMI QISM';

  @override
  String get emailAdresineBirDogrulama =>
      'Biz elektron pochtaga tasdiqlash havolasini yubordik. Iltimos, kirish qutingizni (va spam) tekshiring va havolani bosing.';

  @override
  String get isiHaritasi => 'Issiqlik xaritasi';

  @override
  String get interaktifHikayelerdeOkurlarYaptiklari =>
      'Interfaol hikoyalarda o\'quvchilar o\'zlari qilgan tanlovlar bilan hikoyaning borishini aniqlaydilar.';

  @override
  String get yazarlarKilitliBolumlerindenElde =>
      'Mualliflar o\'zlarining qulflangan bo\'limlaridagi tanga daromadlarining bir qismini haqiqiy pulga aylantirishlari mumkin. Siz hamyoningiz ekranida yalpi daromadingiz, soliq imtiyozlari va sof daromadingizni ko\'rishingiz mumkin. Minimal miqdorga yetganingizda pulni yechib olish soʻrovini yaratishingiz mumkin.';

  @override
  String get favoriRepligimOldu => 'Bu mening sevimli qatorimga aylandi';

  @override
  String duyuruMetniKlanguagenamesselectedlangtabSelectedlangtabtouppercase(
      Object kLanguageNames) {
    return 'E\'lon matni ($kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';
  }

  @override
  String localpriceCoins(Object localPrice) {
    return '$localPrice tangalar';
  }

  @override
  String get binlerceOzgunHikayeOku =>
      'Minglab original hikoyalarni o\'qing, o\'z dunyongizni yozing va katta kitobxonlar jamoasi bilan muloqot qiling.';

  @override
  String diffinminutesdkOnce(Object diff) {
    return '$diff.in Minutesmin oldin';
  }

  @override
  String errorUserProfileE(Object e) {
    return 'Xato foydalanuvchi profili: $e';
  }

  @override
  String get birTehlikeyleKarsilastigindaIlk =>
      'Xavfga duch kelganingizda birinchi munosabatingiz qanday?';

  @override
  String get maincharacters => 'asosiy belgilar';

  @override
  String get sehirVeUlkeDagilimi =>
      '🏙️ SHAHAR VA MAMLAKATLAR BO\'YICHA TARQOMATI';

  @override
  String get deniseFrancais => 'Denis (Fransa)';

  @override
  String get istatistiklerSatislarParaCekme =>
      'Statistikalar, savdolar, pul mablag\'larini olib qo\'yish so\'rovlari, muallifni tasdiqlashlari, vitrina va tizim sozlamalari kabi barcha ma\'muriy vositalarga kiring.';

  @override
  String get kelimelerDiplomasiEnIyi =>
      'So\'zlar - diplomatiya eng yaxshi quroldir';

  @override
  String get barisGetirenBirLider => 'Tinchlik olib keluvchi rahbar sifatida';

  @override
  String get abonelikBasvurulari => 'Obuna ilovalari';

  @override
  String get icerikBos => 'Tarkib bo\'sh...';

  @override
  String get silver => 'KUMUSH';

  @override
  String userprofileuserid(Object ID_usuario, Object IDutente, Object userId) {
    return 'foydalanuvchi_profili_$userId';
  }

  @override
  String get finansalGelirPipeline => 'MOLIYAVIY DAROMAD QUVURI';

  @override
  String get emojiEkleHizliDokun => 'Emoji qo‘shish (Tez teginish):';

  @override
  String get ortalamaBegeniHikaye => 'O\'RTA LAYKLAR / HIKOYALAR';

  @override
  String get murdum => '🌙 olxo\'ri';

  @override
  String get epostamiDogruladim => 'Men elektron pochtamni tasdiqladim';

  @override
  String get buEserUcretsizdirGelir =>
      'Bu ish bepul. Daromad statistikasini ko\'rish uchun siz sozlamalar panelidan mahsulot mukofotini/to\'lovini amalga oshirishingiz kerak.';

  @override
  String unlockAllChaptersFor(Object price) {
    return '$price tangalar uchun barcha boblarni qulfdan chiqarasizmi? (20% chegirma!)';
  }

  @override
  String failedToFetchUser(Object e) {
    return 'CompleteProfileScreen\'da foydalanuvchi hisoblagichini olib bo\'lmadi: $e';
  }

  @override
  String get inceleniyor => 'Ko\'rib chiqilmoqda';

  @override
  String get premiumUyeliginizAktif => 'Premium aʼzoligingiz faol!';

  @override
  String get enPopuler => 'Eng mashhur';

  @override
  String get ispremium => 'bu Premium';

  @override
  String get bizeUlasin => 'Biz bilan bog\'laning';

  @override
  String get sesiTakipEt => 'ovozga ergashing';

  @override
  String get startingCharacterSession =>
      '🤖 Qahramonlar seansi boshlanmoqda...';

  @override
  String localpriceCoin(
      Object localPrice, Object localPriceCoin, Object localPrixCoin) {
    return '$localPriceCoin';
  }

  @override
  String profilYuklemeHatasiE(Object e) {
    return 'Profilni yuklashda xato: $e';
  }

  @override
  String get uygulamaIciMesajlasmaIle =>
      'Siz ilova ichidagi xabarlar orqali boshqa foydalanuvchilar bilan yakkama-yakka suhbat qilishingiz mumkin. Siz hamjamiyat kanallariga qoʻshilish orqali guruh suhbatlarida ishtirok etishingiz mumkin. Kanallar muayyan mavzular atrofida tashkil etilgan.';

  @override
  String get yeniKesifler => '✨ Yangi kashfiyotlar';

  @override
  String get okumaAlaniGenisligi => 'O\'qish maydoni kengligi';

  @override
  String kesfetHatasiE(Object e) {
    return 'Xatoni aniqlash: $e';
  }

  @override
  String get liderlikTablosuYazarlariCesitli =>
      'Peshqadamlar qatori mualliflarni turli ko‘rsatkichlar bo‘yicha tartiblaydi:\\n\\n• So‘zlar soni\\n• Ishlar soni\\n• O‘qilganlar soni\\n• Boblar soni\\n• Ko‘rib chiqish ballari\\n• Fikrlar soni\\n• Obunachilar soni\\n\\nTurli ko‘rsatkichlarni tanlash orqali filtrlashingiz mumkin. Eng yaxshi 3 foydalanuvchi podiumda alohida ko\'rsatilgan.';

  @override
  String get bolumBasinaUcret => 'Har bir epizod narxi';

  @override
  String diffindaysGunOnce(Object diff) {
    return '$diff.inDays kun oldin';
  }

  @override
  String gettiercoinsselectedtierCodexCoinIle(Object getTierCoins) {
    return '$getTierCoins(_selectedTier) Codex Coin bilan qo\'llab-quvvatlovchiga aylaning';
  }

  @override
  String get codexTarziYorumlar => 'Codex Style sharhlari';

  @override
  String get uyariDallananHikayelerYazmak =>
      'Ogohlantirish: Tarmoqli hikoyalarni yozish jiddiy e\'tibor va rejalashtirishni talab qiladi. Bu juda qiyin tur. Faqat tajribali yozuvchilar uchun tavsiya etiladi.';

  @override
  String get okumaEkranindaAracCubugundaki =>
      'Oʻqish ekranidagi asboblar panelidagi karnay belgisini bosish orqali ovoz chiqarib oʻqish rejimini yoqishingiz mumkin. Ilova bo\'limni sizga ovoz chiqarib o\'qiydi. O\'qish tezligi va ovoz balandligini sozlashingiz mumkin. Jarayoningiz avtomatik ravishda saqlanadi.';

  @override
  String get kategoriOlustur => 'Kategoriya yaratish';

  @override
  String get premiumexpirydate => 'premiumExpiryDate';

  @override
  String get premiumSubscriptionProductNot =>
      'Premium obuna mahsuloti topilmadi';

  @override
  String get buOzellikSuAn =>
      'Bu xususiyat hozirda administrator tomonidan o‘chirib qo‘yilgan.';

  @override
  String get premiumBenefits => 'Premium imtiyozlar';

  @override
  String get katiliSimdiAnladim => 'Men qotilni endi tushunaman';

  @override
  String get gemiSeniFarkEtti =>
      'Kema sizni payqab qoldi! Siz oilangiz va uyingiz bilan xavfsiz tarzda birlashdingiz.';

  @override
  String get onceki => 'Oldingi';

  @override
  String get satirAraligi => 'Satr oralig\'i';

  @override
  String get str0Bolum => '] ?? 0 bo\'lim';

  @override
  String get butonunaTiklayarakKullaniciAdinizi =>
      'Tugmani bosish orqali foydalanuvchi nomingiz, tarjimai holingiz, profilingiz va muqova rasmingizni yangilashingiz mumkin.';

  @override
  String baslatmaHatasiE(Object e) {
    return 'Boshlash xatosi: $e';
  }

  @override
  String satinAlmalarGeriYuklenemedi(Object e) {
    return 'Xaridlarni tiklab bo‘lmadi: $e';
  }

  @override
  String get guncellendi => 'Yangilangan';

  @override
  String get ozetBlurb => 'XULOSA / BLURB';

  @override
  String get henuzAktifVeyaKayitli =>
      'Hali faol yoki roʻyxatdan oʻtgan eʼlonlar yoʻq';

  @override
  String get codexAiHikayeKarakterleriyle =>
      'Codex AI sizga hikoya qahramonlari bilan sun\'iy intellekt yordamida suhbatlashish imkonini beradi. AI modeli to\'g\'ridan-to\'g\'ri qurilmangizda ishlaydi (Codex AI 2B), internetni talab qilmaydi va ma\'lumotlaringiz qurilmangizni tark etmaydi. Qahramon suhbatiga hikoya tafsilotlari sahifasidan kirishingiz mumkin.';

  @override
  String get gencKizEdebiyati => 'Yosh qizlar adabiyoti';

  @override
  String get coinbalance => 'coinBalance';

  @override
  String sesliBolumtitlecontrollertextformattedtime(
      Object formattedTime, Object titleController) {
    return 'Audio bo\'limi: $titleController.matn ($titleController)';
  }

  @override
  String get tumunuGor => 'Hammasini koʻrish >';

  @override
  String get bilgiler => 'MA\'LUMOT';

  @override
  String get aksam => 'kechqurun';

  @override
  String get sifreSifirlamaBaglantisiAlmak =>
      'Parolni tiklash havolasini olish uchun elektron pochta manzilingizni kiriting.';

  @override
  String bolumlerChapterslength(int count) {
    return 'Boblar ($count.uzunlik)';
  }

  @override
  String get bilinmiyor => 'noma\'lum';

  @override
  String get okuyucuKitleniziEtkilesimleriVe =>
      'O\'quvchilaringiz, o\'zaro munosabatlaringiz va hikoyangizning o\'sish jadvalini ko\'rib chiqing.';

  @override
  String get kaydirarakHikayeKesfet => 'Hikoyalarni surish orqali kashf qiling';

  @override
  String get dil => 'TILI *';

  @override
  String audioSetupHatasiE(Object e) {
    return 'Ovozni sozlash xatosi: $e';
  }

  @override
  String get estetikOkumaTemalari => 'Estetik o\'qish mavzulari';

  @override
  String paylasiminaYorumYaptiCommenttext(Object commentText) {
    return '] o‘z postiga fikr bildirdi: $commentText';
  }

  @override
  String get edebiyatinVeHayalGucunun =>
      'Adabiyot va tasavvurning raqamli dunyosi';

  @override
  String get vitrinIcerik => 'KO\'RMA VA MAZMUNI';

  @override
  String sesliBolumChaptertitle(Object chapterTitle) {
    return 'Audio qism: $chapterTitle ??';
  }

  @override
  String get yonetimMenusu => 'BOSHQARUV MENU';

  @override
  String get ozelKoleksiyonlar => 'Maxsus to\'plamlar';

  @override
  String isprofilesetupdoneprofiledata(Object profileData) {
    return '- isProfileSetupDone=$profileData![';
  }

  @override
  String get etiketYazipEnter => 'Tegni kiriting va kiriting';

  @override
  String badgeResetHatasiE(Object e) {
    return 'Belgini tiklash xatosi: $e';
  }

  @override
  String storytitleYeniBolum(Object storyTitle) {
    return '$storyTitle - Yangi bo\'lim!';
  }

  @override
  String get characterThoughts => 'XARAKTER FIKRLARI';

  @override
  String get userprofilepic => 'userProfilePic';

  @override
  String currentindex1Bolum(Object currentIndex) {
    return '$currentIndex + 1. BOB';
  }

  @override
  String hataOlustu(String error) {
    return 'Xatolik yuz berdi: $error';
  }

  @override
  String authornameTartismasiCodex(Object authorName) {
    return '$authorName Munozara - Kodeks';
  }

  @override
  String get fiyatUsd => 'Narxi (\$ USD)';

  @override
  String get gunBatimi => 'quyosh botishi';

  @override
  String get netKazanc => 'Sof daromad';

  @override
  String get onceAnalizEderim => 'Avval tahlil qilaman';

  @override
  String get kapiCalma => 'Eshik taqillatish';

  @override
  String get butunKapilarKapandigindaPencerelerden =>
      'Hamma eshiklar yopilgach, derazadan yulduzlar porlay boshladi.';

  @override
  String get besttigungsemailErneutGesendetBitte =>
      'Eng yaxshi elektron pochta manzili. Bitte überprüfen Sie Ihren Posteingang.';

  @override
  String get str45Yas => 'Yoshi 45+';

  @override
  String get bakiyeniziTakipEdinVe =>
      'Balansingizni kuzatib boring va to\'lov so\'rovlarini boshqaring.';

  @override
  String get kapagiDegistir => 'Qopqoqni almashtiring';

  @override
  String appleGirisHatasiE1(Object e) {
    return 'Apple kirish xatosi: $e';
  }

  @override
  String errorSavingCompleteProfile(Object e) {
    return 'To‘liq profilni saqlashda xatolik yuz berdi: $e';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningAuthscreen =>
      '🎨 [DIAGNOSTIK] ProfileCheckWrapper -> AuthScreen qaytarilmoqda';

  @override
  String get abonelereOzelAvantajlar => 'Abonentlar uchun maxsus imtiyozlar:';

  @override
  String get cinsiyetDagilimi => 'JINSIY TARQOTISHI';

  @override
  String get yorumlardaVeProfildeParlayan =>
      '💎 Izohlar va profilda porlab turadigan maxsus Boss nishoni';

  @override
  String playerDisposeHatasiE(Object e) {
    return 'O\'yinchini yo\'q qilish xatosi: $e';
  }

  @override
  String get youCanCreateReading =>
      'O\'qish ro\'yxatlarini profilingiz yoki \"O\'rganish\" bo\'limidan yaratishingiz mumkin. Boshqa foydalanuvchilar bilan baham ko\'rish uchun mavzuli to\'plamlar yarating (masalan,';

  @override
  String editorYuklemeHatasiE(Object e) {
    return 'Tahrirlovchini yuklashda xato: $e';
  }

  @override
  String get yazarStudyosu => 'Writer Studio';

  @override
  String get verilerinizinNasilIslendigiHakkinda =>
      'Ma\'lumotlaringiz qanday qayta ishlanishi haqida bilib oling.';

  @override
  String get yoneticiPaneliCodex => 'Administrator paneli - Codex';

  @override
  String get aliciBulunamadi => 'Xaridor topilmadi';

  @override
  String get buHikayeyiVeDiger =>
      'Ushbu hikoyani va boshqa boblarni oʻqish uchun Codex akkauntingizga kiring.';

  @override
  String get hikayeSayfasindaki => '👑 Hikoya sahifasida';

  @override
  String get epostaniziDogrulayin => 'Elektron pochtangizni tasdiqlang';

  @override
  String get yanitAlinamadi => 'Javob olinmadi.';

  @override
  String paylasimHatasiE(Object e) {
    return 'Ulashish xatosi: $e';
  }

  @override
  String get abonelikAyarlariniYonet => 'Obuna sozlamalarini boshqarish';

  @override
  String bolumI1(Object i) {
    return '$i+1 bo\'limi';
  }

  @override
  String get sohbetMotoruBaslatilamadiLutfen =>
      'Chat mexanizmi ishga tushmadi. Iltimos, ilovani yopish va ochish orqali qayta urinib koʻring.';

  @override
  String
      profilecheckwrapperDebugProviderdatacurrentuserproviderdatamappPprovideridtolist(
          Object currentUser) {
    return '🔍 ProfileCheckWrapper disk raskadrovka: providerData=$currentUser?.providerData.map((p) => p.providerId).toList()';
  }

  @override
  String get codexPremiumAylikAbonelik =>
      'Codex Premium oylik obuna bilan quyidagi imtiyozlarni taqdim etadi:\\n\\n• Reklamasiz tajriba\\n• Har oyda 45 ta Codex Coins\\n• Profilingiz va fikrlaringizdagi maxsus premium nishoni\\n\\nObuna Google Play orqali boshqariladi.';

  @override
  String get emailDeVerificacoReenviado =>
      'E-pochtani qayta yuborish. Tasdiqlash sua caixa de entrada.';

  @override
  String get francais => 'fransuz';

  @override
  String get yetersizCodexCoinBakiyesi => 'Codex Coin balansi yetarli emas.';

  @override
  String get bolumdekiDigerOkurlar => 'Bo\'limdagi boshqa o\'quvchilar';

  @override
  String get kategorisiz => 'Kategoriyasiz';

  @override
  String get yasGruplari => 'YOSH GURUHLARI';

  @override
  String get monthlySubscriptionFeeCodex => 'Oylik obuna toʻlovi (Codex Coin):';

  @override
  String get isaret => 'belgisi';

  @override
  String get parazitFiltresi => 'Shovqin filtri';

  @override
  String paragrafIndex1(int index) {
    return 'Paragraf #$index';
  }

  @override
  String get wennSieDieEmail =>
      'Wenn Sie E-Mail nicht in Ihrem Posteingang sehen, überprüfen Sie bitte Ihren Ihren **Spam/Junk-Ordner**.';

  @override
  String get dengeliAkis => '📢 Balansli oqim';

  @override
  String get okumaEkranindaBirMetin =>
      'O\'qish ekranida matn qismini uzoq vaqt bosib, keyin tanlang';

  @override
  String get hikayeDetaySayfasindakiIndirme =>
      'Hikoya tafsilotlari sahifasidagi yuklab olish tugmasini bosish orqali hikoyani qurilmangizga saqlashingiz mumkin. Yuklab olingan hikoyalarni internetga ulanmasdan o\'qish mumkin. Siz yuklab olgan barcha hikoyalarga Kutubxona > Yuklashlar yorlig\'idan kirishingiz mumkin.';

  @override
  String takipAkisiHatasiE(Object e) {
    return 'Oqimni kuzatish xatosi: $e';
  }

  @override
  String get durumuAnalizEdipNeden =>
      'Men vaziyatni tahlil qilaman va sababini tushunishga harakat qilaman';

  @override
  String get ilkYorumuSenYaz => 'Birinchi bo\'lib fikr bildiring! ✨';

  @override
  String get erisimi => 'kirish';

  @override
  String get codexcoins => 'codexCoins';

  @override
  String authDurumuKontrolHatasi(Object e) {
    return 'Autentifikatsiya holatini tekshirish xatosi: $e';
  }

  @override
  String get eBasin => 'ni bosing.';

  @override
  String get kaydetVeUygula => 'SAQLASH VA QO\'LLASH';

  @override
  String commentcountYorum(Object comentarioContar, Object commentCount) {
    return '$commentCount Izoh';
  }

  @override
  String get biyografiHakkimda => 'Biografiya / Men haqimda';

  @override
  String get kararlilikVeGuc => 'Qat\'iylik va kuch';

  @override
  String get hikayeyiErkenAsamadaDestekle =>
      'Hikoyani dastlabki bosqichda qo\'llab-quvvatlang va maxsus imtiyozlarga ega bo\'ling!';

  @override
  String get characteranalysis => 'belgilar tahlili';

  @override
  String get edebiEstetikYaziTipleri => 'Adabiy va estetik shriftlar';

  @override
  String paragraphsidxviews(Object idx) {
    return 'paragraflar.$idx.ko\'rishlar';
  }

  @override
  String averagereadingtimeminutestostringasfixed1DakikaKullanici(
      Object averageReadingTimeMinutes) {
    return '$averageReadingTimeMinutes.toStringAsFixed(1) daqiqa / foydalanuvchi';
  }

  @override
  String get ispanyolcaEspaol => '🇪🇸 Ispan (Ispanyol)';

  @override
  String get pasif => 'PASİV';

  @override
  String get studyodanCik => 'Studiyani tark etasizmi?';

  @override
  String get hedefKitleyiSecin => 'Maqsadli auditoriyani tanlang';

  @override
  String get yuzlesirimDogrudanKonusurum =>
      'Men duch kelaman, men to\'g\'ridan-to\'g\'ri gapiraman';

  @override
  String selectedcategorystorieslengthSonuc(
      Object selectedCategory, Object stories) {
    return '$selectedCategory ($selectedCategory. uzunlik natijasi)';
  }

  @override
  String get takipEdiliyor => 'KUZATIB ETILGAN';

  @override
  String get premiumAvantajlari => 'Premium imtiyozlar';

  @override
  String get isaretledigimizYerlereDokunarakHemen =>
      'Biz belgilagan joylarga tegib, darhol yozishni boshlashingiz mumkin!';

  @override
  String get isminiSuAnGeri =>
      'Siz hoziroq ismingizni qaytarib olishingiz mumkin.';

  @override
  String formatcountlikesBegeni(Object formatCount) {
    return '$formatCount(layk) Yoqdi';
  }

  @override
  String get henuzYeniBirAktivite => 'Hozircha yangi faoliyat yo\'q.';

  @override
  String get str3544Yas => '35-44 yosh';

  @override
  String get francais1 => '🇫🇷Fransais';

  @override
  String get bolumleriniziDuzenliAraliklarlaYayinlamak =>
      'Bo\'limlaringizni muntazam nashr etish va o\'quvchilarning fikr-mulohazalariga javob berish hikoyangizning kashfiyot darajasini 60% ga oshiradi.';

  @override
  String get gecersizDugum => 'Yaroqsiz tugun!';

  @override
  String get okuyucuSayfasi => 'O\'quvchi sahifasi';

  @override
  String cacheClearallErrorE(Object e) {
    return '❌ Keshni tozalash Barcha xato: $e';
  }

  @override
  String get isprofilesetupdone => 'isProfileSetupDone';

  @override
  String get kategoriyiYenidenAdlandir => 'Turkum nomini o‘zgartirish';

  @override
  String get dogrulamaEpostasiTekrarGonder =>
      'Tasdiqlash xatini qayta yuborish';

  @override
  String get authorispremium => 'muallifIsPremium';

  @override
  String get llBeDirectedTo => 'Coin do\'koniga yo\'naltiriladi.';

  @override
  String get yoneticiPaneliYalnizcaSistem =>
      'Administrator paneli faqat tizim ma\'murlari uchun mavjud. Sizda bu sahifaga kirish uchun ruxsat yo\'q.';

  @override
  String kullaniciPostlariGetirmeHatasi(Object e) {
    return 'Foydalanuvchi xabarlarini olishda xatolik yuz berdi: $e';
  }

  @override
  String diffindays365YilOnce(Object diff) {
    return '$diff.inDays ~/ 365 yil oldin';
  }

  @override
  String get paragraphindex => 'paragraf indeksi';

  @override
  String get yeniPaketEkle => 'Yangi paket qo\'shish';

  @override
  String get coin => 'tanga';

  @override
  String get hikayelerinEnCarpiciAlintilarini =>
      'Hikoyalarning eng ajoyib iqtiboslari va audio treylerlarini g\'altak formatida tomosha qiling va tinglang.';

  @override
  String authornameYeniBirHikaye(Object authorName, Object storyTitle) {
    return '$authorName yangi hikoyani nashr etdi: $authorName';
  }

  @override
  String get buycoins => 'tanga sotib olish';

  @override
  String get henriFrancais => 'Anri (Fransa)';

  @override
  String get sistemYonetimDenetlemeIstasyonu =>
      'Tizim boshqaruvi va boshqaruv stantsiyasi';

  @override
  String get hikayeBulunamadi => 'Hech qanday hikoya topilmadi.';

  @override
  String get italyancaIt => 'Italiya (IT)';

  @override
  String revenueTipYourConversion(Object conversionRate) {
    return 'Daromad bo‘yicha maslahat: Sizning konversiya darajasi $conversionRate.toStringAsFixed(1)%! Sof daromadni qariyb 60% ga oshirish uchun bo\'lim narxini 5 dan 8 tangagacha o\'zgartirishni o\'ylab ko\'ring.';
  }

  @override
  String get karakterAdiYazipEnter => 'Belgi nomini kiriting va Enter';

  @override
  String get arapca => '🇸🇦 Arab (ạlʿrbyẗ)';

  @override
  String tumBolumleriPriceCoin(Object price) {
    return 'Barcha boblarni $price tangalar bilan ochmoqchimisiz? (20% chegirma!)';
  }

  @override
  String get yazarlikStudyosuCodex => 'Yozish studiyasi - Codex';

  @override
  String sifreOlusturulamadiE(Object e) {
    return 'Parol yaratib bo‘lmadi: $e';
  }

  @override
  String chapterpriceCoinBolum(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice tanga / bob';
  }

  @override
  String get bildirimlerCodex => 'Bildirishnomalar - Codex';

  @override
  String get okumaModuTercihi => 'O\'QISH REJIMINING AVROZI';

  @override
  String get ilkBolumeTiklaVe =>
      'Birinchi bobni bosing va hikoyangizni aytib berishni boshlang.';

  @override
  String get istatistik => 'STATISTIKA';

  @override
  String get suresiDoldu => 'MUDDATI O\'TGAN';

  @override
  String get epostaGonder => 'Email yuborish';

  @override
  String get newProfileFrameUnlocked => 'Yangi profil ramkasi ochildi!';

  @override
  String get coinMagazasiCodex => 'Tangalar do\'koni - Codex';

  @override
  String selectedcollectionslengthKoleksiyonaEklendi(
      Object selectedCollections) {
    return '$selectedCollections.uzunligi kollektsiyaga qo\'shildi';
  }

  @override
  String get sistemDuyurusu => 'Tizim haqida e\'lon';

  @override
  String get hikayeOzeti => 'HIKOYA XULOSASI';

  @override
  String get spirituel => 'ruhiy';

  @override
  String get herAyHesabinizaOtomatik =>
      '45 Codex tangalari har oy avtomatik ravishda hisobingizga qo\'shiladi.';

  @override
  String get henuzCody => 'Kodi hali';

  @override
  String get sagUstMenudekiCekmece =>
      'Yuqori o\'ng menyudagi tortma menyusidan';

  @override
  String get oGeceSokakLambalari =>
      'O\'sha kechada ko\'cha chiroqlari o\'chmasdi. Ammo zulmat har qachongidan ham keskinroq edi. Meni nima kutayotganini bilmasdim...';

  @override
  String get ingilizceEnglish => '🇬🇧 Ingliz tili';

  @override
  String get goToProfileSettings1 =>
      'Hisobingizni butunlay o\'chirish uchun Profil > Sozlamalar > Hisobni boshqarish-ga o\'ting. Parolni tekshirish talab qilinadi. Bu amalni ortga qaytarib bo‘lmaydi va barcha hikoyalar, sharhlar va ma’lumotlaringiz butunlay o‘chirib tashlanadi.';

  @override
  String get birDildeYazinTek =>
      'Bitta tilda yozing va u bir marta bosish bilan avtomatik ravishda barcha tillarga tarjima qilinadi.';

  @override
  String get yourPremiumMembershipIs => 'Premium aʼzoligingiz faol!';

  @override
  String
      diagnosticProfilecheckwrapperbuildUseruseruidisprofileloadedisprofileloaded(
          Object isProfileLoaded, Object user, Object usuario, Object utente) {
    return '🎨 [DIAGNOSTIK] ProfileCheckWrapper.build: user=$user?.uid, _isProfileLoaded=$user';
  }

  @override
  String profilResmiSecmeHatasi(Object e) {
    return 'Profil rasmini tanlashda xato: $e';
  }

  @override
  String get editorunSeckileri => 'Tahririyat tanlovlari';

  @override
  String get begeniOrani => 'Like darajasi';

  @override
  String get someChaptersInOriginal =>
      'Original serial hikoyalaridagi ba\'zi boblar qulflangan bo\'lishi mumkin. Siz tangalarni sarflash orqali ularni qulfdan chiqarishingiz mumkin. Qulflangan bobni bosganingizda, kerakli tanga miqdori ko\'rsatiladi. Agar qilmasangiz';

  @override
  String get kaderiniSec => 'TAQDIRINGIZNI TANLA';

  @override
  String bildirimKaydetmeHatasiE(Object e) {
    return 'Bildirishnomani saqlash xatosi: $e';
  }

  @override
  String get yazarBulunamadi => 'Muallif topilmadi.';

  @override
  String get diplomatikBirSekildeCozum =>
      'Men diplomatik yo‘l bilan yechim topaman';

  @override
  String userProfileSyncError(Object e) {
    return '❌ Foydalanuvchi profilini sinxronlash xatosi: $e';
  }

  @override
  String get hizliEmojiEkle => 'Tez emoji qo\'shing:';

  @override
  String get latestversion => 'oxirgi versiya';

  @override
  String get buKanalUygulamaIci =>
      'Bu kanal ilova ichidagi ogohlantirishlar uchun.';

  @override
  String get kilicDogrudanVeGuclu =>
      'Qilich - to\'g\'ridan-to\'g\'ri va kuchli';

  @override
  String errorLoadingUserProfile(Object e) {
    return '❌ Foydalanuvchi profilini yuklashda xatolik yuz berdi: $e';
  }

  @override
  String get suresiz => 'Cheksiz';

  @override
  String get duyurular => 'E\'lonlar';

  @override
  String get bilinmeyenYazar => 'Noma\'lum muallif';

  @override
  String get profilSayfanizdanVeyaKesfet =>
      'O\'qish ro\'yxatlarini profil sahifangizdan yoki \"O\'rganish\" bo\'limidan yaratishingiz mumkin. Siz tematik ro\'yxatlarni tayyorlashingiz va ularni boshqa foydalanuvchilar bilan baham ko\'rishingiz mumkin (masalan,';

  @override
  String get gizliSehir => 'Yashirin shahar';

  @override
  String get toUpdateYourUsername =>
      'foydalanuvchi nomi, bio, profil rasmi va muqova rasmini yangilash uchun.';

  @override
  String calculatedpriceperchapterwithdiscountCoin(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount tanga';
  }

  @override
  String get agaclarinArasindanGelenTuhaf =>
      'Daraxtlardan kelayotgan g\'alati tovushlar sizni qo\'rqitadi. Nima qilasiz?';

  @override
  String get kesfetCodex => 'Kashf qilish - Kodeks';

  @override
  String get cevriliyor => 'Tarjima qilinmoqda...';

  @override
  String rawcoinsearnedCoins(Object rawCoins, Object rawCoinsEarned,
      Object rawCoinsMoedas, Object rawCoinsVerdiente) {
    return '$rawCoinsEarned tangalar';
  }

  @override
  String fiyatCurrencysym1(String currencySym) {
    return 'Narxi ($currencySym)';
  }

  @override
  String get grossCoins => 'yalpi tangalar';

  @override
  String get linkDeRedefinicoEnviado =>
      'E-pochta orqali qayta aniqlash havolasi. Tasdiqlash yoki spam.';

  @override
  String get sevdikleriyleHuzurluBirYasamla =>
      'Yaqinlaringiz bilan tinch hayot';

  @override
  String get immersifKaydirma => 'Immersive Shift';

  @override
  String get platformPayi30 => 'Platformaning ulushi (30%)';

  @override
  String vcurrentversionVlatestversion(
      String currentVersion, String latestVersion) {
    return 'v$currentVersion → v$currentVersion';
  }

  @override
  String l10nfirstappearanceFirstappearance(
      Object firstAppearance, Object l10n) {
    return '$l10n.Birinchi ko\'rinish: $l10n';
  }

  @override
  String get issizSahil => 'Cho\'l qirg\'oq';

  @override
  String profilepiccurrentuserid(Object currentUserId) {
    return 'profil_rasm_$currentUserId';
  }

  @override
  String get kagit => '📄 Qog\'oz';

  @override
  String get ozetHizliAksiyon => 'Xulosa va tezkor harakat';

  @override
  String get profilEkraninizda => 'Profilingiz ekranida';

  @override
  String get enCokBegeniAlan => 'ENG YOQGAN MUALTARLAR';

  @override
  String hivecacheservicekeyprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyProfile$HiveCacheService';
  }

  @override
  String get topluMesaj => 'Ommaviy xabar';

  @override
  String get ask => '#sevgi';

  @override
  String titleYonetCodex(Object title, Object titolo) {
    return '$title - Boshqarish - Kodeks';
  }

  @override
  String get silindi => ']!) (O‘chirildi)';

  @override
  String get etkilesim => 'O\'zaro ta\'sir';

  @override
  String valtrimKesfetCodex(Object val) {
    return '$val.trim() - Discover - Codex';
  }

  @override
  String get matchprofile => 'matchProfile';

  @override
  String get yayinlanmisBirHikayenizBulunmuyor =>
      'Sizda nashr etilgan hikoya yo\'q. Kodi ham mustaqil';

  @override
  String get butonunuKullanarakDilediginizYazari =>
      'Tugma yordamida istalgan muallifni taklif qilishingiz mumkin.';

  @override
  String get platformOzeti => 'PLATFORM XULOSASI';

  @override
  String get sessizOkumaOdasiSilent => 'Jim o\'qish zali (Silent Lounge)';

  @override
  String merhabaBenCharacternameBu(Object characterName) {
    return 'Salom, men ${characterName}man. Bu mening ovozim.';
  }

  @override
  String get profilAyarlarDilBolumunden =>
      'Siz ilova tilini turk, ingliz yoki boshqa qoʻllab-quvvatlanadigan tillar oʻrtasida Profil > Sozlamalar > Til boʻlimida oʻzgartirishingiz mumkin.';

  @override
  String get kesifAkisi => 'Discovery Stream';

  @override
  String get str14GunlukOkumaGrafigi => '14 kunlik o\'qish jadvali';

  @override
  String get marsGunlukleri => 'Mars yilnomalari';

  @override
  String get ruscaRu => 'Rus (RU)';

  @override
  String get str2534Yas => '25-34 yosh';

  @override
  String get sikSorulanSorular => 'Tez-tez so\'raladigan savollar';

  @override
  String get sicakKumlarVeUcsuz =>
      'Issiq qumlar va cheksiz dengiz... Ufqda siluet bor.';

  @override
  String get toplamOkunma => 'Jami o\'qishlar';

  @override
  String genderprofiledata(Object profileData) {
    return '- jinsi=$profileData![';
  }

  @override
  String get yazaraAboneOlabilmekIcin =>
      'Muallifga obuna bo\'lish uchun Codex mobil ilovasi orqali obuna bo\'ling.';

  @override
  String get tiktokKullaniciAdi => 'TikTok foydalanuvchi nomi';

  @override
  String get kapali => 'Yopiq';

  @override
  String get kapakResmiIcin169 =>
      'Muqova tasviri uchun 16:9 nisbatda (Keng ekran) (masalan: 1920x1080px) yuqori aniqlikdagi tasvirni tanlash tavsiya etiladi.';

  @override
  String get emelKadin => 'Emel (ayol)';

  @override
  String get esyazar => 'Hammuallif';

  @override
  String get profilepic => 'profil rasmi';

  @override
  String failedToUpdateUser(Object e) {
    return 'CompleteProfileScreen foydalanuvchi hisoblagichini yangilab bo‘lmadi: $e';
  }

  @override
  String get onYourProfileScreen => 'Profil ekranida ga teging';

  @override
  String akisOnerisiOkurlarinCompletionrate(
      Object completion,
      Object completionPercentuale,
      Object completionRate,
      Object completionTasa,
      Object completionTaux,
      Object completionTaxa) {
    return 'Streaming tavsiyasi: %$completionRate kitobxon kitobni oxirigacha o‘qidi. Birinchi boblarda jarlikni (qiziqish elementi) stavkalarini kuchaytirishingiz mumkin.';
  }

  @override
  String get yeniEklenenler => 'Yangi qo\'shilgan';

  @override
  String get insiraSeuEmailPara =>
      'Qayta aniqlash uchun havolani olish uchun elektron pochta manzilini kiriting.';

  @override
  String get authorsCanConvertA =>
      'Mualliflar o\'zlarining qulflangan bo\'limlaridan tanga daromadining bir qismini haqiqiy pulga aylantirishlari mumkin. Wallet ekranida siz yalpi daromadingiz, soliq imtiyozlari va sof daromadingizni ko\'rishingiz mumkin. Minimal chegaraga erishganingizdan so\'ng, siz pulni olish uchun ariza yuborishingiz mumkin.';

  @override
  String get enCokYorumAlan => 'ENG ENG MUHTARIB MUALAFLAR';

  @override
  String get abonelik => 'OBUNA';

  @override
  String get tekrarGonderSecondss => 'Qayta yuborish (soniyalar)';

  @override
  String get appleAppStoreGuvenli =>
      'Apple App Store xavfsiz toʻlovi (StoreKit)';

  @override
  String get cince => '🇨🇳 xitoycha (yǎng)';

  @override
  String tebriklerWidgetstorytitleHikayesininResmi(Object widget) {
    return 'Tabriklaymiz! Siz $widget.storyTitle rasmiy farishta investoriga aylandingiz!';
  }

  @override
  String get okumakIcinGirisYapin => 'O\'qish uchun tizimga kiring';

  @override
  String get yayindanAl => 'Qabul qilish';

  @override
  String get oglu => 'o\'g\'lim';

  @override
  String get stratejikOyunlarOynarim => 'Men strategik o\'yinlar o\'ynayman';

  @override
  String tokenHatasiE(Object e) {
    return 'Token xatosi: $e';
  }

  @override
  String coins(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get herKarakterIcinFarkli =>
      'Har bir belgi uchun boshqa ovozni tanlang. TTS o\'qish paytida dialoglar avtomatik ravishda juftlashtirilgan ovoz bilan o\'qiladi.';

  @override
  String get kizi => 'qizi';

  @override
  String get hazirDegradeTemalari => 'Tayyor gradient mavzular';

  @override
  String paragraphslengthParagraf(Object paragraphs) {
    return '$paragraphs.uzunlik bandi';
  }

  @override
  String kutuphaneIslemiHatasiE(Object e) {
    return 'Kutubxonada ishlash xatosi: $e';
  }

  @override
  String get ayarlarCodex => 'Sozlamalar - Codex';

  @override
  String get eYukselterekNetGelirinizi =>
      'O\'sish orqali sof daromadingizni 60% ga oshiring';

  @override
  String get telifSecin => 'Mualliflik huquqini tanlang';

  @override
  String get anaKategori => 'Asosiy toifa';

  @override
  String l10nmarathonwords(Object l10n) {
    return '$l10n.marathonWords';
  }

  @override
  String get ornekYeniBolumlere1 =>
      'Misol: yangi epizodlarga 1 hafta erta kirish, qahramon nomini berish huquqi...';

  @override
  String kurCekmeHatasiE(Object e) {
    return 'Valyuta kursini olishda xatolik: $e';
  }

  @override
  String platformHatasiMuzikE(Object e) {
    return 'Platforma xatosi (musiqa): $e';
  }

  @override
  String get profilecheckwrapperInitializationTimedOut =>
      '⏳ ProfileCheckWrapper: ishga tushirish 15 soniyadan keyin tugadi';

  @override
  String get seceneginiKullaninEngellediginizKullanicilar =>
      'Variantdan foydalaning. Siz bloklagan foydalanuvchilarni Sozlamalar > Bloklangan foydalanuvchilar orqali boshqarish mumkin.';

  @override
  String get okunmaOrani => 'O\'qish darajasi';

  @override
  String get brutKazanc => 'Yalpi daromad';

  @override
  String get amerikaBirlesikDevletleri => 'Amerika Qo\'shma Shtatlari';

  @override
  String get kullaniciAdinizi2Haftada =>
      'Foydalanuvchi nomingizni har 2 haftada o\'zgartirishingiz mumkin. Eski ismingizni 2 hafta ichida qaytarib olishingiz mumkin.';

  @override
  String get cormorantGaramond => 'Kormorant Garamond';

  @override
  String bildirimServisiHatasiE(Object e) {
    return 'Bildirishnoma xizmati xatosi: $e';
  }

  @override
  String get epostaBasariylaDogrulandi =>
      'Elektron pochta muvaffaqiyatli tasdiqlandi!';

  @override
  String get kufur2 => 'qasam ichish2';

  @override
  String get telifHakki => 'MULLIK HUQUQI';

  @override
  String get konumSehir => 'Manzil / shahar';

  @override
  String get gorselYuklenemedi => 'Rasm yuklanmadi';

  @override
  String get henuzYayinlanmisVeyaKayitli =>
      'Hali hech qanday epizod chiqarilmagan yoki yozib olinmagan';

  @override
  String completeprofilescreenCheckRequirementsFailed(Object e) {
    return '⏳ CompleteProfileScreen: tekshirish talablari bajarilmadi yoki vaqti tugadi: $e';
  }

  @override
  String get tartismalarCodex => 'Munozaralar - Kodeks';

  @override
  String get yazarlikAraclari => 'YOZISH ASOBOTLARI';

  @override
  String get kapi => 'eshik';

  @override
  String get birArkadasinSeniHayal =>
      'Do\'stingiz sizni xafa qildi. Nima qilsangiz ham?';

  @override
  String get okurunSecimineGoreVaracagi =>
      'O\'quvchining xohishiga ko\'ra 2 xil oxirini yozing.';

  @override
  String get coinSales => 'Tangalar va sotish';

  @override
  String get ucretsizEser => 'Erkin ish';

  @override
  String hataOlustuE1(Object e) {
    return 'Xato yuz berdi: $e';
  }

  @override
  String get dahaSonraTekrarGorusmek => 'Keyinroq ko\'rishguncha! 👋';

  @override
  String get iletisim => 'Aloqa';

  @override
  String fotografYuklemeHatasiE(Object e) {
    return 'Rasmni yuklashda xato: $e';
  }

  @override
  String get telifHakkiLisansi => 'Mualliflik huquqi litsenziyasi';

  @override
  String get muzikBittiVeDurdu => 'Musiqa tugadi va to\'xtadi.';

  @override
  String get altMenudeki => 'Pastki menyuda';

  @override
  String heropremiumstoryid(Object historia, Object storia, Object story) {
    return 'qahramon_premium_$story.id';
  }

  @override
  String get linkZumZurucksetzenAn =>
      'Link zum Zurücksetzen va elektron pochta jo\'natmalari. Bitte Spam-Ordner prüfen.';

  @override
  String get bilinmeyenKullanici => 'Noma\'lum foydalanuvchi';

  @override
  String get seninleEtkilesimeGecti => 'siz bilan muloqot qildi';

  @override
  String tarihformatdatedata1(Object formatDate) {
    return 'SANA: $formatDate(ma\'lumotlar[';
  }

  @override
  String get str1317Yas => '13-17 yosh';

  @override
  String get butonunaTiklayarakHikayeyiKutuphanenize =>
      'Siz tugmani bosish orqali hikoyani kutubxonangizga qo\'shishingiz mumkin. Kutubxonangiz ikki qismdan iborat: oʻqish roʻyxati (siz saqlagan hikoyalar) va yuklamalar (oflayn oʻqish uchun yuklab olingan hikoyalar).';

  @override
  String get paraCekmeTalepleri => 'Pul o\'tkazish bo\'yicha so\'rovlar';

  @override
  String get silver1 => 'Kumush';

  @override
  String get basliksiz => 'UNOM YO\'Q';

  @override
  String get enCokBegenilenler => 'ENG YOQGAN';

  @override
  String magazaHatasiResponseerror(Object response) {
    return 'Do\'kon xatosi: $response.error';
  }

  @override
  String get tanitimlar => '🎬 Aktsiyalar';

  @override
  String get ortakYazarAraEkle => 'Hammualliflarni qidirish va qo\'shish';

  @override
  String get yazarlikStudyosu => 'Yozish studiyasi';

  @override
  String get durumuDiplomatikCozmeyeCalisirim =>
      'Vaziyatni diplomatik yo\'l bilan hal qilishga harakat qilaman.';

  @override
  String get ozelLinkBasligi => 'Maxsus havola sarlavhasi';

  @override
  String get okuyucuReaksiyonlariDuygu =>
      'O‘QITUVCHILARNING REAKSIYALARI (HAYYATI)';

  @override
  String profileInitErrorE(Object e) {
    return 'Profilni ishga tushirish xatosi: $e';
  }

  @override
  String get sponsorlukIslemiTamamlanamadiYetersiz =>
      'Homiylik jarayoni tugallanmadi. Pul yetarli boʻlmasligi mumkin.';

  @override
  String get hikayeyiYayinla => 'Hikoyani nashr qilish';

  @override
  String durdurmaHatasiE(Object e) {
    return 'To\'xtatish xatosi: $e';
  }

  @override
  String get yazarTavsiyesi => 'Muallif tavsiyasi';

  @override
  String get henuzBirOrtakYazar => 'Hozircha hammualliflar qo‘shilmagan.';

  @override
  String get abonelikAppStoreUzerinden =>
      'Obuna App Store orqali boshqariladi. Yaroqlilik muddati tugashidan kamida 24 soat oldin bekor qilinmasa, u avtomatik ravishda yangilanadi.';

  @override
  String get maraton => 'marafon';

  @override
  String get characterdescription => 'belgi tavsifi';

  @override
  String get karakterEskiSatoyaGirmeli =>
      'Belgi eski qal\'aga kirishi yoki o\'rmonga qochishi kerakmi?';

  @override
  String get ilkMesajiGondererekSohbeti =>
      'Birinchi xabarni yuborish orqali suhbatni boshlang!';

  @override
  String get uykudanOnceSurukleyiciGizem =>
      'Uxlashdan oldin qiziqarli sir va triller hikoyalari';

  @override
  String get yayinlananHikayeler => 'Chop etilgan hikoyalar';

  @override
  String get newprofileimage => 'newProfileImage';

  @override
  String adimcurrentstep13(Object currentStep) {
    return 'Qadam $currentStep + 1/3';
  }

  @override
  String get seceneginiKullaninAlintinizHikaye =>
      'Variantdan foydalaning. Sizning taklifingiz hikoya qopqog\'i bilan zamonaviy vizual tarzda yaratiladi va siz uni ijtimoiy tarmoqlarda baham ko\'rishingiz mumkin.';

  @override
  String get cokDilliDuyuruSistemi => 'Ko\'p tilli e\'lon tizimi';

  @override
  String get okumaDeneyiminiziBirUst =>
      'O\'qish tajribangizni keyingi bosqichga olib chiqing';

  @override
  String storiesHikayefmtfollowersTakipci(Object fmt, Object stories) {
    return '$stories Hikoya • $stories(kuzatuvchilar) Obunachilar';
  }

  @override
  String get hizliAtlanan => '⚡ Tez oʻtkazib yuborish';

  @override
  String get profilCodex => 'Profil - Codex';

  @override
  String get estetikOkumaTemalariPastel =>
      'Estetik o\'qish mavzulari va pastel rejimlari';

  @override
  String usernameprofiledata(Object profileData) {
    return '- foydalanuvchi nomi=$profileData![';
  }

  @override
  String get eserUcretlendirmeAyarlari => 'Ish haqini belgilash sozlamalari';

  @override
  String get askinBinbirTonu => 'Sevgining ming soyalari';

  @override
  String get fransizcaFr => 'Fransuz (FR)';

  @override
  String get kaldir => 'O\'chirish';

  @override
  String selectedlanguageVitrindekiKitapSayisi(String lang, int count) {
    return '[$lang] Vitrina: $lang / 5';
  }

  @override
  String get premiumprovider => 'premiumProvider';

  @override
  String get secenekA => 'Variant A';

  @override
  String get incele => 'Ko‘rib chiqish';

  @override
  String get enviamosUmLinkDe =>
      'Elektron pochta orqali tekshirish uchun havola. Tasdiqlash sua caixa de entrada (e makaron de spam) va hech qanday havola.';

  @override
  String get tartismalarToplulukUyelerininHikayeler =>
      'Munozaralar - bu forum maydoni bo\'lib, unda jamoa a\'zolari hikoyalar yoki umumiy mavzular haqida yozishlari mumkin. Siz postlar yaratishingiz, fikr bildirishingiz, yoqtirishingiz va boshqalarning postlariga qo\'shilishingiz mumkin.';

  @override
  String get haftaninEnIyileri => 'HAFTANING ENG YAXSHILARI';

  @override
  String get acikTema => 'Mavzuni ochish';

  @override
  String get turkiye => 'Turkiya';

  @override
  String get sesli => 'QATLI';

  @override
  String get tuzagaDustugunuSanmistinAma =>
      'Siz tuzoqqa tushib qolgan deb o\'ylagansiz, lekin o\'zingizni rivojlangan er osti shahrida ko\'rdingiz...';

  @override
  String get ispremiumonly => 'Faqat Premium';

  @override
  String get enAktifAksam => 'Eng faol: Kechqurun';

  @override
  String get gezinmekIcinYonTuslari =>
      'O\'tish uchun o\'q tugmalari / bo\'sh joy';

  @override
  String get narrationBasariylaYuklendi => 'Hikoya muvaffaqiyatli yuklandi!';

  @override
  String userprofilescurrentuseriddatetimenowmillisecondssinceepochjpg(
      Object DateTime, Object currentUserId_) {
    return 'user_profiles/$currentUserId_$currentUserId_.now().millisecondsSinceEpoch.jpg';
  }

  @override
  String gorselSecmeHatasiE(Object e) {
    return 'Rasm tanlashda xato: $e';
  }

  @override
  String get topluSistemMesaji1 => 'YUMMA TIZIM XABARI';

  @override
  String paragraphslastactiveparagraphdropoffs(Object lastActiveParagraph) {
    return 'paragraflar.$lastActiveParagraph.dropOffs';
  }

  @override
  String get zamanyolculugu => 'TimeTravel';

  @override
  String configDinlemeHatasiE(Object e) {
    return 'Sozlash tinglash xatosi: $e';
  }

  @override
  String markerEklendiformattimerecordingseconds(Object formatTime) {
    return 'Marker qo\'shildi: $formatTime(_recordingSeconds)';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningLoading =>
      '🎨 [DIAGNOSTIK] ProfileCheckWrapper -> Qaytish yuklash iskalasi';

  @override
  String get kullaniciDilDagilimi => '🌐 FOYDALANUVCHI TILINI TARQATISH';

  @override
  String get hikayeninBirSonrakiBolumunde => 'Hikoyada keyin nima bo\'ladi?';

  @override
  String get yazarAbonelikSistemineKatilip =>
      'Siz mualliflik obuna tizimiga qo\'shilishingiz va o\'quvchilaringizdan yordam olish uchun arizangizni yuborishingiz mumkin. Sizning arizangiz administratorlar tomonidan ko\'rib chiqiladi.';

  @override
  String get bagimsizCody => 'Mustaqil Kodi';

  @override
  String konumHatasiE(Object e) {
    return 'Joylashuv xatosi: $e';
  }

  @override
  String get isiHaritasiIcinHenuz =>
      'Issiqlik xaritasi uchun hali e\'lon qilingan bo\'lim yo\'q.';

  @override
  String get sifreSifirlamaBaglantisiEmail =>
      'Parolni tiklash havolasi elektron pochtaga yuborildi. Kiruvchi quti va spam jildini tekshiring.';

  @override
  String get yazmayaDevamEtmekIcin => 'Yozishni davom ettirish uchun bosing';

  @override
  String get yorumunuBegendi => 'sharhingiz yoqdi.';

  @override
  String get studyoAraclari => 'Studiya vositalari';

  @override
  String get karanlikYaklasiyorHazirlikliOlmalisin =>
      'Zulmat keladi, siz tayyor bo\'lishingiz kerak.';

  @override
  String get turkce => '🇹🇷 Turkcha';

  @override
  String get yeniKoleksiyonOlustur => 'Yangi kolleksiya yaratish';

  @override
  String get tebriklerOrmaninDerinliklerindeKayip =>
      'Tabriklaymiz! Yo\'qolgan xazinani o\'rmondan topdingiz va boyib ketdingiz.';

  @override
  String get yazarAbonesi => 'MUALOR OBUNACHI';

  @override
  String get engellemekIstediginizKullanicininProfil =>
      'Siz bloklamoqchi bo\'lgan foydalanuvchining profil sahifasiga va menyudan o\'ting';

  @override
  String get ozelLinkUrl => 'Maxsus havola URL';

  @override
  String kutuphaneKontrolHatasiE(Object e) {
    return 'Kutubxonani tekshirish xatosi: $e';
  }

  @override
  String get str1Bolum1 => '1-qism';

  @override
  String get firebaseBaslatilamadiAuthAtlaniyor =>
      'Firebase-ni ishga tushirib bo‘lmadi - autentifikatsiya o‘tkazib yuborilmoqda';

  @override
  String gonderiniAlintiladiContent(Object content) {
    return '] sizning postingizdan iqtibos keltirdi: $content';
  }

  @override
  String get arabulucuHerkesMutluOlsun => 'Vositachi - hamma baxtli bo\'lsin';

  @override
  String get turkceAhmetemel => 'Turkcha (Ahmet/Emel)';

  @override
  String get codexKullanimKosullariVe =>
      'Kodeksdan foydalanish shartlari va hamjamiyat ko\'rsatmalari.';

  @override
  String get coinGelir => 'Tanga va daromad';

  @override
  String get devamEtmekIcinRecord => 'Davom etish uchun yozib oling.';

  @override
  String get hazirlaniyor => 'Tayyorlanmoqda...';

  @override
  String get moderasyonBasvuru => 'MODERATSIYA VA ILOVA';

  @override
  String get codexAiLetsYou =>
      'Codex AI sizga sun\'iy intellekt yordamida hikoya qahramonlari bilan suhbatlashish imkonini beradi. AI modeli (Codex AI 2B) toʻliq qurilmangizda ishlaydi, internetga ehtiyoj sezmaydi va maʼlumotlaringiz hech qachon telefoningizni tark etmaydi. Hikoya tafsilotlari sahifasidan qahramon chatiga kiring.';

  @override
  String get iniKesfet => 'Kashf qiling';

  @override
  String get platformIstatistikleri => 'Platforma statistikasi';

  @override
  String get charactername => 'belgi nomi';

  @override
  String get hesabiniziKaliciOlarakSilin =>
      'Hisobingizni butunlay o\'chirib tashlang. Bu amalni ortga qaytarib bo‘lmaydi.';

  @override
  String get sadeceAbonelerIcin => 'Faqat obunachilar uchun';

  @override
  String get buyuBilgiGuctur => 'Sehr - bilim kuchdir';

  @override
  String get originalSerisiHikayelerindeBazi =>
      'Original seriya hikoyalaridagi ba\'zi boblar qulflangan bo\'lishi mumkin. Ushbu bo\'limlarni tangalar sarflash orqali ochishingiz mumkin. Qulflangan qismni bosganingizda, kerakli miqdordagi tangalar ko\'rsatiladi. Agar mablagʻingiz yetarli boʻlmasa, Coin Store’ga tashrif buyuring\\';

  @override
  String get ilgiAlanlariTurler => 'Qiziqishlar va janrlar';

  @override
  String get ozelAbonelikSistemiIle =>
      'Maxsus obuna tizimi bilan daromad olishni boshlang.';

  @override
  String storytitleCodexIleOlusturuldu(Object storyTitle) {
    return '📖 $storyTitle — Codex bilan yaratilgan';
  }

  @override
  String toplamSortedentrieslengthFarkliDil(Object sortedEntries) {
    return 'Jami $sortedEntries.uzunligi Turli Til';
  }

  @override
  String get firstappearance => 'birinchi ko\'rinish';

  @override
  String get kalabaliklaraIlhamVerdigini => 'Olomonni ruhlantirish';

  @override
  String get toplamOkunma1 => 'JAMI O\'QISh';

  @override
  String get secenekEklenmemisYolKesik =>
      'Hech qanday parametr qoʻshilmagan (tugʻin)';

  @override
  String get oGeceSokakLambalari1 =>
      'O\'sha kechada ko\'cha chiroqlari o\'chmasdi. Ammo zulmat har qachongidan ham keskinroq edi.';

  @override
  String get ask1 => 'sevgi';

  @override
  String get hikayenizeCarpiciBirIsim => 'Hikoyangizga ajoyib nom bering';

  @override
  String usernameIcinOzelMesaj(Object userName) {
    return '$userName UCHUN MAXSUS XABAR';
  }

  @override
  String get henuzBirBolumYok => 'Hali hech qanday bo\'lim yo\'q';

  @override
  String l10narabic(Object l10n) {
    return '🇸🇦 $l10n.arab';
  }

  @override
  String get mesajlarCodex => 'Xabarlar - Codex';

  @override
  String get kullaniciAdiHandle => 'Foydalanuvchi nomi (@handle)';

  @override
  String get appStoreUzerinden => 'App Store orqali';

  @override
  String get anaKarakterler => 'ASOSIY HARAKTERLAR';

  @override
  String selectedgiftcostCoin(Object selectedGift) {
    return '$selectedGift!.narxi tanga';
  }

  @override
  String get baslik => 'TITLE *';

  @override
  String yazarSonrakiBolumuEn(Object poll) {
    return 'Muallif eng ko\'p ovoz to\'plagan variantga ko\'ra keyingi bobni yozadi! ($poll.totalVotes berilgan ovozlar)';
  }

  @override
  String get efektlerUygulaniyor => 'Effektlar qo\'llaniladi...';

  @override
  String get muzikManuelOlarakDurduruldu => 'Musiqa qo\'lda to\'xtatildi.';

  @override
  String get okuyuculariCezbedecekKisaBir =>
      'O\'quvchilarni jalb qiladigan qisqacha tavsif yozing. Bu sizning hikoyangiz uchun ko\'rgazma matni ...';

  @override
  String get hikayeTaslagaAlindi => 'Hikoya chizilgan';

  @override
  String hataEmessage(Object e) {
    return 'Xato: $e.xabar';
  }

  @override
  String get motorBaslatilamadi => '(Dvigatel ishga tushmadi)';

  @override
  String get icgudumeGuvenirim => 'Men instinktga ishonaman';

  @override
  String coincostCoinIleKilidi(Object coinCost) {
    return '$coinCost tanga bilan qulfni oching';
  }

  @override
  String get kahramaninZihninden => 'QAHRAMON ongidan';

  @override
  String get enCokOkunanlar => 'ENG KO\'P O\'QILGAN';

  @override
  String get birKullanici => 'foydalanuvchi';

  @override
  String get evetYazarOlarakBolumlerinize =>
      'Ha! Muallif sifatida siz bo\'limlaringizga ovozli eslatmalarni qo\'shishingiz mumkin. O\'quvchilar bobni o\'qish paytida muallifning ovozli yozuvini tinglashlari mumkin. Bu xususiyat kitobxon va yozuvchi rishtalarini mustahkamlaydi.';

  @override
  String get fransizcaFrancais => '🇫🇷 Fransuz (Fransa)';

  @override
  String configYuklemeHatasiE(Object e) {
    return 'Konfiguratsiyani yuklash xatosi: $e';
  }

  @override
  String get populerYazarlar => 'Mashhur mualliflar';

  @override
  String get yeniKurgulariniYazBolumlerini =>
      'Yangi fantastika, to\'g\'ridan-to\'g\'ri boblar yozing va o\'quvchilaringizni ko\'paytiring.';

  @override
  String yorumHatasiE(Object e) {
    return 'Fikr xatosi: $e';
  }

  @override
  String get tutkuluAsklarUnutulmazKarsilasmalar =>
      'Ehtirosli sevgilar, unutilmas uchrashuvlar va kuchli his-tuyg\'ular';

  @override
  String get premiumOnly => 'Faqat Premium';

  @override
  String get seniEnIyiTanimlayan =>
      'Qaysi xususiyat sizni yaxshiroq belgilaydi?';

  @override
  String get uyeliginizAktif => 'Sizning aʼzoligingiz faol';

  @override
  String get cografiKonum => 'GEOGRAFIK JOYINI';

  @override
  String get kararNoktasi => 'QAROR NOKTA';

  @override
  String get example1WeekEarly =>
      'Misol: bo\'limlarga 1 hafta erta kirish, personajlarni nomlash huquqi...';

  @override
  String get mesajlasmayaBaslamakVeyaYeni =>
      'Xabar yozishni boshlash yoki yangi suhbat ochish uchun chap paneldan foydalaning.';

  @override
  String get editorunVitrini => 'MUHARRIRLIK VITRINI';

  @override
  String get paylastiginBirSeyiBegendi => 'siz baham ko\'rgan narsa yoqdi';

  @override
  String get buKullaniciylaEtkilesimeGecemezsiniz =>
      'Siz bu foydalanuvchi bilan muloqot qila olmaysiz.';

  @override
  String get str0Coin => '] ?? 0 tanga';

  @override
  String countKullaniciPercentagetostringasfixed1(
      Object conta, Object contar, Object count, Object percentage) {
    return '$count foydalanuvchilar (%$count.toStringAsFixed(1))';
  }

  @override
  String get yardimCagir => 'yordamga qo\'ng\'iroq qiling';

  @override
  String get buyuluKralliklarEjderhalarVe =>
      'Sehrli shohliklar, ajdarlar va afsonaviy sayohatlar';

  @override
  String get bolumBitirmeOrani => 'Kafedrani tugatish darajasi';

  @override
  String get yetersiz => 'YETAMIZ';

  @override
  String get alintiBegeni => 'Iqtibos / Like';

  @override
  String get sonAktiviteler => 'SO‘NGGI FAOLIYATLAR';

  @override
  String get codexOrijinal => 'KODEKS ORIGINAL';

  @override
  String get ingiltere => 'Angliya';

  @override
  String get dogrulanmisYazarRozetiAlarak =>
      'Tasdiqlangan muallif nishonini olish orqali ishonchingizni oshiring.';

  @override
  String get gunlukOkuma => 'Kundalik o\'qish';

  @override
  String get kullanicilariUygulamayaCekmekIcin =>
      'Foydalanuvchilarni ilovaga jalb qilish uchun kulgichlar bilan qiziqarli bildirishnomalarni yuboring.';

  @override
  String get bolumSonunaOkuyucularinOy =>
      'O\'quvchilar ovoz berishi mumkin bo\'lgan bo\'lim oxirida so\'rovnomani qo\'shing.';

  @override
  String metinCikarmaHatasiE(Object e) {
    return 'Matnni chiqarish xatosi: $e';
  }

  @override
  String cikisHatasiE(Object e) {
    return 'Chiqish xatosi: $e';
  }

  @override
  String get yasDagilimi => '🎂 YOSH BO\'YICHA TARQATISH';

  @override
  String gelirOnerisiDonusumOraniniz(Object conversionRate) {
    return 'Daromad bo‘yicha maslahat: Sizning konversiya darajasi $conversionRate.toStringAsFixed(1)%! Har bir epizod uchun tanga narxi: 5';
  }

  @override
  String premiumStatusCheckFailed(Object e) {
    return 'Premium holat tekshirilmadi: $e';
  }

  @override
  String get cinsiyetDagilimi1 => '👥 JINSIY TARQATISH';

  @override
  String get birKullanici1 => 'Foydalanuvchi';

  @override
  String get henuzBirMesajlasmaGecmisi =>
      'Hozircha xabar almashish tarixi mavjud emas.';

  @override
  String fcmListenerHatasiE(Object e) {
    return 'FCM tinglovchisi xatosi: $e';
  }

  @override
  String get normalBolumUcreti => 'Oddiy bo\'lim to\'lovi';

  @override
  String get hikayeAciklamasiHenuzEklenmemis =>
      'Hikoya tavsifi hali qo\'shilmagan.';

  @override
  String get sesNetlestirme => 'Ovozli tushuntirish';

  @override
  String kapakResmiSecmeHatasi(Object e) {
    return 'Muqova rasmini tanlash xatosi: $e';
  }

  @override
  String selectedcollectionslengthKoleksiyonaEkle(Object selectedCollections) {
    return '$selectedCollections.length To\'plamga qo\'shish';
  }

  @override
  String widgetgiftnameGonderildi(Object widget) {
    return '$widget.gift.name Yuborildi!';
  }

  @override
  String get seviyeAtladin => 'SIZ DARAJAGA O\'TGANINGIZ! 🎉';

  @override
  String get birGruptaHangiRolu => 'Guruhda qanday rol o\'ynaysiz?';

  @override
  String get finansMagaza => 'MOLIYA VA DO\'KON';

  @override
  String get sagUstMenudekiCekmece1 =>
      'Yuqori o\'ng menyudagi tortma menyusidagi mavzuni almashtirish tugmasi yordamida Tungi rejim va Kunduzgi rejim o\'rtasida almashishingiz mumkin.';

  @override
  String get enCokTakipciliYazarlar => 'ENG KUZATIB TUGAN MUALTARLAR';

  @override
  String
      applocalizationsofcontextparagraphParagraphindex1Applocalizationsofcontextvoicenoteslabel(
          Object AppLocalizations, Object paragraphIndex) {
    return '$AppLocalizations.of(kontekst)!.paragraf $AppLocalizations! + 1 - $AppLocalizations.of(kontekst)!.voiceNotesLabel';
  }

  @override
  String get bolumunuHediyeEtti => 'U o\'z qismini sovg\'a qildi!';

  @override
  String get firtinaHerSeyiYok =>
      'Bo\'ron hamma narsani vayron qildi. Siz endi bu orolning yangi hukmdorisiz...';

  @override
  String buHarikaInteraktifHikayeyi(Object storyTitle) {
    return 'Codex ilovasida ushbu ajoyib interaktiv hikoyani o\'qing: $storyTitle';
  }

  @override
  String get akisKayip => 'Oqim va yo\'qotish';

  @override
  String trendGetirmeHatasiE(Object e) {
    return 'Trendni olish xatosi: $e';
  }

  @override
  String get henuzBirBiyografiEklenmemis => 'Biografiya hali qo\'shilmagan.';

  @override
  String get coinprice => 'tanga narxi';

  @override
  String get sonYildizGemisi => 'Oxirgi yulduz kemasi';

  @override
  String get iyiBirBaslikVe =>
      'Yaxshi sarlavha va xulosa o\'quvchini 60% ko\'proq jalb qiladi. Qisqa va qiziqarli yozing.';

  @override
  String get profileimg => 'profileImg';

  @override
  String get ozgurluk => 'erkinlik';

  @override
  String get cikarsanizKaydinizSilinecekEmin =>
      'Agar siz ketsangiz, ro\'yxatdan o\'tish o\'chiriladi. Ishonchingiz komilmi?';

  @override
  String get profilinizdeVeYorumlarinizdaOzel =>
      'Profilingiz va sharhlaringizda maxsus premium nishoni paydo bo\'ladi.';

  @override
  String get isvicre => 'Shveytsariya';

  @override
  String bolumDocid(Object doc) {
    return '$doc.id bo\'limi';
  }

  @override
  String get enCokYorumlananlar => 'ENG KO\'P MUHAMMED';

  @override
  String get kizilGezegendeYasaminIlk =>
      'Qizil sayyorada hayotning birinchi qadamlari.';

  @override
  String get azaz09cgiosucgiosu => '#[a-zA-Z0-9çgöşüÇĞİÖŞÜ]+';

  @override
  String chatOlusturmaHatasiE(Object e) {
    return 'Chat yaratish xatosi: $e';
  }

  @override
  String get buBolgeHakkindaHenuz =>
      'Bu mintaqa haqida hali batafsil xronika yoki tushuntirish yo\'q.';

  @override
  String get yukle => 'Yuklash';

  @override
  String get efsaneOlarakHatirlananBir =>
      'Afsona sifatida eslangan qahramon bilan';

  @override
  String get hataOlustu1 => 'Xatolik yuz berdi:';

  @override
  String get sifirdanBaslayabilirVeyaHazir =>
      'Siz noldan boshlashingiz yoki bizning tayyor shablonimiz yordamida bir necha soniya ichida hikoyangizni sozlashingiz mumkin.';

  @override
  String get girisYapKayitOl => 'Kirish / Ro\'yxatdan o\'tish';

  @override
  String onPlandaMesajAlindi(Object message) {
    return 'Oldindan olingan xabar: $message.xabarnoma?.title';
  }

  @override
  String get odayiYenidenAdlandir => 'Xona nomini oʻzgartirish';

  @override
  String get onemliBilgilendirme => '⚠️ MUHIM MA\'LUMOT';

  @override
  String get isimsizDugum => 'Nomsiz tugun';

  @override
  String diffindays30AyOnce(Object diff) {
    return '$diff.inDays ~/ 30 oy oldin';
  }

  @override
  String get hesapSifreniziGuvenliBir =>
      'Hisobingiz parolini xavfsiz yangilang.';

  @override
  String get henuzOkumaGecmisinizYoknbir =>
      'Sizda hali oʻqish tarixi yoʻq.\\nHikoya oʻqishni boshlang!';

  @override
  String bolumI11(Object i) {
    return '$i bo\'limi + 1';
  }

  @override
  String get riskliTerkNoktasi => 'XAVFLI TASHLASH NOKTA';

  @override
  String get gizliGucSessizceHallederim =>
      'Yashirin kuch - men uni jimgina boshqaraman';

  @override
  String get gozleriniActigindaKendiniTanimadigin =>
      'Ko\'zingizni ochganingizda o\'zingizni notanish orolda ko\'rdingiz. Oldinda ikkita yo\'l bor...';

  @override
  String hosGeldinUsername(String userName) {
    return 'Xush kelibsiz, $userName';
  }

  @override
  String googleGirisHatasiE(Object e) {
    return 'Google kirish xatosi: $e';
  }

  @override
  String get cikVeSil => 'Chiqish va o\'chirish';

  @override
  String get codexIkiAnaHikaye =>
      'Codex ikkita asosiy hikoya formatini taklif etadi:\\n\\n• Oddiy hikoya: boblarni anʼanaviy kitob uslubida yozish.\\n• Chat hikoyasi: xabar almashish formatida hikoya qilish (WhatsApp uslubidagi dialog).\\n\\nIkkala formatda boʻlimlarni qoʻshishingiz, tahrirlashingiz va nashr qilishingiz mumkin.';

  @override
  String get codexPremiumMonthlySubscription =>
      'Codex Premium oylik obunasi quyidagilarni ta\'minlaydi:\\n\\n• Reklamasiz tajriba\\n• Har oyda 45 Codex Coins\\n• Profilingiz va sharhlaringizdagi eksklyuziv premium nishoni\\n\\nObuna Google Play orqali boshqariladi.';

  @override
  String get twitterXKullaniciAdi => 'Twitter/X foydalanuvchi nomi';

  @override
  String get bolumSayisi => 'Epizodlar soni';

  @override
  String get kitaplikta => 'kutubxonada';

  @override
  String get okurunYapabilecegi2Farkli =>
      'O\'quvchi qabul qilishi mumkin bo\'lgan 2 xil qarorni sanab o\'ting.';

  @override
  String get yazarOnaylariMaviTik => 'Muallifni tasdiqlash (ko‘k belgi)';

  @override
  String get yayinlananHikaye => 'Nashr etilgan HIKOYA';

  @override
  String get uygulamayiAcanKullanicilaraOzel =>
      'Ilovani ochgan foydalanuvchilarga maxsus e\'lonni ko\'rsatish uchun yuqoriga bosing.';

  @override
  String get yayinlaniyor => 'Chop etilmoqda...';

  @override
  String priceCoinay(Object precio, Object preis, Object prezzo, Object price) {
    return '$price tanga/oy';
  }

  @override
  String get farkliHesaplaGirisYap => 'Boshqa hisob bilan kirish/chiqish';

  @override
  String get buMesajPlatformdakiIstisnasiz =>
      'Ushbu xabar platformadagi barcha foydalanuvchilarga istisnosiz yuboriladi. Iltimos, ehtiyotkorlik bilan foydalaning.';

  @override
  String get zamanDaraliyorGercegiBulabilecek =>
      'Vaqt tugayapti. Haqiqatni topamizmi?';

  @override
  String get yazarStudyosu1 => 'WRITER STUDIO';

  @override
  String get secki => 'TANLASH';

  @override
  String get danismanPlanYaparim => 'Maslahatchi - Men rejalar tuzaman';

  @override
  String get evreninSonKiyisindaDurdugumda1 =>
      'Men koinotning oxirgi chekkasida turganimda, orqaga qaraydigan hech narsa qolmadi. Faqat pichirlash va yorqin xotira.';

  @override
  String sesliNotYuklemeHatasi(Object e) {
    return 'Ovozli eslatmani yuklash xatosi: $e';
  }

  @override
  String get herTurluSoruVe => 'Har qanday savol va takliflar uchun';

  @override
  String get sessizOdadakiOkurlarlaSenkronize =>
      'Yengil yomg‘ir va lofi ritmi sokin xonadagi o‘quvchilar bilan hamohang';

  @override
  String get profilCodex1 => '- Profil - Kodeks';

  @override
  String muzikCalmaHatasiE(Object e) {
    return 'Musiqani tinglash xatosi: $e';
  }

  @override
  String get tapTheCommentIcon =>
      'Bo\'lim haqida fikr yozish uchun o\'qish ekranining pastki qismidagi sharh belgisini bosing. Shuningdek, siz to\'g\'ridan-to\'g\'ri o\'sha bo\'limga ichki sharh qoldirish uchun paragrafni tanlashingiz mumkin.';

  @override
  String dunDateformathmformatdate(Object DateFormat) {
    return 'Kecha $DateFormat.Hm().format(sana)';
  }

  @override
  String get gozDinlendirmeMaviIsik =>
      '👁 Ko\'z dam olish (Moviy yorug\'lik filtri)';

  @override
  String get podcastTarzi => 'podkast uslubi';

  @override
  String get tumHikayeler => 'Barcha hikoyalar';

  @override
  String get baslangic => 'Boshlash';

  @override
  String get kararAnketiEkle => 'Qaror so\'rovini qo\'shing';

  @override
  String get buttonInTheBottom =>
      'Yangi hikoya yaratish uchun pastki menyudagi tugmani bosing. Sarlavha, muqova rasmi, toifa, teglar va belgilar ma\'lumotlarini qo\'shing. Keyin o\'rtasini tanlang';

  @override
  String get dileGoreBildirimGonder => 'TILI BO\'YICHA XABARATNI YUBORISH';

  @override
  String get anaSayfadaVeyaKesfet =>
      'Bosh sahifada yoki O\'rganish bo\'limida hikoyani bosing. Hikoya tafsilotlari sahifasida';

  @override
  String get oGeceSokakLambalari2 =>
      'O\'sha kechada ko\'cha chiroqlari o\'chmasdi. Ammo zulmat har qachongidan ham keskinroq edi...';

  @override
  String get interaktif => 'interaktiv';

  @override
  String get codexYazari => 'Kodeks muallifi';

  @override
  String matchserviceSwipesOkumaHatasi(Object e) {
    return 'MatchService: Swipes-ni o\'qishda xatolik (qoidalarni tekshirish): $e';
  }

  @override
  String get buYazaraAboneOlarak =>
      'Ushbu muallifga obuna boʻlish orqali siz eksklyuziv epizodlar, sahna ortidagi kontent va mualliflar hamjamiyatining imtiyozlariga ega boʻlasiz.';

  @override
  String diffinhourssOnce(Object diff) {
    return '$diff.inHourss oldin';
  }

  @override
  String get comez => 'yangi boshlovchi';

  @override
  String get introduceTuCorreoPara =>
      'Tu correo para recibir un enlace de restablecimiento bilan tanishtiring.';

  @override
  String get dileGoreBildirim => 'Til bo\'yicha bildirishnoma';

  @override
  String get topluAlimdaBolumUcreti => 'Ommaviy xarid uchun bo\'lim to\'lovi';

  @override
  String get fotograf => 'surat';

  @override
  String get donusumOrani => 'Konvertatsiya darajasi';

  @override
  String get kategoriSecin => 'Kategoriyani tanlang';

  @override
  String get netGelirYazaraKalan => 'Sof daromad (muallifda qolgan)';

  @override
  String get sesliAnlatimaSahipBolumlerde =>
      'Ovozli hikoyali boblarda premium audio pleer ochiladi. U karaoke uslubidagi matnni kuzatish, ekvalayzer, xatcho‘plar qo‘yish, tezlikni nazorat qilish, uyqu taymeri va yuklab olish kabi funksiyalarni taklif etadi.';

  @override
  String get geceOkumalari => 'Kecha o\'qishlari';

  @override
  String get ahmetYilmaz => 'Ahmet Yilmaz';

  @override
  String get anExclusiveBadgeAppears =>
      'Profilingiz va sharhlaringizda eksklyuziv nishon paydo bo\'ladi.';

  @override
  String get profileimageurl => 'profileImageUrl';

  @override
  String get thisStoryIsFree =>
      'Bu hikoya bepul. Tangalarni ishlab olishni boshlash uchun sozlamalardagi narxlash parametrlarini o\'zgartiring.';

  @override
  String get kullaniciDuzeltildi => '] foydalanuvchi tuzatdi.';

  @override
  String get buradaHerSeyGorundugunden =>
      'Bu erda hamma narsa ko\'rinadiganidan ancha farq qiladi ...';

  @override
  String get genelBakis => 'UMUMIY KO\'RSATMA';

  @override
  String countKisi(int count) {
    return '$count odamlar';
  }

  @override
  String hataE1(Object e) {
    return 'Xato: $e';
  }

  @override
  String get secenekB => 'Variant B';

  @override
  String get sdedidiyesordubagirdifisildadisoyledisw =>
      '»]\\s*(?:said|so\'radi|baqirdi|pichirladi|dedi)\\s+(\\w+)';

  @override
  String get codexCoin1 => '] CODEX COIN';

  @override
  String get codexCoinsAreThe =>
      'Codex Coins - bu ilova ichidagi virtual valyuta. Siz ularni quyidagi yoʻllar bilan ishlab olishingiz mumkin:\\n\\n• Kunlik kirish\\n• Hikoyalar oʻqish\\n• Chiqib ketish\\n• Yutuq nishonlarini qoʻlga kiritish\\n• Peshqadamlar roʻyxatida yuqori oʻrinni egallash\\n\\nShuningdek, Google Play orqali Coin Store’dan tangalar xarid qilishingiz mumkin.';

  @override
  String get yonetDuzenle => 'Boshqarish va tahrirlash';

  @override
  String get sonSoruSeninHikyen =>
      'Oxirgi savol: Sizning hikoyangiz qanday tugashi kerak?';

  @override
  String get butonunaBasarakOkumayaBaslayabilirsiniz =>
      'Tugmani bosib o\'qishni boshlashingiz mumkin. O\'qish ekranida matn o\'lchamini, shriftni, qator oralig\'ini va o\'qish mavzusini (Yorug\'lik, To\'q, Sepiya, Qog\'oz) o\'zgartirishingiz mumkin.';

  @override
  String get tamamlandi1 => 'yakunlandi';

  @override
  String get takipciler => 'izdoshlar';

  @override
  String get dugum => 'Tugun';

  @override
  String get kendiHikayeniYazmakToplulukla =>
      'O\'z hikoyangizni yozish, hamjamiyat bilan muhokama qilish va boshqalar uchun bizga qo\'shiling.';

  @override
  String get premiumEserinizBulunmuyor => 'Sizda Premium ish yo\'q';

  @override
  String get huzun => '#qayg\'u';

  @override
  String get buyukSavaslarVeZaferler => 'Buyuk janglar va g\'alabalar';

  @override
  String get diagnosticProfilecheckwrapperReturningCompleteprofilescreen =>
      '🎨 [DIAGNOSTIK] ProfileCheckWrapper -> To\'liq profil ekrani qaytarilmoqda';

  @override
  String get takipEt => 'KUZATISH';

  @override
  String get noPremiumStoriesYet => 'Hali premium hikoyalar mavjud emas';

  @override
  String get turkceTr => 'Turkcha (TR)';

  @override
  String get islemler => 'Bitimlar';

  @override
  String get dengeliOkuma => 'MUVOLANTILI O\'QISH';

  @override
  String get gecmisinGolgeleriPesimiziBirakmiyor =>
      'O\'tmishning soyalari bizni kuzatib boradi...';

  @override
  String get ortKalmaSuresi => 'Oʻrtacha Turish davomiyligi';

  @override
  String get kufur1 => 'qasam ichish1';

  @override
  String bolumOptiontext(
      Object optionText, Object optionTexte, Object opzioneTesto) {
    return 'Bo\'lim: $optionText';
  }

  @override
  String get buYazariDestekleyerekDaha =>
      'Ushbu muallifni qo\'llab-quvvatlash orqali unga yaxshiroq hikoyalar yaratishga va yangi dunyolar yaratishga yordam bering! 🌟';

  @override
  String get iniziYayinlanmisBirHikayenizle =>
      'O\'zingiznikini chop etilgan hikoyangiz bilan bog\'lang.';

  @override
  String get aktifKullanicilarGorecek => 'Faol (foydalanuvchilar ko\'radi)';

  @override
  String activereadersOkurBuBolumde(Object activeReaders) {
    return '$activeReaders ushbu bo\'limda o\'qiydi';
  }

  @override
  String queryKesfetCodex(Object query) {
    return '$query - Discover - Codex';
  }

  @override
  String get butonunaTiklayin => 'Tugmasini bosing.';

  @override
  String get sanaAnlatmamGerekenBuyuk =>
      'Sizga aytadigan katta sirim bor... 🤫';

  @override
  String suAndaSeninleBirlikte(Object widget) {
    return '$widget.readerCount odamlar hozir bu hikoyani siz bilan birga o\'qishmoqda';
  }

  @override
  String titleTartismalarCodex(Object title) {
    return '$title - Munozaralar - Kodeks';
  }

  @override
  String get channelNameOnProfile => 'Profildagi kanal nomi';

  @override
  String initialMessageHatasiE(Object e) {
    return 'Dastlabki xabar xatosi: $e';
  }

  @override
  String get gununAktifOkumaSaatleri => 'KUNDING FAOL O\'QISH SOATLARI';

  @override
  String get profilimCodex => 'Mening profilim - Codex';

  @override
  String get secenegineTiklayarakOkudugunuzTum =>
      'ni bosish orqali siz o\'qigan barcha hikoyalaringizni, oxirgi qoldirgan epizodni va o\'qish vaqtingizni ko\'rishingiz mumkin.';

  @override
  String get diagnosticProfilecheckwrapperReturningMainscreen =>
      '🎨 [DIAGNOSTIK] ProfileCheckWrapper -> Asosiy ekran qaytarilmoqda!';

  @override
  String get bunuOkuyanlarSunuDa => 'Buni o\'qiganlar buni ham o\'qiydilar';

  @override
  String get kullanicilarUygulamayiVeyaWeb =>
      'Foydalanuvchilar ilova yoki veb-saytni ochganda paydo bo\'ladigan e\'lonlarni, ularning davomiyligi va ko\'rish/klik stavkalarini shu yerda boshqaring.';

  @override
  String get banaGercektenGuveniyorMusun => 'Haqiqatan ham menga ishonasizmi?';

  @override
  String get yazaski => 'Yozgi sevgi';

  @override
  String get kagit1 => 'qog\'oz';

  @override
  String get chaptersWithAudioNarration =>
      'Audio rivoyatli boblar karaoke uslubidagi matn kuzatuvi, ekvalayzer, xatcho‘plar, tezlikni nazorat qilish, uyqu taymeri va yuklab olish opsiyalariga ega premium audio pleerni ochadi.';

  @override
  String get isimsizEser => 'Nomsiz ish';

  @override
  String get henuzHikayeBulunamadi => 'Hech qanday hikoya topilmadi';

  @override
  String categoryKesfetCodex(Object categoria, Object category) {
    return '$category - O\'rganing - Kodeks';
  }

  @override
  String get gozleriniKapattigindaDuydugunSes =>
      'Ko\'zingizni yumganingizda eshitadigan ovoz, aslida o\'tmishdagi jim hayqiriqdir.';

  @override
  String get kullaniciYok => 'Foydalanuvchilar yo\'q!';

  @override
  String get str1824Yas => '18-24 yosh';

  @override
  String get yorumOrani => 'Fikr bahosi';

  @override
  String get isimsizKitap => 'Nomsiz kitob';

  @override
  String get muzikJustaudioIleBaslatildi =>
      'Musiqa just_audio bilan boshlandi.';

  @override
  String get terkNoktasi => '🔴 Tashlab ketish nuqtasi';

  @override
  String get italya => 'Italiya';

  @override
  String calculatedpriceperchapterwithdiscountCoins(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount tangalar';
  }

  @override
  String get sistemYapilandirma => 'TIZIM VA KONFIGURASYON';

  @override
  String diffinminutesDkOnce(Object diff) {
    return '$diff.indaqiqalar oldin';
  }

  @override
  String get bosZamanlarindaNeYaparsin =>
      'Bo\'sh vaqtingizda nima bilan shug\'ullanasiz?';

  @override
  String get ara => 'Qidiruv...';

  @override
  String diffinhoursSaatOnce(Object diff) {
    return '$diff.inHours soat oldin';
  }

  @override
  String netearnedCoins(Object netEarned, Object netMoedas) {
    return '$netEarned tangalar';
  }

  @override
  String get acilisPopupDuyurulari => 'Qalqib chiquvchi e\'lonlarni ochish';

  @override
  String get zorBirKararVermek =>
      'Siz qiyin qaror qabul qilishingiz kerak. Nima qilsangiz ham?';

  @override
  String get paylastiginBirSeyiBegendi1 => '] siz baham ko\'rgan narsa yoqdi.';

  @override
  String get profilepicurl => 'profilePicUrl';

  @override
  String get satodakiGizliKapiyiAcsin => 'Qal\'adagi sirli eshikni ochsin';

  @override
  String get sistemMesaji => 'Tizim xabari';

  @override
  String get codex => 'Kodeks ✨';

  @override
  String get hedefDil => 'Maqsadli til';

  @override
  String get ozet => 'XULOSA';

  @override
  String get satislar => 'SOTISH';

  @override
  String get odemeler => 'TO\'LOVLAR';

  @override
  String get magaza => 'DO‘KON';

  @override
  String get belirtmekIstemiyorum => 'Aytmaslikni afzal ko\'ring';

  @override
  String get sohbetEt => 'Chat';

  @override
  String get begeni => 'Kabi';

  @override
  String get yeniYanit => 'Yangi javob';

  @override
  String get konumIzniReddedildi => 'Joylashuv ruxsati rad etildi';

  @override
  String get harikaBirHikayeYaz => 'Ajoyib hikoya yozing!';

  @override
  String get paylas => 'Ulashish';

  @override
  String get yolunSonuBelirsiz => 'Yo\'lning oxiri noma\'lum ...';

  @override
  String get paraKazanmaSatinAlmaVeSorumluluklar =>
      'Daromad, sotib olish va mas\'uliyat';

  @override
  String get codexWrapped1 => 'Kodeks bilan o\'ralgan';

  @override
  String get memberAddedSuccessfully => 'A\'zo muvaffaqiyatli qo\'shildi!';

  @override
  String get addMember => 'A\'zo qo\'shish';

  @override
  String get searchByUsername => 'Foydalanuvchi nomi bo\'yicha qidirish...';

  @override
  String get shareChannel => 'Kanalni ulashish';

  @override
  String get addMembers1 => 'A\'zolar qo\'shing';

  @override
  String get editChannel1 => 'Kanalni tahrirlash';

  @override
  String get deleteChannel => 'Kanalni o\'chirish';

  @override
  String get thisActionCannotBeUndone => 'Bu amalni ortga qaytarib bo‘lmaydi';

  @override
  String get deleteChannel1 => 'Kanal oʻchirilsinmi?';

  @override
  String get leaveChannel => 'Kanalni tark etish';

  @override
  String get youWillNoLongerReceiveMessages => 'Siz boshqa xabarlarni olmaysiz';

  @override
  String get leaveChannel1 => 'Kanalni tark etasizmi?';

  @override
  String get inviteOthersToJoin => 'Boshqalarni ishtirok etishga taklif qiling';

  @override
  String get channelId => 'Kanal identifikatori';

  @override
  String get channelIdCopiedToClipboard =>
      'Kanal identifikatori vaqtinchalik xotiraga nusxalandi';

  @override
  String get channelOwner => 'KANAL SOG\'I';

  @override
  String get roomManagement => 'XONALARNI BOSHQARISH';

  @override
  String get changePassword1 => 'Parolni o\'zgartirish';

  @override
  String get detayPaneli => 'Tafsilotlar paneli';

  @override
  String get dilLanguage => 'Til';

  @override
  String get hedefDil1 => 'Hedef Dil:';

  @override
  String get sistemiOnar => 'Ta\'mirlash tizimi';

  @override
  String get okuyucularinDikkatiniCekecekVurucuBirCumle =>
      'O\'quvchilarni jalb qilish uchun ajoyib jumla yoki iqtibos yozing.';

  @override
  String get kisaBirAltNotVeyaBaglam =>
      'Siz qisqa subtitr yoki kontekst qo\'shishingiz mumkin.';

  @override
  String get ozelBirArkaPlanFotografiYukleyin =>
      'Maxsus fon rasmini yuklang yoki rang gradientlarini sozlang.';

  @override
  String get hikayenizeCarpiciBirIsimVerin => 'Hikoyangizga ajoyib nom bering';

  @override
  String get buHikayeninTelifHaklariBanaAittir =>
      'Men ushbu hikoyaning mualliflik huquqiga egaman.';

  @override
  String get buHikayeYetiskinIcerikBarindirir =>
      'Bu hikoya kattalar uchun kontentni o\'z ichiga oladi.';

  @override
  String get codexOriginals1 => 'Codex Originals';

  @override
  String get toplulugunEnCokOkuduguVeKonustugu =>
      'Jamiyat tomonidan eng ko\'p o\'qilgan va muhokama qilingan hikoyalar';

  @override
  String get enCokOkunan10Hikaye => 'Eng koʻp oʻqilgan 10 ta hikoya';

  @override
  String get buyuMaceraOkulVeSurukleyiciEvrenler =>
      'Sehr, sarguzasht, maktab va immersiv olamlar';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyenGizliInciler =>
      'Yuqori baholangan, yashirin toshlar kashf etilishini kutmoqda';

  @override
  String get hesapGuvenligiVeKullaniciTercihleriniziYonetin =>
      'Hisobingiz xavfsizligi va foydalanuvchi sozlamalarini boshqaring.';

  @override
  String get eserlerinizdenKazancEldeEdinYazarStatunuzu =>
      'Asarlaringizdan daromad oling, muallif maqomini oshiring va tadbirlarga qo\'shiling.';

  @override
  String get toplulukEtkinlikler => 'Hamjamiyat va tadbirlar';

  @override
  String get platformKurallariKullanimKosullariVeGizlilik =>
      'Platforma qoidalari, foydalanish shartlari va maxfiylik siyosati.';

  @override
  String get sistemYonetimiModerasyonFinansVeVitrin =>
      'Tizim boshqaruvi, moderatsiya, moliya va ko\'rgazma vositalariga kirish.';

  @override
  String get kutuphane => 'Kutubxona';

  @override
  String get romanVeyaOykuKurgusuOlusturun => 'Roman yoki fantastika yarating';

  @override
  String get bolumHediyesi => '🎁 Bölüm Hediyesi!';

  @override
  String get buKanalUygulamaIciUyarilarIcindir =>
      'Bu kanal ilova ichidagi ogohlantirishlar uchun.';

  @override
  String get codexPremium1 => 'Codex Premium';

  @override
  String get kullanicilarinCihazDilineGoreEmojiliCicekli =>
      'Qurilma tili asosida emoji bildirishnomalarini yuboradi.';

  @override
  String get addPeopleToRoom => 'Xonaga odamlarni qo\'shish';

  @override
  String get searchMembers1 => 'A\'zolarni qidirish';

  @override
  String get noAccessibleMembersFound => 'Hech qanday a\'zo topilmadi.';

  @override
  String get roomName => 'Xona nomi';

  @override
  String get categoryName => 'Kategoriya nomi';

  @override
  String get voiceRoomFree => 'Ovoz xonasi (bepul)';

  @override
  String get imageUrlOptional => 'Rasm URL (ixtiyoriy)';

  @override
  String get perdePitch => 'Pitch';

  @override
  String get syncStats => 'Sinxronizatsiya statistikasi';

  @override
  String get shareToChannel => 'Kanalga ulashing';

  @override
  String commentCountYorum(int count) {
    return '$count Izohlar';
  }

  @override
  String storiesHikayeTakipci(String stories, String followers) {
    return '$stories Hikoyalar • $stories Obunachilar';
  }

  @override
  String codexIleOlusturuldu(String storyTitle) {
    return '📖 $storyTitle — Codex bilan yaratilgan';
  }

  @override
  String priceCoinAy(String price) {
    return '$price tangalar/oy';
  }

  @override
  String sleepTimerDk(int minutes) {
    return '$minutes min';
  }

  @override
  String wordCountKelime(int count) {
    return '$count So\'zlar';
  }

  @override
  String durumStatus(String status) {
    return 'STATUS: $status';
  }

  @override
  String logoBoyutu(int size) {
    return 'LOGO oʻlchami: ${size}px';
  }

  @override
  String tarihFormatted(String date) {
    return 'Sana: $date';
  }

  @override
  String get etiketYazipEnterBasin =>
      'Tegni kiriting va Enter tugmasini bosing';

  @override
  String get karakterAdiYazipEnterBasin =>
      'Belgi nomini kiriting va Enter tugmasini bosing';

  @override
  String get yalnizaCodexteOkuyabilecaginizSeriler =>
      'Eksklyuziv seriyalarni faqat Codex-da o\'qishingiz mumkin';

  @override
  String codexWrappedYear(String year) {
    return 'Kodeks o\'ralgan $year';
  }

  @override
  String codexWrappedYearEmoji(String year) {
    return '🎉 Kodeks bilan oʻralgan $year';
  }

  @override
  String storyTitleAuthorName(String storyTitle, String authorName) {
    return '📖 $storyTitle — $storyTitle';
  }

  @override
  String markerIndex(int index) {
    return 'Marker $index';
  }

  @override
  String benCharacterName(String name, String description) {
    return 'Men ${name}man! $name';
  }

  @override
  String sistemOnarildi(String result) {
    return '✅ Tizim ta\'mirlandi: $result';
  }

  @override
  String get varsayilan => 'SUVAT';

  @override
  String get ornBolum4tenDiyalog => 'Masalan, 4-bobdan unutilmas dialog...';

  @override
  String get profilFotografiSubtitle =>
      'Hikoyalaringiz va sharhlaringizda paydo bo\'ladigan dumaloq avatar.';

  @override
  String get kapakFotografiSubtitle =>
      'Profilingizning yuqori qismida ko\'rinishi uchun keng ingl. Tavsiya etilgan: 1500x500px';

  @override
  String bolumHediyesiBody(String senderName, String chapterTitle) {
    return '$senderName sizga \"$senderName\" bobini sovg\'a qildi!';
  }

  @override
  String get birOkur => 'O\'quvchi';

  @override
  String get codysStudyo => 'CODY\'S STUDIOSI';

  @override
  String get yeniCodysTeaserOlustur => 'Yangi Cody tizerini yarating';

  @override
  String get codysYayinla => 'Cody\'s nashri';

  @override
  String get codysTeaseriniKesfetteYayinla =>
      'Kodi tizerini Explore saytida chop eting';

  @override
  String get hikayeBaglantisiIstegeBagli => '1. Hikoya ulanishi (ixtiyoriy)';

  @override
  String get hikayeBaglantisiSubtitle =>
      'Kodi tizerini chop etilgan hikoyalaringizdan biriga bog\'lang.';

  @override
  String get alintiTeaserMetni => '2. Iqtibos va Tizer matni';

  @override
  String get yazarNotuAciklama => '3. Muallif eslatmasi / tavsifi (ixtiyoriy)';

  @override
  String get gorselDegradeTasarimi => '4. Vizual va gradient dizayn';

  @override
  String get bagimsizCodys => 'Mustaqil Cody\'s';

  @override
  String get yayinlanmisHikayeYokBagimsiz =>
      'Sizda nashr etilgan hikoyalar yoʻq. Siz Cody\'s-ni mustaqil ravishda nashr qilishingiz mumkin.';

  @override
  String get codysPaylasmakIcinGirisYapmalisiniz =>
      'Cody\'sni baham ko\'rish uchun tizimga kirishingiz kerak.';

  @override
  String get codysBasariylaYayinlandi => 'Cody muvaffaqiyatli chop etildi! 🎉';

  @override
  String get codysOlusturCodex => 'Cody\'s - Codex-ni yarating';

  @override
  String dugumuSilmekIstediginizeEminMisiniz(String title) {
    return 'Haqiqatan ham \"$title\" tugunini o\'chirib tashlamoqchimisiz?';
  }

  @override
  String dugumSilindi(String title) {
    return '\"$title\" o\'chirildi.';
  }

  @override
  String interaktifHikayePaylasMetni(String storyTitle) {
    return 'Codex ilovasida ushbu ajoyib interaktiv hikoyani o\'qing: $storyTitle';
  }

  @override
  String get okuyuculariCezbedecekKisaBirAciklamaYazin =>
      'O\'quvchilarni jalb qilish uchun qisqacha tavsif yozing. Bu sizning hikoyangiz uchun ko\'rgazma matni ...';

  @override
  String sifreOlusturulamadi(String error) {
    return 'Parol yaratib bo‘lmadi: $error';
  }

  @override
  String get buradanBaslaUst => '1. BU YERDAN BOSHLASH';

  @override
  String get hikayeSonuUst => 'HIKOYA OXIRASI';

  @override
  String get kararNoktasiUst => 'QAROR NOKTA';

  @override
  String get son => 'Tugatish';

  @override
  String get eksik => 'Yo\'qolgan';

  @override
  String get baslikZorunlu => 'TITLE *';

  @override
  String get kategoriZorunlu => 'CATEGORIYA *';

  @override
  String get dilZorunlu => 'TILI *';

  @override
  String get hedefKitle => 'MAQSADLI TOMOSHIENTLAR';

  @override
  String get kapakResmiUst => 'MUQOQA TASVIR';

  @override
  String get orijinal => 'Asl';

  @override
  String get isimsizHikaye => 'Nomsiz hikoya';

  @override
  String get azOnce => 'Hozir';

  @override
  String get begen => 'Kabi';

  @override
  String get yorum => 'Izoh';

  @override
  String get hediye => 'Sovg\'a';

  @override
  String get geri => 'Orqaga';

  @override
  String get yetiskin => 'Yetuk';

  @override
  String get karakterler => 'Belgilar';

  @override
  String get evet => 'Ha';

  @override
  String get hayir => 'Yo\'q';

  @override
  String get genel => 'General';

  @override
  String get detaylar => 'Tafsilotlar';

  @override
  String get ayarlar => 'Sozlamalar';

  @override
  String get yeniHikayeOlustur => 'Yangi hikoya yaratish';

  @override
  String get hikayenizinTemelBilgileriniBelirleyin =>
      'Hikoyangizning asosiy ma\'lumotlarini aniqlang';

  @override
  String get anonim => 'Anonim';

  @override
  String get bolumlerUpper => 'BOBLAR';

  @override
  String get yazarUpper => 'MUALOR';

  @override
  String get yorumlarUpper => 'Izohlar';

  @override
  String get duetBadge => 'DUET';

  @override
  String get interaktifUpper => 'INTERAKTİV';

  @override
  String get goruntulenmeStat => 'Koʻrishlar';

  @override
  String get begeniStat => 'Yoqadi';

  @override
  String get yorumStat => 'Fikrlar';

  @override
  String get kelimeStat => 'So\'zlar';

  @override
  String get okumaStat => 'O\'qish vaqti';

  @override
  String get yayinTarihiLabel => 'Nashr qilingan sana';

  @override
  String get durumLabel => 'Status';

  @override
  String get dilLabel => 'Til';

  @override
  String get telifLabel => 'Mualliflik huquqi';

  @override
  String get hedefKitleLabel => 'Maqsadli auditoriya';

  @override
  String get kelimeSuffix => 'so\'zlar';

  @override
  String get dakikaSuffix => 'min';

  @override
  String get saatSuffix => 'h';

  @override
  String bolumParam(Object number) {
    return '$number bob';
  }

  @override
  String get badgeOriginal => 'ORIGINAL';

  @override
  String get readsCountSuffix => 'O\'qiydi';

  @override
  String get likesCountSuffix => 'Yoqadi';

  @override
  String get collectionNightReadsTitle => 'Kecha o\'qishlari';

  @override
  String get collectionNightReadsSubtitle =>
      'Uxlashdan oldin qiziqarli sir va triller hikoyalari';

  @override
  String get collectionEpicWorldsTitle => 'Epik dunyolar';

  @override
  String get collectionEpicWorldsSubtitle =>
      'Sehrli shohliklar, ajdaholar va afsonaviy sayohatlar';

  @override
  String get collectionHeartbeatTitle => 'Yurak urishi';

  @override
  String get collectionHeartbeatSubtitle =>
      'Ehtirosli romantikalar, unutilmas uchrashuvlar va kuchli his-tuyg\'ular';

  @override
  String get tagTrailers => '🎬 Treylerlar';

  @override
  String get tagAudio => '🎙️ Audio';

  @override
  String get tagNewDiscoveries => '✨ Yangi kashfiyotlar';

  @override
  String get startCodysFeed => 'Cody\'s tasmasini ishga tushiring';

  @override
  String get firstChapter => '1-bob';

  @override
  String get untitledBook => 'Nomsiz kitob';

  @override
  String get tagGlobal => 'Global';

  @override
  String get enYeni => 'Eng yangi';

  @override
  String get sonuc => 'Natijalar';

  @override
  String get aboutUs => 'Biz haqimizda';

  @override
  String get rules => 'Jamiyat qoidalari';

  @override
  String get contact => 'Aloqa va qo‘llab-quvvatlash';

  @override
  String get legalNotice => 'Huquqiy eslatma';

  @override
  String get aboutUsTitle => 'Codex haqida';

  @override
  String get aboutUsContent =>
      'CODEX - RAQAMLI HIKOYALARNING KELAJASIGA Xush kelibsiz\n\n1. BIZ KIMIZ\nCodex - bu butun dunyo bo\'ylab o\'quvchilar va mualliflar uchun mo\'ljallangan yangi avlod interaktiv hikoyalarni o\'qish va ijodiy yozish platformasi. Biz immersiv vizual dizayn, tarmoqqa asoslangan hikoya tanlash mexanikasi, hamjamiyat muhokamalari va ijodkorning monetizatsiyasini Web, iOS va Android’da mavjud bo‘lgan uzluksiz platformalararo tajribaga birlashtiramiz.\n\n2. INTERFAOL O\'QISH TAJRIBASI\n- O\'quvchi tanlovi: asosiy aloqa nuqtalarida hikoya chizig\'ini shakllantiring va muqobil yakunlarni o\'rganing.\n- Kodi qisqa iqtiboslari: Shaxsiy gradient kartalari bilan yaratilgan jozibali hikoya lahzalari, iqtiboslar va tizerlarni kashf eting.\n- Ovoz va hikoya: hikoyalarni boy rivoyatli audio va immersiv saundtrek ijrosi bilan tinglang.\n- Jonli munozaralar va In-Line sharhlar: to\'g\'ridan-to\'g\'ri bo\'lim paragraflari ichida hamkasblar bilan bog\'laning.\n\n3. YOZUVCHILAR VA IJODKORLAR UCHUN\n- Ijodkorning monetizatsiyasi: premium bo\'limlarni blokirovka qilish, o\'quvchilarga maslahat berish va eksklyuziv muallif obunalari orqali hikoyalaringizdan daromad oling.\n- Creator Studio: Hikoyalarni loyihalash, belgilar varaqlarini boshqarish, filial tugunlarini o\'rnatish, tahlillarni kuzatish va bo\'limni ochish narxlarini sozlash.\n- Tasdiqlangan muallif nishonlari: obro‘-e’tiborni oshiring, ommabop reklama taxtalarida ko‘rinishga ega bo‘ling va daromadni to‘g‘ridan-to‘g‘ri bank hisobingizga olib qo‘ying.\n\n4. GLOBAL MUMKINLIK\nKodeks lahzali tarjima va sezgir veb-dizayn bilan 60 ta global tilda mahalliylashtirilgan bo\'lib, har bir qit\'adagi hikoyachilar va o\'quvchilarga imkoniyat yaratadi.\n\nMissiya: Har bir ovozga o\'z hikoyasini aytib berishga imkon berish va o\'quvchilarga cheksiz immersiv dunyolarni taqdim etish.';

  @override
  String get communityRulesTitle =>
      'Hamjamiyat yoʻriqnomalari va kontent qoidalari';

  @override
  String get communityRulesContent =>
      'CODEX JAMOA QO\'RINALARI VA MAZMUNI SIYOSATLARI\nOxirgi yangilangan: 2026\n\n1. HURMAT VA XAVFSIZLIK\nCodex - bu ijodkorlikni ifoda etish uchun xush kelibsiz hamjamiyat. Biz nol tolerantlikni saqlab qolamiz:\n- Irqi, etnik kelib chiqishi, dini, nogironligi, jinsi yoki jinsiy orientatsiyasiga qaratilgan ta\'qib, haqorat, tahdid yoki nafratli nutq.\n- Doxxing, shaxsiy shaxsiy ma\'lumotlarni almashish yoki o\'zini boshqa shaxslar yoki ijodkorlar sifatida ko\'rsatish.\n\n2. Intellektual mulk va asl ish\n- Siz Codex-da chop etilgan asl hikoyalar uchun 100% intellektual mulk huquqlarini saqlab qolasiz.\n- Plagiat, nusxa ko\'chirish, aniq ruxsatisiz tarjima qilish yoki mualliflik huquqi bilan himoyalangan asarlarni yuklash qat\'iyan man etiladi.\n- Mualliflik huquqini takroran buzish hisobni doimiy ravishda to\'xtatib turish va kontentni o\'chirishga olib keladi.\n\n3. ETOLLAR VA SEZOR MAZMUNI\n- Voyaga yetgan mavzularni (zo\'ravonlik, ochiq-oydin romantika, psixologik trillerlar) o\'z ichiga olgan hikoyalar chop etilgandan so\'ng 18+ Yetuk yorlig\'i bilan to\'g\'ri belgilanishi kerak.\n- Yorliqsiz ochiq kontent yoki voyaga etmaganlarga zarar yetkazuvchi kontent darhol butunlay oʻchirib tashlanadi.\n\n4. ADOLOL FOYDALANISH VA JAMOA XULQIYATI\n- Sharh bo\'limlari, muhokamalar taxtasi yoki reklama havolalari yoki ahamiyatsiz kontent bilan o\'qish ro\'yxatini spam qilmang.\n- O\'qish ko\'rsatkichlarini manipulyatsiya qilish, ovozlarni sun\'iy ravishda oshirish yoki hisoblarni bot qilish qat\'iyan man etiladi.';

  @override
  String get contactUsTitle => 'Aloqa va yordam markazi';

  @override
  String get contactUsContent =>
      'YORDAM KERAKMI YOKI SAVOLLAR BORMI? BIZ SIZ UCHUN SHU YERDAMIZ\n\n1. RASMIY QO\'LLAB-QUVVAT ELEKTR POCHTA\nTexnik yordam, hisob so\'rovlari, to\'lov/hamyon savollari yoki umumiy fikr-mulohaza uchun:\n- Elektron pochta: hello@codexstories.com\n- Odatda javob vaqti: 24-48 ish soati ichida.\n\n2. MUALTAR VA TASHIRISHNI QO\'LLAB-QUVVATLASH\nAgar yozuvchi boʻlsangiz, tasdiqlangan nishon maqomi, obuna daromadi boʻyicha hamkorlik yoki shartnoma soʻrovlari uchun ariza topshirayotgan boʻlsangiz:\n- Mavzu qatori prefiksi: [Mualliflarni qo\'llab-quvvatlash] yoki [Tasdiqlash so\'rovi]\n- Quyidagi manzilga yuboring: hello@codexstories.com\n\n3. MILLIY HUQUQ VA DMCA BO\'LGAN O\'CHIRILISH TO\'G\'RISIDAGI OQIYATLAR\nKodeksdagi kontent mualliflik huquqingizni buzadi deb hisoblasangiz, iltimos:\n- mualliflik huquqi bilan himoyalangan asarni aniqlash.\n- Huquqni buzuvchi materialning URL manzili/havolasi.\n- Mulkni tasdiqlovchi hujjat va aloqa ma\'lumotlari.\n- Mavzu bilan hello@codexstories.com manziliga yuboring [DMCA Notice].\n\n4. IJTIMOIY VA JAMOA\nPlatforma yangilanishlari, yozish musobaqalari va oʻqish boʻyicha sinovlar uchun rasmiy kanallarimizni kuzatib boring.';

  @override
  String get legalDisclosureFullContent =>
      'HUQUQIY MA\'LUMOT, MONETIZA SIYoSATI VA RAQDAT\nOxirgi yangilangan: 2026\n\n1. Raqamli tangalar iqtisodiyoti\n- Codex doirasida sotib olingan tangalar faqat yuqori darajali boblarni ochish, maslahat mualliflari va eksklyuziv kontentga kirish uchun ishlatiladigan virtual ilova ichidagi mahsulotlardir.\n- Virtual tangalarda naqd pul ekvivalenti mavjud emas va uni qaytarib bo\'lmaydi yoki platformadan tashqariga o\'tkazib bo\'lmaydi.\n\n2. YOZUCHLARNING TOMONLARI VA OLIB OLISHLARI\n- Qulflangan bo\'limlar, obunachilar chiptalari va maslahatlar orqali tanga oladigan tasdiqlangan yozuvchilar Writer Wallet orqali fiat to\'lovlarini talab qilishlari mumkin.\n- Toʻlov soʻrovlari eng kam yechib olish chegaralari, standart qayta ishlash tekshiruvi va mintaqaviy soliq qoidalariga boʻysunadi.\n\n3. PLATFORM TO\'LOMI VA ISHLATISH XARAJATLARI\n- Codex server infratuzilmasi, bulutli ma\'lumotlarni saqlash, to\'lov protsessor komissiyalari va doimiy funksiyalarga texnik xizmat ko\'rsatish uchun standart platforma to\'lovini saqlab qoladi.\n\n4. JAVOBGARLIKDAN BOSHQARISH\n- Foydalanuvchi tomonidan yaratilgan barcha hikoyalar, sharhlar va muhokamalar faqat tegishli mualliflarning qarashlarini ifodalaydi.\n- Codex xizmat uzluksiz yoki xatosiz bo\'lishiga kafolat bermaydi, lekin maksimal ishonchlilik va ma\'lumotlar yaxlitligiga intiladi.';

  @override
  String get webGuestBannerText =>
      'Codex haqidagi hikoyalar va boblarni oʻqish uchun tizimga kiring.';

  @override
  String get storyPricingSettings => 'Hikoya narxlari sozlamalari';

  @override
  String get manageStory => 'Boshqarish';

  @override
  String get notificationsSeoDesc =>
      'Codex bildirishnomalari va fikr-mulohazalar markazi.';

  @override
  String get notificationsSubtitle =>
      'Hikoyalaringiz, oʻzaro muloqotlar va hamjamiyat eʼlonlari boʻyicha faollik';

  @override
  String get markAllReadSuccess =>
      'Barcha bildirishnomalar o\'qilgan deb belgilangan.';

  @override
  String get supportAndFeedback => 'Yordam va fikr-mulohaza';

  @override
  String get noNotificationsYet => 'Hozircha bildirishnomalar yo‘q.';

  @override
  String get contactCodexTeam => 'Codex jamoasi bilan bog\'laning';

  @override
  String get contactCodexTeamDesc =>
      'O\'z fikr-mulohazalaringizni, xususiyat g\'oyalarini yoki texnik muammolaringizni biz bilan baham ko\'ring.';

  @override
  String get feedbackSentSuccess =>
      'Fikringiz muvaffaqiyatli yuborildi. Rahmat!';

  @override
  String get loginToViewNotifications =>
      'Bildirishnomalaringizni ko\'rish uchun tizimga kiring';

  @override
  String get leaderboardSeoDesc =>
      'Codex Leaderboard: Top reytingli yozuvchilar, ommabop asarlar va eng faol o\'quvchilar.';

  @override
  String get leaderboardSubtitle =>
      'Top reyting yozuvchilar, eng mashhur asarlar va Codexning eng faol o\'quvchilari';

  @override
  String get metricReads => 'O\'qiydi';

  @override
  String get liste => 'Roʻyxat';

  @override
  String get alinti => 'Iqtibos';

  @override
  String get kategorilerVeKanallar => 'Kategoriyalar va kanallar';

  @override
  String get tartismaBaslatAciklama =>
      'Fikrlaringizni jamiyat bilan baham ko\'ring, savollar bering yoki nazariyalarni muhokama qiling.';

  @override
  String get reklamKoduHtmlScript =>
      'Reklama kodi (HTML/skript/Google AdSense)';

  @override
  String get yayinlaKisaYol => 'tez nashr qilish uchun';

  @override
  String get gundemdekiKonular => 'Ommaviy mavzular';

  @override
  String get ilkTartismayiSenBaslat =>
      'Bu yerda hali hech qanday mavzu ochilmagan. Munozarani birinchi bo\'lib boshlang!';

  @override
  String get etiketEkleHint =>
      'Teglar qo‘shish (masalan, #fantasy, #belgilar)...';

  @override
  String get tartismaIcerigi => 'Munozara mazmuni';

  @override
  String get hikayeBagla => 'Hikoyani biriktiring';

  @override
  String get reklamKoduHint =>
      '<script>...</script> yoki <ins class=\'adsbygoogle\'>...</ins> kodingizni shu yerga joylashtiring';

  @override
  String get inceleDetay => 'Tadqiq qiling';

  @override
  String get sohbetlerdeAra => 'Chatlarda qidirish...';

  @override
  String get bannerBaslik => 'Banner sarlavhasi';

  @override
  String get reklamlariEtkinlestirAciklama =>
      'Veb-sayt bo\'ylab mahalliy va skript reklama joylashtirishni yoqadi.';

  @override
  String get saatOnce => 'soat oldin';

  @override
  String get lutfenBirBaslikGirin => 'Iltimos, sarlavha kiriting';

  @override
  String get sponsorlu => 'Homiylik qilgan';

  @override
  String get sponsorluIcerik => 'Homiylik qilingan kontent';

  @override
  String get gorsel => 'Rasm';

  @override
  String get kanallardaAra => 'Kanallardan qidirish...';

  @override
  String get sen => 'Siz';

  @override
  String get tartismaBasariylaOlusturuldu =>
      'Muhokama muvaffaqiyatli chop etildi!';

  @override
  String get oku => 'O\'qing';

  @override
  String get tartismaIcerikHint =>
      'Sizning fikringiz qanday? Tafsilotlarni shu yerga yozing...';

  @override
  String get hikayeSec => 'Hikoya tanlang';

  @override
  String get tartismaBasligiHint =>
      'Asosiy mavzuni jamlagan jozibali sarlavha yozing...';

  @override
  String get sponsorluIcerikAciklama =>
      'Jamiyatimiz uchun tanlangan tavsiyalar va nashriyot eʼlonlari.';

  @override
  String get baglantiPanoyaKopyalandi =>
      'Havola vaqtinchalik xotiraga nusxalandi!';

  @override
  String get haftaninYazarlari => 'Hafta yozuvchilari';

  @override
  String get egik => 'Kursiv';

  @override
  String get birHataOlustu => 'Xatolik yuz berdi';

  @override
  String get teoriVeInceleme => 'Nazariya va sharh';

  @override
  String get yenile => 'Yangilash';

  @override
  String get gorselEkle => 'Rasm qo\'shish';

  @override
  String get ayarlarBasariylaKaydedildi =>
      'Sozlamalar muvaffaqiyatli saqlandi!';

  @override
  String get lutfenBirIcerikGirin => 'Iltimos, muhokama mazmunini kiriting';

  @override
  String get yazarlarYukleniyor => 'Yozuvchilar yuklanmoqda...';

  @override
  String get ozelSponsorBannerAyarlari =>
      'Maxsus homiy / reklama banneri sozlamalari';

  @override
  String get sonucBulunamadi => 'Hech qanday natija topilmadi';

  @override
  String get ornekBannerAciklama =>
      'Masalan: Yangi fantaziya seriyalarimizni hozir kashf eting!';

  @override
  String get yeniBirTartismaBaslat => 'Yangi muhokamani boshlang';

  @override
  String get iptal => 'Bekor qilish';

  @override
  String get dakikaOnce => 'daqiqa oldin';

  @override
  String get mesajlar => 'Xabarlar';

  @override
  String get toplulukKurallariKisa =>
      'Hurmatli tildan foydalaning, spoylerlar haqida ogohlantiring va mualliflik huquqini hurmat qiling.';

  @override
  String get ornekBannerBaslik => 'masalan: Haftaning taniqli kitobi';

  @override
  String get birKanalSecin => 'Kanalni tanlang';

  @override
  String get reklamAyarlariniKaydet => 'Reklama sozlamalarini saqlang';

  @override
  String get bannerHedefBaglanti => 'Banner maqsadli havola (URL)';

  @override
  String get kanallar => 'Kanallar';

  @override
  String get reklamlariEtkinlestir => 'Reklamalarni yoqish';

  @override
  String get tartismaBasligi => 'Munozara sarlavhasi';

  @override
  String get kalin => 'Qalin';

  @override
  String get hikayeAraHint => 'Hikoya nomi yoki muallifini qidiring...';

  @override
  String get bagliHikaye => 'Qo\'shilgan hikoya';

  @override
  String get yeniBirSohbetBaslatin =>
      'O\'quvchi yoki yozuvchi bilan suhbatni boshlash uchun yangi xabar tugmasini qidiring yoki foydalaning.';

  @override
  String get tartismayiYayinla => 'Munozarani nashr qilish';

  @override
  String get profil => 'Profil';

  @override
  String get yazarlikTavsiyesi => 'Yozish bo\'yicha maslahat';

  @override
  String get kod => 'Kod';

  @override
  String get reklamYonetimi => 'Reklamani boshqarish';

  @override
  String get dusunceleriniTopluluklaPaylas =>
      'Fikrlaringiz, nazariyalaringiz yoki savollaringizni jamiyat bilan baham ko\'ring...';

  @override
  String get reklamYonetimiAciklama =>
      'Veb-sayt bo\'ylab reklama va homiylik joylarini sozlang.';

  @override
  String get toplulukKurallari => 'Hamjamiyat qoidalari';

  @override
  String get hikayeHakkinda => 'Hikoya haqida';

  @override
  String get bannerAciklama => 'Banner tavsifi';

  @override
  String get bannerGorselUrl => 'Banner tasvirining URL manzili';

  @override
  String get direktMesajlar => 'To\'g\'ridan-to\'g\'ri xabarlar';

  @override
  String get kesfet => 'Tadqiq qiling';

  @override
  String get birSohbetSecin => 'Chatni tanlang';

  @override
  String get pulseSixtyLanguagesLiterature => '60 tilda adabiyot';

  @override
  String get pulseAudioStoriesAndNarration =>
      'Ovozli hikoyalar va hikoya qilish';

  @override
  String get pulseInteractiveAndCoAuthored => 'Interaktiv va ko\'p muallifli';

  @override
  String get pulseWriterAndReaderClubs => 'Yozuvchilar va kitobxonlar klublari';

  @override
  String get appleSignInAdminTitle => 'Apple orqali kirish';

  @override
  String get appleSignInAdminSubtitle =>
      'Veb va mobil foydalanuvchilar uchun Apple orqali kirish opsiyasini ko\'rsatish yoki yashirish.';

  @override
  String get secureAuthNote =>
      'Xavfsiz va shifrlangan kirish • Maxfiyligingiz himoyalangan';

  @override
  String get kitapKulubu => 'Kitob klubi';

  @override
  String get yazarlikTavsiyeleri => 'Yozuvchilik maslahatlari';

  @override
  String get karakterAnalizi => 'Qahramon tahlili';

  @override
  String get evrenTasarimi => 'Dunyo yaratish';

  @override
  String get sesliHikayeler => 'Audio hikoyalar';

  @override
  String get codexUyesi => 'Codex a\'zosi';

  @override
  String get tartisma => 'Munozara';

  @override
  String get tumAkis => 'Barcha tasmalar';

  @override
  String get populerVeTrend => 'Ommabop va trend';

  @override
  String get benimBasliklarim => 'Mening mavzularim';

  @override
  String get okur => 'Kitobxon';

  @override
  String get anladim => 'TUSHUNDIM';

  @override
  String get baglantiyiKopyala => 'Havolani nusxalash';

  @override
  String get tartisBaglantiKopyalandi => 'Muhokama havolasi nusxalandi!';

  @override
  String get buYorumuSilmekIstediginize =>
      'Haqiqatan ham bu sharhni oʻchirib tashlamoqchimisiz?';

  @override
  String get yorumuSil => 'Sharhni o\'chirish';

  @override
  String get userProfileNotFoundDesc =>
      'Siz qidirayotgan foydalanuvchi profili mavjud emas yoki oʻchirilgan.';

  @override
  String get accountDeleted => 'Hisob o\'chirildi';

  @override
  String get accountDeletedDesc =>
      'Ushbu foydalanuvchi hisobini oʻchirib tashlagan yoki hisob endi faol emas.';

  @override
  String get yazaraAboneOl => 'Muallifga obuna bo\'lish';

  @override
  String get jetonPaketleri => 'Tanga paketlari';

  @override
  String get codyBaglantisiKopyalandi => 'Cody\'s havolasi nusxalandi!';

  @override
  String get seckinIcerik => 'Premium kontent';

  @override
  String get yazarProfilineGit => 'PROFILGA O\'TISH';

  @override
  String get kayitliKitaplar => 'Saqlangan hikoyalar';

  @override
  String get kutuphanemdeAraHint =>
      'Kutubxonada qidirish (sarlavha, muallif)...';

  @override
  String get sonEklenenler => 'Yaqinda qo\'shilganlar';

  @override
  String get sonOkunanlar => 'Yaqinda o\'qilganlar';

  @override
  String get dilVeBolge => 'Til va mintaqa';

  @override
  String get gorselIipucu => 'Rasm bo\'yicha maslahat';

  @override
  String get galeriyiAc => 'Galereyani ochish';

  @override
  String get versiyon => 'Versiya';

  @override
  String get bugunKatildin => 'Bugun qo\'shildi';

  @override
  String get bugunKatildi => 'Bugun qo\'shildi';

  @override
  String get henuzHicbirYazaraAboneDegilsiniz =>
      'Hozircha hech qanday muallifga obuna bo\'lmagansiz.';

  @override
  String get sevdiginizYazarlariDesteklemekIcin =>
      'Sevimli mualliflaringizni qo\'llab-quvvatlash uchun ularga obuna bo\'lishingiz mumkin.';

  @override
  String get toplamAbonelik => 'Jami obunalar';

  @override
  String get sizeOzelAvantajlar => 'Sizning eksklyuziv imtiyozlaringiz:';

  @override
  String get bolumOkundu => 'bob o\'qildi';

  @override
  String get kararSorusu => 'Qaror savoli';

  @override
  String get kararSorusuOrnek => 'Masalan: Sara eshikni ochishi kerakmi?';

  @override
  String get henuzAbonenizBulunmuyor => 'Sizda hali obunachilar yo\'q.';

  @override
  String get satinAlAction => 'SOTIB OLISH';

  @override
  String get tumunuSatinAl => 'Barcha boblarni sotib olish';

  @override
  String get tumBolumleriTekSeferdeAc => 'Barcha boblarni birdan ochish';

  @override
  String get tumBolumlerAcildi => 'Barcha boblar ochildi! 🎉';

  @override
  String get fiyatlandirmaGuncellendi =>
      'Narxlar muvaffaqiyatli yangilandi! 🎉';

  @override
  String get premiumBolumlerUcretDuzenle =>
      'Boblar va ommaviy ochish narxlarini belgilang';

  @override
  String get yetersizBakiyeHata =>
      'Balans yetarli emas yoki xatolik yuz berdi.';

  @override
  String get readAction => 'O\'qish';

  @override
  String get inceleAction => 'Ko\'rish';

  @override
  String get yeniListeOlustur => 'Yangi ro\'yxat yaratish';

  @override
  String get koleksiyonOlusturuldu => 'Kolleksiya yaratildi!';

  @override
  String get listeyiSil => 'Ro\'yxatni o\'chirish';

  @override
  String get listeSilindi => 'Ro\'yxat o\'chirildi.';

  @override
  String get inLibrary => 'Kutubxonada';

  @override
  String get addToLibrary => 'Kutubxonaga qo\'shish';

  @override
  String get harikaExclamation => 'Ajoyib!';

  @override
  String get abonelereSunulanAvantajlar => 'Obunachilar uchun imtiyozlar:';

  @override
  String get toplamAbone => 'Jami obunachilar';

  @override
  String get communityNewsHeadline => 'Hamjamiyat nafasi';

  @override
  String get communityLiveBadge => 'JONLI';

  @override
  String communityUserJoined(String name) {
    return '$name Codex ga qo\'shildi! Xush kelibsiz! 🎉';
  }

  @override
  String communityFirstStoryPublished(String name, String title) {
    return '$name o\'zining ilk kitobini nashr qildi: «$title» 📚';
  }

  @override
  String communityNewStoryPublished(String name, String title) {
    return '$name yangi hikoya ulashdi: «$title» ✨';
  }

  @override
  String communityStoryTrending(String title) {
    return '«$title» ayni damda trendda! 🔥';
  }

  @override
  String get communityJustNow => 'Hozirgina';

  @override
  String get communityViewAction => 'Ko\'rish';

  @override
  String get differentExperiences => 'Unique Experiences';

  @override
  String get interactiveStoriesTitle => 'Interactive Stories';

  @override
  String get interactiveStoriesSubtitle => 'Shape the ending with your choices';

  @override
  String get interactiveStoriesBadge => 'Your Choice';

  @override
  String get duetStoriesTitle => 'Duet Stories';

  @override
  String get duetStoriesSubtitle => 'Two authors, one epic tale';

  @override
  String get duetStoriesBadge => 'Co-written';

  @override
  String dailyReadingStreak(int count) {
    return '$count Day Reading Streak';
  }

  @override
  String dailyGoalProgress(int current, int target) {
    return 'Read $current/$target min today • You\'re doing great!';
  }

  @override
  String get dailyQuoteTitle => 'QUOTE OF THE DAY';

  @override
  String get quoteSampleText =>
      '“Words are like stars in the sky; alone they shine, but together they create a universe.”';

  @override
  String get quoteAuthor => 'Codex Literary Club';

  @override
  String get quoteStory => 'Whisper of the Stars';

  @override
  String shareProfileMessage(String name, String username, String url) {
    return 'Check out $name\'s (@$username) profile on Codex:\n$url';
  }

  @override
  String get channelTitle => 'Channel';

  @override
  String monthlySupportCoins(int price) {
    return 'Monthly Support: $price Codex Coins';
  }

  @override
  String get confirmUpper => 'CONFIRM';

  @override
  String get newReadingListTitle => 'New Reading List';

  @override
  String get enterListNameHint => 'Enter list name...';

  @override
  String get addFirstBoardPhoto => 'Add Your First Board Photo';

  @override
  String get codysTeasersTitle => 'CODYS TEASERS';

  @override
  String get followingStatus => 'Following';

  @override
  String get followAction => 'Follow';

  @override
  String get ratingUpper => 'RATING';

  @override
  String get savedUpper => 'SAVED';

  @override
  String get authorsNoteUpper => 'AUTHOR\'S NOTE';

  @override
  String get showLess => 'Show Less';

  @override
  String get readMore => 'Read More';

  @override
  String charactersCountNoun(int count) {
    return '$count characters';
  }

  @override
  String get vibeDarkAtmosphere => 'Dark Atmosphere';

  @override
  String get vibeTimeTravel => 'Time Travel';

  @override
  String get vibeEmotionalDepth => 'Emotional Depth';

  @override
  String get vibeMysteryIntrigue => 'Mystery & Intrigue';

  @override
  String get vibeFastPaced => 'Fast Paced';

  @override
  String get vibeEpicMagic => 'Epic Magic';

  @override
  String get vibeImmersiveStory => 'Immersive Story';

  @override
  String get vibeUniqueWorld => 'Unique World';

  @override
  String get storyVibesUpper => 'STORY VIBES';

  @override
  String get characterThoughtsUpper => 'CHARACTER THOUGHTS';

  @override
  String get tableOfContentsUpper => 'TABLE OF CONTENTS';

  @override
  String get searchChaptersTooltip => 'Search Chapters';

  @override
  String get sortNewestFirst => 'Newest First';

  @override
  String get sortOldestFirst => 'Oldest First';

  @override
  String get searchChapterHint => 'Search chapter name or number...';

  @override
  String get noMatchingChapters => 'No matching chapters found';

  @override
  String get audioUpper => 'AUDIO';

  @override
  String get nextUpper => 'NEXT';

  @override
  String readingTimeRemaining(int minutes) {
    return '$minutes min reading left';
  }

  @override
  String get bookCompletedMessage => 'Book completed! 🎉';

  @override
  String get readingProgressUpper => 'READING PROGRESS';

  @override
  String reviewsCount(int count) {
    return '$count reviews';
  }

  @override
  String get rateAndReview => 'Rate & Review';

  @override
  String get rateAndReviewUpper => 'RATE & REVIEW';

  @override
  String get rateAndReviewDesc =>
      'Share your thoughts about the story with readers.';

  @override
  String get writeReviewHint => 'Write your review here...';

  @override
  String get reviewSharedSuccess => 'Review shared successfully!';

  @override
  String get submitReviewUpper => 'SUBMIT REVIEW';

  @override
  String get reReadUpper => 'RE-READ';

  @override
  String continueFromChapter(int chapter, int pct) {
    return 'CONTINUE FROM CH. $chapter ($pct%)';
  }

  @override
  String get readersAlsoRead => 'Readers Also Read';

  @override
  String angelInvestorSuccess(String title) {
    return 'Congratulations! You became the official Angel Investor of $title!';
  }

  @override
  String get angelInvestorFailed =>
      'Sponsorship could not be completed. You may have insufficient balance.';

  @override
  String get tierGold => 'Gold';

  @override
  String get perkPatronWall =>
      'Permanent name on the \'Patron Wall\' of the story page';

  @override
  String get perkSecretEpilogue =>
      'Access to author\'s exclusive \'Secret Epilogue / Behind the Scenes\'';

  @override
  String get perkPatronBadge =>
      'Exclusive Patron Badge glowing in comments and profile';

  @override
  String becomePatronWithCoins(int coins) {
    return 'Become a Patron with $coins Codex Coins';
  }

  @override
  String get exploreSubtitle =>
      'Hikoyalar, olamlar va mualliflarni kashf eting';

  @override
  String get popularGenres => 'Ommabop janrlar';

  @override
  String get genresCountSuffix => 'Janrlar';

  @override
  String get curatedBadge => 'Saralangan';

  @override
  String get topTenBadge => 'TOP 10';

  @override
  String get trendingRankBadge => 'TRENDDA';

  @override
  String get storyCountUnit => 'asarlar';

  @override
  String get codexOriginalBadge => 'CODEX ASL';

  @override
  String get newReleases => 'Yangi nashrlar';

  @override
  String get popularAuthors => 'Ommabop mualliflar';

  @override
  String get anonymousUser => 'Anonim';

  @override
  String get newBadge => 'YANGI';

  @override
  String get chapterDecisionPoll => 'BOB OXIRIDAGI QAROR SO\'ROVNOMASI';

  @override
  String get pollClosed => 'Yakunlandi';

  @override
  String pollSubtitleDesc(int count) {
    return 'Muallif keyingi bobni eng ko\'p ovoz olgan variant asosida yozishi mumkin • $count ovoz';
  }

  @override
  String pollVoteCount(int count) {
    return '$count ovoz';
  }

  @override
  String get endOfChapterPollTitle =>
      'Bob oxiridagi qaror / taxmin so\'rovnomasi';

  @override
  String get addEndOfChapterPoll => 'Bob oxiriga so\'rovnoma qo\'shish';

  @override
  String get endOfChapterPollDesc =>
      'Kitobxonlar bob oxirida hikoya yo\'nalishiga ovoz berishsin.';

  @override
  String get updateChapterAndPollDesc =>
      'O\'zgarishlar va so\'rovnoma sozlamalarini yangilang.';

  @override
  String get pollBadge => 'So\'rovnoma';

  @override
  String get versionHistory => 'Version History';

  @override
  String get versionPreview => 'Version Preview';

  @override
  String get restoreThisVersion => 'Restore this version';

  @override
  String get restoreVersionDialogTitle => 'Restore this version?';

  @override
  String get restoreVersionDialogDesc =>
      'The editor text will be replaced with this version. It is not published; save when you are ready. The change is kept as a new version so it can be undone.';

  @override
  String get versionSourceInitial => 'Original';

  @override
  String get versionSourceRestore => 'Restored';

  @override
  String get versionSourceSave => 'Saved';

  @override
  String get versionLatest => 'Latest';

  @override
  String get versionNoText => 'This version has no text.';

  @override
  String get versionNoHistory =>
      'No versions yet. They appear here each time you save.';

  @override
  String get versionLoadFailed => 'Could not load versions.';

  @override
  String get versionRestoredSnackbar =>
      'Version restored. It will be added as a new version when you save.';

  @override
  String get wordsUnit => 'words';

  @override
  String get vsCurrentText => 'vs. current text';

  @override
  String differingParagraphs(int count) {
    return '$count differing paragraphs';
  }

  @override
  String get whatHappenedPreviously => 'What Happened in Previous Chapters?';

  @override
  String get onDeviceAiSummary => '🤖 On-Device AI Summary';

  @override
  String get smartRecapReminder => '📖 Smart Recap';

  @override
  String get recapUnderstood => 'Got it, I remember';

  @override
  String get summarizingChapter => 'Summarizing chapter...';

  @override
  String get localAiAnalyzing => 'On-device AI model is analyzing...';

  @override
  String get chapterSummaryAiTitle => 'Chapter Summary (Codex AI)';

  @override
  String get chapterSummaryTitle => 'Chapter Summary';

  @override
  String get copySummary => 'Copy Summary';

  @override
  String get summaryCopied => 'Summary copied to clipboard!';

  @override
  String get summarizeAction => 'Summarize';

  @override
  String get summaryFailed => 'Could not generate summary.';
}
