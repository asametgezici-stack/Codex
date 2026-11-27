// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appName => 'Codex';

  @override
  String get codyTitle => 'Cody\'s';

  @override
  String get codySubtitle => 'Kaydırarak yeni hikayeler bul';

  @override
  String get publish => 'Yayınla';

  @override
  String get selectStoryOptional => '1. Hikaye Seç (Opsiyonel)';

  @override
  String get noStoryNeeded =>
      'Paylaşımını bir hikayeye bağlamak zorunda değilsin.';

  @override
  String get independentPost => 'Bağımsız Paylaşım';

  @override
  String get selectColor => 'Renk Seç';

  @override
  String get sendMessage => 'Mesaj Olarak Gönder';

  @override
  String codyShareText(String teaserText) {
    return '$teaserText\n\nBu harika Cody\'yi Codex uygulamasında keşfettim! ✨\nHemen indir: play.google.com/store/apps/details?id=com.codex.story.official';
  }

  @override
  String get createCody => 'Cody Oluştur';

  @override
  String get livePreview => 'CANLI ÖNİZLEME';

  @override
  String get quoteHint => 'Buraya çarpıcı bir alıntı yazın...';

  @override
  String get gradientPresets => 'Hazır Degradeler';

  @override
  String get codySuccess => 'Tanıtım başarıyla Codys\'e eklendi! 🎉';

  @override
  String get codyEmpty => 'Henüz bir Codys yok.';

  @override
  String get saved => 'Kaydedilenler';

  @override
  String get savedTeasersSubtitle => 'Kaydettiğin gönderiler';

  @override
  String get noSavedTeasers => 'Henüz bir gönderi kaydetmediniz.';

  @override
  String get readingList => 'OKUMA LİSTEM';

  @override
  String get premiumMembership => 'Premium Üyelik';

  @override
  String get premiumBenefit => 'Sınırsız okuma & yazma';

  @override
  String get readingHistory => 'Okuma Geçmişi';

  @override
  String get coinStore => 'Coin Mağazası';

  @override
  String get dayMode => 'Gündüz Modu';

  @override
  String get nightMode => 'Gece Modu';

  @override
  String get helpSupport => 'Yardım & Destek';

  @override
  String get shareApp => 'Uygulamayı Paylaş';

  @override
  String get viewProfile => 'Profile Git';

  @override
  String get shareAppText =>
      'Codex - Hikaye Okuma & Yazma Platformu\n\nBinlerce hikayeyi keşfet, kendi hikayeni yaz!\n\nhttps://play.google.com/store/apps/details?id=com.codex.story.official';

  @override
  String get discover => 'Keşfet';

  @override
  String get noDiscoverContent => 'Henüz keşfedilecek içerik yok.';

  @override
  String sharedTeaser(String title) {
    return 'Bir Cody Paylaştı: $title';
  }

  @override
  String sentTo(String name) {
    return '$name kişisine gönderildi.';
  }

  @override
  String get sendToFriend => 'Arkadaşına Gönder';

  @override
  String get searchFriend => 'Arkadaş ara...';

  @override
  String get ok => 'Tamam';

  @override
  String get cancel => 'İptal';

  @override
  String get delete => 'Sil';

  @override
  String error(String errorMessage) {
    return 'Hata: $errorMessage';
  }

  @override
  String get loading => 'Yükleniyor...';

  @override
  String get trendingStories => 'Yükselişteki Hikayeler 🔥';

  @override
  String get bestOfWeek => 'Haftanın En İyileri';

  @override
  String get bestOfWeekDesc => 'Bu hafta en çok okunanlar';

  @override
  String get hiddenGems => 'Gizli Cevherler';

  @override
  String get hiddenGemsDesc => 'Keşfedilmeyi bekleyen başyapıtlar';

  @override
  String get shortAndSweet => 'Kısa ve Öz';

  @override
  String get shortAndSweetDesc => 'Bir oturuşta bitirebileceğin hikayeler';

  @override
  String get featuredCollections => 'Öne Çıkan Koleksiyonlar';

  @override
  String get freshAuthors => 'TAZE YAZARLAR 🌟';

  @override
  String get waitingToBeDiscovered => 'KEŞFEDİLMEYİ BEKLEYEN 💎';

  @override
  String get whatsYourMood => 'Modun ne?';

  @override
  String get moodSad => 'Hüzünlü';

  @override
  String get moodExciting => 'Heyecanlı';

  @override
  String get moodRomantic => 'Romantik';

  @override
  String get moodScary => 'Korkutucu';

  @override
  String get moodRelaxing => 'Rahatlatıcı';

  @override
  String get moodMysterious => 'Gizemli';

  @override
  String get moodFunny => 'Komik';

  @override
  String get processing => 'İşleniyor...';

  @override
  String get save => 'Kaydet';

  @override
  String get update => 'Güncelle';

  @override
  String get add => 'Ekle';

  @override
  String get close => 'Kapat';

  @override
  String get send => 'Gönder';

  @override
  String get share => 'Paylaş';

  @override
  String get message => 'Mesaj';

  @override
  String get linkCopied => 'Bağlantı panoya kopyalandı';

  @override
  String get edit => 'Düzenle';

  @override
  String get remove => 'Çıkar';

  @override
  String get unknown => 'Bilinmiyor';

  @override
  String get status => 'Durum';

  @override
  String get reject => 'Reddet';

  @override
  String get pay => 'Öde';

  @override
  String get price => 'Fiyat';

  @override
  String get yes => 'Evet';

  @override
  String get no => 'Hayır';

  @override
  String get all => 'Tümü';

  @override
  String loginFailed(String error) {
    return 'Giriş başarısız: $error';
  }

  @override
  String generalError(String message) {
    return 'Genel Hata: $message';
  }

  @override
  String get googleUser => 'Google Kullanıcısı';

  @override
  String get defaultBioReader => 'Merhaba, ben yeni bir okurum!';

  @override
  String get defaultBioWriter => 'Merhaba, ben yeni bir yazarım!';

  @override
  String get fillAllFields => 'Lütfen tüm alanları doldurun.';

  @override
  String get ageRestrictionError =>
      'Uygulamayı kullanabilmek için en az 13 yaşında olmalısınız.';

  @override
  String get unknownError => 'Bir hata oluştu, lütfen tekrar deneyin.';

  @override
  String get login => 'Giriş Yap';

  @override
  String get signup => 'Kayıt Ol';

  @override
  String get email => 'E-posta';

  @override
  String get invalidEmail => 'Geçersiz bir e-posta adresi girdiniz.';

  @override
  String get username => 'Kullanıcı Adı';

  @override
  String get usernameHint => 'Örn: kitapkurdu';

  @override
  String get usernameLengthError => 'En az 4 karakter.';

  @override
  String get usernameSpaceError => 'Boşluk içeremez.';

  @override
  String get password => 'Şifre';

  @override
  String get passwordLengthError => 'En az 6 karakter.';

  @override
  String get gender => 'Cinsiyet';

  @override
  String get female => 'Kadın';

  @override
  String get male => 'Erkek';

  @override
  String get preferNotToSay => 'Belirtmek İstemiyorum';

  @override
  String get birthDate => 'Doğum Tarihi';

  @override
  String get select => 'Seç';

  @override
  String get or => 'veya';

  @override
  String get google => 'Google';

  @override
  String get noAccountSignup => 'Hesabın yok mu? Kayıt Ol';

  @override
  String get haveAccountLogin => 'Zaten hesabın var mı? Giriş Yap';

  @override
  String get oneLastStep => 'Son bir adım kaldı! 🎉';

  @override
  String get completeInfoToContinue =>
      'Devam etmek için bilgilerinizi tamamlayın.';

  @override
  String get chooseUsername => 'Kullanıcı Adı Seçin';

  @override
  String get completeRegistration => 'Kaydı Tamamla';

  @override
  String get loginNeededTitle => 'Giriş Gerekli';

  @override
  String get loginNeededSubtitle =>
      'Bu işlemi yapabilmek için giriş yapmanız gerekiyor.';

  @override
  String get signInWithGoogle => 'Google ile Giriş Yap';

  @override
  String get signInWithApple => 'Apple ile Giriş Yap';

  @override
  String get otherLoginOptions => 'Diğer Giriş Seçenekleri';

  @override
  String get writerPortal => 'Yazar Portalı';

  @override
  String get continuingStories => 'DEVAM EDENLER';

  @override
  String get completedStories => 'TAMAMLANANLAR';

  @override
  String get saving => 'KAYDEDİLİYOR...';

  @override
  String get storyPublished => 'HİKAYE YAYIMLANDI!';

  @override
  String get draftCreated => 'TASLAK OLUŞTURULDU!';

  @override
  String get writeNewStory => 'YENİ HİKAYE YAZ';

  @override
  String get noCompletedStories => 'Tamamlanmış hikaye bulunamadı.';

  @override
  String get noStoriesYet => 'Henüz hikaye yok.';

  @override
  String get untitled => 'Başlıksız';

  @override
  String get draft => 'Taslak';

  @override
  String get createNewStory => 'Yeni Hikaye Oluştur';

  @override
  String get create => 'Oluştur';

  @override
  String get selectCover => 'KAPAK SEÇ';

  @override
  String get storyTitleLabel => 'HİKAYE BAŞLIĞI (KONU)';

  @override
  String get categoriesLabel => 'KATEGORİLER (SADECE 1 SEÇİM)';

  @override
  String get selectCategory => 'KATEGORİ SEÇİNİZ';

  @override
  String get selectCategorySingle => 'KATEGORİ SEÇ (SADECE 1)';

  @override
  String get heroes => 'KAHRAMANLAR';

  @override
  String get addCharacterName => 'KARAKTER ADI EKLE';

  @override
  String get targetAudience => 'HEDEF KİTLE';

  @override
  String get adultLabel => 'YETİŞKİN (+18)';

  @override
  String get descriptionIntro => 'AÇIKLAMA / GİRİŞ';

  @override
  String get writeIntroWithAI => 'AI ile Giriş Yaz';

  @override
  String get summaryHint =>
      'Okuyucuları etkileyecek bir giriş veya özet yaz...';

  @override
  String get addTagHint => 'Etiket Ekle (Enter ile)';

  @override
  String get copyrights => 'TELİF HAKLARI';

  @override
  String get copyrightType => 'TELİF TÜRÜ';

  @override
  String get allRightsReserved => 'Tüm Hakları Saklıdır';

  @override
  String get allRightsReservedDesc =>
      'Yazar bu çalışmanın tüm haklarına sahiptir. İzin alınmadan hiçbir bölümü kopyalanamaz veya çoğaltılamaz.';

  @override
  String get publicDomain => 'Kamu Malı';

  @override
  String get publicDomainDesc =>
      'Bu çalışma telif hakkı kısıtlamalarından muaftır. Herkes kullanabilir, değiştirebilir ve dağıtabilir.';

  @override
  String get creativeCommonsAttribution => 'Creative Commons (Atıf)';

  @override
  String get creativeCommonsAttributionDesc =>
      'Yazara uygun atıf yapıldığı sürece başkaları bu çalışmayı paylaşabilir ve uyarlayabilir.';

  @override
  String get creativeCommonsNonCommercial =>
      'Creative Commons (Ticari Olmayan)';

  @override
  String get creativeCommonsNonCommercialDesc =>
      'Başkaları bu çalışmayı yalnızca ticari olmayan amaçlarla ve atıf yaparak paylaşabilir ve uyarlayabilir.';

  @override
  String get copyrightAccept =>
      'Telif hakları kurallarını okudum ve hikayemin özgün olduğunu kabul ediyorum.';

  @override
  String get aiRequirementWarning =>
      'AI için Başlık, Kategori ve en az bir Karakter giriniz.';

  @override
  String get aiGenerating => 'AI hikaye girişi yazıyor... 🤖';

  @override
  String get introCreated => 'Giriş oluşturuldu! ✨';

  @override
  String get aiNoResponse => 'AI yanıt veremedi.';

  @override
  String get draftManagement => 'TASLAK YÖNETİMİ';

  @override
  String get published => 'YAYINDA';

  @override
  String get completed => 'TAMAMLANDI';

  @override
  String get storyCompletedMsg =>
      'Hikaye TAMAMLANDI olarak işaretlenecek.\nBu, hikayenin bittiğini ve yeni bölüm gelmeyeceğini gösterir.\n\nHikaye \'Tamamlananlar\' sekmesine taşınacaktır.';

  @override
  String get storyContinuingMsg =>
      'Hikaye tekrar DEVAM EDİYOR olarak işaretlenecek ve \'Devam Edenler\' sekmesine alınacaktır.';

  @override
  String get completeStoryQuestion => 'Hikayeyi Tamamla?';

  @override
  String get continueStoryQuestion => 'Devam Ettir?';

  @override
  String get storyCompletedSuccess => 'Hikaye tamamlandı! 🎉';

  @override
  String get storyReactivated => 'Hikaye tekrar aktif edildi.';

  @override
  String get editStoryDetails => 'Hikaye Bilgilerini Düzenle';

  @override
  String get isStoryPaidQuestion => 'Bu hikaye ücretli olacak mı?';

  @override
  String get publishing => 'Yayımlanıyor...';

  @override
  String get storyPublishedSuccess => 'Hikaye Yayımlandı!';

  @override
  String get chapterUpdated => 'Bölüm güncellendi!';

  @override
  String get chapterAdded => 'Bölüm Eklendi';

  @override
  String get wordCountBonus => '🌟 1000+ kelime! Puan kazanıldı.';

  @override
  String get chapterDeleted => 'Bölüm silindi.';

  @override
  String get deleteStoryQuestion => 'HİKAYEYİ SİL?';

  @override
  String get deleteStoryWarning =>
      'Bu işlem geri alınamaz.\n\n- Hikaye veritabanından silinecek.\n- Tüm bölümler silinecek.\n- Okuyucuların kütüphanesinden kalkacak.\n\nEmin misin?';

  @override
  String get yesDelete => 'Evet, Sil';

  @override
  String get generalStats => 'GENEL İSTATİSTİKLER';

  @override
  String get totalWords => 'TOPLAM KELİME';

  @override
  String get totalComments => 'TOPLAM YORUM';

  @override
  String get totalLikes => 'TOPLAM BEĞENİ';

  @override
  String get readDuration => 'OKUNMA SÜRESİ';

  @override
  String get chapterInteractionAnalysis => 'BÖLÜM ETKİLEŞİM ANALİZİ';

  @override
  String get mostRatedChapter => 'EN ÇOK PUANLANAN BÖLÜM';

  @override
  String get mostCommentedChapter => 'EN ÇOK YORUM YAPILAN BÖLÜM';

  @override
  String get scopeAnalysis => 'KAPSAM ANALİZİ';

  @override
  String get longestChapter => 'EN UZUN BÖLÜM';

  @override
  String get shortestChapter => 'EN KISA BÖLÜM';

  @override
  String get noData => 'Veri Yok';

  @override
  String get noChaptersAdded => 'HENÜZ BÖLÜM EKLENMEMİŞ.';

  @override
  String get scheduled => 'ZAMANLANDI';

  @override
  String get publishToAddChapters =>
      'BÖLÜM EKLEMEK İÇİN ÖNCE HİKAYEYİ YAYIMLA.';

  @override
  String get writeNewChapter => 'YENİ BÖLÜM YAZ';

  @override
  String get untitledChapter => 'İsimsiz Bölüm';

  @override
  String get editorLoadError => 'Editör yükleme hatası';

  @override
  String get chapterUpper => 'BÖLÜM';

  @override
  String get aiWriterAssistant => '✨ AI Yazarlık Asistanı';

  @override
  String get continueStory => 'Hikayeyi Devam Ettir';

  @override
  String get aiContinueDesc => 'Önceki bölümleri de analiz ederek yazar.';

  @override
  String get createDraftScene => 'Taslak / Sahne Oluştur';

  @override
  String get aiDraftDesc => 'Konu ve karakter vererek sahne yazdır.';

  @override
  String get fixGrammar => 'İmla ve Anlatımı Düzelt';

  @override
  String get aiFixDesc => 'Mevcut metni düzenler.';

  @override
  String get sceneCreator => 'Sahne Oluşturucu';

  @override
  String get sceneTopic => 'Sahne Konusu / Olay';

  @override
  String get sceneTopicHint => 'Örn: Ahmet eski bir sandık bulur...';

  @override
  String get sceneCharacters => 'Sahnedeki Karakterler';

  @override
  String get sceneCharactersHint => 'Örn: Ahmet, Ayşe...';

  @override
  String get aiReadingHistory =>
      'Geçmiş bölümler okunuyor ve devam ediliyor... 📖';

  @override
  String get storyContinued => 'Hikaye devam ettirildi! ✨';

  @override
  String get turkish => 'Türkçe';

  @override
  String get english => 'English';

  @override
  String get russian => 'Rusça';

  @override
  String get german => 'Almanca';

  @override
  String get french => 'Fransızca';

  @override
  String get spanish => 'İspanyolca';

  @override
  String get italian => 'İtalyanca';

  @override
  String get aiThinking => 'AI düşünüyor... 🤖';

  @override
  String get added => 'Eklendi';

  @override
  String get aiResults => 'AI Sonuçları';

  @override
  String get publishingOptions => 'Yayımlama Seçenekleri';

  @override
  String get publishNow => 'Hemen Yayımla';

  @override
  String get publishNowDesc => 'Bölüm anında okuyuculara görünür.';

  @override
  String get schedulePublish => 'İleri Tarihli Yayımla';

  @override
  String get schedulePublishDesc => 'Tarih ve saati kaydırarak seç.';

  @override
  String get selectDate => 'Tarih Seç';

  @override
  String get deleteChapter => 'Bölümü Sil';

  @override
  String get deleteChapterConfirm =>
      'Bu bölümü silmek istediğinizden emin misiniz?';

  @override
  String get draftSaved => 'Taslak kaydedildi.';

  @override
  String get editChapter => 'Bölümü Düzenle';

  @override
  String get newChapter => 'Yeni Bölüm';

  @override
  String get chapterTitleLabel => 'Bölüm Başlığı';

  @override
  String wordCount(int count) {
    return '$count Kelime';
  }

  @override
  String get attention => 'DİKKAT!';

  @override
  String get seederWarning =>
      'Bu işlem veritabanına 50 kullanıcı ve yüzlerce hikaye ekleyecek. Devam edilsin mi?';

  @override
  String get seederSuccess => 'Test verileri başarıyla oluşturuldu!';

  @override
  String get fixingData => 'Veriler onarılıyor... Lütfen bekleyin.';

  @override
  String get dataFixed =>
      'Veriler başarıyla onarıldı! Artık arama yapabilirsiniz.';

  @override
  String get logoUpdated => 'LOGO GÜNCELLENDİ!';

  @override
  String get logoReset => 'VARSAYILAN LOGOYA DÖNÜLDÜ.';

  @override
  String get paymentSuccess => 'ÖDEME BAŞARIYLA YAPILDI.';

  @override
  String get requestRejected => 'TALEP REDDEDİLDİ';

  @override
  String get userVerified => 'KULLANICI DOĞRULANDI! MAVİ TİK VERİLDİ.';

  @override
  String get featuredLimitError => 'VİTRİNE EN FAZLA 5 KİTAP KOYABİLİRSİNİZ.';

  @override
  String get addedToFeatured => 'KİTAP VİTRİNE EKLENDİ!';

  @override
  String get removedFromFeatured => 'KİTAP VİTRİNDEN KALDIRILDI!';

  @override
  String get addNewPackage => 'YENİ PAKET EKLE';

  @override
  String get editPackage => 'PAKETİ DÜZENLE';

  @override
  String get coinAmountHint => 'COIN MİKTARI (ÖRN: 100)';

  @override
  String get priceHint => 'FİYAT (TL) (ÖRN: 39.99)';

  @override
  String get deleteConfirmation => 'Silme Onayı';

  @override
  String get packageDeleteWarning => 'BU PAKET MAĞAZADAN KALDIRILACAK.';

  @override
  String get adminPanel => 'YÖNETİCİ PANELİ';

  @override
  String get dashboard => 'ÖZET';

  @override
  String get sales => 'SATIŞLAR';

  @override
  String get payments => 'ÖDEMELER';

  @override
  String get approvals => 'ONAYLAR';

  @override
  String get store => 'MAĞAZA';

  @override
  String get showcase => 'VİTRİN';

  @override
  String get settings => 'AYARLAR';

  @override
  String get generalStatus => 'GENEL DURUM';

  @override
  String get totalRevenue => 'TOPLAM GELİR';

  @override
  String get totalExpense => 'TOPLAM GİDER';

  @override
  String get netProfit => 'NET KÂR (KASA)';

  @override
  String get totalSales => 'TOPLAM SATIŞ';

  @override
  String get paidRequests => 'ÖDENEN TALEP';

  @override
  String get databaseTools => 'VERİTABANI ARAÇLARI';

  @override
  String get createTestData => 'TEST VERİSİ OLUŞTUR (50 KULLANICI)';

  @override
  String get fixData => 'MEVCUT VERİLERİ ONAR (Keywords Ekle)';

  @override
  String get searchNameOrEmail => 'İSİM VEYA E-POSTA ARA';

  @override
  String get noRecordFound => 'KAYIT BULUNAMADI.';

  @override
  String get noRequests => 'TALEP YOK.';

  @override
  String get noPendingRequests => 'BEKLEYEN BAŞVURU YOK.';

  @override
  String get noEmail => 'E-POSTA YOK';

  @override
  String get noPackagesAdd => 'PAKET YOK. EKLE (+)';

  @override
  String get codexCoin => 'CODEX COIN';

  @override
  String get searchBookTitle => 'KİTAP BAŞLIĞI ARA...';

  @override
  String get bookNotFound => 'KİTAP BULUNAMADI.';

  @override
  String showcaseNumber(int number) {
    return 'Vitrin Numarası: $number';
  }

  @override
  String get addToShowcase => 'VİTRİNE KOY';

  @override
  String get full5of5 => 'DOLU (5/5)';

  @override
  String get appearanceLogo => 'GÖRÜNÜM & LOGO';

  @override
  String get currentLogo => 'MEVCUT LOGO';

  @override
  String get uploadLogo => 'LOGO YÜKLE';

  @override
  String get resetToDefault => 'VARSAYILANA DÖN';

  @override
  String logoSize(int size) {
    return 'LOGO BOYUTU: ${size}px';
  }

  @override
  String get themeColors => 'TEMA RENKLERİ';

  @override
  String get primaryColor => 'ANA RENK';

  @override
  String get backgroundColor => 'ARKAPLAN RENGİ';

  @override
  String get pickColor => 'RENK SEÇ';

  @override
  String get editorsChoice => 'EDİTÖRÜN SEÇİMİ';

  @override
  String get readNow => 'HEMEN OKU';

  @override
  String get storiesOfTheDay => 'GÜNÜN HİKAYELERİ 📅';

  @override
  String get completedStoriesSection => 'TAMAMLANAN HİKAYELER ✅';

  @override
  String get codexPicks => 'CODEX SİZİN İÇİN SEÇTİ ✨';

  @override
  String get immersiveStories => 'OKURKEN KENDİNİZİ ALAMAYACAKSINIZ 😲';

  @override
  String get codexOriginals => 'CODEX ORIGINALS';

  @override
  String get popularTrend => 'POPÜLER & TREND';

  @override
  String get browseCategories => 'KATEGORİLERE GÖZ ATIN';

  @override
  String get homeTab => 'Ana Sayfa';

  @override
  String get exploreTab => 'KEŞFET';

  @override
  String get writeTab => 'Yaz';

  @override
  String get libraryTab => 'KÜTÜPHANE';

  @override
  String get profileTab => 'PROFİL';

  @override
  String get codexAiEnabled => 'CODEX AI AKTİF';

  @override
  String get aiRequirementTitle => '💡 Sistem Gereksinimleri';

  @override
  String get aiRequirementBody =>
      'Codex AI, hikaye karakterleriyle gerçek zamanlı sohbet etmenizi sağlayan yüksek performanslı bir yapay zekadır. En iyi deneyim için cihazınızın aşağıdaki özelliklere sahip olması önerilir:';

  @override
  String get aiWarningRisk =>
      '⚠️ Uyarı: Gereksinimleri karşılamayan cihazlarda uygulama yavaşlayabilir veya beklenmedik şekilde kapanabilir.';

  @override
  String get aiMinRam => '• Minimum 4GB RAM (6GB+ önerilir)';

  @override
  String get aiGpuRequired => '• OpenCL destekli Grafik İşlemci (GPU)';

  @override
  String get startAiChat => 'Sohbeti Başlat';

  @override
  String get writersOfWeek => 'HAFTANIN YAZARLARI';

  @override
  String get mostActive => 'EN AKTİFLER';

  @override
  String get continueReading => 'OKUMAYA DEVAM ET';

  @override
  String get whereYouLeftOff => 'Kaldığınız Yer';

  @override
  String get noStories => 'Henüz hikaye yok.';

  @override
  String get writersFlow => 'Haftanın Yazarları Akışı';

  @override
  String get storyDownloading => 'Hikaye İndiriliyor...';

  @override
  String get downloadComplete => 'İndirme tamamlandı!';

  @override
  String get deleteConfirmationTitle => 'Silinsin mi?';

  @override
  String get deleteConfirmationBody =>
      'Bu hikaye cihazınızdan silinecek ve çevrimdışı okunamayacak.';

  @override
  String get downloadsDeleted => 'İndirilenler Silindi.';

  @override
  String get addedToLibrary => 'Kütüphaneye Eklendi!';

  @override
  String get removedFromLibrary => 'Kütüphaneden Çıkarıldı.';

  @override
  String get offlineWarning => 'İnternet yok ve hikaye indirilmemiş.';

  @override
  String get offlineSelectChapter =>
      'Çevrimdışı Mod: Lütfen listeden bölüm seçin.';

  @override
  String get noChapters => 'Henüz bölüm yok.';

  @override
  String get chapter => 'Bölüm';

  @override
  String get chapters => 'Bölümler';

  @override
  String get chapterNotDownloaded => 'Bu bölüm indirilmemiş!';

  @override
  String get lockedChapter => 'Kilitli Bölüm';

  @override
  String get lockedContentWarning =>
      'Bu bölüm Codex Original içeriğidir. Okumak için kilidi açmalısınız.';

  @override
  String get unlock => 'Kilidi Aç';

  @override
  String get unlockCost => 'Bedel: 5 Coin';

  @override
  String get chapterUnlockedEnjoy => 'Kilit Açıldı! Keyifli Okumalar.';

  @override
  String get insufficientCoins => 'Yetersiz Coin';

  @override
  String get insufficientCoinsBody =>
      'Cüzdanınızda yeterli bakiye yok. Mağazaya gitmek ister misiniz?';

  @override
  String get goToStore => 'Mağazaya Git';

  @override
  String get tipSent => 'Bahşiş Gönderildi!';

  @override
  String get supportAuthor => 'Yazara Destek Ol';

  @override
  String get supportAuthorBody =>
      'Bu hikayeyi beğendiysen yazara Coin göndererek teşekkür edebilirsin.';

  @override
  String get likes => 'Beğeni';

  @override
  String get comments => 'Yorum';

  @override
  String get views => 'görüntülenme';

  @override
  String get readingTime => 'dk okuma';

  @override
  String get offlineMode => 'Çevrimdışı Mod';

  @override
  String get storyDownloadedOfflineMsg =>
      'Bu hikaye indirilmiştir. Okumaya başlayabilirsiniz.';

  @override
  String get deleteOfflineData => 'Hikayeyi Sil (Offline Veri)';

  @override
  String get noInternetOrStoryNotFound =>
      'İnternet yok veya hikaye bulunamadı.';

  @override
  String get author => 'Yazar';

  @override
  String get noSummary => 'Özet yok.';

  @override
  String get summary => 'Açıklama';

  @override
  String get characters => 'Kahramanlar';

  @override
  String get adultWarning => 'YETİŞKİN (+18)';

  @override
  String get general => 'Genel';

  @override
  String get copyrightUnknown => 'Telif Hakkı Belirtilmemiş';

  @override
  String get startReading => 'Okumaya Başla';

  @override
  String get youMayAlsoLike => 'Ayrıca Sevebilecekleriniz';

  @override
  String get cost5Coins => 'Bedel: 5 Coin';

  @override
  String get chapterUnlockedMsg => 'Kilit Açıldı! Keyifli Okumalar.';

  @override
  String get tipSentMsg => 'Bahşiş Gönderildi!';

  @override
  String get downloadCompleteMsg => 'İndirme Tamamlandı!';

  @override
  String get insufficientBalance => 'YETERSİZ BAKİYE';

  @override
  String get tipSentSuccess => 'BAHŞİŞ GÖNDERİLDİ! 🎉';

  @override
  String get chapterLockedTitle => 'Bu Bölüm Kilitli';

  @override
  String get chapterLockedDesc =>
      'Codex Original serisine ait bu bölümü okumak için kilidini açmalısın.';

  @override
  String get unlockWith5Coins => '5 Coin ile Kilidi Aç';

  @override
  String get addInlineComment => 'Satır İçi Yorum Ekle';

  @override
  String get commentedText => 'Yorum Yapılan Metin:';

  @override
  String get yourComment => 'Yorumunuz:';

  @override
  String get writeYourOpinion => 'Görüşlerinizi yazın...';

  @override
  String get saveComment => 'Yorumu Kaydet';

  @override
  String get inlineCommentSaved => 'Satır içi yorumunuz kaydedildi!';

  @override
  String get chapterComments => 'Bölüm Yorumları';

  @override
  String get inlineComments => 'Satır İçi Yorumlar';

  @override
  String get beFirstToComment => 'İlk yorumu sen yap!';

  @override
  String get noInlineComments =>
      'Henüz satır içi yorum yok. Metin seçip yorum butonuna basarak ekle!';

  @override
  String get writeChapterComment => 'Bölüm yorumunuzu yazın...';

  @override
  String get commentSent => 'Yorum gönderildi!';

  @override
  String get appearanceSettings => 'Görünüm Ayarları';

  @override
  String get theme => 'Tema';

  @override
  String get dayTheme => 'Gündüz';

  @override
  String get sepiaTheme => 'Sepia';

  @override
  String get nightTheme => 'Gece';

  @override
  String get fontSize => 'Yazı Boyutu';

  @override
  String get fontType => 'Yazı Tipi';

  @override
  String get defaultFont => 'Varsayılan';

  @override
  String get serifFont => 'Tırnaklı';

  @override
  String get monospaceFont => 'Daktilo';

  @override
  String get supportWriterTitle => 'YAZARA DESTEK OL 🎁';

  @override
  String get supportWriterDesc =>
      'Yazara coin göndererek teşekkür edebilirsin.';

  @override
  String get editProfile => 'PROFİLİ DÜZENLE';

  @override
  String get setProfilePic => 'Profil Resmini Ayarla';

  @override
  String get setCoverPic => 'Kapak Resmini Ayarla';

  @override
  String get usernameError =>
      'Kullanıcı adı en az 4 karakter olmalı ve boşluk içermemeli.';

  @override
  String get basicInfo => 'Temel Bilgiler';

  @override
  String get displayName => 'Görünen Ad';

  @override
  String get usernameLabel => 'Kullanıcı Adı';

  @override
  String get bioLabel => 'Biyografi';

  @override
  String get details => 'Detaylar';

  @override
  String get location => 'Konum';

  @override
  String get birthDateLabel => 'Doğum Tarihi';

  @override
  String get writingStyle => 'Yazım Tarzı';

  @override
  String get website => 'İnternet Sitesi';

  @override
  String get favGenre => 'Favori Türler';

  @override
  String get updateFullStory => 'TÜM HİKAYEYİ GÜNCELLE';

  @override
  String get updated => 'Güncellendi!';

  @override
  String get writerWallet => 'Yazar Cüzdanı 💰';

  @override
  String get pleaseLogin => 'Lütfen giriş yapın.';

  @override
  String get walletNotFound => 'Cüzdan verisi bulunamadı.';

  @override
  String get activateWallet => 'Cüzdanı Aktifleştir';

  @override
  String get totalEarnings => 'Toplam Hakediş';

  @override
  String get earned => 'Kazanılan';

  @override
  String get commission => 'Kesinti';

  @override
  String get net => 'Net';

  @override
  String get withdrawMoney => 'Para Çek';

  @override
  String get lastTransactions => 'Son İşlemler';

  @override
  String get noTransactions => 'Henüz işlem yok.';

  @override
  String get boughtChapter => 'bir bölüm satın aldı';

  @override
  String get withdrawalRequest => 'Para Çekme Talebi';

  @override
  String withdrawableAmount(double amount) {
    return 'Çekilebilir Tutar: $amount ₺';
  }

  @override
  String get fullName => 'Ad Soyad';

  @override
  String get iban => 'IBAN';

  @override
  String get amountTL => 'Tutar (TL)';

  @override
  String get submitRequest => 'Talebi Gönder';

  @override
  String get requestReceived => 'Çekim talebiniz alındı!';

  @override
  String get newFollower => 'Yeni Takipçi 🎉';

  @override
  String get startedFollowingYou => 'seni takip etmeye başladı!';

  @override
  String get unfollow => 'TAKİBİ BIRAK';

  @override
  String get follow => 'Takip Et';

  @override
  String get weeklyRank => 'HAFTALIK SIRALAMA';

  @override
  String youAreRanked(int rank) {
    return '#$rank. SIRADASIN';
  }

  @override
  String get readingStats => 'OKUMA İSTATİSTİKLERİ';

  @override
  String get words => 'KELİME';

  @override
  String get books => 'KİTAP';

  @override
  String get points => 'PUAN';

  @override
  String get streak => 'SERİ';

  @override
  String get badgeCollection => 'ROZET KOLEKSİYONU';

  @override
  String get favGenres => 'SEVDİĞİ TÜRLER';

  @override
  String get viewTable => 'TABLOYA BAK';

  @override
  String get stories => 'HİKAYELER';

  @override
  String get boards => 'PANOLAR';

  @override
  String get achievements => 'BAŞARIMLAR';

  @override
  String get about => 'HAKKINDA';

  @override
  String get addNewPhoto => 'YENİ FOTOĞRAF EKLE';

  @override
  String get uploading => 'Yükleniyor...';

  @override
  String get boardEmpty => 'PANO BOŞ';

  @override
  String get sharePhoto => 'FOTOĞRAF PAYLAŞ';

  @override
  String get writeDescription => 'Açıklama yaz...';

  @override
  String get fastUploadStarted => 'Hızlı yükleme başlatıldı...';

  @override
  String get success => 'BAŞARILI!';

  @override
  String get deletePhotoWarning =>
      'Bu fotoğraf panonuzdan kalıcı olarak silinecek.';

  @override
  String get photoDeleted => 'Fotoğraf silindi.';

  @override
  String get wordHunter => 'KELİME AVCISI';

  @override
  String get chapterBeast => 'BÖLÜM CANAVARI';

  @override
  String get masterWriter => 'USTA YAZAR';

  @override
  String get wordWizard => 'KELİME BÜYÜCÜSÜ';

  @override
  String get commentator => 'YORUMCU';

  @override
  String get critic => 'ELEŞTİRMEN';

  @override
  String get phenomenon => 'FENOMEN';

  @override
  String get explorer => 'KAŞİF';

  @override
  String get streakCatcher => 'SERİ YAKALAYICI';

  @override
  String get librarian => 'KÜTÜPHANECİ';

  @override
  String noStoriesInCat(String category) {
    return '\'$category\' kategorisinde hikaye yok.';
  }

  @override
  String get messages => 'Mesajlar';

  @override
  String get noMessagesYet => 'Henüz mesajın yok.';

  @override
  String get searchUser => 'Kullanıcı ara...';

  @override
  String get userNotFound => 'Kullanıcı bulunamadı';

  @override
  String get noChatHistory => 'Henüz mesaj yok. Merhaba de! 👋';

  @override
  String get photoMessage => '📷 Fotoğraf';

  @override
  String get writeMessage => 'Mesaj yaz...';

  @override
  String get rooms => 'Odalar';

  @override
  String get pinnedMessages => 'Sabitlenmiş Mesajlar';

  @override
  String slowModeHint(int count) {
    return 'Yavaş mod (${count}sn)';
  }

  @override
  String messageInRoomHint(String roomName) {
    return '# $roomName odasına mesaj gönder';
  }

  @override
  String get searchMessagesHint => 'Mesajlarda Ara...';

  @override
  String get channelType => 'Kanal Türü';

  @override
  String get generalChannel => 'genel';

  @override
  String get announcementChannel => 'Duyuru (Sadece yöneticiler paylaşabilir)';

  @override
  String get onlyAdminsCanPost =>
      'Bu kanalda sadece yöneticiler paylaşım yapabilir.';

  @override
  String get channelName => 'Kanal Adı';

  @override
  String get readingBuddy => 'Okuma Arkadaşı';

  @override
  String get matchModeClosed => 'Eşleşme Modu Kapalı';

  @override
  String get matchModeDesc =>
      'Eşleşme sistemini açarak seninle aynı kitapları okuyan kişilerle tanışabilirsin.\n\nFotoğrafların ve ilginç bulduğun içerikler kartında görünecektir.';

  @override
  String get startMatching => 'Eşleşmeye Başla';

  @override
  String get whoAreYouLookingFor => 'Kimi Arıyorsun?';

  @override
  String get everyone => 'Herkes';

  @override
  String get matchFound => '🔥 EŞLEŞME!';

  @override
  String matchedWith(String name) {
    return '$name ile eşleştin!';
  }

  @override
  String get startChattingDesc =>
      'Sohbetler ekranında konuşmaya başlayabilirsin.';

  @override
  String get keepSwiping => 'Kaydırmaya Devam Et';

  @override
  String get writeMessageBtn => 'Mesaj Yaz';

  @override
  String get noOneLeft => 'Şu an eşleşecek kimse kalmadı.';

  @override
  String noOneInCat(String category) {
    return '$category kategorisinde kimse bulunamadı.';
  }

  @override
  String get resetHistoryRetry => 'Geçmişi Sıfırla ve Tekrar Dene';

  @override
  String get sameBookReason => 'Aynı Kitabı Okuyor 📖';

  @override
  String get commonInterestsReason => 'Ortak İlgi Alanları 🎭';

  @override
  String get discoverNewReason => 'Yeni Biri Keşfet 👋';

  @override
  String get myLibrary => 'KÜTÜPHANEM';

  @override
  String get downloads => 'İNDİRİLENLER';

  @override
  String get libraryEmpty =>
      'Kütüphanen boş.\nKeşfet\'ten yeni hikayeler ekle!';

  @override
  String get downloadsEmpty =>
      'İndirilen hikaye yok.\nHikaye detayından indirebilirsin.';

  @override
  String get deletingAllNotifications => 'Tüm bildirimleriniz siliniyor...';

  @override
  String get noNotificationsToDelete => 'Zaten silinecek bir bildirim yok.';

  @override
  String notificationsDeletedSuccess(int count) {
    return '$count adet bildirim başarıyla silindi.';
  }

  @override
  String deleteError(String error) {
    return 'Silme sırasında hata oluştu: $error';
  }

  @override
  String get notifications => 'Bildirimler';

  @override
  String get deleteAllConfirm => 'Tümünü Sil';

  @override
  String get deleteAllWarning =>
      'Tüm bildirimleri silmek istediğinize emin misiniz?';

  @override
  String get profileInfoMissing =>
      'Profil bilgisi eksik. Bildirim kaydı hatalı.';

  @override
  String get noNotifications => 'Henüz bildirim yok.';

  @override
  String get newChapterPrefix => 'Yeni Bölüm: ';

  @override
  String get newInlineCommentTitle => 'Yeni Satır İçi Yorum 💬';

  @override
  String commentedOnSelection(String name) {
    return '$name seçiminize yorum yaptı.';
  }

  @override
  String get deleteAccountWarning =>
      '30 gün içinde tekrar giriş yaparsan hesabını kurtarabilirsin.\n30 günün sonunda tüm verilerin KALICI OLARAK SİLİNECEKTİR.';

  @override
  String get continueBtn => 'DEVAM ET';

  @override
  String get securityCheck => 'GÜVENLİK KONTROLÜ';

  @override
  String get enterPasswordConfirm =>
      'İşlemi onaylamak için lütfen şifreni gir.';

  @override
  String get verificationRequest => 'DOĞRULAMA BAŞVURUSU';

  @override
  String get verificationRequestDesc =>
      'Hesabının orijinal ve kayda değer olduğunu onaylıyor musun?\n\nBaşvuruyu gönderdiğinde, Yönetici Panelinde bir istek oluşturulacaktır.';

  @override
  String get submitApplication => 'BAŞVURUYU GÖNDER';

  @override
  String get applicationSent => 'Başvurunuz başarıyla gönderildi!';

  @override
  String get verifiedAccount => 'ONAYLI HESAP';

  @override
  String get applicationUnderReview => 'BAŞVURU İNCELENİYOR';

  @override
  String get requestVerification => 'DOĞRULAMA İSTE';

  @override
  String get account => 'HESAP';

  @override
  String get logout => 'ÇIKIŞ YAP';

  @override
  String get codexStore => 'Codex Mağazası 💎';

  @override
  String get webPaymentNotSupported => 'Web Sürümünde Ödeme Desteklenmiyor';

  @override
  String get useMobileForCoins =>
      'Coin satın almak veya reklam izlemek için lütfen\nmobil uygulamamızı kullanın.';

  @override
  String get paymentFailed => 'Ödeme başarısız oldu.';

  @override
  String coinsLoadedSuccess(int amount) {
    return 'Başarılı! $amount Coin yüklendi.';
  }

  @override
  String get freeCoin => 'Ücretsiz Coin';

  @override
  String get watchAdEarnCoin => 'Reklam izle, 1 Coin kazan!';

  @override
  String get watch => 'İZLE';

  @override
  String get googlePlayPackages => 'Google Play Paketleri';

  @override
  String get appStorePackages => 'App Store Paketleri';

  @override
  String get productNotFound => 'Ürün bulunamadı.';

  @override
  String get storeConnectionFailed => 'Mağaza bağlantısı kurulamadı.';

  @override
  String get leaderboard => 'Liderler Tablosu 🏆';

  @override
  String get metricWord => 'Kelime';

  @override
  String get metricRating => 'Puanlama';

  @override
  String get metricFollower => 'Takipçi';

  @override
  String shareImageText(String url) {
    return 'Bu görsele Codex uygulamasından göz at: $url';
  }

  @override
  String get ended => 'BİTTİ';

  @override
  String get continueReadingBtn => 'Okumaya Devam Et';

  @override
  String get newMatchGreeting => 'Yeni bir eşleşme! Merhaba de 👋';

  @override
  String get ongoing => 'Devam Ediyor';

  @override
  String get newStory => 'Yeni Hikaye';

  @override
  String get categorySelectLabel => 'Kategori Seçimi';

  @override
  String get youngAdult => 'Genç Yetişkin';

  @override
  String get newAdult => 'Yeni Yetişkin';

  @override
  String get adult => 'Yetişkin';

  @override
  String get createStoryTitle => 'Hikaye Oluştur';

  @override
  String get createButton => 'Oluştur';

  @override
  String get coverSelect => 'Kapak Seç';

  @override
  String get pickCategory => 'Kategori Seç';

  @override
  String get addCharacterLabel => 'Karakter Ekle';

  @override
  String get targetAudienceLabel => 'Hedef Kitle';

  @override
  String get descriptionIntroLabel => 'Tanıtım Yazısı';

  @override
  String get aiIntroButton => 'AI ile Tanıtım Yaz';

  @override
  String get introHint => 'Hikayenizi kısaca okuyuculara tanıtın...';

  @override
  String get addTagLabel => 'Etiket Ekle';

  @override
  String get copyrightsLabel => 'Telif Hakları';

  @override
  String get copyrightTypeLabel => 'Telif Hakkı Türü';

  @override
  String get copyrightAcceptLabel =>
      'Telif haklarını ve kuralları kabul ediyorum.';

  @override
  String get searchHint => 'Kitap, konu veya etiket ara...';

  @override
  String categorySearchHint(String categoryName) {
    return '$categoryName kategorisinde ara...';
  }

  @override
  String get works => 'Çalışmalar';

  @override
  String get woman => 'Kadın';

  @override
  String get man => 'Erkek';

  @override
  String get startChatting => 'Sohbete Başla';

  @override
  String get matchScreenTitle => 'Eşleşme Ekranı';

  @override
  String get filter => 'Filtrele';

  @override
  String get noMatchesLeft => 'Eşleşme Kalmadı';

  @override
  String noMatchesFilter(String gender) {
    return '$gender kategorisinde eşleşme yok';
  }

  @override
  String get resetHistory => 'Geçmişi Sıfırla';

  @override
  String get notSpecified => 'Belirtilmemiş';

  @override
  String get catAction => 'Aksiyon';

  @override
  String get catSciFi => 'Bilim Kurgu';

  @override
  String get catDystopia => 'Distopya';

  @override
  String get catFantasy => 'Fantastik';

  @override
  String get catTeen => 'Genç Kurgu';

  @override
  String get catChickLit => 'Kadın Kurgu';

  @override
  String get catThriller => 'Gerilim';

  @override
  String get catMystery => 'Gizem';

  @override
  String get catHorror => 'Korku';

  @override
  String get catWerewolf => 'Kurtadam';

  @override
  String get catNonFiction => 'Kurgu Dışı';

  @override
  String get catHumor => 'Mizah';

  @override
  String get catParanormal => 'Paranormal';

  @override
  String get catRomance => 'Romantik';

  @override
  String get catSpiritual => 'Manevi';

  @override
  String get catPoetry => 'Şiir';

  @override
  String get catHistorical => 'Tarihi Kurgu';

  @override
  String get catVampire => 'Vampir';

  @override
  String get catLiterary => 'Edebi Kurgu';

  @override
  String get catFanfic => 'Hayran Kurgusu';

  @override
  String get catDrama => 'Dram';

  @override
  String get catFuturistic => 'Fütüristik';

  @override
  String get catClassics => 'Dünya Klasikleri';

  @override
  String get catBiography => 'Biyografi / Otobiyografi';

  @override
  String get catPhilosophy => 'Felsefe';

  @override
  String get catNovella => 'Novella';

  @override
  String get cantStopReading => 'Okumayı Bırakamayacaksın';

  @override
  String get home => 'Ana Sayfa';

  @override
  String get explore => 'Keşfet';

  @override
  String get write => 'Yaz';

  @override
  String get library => 'Kütüphane';

  @override
  String get profile => 'Profil';

  @override
  String get writersOfTheWeek => 'Haftanın Yazarları';

  @override
  String get downloaded => 'İndirilenler';

  @override
  String get emptyLibrary =>
      'Kütüphanen şu an boş. Keşfet kısmından yeni hikayeler ekleyebilirsin.';

  @override
  String get emptyDownloads => 'Henüz indirilmiş bir hikaye yok.';

  @override
  String get sendTip => 'Bahşiş Gönder';

  @override
  String get profileTitle => 'Profil';

  @override
  String get followers => 'takipçi';

  @override
  String get following => 'Takip Ediliyor';

  @override
  String get readingLists => 'KOLEKSİYONLAR';

  @override
  String get aboutMe => 'Hakkımda';

  @override
  String get joined => 'Katılım';

  @override
  String get logOut => 'ÇIKIŞ YAP';

  @override
  String get deleteAccount => 'Hesabı Sil';

  @override
  String get noWorksYet => 'Henüz paylaşılan bir çalışma yok.';

  @override
  String get noReadingLists => 'Henüz oluşturulmuş okuma listesi yok.';

  @override
  String get editProfileTitle => 'Profili Düzenle';

  @override
  String get changeProfilePhoto => 'Profil Fotoğrafını Değiştir';

  @override
  String get changeCoverPhoto => 'Kapak Fotoğrafını Değiştir';

  @override
  String get enterUsername => 'Kullanıcı adı giriniz';

  @override
  String get bioHint => 'Kendinizden kısaca bahsedin...';

  @override
  String get websiteHint => 'Web sitesi veya sosyal medya linki';

  @override
  String get locationHint => 'Şehir, Ülke';

  @override
  String get saveChanges => 'Değişiklikleri Kaydet';

  @override
  String get profileUpdated => 'Profil başarıyla güncellendi!';

  @override
  String get uploadingImage => 'Fotoğraf yükleniyor...';

  @override
  String get imageUploadError => 'Fotoğraf yüklenirken hata oluştu.';

  @override
  String get enterValidUrl => 'Lütfen geçerli bir internet adresi giriniz.';

  @override
  String get createdBoards => 'Oluşturulan Panolar';

  @override
  String get earnedBadges => 'Kazanılan Rozetler';

  @override
  String get totalPoints => 'Toplam Puan';

  @override
  String get userBio => 'Kullanıcı Biyografisi';

  @override
  String get noBadgesYet => 'Henüz rozet kazanılmadı.';

  @override
  String get supportButton => 'Destek Ol';

  @override
  String get sendGift => 'Hediye Gönder';

  @override
  String get gift => 'Hediye';

  @override
  String get supportConfirmTitle => 'Yazara Destek';

  @override
  String get supportConfirmMsg =>
      'Bu hikayeyi desteklemek için Coin göndermek ister misiniz?';

  @override
  String get giftSentThanks => 'Desteğiniz için teşekkürler! 🎁';

  @override
  String get onlineStatus => 'Çevrimiçi';

  @override
  String get offlineStatus => 'Çevrimdışı';

  @override
  String get typingStatus => 'Yazıyor...';

  @override
  String lastSeen(String time) {
    return 'Son görülme: $time';
  }

  @override
  String get typeSomething => 'Bir şeyler yaz...';

  @override
  String get deleteChatTitle => 'Sohbeti Sil';

  @override
  String get deleteChatConfirm =>
      'Bu sohbet kalıcı olarak silinecek. Emin misiniz?';

  @override
  String get blockUserTitle => 'Kullanıcıyı Engelle';

  @override
  String get blockUserConfirm =>
      'Bu kullanıcıyı engellemek istediğinize emin misiniz?';

  @override
  String get muteNotifications => 'Bildirimleri Sessize Al';

  @override
  String get unmuteNotifications => 'Bildirimleri Aç';

  @override
  String get yesterday => 'Dün';

  @override
  String get audioMessage => 'Sesli Mesaj';

  @override
  String get videoMessage => 'Video';

  @override
  String get fileMessage => 'Dosya';

  @override
  String get markAllRead => 'Tümünü okundu işaretle';

  @override
  String get clearAll => 'Tümünü Temizle';

  @override
  String get notificationSettings => 'Bildirim Ayarları';

  @override
  String newFollowerNotif(String name) {
    return '$name seni takip etmeye başladı.';
  }

  @override
  String likedStoryNotif(String name, String storyTitle) {
    return '$name hikayeni beğendi: $storyTitle';
  }

  @override
  String commentedNotif(String name) {
    return '$name hikayene yorum yaptı.';
  }

  @override
  String newChapterNotif(String storyTitle) {
    return 'Yeni Bölüm';
  }

  @override
  String get systemMessage => 'Sistem Mesajı';

  @override
  String get earlier => 'Daha Önce';

  @override
  String get newNotif => 'Yeni';

  @override
  String get monthlyRank => 'Aylık Sıralama';

  @override
  String get allTimeRank => 'Tüm Zamanlar';

  @override
  String get topWriters => 'En İyi Yazarlar';

  @override
  String get topReaders => 'En Çok Okuyanlar';

  @override
  String get rankColumn => 'Sıra';

  @override
  String get scoreColumn => 'Puan';

  @override
  String get userColumn => 'Kullanıcı';

  @override
  String get retention => 'Bağlılık';

  @override
  String get audience => 'Kitle';

  @override
  String get avgReadingTime => 'Ort. Okuma Süresi';

  @override
  String get readerRetention => 'Okuyucu Bağlılığı';

  @override
  String get ageGroups => 'Yaş Grupları';

  @override
  String get dailyReadsTitle => 'Günlük Okunma (Son 14 Gün)';

  @override
  String get noDailyData => 'Henüz günlük veri oluşmadı.';

  @override
  String get dailyDataDesc =>
      'Okumalar başladıkça burada tarih bazlı grafik göreceksiniz.';

  @override
  String get noReadingData => 'Henüz okuma verisi oluşmadı.';

  @override
  String get readingDataDesc =>
      'Okuyucular bölümleri okudukça grafik oluşacaktır.';

  @override
  String get realReadingStats => 'Bölümlere göre gerçek okuma sayıları';

  @override
  String get noAudienceData => 'Yeterli kitle verisi yok.';

  @override
  String get audienceDataDesc =>
      'Bu veriler okuyucu kitleniz büyüdükçe oluşacaktır.';

  @override
  String get writerSubscription => 'Yazar Aboneliği';

  @override
  String get subscribe => 'ABONE OL';

  @override
  String get subscribed => 'Abonesin';

  @override
  String subscriptionInfo(int amount) {
    return 'Abonelik: $amount Coin / Ay';
  }

  @override
  String get subscribeConfirm => 'Abone Olmak İstiyor musunuz?';

  @override
  String subscribeDesc(String name, int amount) {
    return '$name isimli yazara aylık abone olarak ona destek olabilirsin.\n\nÜcret: $amount Coin';
  }

  @override
  String get insufficientCoinsSub =>
      'Yetersiz Bakiye. Mağazaya gitmek ister misin?';

  @override
  String get subscriptionSuccess => 'Başarıyla Abone Oldun!';

  @override
  String get subscriptionRevenue => 'Gelir avantajından yararlanıyorsunuz';

  @override
  String get shareQuote => 'Alıntı Paylaş';

  @override
  String get shareAsImage => 'Görsel Olarak Paylaş';

  @override
  String get shareOnInstagram => 'Paylaş';

  @override
  String quoteFromStory(String storyTitle) {
    return '$storyTitle hikayesinden bir alıntı...';
  }

  @override
  String get codexOriginal => 'CODEX ORIGINAL';

  @override
  String get subscriptionApply => 'Abone Yazar Başvurusu';

  @override
  String get subscriptionActive => 'Abonelik Aktif';

  @override
  String get subscriptionPending => 'Abonelik Başvurusu Beklemede';

  @override
  String get subscriptionDialogTitle => 'ABONELİK BAŞVURUSU';

  @override
  String get subscriptionRequirementMsg =>
      'Gelir elde etmek ve abonelik açmak için şu şartları sağlamalısınız:';

  @override
  String get subscriptionRequirement1 => 'En az 1 kitap yayınlamak';

  @override
  String get subscriptionRequirement2 => '10.000 toplam okunma';

  @override
  String get verificationRequirement3 => '1.000 Takipçi';

  @override
  String get verificationRequirementMsg =>
      'Onay rozeti (Mavi Tik) için şu şartları sağlamalısınız:';

  @override
  String get verificationApply => 'Hesap Doğrulama Başvurusu';

  @override
  String get verificationPending => 'Doğrulama Başvurusu Beklemede';

  @override
  String get verificationActive => 'Doğrulanmış Hesap';

  @override
  String get sendApplication => 'BAŞVURUYU GÖNDER';

  @override
  String get cleanupFeatured => 'GEÇERSİZ KAYITLARI TEMİZLE';

  @override
  String cleanupFeaturedSuccess(int count) {
    return 'Geçersiz $count kayıt vitrinden temizlendi.';
  }

  @override
  String subscribeAuthorTitle(String name) {
    return '$name kullanıcısına abone olun!';
  }

  @override
  String get subscribeBenefit =>
      'Özel içeriklere erişin ve yazarınızı destekleyin.';

  @override
  String get startSubscription => 'ABONELİĞİ BAŞLAT';

  @override
  String get searchPlaceholder => 'Kitap veya yazar ara...';

  @override
  String get noResultsFound => 'Sonuç bulunamadı';

  @override
  String get offlineSyncError => 'Çevrimdışı veriler senkronize edilemedi.';

  @override
  String get minWithdrawLimit => 'Minimum çekim limiti';

  @override
  String get minWithdrawLimitShort => 'Min. Çekim';

  @override
  String get insufficientLimit => 'Limit Yetersiz';

  @override
  String get giftAndSales => 'Hediye & Bölüm Satışları';

  @override
  String get subscriptionEarnings => 'Abonelik Gelirleri';

  @override
  String get grossEarnings => 'Brüt Kazanç:';

  @override
  String get deductionRate => 'Kesinti Oranı:';

  @override
  String get netEarnings => 'Net Kazanç:';

  @override
  String get subscriptionIncome => 'Abonelik Geliri';

  @override
  String get chapterSaleIncome => 'Bölüm Satış Geliri';

  @override
  String get unknownReader => 'Bilinmeyen Okuyucu';

  @override
  String get globalPaymentInfo => 'Swift / Payoneer / Wallet ID';

  @override
  String get sponsoredAd => 'Sponsorlu Reklam';

  @override
  String get adDescription =>
      'Premium sürümü alarak reklamları kaldırabilirsin!';

  @override
  String get lookNow => 'Şimdi Göz At';

  @override
  String crossedPathMsg(String roadName) {
    return '$roadName caddesinde yolunuz kesişti';
  }

  @override
  String get reportUser => 'Kullanıcıyı Şikayet Et';

  @override
  String get reportReasonDesc => 'Lütfen şikayet nedeninizi belirtin:';

  @override
  String get reason => 'Sebep...';

  @override
  String get userUnblocked => 'Kullanıcı engeli kaldırıldı';

  @override
  String get youBlockedThisUser => 'Bu kullanıcıyı engellediniz';

  @override
  String get editMessage => 'Düzenle';

  @override
  String get deleteMessage => 'Mesajı Sil';

  @override
  String get replyMessage => 'Yanıtla';

  @override
  String get messageDeleted => 'Bu mesaj silindi';

  @override
  String get messageEdited => '(düzenlendi)';

  @override
  String get you => 'Siz';

  @override
  String get privacyPolicyTitle => 'Gizlilik Politikası';

  @override
  String get termsOfUseTitle => 'Kullanım Şartları';

  @override
  String get privacyPolicyContent =>
      'GİZLİLİK POLİTİKASI & KVKK AYDINLATMA METNİ\nSon Güncelleme: 27.12.2025\n\n1. GİRİŞ\nCodex (\"Uygulama\", \"Biz\"), kullanıcılarımızın (\"Kullanıcı\", \"Siz\") gizliliğini korumayı taahhüt eder. Bu Gizlilik Politikası, mobil uygulamamızı kullandığınızda kişisel verilerinizin nasıl toplandığını, işlendiğini, saklandığını ve paylaşıldığını detaylı olarak açıklamaktadır.\n\n2. TOPLANAN VERİLER\nHizmetlerimizi sunmak ve iyileştirmek amacıyla aşağıdaki veri türlerini topluyoruz:\n\nA. Sizin Sağladığınız Bilgiler:\n• Hesap Bilgileri: Kayıt olurken sağladığınız E-posta adresi, Kullanıcı Adı, Şifre (şifrelenmiş) ve Profil Fotoğrafı.\n• Kullanıcı İçeriği (UGC): Yazdığınız hikayeler, kitaplar, bölüm içerikleri, yorumlar, satır içi yorumlar ve oluşturduğunuz okuma listeleri.\n• İletişim: Destek ekibimizle yaptığınız yazışmalar.\n\nB. Otomatik Olarak Toplanan Bilgiler:\n• Cihaz Bilgileri: Cihaz modeli, işletim sistemi sürümü, benzersiz cihaz tanımlayıcıları (Device ID), IP adresi.\n• Kullanım Verileri: Okuma süreleri, görüntülenen sayfalar, tıklamalar, etkileşimler ve uygulama içi hareketler.\n• Konum Verileri: Genel konum verileri (ülke/şehir bazlı) analitik amaçlarla kullanılabilir (GPS ile hassas konum takibi yapılmaz).\n\n3. VERİ KULLANIM AMAÇLARI\nToplanan verileri aşağıdaki amaçlarla kullanıyoruz:\n• Hizmet Sunumu: Uygulamanın temel işlevlerini (hikaye okuma/yazma) sağlamak.\n• Kişiselleştirme: İlginize uygun kitaplar önermek ve reklamlar göstermek.\n• Güvenlik: Dolandırıcılığı önlemek, spam içerikleri engellemek ve hesap güvenliğini sağlamak.\n• Analiz: Uygulama performansını ölçmek ve hataları düzeltmek.\n• Yasal Yükümlülükler: Yasal taleplere yanıt vermek.\n\n4. ÜÇÜNCÜ TARAF HİZMETLERİ VE PAYLAŞIM\nVerileriniz, uygulamanın çalışması için aşağıdaki güvenilir üçüncü taraf hizmet sağlayıcılarıyla paylaşılabilir:\n\n• Google Firebase:\n  - Authentication: Kimlik doğrulama güvenliği için.\n  - Firestore & Storage: Verilerinizi ve görsellerinizi bulutta saklamak için.\n  - Analytics: Kullanım istatistiklerini anonim olarak analiz etmek için.\n  - Crashlytics: Uygulama çökme raporlarını incelemek için.\n\n• Google AdMob:\n  - Uygulama içinde kişiselleştirilmiş reklamlar sunmak için cihaz tanımlayıcılarını (Advertising ID) kullanır.\n\n5. VERİ GÜVENLİĞİ\nVerileriniz endüstri standardı güvenlik protokolleri (SSL/TLS şifreleme) ile korunmaktadır. Firebase altyapısı üzerindeki güvenli sunucularda saklanır. Ancak internet üzerinden yapılan hiçbir veri iletiminin %100 güvenli olduğu garanti edilemez.\n\n6. ÇOCUKLARIN GİZLİLİĞİ\nUygulamamız 13 yaşın altındaki çocuklara yönelik değildir. 13 yaşından küçük birine ait kişisel verileri bilerek topladığımızı fark edersek, bu verileri derhal sileriz.\n\n7. VERİ SİLME (HESAP SİLME)\nKullanıcılar istedikleri zaman Ayarlar menüsündeki \"Hesabı Sil\" seçeneğini kullanarak hesaplarını ve tüm kişisel verilerini kalıcı olarak silebilirler. Silme işlemi geri alınamaz ve tüm içerikler (hikayeler, yorumlar) veritabanından kaldırılır veya anonimleştirilir.\n\n8. İLETİŞİM\nBu politika ile ilgili sorularınız için lütfen bizimle iletişime geçin:\nE-posta: hello@codexstories.com';

  @override
  String get termsOfUseContent =>
      'KULLANIM ŞARTLARI (EULA)\nSon Güncelleme: 27.12.2025\n\n1. TARAFLAR VE KABUL\nBu Kullanım Şartları, Codex uygulamasını (\"Uygulama\") indiren ve kullanan herkes (\"Kullanıcı\") ile Codex (\"Şirket\") arasında bağlayıcı bir sözleşmedir. Uygulamayı kullanarak bu şartları önceden kabul etmiş sayılırsınız.\n\n2. HESAP GÜVENLİĞİ\n• Kullanıcı, kendi hesap güvenliğinden şahsen sorumludur.\n• Şifre paylaşımı yasaktır.\n• Başkası adına hesap açılamaz ve taklit hesap oluşturulamaz.\n\n3. İÇERİK POLİTİKASI VE KULLANICI DAVRANIŞLARI (UGC)\nCodex, kullanıcıların içerik üretmesine izin verir. Aşağıdaki eylemler KESİNLİKLE YASAKTIR ve hesabın kalıcı olarak kapatılmasına (ban) yol açar:\n\nA. Yasaklanan İçerikler:\n• Nefret Söylemi: Irk, din, cinsiyet, cinsel yönelim veya etnik kökene dayalı ayrımcılık ve hakaret.\n• Şiddet ve Zorbalık: Tehdit, taciz, intihara teşvik veya aşırı şiddet içeren metinler.\n• Pornografi: Cinsel içerikli materyaller ve çocuk istismarı içeren her türlü içerik.\n• Yasadışı Faaliyetler: Uyuşturucu, silah satışı veya suça teşvik.\n\nB. Spam ve Manipülasyon:\n• Tekrarlayan yorumlar, sahte okuma sayıları veya sistemi manipüle etme.\n\n4. FİKRİ MÜLKİYET VE TELİF HAKLARI\n• Yazar Hakları: Codex üzerinde yazdığınız hikaye ve kitapların telif hakları %100 SİZE AİTTİR. Codex eserleriniz üzerinde mülkiyet iddiasında bulunmaz.\n• Lisans Verme: İçeriğinizi uygulamaya yükleyerek, Codex\'e bu içeriği uygulama içinde görüntüleme, yayınlama, tanıtma ve saklama konusunda dünya çapında, telifsiz bir lisans vermiş olursunuz.\n• Telif İhlali: Başkasının eserini izinsiz kopyalamak (intihal) yasaktır. Telif ihlali bildirimlerinde ihlal eden içerik kaldırılır ve tekrarlanması halinde kullanıcı hesabı kapatılır.\n\n5. ABONELİK VE SANAL ÜRÜNLER (COIN)\n• Coin Sistemi: Uygulama içinden satın alınan \"Coin\"ler sanal ürünlerdir ve gerçek para değildir.\n• İade Politikası: Dijital ürün niteliğinde olduğu için Coin satın alımlarında iade yapılamaz.\n• Gelir Modeli: Yazarlar, Codex tarafından belirlenen ödeme eşikleri ve kuralları dahilinde abonelik sistemi üzerinden elde ettikleri kazançları talep edebilirler.\n\n6. SORUMLULUK REDDİ\nUygulama \"OLDUĞU GİBİ\" sunulmaktadır. Codex, uygulamanın kesintisiz, hatasız çalışacağını veya veri kaybı olmayacağını garanti etmez. Kullanıcıların paylaştığı içeriklerden Codex sorumlu tutulamaz.\n\n7. DEĞİŞİKLİKLER\nCodex, bu şartları dilediği zaman güncelleme hakkını saklı tutar. Önemli değişiklikler uygulama içinde bildirilir.';

  @override
  String get genreTraveler => 'Tür Gezgini';

  @override
  String get marathonRunner => 'Maratoncu';

  @override
  String get speedReader => 'Hızlı Tüketici';

  @override
  String get libraryWorm => 'Kütüphane Kurdu';

  @override
  String get loyalReader => 'Sadık Okur';

  @override
  String get consistencyKing => 'İstikrar Abidesi';

  @override
  String get bestSeller => 'Çok Satan';

  @override
  String get lordOfWords => 'Kelimelerin Efendisi';

  @override
  String get firstStep => 'İlk Adım';

  @override
  String get sharer => 'Paylaşımcı';

  @override
  String get patron => 'Hami';

  @override
  String get founder => 'Kurucu Üye';

  @override
  String get level => 'Seviye';

  @override
  String get locked => 'KİLİTLİ';

  @override
  String get writersOfTheDay => 'Günün Yazarları';

  @override
  String get noCommentsYet => 'Henüz yorum yapılmamış.';

  @override
  String get storyWorld => 'Hikaye Dünyası';

  @override
  String get exploreStoryWorld => 'Hikaye Dünyasını Keşfet';

  @override
  String get worldAndGlossary => 'Dünya & Sözlük';

  @override
  String get timeline => 'Zaman Çizelgesi';

  @override
  String get addCharacter => 'Karakter Ekle';

  @override
  String get editCharacter => 'Karakter Düzenle';

  @override
  String get charNameLabel => 'Adı';

  @override
  String get charRoleLabel => 'Rolü (Örn: Ana Karakter)';

  @override
  String get charDescLabel => 'Özellikler/Kişilik';

  @override
  String get noCharactersYet => 'Henüz karakter eklenmemiş.';

  @override
  String get unnamed => 'İsimsiz';

  @override
  String get newEntry => 'Yeni Girdi';

  @override
  String get termNameLabel => 'Terim/Ad';

  @override
  String get descriptionLabel => 'Açıklama';

  @override
  String get typeLocation => 'Konum';

  @override
  String get typeTerm => 'Terim';

  @override
  String get typeLocationLabel => 'Mekan';

  @override
  String get typeTermLabel => 'Terim';

  @override
  String get typeItem => 'Eşya';

  @override
  String get typeMagic => 'Büyü/Güç';

  @override
  String get noDescription => 'Açıklama bulunmuyor.';

  @override
  String get addEvent => 'Olay Ekle';

  @override
  String get eventHint => 'Olay nedir?';

  @override
  String get addToPlaylist => 'Listeye Ekle';

  @override
  String get createPlaylist => 'Yeni Liste Oluştur';

  @override
  String get playlistNameHint => 'Liste Adı (Örn: En İyi Korku Hikayeleri)';

  @override
  String get noPlaylists => 'Henüz bir listen yok.';

  @override
  String get noPublicPlaylists => 'Bu kullanıcının herkese açık listesi yok.';

  @override
  String get addedToPlaylist => 'Listeye eklendi';

  @override
  String get removedFromPlaylist => 'Listeden çıkarıldı';

  @override
  String get deletePlaylistQuestion =>
      'Bu okuma listesini silmek istediğinize emin misiniz?';

  @override
  String get discussionTitle => 'Tartışmalar';

  @override
  String get discussionPlaceholder => 'Fikirlerini paylaş...';

  @override
  String get globalFeed => 'Keşfet';

  @override
  String get followingFeed => 'Takip Ettiklerin';

  @override
  String get repost => 'Yeniden Paylaş';

  @override
  String get reply => 'Yanıtla';

  @override
  String get loadMore => 'Daha Fazla';

  @override
  String characterLimit(int count) {
    return 'Kalan: $count';
  }

  @override
  String get reposted => 'Yeniden paylaşıldı';

  @override
  String get discussionDetailTitle => 'Tartışma Detayı';

  @override
  String get discussionDeleted => 'Bu tartışma silinmiş.';

  @override
  String get commentsTitle => 'Yorumlar';

  @override
  String get noComments => 'Henüz yorum yok.';

  @override
  String get writeComment => 'Yorum yaz...';

  @override
  String replyingTo(String userName) {
    return '$userName kişisine yanıt veriliyor';
  }

  @override
  String get hintReply => 'Yanıtını yaz...';

  @override
  String get hintComment => 'Yorum yap...';

  @override
  String get selectStory => 'Hikaye Seç';

  @override
  String get searchBook => 'Kitap ara...';

  @override
  String get noResults => 'Sonuç bulunamadı.';

  @override
  String get anonymous => 'Anonim';

  @override
  String get emptyFollowing => 'Takip akışı boş.';

  @override
  String get quoteShared => 'Alıntı paylaşıldı!';

  @override
  String get quote => 'Alıntıla';

  @override
  String get quoteSubtitle => 'Yorum ekleyerek paylaş';

  @override
  String get reportReason => 'Şikayet sebebi...';

  @override
  String get writeSomething => 'Bir şeyler yaz...';

  @override
  String get authorLabel => 'Yazar';

  @override
  String get readButton => 'OKU';

  @override
  String shareText(String content) {
    return '$content \n\nCodex uygulamasında paylaşıldı.';
  }

  @override
  String get timeJustNow => 'Az önce';

  @override
  String timeMinutes(int count) {
    return '$count dakika önce';
  }

  @override
  String timeHours(int count) {
    return '$count saat önce';
  }

  @override
  String timeDays(int count) {
    return '$count gün önce';
  }

  @override
  String get popularSearches => 'Popüler Aramalar';

  @override
  String get discussionsTab => 'Münakaşalar';

  @override
  String get booksTab => 'Kitaplar';

  @override
  String get noDiscussionFound => 'Eşleşen münakaşa bulunamadı.';

  @override
  String get incomeSection => 'Gelir';

  @override
  String get blockUser => 'Engellenen Kullanıcılar';

  @override
  String get noBlockedUsers => 'Engellenmiş kimse yok.';

  @override
  String get unblockSuccess => 'Kullanıcının engeli kaldırıldı.';

  @override
  String get userBlocked => 'Kullanıcı Engellendi';

  @override
  String get reportSent => 'Şikayetiniz iletildi.';

  @override
  String get userBlockedDescription =>
      'Bu kullanıcıyı engellediğiniz için profil içeriğini görüntüleyemezsiniz.';

  @override
  String get unblockUserCapital => 'ENGELİ KALDIR';

  @override
  String get addToList => 'Listeye Ekle';

  @override
  String get createNewList => 'Yeni Liste Oluştur';

  @override
  String get listNameHint => 'Liste Adı (Örn: Hüzünlü Hikayeler)';

  @override
  String get noListsYet => 'Henüz bir listen yok.';

  @override
  String get untitledList => 'İsimsiz Liste';

  @override
  String get seeAll => 'Tümünü Gör';

  @override
  String get noTrendingTags => 'Henüz gündem oluşmadı';

  @override
  String get quickSearch => 'Hızlı Arama';

  @override
  String get trendingTitle => 'Senin için Gündemler';

  @override
  String get confirmPassword => 'Şifreyi Onayla';

  @override
  String get passwordsDoNotMatch => 'Şifreler uyuşmuyor.';

  @override
  String get usernameAlreadyExists =>
      'Bu kullanıcı adı zaten alınmış, lütfen başka bir tane deneyin.';

  @override
  String get googleAccountRestored => 'Eski hesabınız başarıyla geri yüklendi.';

  @override
  String get ageRequiredForGoogle =>
      'Devam etmek için lütfen doğum tarihinizi seçin.';

  @override
  String get emailAlreadyInUse =>
      'Bu e-posta adresi zaten başka bir hesap tarafından kullanılıyor.';

  @override
  String get weakPassword =>
      'Şifre çok zayıf. Lütfen daha güçlü bir şifre seçin.';

  @override
  String get passwordWrong => 'Şifre hatalı';

  @override
  String get logoutConfirmation => 'Çıkış yapmak istediğinize emin misiniz?';

  @override
  String get pioneerBadge => 'Öncü';

  @override
  String get pioneerBadgeDesc => 'Codex\'in erken dönem üyesi';

  @override
  String registrationRank(int rank) {
    return 'Kayıt Sıralaması: $rank';
  }

  @override
  String get verifiedBadge => 'Doğrulanmış';

  @override
  String get verifiedBadgeDesc => 'Doğrulanmış Yazar';

  @override
  String get wordHunterDesc => '10.000 kelime buldu';

  @override
  String get chapterBeastDesc => '50 bölüm okudu';

  @override
  String get genreTravelerDesc => '5 farklı türde okuma yaptı';

  @override
  String get marathonRunnerDesc => 'Aralıksız 3 saat okuma yaptı';

  @override
  String get speedReaderDesc => 'Bir günde bir kitap bitirdi';

  @override
  String get libraryWormDesc => 'Kütüphanesine 20 kitap ekledi';

  @override
  String get loyalReaderDesc => 'Üst üste 7 gün giriş yaptı';

  @override
  String get consistencyKingDesc => 'Bir ay boyunca her gün yazdı';

  @override
  String get bestSellerDesc => '1.000 okura ulaştı';

  @override
  String get lordOfWordsDesc => '100.000\'den fazla kelime yazdı';

  @override
  String get firstStepDesc => 'İlk hikayesini yayınladı';

  @override
  String get sharerDesc => 'Arkadaşlarıyla 10 hikaye paylaştı';

  @override
  String get patronDesc => 'Bir yazara jetonla destek oldu';

  @override
  String get founderDesc => 'İlk 100 üyeden biri';

  @override
  String get like => 'Beğen';

  @override
  String get nope => 'Geç';

  @override
  String get superLike => 'Süper Beğeni';

  @override
  String get swipeLimitReached => 'Günlük ayraç limitine ulaştın!';

  @override
  String get hour => 'saat';

  @override
  String get minute => 'dk';

  @override
  String get second => 'sn';

  @override
  String get charImageLabel => 'Karakter Görseli';

  @override
  String get editEntry => 'Girdiyi Düzenle';

  @override
  String get type => 'Tür';

  @override
  String get noEntriesYet => 'Henüz bir girdi yok.';

  @override
  String get editEvent => 'Olayı Düzenle';

  @override
  String get noEventsYet => 'Henüz bir olay yok.';

  @override
  String get search => 'Ara';

  @override
  String get matureContentInfo =>
      'Bu hikaye yetişkin içerik (şiddet, argo veya cinsellik) içeriyor mu?';

  @override
  String get freeChaptersCount => 'Ücretsiz Bölüm Sayısı';

  @override
  String get storyTitleHint => 'Hikayenize bir başlık verin...';

  @override
  String get freeChaptersCountLabel => 'Ücretsiz Bölüm Sayısı';

  @override
  String get storySummaryHint =>
      'Okuyucuları hikayenize çekecek kısa bir özet yazın.';

  @override
  String get trending => 'Trendler';

  @override
  String get newLabel => 'YENİ';

  @override
  String get mostPopularWork => 'En Popüler Eseri';

  @override
  String get joinedAt => 'Katılım Tarihi';

  @override
  String get socialMedia => 'Sosyal Medya';

  @override
  String get months => 'ay';

  @override
  String get paymentMethodInfo => 'Ödeme Yöntemi Bilgisi';

  @override
  String get paymentMethodHint => 'Ödeme yöntemi seçin veya ekleyin';

  @override
  String get systemDeduction => 'Sistem Kesintisi';

  @override
  String get popularFeed => 'Popüler Akış';

  @override
  String get discussionSearchHint => 'Kitap, konu veya etiket ara...';

  @override
  String viewReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yanıtı gör',
      one: '1 yanıtı gör',
    );
    return '$_temp0';
  }

  @override
  String storiesInList(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Eser',
      one: '1 Eser',
    );
    return '$_temp0';
  }

  @override
  String sharePlaylistMsg(String name, int count) {
    return '\'$name\' listesine göz at! İçinde $count hikaye var.';
  }

  @override
  String get sharePost => 'Paylaş';

  @override
  String get noDiscussions => 'Henüz ses seda yok. Sessizliği sen boz!';

  @override
  String get social => 'Sosyal';

  @override
  String get system => 'Sistem';

  @override
  String get notificationsTitle => 'Bildirimler';

  @override
  String get unblockUser => 'Engeli Kaldır';

  @override
  String get charactersLabel => 'Karakterler';

  @override
  String get today => 'Bugün';

  @override
  String get startDiscussion => 'Tartışma Başlat';

  @override
  String get reportPost => 'Şikayet Et';

  @override
  String get legalSection => 'Yasal';

  @override
  String get noTrending => 'Henüz gündem oluşmadı';

  @override
  String get amount => 'Tutar';

  @override
  String get invalidFeaturedCleared => 'Geçersiz vitrin kayıtları temizlendi.';

  @override
  String get blockConfirmation =>
      'Bu kullanıcıyı engellemek istediğinize emin misiniz?';

  @override
  String get recommendationsForYou => 'Senin için öneriler';

  @override
  String get noRecommendations => 'Henüz bir öneri bulunmuyor.';

  @override
  String get noStoriesFound => 'Hiç hikaye bulunamadı.';

  @override
  String get users => 'Kullanıcılar';

  @override
  String get searchForUsers => 'Kullanıcı aramak için yazın...';

  @override
  String get noUsersFound => 'Kullanıcı bulunamadı.';

  @override
  String get requests => 'Talepler';

  @override
  String get matches => 'Eşleşmeler';

  @override
  String get noMatchesYet => 'Henüz bir eşleşme bulunmuyor.';

  @override
  String get selected => 'Seçildi';

  @override
  String get mostLikedChapter => 'En Beğenilen Bölüm';

  @override
  String get cantMessage => 'Mesaj gönderemezsiniz';

  @override
  String get copy => 'Kopyala';

  @override
  String get addSection => 'Bölüm Ekle';

  @override
  String get popularTags => 'Popüler Etiketler';

  @override
  String get writerStats => 'Yazar İstatistikleri';

  @override
  String get mustLogin => 'Giriş Yapmalısınız';

  @override
  String get readyToExploreWorld => 'Yeni dünyalar keşfetmeye hazır mısın?';

  @override
  String get viewWorld => 'Dünyayı Görüntüle';

  @override
  String get resume => 'Devam Et';

  @override
  String get finish => 'Bitir';

  @override
  String get tags => 'Etiketler';

  @override
  String get adultContentWarning => 'Yetişkin İçerik Uyarısı (+18)';

  @override
  String get freeChapters => 'Ücretsiz Bölümler';

  @override
  String get codexPremium => 'CODEX PREMIUM';

  @override
  String get proLabel => 'PRO';

  @override
  String get user => 'Kullanıcı';

  @override
  String get photoSent => '📸 Fotoğraf gönderdi';

  @override
  String get photoMessage2 => '📸 Fotoğraf';

  @override
  String get contentLoadError => 'İçerik yüklenemedi.';

  @override
  String get paymentError => 'Ödeme hatası: error';

  @override
  String get errorGeneric => 'Hata';

  @override
  String get storyLanguage => 'Hikaye Dili';

  @override
  String get contentLanguagePref => 'İçerik Dili Tercihi';

  @override
  String get contentLangDesc =>
      'Keşfet sayfasında hangi dilde içerik görmek istersiniz?';

  @override
  String get contentSection => 'İÇERİK';

  @override
  String get chinese => 'Çince';

  @override
  String get hindi => 'Hintçe';

  @override
  String get portuguese => 'Portekizce';

  @override
  String get japanese => 'Japonca';

  @override
  String get arabic => 'Arapça';

  @override
  String get korean => 'Korece';

  @override
  String get sendFeedback => 'Geri Bildirim Gönder';

  @override
  String get feedbackPlaceholder => 'Geri bildiriminizi buraya yazın...';

  @override
  String get feedbackSent => 'Geri bildirim gönderildi!';

  @override
  String get noFeedback => 'Henüz geri bildirim yok.';

  @override
  String get writeReply => 'Yanıtınızı yazın...';

  @override
  String get replySent => 'Yanıt gönderildi!';

  @override
  String get systemAndFeedback => 'Sistem & Geri Bildirim';

  @override
  String get signature => 'İmza';

  @override
  String get codexTeam => 'CODEX Team';

  @override
  String get feedbackTitle => 'Geri Bildirim';

  @override
  String get feedbackSubtitle => 'Düşüncelerinizi duymak isteriz!';

  @override
  String get feedbackHint => 'Geri bildiriminizi buraya yazın...';

  @override
  String get feedbackError =>
      'Geri bildirim gönderilemedi. Lütfen daha sonra tekrar deneyin.';

  @override
  String get feedbackTypeLabel => 'Geri Bildirim Türü';

  @override
  String get bugReport => 'Hata Raporu';

  @override
  String get featureRequest => 'Özellik Talebi';

  @override
  String get generalFeedback => 'Genel Geri Bildirim';

  @override
  String get selectFeedbackType => 'Geri bildirim türü seçin';

  @override
  String get feedbackTypeRequired => 'Geri bildirim türü gerekli.';

  @override
  String get yourMessage => 'Mesajınız';

  @override
  String get adminReply => 'Admin Yanıtı';

  @override
  String get waitingForReply => 'Yanıt bekleniyor...';

  @override
  String get updateAvailableTitle => 'Yeni Güncelleme Mevcut!';

  @override
  String get updateAvailableDesc =>
      'Daha iyi bir deneyim için yeni özellikler ve iyileştirmeler içeren güncellemeyi indirin.';

  @override
  String get updateRequiredDesc =>
      'Uygulamayı kullanmaya devam etmek için bu güncellemeyi yüklemeniz gerekmektedir.';

  @override
  String get updateNowButton => 'Şimdi Güncelle';

  @override
  String get updateLaterButton => 'Daha Sonra';

  @override
  String get updateRequiredWarning => 'Bu güncelleme zorunludur';

  @override
  String get tutorialHomeWalletTitle => 'Cüzdan & Market';

  @override
  String get tutorialHomeWalletDesc =>
      'Buradan Codex Coin bakiyenizi görebilir ve marketten yeni coinler satın alabilirsiniz.';

  @override
  String get tutorialHomeNotificationsTitle => 'Bildirimler';

  @override
  String get tutorialHomeNotificationsDesc =>
      'Hikayelerinizle ilgili gelişmelerden ve yeni takipçilerden anında haberdar olun.';

  @override
  String get tutorialHomeChatTitle => 'Mesajlar';

  @override
  String get tutorialHomeChatDesc =>
      'Diğer yazarlar ve okurlarla buradan mesajlaşabilirsiniz.';

  @override
  String get tutorialHomeForumTitle => 'Forum & Tartışma';

  @override
  String get tutorialHomeForumDesc =>
      'Toplulukla etkileşime geçmek ve konular hakkında tartışmak için burayı kullanın.';

  @override
  String get tutorialHomeWriteTitle => 'Hikaye Yaz';

  @override
  String get tutorialHomeWriteDesc =>
      'Kendi hikayenizi oluşturmak ve dünyaya duyurmak için bu butona tıklayın.';

  @override
  String get tutorialHomeProfileTitle => 'Profilim';

  @override
  String get tutorialHomeProfileDesc =>
      'Hikayelerinizi yönetmek ve profil ayarlarınızı yapmak için buraya gidin.';

  @override
  String get tutorialHomeMatchTitle => 'Yazar Eşleşmesi';

  @override
  String get tutorialHomeMatchDesc =>
      'Yeni yazarlar keşfetmek ve eşleşmek için bu butonu kullanın! Hadi deneyelim.';

  @override
  String get tutorialChatNewMsgTitle => 'Yeni Mesaj';

  @override
  String get tutorialChatNewMsgDesc =>
      'Buradan yeni bir sohbet başlatabilirsiniz.';

  @override
  String get tutorialChatSearchTitle => 'Arama';

  @override
  String get tutorialChatSearchDesc => 'Mevcut sohbetlerinizde arama yapın.';

  @override
  String get tutorialProfileEditTitle => 'Profili Düzenle';

  @override
  String get tutorialProfileEditDesc =>
      'Biyografinizi, kullanıcı adınızı ve profil fotoğraflarınızı buradan güncelleyebilirsiniz.';

  @override
  String get tutorialProfileSettingsTitle => 'Ayarlar';

  @override
  String get tutorialProfileSettingsDesc =>
      'Uygulama tercihlerinizi, gizlilik ayarlarınızı ve tema seçiminizi buradan yapın.';

  @override
  String get tutorialSearchTitle => 'Kapsamlı Arama';

  @override
  String get tutorialSearchDesc =>
      'Hikaye adı, yazar veya anahtar kelimelere göre arama yapın.';

  @override
  String get tutorialSearchCategoriesTitle => 'Kategoriler';

  @override
  String get tutorialSearchCategoriesDesc =>
      'İlgi alanınıza giren türleri seçerek hikayeleri filtreleyin.';

  @override
  String get tutorialDiscussionTitle => 'Münakaşa Başlıkları';

  @override
  String get tutorialDiscussionDesc =>
      'Toplulukla etkileşime geçebileceğiniz güncel tartışmaları buradan görebilirsiniz.';

  @override
  String get tutorialDiscussionAddTitle => 'Yeni Başlık Aç';

  @override
  String get tutorialDiscussionAddDesc =>
      'Kendi tartışma konunuzu başlatmak için bu butonu kullanın.';

  @override
  String get tutorialCoinPackagesTitle => 'Codex Coin Paketleri';

  @override
  String get tutorialCoinPackagesDesc =>
      'Orijinal hikayelere erişmek ve yazarlara destek olmak için coin edinin.';

  @override
  String get tutorialCoinFreeTitle => 'Ücretsiz Coin';

  @override
  String get tutorialCoinFreeDesc =>
      'Reklam izleyerek veya günlük bonuslarla ücretsiz coin kazanın.';

  @override
  String get tutorialLeaderboardFiltersTitle => 'Sıralama Filtreleri';

  @override
  String get tutorialLeaderboardFiltersDesc =>
      'Haftalık, aylık veya tüm zamanların en iyilerini görün.';

  @override
  String get tutorialLeaderboardListTitle => 'Liderlik Kürsüsü';

  @override
  String get tutorialLeaderboardListDesc =>
      'Uygulamanın en popüler yazar ve hikayelerini keşfedin.';

  @override
  String get tutorialCreateStoryCoverTitle => 'Hikaye Kapağı';

  @override
  String get tutorialCreateStoryCoverDesc =>
      'Okuyucuları etkilemek için çarpıcı bir kapak fotoğrafı yükleyin.';

  @override
  String get tutorialCreateStoryDetailsTitle => 'Hikaye Detayları';

  @override
  String get tutorialCreateStoryDetailsDesc =>
      'Başlık, özet ve tür seçimlerini yaparak hikayenizi tanımlayın.';

  @override
  String get tutorialWriteStatsTitle => 'Yazar İstatistikleri';

  @override
  String get tutorialWriteStatsDesc =>
      'Hikayelerinizin toplam okunma, beğeni ve takipçi sayılarını buradan takip edebilirsiniz.';

  @override
  String get tutorialWriteCreateTitle => 'Yeni Hikaye Oluştur';

  @override
  String get tutorialWriteCreateDesc =>
      'Hayal gücünüzü serbest bırakın! Yeni bir hikaye yazmaya başlamak için bu butonu kullanın.';

  @override
  String get tutorialReadingSettingsTitle => 'Görünüm Ayarları';

  @override
  String get tutorialReadingSettingsDesc =>
      'Yazı boyutu, font ve arka plan rengini size en uygun şekilde ayarlayın.';

  @override
  String get tutorialReadingTtsTitle => 'Sesli Okuma';

  @override
  String get tutorialReadingTtsDesc =>
      'Hikayeyi arkaya yaslanıp dinlemek ister misiniz? Bu butonla sesli okumayı başlatabilirsiniz.';

  @override
  String get tutorialReadingLikeTitle => 'Beğen ve Yorum Yap';

  @override
  String get tutorialReadingLikeDesc =>
      'Yazara destek olmak için hikayeyi beğenebilir ve düşüncelerinizi yorum kısmında paylaşabilirsiniz.';

  @override
  String get tutorialMatchCardTitle => 'Yazar Kartları';

  @override
  String get tutorialMatchCardDesc =>
      'Yazarların profillerini ve popüler hikayelerini burada görebilirsiniz.';

  @override
  String get tutorialMatchLikeTitle => 'Beğen';

  @override
  String get tutorialMatchLikeDesc =>
      'Yazarı beğenmek için sağa kaydırın veya bu butona basın.';

  @override
  String get tutorialMatchDislikeTitle => 'Pas Geç';

  @override
  String get tutorialMatchDislikeDesc =>
      'İlgi çekmediyse sola kaydırın veya bu butona basın.';

  @override
  String get tutorialMatchSuperLikeTitle => 'Süper Like';

  @override
  String get tutorialMatchSuperLikeDesc =>
      'Çok beğendiyseniz Süper Like atarak dikkat çekin!';

  @override
  String get tutorialSkip => 'ATLA';

  @override
  String get tutorialContinueReadingTitle => 'Okumaya Devam Et';

  @override
  String get tutorialContinueReadingDesc =>
      'Kaldığınız yerden hikayelerinize devam edin.';

  @override
  String get tutorialStoryCardsTitle => 'Hikaye Kartları';

  @override
  String get tutorialStoryCardsDesc =>
      'Okumaya başlamak veya detayları görmek için dokunun.';

  @override
  String get tutorialLibraryTitle => 'Kütüphaneniz';

  @override
  String get tutorialLibraryDesc =>
      'Kayıtlı hikayelerinize, indirdiklerinize ve okuma listelerinize buradan ulaşın.';

  @override
  String get tutorialMenuSettingsTitle => 'Menü ve Ayarlar';

  @override
  String get tutorialMenuSettingsDesc =>
      'Ayarlar, tema seçenekleri, liderlik tablosu ve daha fazlasını bu menüde bulabilirsiniz.';

  @override
  String get tutorialWelcomeTitle => 'Codex\'e Hoş Geldiniz!';

  @override
  String get tutorialWelcomeDesc =>
      'Uygulamayı size tanıtalım. Devam etmek için herhangi bir yere dokunun veya turu atlayın.';

  @override
  String get totalLabel => 'toplam';

  @override
  String get reactionsLabel => 'Tepkiler';

  @override
  String get voiceNotesLabel => 'Sesli Notlar';

  @override
  String get recordLabel => 'Kayıt';

  @override
  String get noVoiceNotes => 'Henüz sesli not yok';

  @override
  String get firstVoiceNotePrompt => 'İlk sesli notu sen bırak!';

  @override
  String get microphonePermissionRequired => 'Mikrofon izni gerekli';

  @override
  String get saveVoiceNote => 'Sesli Not Kaydet';

  @override
  String paragraphRecordingLabel(int index) {
    return 'Paragraf $index için ses kaydı';
  }

  @override
  String maxRecordingTime(String time) {
    return 'Maks: 30:00';
  }

  @override
  String get startRecordingPrompt => 'Kaydı başlatmak için butona dokunun';

  @override
  String get voiceNoteUploadError => 'Ses notu yüklenemedi';

  @override
  String get report => 'Bildir';

  @override
  String get podcastStudio => 'Podcast Stüdyosu';

  @override
  String get soundEffects => 'Ses Efektleri';

  @override
  String get startNarrationPrompt =>
      'Bölümü sesli okumaya başlamak için kayıt butonuna dokunun';

  @override
  String get narrationUploading => 'Seslendirme yükleniyor...';

  @override
  String get narrationUploadSuccess => 'Başarıyla yüklendi!';

  @override
  String get narrationUploadError => 'Yükleme başarısız oldu';

  @override
  String get selectNarration => 'Seslendirme Seç';

  @override
  String narratorLabel(String name) {
    return 'Seslendiren: $name';
  }

  @override
  String get noNarrations => 'Henüz seslendirme yok';

  @override
  String get firstNarrationPrompt => 'İlk sesli kitabı sen kaydet!';

  @override
  String get pendingNarrationsEmpty => 'Bekleyen seslendirme yok';

  @override
  String get approve => 'Onayla';

  @override
  String get nowPlaying => 'ŞİMDİ DİNLENİYOR';

  @override
  String get sleepTimer => 'Uyku Zamanlayıcısı';

  @override
  String minutesLabel(int minutes) {
    return '$minutes dakika';
  }

  @override
  String get endOfChapter => 'Bölüm sonunda';

  @override
  String stopAfterMinutes(int minutes) {
    return '$minutes dakika sonra duracak';
  }

  @override
  String get newAudioChapter => 'Yeni Sesli Bölüm';

  @override
  String get editAudioChapter => 'Bölümü Düzenle';

  @override
  String get recordingStatusLabel => 'Kayıt yapılıyor...';

  @override
  String get recordingCompleteLabel => 'Kayıt Tamamlandı';

  @override
  String get rerecordLabel => 'Yeniden Kaydet';

  @override
  String get readyToRecordLabel => 'Kayıt İçin Hazır';

  @override
  String get startRecordingActionLabel => 'Butona dokunarak kaydı başlat';

  @override
  String get storyFormat => 'Hikaye Formatı';

  @override
  String get writtenStory => 'Yazılı Hikaye';

  @override
  String get writeText => 'Bölümleri metin olarak yaz';

  @override
  String get audioStory => 'Sesli Hikaye';

  @override
  String get recordAudio => 'Sesli anlatım kaydet';

  @override
  String get audioStoryInfo =>
      'Sesli Hikaye modunda her bölüm için kendi sesini kaydedebilirsin.';

  @override
  String get effectRain => 'Yağmur';

  @override
  String get effectThunder => 'Gök Gürültüsü';

  @override
  String get effectWind => 'Rüzgar';

  @override
  String get effectFire => 'Ateş';

  @override
  String get effectOcean => 'Deniz Dalgaları';

  @override
  String get effectBirds => 'Kuş Sesleri';

  @override
  String get effectFootsteps => 'Ayak Sesleri';

  @override
  String get effectDoor => 'Kapı Açılması';

  @override
  String get effectKnock => 'Kapı Çalınması';

  @override
  String get effectGlass => 'Cam Kırılması';

  @override
  String get effectSuspense => 'Gerilim';

  @override
  String get effectRomantic => 'Romantik';

  @override
  String get effectHappy => 'Neşeli';

  @override
  String get effectSad => 'Hüzünlü';

  @override
  String get effectHorror => 'Korku';

  @override
  String get effectCrowd => 'Kalabalık';

  @override
  String get effectCity => 'Şehir';

  @override
  String get effectForest => 'Orman';

  @override
  String get anonymousLabel => 'Anonim';

  @override
  String get categoryNature => 'Doğa';

  @override
  String get categoryAction => 'Aksiyon';

  @override
  String get categoryMusic => 'Müzik';

  @override
  String get categoryAmbience => 'Ortam';

  @override
  String get pleaseEnterChapterTitle => 'Lütfen bölüm başlığı girin';

  @override
  String get pleaseRecordAudio => 'Lütfen bir ses kaydı yapın';

  @override
  String get paragraph => 'Paragraf';

  @override
  String get noPendingNarrations => 'Bekleyen seslendirme yok';

  @override
  String effectsCount(int count) {
    return '$count efekt';
  }

  @override
  String get studioGain => 'Kazanç';

  @override
  String get studioReverb => 'Yankı';

  @override
  String get studioNoiseReduction => 'Gürültü Azaltma';

  @override
  String get micSettings => 'Mikrofon Ayarları';

  @override
  String get waveform => 'Ses Dalgası';

  @override
  String get fromYourVoice => 'Sizin Sesinizden';

  @override
  String get listenNow => 'Şimdi Dinle';

  @override
  String get minutes => 'Dakika';

  @override
  String get effectPiano => 'Piyano';

  @override
  String get speed => 'Hız';

  @override
  String get likeVerb => 'Beğen';

  @override
  String get studioRecording => 'Kayıt Yapılıyor';

  @override
  String get studioPaused => 'Duraklatıldı';

  @override
  String get studioResume => 'Devam Et';

  @override
  String get studioStop => 'Durdur';

  @override
  String get studioTrimStart => 'Kırpma Başlangıcı';

  @override
  String get studioTrimEnd => 'Kırpma Sonu';

  @override
  String get studioDeleteSegment => 'Segmenti Sil';

  @override
  String get studioNoiseRemoval => 'Gürültü Temizleme';

  @override
  String get studioAudioCleaning => 'Ses Temizleme';

  @override
  String get studioEffectsLibrary => 'Efekt Kütüphanesi';

  @override
  String get authorNote => 'Yazarın Notu';

  @override
  String get listenAuthorNote => 'Yazarın sesli notunu dinle';

  @override
  String get addToCollection => 'Koleksiyona Ekle';

  @override
  String get createCollection => 'Koleksiyon Oluştur';

  @override
  String get collectionName => 'Koleksiyon Adı';

  @override
  String get myCollections => 'Koleksiyonlarım';

  @override
  String get readyToRecord => 'Kayda Hazır';

  @override
  String get script => 'Senaryo';

  @override
  String get autoScroll => 'Oto Kaydır';

  @override
  String get discardRecordingTitle => 'Kaydı Sil?';

  @override
  String get discardRecordingDesc => 'Bu kayıt silinecek...';

  @override
  String get uploadSuccess => 'Seslendirme Yayınlandı!';

  @override
  String uploadFailed(String error) {
    return 'Yükleme başarısız: $error';
  }

  @override
  String get narrationPublishedTitle => 'Seslendirme Yayınlandı!';

  @override
  String get narrationPublishedDesc =>
      'Seslendirmeniz başarıyla yüklendi ve okuyucular artık dinleyebilir.';

  @override
  String get micPermissionRequired => 'Mikrofon izni gerekli';

  @override
  String get giftLabel => 'Hediye';

  @override
  String get bookmark => 'Ayraç Ekle';

  @override
  String get bookmarkAdded => 'Yer imi eklendi';

  @override
  String get bookmarkRemoved => 'Yer imi kaldırıldı';

  @override
  String get selectGift => 'Hediye Seç';

  @override
  String giftSent(String name) {
    return 'Hediye gönderildi!';
  }

  @override
  String get premiumListening => 'Premium Dinleme';

  @override
  String get noCollectionsYet => 'Henüz koleksiyon yok';

  @override
  String get createFirstCollection => 'İlk koleksiyonunu oluştur!';

  @override
  String storiesCount(int count) {
    return '$count hikaye';
  }

  @override
  String get addedToCollection => 'Koleksiyona eklendi';

  @override
  String get removedFromCollection => 'Koleksiyondan çıkarıldı';

  @override
  String get reviewRecording => 'Kaydı İncele';

  @override
  String get rerecord => 'Tekrar Kaydet';

  @override
  String get exitRecordingTitle => 'Kayıt Devam Ediyor';

  @override
  String get exitRecordingMessage =>
      'Çıkarsanız mevcut kayıt kaybedilecek. Çıkmak istediğinize emin misiniz?';

  @override
  String get effectAdded => 'Efekt eklendi';

  @override
  String get cutRegions => 'Kırpılan Bölümler';

  @override
  String get recording => 'Kayıt';

  @override
  String get ready => 'Hazır';

  @override
  String get voiceNote => 'Sesli Not';

  @override
  String get ecoCancellation => 'Eko Engelleme';

  @override
  String get audioCompression => 'Ses Sıkıştırma';

  @override
  String get scriptReading => 'Okuma';

  @override
  String get scriptWriting => 'Yazma';

  @override
  String get scriptWritingHint =>
      'Dinleyicilerin takip edeceği metin. Paragraflar arasında boş satır bırakın.';

  @override
  String get enterScriptHint => 'Hikaye metnini buraya yazın...';

  @override
  String get audioEditor => 'Ses Düzenleme';

  @override
  String get trimAudio => 'Kırpma';

  @override
  String get audioEffects => 'Ses Efektleri';

  @override
  String get fadeEffects => 'Fade Efektleri';

  @override
  String get backgroundMusic => 'Dip Ses';

  @override
  String get noiseReduction => 'Gürültü Azaltma';

  @override
  String get bassBoost => 'Bas Güçlendirme';

  @override
  String get reverb => 'Yankı';

  @override
  String get duration => 'Süre';

  @override
  String get applyChanges => 'Değişiklikleri Uygula';

  @override
  String get bgMusicRain => 'Yağmur';

  @override
  String get bgMusicForest => 'Orman';

  @override
  String get bgMusicPiano => 'Piano';

  @override
  String get bgMusicLofi => 'Lo-Fi';

  @override
  String get bgMusicOcean => 'Okyanus';

  @override
  String get bgMusicCafe => 'Kafe';

  @override
  String get equalizer => 'Ekolayzır';

  @override
  String get bass => 'Bas';

  @override
  String get treble => 'Tiz';

  @override
  String get reset => 'Sıfırla';

  @override
  String get addBookmark => 'Yer İmi Ekle';

  @override
  String get bookmarks => 'Yer İmleri';

  @override
  String get noBookmarks => 'Henüz yer imi yok';

  @override
  String get downloadForOffline => 'Çevrimdışı İndir';

  @override
  String get downloading => 'İndiriliyor...';

  @override
  String get deleteDownload => 'İndirmeyi Sil';

  @override
  String get deleteDownloadConfirm =>
      'Çevrimdışı dosyayı silmek istiyor musunuz?';

  @override
  String get shareAtTime => 'Bu Dakikayı Paylaş';

  @override
  String get searchWord => 'Bu kelimeyi sözlükte ara';

  @override
  String get chapterTitle => 'Bölüm Başlığı';

  @override
  String get apply => 'Uygula';

  @override
  String get maxDistance => 'Maksimum Mesafe';

  @override
  String get defaultUserName => 'Kullanıcı';

  @override
  String get insufficientCoinsForSuperLike =>
      'Editörün Seçimi için coin yetersiz!';

  @override
  String get km => 'km';

  @override
  String get storyNotFound => 'Hikaye bulunamadı';

  @override
  String get continueListening => 'Dinlemeye Devam Et';

  @override
  String get continueReadingPrefix => 'Kaldığın Yer: ';

  @override
  String get startListening => 'DİNLEMEYE BAŞLA';

  @override
  String get minutesAbbr => 'dk';

  @override
  String get audioNote => 'Sesli Not';

  @override
  String get commentAction => 'Yorum Yap';

  @override
  String get commentNotificationTitle => 'Hikayene Yeni Yorum! ✍️';

  @override
  String quoteCommentNotificationBody(String username, String comment) {
    return '$username bir alıntıya yorum yaptı: \"$comment\"';
  }

  @override
  String get tokenError => 'Token bilgisi alınamadı.';

  @override
  String get socialLikeNotifTitle => 'Yeni Beğeni';

  @override
  String socialLikeNotifBody(String name, String postSnippet) {
    return '$name gönderini beğendi: $postSnippet';
  }

  @override
  String get socialCommentNotifTitle => 'Yeni Yanıt';

  @override
  String socialCommentNotifBody(String name, String commentText) {
    return '$name gönderine yanıt verdi: \"$commentText\"';
  }

  @override
  String get socialQuoteNotifTitle => 'Alıntılama';

  @override
  String socialQuoteNotifBody(String name, String quoteText) {
    return '$name gönderini alıntıladı: \"$quoteText\"';
  }

  @override
  String get socialRepostNotifTitle => 'Yeniden Paylaşım';

  @override
  String socialRepostNotifBody(String name) {
    return '$name gönderini yeniden paylaştı.';
  }

  @override
  String get codexCoinRateTR => '1 Codex Coin = 3.00 ₺';

  @override
  String get codexCoinRateUSD => '1 Codex Coin = 0.20 ';

  @override
  String codexCoinLabel(int amount) {
    return '$amount CODEX COIN';
  }

  @override
  String get adminPanelSubtitle => 'Yönetim ve ayarlar';

  @override
  String get loginRequired => 'Lütfen giriş yapın';

  @override
  String get noDrafts => 'Taslak bulunamadı.';

  @override
  String get defaultShareText => 'Codex hikayelerinden bir alıntı...';

  @override
  String get requiredField => 'Bu alan zorunludur';

  @override
  String get passwordMismatch => 'Şifreler eşleşmiyor';

  @override
  String get other => 'Diğer';

  @override
  String get postUpdated => 'Paylaşım güncellendi!';

  @override
  String get commentDeleted => 'Yorum silindi!';

  @override
  String get editComment => 'Yorumu Düzenle';

  @override
  String get commentUpdated => 'Yorum güncellendi!';

  @override
  String get userBlockedYou => 'Bu kullanıcı sizi engelledi';

  @override
  String get unblock => 'Engeli Kaldır';

  @override
  String get premiumSubscription => 'Codex Premium';

  @override
  String get premiumActive => 'AKTİF';

  @override
  String get premiumFeatureNoAds => 'Reklamsız deneyim';

  @override
  String get premiumFeatureMonthlyCoins => 'Her ay 45 Codex Coin';

  @override
  String get premiumFeatureBadge => 'Özel premium rozeti';

  @override
  String premiumExpiryDate(String date) {
    return 'Bitiş: $date';
  }

  @override
  String get purchaseButton => 'Satın Al';

  @override
  String get restorePurchases => 'Satın almaları geri yükle';

  @override
  String get coinPackageSubtitle => 'Codex Coin Paketi';

  @override
  String get premiumActivated => 'Premium üyelik aktif edildi! 🎉';

  @override
  String get giftReceivedTitle => 'Hediye Aldın! 🎁';

  @override
  String giftReceivedBody(String senderName, String storyTitle, int amount) {
    return '$senderName, \'$storyTitle\' için sana $amount Coin hediye gönderdi!';
  }

  @override
  String get giftSentTitle => 'Hediye Gönderildi ✅';

  @override
  String giftSentBody(String authorName, int amount) {
    return '$authorName yazarına $amount Coin hediye ettin.';
  }

  @override
  String get premiumActiveTitle => 'Premium Aktif! 🌟';

  @override
  String get premiumActiveBody =>
      'Codex Premium üyeliğiniz başarıyla başlatıldı. Teşekkürler!';

  @override
  String get coinsLoadedTitle => 'Coin Yüklendi 💰';

  @override
  String coinsLoadedBody(int amount) {
    return '$amount Coin hesabınıza eklendi. Keyifli okumalar!';
  }

  @override
  String get editorsChoiceDesc => 'Kesinlikle kaçırmaman gerekenler';

  @override
  String get channels => 'Kanallar';

  @override
  String get createChannel => 'Kanal Oluştur';

  @override
  String get channelDesc => 'Açıklama';

  @override
  String get channelNameHint => 'Örn: Kitap Kulübü';

  @override
  String get joinChannel => 'Kanala Katıl';

  @override
  String get channelMembers => 'Üyeler';

  @override
  String get noChannels => 'Kanal bulunamadı';

  @override
  String get createChannelTitle => 'Kanal Oluştur';

  @override
  String get noPinnedMessages => 'Sabitlenmiş mesaj yok';

  @override
  String pinnedBy(String senderName) {
    return '$senderName tarafından sabitlendi';
  }

  @override
  String slowModeActive(int seconds) {
    return 'Yavaş mod aktif. ${seconds}sn bekleyin.';
  }

  @override
  String get uploadingMedia => 'Medya yükleniyor...';

  @override
  String get shareImage => 'Resim Paylaş';

  @override
  String get shareVideo => 'Video Paylaş';

  @override
  String get camera => 'Kamera';

  @override
  String get moderationSettings => 'Moderasyon Ayarları';

  @override
  String get slowMode => 'Yavaş Mod';

  @override
  String slowModeCooldownDesc(int seconds) {
    return 'Mesajlar arasında ${seconds}sn bekleme süresi';
  }

  @override
  String get selectDuration => 'Süre Seçin';

  @override
  String userMutedFor(String duration) {
    return 'Kullanıcı $duration süreliğine susturuldu';
  }

  @override
  String get myProfile => 'Profilim';

  @override
  String get promoteToAdmin => 'Yönetici Yap';

  @override
  String get demoteAdmin => 'Yöneticilikten Çıkar';

  @override
  String get muteUser => 'Sustur';

  @override
  String get kick => 'At';

  @override
  String get ban => 'Yasakla';

  @override
  String get unpinMessage => 'Sabitlemeyi Kaldır';

  @override
  String get pinMessage => 'Mesajı Sabitle';

  @override
  String welcomeToRoom(String roomName) {
    return '# $roomName odasına hoş geldiniz!';
  }

  @override
  String get startConversation => 'Sohbeti başlatın.';

  @override
  String get typeToSearch => 'Aramak için yazın';

  @override
  String noResultsFor(String query) {
    return '\"$query\" için sonuç bulunamadı';
  }

  @override
  String get changePassword => 'Şifreyi Değiştir';

  @override
  String get oldPassword => 'Eski Şifre';

  @override
  String get newPassword => 'Yeni Şifre';

  @override
  String get passwordRequired => 'Şifre gerekli';

  @override
  String get incorrectPassword => 'Hatalı Şifre';

  @override
  String get passwordUpdated => 'Şifre başarıyla güncellendi';

  @override
  String enterRoomPassword(String roomName) {
    return '#$roomName için Şifre Girin';
  }

  @override
  String get textChannels => 'METİN KANALLARI';

  @override
  String get createTextChannel => 'Metin Kanalı Oluştur';

  @override
  String get textChannel => 'Metin Kanalı';

  @override
  String get lockedChannel => 'Kilitli Kanal (Şifreli)';

  @override
  String get editChannel => 'Kanalı Düzenle';

  @override
  String get channelDescription => 'Kanal Açıklaması';

  @override
  String get members => 'ÜYELER';

  @override
  String get online => 'ÇEVRİMİÇİ';

  @override
  String get offline => 'Çevrimdışı';

  @override
  String get owner => 'Kurucu';

  @override
  String get admin => 'Yönetici';

  @override
  String slowModeDesc(int seconds) {
    return 'Üyeler her $seconds saniyede bir mesaj atabilir.';
  }

  @override
  String get channelCreated => 'Kanal başarıyla oluşturuldu';

  @override
  String get channelDeleted => 'Kanal silindi';

  @override
  String get deleteChannelConfirm =>
      'Bu kanalı silmek istediğinize emin misiniz? Bu işlem geri alınamaz.';

  @override
  String get leaveChannelConfirm =>
      'Bu kanaldan ayrılmak istediğinize emin misiniz?';

  @override
  String get messagePinned => 'Mesaj sabitlendi';

  @override
  String get messageUnpinned => 'Mesaj sabitlemesi kaldırıldı';

  @override
  String get searchChannels => 'Kanal Ara';

  @override
  String get searchMembers => 'Üye Ara';

  @override
  String get noMembers => 'Üye bulunamadı';

  @override
  String get gallery => 'Galeri';

  @override
  String get copyText => 'Metni Kopyala';

  @override
  String get readingListCreated => 'Okuma listesi oluşturuldu';

  @override
  String get readingListDeleted => 'Okuma listesi silindi';

  @override
  String get addToReadingList => 'Okuma Listresine Ekle';

  @override
  String get createReadingList => 'Okuma Listesi Oluştur';

  @override
  String get publicList => 'Herkese Açık';

  @override
  String get privateList => 'Gizli Liste';

  @override
  String get emptyReadingList => 'Bu okuma listesi boş';

  @override
  String get join => 'Katıl';

  @override
  String get required => 'Gerekli';

  @override
  String get closeSearch => 'Aramayı Kapat';

  @override
  String readingListShareMessage(String listName, int count) {
    return 'Codex uygulamasında hazırladığım \'$listName\' okuma listesine göz at! İçinde $count harika hikaye var.';
  }

  @override
  String readingListShareSubject(String listName) {
    return 'Codex Okuma Listem: $listName';
  }

  @override
  String get noReadingListsCreated => 'Henüz hiç liste oluşturmadın.';

  @override
  String get noPublicReadingLists =>
      'Bu kullanıcının herkese açık listesi yok.';

  @override
  String get untitledCollection => 'Adsız Koleksiyon';

  @override
  String get shareList => 'Listeyi Paylaş';

  @override
  String get addMembers => 'Üye Ekle';

  @override
  String get broadcastChannel => 'Duyuru (Sadece Yöneticiler)';

  @override
  String get broadcastRoom => 'Duyuru Odası';

  @override
  String get onlyAdminsCanPostInRoom =>
      'Bu odada sadece yöneticiler paylaşım yapabilir.';

  @override
  String get roomCapacity => 'Oda Kapasitesi';

  @override
  String get unlimited => 'Sınırsız';

  @override
  String usersCount(int count) {
    return '$count Kişi';
  }

  @override
  String get roomFull => 'Oda Dolu';

  @override
  String get joinRoom => 'Odaya Katıl';

  @override
  String chapterAge(String age) {
    return '$age. Bölüm';
  }

  @override
  String get synopsis => 'Arka Kapak';

  @override
  String get nextBook => 'Sıradaki Kitap';

  @override
  String get currentlyReading => 'Şu An Okuyor';

  @override
  String get editorsChoiceAction => 'Editörün Seçimi';

  @override
  String matchScore(int score) {
    return '%$score Uyum';
  }

  @override
  String get nearby => 'Yakında';

  @override
  String get editMatchProfile => 'Eşleşme Profilini Düzenle';

  @override
  String get photosMax5 => 'Fotoğraflar (En Fazla 6)';

  @override
  String get booksReadCount => 'Okunan Kitaplar';

  @override
  String get favoriteBook => 'Favori Kitap';

  @override
  String get top10Books => 'Favori Kitaplar';

  @override
  String get bookLabel => 'Kitap';

  @override
  String get favGenresMax5 => 'İlgi Duyulan Türler';

  @override
  String get max5GenresError => 'En fazla 5 tür seçebilirsiniz';

  @override
  String get matchBio => 'Biyografi';

  @override
  String get matchBioHint =>
      'Eşleşme profilinde görünecek kısa bir biyografi yaz...';

  @override
  String get uploadAtLeastOnePhoto => 'En az 1 fotoğraf yüklemelisiniz';

  @override
  String get profileSavedSuccess => 'Profil başarıyla kaydedildi';

  @override
  String get favoriteBooks => 'FAVORİ KİTAPLAR';

  @override
  String get removeAdsDescription =>
      'Premium sürümü alarak reklamları kaldırabilirsin!';

  @override
  String get premiumCTA => 'Şimdi Göz At';

  @override
  String get reasonSameFavBook => 'Favori Kitabınız Aynı! 📖';

  @override
  String reasonCommonBooks(String books) {
    return 'Ortak Kitaplar: $books';
  }

  @override
  String reasonCommonGenres(String genres) {
    return 'Ortak Türler: $genres';
  }

  @override
  String get reasonReadingSameBook => 'Aynı Kitabı Okuyor 📖';

  @override
  String get reasonNewDiscovery => 'Yeni Biri Keşfet 👋';

  @override
  String matchScoreCommon(String common) {
    return 'Ortak: $common';
  }

  @override
  String get initialMatchMessage => 'Yeni bir eşleşme! Merhaba de 👋';

  @override
  String get legalDisclosureTitle => 'Yasal Bilgiler ve Sorumluluk Reddi';

  @override
  String get legalHeaderWarning =>
      'Lütfen Codex platformunu kullanmadan önce bu yasal bilgileri dikkatlice okuyun. Platform üzerinde para kazanma, hediye gönderme, satın alma ve abonelik işlemlerini yapmadan önce tüm haklar ve sorumluluklarınızı anladığınızdan emin olun.';

  @override
  String get legalTableOfContents => 'İçindekiler';

  @override
  String get legalEarningMechTitle => 'Para Kazanma Mekanizması';

  @override
  String get legalEarningMechContent =>
      '1. YAZARLAR İÇİN KAZANÇ MODELI\n\nCodex platformunda yazar olarak içerik üretiyorsanız, aşağıdaki yollarla gelir elde edebilirsiniz:\n\n• Kilitli Bölümler: Hikayenizin belirli bölümlerini premium içerik olarak işaretleyebilirsiniz. Okuyucular bu bölümleri okumak için Coin ödemesi yapar.\n\n• Bahşiş/Hediye: Okuyucular hikayenizi beğendiklerinde size doğrudan Coin gönderebilirler.\n\n• Abonelik Geliri: Codex Abonesi yazarlar, özel avantajlardan yararlanır ve gelirlerden daha yüksek pay alırlar.\n\n2. ÖNEMLİ UYARILAR\n\n• Kazançlarınız, platform komisyonu düşüldükten sonra hesaplanır.\n• Minimum çekim tutarı vardır (ayarlar bölümünden kontrol edebilirsiniz).\n• Ödeme talepleri 7-14 iş günü içinde işleme alınır.\n• Platform yönetiminin onayı gerekebilir.\n\n3. YASAL SORUMLULUK\n\n• Kazandığınız gelirlerden kendiniz sorumlusunuz.\n• Vergi yükümlülüklerinizi yerine getirmeniz gerekmektedir.\n• Codex, sadece aracı platform görevi görmektedir.';

  @override
  String get legalGiftSystemTitle => 'Hediye ve Bahşiş Sistemi';

  @override
  String get legalGiftSystemContent =>
      '1. HEDİYE SİSTEMİ NASIL ÇALIŞIR?\n\nOkuyucular, beğendikleri yazarlara Coin göndererek destek olabilirler:\n\n• Minimum 1 Coin gönderilebilir.\n• Maksimum hediye limiti yoktur.\n• Gönderilen hediyeler GERİ ALINAMAZ.\n\n2. YAZARLAR İÇİN\n\n• Aldığınız hediyelerden %30 platform komisyonu kesilir.\n• Kalan tutar cüzdanınıza yansır.\n• Cüzdanınızdan para çekme işlemi başlatabilirsiniz.\n\n3. OKUYUCULAR İÇİN\n\n• Hediye gönderdikten sonra Coin iadesi YAPILAMAZ.\n• Yanlış kişiye hediye gönderirseniz, platform sorumlu değildir.\n• Hediye gönderme işlemi anında gerçekleşir.\n\n4. PLATFORM SORUMLULUĞU\n\n• Codex, kullanıcılar arasındaki hediye işlemlerinde sadece aracı rolündedir.\n• Hediye gönderimi sonrası teknik bir hata oluşursa destek ekibiyle iletişime geçin.\n• Platform, hiçbir şekilde hediye iadesi garantisi vermez.';

  @override
  String get legalLockedContentTitle =>
      'Kilitli İçerik ve Satın Alma Politikası';

  @override
  String get legalLockedContentContent =>
      '1. KİLİTLİ İÇERİK NEDİR?\n\nYazarlar, hikayelerinin belirli bölümlerini \'Codex Original\' olarak işaretleyebilir. Bu bölümler:\n\n• Okuyucuların Coin ödeyerek kilidini açması gerekir.\n• Genellikle bölüm başına 5 Coin tutarındadır (yazar ayarlayabilir).\n• Bir kez açıldıktan sonra kalıcı olarak erişilebilir.\n\n2. SATIN ALMA KURALLARI\n\n• Kilitli bölüm satın alındıktan sonra İADE EDİLEMEZ.\n• İçeriğe sınırsız erişim hakkınız olur.\n• Teknik bir sorun yaşarsanız destek ekibiyle iletişime geçin.\n\n3. COIN KULLANIMI\n\n• Satın alma işlemi Coin bakiyenizden anında düşer.\n• Yetersiz bakiye varsa işlem gerçekleşmez.\n• Coin satın almak için Mağaza bölümünü kullanabilirsiniz.\n\n4. İÇERİK KALİTESİ VE SORUMLULUK\n\n• Codex, yazarların ürettiği içeriğin kalitesinden SORUMLU DEĞİLDİR.\n• İçerik şikayetlerinizi destek ekibine iletebilirsiniz.\n• Platform, uygunsuz içerikleri kaldırma hakkını saklı tutar.';

  @override
  String get legalSubscriptionTitle => 'Abonelik ve Coin Sistemi';

  @override
  String get legalSubscriptionContent =>
      '1. CODEX COIN SİSTEMİ\n\nCoin, Codex platformunun sanal para birimidir:\n\n• Gerçek para karşılığında satın alınır.\n• Kilitli içerikleri açmak için kullanılır.\n• Yazarlara bahşiş göndermek için kullanılır.\n• Coin satın alımları GERİ ALINAMAZ.\n\n2. COIN SATIN ALMA\n\n• Google Play Store veya App Store üzerinden satın alınır.\n• Mobil ödeme, kredi kartı veya diğer ödeme yöntemleri kullanılabilir.\n• Satın alınan Coin\'ler anında hesabınıza yüklenir.\n\n3. ABONELİK SİSTEMİ (YAZARLAR İÇİN)\n\nYazarlar, \'Codex Abone Yazar\' olmak için başvurabilirler:\n\n• Platform yönetiminin onayı gereklidir.\n• Abone yazarlar, daha düşük komisyon oranlarından faydalanır.\n• Özel rozetler ve görünürlük avantajları sunar.\n\n4. ÖNEMLİ UYARILAR\n\n• Coin\'ler gerçek paraya ÇEVRİLEMEZ (sadece yazarların kazançları çekilebilir).\n• Hesabınızı silerseniz, kullanılmamış Coin\'leriniz GERİ VERİLMEZ.\n• Coin bakiyenizin geçerlilik süresi yoktur.';

  @override
  String get legalCommissionTitle => 'Platform Komisyonu';

  @override
  String get legalCommissionContent =>
      '1. KOMİSYON ORANLARI\n\nCodex platformu, aşağıdaki işlemlerden komisyon alır:\n\n• Kilitli bölüm satışlarından: %30\n• Bahşiş/hediye gelirlerinden: %30\n• Bu oranlar değişiklik gösterebilir (kullanıcılar önceden bilgilendirilir).\n\n2. KOMİSYON HESAPLAMA\n\nÖrnek:\n• Bir okuyucu 10 Coin bahşiş gönderir.\n• Platform komisyonu: 3 Coin (%30)\n• Yazarın cüzdanına yansıyan: 7 Coin\n\n3. KOMİSYON NEDEN ALINIR?\n\n• Sunucu maliyetleri\n• Uygulama geliştirme ve bakım\n• Ödeme işlem ücretleri\n• Müşteri desteği ve moderasyon\n• Güvenlik ve veri koruma\n\n4. ABONELİK AVANTAJLARI\n\nCodex Abone Yazarlar için komisyon oranları daha düşüktür:\n\n• Standart komisyon: %30\n• Abone yazar komisyonu: %20 (başvuru sonrası belirlenebilir)\n\n5. ŞEFFAFLIK\n\n• Cüzdan ekranınızdan komisyon detaylarını görebilirsiniz.\n• Her işlem için net kazanç tutarı gösterilir.';

  @override
  String get legalDisclaimerTitle => 'Sorumluluk Reddi';

  @override
  String get legalDisclaimerContent =>
      '1. PLATFORM SORUMLULUĞU\n\nCodex platformu:\n\n• Kullanıcılar arasında sadece ARACI bir platform görevi görür.\n• Kullanıcıların ürettiği içeriklerden SORUMLU DEĞİLDİR.\n• Kullanıcılar arası finansal işlemlerde sadece teknik altyapı sağlar.\n\n2. İÇERİK SORUMLULUĞU\n\n• Yazarlar, ürettikleri içeriğin telif haklarına sahip olduklarını beyan ederler.\n• Codex, telif ihlali içeriklerden SORUMLU DEĞİLDİR.\n• Şikayet edilen içerikler incelenir ve gerekirse kaldırılır.\n\n3. ÖDEME VE FİNANSAL SORUMLULUK\n\n• Platform, ödeme işlemleri için üçüncü taraf hizmetler kullanır (Google Play, App Store).\n• Bu hizmetlerin şartları ve koşulları geçerlidir.\n• Codex, ödeme işlemleri sırasında oluşan teknik hatalardan sorumlu değildir (ancak destek sağlar).\n\n4. HİZMET KESİNTİLERİ\n\n• Platform, bakım veya acil durumlar nedeniyle geçici olarak hizmet dışı kalabilir.\n• Bu durumlarda kullanıcılara önceden bildirimde bulunulmaya çalışılır.\n• Hizmet kesintileri nedeniyle oluşan kayıplardan platform sorumlu değildir.\n\n5. KULLANICI SORUMLULUKLARI\n\n• Hesap güvenliğinizden SİZ sorumlusunuz.\n• Şifrenizi kimseyle paylaşmayın.\n• Yetkisiz erişim durumunda derhal destek ekibiyle iletişime geçin.\n\n6. YASAL UYARLAR\n\n• Platform kullanımı tamamen kullanıcının kendi riskindedir.\n• Codex, hiçbir garantide bulunmaz (hizmet garantisi, kazanç garantisi vb.).\n• Platform, yasal düzenlemeler gereği değişiklik yapma hakkını saklı tutar.';

  @override
  String get legalTaxTitle => 'Vergi Sorumluluğu';

  @override
  String get legalTaxContent =>
      '1. KULLANICI VERGİ SORUMLULUĞU\n\n⚠️ ÖNEMLİ: Codex platformu üzerinden elde ettiğiniz TÜM GELİRLER için vergi sorumluluğu SİZE aittir.\n\n• Platform, sizin adınıza vergi beyanı YAPMAZ.\n• Kazançlarınızı yerel vergi mevzuatınıza göre beyan etmeniz GEREKLİDİR.\n• Codex, vergi danışmanlığı hizmeti SUNMAZ.\n\n2. GELİR BELGELERİ\n\n• Cüzdan ekranınızdan işlem geçmişinizi indirebilirsiniz.\n• Bu belgeler vergi beyanınız için kullanılabilir.\n• Daha detaylı belge talepleriniz için destek ekibiyle iletişime geçebilirsiniz.\n\n3. ULUSLARARASI KULLANICILAR\n\n• Ülkenizin vergi yasalarına uymakla yükümlüsünüz.\n• Codex, uluslararası vergi düzenlemelerinden SORUMLU DEĞİLDİR.\n• Gelir elde ettiğiniz ülkenin yasalarına göre vergi ödemeniz gerekebilir.\n\n4. VERGİ MÜKELLEFİYETİ\n\n• Belirli bir gelir sınırını aştığınızda vergi mükellefi olmanız gerekebilir.\n• Bu konuda yerel vergi dairenizle veya bir mali müşavirle görüşmenizi öneririz.\n\n5. PLATFORM KAYITLARI\n\n• Codex, yasal zorunluluk halinde vergi makamlarıyla bilgi paylaşabilir.\n• Tüm işlemleriniz kayıt altında tutulur.\n• Şeffaf ve yasal işlemler yapmanız önemle tavsiye edilir.\n\n6. TAVSİYELER\n\n• Düzenli olarak gelir-gider kaydı tutun.\n• Kazancınızı ayrı bir hesapta takip edin.\n• Vergi konusunda profesyonel destek alın.\n• Yasal yükümlülüklerinizi zamanında yerine getirin.';

  @override
  String get legalRefundTitle => 'İade Politikası';

  @override
  String get legalRefundContent =>
      '1. GENEL İADE POLİTİKASI\n\n⚠️ ÇOK ÖNEMLİ: Codex platformunda satın alınan COİN\'LER ve dijital içerikler GERİ İADE EDİLEMEZ.\n\nBunun nedenleri:\n• Dijital içeriklerin anında teslim edilmesi\n• Tüketilmiş içeriklerin geri alınamaması\n• Platform işleyişinin sürdürülebilirliği\n\n2. İADE EDİLEMEYEN ÜRÜNLER\n\n• Satın alınan Coin paketleri\n• Kilidi açılan hikaye bölümleri\n• Gönderilen bahşiş/hediyeler\n• Kullanılan premium özellikler\n\n3. İSTİSNAİ DURUMLAR\n\nSadece aşağıdaki durumlarda iade talep edebilirsiniz:\n\n• Teknik hata nedeniyle çift ödeme yapılmışsa\n• Satın alma işlemi tamamlanmış ancak içerik teslim edilmemişse\n• Yetkisiz erişim sonucu hesabınızdan izinsiz işlem yapılmışsa\n\n4. İADE TALEP SÜRECİ\n\nEğer istisnai bir durumunuz varsa:\n\n• Destek ekibiyle iletişime geçin\n• İşlem detaylarını (tarih, tutar, işlem ID) sağlayın\n• Ekran görüntüleri ve kanıt belgelerini gönderin\n• 7-14 iş günü içinde geri dönüş yapılır\n\n5. APP STORE / GOOGLE PLAY İADELERİ\n\n• Coin satın alımları için iade talepleri, ilgili mağazaya (App Store veya Google Play) yapılmalıdır.\n• Codex, bu mağazaların iade politikalarına tabidir.\n• Mağaza politikaları değişiklik gösterebilir.\n\n6. UYARIMIZ\n\nSatın alma işlemi yapmadan önce:\n• Ne satın aldığınızı dikkatlice kontrol edin\n• Coin miktarını ve fiyatını doğrulayın\n• İade yapılamayacağını unutmayın\n• Sorularınız varsa önce destek ekibiyle görüşün';

  @override
  String get legalUserRightsTitle => 'Kullanıcı Hakları ve Veri Gizliliği';

  @override
  String get legalUserRightsContent =>
      '1. KVKK VE VERİ GİZLİLİĞİ\n\nCodex, kullanıcı verilerini KVKK (Kişisel Verilerin Korunması Kanunu) ve GDPR (Avrupa Genel Veri Koruma Yönetmeliği) kapsamında korur.\n\n• Kişisel verileriniz şifrelenir\n• Üçüncü taraflarla izinsiz paylaşılmaz\n• Güvenli sunucularda saklanır\n\n2. KULLANICI HAKLARI\n\nKullanıcılar olarak sahip olduğunuz haklar:\n\n• Verilerinize erişim hakkı\n• Verilerin düzeltilmesini talep etme hakkı\n• Verilerin silinmesini isteme hakkı (\"Unutulma Hakkı\")\n• Veri taşınabilirliği hakkı\n• Otomatik karar alma süreçlerine itiraz hakkı\n\n3. VERİ TOPLAMA VE KULLANIM\n\nCodex aşağıdaki verileri toplar:\n\n• Hesap bilgileri (e-posta, kullanıcı adı)\n• Profil bilgileri (biyografi, fotoğraf)\n• Kullanım verileri (okuma alışkanlıkları, beğeniler)\n• İşlem geçmişi (satın almalar, kazançlar)\n\nBu veriler şu amaçlarla kullanılır:\n• Hizmet sunumu ve iyileştirilmesi\n• Kişiselleştirilmiş öneri sistemi\n• Güvenlik ve dolandırıcılık önleme\n• Yasal yükümlülüklerin yerine getirilmesi\n\n4. ÇEREZLER (COOKIES)\n\n• Platform, kullanıcı deneyimini iyileştirmek için çerezler kullanır\n• Zorunlu çerezler: Uygulama işlevselliği için gereklidir\n• Analitik çerezler: Kullanım istatistikleri için kullanılır\n• Çerez tercihlerinizi ayarlardan yönetebilirsiniz\n\n5. HESAP SİLME\n\nHesabınızı istediğiniz zaman silebilirsiniz:\n\n• Ayarlar > Hesabı Sil seçeneğini kullanın\n• 30 gün içinde geri almanız mümkündür\n• 30 günün sonunda TÜM verileriniz KALICI olarak silinir\n• Kullanılmamış Coin bakiyeniz iade EDİLMEZ\n\n6. VERİ GÜVENLİĞİ\n\nCodex, verilerinizi korumak için:\n\n• SSL/TLS şifreleme kullanır\n• Düzenli güvenlik denetimleri yapar\n• Yetkisiz erişimleri izler ve engeller\n• Güvenlik güncellemelerini düzenli uygular\n\n7. DESTEKİNİZ İÇİN BİZE ULAŞIN\n\nVeri gizliliği veya kullanıcı haklarınızla ilgili sorularınız için:\n• Uygulama içi destek sistemi\n• E-posta: support@codexapp.com\n• Gizlilik Politikası için: Ayarlar > Gizlilik Politikası\n\n8. POLİTİKA DEĞİŞİKLİKLERİ\n\n• Codex, bu yasal bilgileri güncelleme hakkını saklı tutar\n• Önemli değişiklikler kullanıcılara bildirilir\n• Düzenli olarak bu sayfayı kontrol etmeniz önerilir';

  @override
  String get legalFooterText =>
      'Bu yasal bilgiler, Codex platformunu kullanırken sizin ve platformun haklarını ve sorumluluklarını açıklamaktadır. Herhangi bir sorunuz veya endişeniz varsa, lütfen destek ekibimizle iletişime geçin.';

  @override
  String get legalLastUpdated => 'Son Güncelleme: Şubat 2026';

  @override
  String get legalAndDisclaimer => 'Yasal ve Sorumluluk Reddi';

  @override
  String get noBioYet => 'Henüz biyografi eklenmemiş.';

  @override
  String get currentPassword => 'Mevcut Şifre';

  @override
  String get wrongPassword => 'Mevcut şifre yanlış.';

  @override
  String get likedYourPost => 'name gönderini beğendi.';

  @override
  String get commentedOnYourPost => 'name gönderine yorum yaptı';

  @override
  String get repliedToYourLine => 'satırına yanıt verdi.';

  @override
  String get sentYouAGift => 'sana bir hediye gönderdi.';

  @override
  String get repostedYourPost => 'gönderini yeniden paylaştı.';

  @override
  String get repliedToYourPost => 'gönderine yanıt verdi';

  @override
  String get mentionedYou => 'senden bahsetti.';

  @override
  String get publishedANewStory => 'yeni bir hikaye yayımladı';

  @override
  String get publishedANewChapter => 'yeni bir bölüm yayımladı';

  @override
  String get codexChatTitle => 'Codex ile Konuş';

  @override
  String get codexChatSubtitle => 'Karakterlerle sohbet et';

  @override
  String get codexChatBadge => 'AI';

  @override
  String get codexPreparing => 'Codex Hazırlanıyor...';

  @override
  String get codexActivate => 'Codex\'u Etkinleştir';

  @override
  String get codexLoadingInfo =>
      'Codex motoru indiriliyor (~2.5 GB). Bu işlem bir kez yapılır ve tamamen çevrimdışı kullanım sağlar.';

  @override
  String get codexFirstTimeInfo =>
      'Karakterle sohbet edebilmek için Codex motorunu telefonunuza yüklemem gerekiyor (~2.5 GB). İndirme bittiğinde internet gerekmeden sınırsız konuşabilirsiniz.';

  @override
  String get stopDownload => 'İndirmeyi Durdur';

  @override
  String get codexOfflineSupport => 'İndirdikten sonra internet gerekmez';

  @override
  String get poweredByCodex => 'Powered by Codex';

  @override
  String get aboutCodex => 'Codex Hakkında';

  @override
  String get codexDescription =>
      'Codex, Codex Story uygulamamasına özel geliştirilmiş yapay zeka motorudur. Tüm işlemler doğrudan telefonunuzda gerçekleşir.';

  @override
  String get codexLabelEngine => '🚀 Motor';

  @override
  String get codexLabelPrivacy => '🔒 Gizlilik';

  @override
  String get codexLabelInternet => '🌐 İnternet';

  @override
  String get codexLabelChat => '💬 Sohbet';

  @override
  String get codexStatusUnlimitedChat => 'Sınırsız konuşma';

  @override
  String get codexStatusPrivacyInfo => 'Veriler telefondan çıkmaz';

  @override
  String get codexStatusNoInternet => 'Gerekmez (Tam çevrimdışı)';

  @override
  String get codexStatusCheckingDevice => 'Cihaz kontrol ediliyor...';

  @override
  String get codexStatusCheckingModel => 'Model dosyası kontrol ediliyor...';

  @override
  String get codexStatusLoadingContext =>
      'Bölümler ve karakter bilgisi yükleniyor...';

  @override
  String get codexStatusStartingSession => 'Karakter oturumu başlatılıyor...';

  @override
  String get codexToChatWith => 'ile sohbet etmek için';

  @override
  String codexChatHint(String characterName) {
    return '$characterName ile konuş...';
  }

  @override
  String get codexModelNotReady => 'Model dosyası bulunamadı. Önce indirin.';

  @override
  String get storyWorldTitle => 'Hikaye Dünyası';

  @override
  String get charactersTab => 'Karakterler';

  @override
  String get glossaryTab => 'Sözlük';

  @override
  String get timelineTab => 'Zaman';

  @override
  String get factionsTab => 'Fraksiyonlar';

  @override
  String get worldMapTab => 'Dünya Haritası';

  @override
  String get relationMapTab => 'İlişki Haritası';

  @override
  String get factionName => 'Fraksiyon Adı';

  @override
  String get factionMotto => 'Slogan';

  @override
  String get factionMottoHint => 'Ör: Birlik güçtür...';

  @override
  String get factionDescription => 'Açıklama';

  @override
  String get factionColor => 'Renk';

  @override
  String get factionMembers => 'Üyeler';

  @override
  String get addFaction => 'Fraksiyon Ekle';

  @override
  String get editFaction => 'Fraksiyon Düzenle';

  @override
  String get noFactionsYet => 'Henüz fraksiyon eklenmemiş.';

  @override
  String get selectMembers => 'Üye Seç';

  @override
  String memberCount(int count) {
    return '$count Üye';
  }

  @override
  String get addRelation => 'İlişki Ekle';

  @override
  String get editRelation => 'İlişki Düzenle';

  @override
  String get relationType => 'Tür';

  @override
  String get relationRomantic => 'Romantik';

  @override
  String get relationEnemy => 'Düşman';

  @override
  String get relationFamily => 'Aile';

  @override
  String get relationAlly => 'Müttefik';

  @override
  String get relationRival => 'Rakip';

  @override
  String get relationMentor => 'Akıl Hocası';

  @override
  String get relationBetrayal => 'İhanet';

  @override
  String get relationServant => 'Sadık Hizmetkar';

  @override
  String get relationPolitical => 'Politik';

  @override
  String get relationMysterious => 'Gizemli';

  @override
  String get relationDescription => 'İlişki Açıklaması';

  @override
  String get relationStrength => 'İlişki Gücü';

  @override
  String get relationDirection => 'Yön';

  @override
  String get oneWay => 'Tek Yön';

  @override
  String get twoWay => 'Çift Yön';

  @override
  String get showAll => 'Tümü';

  @override
  String get connections => 'bağlantı';

  @override
  String get noRelationsYet => 'Henüz karakter ilişkisi eklenmemiş.';

  @override
  String get selectCharacter => 'Karakter Seç';

  @override
  String get fromCharacter => 'Birinci Karakter';

  @override
  String get toCharacter => 'İkinci Karakter';

  @override
  String get characterStatus => 'Durum';

  @override
  String get statusAlive => 'Hayatta';

  @override
  String get statusDead => 'Ölü';

  @override
  String get statusMissing => 'Kayıp';

  @override
  String get statusUnknown => 'Bilinmiyor';

  @override
  String get firstAppearance => 'İlk Görüldüğü Bölüm';

  @override
  String get firstAppearanceHint => 'Ör: Bölüm 3';

  @override
  String get personalityTraits => 'Kişilik Özellikleri';

  @override
  String get addTrait => 'Özellik Ekle';

  @override
  String get traitName => 'Özellik Adı';

  @override
  String get traitNameHint => 'Ör: Cesaret';

  @override
  String get traitValue => 'Değer (1-10)';

  @override
  String get characterGallery => 'Karakter Galerisi';

  @override
  String get addImage => 'Görsel Ekle';

  @override
  String get characterProfile => 'Karakter Profili';

  @override
  String get worldMap => 'Dünya Haritası';

  @override
  String get uploadMap => 'Harita Yükle';

  @override
  String get addPin => 'Pin Ekle';

  @override
  String get editPin => 'Pin Düzenle';

  @override
  String get pinTitle => 'Konum Adı';

  @override
  String get pinDescription => 'Konum Açıklaması';

  @override
  String get noPinsYet => 'Henüz pin eklenmemiş.';

  @override
  String get noMapYet => 'Henüz dünya haritası yüklenmemiş.';

  @override
  String get tapToAddPin => 'Haritaya dokunarak pin ekleyin';

  @override
  String get authorControls => 'Yazar Kontrolleri';

  @override
  String get visibilitySettings => 'Görünürlük Ayarları';

  @override
  String get hideItem => 'Gizle';

  @override
  String get showItem => 'Göster';

  @override
  String get spoilerProtection => 'Spoiler Koruması';

  @override
  String get visibleAfterChapter => 'Bölümden sonra göster';

  @override
  String get worldStats => 'Dünya İstatistikleri';

  @override
  String get hiddenItems => 'Gizli Öğeler';

  @override
  String get visibleItems => 'Görünür Öğeler';

  @override
  String get exploreWorld => 'Dünyayı Keşfet';

  @override
  String get worldBuilding => 'Dünya İnşası';

  @override
  String get noContentYet => 'Henüz içerik eklenmemiş.';

  @override
  String get writeToCreateStory => 'Yazarak hikaye oluştur';

  @override
  String get recordToCreateStory => 'Ses kaydı yaparak hikaye oluştur';

  @override
  String get voiceNoteManagementDesc =>
      'Hikayenize eklenmiş bir sesli not var. Ne yapmak istersiniz?';

  @override
  String get draftAutoLoaded => 'Taslak otomatik yüklendi';

  @override
  String get draftFound => 'Taslak Bulundu';

  @override
  String get draftRestoreQuestion =>
      'Kaydedilmemiş bir taslağınız var. Yüklemek ister misiniz?';

  @override
  String get noDelete => 'Hayır, Sil';

  @override
  String get yesLoad => 'Evet, Yükle';

  @override
  String get selectHint => 'Seç...';

  @override
  String get currentMembers => 'Mevcut Üyeler';

  @override
  String get charactersCount => 'count Karakter';

  @override
  String get wordCountLabel => 'count Kelime';

  @override
  String get overview => 'Genel Bakış';

  @override
  String get analytics => 'Analiz';

  @override
  String get quickLook => 'Hızlı Bakış';

  @override
  String get likesNoun => 'Beğeni';

  @override
  String get commentsNoun => 'Yorum';

  @override
  String get libraryNoun => 'Kitaplık';

  @override
  String get authorNoteTab => 'Yazarın Notu';

  @override
  String get storyTip => 'Hikaye İpucu';

  @override
  String get dashboardAuthorNoteDesc =>
      'Hikayenizi yayınlamadan önce kapak görselinin kalitesinden emin olun. Okuyucular etkileyici kapaklara %40 daha fazla tıklıyor.';

  @override
  String get formatInteractive => 'İnteraktif Hikaye';

  @override
  String get formatStandard => 'Standart';

  @override
  String get interactiveStoryDesc =>
      'Okuyucu kararlarına göre dallanan, farklı sonları olan interaktif bir kurgu oluşturun.';

  @override
  String get standardStoryDesc =>
      'Bölüm bölüm yazılan, geleneksel tek yönlü okuma deneyimi sunan hikaye türü.';

  @override
  String get nodes => 'Düğümler';

  @override
  String get roadmap => 'Yol Haritası';

  @override
  String get howToWriteInteractive => 'İnteraktif Hikaye Nasıl Yazılır?';

  @override
  String get howToWriteStep1Title => 'Başlangıç Düğümü Oluştur';

  @override
  String get howToWriteStep1Desc =>
      'İlk eklediğiniz düğüm hikayenin giriş noktası olur.';

  @override
  String get howToWriteStep2Title => 'Hikaye Metnini Yazın';

  @override
  String get howToWriteStep2Desc =>
      'Okuyucunun göreceği paragrafları düğümün içine yazın.';

  @override
  String get howToWriteStep3Title => 'Karar Seçenekleri Ekleyin';

  @override
  String get howToWriteStep3Desc =>
      '\"Sola git\", \"Sağa git\" gibi butonlar ekleyin.';

  @override
  String get howToWriteStep4Title => 'Düğümleri Bağlayın';

  @override
  String get howToWriteStep4Desc =>
      'Her kararın hangi düğüme götüreceğini seçin.';

  @override
  String get howToWriteStep5Title => 'Son Noktaları Belirleyin';

  @override
  String get howToWriteStep5Desc =>
      'Hikayenin bittiği düğümleri \'Hikaye Sonu\' olarak işaretleyin.';

  @override
  String get gotItClose => 'Anladım, kapat';

  @override
  String get totalNodes => 'Toplam Düğüm';

  @override
  String get endPoints => 'Son Nokta';

  @override
  String get noChoiceNodes => 'Seçenek Yok';

  @override
  String get unlinkedOptions => 'Bağlanmamış';

  @override
  String get fullyLinked => 'Tam bağlı';

  @override
  String get missingLink => 'Eksik Bağlantı';

  @override
  String get noOptions => 'Seçenek Yok';

  @override
  String get endNode => 'Bitiş';

  @override
  String get unlinked => 'Bağlanmadı';

  @override
  String get notSet => 'Seçilmedi';

  @override
  String nodeOptions(int count) {
    return 'Seçenekler: $count';
  }

  @override
  String get deleteNodeWarning =>
      'Bu düğümü ve kendisine bağlı seçenekleri silmek istediğinizden emin misiniz?';

  @override
  String get treeStartNode => 'Başlangıç Düğümü';

  @override
  String get treeNormalNode => 'Normal Düğüm';

  @override
  String get treeEndNode => 'Bitiş Düğümü';

  @override
  String get treeWarning => 'Eksik/Hata';

  @override
  String routeTo(String target) {
    return 'Hedef: $target';
  }

  @override
  String get nodeEditor => 'Düğüm Düzenleyici';

  @override
  String get addNode => 'Yeni Düğüm Ekle';

  @override
  String get editNode => 'Düğümü Düzenle';

  @override
  String get nodeTitle => 'Düğüm Başlığı';

  @override
  String get nodeContent => 'Hikaye İçeriği';

  @override
  String get nodeTitleHint => 'Örn: Karanlık Orman';

  @override
  String get nodeContentHint =>
      'Hikayenin bu kısmında ne oluyor? Olayı tasvir et...';

  @override
  String get nodeIsEnd => 'Bu bir SON nokta mı?';

  @override
  String get nodeIsEndDesc =>
      'Eğer bu seçiliyse, okuyucuya seçenek sunulmaz ve hikaye biter.';

  @override
  String get options => 'Seçenekler';

  @override
  String get addOption => 'Seçenek Ekle';

  @override
  String get optionTextHint => 'Örn: Ormanın içine doğru ilerle';

  @override
  String get targetNodeNotSet => 'Hedef düğüm seçilmedi';

  @override
  String targetNodeSet(String target) {
    return 'Hedef: $target';
  }

  @override
  String get selectTargetNode => 'Hedef Düğüm Seç';

  @override
  String get nodeStartStart => 'Baştan Başla';

  @override
  String nodeTransitions(int count) {
    return 'Adım $count';
  }

  @override
  String get decisionRequired => 'Karar Vermelisin:';

  @override
  String get noOptionForReader => 'Burada okuyucu için bir seçenek eklenmemiş.';

  @override
  String get optionNotLinked => 'Bu seçenek henüz bir düğüme bağlanmamış!';

  @override
  String get storyEnd => 'HİKAYE SONU';

  @override
  String storyEndSteps(int count) {
    return 'Toplam $count adımda bu sona ulaştın!';
  }

  @override
  String get storyEndChoices => 'Yaptığın seçimler seni bu sona ulaştırdı.';

  @override
  String get playAgainDiff => 'Farklı Seçimlerle Yeniden Oyna';

  @override
  String get badgeInteractive => 'İNTERAKTİF';

  @override
  String get badgeDuet => 'DÜET';

  @override
  String get badgeAudioBook => 'SESLİ KİTAP';

  @override
  String get likeLoginRequired => 'Beğenmek için giriş yapmalısınız.';

  @override
  String get giftLoginRequired => 'Hediye göndermek için giriş yapmalısınız.';

  @override
  String giftSentSuccess(int amount) {
    return '$amount Coin yazar hesabına gönderildi! Teşekkürler 🎉';
  }

  @override
  String giftSentError(String error) {
    return 'Hediye gönderilemedi: $error';
  }

  @override
  String errorOccurred(String error) {
    return 'Bir hata oluştu: $error';
  }

  @override
  String get targetNodeNotFound => 'Hedef düğüm bulunamadı.';

  @override
  String get noDataFound => 'Veri bulunamadı.';

  @override
  String get goBack => 'Geri Dön';

  @override
  String welcomeUser(String name) {
    return 'Hoş Geldin, $name';
  }

  @override
  String get writeJourneyReady =>
      'Yazarlık yolculuğunda bugün neler yapabilirsin?';

  @override
  String get coAuthors => 'Ortak Yazarlar';

  @override
  String get addCoAuthor => 'Ekle';

  @override
  String get noCoAuthorsYet => 'Henüz bir ortak yazar yok.';

  @override
  String get searchUserHint => 'Kullanıcı adı ile ara...';

  @override
  String get coAuthorInviteTitle => 'Ortak Yazar Daveti';

  @override
  String coAuthorInviteBody(String senderName, String storyTitle) {
    return '$senderName seni \'$storyTitle\' adlı hikayeye ortak yazar olarak ekledi!';
  }

  @override
  String get unnamedStory => 'İsimsiz Hikaye';

  @override
  String get anonymousWriter => 'Bir yazar';

  @override
  String currentlyEditing(String name) {
    return 'Şu an düzenliyor: $name';
  }

  @override
  String get unnamedCoAuthor => 'Ortak Yazar';

  @override
  String get codexOriginalsFreeChaptersInfo =>
      'Codex Originals içerikleri için en az 3 bölümü ücretsiz bırakmanızı öneririz. Okuyucular ilk bölümleri beğenirlerse hikayenin devamını satın almak isteyeceklerdir.';

  @override
  String get swipeUpForNextCody => 'Sonraki Cody\'s için yukarı kaydır';

  @override
  String get featuresSection => 'ÖZELLİKLER';

  @override
  String get codexWrapped => 'Kodeks Sarılmış';

  @override
  String get codexWrappedDesc => 'Yıllık okuma özetin';

  @override
  String get readingChallenges => 'Okuma Hedefleri';

  @override
  String get readingChallengesDesc => 'Yıllık okuma hedeflerini belirle';

  @override
  String get writingStreak => 'Yazma Streak';

  @override
  String get writingStreakDesc => 'Günlük yazma alışkanlığını takip et';

  @override
  String get bookClubs => 'Kitap Kulüpleri';

  @override
  String get bookClubsDesc => 'Birlikte oku, tartış';

  @override
  String get writingMarathon => 'Yazma Maratonu';

  @override
  String get writingMarathonDesc => 'NaNoWriMo tarzı etkinlikler';

  @override
  String get wrappedLoading => 'Yılını özetliyorum...';

  @override
  String get wrappedNoData => 'Henüz yeterli veri yok';

  @override
  String get wrappedNoDataDesc =>
      'Codex Wrapped\'ın kilidini açmak için okumaya ve yazmaya devam edin!';

  @override
  String get wrappedSwipe => 'Tokatlamak';

  @override
  String wrappedYourYear(int year) {
    return '$year Senin Yılındı!';
  }

  @override
  String get wrappedStoriesRead => 'hikâye okudun';

  @override
  String get wrappedTopGenre => 'En Sevdiğin Tür';

  @override
  String get wrappedTopGenreDesc => 'Kalbini çalan tür bu olmuş';

  @override
  String get wrappedReadingTime => 'Toplam Okuma Süresi';

  @override
  String get wrappedReadingTimeDesc =>
      'hikayelere dalmak için harcanan saatler';

  @override
  String get wrappedWordsRead => 'Kelime Maratonu';

  @override
  String get wrappedWordsReadDesc => 'kelime okudun';

  @override
  String get wrappedWriterSoul => 'Yazarın Ruhu';

  @override
  String get wrappedWriterSoulDesc => 'yazılı kelimeler';

  @override
  String wrappedPercentile(int percentile) {
    return 'Sen %$percentile\'lik Dilimdesin!';
  }

  @override
  String get wrappedPercentileDesc => 'Codex okuyucuları arasında';

  @override
  String get wrappedLongestStreak => 'En Uzun Streak';

  @override
  String get wrappedLongestStreakDesc => 'ardı ardına yazma günleri - harika!';

  @override
  String get quizTitle => 'Hangi Karaktersin?';

  @override
  String get quizDesc => 'Kişilik testini yapın!';

  @override
  String get quizYouAre => 'Sen...';

  @override
  String quizShareText(String name) {
    return '$name\'yi aldım! Hangi karaktersin? #Kodeks';
  }

  @override
  String get quizChatBtn => 'Sohbet';

  @override
  String get quoteStudioTitle => 'Teklif Kartı';

  @override
  String get quoteStudioShareBtn => 'Paylaşmak';

  @override
  String get quoteCardTitle => 'Teklif Kartı';

  @override
  String get quoteShare => 'Paylaşmak';

  @override
  String get challengesTitle => 'Okuma Zorlukları';

  @override
  String get challengesEmpty => 'Henüz hedef belirlenmedi';

  @override
  String get challengesEmptyDesc =>
      'Motivasyonunuzu artırmak için okuma hedefleri belirleyin!';

  @override
  String get challengesAddGoal => 'Hedef Ekle';

  @override
  String get challengesPickGoal => 'Bir Hedef Seçin';

  @override
  String get challengesSetTarget => 'Hedefinizi Belirleyin';

  @override
  String challengesGoalSet(int target) {
    return 'Hedef seti: $target!';
  }

  @override
  String challengeYearlyBooks(int year) {
    return '$year Okuma Hedefi';
  }

  @override
  String get challengeGenreExplorer => 'Tür Gezgini';

  @override
  String get challengeNewAuthors => 'Yeni Yazar Keşfi';

  @override
  String get challengeReadingMarathon => 'Maraton Okumak';

  @override
  String get challengeChapterHunter => 'Bölüm Avcısı';

  @override
  String get streakTitle => 'Seri Yazma';

  @override
  String get streakDaysInRow => 'art arda günler';

  @override
  String streakLongest(int days) {
    return 'En uzun: $days gün';
  }

  @override
  String get streakCalendar => 'Takvim Yazma';

  @override
  String get streakDailyGoal => 'Günlük Hedef';

  @override
  String get streakRecordStreak => 'Rekor Serisi';

  @override
  String get streakFreezing => 'Streak donuyor!';

  @override
  String get streakFreezingDesc =>
      'Bugün yazmadın. 10 jeton karşılığında serinizi kurtarın!';

  @override
  String get streakRescue => 'Kurtarmak';

  @override
  String get streakRescued => 'Streak kurtarıldı! 🔥';

  @override
  String get streakNotEnoughCoins => 'Yeterli para yok';

  @override
  String get streakLessLabel => 'Az';

  @override
  String get streakMoreLabel => 'Daha';

  @override
  String get streakWords => 'Kelimeler';

  @override
  String get bookClubTitle => 'Kitap Kulüpleri';

  @override
  String get bookClubDiscover => 'Keşfetmek';

  @override
  String get bookClubMine => 'Kulüplerim';

  @override
  String get bookClubCreate => 'Kulüp Oluştur';

  @override
  String get bookClubJoin => 'Katılmak';

  @override
  String get bookClubJoined => 'Kulübe katıldı! 🎉';

  @override
  String get bookClubCreated => 'Kulüp oluşturuldu! 🎉';

  @override
  String get bookClubNoClubs => 'Henüz kulüp yok. İlkini yaratın!';

  @override
  String get bookClubNoJoined => 'Henüz herhangi bir kulübe katılmadınız';

  @override
  String get bookClubName => 'Kulüp Adı';

  @override
  String get bookClubDescription => 'Tanım';

  @override
  String get bookClubStoryId => 'Hikaye Kimliği (isteğe bağlı)';

  @override
  String bookClubMembers(int count) {
    return '$count üyeleri';
  }

  @override
  String get liveReadingTitle => 'Canlı Okuma';

  @override
  String get liveLabel => 'CANLI';

  @override
  String get liveListeners => 'dinleyiciler';

  @override
  String get liveYouAreReading => 'okuyorsun';

  @override
  String get liveYouAreListening => 'Dinleme';

  @override
  String get liveReading => 'okuyorsun';

  @override
  String get liveListening => 'Dinleme';

  @override
  String get liveWriteMsg => 'Bir mesaj yazın...';

  @override
  String get liveChatHint => 'Bir mesaj yazın...';

  @override
  String get liveSessionEnded => 'Oturum sona erdi';

  @override
  String get betaReaderTitle => 'Beta Okuyucuları Seçin';

  @override
  String get betaReaderInfo =>
      'Seçilen okuyucular bölümü yayınlanmadan önce okuyabilir ve yorum yapabilir. En fazla 5 kişi seçebilirsiniz.';

  @override
  String betaReaderSend(int count) {
    return 'Gönder ($count)';
  }

  @override
  String betaReaderSent(int count) {
    return '$count beta okuyucularına gönderildi! 📬';
  }

  @override
  String get betaReaderNoFollowers => 'Takipçi bulunamadı';

  @override
  String get betaInviteTitle => '📝 Beta Okuma Daveti';

  @override
  String betaInviteBody(String storyTitle, String chapterTitle) {
    return 'Yayınlanmadan önce \"$storyTitle\" — $chapterTitle\'yi okumaya davet edildiniz!';
  }

  @override
  String get marathonTitle => 'Maraton Yazma';

  @override
  String get marathonStyle => 'NaNoWriMo Stili';

  @override
  String get marathonActiveEvents => 'Aktif Etkinlikler';

  @override
  String get marathonLeaderboard => '🏆 Skor Tablosu';

  @override
  String get marathonNoEvents => 'Şu anda aktif etkinlik yok';

  @override
  String get marathonComingSoon => 'Büyük maraton Kasım\'da başlıyor!';

  @override
  String get marathonJoin => 'Katılmak';

  @override
  String marathonTargetWords(int target) {
    return 'Hedef: $target kelimeleri';
  }

  @override
  String get marathonJoined => 'Maratona katıldınız! ✍️';

  @override
  String get marathonWords => 'kelimeler';

  @override
  String marathonTarget(int count) {
    return 'Hedef: $count kelimeleri';
  }

  @override
  String marathonWordCount(int count) {
    return '$count kelimeleri';
  }

  @override
  String get giftChapterTitle => '🎁 Bölüm Hediyesi!';

  @override
  String get giftChapterPrice => '5 jeton için';

  @override
  String get giftSearchUser => 'Kullanıcı ara...';

  @override
  String get giftSendBtn => 'Gönder 🎁';

  @override
  String get giftNotEnoughCoins => 'Yeterli para yok';

  @override
  String get giftAlreadyOwned => 'Bu kullanıcı bu bölümün zaten sahibidir';

  @override
  String get giftNotifTitle => '🎁 Bölüm Hediyesi!';

  @override
  String giftNotifBody(String sender, String chapter) {
    return '$sender size \"$chapter\" bölümünü hediye etti!';
  }

  @override
  String get audioComments => 'Sesli Yorumlar';

  @override
  String get audioCommentsRecord => 'Kayıt';

  @override
  String get audioCommentsStop => 'Durmak';

  @override
  String get audioCommentsEmpty => 'Henüz sesli yorum yok. İlk olun! 🎙️';

  @override
  String get audioCommentAdded => 'Sesli yorum eklendi!';

  @override
  String get spoilerLabel => '⚠️ Spoiler — Ortaya çıkarmak için dokunun';

  @override
  String purchaseBuyAll(int price) {
    return 'Tümünü Satın Al ($price coinleri)';
  }

  @override
  String get purchaseBuyAllDesc => 'Tüm bölümlerin kilidini aynı anda açın';

  @override
  String get purchaseBuyAllTitle => 'Tüm Bölümleri Satın Al';

  @override
  String purchaseBuyAllConfirm(int price) {
    return '$price paraları için tüm bölümlerin kilidi açılsın mı? (%20 indirim!)';
  }

  @override
  String get purchaseBuyBtn => 'SATIN ALMAK';

  @override
  String get purchaseSuccess => 'Tüm bölümlerin kilidi açıldı! 🎉';

  @override
  String get pdfExportTitle => 'PDF olarak indir';

  @override
  String get pdfExportDesc => 'Hikayeyi çevrimdışı okuyun';

  @override
  String get pdfGenerating => 'PDF oluşturuluyor...';

  @override
  String get pdfGenerateError => 'PDF oluşturulamadı';

  @override
  String get voiceMappingTitle => 'Ses Haritalama';

  @override
  String get voiceMappingSave => 'Kaydetmek';

  @override
  String get voiceMappingInfo =>
      'Her karakter için farklı bir ses seçin. TTS okuması sırasında diyaloglar haritalanan sesle okunacaktır.';

  @override
  String get voiceMappingSaved => 'Ses eşlemeleri kaydedildi! 🎙️';

  @override
  String get voiceMappingNarrator => 'Anlatıcı';

  @override
  String get fanficLabel => 'Hayran Kurgu';

  @override
  String get fanficOriginalStory => 'Orijinal Hikaye';

  @override
  String get fanficBadge => 'HAYRAN KURGU';

  @override
  String get fanficCreateLabel => 'Bu bir hayran kurgu mu?';

  @override
  String get fanficSelectOriginal => 'Orijinal hikayeyi seçin';

  @override
  String get storyViews => 'Görünümler';

  @override
  String get storyLikes => 'Beğeniler';

  @override
  String get storyStatus => 'Durum';

  @override
  String get storyCompleted => 'Tamamlanmış';

  @override
  String get storyOngoing => 'devam ediyor';

  @override
  String get storyCopyright => 'Telif hakkı';

  @override
  String get storyAllRightsReserved => 'Her hakkı saklıdır';

  @override
  String get storyTargetAudience => 'Hedef Kitle';

  @override
  String get storyGeneral => 'Genel';

  @override
  String storyChapter(int num) {
    return 'Bölüm $num';
  }

  @override
  String get settingsLibrary => 'Kütüphane';

  @override
  String get editorPicksManagement => 'Editör Seçkisi Yönetimi';

  @override
  String get editorPicksAddList => 'Liste Ekle';

  @override
  String get editorPicksCreateNew => 'Yeni Oluştur';

  @override
  String get editorPicksShowOnHome => 'Anasayfada Göster';

  @override
  String get editorPicksShowOnHomeSubtitle =>
      'Bu özellik kapalıyken anasayfada seçkiler görünmez.';

  @override
  String get editorPicksNoneYet => 'Henüz editör seçkisi yok';

  @override
  String get editorPicksGetStarted =>
      '\"Liste Ekle\" veya \"Yeni Oluştur\" ile başlayın';

  @override
  String get editorPicksUntitled => 'Başlıksız';

  @override
  String get editorPicksUnknown => 'Bilinmiyor';

  @override
  String editorPicksStoryCount(int count) {
    return '$count hikaye';
  }

  @override
  String get editorPicksDeactivate => 'Pasifleştir';

  @override
  String get editorPicksActivate => 'Aktifleştir';

  @override
  String get editorPicksChangePriority => 'Öncelik Değiştir';

  @override
  String get editorPicksEdit => 'Düzenle';

  @override
  String get editorPicksDeleteLabel => 'Sil';

  @override
  String get editorPicksPriorityHint => 'Öncelik (yüksek = üstte)';

  @override
  String get editorPicksCancel => 'İPTAL';

  @override
  String get editorPicksSave => 'KAYDET';

  @override
  String get editorPicksDeleteTitle => 'Seçkiyi Sil';

  @override
  String editorPicksDeleteConfirm(String title) {
    return '\"$title\" seçkisi silinecek. Emin misiniz?';
  }

  @override
  String get editorPicksDeleteButton => 'SİL';

  @override
  String get editorPicksImportPublicLists => 'Herkese Açık Listeleri İçe Aktar';

  @override
  String get editorPicksNoPublicLists =>
      'Herkese açık okuma listesi bulunamadı';

  @override
  String get editorPicksUnnamed => 'Adsız';

  @override
  String editorPicksCreatorSubtitle(String creator, int count) {
    return '$creator • $count hikaye';
  }

  @override
  String editorPicksAddedSuccess(String title) {
    return '\"$title\" editör seçkisine eklendi!';
  }

  @override
  String get editorPicksDefaultCurator => 'Codex Editörleri';

  @override
  String get editorPicksNewPickTitle => 'Yeni Editör Seçkisi';

  @override
  String get editorPicksTitleLabel => 'Başlık';

  @override
  String get editorPicksTitleHint => 'Yağmurlu Günler İçin...';

  @override
  String get editorPicksCuratorLabel => 'Editör Adı';

  @override
  String get editorPicksCoverUrlLabel => 'Kapak URL (opsiyonel)';

  @override
  String get editorPicksTagsLabel => 'Etiketler (virgülle ayır)';

  @override
  String get editorPicksTagsHint => 'romantik, macera';

  @override
  String get editorPicksCreateButton => 'OLUŞTUR';

  @override
  String get editorPicksCreatedSuccess => 'Yeni seçki oluşturuldu!';

  @override
  String get editorPicksEditTitle => 'Seçkiyi Düzenle';

  @override
  String get editorPicksCoverUrlShort => 'Kapak URL';

  @override
  String get editorPicksTagsShortLabel => 'Etiketler (virgülle)';

  @override
  String get editorPicksUpdateButton => 'GÜNCELLE';

  @override
  String get editorPicksSectionTitle => 'Editör Seçkisi';

  @override
  String get storyDnaTitle => 'Hikaye DNA\'n';

  @override
  String get storyDnaSubtitle => 'Okuma alışkanlıkların';

  @override
  String get writerStories => 'Hikayeler';

  @override
  String get writerReads => 'Okunma';

  @override
  String get writerFollowers => 'Takipçi';

  @override
  String get searchInStories => 'Hikayelerde ara...';

  @override
  String get collaboratorsTab => 'Ortaklar';

  @override
  String get quickActions => 'Hızlı İşlemler';

  @override
  String get previewAction => 'Önizle';

  @override
  String get finishAction => 'Bitir';

  @override
  String get continueAction => 'Devam Et';

  @override
  String get mapTab => 'Harita';

  @override
  String get relationsTab => 'İlişkiler';

  @override
  String get detailedAnalysis => 'Detaylı Analiz';

  @override
  String get analyticsSubtitle =>
      'Hikaye performansınızı ve okuyucu kitlenizi keşfedin.';

  @override
  String get editMetadata => 'Metadata Düzenle';

  @override
  String get markAsCompleted => 'Tamamlandı Yap';

  @override
  String get markAsOngoing => 'Devam Ediyor Yap';

  @override
  String get dangerZone => 'Tehlikeli Bölge';

  @override
  String get deleteStoryPermanently => 'Hikayeyi Kalıcı Olarak Sil';

  @override
  String get globalRanking => 'GLOBAL SIRALAMA';

  @override
  String get newAudioChapterTitle => 'Yeni Sesli Bölüm';

  @override
  String get untitledStory => 'Başlıksız';

  @override
  String get anAuthor => 'Bir Yazar';

  @override
  String get tapToContinue => 'Devam etmek için dokunun';

  @override
  String get deleteDraft => 'Taslağı Sil';

  @override
  String get deleteDraftConfirm =>
      'Bu taslağı tamamen silmek istediğinize emin misiniz?';

  @override
  String get deleteAction => 'Sil';

  @override
  String get analysisTab => 'Analiz';

  @override
  String get notEnoughChaptersForAnalysis =>
      'Analiz için henüz yeterli bölüm yok.';

  @override
  String get engagementScore => 'Etkileşim Skoru';

  @override
  String get readingConsistency => 'Okuma Kararlılığı';

  @override
  String get chapterTransitionRate => 'Bölümler Arası Geçiş Oranı (%)';

  @override
  String chapterPrefixShort(int number) {
    return 'B$number';
  }

  @override
  String get manageSubscription => 'Abonelik Yönetimi';

  @override
  String get mySubscribers => 'Abonelerim';

  @override
  String get mySubscribersDesc => 'Abonelerinizi görüntüleyin';

  @override
  String get appearance => 'Görünüm';

  @override
  String get mySubscriptionsTitle => 'Aboneliklerim';

  @override
  String get webVersionBeta => 'WEB SÜRÜMÜ (BETA)';

  @override
  String get webServer => 'Web Sunucusu';

  @override
  String webServerRunning(String url) {
    return 'Çalışıyor: $url';
  }

  @override
  String get webServerDesc => 'Masaüstü tarayıcınızdan hikayelerinizi yazın';

  @override
  String get addressCopied => 'Adres panoya kopyalandı!';

  @override
  String get webVersionTitle => 'Codex Web Sürümü';

  @override
  String get betaLabel => 'BETA';

  @override
  String get webVersionDesc =>
      'Codex\'in web sürümü şu anda beta aşamasındadır ve aktif olarak geliştirilmektedir. Bu özellik, uygulamayı indirip kullanan yazarlara özel olarak sunulmaktadır.';

  @override
  String get whyWebVersion => 'Neden Web Sürümü?';

  @override
  String get webFeature1 =>
      'Büyük ekranda rahatça yazın — masaüstü bilgisayarınızın geniş ekranı ve tam klavyesi ile hikayelerinizi çok daha verimli bir şekilde kaleme alın.';

  @override
  String get webFeature2 =>
      'Tüm değişiklikler anlık olarak senkronize edilir — telefonunuzda veya web\'de yazdığınız her şey anında diğer platformda görünür.';

  @override
  String get webFeature3 =>
      'Profesyonel yazım deneyimi — daha geniş bir editör alanı, gelişmiş araç çubuğu ve masaüstüne özel tasarlanmış arayüz ile yazarlık deneyiminizi bir üst seviyeye taşıyın.';

  @override
  String get connectionInfo => 'Bağlantı Bilgisi';

  @override
  String get connectionDesc =>
      'Bilgisayarınızın tarayıcısında yukarıdaki adresi açın. Telefonunuz ve bilgisayarınız aynı Wi-Fi ağında olmalıdır.';

  @override
  String get betaWarning =>
      'Beta aşamasında bazı özellikler sınırlı olabilir veya beklenmedik hatalar oluşabilir. 13 farklı dili desteklemektedir ama çeviri eksikleri olabilir. Geri bildirimleriniz bizim için çok değerlidir.';

  @override
  String get okButton => 'TAMAM';

  @override
  String get themeTitle => 'Tema';

  @override
  String get themeLight => 'Açık';

  @override
  String get themeDark => 'Koyu';

  @override
  String get themeSystem => 'Sistem';

  @override
  String get chooseTheme => 'Tema seç';

  @override
  String get followDeviceSetting => 'Cihaz ayarını takip et';

  @override
  String get brightTheme => 'Aydınlık tema';

  @override
  String get darkThemeDesc => 'Karanlık tema';

  @override
  String get wrappedTotalReadTime => 'Toplam Okuma Süren';

  @override
  String get wrappedReadHoursDesc => 'saat boyunca hikayelere daldın';

  @override
  String get wrappedWordMarathon => 'Kelime Maratonu';

  @override
  String get wrappedAuthorSoul => 'Yazar Ruhu';

  @override
  String get wrappedWordsWrittenDesc => 'kelime yazdın';

  @override
  String wrappedTopPercentile(int percentile) {
    return 'Üst %$percentile';
  }

  @override
  String get wrappedAmongReaders => 'Codex okuyucuları arasında';

  @override
  String wrappedStreakDays(int days) {
    return '$days gün';
  }

  @override
  String get wrappedStreakDesc => 'üst üste yazdın — harika!';

  @override
  String get wrappedKeepExploring => 'Keşfetmeye devam!';

  @override
  String get challengeYearlyBooksDesc => 'Bu yıl kaç hikâye okuyacaksın?';

  @override
  String get challengeMonthlyGenres => 'Tür Kaşifi';

  @override
  String get challengeMonthlyGenresDesc =>
      'Bu ay farklı türlerde hikâyeler oku';

  @override
  String get challengeNewAuthorsDesc => 'Bu yıl yeni yazarlar keşfet';

  @override
  String get challengeReadingHours => 'Okuma Maratonu';

  @override
  String get challengeReadingHoursDesc => 'Bu yıl kaç saat okuyacaksın?';

  @override
  String get challengeChaptersRead => 'Bölüm Avcısı';

  @override
  String get challengeChaptersReadDesc => 'Bu yıl kaç bölüm bitireceksin?';

  @override
  String get challengeTypeTitle1 => 'Yıllık Okuma Hedefi';

  @override
  String get challengeTypeTitle2 => 'Tür Kaşifi';

  @override
  String get challengeTypeTitle3 => 'Yeni Yazar Keşfi';

  @override
  String get challengeTypeTitle4 => 'Okuma Maratonu';

  @override
  String get challengeTypeTitle5 => 'Bölüm Avcısı';

  @override
  String get challengeTypeDesc1 => 'hikâye oku';

  @override
  String get challengeTypeDesc2 => 'farklı tür keşfet';

  @override
  String get challengeTypeDesc3 => 'yeni yazar keşfet';

  @override
  String get challengeTypeDesc4 => 'saat oku';

  @override
  String get challengeTypeDesc5 => 'bölüm bitir';

  @override
  String get bookClubNotStarted => 'Henüz başlamadı';

  @override
  String get bookClubDefaultName => 'Kitap Kulübü';

  @override
  String get bookClubWeek1 => 'Hafta 1';

  @override
  String get challengeDefault => 'Challenge';

  @override
  String get challengeDefaultDesc => '';

  @override
  String get typing => 'Yazıyor...';

  @override
  String get startChatConversation =>
      'Sohbeti başlatmak için ilk mesajı gönderin.';

  @override
  String get chatBubblePost => 'Gönderi';

  @override
  String get chatBubblePostNotFound => 'Gönderi bulunamadı';

  @override
  String get chatBubbleAnonymous => 'Anonim';

  @override
  String get chatBubbleStory => 'Hikaye';

  @override
  String get chatBubbleRead => 'Oku';

  @override
  String get errorLoadingContent => 'İçerik yüklenirken hata oluştu.';

  @override
  String get newLikeTitle => 'Yeni Beğeni!';

  @override
  String chapterWithNumber(int number) {
    return '$number. Bölüm';
  }

  @override
  String get nextChapter => 'SONRAKİ BÖLÜM';

  @override
  String get prevChapter => 'ÖNCEKİ BÖLÜM';

  @override
  String get shareSelectedText => 'Seçili metni paylaş';

  @override
  String get selectTextFirst => 'Önce bir metin seçin';

  @override
  String get shareAsDiscussionDescription =>
      'Tartışmalarda gönderi olarak paylaş';

  @override
  String get shareStoryToFriendDescription => 'Hikayeyi mesaj olarak gönder';

  @override
  String get selectTextToShare => 'Paylaşmak için bir metin seçin';

  @override
  String get autoArrange => 'Otomatik Düzenle';

  @override
  String get factionPowerInfluence => 'Güç ve Etki Değerleri';

  @override
  String get factionPower => 'Güç';

  @override
  String get factionInfluence => 'Nüfuz';

  @override
  String get factionLeader => 'Hanedan Lideri';

  @override
  String get factionLeaderRole => 'Lider';

  @override
  String get factionNoLeaderSelected => 'Lider Seçilmedi';

  @override
  String get factionNoLeader => 'Lider Yok';

  @override
  String get factionNoMembers => 'Bu gruba üye henüz bir karakter bulunmuyor.';

  @override
  String factionPowerPercent(String value) {
    return 'Hanedan Gücü: $value%';
  }

  @override
  String factionInfluencePercent(String value) {
    return 'Nüfuz / Etki: $value%';
  }

  @override
  String factionLeaderName(String name) {
    return 'Lider: $name';
  }

  @override
  String get factionPowerLabel => 'Güç';

  @override
  String get factionInfluenceLabel => 'Etki';

  @override
  String get timelineDateLabel => 'Tarih / Zaman';

  @override
  String get mapLoadError => 'Harita yüklenemedi (CORS / Ağ)';

  @override
  String get mapCartographyPanel => 'KARTOGRAFİ PANELİ';

  @override
  String get mapAllLocations => 'Tüm Lokasyonlar';

  @override
  String get mapNoLocationsFound => 'Lokasyon bulunamadı.';

  @override
  String get mapPinLocationType => 'Lokasyon Türü';

  @override
  String get mapPinDefault => 'Standart Nokta';

  @override
  String get mapPinCastle => 'Kale / Hisar';

  @override
  String get mapPinCity => 'Şehir / Yerleşke';

  @override
  String get mapPinForest => 'Orman / Bölge';

  @override
  String get mapPinDungeon => 'Zindan / Mahzen';

  @override
  String get mapPinTemple => 'Tapınak / Kutsal Alan';

  @override
  String get relationTreeView => 'Soy Ağacı';

  @override
  String get relationNetworkView => 'İlişki Ağı';

  @override
  String generationLevel(int level) {
    return 'Nesil $level';
  }

  @override
  String get spouse => 'Eş';

  @override
  String get siblings => 'Kardeşler';

  @override
  String get descendants => 'Soyundan Gelenler';

  @override
  String get ancestors => 'Atalar';

  @override
  String get familyTreeTab => 'Soy Ağacı';

  @override
  String get moreFamilyTrees => 'Daha Fazlası';

  @override
  String get createFamilyTree => 'Soy Ağacı Oluştur';

  @override
  String get familyTreeName => 'Aile Adı';

  @override
  String get familyTreeNameHint => 'Ör: Crawley Ailesi';

  @override
  String get addFamilyMember => 'Üye Ekle';

  @override
  String get editFamilyMember => 'Üyeyi Düzenle';

  @override
  String get memberName => 'İsim';

  @override
  String get memberNameHint => 'Kişinin adını yazın';

  @override
  String get relatedTo => 'Kimin Yakını';

  @override
  String get relationLabelTitle => 'Ne Oluyor?';

  @override
  String get relationLabelHint => 'Ör: Oğlu, Kızı, Eşi, Torunu...';

  @override
  String get familyFounder => 'Soy Ağacının Atası';

  @override
  String get noFamilyTreesYet => 'Henüz soy ağacı oluşturulmamış.';

  @override
  String get noMembersYet =>
      'Bu ağaçta henüz üye yok.\nİlk atayı ekleyerek başlayın.';

  @override
  String get deleteFamilyTree => 'Soy Ağacını Sil';

  @override
  String get deleteMember => 'Üyeyi Sil';

  @override
  String get familyTreeDeleteConfirm =>
      'Bu soy ağacını ve tüm üyelerini silmek istediğinize emin misiniz?';

  @override
  String get memberDeleteConfirm =>
      'Bu üyeyi silmek istediğinize emin misiniz?';

  @override
  String get familyTreeCreated => 'Soy ağacı oluşturuldu.';

  @override
  String get selectNone => 'Yok (Kök Ata)';

  @override
  String get founderLabel => 'Kurucu Ata';

  @override
  String get swipeUpDiscover => 'Keşfetmek için yukarı kaydır';

  @override
  String get postSaved => 'Gönderi kaydedildi!';

  @override
  String get postUnsaved => 'Kayıt kaldırıldı.';

  @override
  String dailySwipesRemaining(int count) {
    return 'Günlük Kalan Hak: $count';
  }

  @override
  String get matchEveryone => 'Herkes';

  @override
  String sharedInterestWithEmoji(String genre, String emoji) {
    return 'Ortak İlgi: $genre $emoji';
  }

  @override
  String get sharedFictionTaste => 'Ortak Kurgu Zevki ✍️';

  @override
  String get authorCompatibility => 'Yazarlık Uyumu ✨';

  @override
  String get itsAMatch => 'EŞLEŞTİNİZ! 🎉';

  @override
  String get icebreakerPrompt =>
      'Buz Kırıcı: Ona şu soruyu sorabilirsiniz:\n\"Yazarken seni en çok ne ilhamlandırır?\" ✍️';

  @override
  String get addBook => 'Kitap Ekle';

  @override
  String get matchProfilePreviewReason => 'Profil Önizleme ✨';

  @override
  String get profileDefaultName => 'İsim';

  @override
  String get genrePsychology => 'Psikoloji';

  @override
  String get genrePersonalGrowth => 'Kişisel Gelişim';

  @override
  String get focusModeTitle => 'Odaklanma Modu (Pomodoro)';

  @override
  String get focusModeTooltip => 'Odaklanma Modu (Pomodoro)';

  @override
  String get focusModeDescription =>
      'Okuma süresini belirleyin ve odaklanın. Süre bittiğinde 25 XP kazanacaksınız.';

  @override
  String get focusModeComplete =>
      'Odaklanma modunu başarıyla tamamladınız! 25 XP kazandınız.';

  @override
  String get focusModeCongrats => 'Tebrikler!';

  @override
  String get focusModeClose => 'Kapat';

  @override
  String get focusModePause => 'Duraklat';

  @override
  String get focusModeResume => 'Devam';

  @override
  String get focusModeStop => 'Bitir';

  @override
  String get focusModeTestLabel => '10 Sn (Test Modu)';

  @override
  String focusModeMinutes(int minutes) {
    return '$minutes Dk';
  }

  @override
  String get messagesTab => 'Mesajlar';

  @override
  String get newDiscussion => 'YENİ TARTIŞMA';

  @override
  String get filters => 'FİLTRELER';

  @override
  String get allPosts => 'Tüm Gönderiler';

  @override
  String get popularTopics => 'Popüler Konular';

  @override
  String get myPosts => 'Gönderilerim';

  @override
  String get communityFeed => 'Topluluk Akışı';

  @override
  String get searchDiscussionsHint => 'Konularda ara...';

  @override
  String get popupAnnouncements => 'Açılış Pop-up Bildirimleri';

  @override
  String get popupAnnouncementsDesc =>
      'Kullanıcıların uygulama ve web açılışında göreceği özel duyuru pencerelerini yönetin.';

  @override
  String get newPopupAnnouncement => 'Yeni Pop-up Duyuru';

  @override
  String get editPopupAnnouncement => 'Duyuruyu Düzenle';

  @override
  String get popupTitle => 'Duyuru Başlığı';

  @override
  String get popupMessage => 'Duyuru Metni';

  @override
  String get popupImageUrl => 'Görsel Afiş URL\'si (Opsiyonel)';

  @override
  String get popupButtonText => 'Buton Metni';

  @override
  String get popupActionUrl => 'Yönlendirme Linki (URL - Opsiyonel)';

  @override
  String get popupActiveDays => 'Yayın Süresi';

  @override
  String get popupPlatform => 'Platform';

  @override
  String get popupAllPlatforms => 'Tüm Platformlar';

  @override
  String get popupOnlyMobile => 'Yalnızca Mobil';

  @override
  String get popupOnlyWeb => 'Yalnızca Web';

  @override
  String get popupPublishNow => 'Hemen Yayına Al';

  @override
  String get popupAutoTranslateAll => 'Tüm Dillere Çevir';

  @override
  String get popupAutoTranslateSuccess =>
      '✨ 13 farklı dile başarıyla otomatik çevrildi! Sekmelere tıklayarak kontrol edebilirsiniz.';

  @override
  String get popupPreview => 'Önizleme';

  @override
  String get popupPreviewMode => 'Önizleme Modu (Admin Testi)';

  @override
  String get popupStatistics => 'İstatistikler';

  @override
  String get popupViews => 'Görüntülenme';

  @override
  String get popupClicks => 'Tıklama';

  @override
  String get popupCtr => 'Tıklama Oranı (CTR)';

  @override
  String get popupRemainingDays => 'Kalan Süre';

  @override
  String get popupUnlimited => 'Süresiz / Limitsiz';

  @override
  String get popupResetStats => 'İstatistikleri Sıfırla';

  @override
  String get popupDeleteConfirm =>
      'Bu duyuruyu silmek istediğinizden emin misiniz?';

  @override
  String get popupResetStatsConfirm =>
      'İstatistik sayaçlarını sıfırlamak istediğinize emin misiniz?';

  @override
  String get popupNoAnnouncements => 'Henüz hiç pop-up duyuru eklenmemiş.';

  @override
  String get popupInspectNow => 'Hemen İncele';

  @override
  String get subscriptionMobileOnlyNotice =>
      'Yazara abone olmak ve özel içeriklere erişmek için lütfen Codex mobil uygulamasını kullanın.';

  @override
  String get subscriptionRequiredNotice =>
      'Abonelik başvurusu onaylanmamış veya aktif değil.';

  @override
  String get directMessages => 'Direkt Mesajlar';

  @override
  String get selectChatToStart =>
      'Sohbete başlamak için soldaki listeden bir konuşma seçin.';

  @override
  String get searchChats => 'Sohbetlerde veya kişilerde ara...';

  @override
  String get typeYourMessage => 'Bir mesaj yazın...';

  @override
  String get onlineNow => 'Çevrimiçi';

  @override
  String get adminPortal => 'Codex Yönetici Portalı';

  @override
  String get adminPortalSubtitle =>
      'Tüm sistem, içerik ve kullanıcı yönetim merkezi';

  @override
  String get creativeCommons => '';

  @override
  String get hikayeyiSil => 'Hikayeyi Sil';

  @override
  String get kullanicilarinCihazDilineGore =>
      'Kullanıcıların cihaz diline göre emojili çiçekli bildirimler yollar.';

  @override
  String get profilBasariylaTamamlandi => 'Profil başarıyla tamamlandı!';

  @override
  String get yetkisizErisim => '⛔ YETKİSİZ ERİŞİM';

  @override
  String get yeniHikayeBaslat => 'Yeni Hikaye Başlat';

  @override
  String get profilinizinUstKismindaGorunecek =>
      'Profilinizin üst kısmında görünecek geniş görsel. Önerilen: 1500x500px';

  @override
  String get countKullaniciyaBildirimGonderildi =>
      '✅ count kullanıcıya bildirim gönderildi!';

  @override
  String get buHikayeYetiskinIcerik => 'Bu hikaye yetişkin içerik barındırır.';

  @override
  String get gider => 'GİDER';

  @override
  String get dugumKaydedildi => 'Düğüm kaydedildi.';

  @override
  String get str1Bolum => '1 bölüm';

  @override
  String get yeniBolumYaz => 'Yeni Bölüm Yaz';

  @override
  String get hikayeYayinlansinMi => 'Hikaye Yayınlansın mı?';

  @override
  String get kanalBulunamadi => 'Kanal bulunamadı.';

  @override
  String get str7Gun1Hafta => '7 Gün (1 Hafta)';

  @override
  String get hataNexterror => 'Hata: next.error';

  @override
  String get paraKazanmaSatinAlma =>
      'Para kazanma, satın alma ve sorumluluklar';

  @override
  String get istatistiklerSifirlandi => 'İstatistikler sıfırlandı.';

  @override
  String get henuzYorumYoknilkYorumu =>
      'Henüz yorum yok.\\nİlk yorumu siz yapın!';

  @override
  String get ellerSerbestAkilliKaydirma => 'Eller Serbest Akıllı Kaydırma';

  @override
  String get bolumBasligiYazin => 'Bölüm Başlığı Yazın...';

  @override
  String get hikayeyiSil1 => 'HİKAYEYİ SİL';

  @override
  String get bosBolumEkle => 'Boş Bölüm Ekle';

  @override
  String get kendiHikayenizeHediyeGonderemezsiniz =>
      'Kendi hikayenize hediye gönderemezsiniz!';

  @override
  String get ortalamaOkumaSuresi => 'ORTALAMA OKUMA SÜRESİ';

  @override
  String get kapakFotografiGuncellendi => 'Kapak fotoğrafı güncellendi!';

  @override
  String get buHikayeIcinHediye =>
      'Bu hikaye için hediye gönderme özelliği aktif değil.';

  @override
  String get henuzTartismaBulunmuyor => 'Henüz tartışma bulunmuyor.';

  @override
  String get girisYapmalisiniz => 'Giriş yapmalısınız.';

  @override
  String get sihirbazMaceraniziHazirladi => 'Sihirbaz maceranızı hazırladı!';

  @override
  String get magazaUrunIdSku => 'Mağaza Ürün ID (SKU)';

  @override
  String get tumKullanicilaraBildirimGonder =>
      'TÜM KULLANICILARA BİLDİRİM GÖNDER';

  @override
  String get bolumleriYonet => 'Bölümleri Yönet';

  @override
  String get girisYapmanizGerekiyor => 'Giriş yapmanız gerekiyor';

  @override
  String get dugumEkledikcenyolHaritasiOtomatik =>
      'Düğüm ekledikçe\\nyol haritası otomatik oluşacak.';

  @override
  String get islemYapiliyor => 'İşlem Yapılıyor...';

  @override
  String get ulkeDagilimi => '🌍 ÜLKE DAĞILIMI';

  @override
  String get tarihformatdatedata => 'TARİH: _formatDate(data[';

  @override
  String get metinKopyalandi => 'Metin kopyalandı';

  @override
  String get secenekI1Orn => 'Seçenek i + 1 (Örn: Sola git)';

  @override
  String get profilFotografi => 'Profil Fotoğrafı';

  @override
  String get sonGuncellenen => 'Son Güncellenen';

  @override
  String get sesDosyasiBasariylaYuklendi => 'Ses dosyası başarıyla yüklendi.';

  @override
  String get buyut => 'Büyüt';

  @override
  String get hikayeBasariylaSilindi => 'Hikaye başarıyla silindi.';

  @override
  String get henuzKullaniciDilVerisi =>
      'Henüz kullanıcı dil verisi bulunmuyor.';

  @override
  String get codexYoneticiKonsolu => 'Codex Yönetici Konsolu';

  @override
  String get str30Gun1Ay => '30 Gün (1 Ay)';

  @override
  String get sesEsleme => 'Ses Eşleme';

  @override
  String get pleaseSelectAChannel =>
      'Please select a channel image (Kanal resmi seçiniz)';

  @override
  String get coinMiktari => 'COIN MİKTARI';

  @override
  String get siralamayiGuncelle => 'Sıralamayı Güncelle';

  @override
  String get str2026CodexTumHaklari => '© 2026 Codex. Tüm hakları saklıdır.';

  @override
  String get oyunuzBasariylaKaydedildiHikayenin =>
      'Oyunuz başarıyla kaydedildi! Hikayenin kaderi belirleniyor.';

  @override
  String get gelir => 'GELİR';

  @override
  String get birMesajYazinGondermek =>
      'Bir mesaj yazın... (Göndermek için Enter, yeni satır için Shift+Enter)';

  @override
  String get hesapGuvenligiVeKullanici =>
      'Hesap güvenliği ve kullanıcı tercihlerinizi yönetin.';

  @override
  String get profilFotografiGuncellendi => 'Profil fotoğrafı güncellendi!';

  @override
  String get profiliGor => 'Profili Gör';

  @override
  String get gelismisOzellikler => 'GELİŞMİŞ ÖZELLİKLER';

  @override
  String get sekmeBulunamadi => 'Sekme bulunamadı';

  @override
  String get appleGirisHatasiE => 'Apple Giriş Hatası: e';

  @override
  String get profiliGoruntule => 'Profili Görüntüle';

  @override
  String get detayIcinTikla => 'Detay için tıkla';

  @override
  String get yapayZekaOzellikleriniTum =>
      'Yapay zeka özelliklerini tüm kullanıcılar için aç/kapat.';

  @override
  String get str1BuradanBasla => '1. BURADAN BAŞLA';

  @override
  String get hesabinizdanCikisYapmakIstediginize =>
      'Hesabınızdan çıkış yapmak istediğinize emin misiniz?';

  @override
  String get ornekAlintiEkle => '🎲 Örnek Alıntı Ekle';

  @override
  String get str3Gun => '3 Gün';

  @override
  String get hikayeDallanmaHaritasi => 'Hikaye Dallanma Haritası';

  @override
  String get enCokOkunan10 => 'En Çok Okunan 10 Hikaye';

  @override
  String get yazarVeyaKullaniciAra => 'Yazar veya kullanıcı ara...';

  @override
  String get buyuMaceraOkulVe => 'Büyü, macera, okul ve sürükleyici evrenler';

  @override
  String get ornCodex32Buyuk => 'Örn: Codex 3.2 Büyük Güncelleme!';

  @override
  String get yeniBolumOlusturVe => 'Yeni Bölüm Oluştur ve Bağla';

  @override
  String get otomatikTaslakOlusturur => 'Otomatik taslak oluşturur';

  @override
  String get yorumunuzuYazin => 'Yorumunuzu yazın...';

  @override
  String get lutfenBirHikayeSecin => 'Lütfen bir hikaye seçin.';

  @override
  String get ucretliHikayeOlarakYayinlayin =>
      'Ücretli hikaye olarak yayınlayın';

  @override
  String get degistir => 'Değiştir';

  @override
  String get languagesselectedlanguageDilindekiCountKullaniciya =>
      '✅ languages[selectedLanguage] dilindeki count kullanıcıya bildirim gönderildi!';

  @override
  String get oynatilacakDosyaBulunamadi => 'Oynatılacak dosya bulunamadı';

  @override
  String get yoneticiPaneliniAc => 'Yönetici Panelini Aç';

  @override
  String get siralama => 'Sıralama';

  @override
  String get henuzMesajinizYok => 'Henüz mesajınız yok';

  @override
  String get str10801620Onerilir => '1080 × 1620 önerilir';

  @override
  String get okumaHizi => 'Okuma Hızı';

  @override
  String get lutfenEnAzBir =>
      'Lütfen en az bir dilde başlık ve duyuru metnini doldurun.';

  @override
  String get yonlendirmeLinkiUrlTum =>
      'Yönlendirme Linki (URL - Tüm Diller İçin Ortak)';

  @override
  String get str14Gun2Hafta => '14 Gün (2 Hafta)';

  @override
  String get str10Bolum => '10 bölüm';

  @override
  String get henuzCinsiyetVerisiBulunmuyor =>
      'Henüz cinsiyet verisi bulunmuyor.';

  @override
  String get platformKurallariKullanimKosullari =>
      'Platform kuralları, kullanım koşulları ve gizlilik politikaları.';

  @override
  String get hikayelerinizdeVeYorumlarinizdaGorunecek =>
      'Hikayelerinizde ve yorumlarınızda görünecek dairesel avatar.';

  @override
  String get sehirDagilimi => '🏙️ ŞEHİR DAĞILIMI';

  @override
  String get tumKullanicilaraBildirimGonderir =>
      'Tüm kullanıcılara bildirim gönderir.';

  @override
  String get tumHayaletVerileriSiler =>
      'Tüm hayalet verileri siler ve sayaçları gerçek verilere göre eşitler.';

  @override
  String get altin => 'Altın';

  @override
  String get enCokBegenilen => 'En Çok Beğenilen';

  @override
  String get magazaUrunId => 'MAĞAZA ÜRÜN ID';

  @override
  String get enFazla2Secenek => 'En fazla 2 seçenek';

  @override
  String get kisaBirAltNot => 'Kısa bir alt not veya bağlam ekleyebilirsiniz.';

  @override
  String get kapakResmiSec => 'Kapak Resmi Seç';

  @override
  String get kullanicilaraGosterilecekDuyuruMetni =>
      'Kullanıcılara gösterilecek duyuru metni...';

  @override
  String get buBolumuSilmekIstediginize =>
      'Bu bölümü silmek istediğinize emin misiniz? Bu işlem geri alınamaz.';

  @override
  String get nasilYapilir => 'Nasıl Yapılır?';

  @override
  String get dileOzelBildirim => 'DİLE ÖZEL BİLDİRİM';

  @override
  String get fotografYuklenemediE => 'Fotoğraf yüklenemedi: e';

  @override
  String get yeniBolumOlusturulduVe =>
      'Yeni bölüm oluşturuldu ve bağlandı: placeholderTitle';

  @override
  String get kanalaHenuzMesajGonderilmemis =>
      'Kanala henüz mesaj gönderilmemiş.';

  @override
  String get ozelBirArkaPlan =>
      'Özel bir arka plan fotoğrafı yükleyin veya renk degradelerini özelleştirin.';

  @override
  String get yeniDuyuru => 'YENİ DUYURU';

  @override
  String get str90Gun3Ay => '90 Gün (3 Ay)';

  @override
  String get duyuruSilindi => 'Duyuru silindi.';

  @override
  String get hataSnapshoterror => 'Hata: snapshot.error';

  @override
  String get yorumGonderilemedi => 'Yorum gönderilemedi.';

  @override
  String get duyuruyuSil => 'Duyuruyu Sil';

  @override
  String get buHikayeyeIlkYorumu => 'Bu hikayeye ilk yorumu sen yap!';

  @override
  String get ilkBolumuYaz => 'İlk Bölümü Yaz';

  @override
  String get gelismisDuzenleyici => 'Gelişmiş Düzenleyici';

  @override
  String get bildirimIcerigi => 'Bildirim İçeriği';

  @override
  String get bolumBasligi => 'Bölüm Başlığı...';

  @override
  String get buHikayeninTelifHaklari =>
      'Bu hikayenin telif hakları bana aittir.';

  @override
  String get coinMiktari1 => 'Coin Miktarı';

  @override
  String get sesEslemeleriKaydedildi => 'Ses eşlemeleri kaydedildi! ';

  @override
  String get str3YazarNotuAciklama => '3. Yazar Notu / Açıklama (İsteğe Bağlı)';

  @override
  String get kirpBaslangic => 'Kırp Başlangıç';

  @override
  String get eserlerinizdenKazancEldeEdin =>
      'Eserlerinizden kazanç elde edin, yazar statünüzü yükseltin ve etkinliklere katılın.';

  @override
  String get enCokOkunan => 'En Çok Okunan';

  @override
  String get cokDilliPopupDuyuru =>
      '✅ Çok dilli pop-up duyuru başarıyla yayınlandı!';

  @override
  String get sesliOkumaTts => 'Sesli Okuma (TTS)';

  @override
  String get fiyatCurrencysym => 'FİYAT (currencySym)';

  @override
  String get onizleTest => 'Önizle (Test)';

  @override
  String get ceviriHatasiE => 'Çeviri hatası: e';

  @override
  String get hataE => 'Hata: e';

  @override
  String get sesDosyasiSecilirkenHata =>
      'Ses dosyası seçilirken hata oluştu: e';

  @override
  String get konumAlinamadiE => 'Konum alınamadı: e';

  @override
  String get kayitSirasiVerileriniOnarir => 'Kayıt sırası verilerini onarır.';

  @override
  String get tumKullanicilaraBasariylaIletildi =>
      '✅ Tüm kullanıcılara başarıyla iletildi.';

  @override
  String get anaSayfayaDon => 'Ana Sayfaya Dön';

  @override
  String get yeniSohbetBaslat => 'Yeni Sohbet Başlat';

  @override
  String get satis => 'SATIŞ';

  @override
  String get vazgec => 'Vazgeç';

  @override
  String get okuyucularinDikkatiniCekecekVurucu =>
      'Okuyucuların dikkatini çekecek vurucu bir cümle veya alıntı yazın.';

  @override
  String get reklamsizDeneyimOzelBolumler =>
      'Reklamsız deneyim, özel bölümler ve çok daha fazlası için yükseltin.';

  @override
  String get koleksiyonAdi => 'Koleksiyon adı...';

  @override
  String get yeniYorum => 'Yeni Yorum';

  @override
  String get hikayenizOkuyucularaGorunurHale =>
      'Hikayeniz okuyuculara görünür hale gelecek. Devam etmek istiyor musunuz?';

  @override
  String get kucult => 'Küçült';

  @override
  String get sistemOnarildiResult => '✅ Sistem Onarıldı: result[';

  @override
  String get topluSistemMesaji => 'Toplu Sistem Mesajı';

  @override
  String get str365Gun1Yil => '365 Gün (1 Yıl)';

  @override
  String get burasiHenuzBaglanmadi => 'Burası Henüz Bağlanmadı!';

  @override
  String get dileOzelTopluBildirim => 'Dile Özel Toplu Bildirim';

  @override
  String get mesajIcerigi => 'Mesaj İçeriği';

  @override
  String get ustaSeslendirmenlerdenDinleyebileceginizBolumler =>
      'Usta seslendirmenlerden dinleyebileceğiniz bölümler';

  @override
  String get ayarlarYakindaEklenecek => 'Ayarlar yakında eklenecek';

  @override
  String get simdiYukselt => 'ŞİMDİ YÜKSELT';

  @override
  String get yorumBegenisi => 'Yorum Beğenisi';

  @override
  String get oynatmaHatasiE => 'Oynatma hatası: e';

  @override
  String get gorselAfisUrlIstege => 'Görsel / Afiş URL (İsteğe Bağlı - Ortak)';

  @override
  String get hemenBaslayalim => 'Hemen Başlayalım!';

  @override
  String get gecersizGorselUrl => '⚠️ Geçersiz Görsel URL';

  @override
  String get ileri => 'İleri';

  @override
  String get gumus => 'Gümüş';

  @override
  String get yazarlar => 'Yazarlar';

  @override
  String get siteyeDon => 'Siteye Dön';

  @override
  String get destekYaniti => 'Destek Yanıtı';

  @override
  String get kesifAkisindaAlintiPaylasin => 'Keşif akışında alıntı paylaşın';

  @override
  String get str1HikayeBaglantisiIstege =>
      '1. Hikaye Bağlantısı (İsteğe Bağlı)';

  @override
  String get usernameStreakGunSeri =>
      '@username • 🔥 streak gün seri • ⭐ xp XP';

  @override
  String get aylikOtomatikYenilenir => 'Aylık otomatik yenilenir';

  @override
  String get ornIncele => 'Örn: İncele';

  @override
  String get yetiskinIcerik18 => 'Yetişkin İçerik (+18)';

  @override
  String get yorumunuzGonderildi => 'Yorumunuz gönderildi!';

  @override
  String get baskaBirHikayedenIlham => 'Başka bir hikayeden ilham alındı';

  @override
  String get baslikVeIcerikBos => 'Başlık ve içerik boş olamaz!';

  @override
  String get lutfenOnceBirDilde =>
      'Lütfen önce bir dilde başlık ve mesaj yazın, ardından otomatik çeviri yapın.';

  @override
  String get herkeseGonder => 'HERKESE GÖNDER';

  @override
  String get kapakFotografi => 'Kapak Fotoğrafı';

  @override
  String get cikar => 'ÇIKAR';

  @override
  String get henuzYasVerisiBulunmuyor => 'Henüz yaş verisi bulunmuyor.';

  @override
  String get baslikKlanguagenamesselectedlangtabSelectedlangtabtouppercase =>
      'Başlık (kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';

  @override
  String get lutfenBirAlintiVeya =>
      'Lütfen bir alıntı veya teaser metni girin.';

  @override
  String get mesajiniz => 'Mesajınız...';

  @override
  String get hataOlustuE => 'Hata oluştu: e';

  @override
  String get bildirimlerGonderiliyor => '🚀 Bildirimler gönderiliyor...';

  @override
  String get yalnizcaCodex => 'Yalnızca Codex';

  @override
  String get toplulugunEnCokOkudugu =>
      'Topluluğun en çok okuduğu ve konuştuğu hikayeler';

  @override
  String get ortakliktanCikar => 'Ortaklıktan Çıkar';

  @override
  String get bolumKaydedildi => 'Bölüm kaydedildi';

  @override
  String get sistemYonetimiModerasyonFinans =>
      'Sistem yönetimi, moderasyon, finans ve vitrin araçlarına erişin.';

  @override
  String get alintilandi => 'Alıntılandı';

  @override
  String get dahaFazlaGor => 'Daha Fazla Gör';

  @override
  String get sihirbazlaBaslaGiris2 => 'Sihirbazla Başla (Giriş + 2 Son)';

  @override
  String get str1Gun => '1 Gün';

  @override
  String get gorselGonder => 'Görsel Gönder';

  @override
  String get bekleyenAbonelikBasvurusuYok => 'BEKLEYEN ABONELİK BAŞVURUSU YOK.';

  @override
  String get sesliHikayelerAnlatilar => '🎙️ Sesli Hikayeler & Anlatılar';

  @override
  String get bolumSilindi => 'Bölüm silindi';

  @override
  String get ornHarikaHaber => 'Örn: Harika Haber! 🌸';

  @override
  String get hikayeniziDetaylandirinVeDunyayla =>
      'Hikayenizi detaylandırın ve dünyayla paylaşın';

  @override
  String get hikayeleriniKesfetYazVe => 'Hikayelerini keşfet, yaz ve paylaş.';

  @override
  String get hikayeyiGoruntule => 'Hikayeyi Görüntüle';

  @override
  String get bildirimBasligi => 'Bildirim Başlığı';

  @override
  String get ornYeniBolumYayinlandi =>
      'Örn: Yeni bölüm yayınlandı, hemen oku! 📖✨';

  @override
  String get toplulugunYeniParlayanYazarlari =>
      'Topluluğun yeni parlayan yazarları';

  @override
  String get silinecek => 'Silinecek';

  @override
  String get buPaneleErismekIcin =>
      'Bu panele erişmek için giriş yapmalısınız.';

  @override
  String get str2AlintiTeaserMetni => '2. Alıntı & Teaser Metni';

  @override
  String get henuzAktifOkurVerisi => 'Henüz aktif okur verisi bulunmuyor.';

  @override
  String get tirnakIcineAl => '❝ Tırnak İçine Al';

  @override
  String get ornBolum4 => 'Örn: Bölüm 4';

  @override
  String get cokDilliDuyuruGuncellendi => '✅ Çok dilli duyuru güncellendi!';

  @override
  String get countKullaniciGuncellendiRepaired =>
      '✅ count kullanıcı güncellendi, repaired eksik profil onarıldı!';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyen =>
      'Yüksek puanlı, keşfedilmeyi bekleyen gizli inciler';

  @override
  String get fiyat => 'FİYAT (\\)';

  @override
  String get kirpBitisSil => 'Kırp Bitiş (Sil)';

  @override
  String get kapsamliSistemOnarimi => 'Kapsamlı Sistem Onarımı';

  @override
  String get romanVeyaOykuKurgusu => 'Roman veya öykü kurgusu oluşturun';

  @override
  String get str4GorselDegradeTasarimi => '4. Görsel & Degrade Tasarımı';

  @override
  String get henuzBolumEklenmemis => 'Henüz bölüm eklenmemiş.';

  @override
  String get lutfenBirAlintiVeya1 =>
      'Lütfen bir alıntı veya tanıtım metni yazın.';

  @override
  String get teaserPaylas => 'Teaser Paylaş';

  @override
  String get monetizationAndResponsibilities =>
      'Para kazanma, satın alma ve sorumluluklar';

  @override
  String get voiceMappingsSaved => 'Ses eşlemeleri kaydedildi!';

  @override
  String get storyLinkOptional => '1. Hikaye Bağlantısı (İsteğe Bağlı)';

  @override
  String get quoteTeaserTextTitle => '2. Alıntı & Teaser Metni';

  @override
  String get writeCatchySentenceOrQuote =>
      'Okuyucuların dikkatini çekecek vurucu bir cümle veya alıntı yazın.';

  @override
  String get authorNoteOptional => '3. Yazar Notu / Açıklama (İsteğe Bağlı)';

  @override
  String get addShortNoteOrContext =>
      'Kısa bir alt not veya bağlam ekleyebilirsiniz.';

  @override
  String get imageAndGradientDesign => '4. Görsel & Degrade Tasarımı';

  @override
  String get uploadCustomBackgroundOrGradients =>
      'Özel bir arka plan fotoğrafı yükleyin veya renk degradelerini özelleştirin.';

  @override
  String get copyrightBelongsToMe => 'Bu hikayenin telif hakları bana aittir.';

  @override
  String get matureContent18 => 'Yetişkin İçerik (+18)';

  @override
  String get storyContainsMatureContent =>
      'Bu hikaye yetişkin içerik barındırır.';

  @override
  String get exclusiveSeriesOnlyOnCodex =>
      'Yalnızca Codex\'te okuyabileceğiniz seçkin seriler';

  @override
  String get mostReadAndDiscussedStories =>
      'Topluluğun en çok okuduğu ve konuştuğu hikayeler';

  @override
  String get top10ReadStories => 'En Çok Okunan 10 Hikaye';

  @override
  String get audioStoriesAndNarrations => '🎙️ Sesli Hikayeler & Anlatılar';

  @override
  String get episodesNarratedByMasters =>
      'Usta seslendirmenlerden dinleyebileceğiniz bölümler';

  @override
  String get magicAdventureSchoolUniverses =>
      'Büyü, macera, okul ve sürükleyici evrenler';

  @override
  String get newShiningAuthorsOfCommunity =>
      'Topluluğun yeni parlayan yazarları';

  @override
  String get hiddenGemsWaitingToBeDiscovered =>
      'Yüksek puanlı, keşfedilmeyi bekleyen gizli inciler';

  @override
  String get manageAccountSecurityPreferences =>
      'Hesap güvenliği ve kullanıcı tercihlerinizi yönetin.';

  @override
  String get earnFromWorksAndJoinEvents =>
      'Eserlerinizden kazanç elde edin, yazar statünüzü yükseltin ve etkinliklere katılın.';

  @override
  String get platformRulesTermsPrivacy =>
      'Platform kuralları, kullanım koşulları ve gizlilik politikaları.';

  @override
  String get accessAdminToolsAndFinance =>
      'Sistem yönetimi, moderasyon, finans ve vitrin araçlarına erişin.';

  @override
  String get startNewStory => 'Yeni Hikaye Başlat';

  @override
  String get createNovelOrStoryPlot => 'Roman veya öykü kurgusu oluşturun';

  @override
  String get shareQuoteInExploreFeed => 'Keşif akışında alıntı paylaşın';

  @override
  String get supportReply => 'Destek Yanıtı';

  @override
  String get invalidImageUrlWarning => '⚠️ Geçersiz Görsel URL\'si';

  @override
  String get incomeHeader => 'GELİR';

  @override
  String get expenseHeader => 'GİDER';

  @override
  String get salesHeader => 'SATIŞ';

  @override
  String get bulkSystemMessage => 'Toplu Sistem Mesajı';

  @override
  String get sendsNotificationToAllUsers =>
      'Tüm kullanıcılara bildirim gönderir.';

  @override
  String get languageSpecificBulkNotification => 'Dile Özel Toplu Bildirim';

  @override
  String get sendsDecoratedNotificationsByLang =>
      'Kullanıcıların cihaz diline göre emojili çiçekli bildirimler yollar.';

  @override
  String get updateRankings => 'Sıralamayı Güncelle';

  @override
  String get repairsRecordOrderData => 'Kayıt sırası verilerini onarır.';

  @override
  String get comprehensiveSystemRepair => 'Kapsamlı Sistem Onarımı';

  @override
  String get deletesGhostDataAndSyncsCounters =>
      'Tüm hayalet verileri siler ve sayaçları gerçek verilere göre eşitler.';

  @override
  String get coverPhotoLabel => 'Kapak Fotoğrafı';

  @override
  String get coverPhotoDesc =>
      'Profilinizin üst kısmında görünecek geniş görsel. Önerilen: 1500x500px';

  @override
  String get profilePhotoLabel => 'Profil Fotoğrafı';

  @override
  String get profilePhotoDesc =>
      'Hikayelerinizde ve yorumlarınızda görünecek dairesel avatar.';

  @override
  String get silverTier => 'Gümüş';

  @override
  String get goldTier => 'Altın';

  @override
  String get payAction => 'ÖDE';

  @override
  String get deleteStoryPermanentlyDesc =>
      'Bu işlem geri alınamaz. Hikayeniz, bölümleri ve karakterleri tamamen silinir.';

  @override
  String get sendAction => 'GÖNDER';

  @override
  String get quotedLabel => 'Alıntılandı';

  @override
  String get likesLabel => 'Beğeni';

  @override
  String get commentLikesLabel => 'Yorum Beğenisi';

  @override
  String get newReplyLabel => 'Yeni Yanıt';

  @override
  String get chaptersHeader => 'BÖLÜMLER';

  @override
  String get appearanceHeader => 'GÖRÜNÜM';

  @override
  String get libraryNav => 'Kütüphane';

  @override
  String get evetOkumaEkraninda => 'Evet! Okuma ekranında';

  @override
  String get epikDunyalar => 'Epik Dünyalar';

  @override
  String get kaldiginYerdenDevamEt => 'Kaldığın Yerden Devam Et';

  @override
  String get zamanBirYanilsamaydiBiz =>
      'Zaman bir yanılsamaydı; biz ise o yanılsamanın içinde kaybolmuş iki ruhtuk.';

  @override
  String get fiyatlandirmaAyarlariniDuzenlemekIcin =>
      'Fiyatlandırma ayarlarını düzenlemek için öncelikle yazar portalından ücretli bir orijinal eser yayınlamış olmalısınız.';

  @override
  String get danAlmakGerekebilirVeya =>
      'dan almak gerekebilir veya basitçe MainScreen';

  @override
  String get sifremiUnuttum => 'Şifremi Unuttum?';

  @override
  String get kalbimeDanisirim => 'Kalbime danışırım';

  @override
  String get hikayeDunyasiBirHikayenin =>
      'Hikaye Dünyası, bir hikayenin evrenini detaylandırmanızı sağlayan özel bir bölümdür. Üç sekmesi vardır:\\n\\n• Karakterler: Hikayedeki karakterlerin profilleri, özellikleri ve ilişkileri.\\n• Dünya & Sözlük: Hikayeye özgü terimler, mekanlar ve kavramlar.\\n• Zaman Çizelgesi: Hikayedeki olayların kronolojik sıralaması.\\n\\nHikaye detay sayfasındaki';

  @override
  String get tartismaCodex => 'Tartışma - Codex';

  @override
  String chaptercountBolum(Object chapterCount) {
    return '$chapterCount Bölüm';
  }

  @override
  String yazarlikRozetHatasiE(Object e) {
    return 'Yazarlık rozet hatası: $e';
  }

  @override
  String hivecacheservicekeypublicprofilewidgetuserid(
      Object HiveCacheService, Object widget) {
    return '$HiveCacheService.keyPublicProfile$widget.userId';
  }

  @override
  String get performansMetrikleri => 'PERFORMANS METRİKLERİ';

  @override
  String get hikayeDiliniSecin => 'Hikaye dilini seçin';

  @override
  String get maceraVeKesif => 'Macera ve keşif';

  @override
  String get baglanmadi => 'Bağlanmadı!';

  @override
  String get islemIptalEdildi => 'İşlem iptal edildi.';

  @override
  String get googlePlayStoreGuvenli => 'Google Play Store Güvenli Ödeme';

  @override
  String totallangsKayitliKullanici(Object totalLangs) {
    return '$totalLangs Kayıtlı Kullanıcı';
  }

  @override
  String get bitisZamaniBaslangictanIleri =>
      'Bitiş zamanı başlangıçtan ileri olmalı!';

  @override
  String get kuslar => 'Kuşlar';

  @override
  String get ispanya => 'İspanya';

  @override
  String get ctrOrani => 'CTR Oranı';

  @override
  String get premium => 'Premium\\';

  @override
  String get hizliGecildi => 'HIZLI GEÇİLDİ';

  @override
  String unlockWithCoincostCoins(Object coinCost) {
    return 'Unlock with $coinCost Coins';
  }

  @override
  String eklenenWidgetcurrenteffectslength(Object widget) {
    return 'Eklenen: $widget.currentEffects!.length';
  }

  @override
  String arkaPlanMesajIsleyici(Object e) {
    return 'Arka plan mesaj işleyici hatası: $e';
  }

  @override
  String get topluAlimIndirimiTum => 'Toplu Alım İndirimi (Tüm Kitap)';

  @override
  String get aytugCan => 'Aytuğ Can';

  @override
  String get empatiVeSefkat => 'Empati ve şefkat';

  @override
  String get yetersizBakiyeVeyaBir => 'Yetersiz bakiye veya bir hata oluştu.';

  @override
  String get buBolumuSadeceAbonelerinize =>
      'Bu bölümü sadece abonelerinize özel yapın.';

  @override
  String get codexCoinPackage => 'Codex Coin Package';

  @override
  String get muzikZatenCaliyor => 'Müzik zaten çalıyor.';

  @override
  String profilecheckwrapperDebugUidcurrentuseruid(Object currentUser) {
    return '🔍 ProfileCheckWrapper Debug: uid=$currentUser?.uid';
  }

  @override
  String get satisRaporlari => 'Satış Raporları';

  @override
  String get subscriptionpricecoins => 'subscriptionPriceCoins';

  @override
  String get goToProfileSettings =>
      'Go to Profile > Settings > Language to switch between Turkish, English, and other supported languages.';

  @override
  String get hakkimizda => 'Hakkımızda';

  @override
  String get kategori => 'Kategori';

  @override
  String get guvendigimInsanlaraSorarim => 'Güvendiğim insanlara sorarım';

  @override
  String get kalpCarpintisi => 'Kalp Çarpıntısı';

  @override
  String get sistemTemaAyarlari => 'Sistem & Tema Ayarları';

  @override
  String scrollspeedtostringasfixed1xHiz(Object scrollSpeed) {
    return '$scrollSpeed.toStringAsFixed(1)x Hız';
  }

  @override
  String platformfeeCoins(
      Object plataformaFee, Object plateformeFee, Object platformFee) {
    return '-$platformFee Coins';
  }

  @override
  String get butonuylaErisebilirsiniz => 'butonuyla erişebilirsiniz.';

  @override
  String get epostayiGelenKutunuzdaGoremiyorsaniz =>
      'E-postayı gelen kutunuzda göremiyorsanız, lütfen **Gereksiz (Spam)** klasörünü kontrol edin.';

  @override
  String diffindaysgOnce(Object diff) {
    return '$diff.inDaysg önce';
  }

  @override
  String get savastaHangiSilahiSecersin => 'Savaşta hangi silahı seçersin?';

  @override
  String get insanSesiniOnPlana => 'İnsan sesini ön plana çıkarır';

  @override
  String get ilkHikayeniziOlusturmakIcin => 'İlk hikayenizi oluşturmak için';

  @override
  String get aylikAbonelik => 'aylık abonelik';

  @override
  String get gonderiniYenidenPaylasti => '] gönderini yeniden paylaştı.';

  @override
  String get elaraYilmaz => 'Elara Yılmaz';

  @override
  String populerAkisHatasiE(Object e) {
    return 'Popüler Akış Hatası: $e';
  }

  @override
  String get istatistiklerPerformans => 'İstatistikler & Performans';

  @override
  String get butonunuKullanin => 'butonunu kullanın.';

  @override
  String get morRuya => 'Mor Rüya';

  @override
  String get ruyalarindaNeGorursun => 'Rüyalarında ne görürsün?';

  @override
  String get liderBenYonetirim => 'Lider — ben yönetirim';

  @override
  String get studyoYankisi => 'Stüdyo Yankısı';

  @override
  String get yazarinMelekYatirimcisiOl => 'Yazarın Melek Yatırımcısı Ol';

  @override
  String get str45CodexCoinsCredited =>
      '45 Codex Coins credited to your account automatically every month.';

  @override
  String get ustCubuktakiZilIkonundan =>
      'Üst çubuktaki zil ikonundan bildirimlerinize ulaşabilirsiniz. Yeni takipçi, bölüm beğenisi, yorum ve eşleşme gibi olaylardan bildirim alırsınız.';

  @override
  String get formatindanBiriniSecerekBolumlerinizi =>
      'formatından birini seçerek bölümlerinizi yazmaya başlayın. Gelişmiş zengin metin editörü ile metninizi biçimlendirebilirsiniz.';

  @override
  String get baskalariniKorumayaCalisirim => 'Başkalarını korumaya çalışırım';

  @override
  String get hikayeninBuKisminiHenuz =>
      'Hikayenin bu kısmını henüz yazmadınız...';

  @override
  String get digerBelirtilmemis => 'Diğer / Belirtilmemiş';

  @override
  String get hikayeTamamlandiMi => 'Hikaye Tamamlandı mı?';

  @override
  String errorFetchingProfileE(Object e) {
    return 'Error fetching profile: $e';
  }

  @override
  String get profilAyarlarHesapYonetimi =>
      'Profil > Ayarlar > Hesap Yönetimi bölümünden hesabınızı kalıcı olarak silebilirsiniz. Silme işlemi için şifre doğrulaması gerekir. Bu işlem geri alınamaz ve tüm hikayeleriniz, yorumlarınız ve verileriniz kalıcı olarak silinir.';

  @override
  String get abonelikBasarili => 'Abonelik başarılı!';

  @override
  String get esi => 'Eşi';

  @override
  String get sirlar => 'Sırlar';

  @override
  String get enKaliteliGorunumIcin =>
      'En kaliteli görünüm için 1:1 oranında (Kare) ve en az 1080x1080px boyutunda bir resim seçmenizi öneririz.';

  @override
  String get rusca => '🇷🇺 Rusça (Русский)';

  @override
  String get kisaAciklamaSinopsisBlurb => 'Kısa Açıklama (Sinopsis / Blurb)';

  @override
  String get kalkisaSonOnSaniye =>
      'Kalkışa son on saniye. Dünya aşağıda küçük bir mavi nokta olana kadar arkama bakmadım. Biz hayatta kalan son insanlardık.';

  @override
  String get ogle => 'Öğle';

  @override
  String get eserUcretlendirmesi => 'Eser Ücretlendirmesi';

  @override
  String itemremainingdaysGun(Object item) {
    return '$item.remainingDays gün';
  }

  @override
  String get birYereBaglanmadiSecmek =>
      'BİR YERE BAĞLANMADI (Seçmek için dokun)';

  @override
  String get hikayeninMelekYatirimcilariPatron =>
      'Hikayenin Melek Yatırımcıları (Patron Wall)';

  @override
  String get yonetimPaneli => 'Yönetim Paneli';

  @override
  String get dogrulamaEpostasiTekrarGonderildi =>
      'Doğrulama e-postası tekrar gönderildi. Lütfen gelen kutunuzu kontrol edin.';

  @override
  String get yeniProfilCercevenAktif => 'Yeni profil çerçeven aktif!';

  @override
  String get karanlikOrmanaDogruKossun => 'Karanlık ormana doğru koşsun';

  @override
  String get yasSiniri => 'Yaş Sınırı';

  @override
  String get kategori1 => 'KATEGORİ *';

  @override
  String get seftali => '🍑 Şeftali';

  @override
  String coinsCoin(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins Coin';
  }

  @override
  String get basarili => 'Başarılı';

  @override
  String get ispanyolcaEs => 'İspanyolca (ES)';

  @override
  String get tumReklamlarKaldirilirKesintisiz =>
      'Tüm reklamlar kaldırılır, kesintisiz okuma deneyimi.';

  @override
  String get ortalamaOkunmaHikaye => 'ORTALAMA OKUNMA / HİKAYE';

  @override
  String get derinSulardaGecenBir =>
      'Derin sularda geçen bir hayatta kalma mücadelesi.';

  @override
  String get cevrimici => ') • Çevrimiçi';

  @override
  String get gecmistenSil => 'Geçmişten Sil';

  @override
  String get sosyalMedyaBaglantilar => 'Sosyal Medya & Bağlantılar';

  @override
  String chaptertitleYayindaHemenOkumaya(Object chapterTitle) {
    return '$chapterTitle yayında! Hemen okumaya başla.';
  }

  @override
  String get userProfileSynced => '👤 User profile synced';

  @override
  String get kapakResmi => 'KAPAK RESMİ';

  @override
  String nameProfilCodex(Object name, Object nombre, Object nome) {
    return '$name - Profil - Codex';
  }

  @override
  String get yazili => 'Yazılı';

  @override
  String get tartismaKonusu => 'Tartışma Konusu';

  @override
  String get googlePlayUzerinden => 'Google Play üzerinden';

  @override
  String
      widgetstorytitleWidgetchaptertitlenformatdurationpositionDakikasindanDinlenlink(
          Object formatDuration, Object link, Object widget) {
    return '$widget.storyTitle - $widget.chapterTitle\\n$formatDuration(_position) dakikasından dinle:\\n$link';
  }

  @override
  String discountTopluIndirim(Object Rabatt, Object de, Object desconto,
      Object descuento, Object discount, Object sconto) {
    return '%$discount Toplu İndirim';
  }

  @override
  String paragraphsidxtotaldwell(Object idx) {
    return 'paragraphs.$idx.totalDwell';
  }

  @override
  String get hikayeBasligi => 'Hikaye Başlığı';

  @override
  String get hizSpeed => 'Hız (Speed)';

  @override
  String get yeniMesajYaz => 'Yeni Mesaj Yaz';

  @override
  String get yildizTozuGunlukleri => 'Yıldız Tozu Günlükleri';

  @override
  String get affederimHerkesHataYapar => 'Affederim, herkes hata yapar';

  @override
  String get topluBildirimGonder => 'TOPLU BİLDİRİM GÖNDER';

  @override
  String profilepicuserid(Object ID, Object userId) {
    return 'profile_pic_$userId';
  }

  @override
  String get gizemliAdaIlkAdim => 'Gizemli Ada: İlk Adım';

  @override
  String matchprofilesuseridfilenamejpg(Object fileName, Object userId) {
    return 'match_profiles/$userId/$fileName.jpg';
  }

  @override
  String get bildirimIzniVerildi => 'Bildirim izni verildi!';

  @override
  String get magarayaSaklan => 'Mağaraya saklan';

  @override
  String get arabic1 => 'Arabic';

  @override
  String get kitapOkurArastirmaYaparim => 'Kitap okur, araştırma yaparım';

  @override
  String chapterpriceCoinsChapter(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice Coins / Chapter';
  }

  @override
  String formatcountviewsOkunma(Object formatCount) {
    return '$formatCount(views) Okunma';
  }

  @override
  String get earnedcoins => 'earnedCoins';

  @override
  String get birHikayeninDetaySayfasinda => 'Bir hikayenin detay sayfasında';

  @override
  String get arkadaslarimlaVakitGeciririm => 'Arkadaşlarımla vakit geçiririm';

  @override
  String get geriBildirimlerIletisim => 'Geri Bildirimler & İletişim';

  @override
  String get aylikAbonelikUcretiCodex => 'Aylık Abonelik Ücreti (Codex Coin):';

  @override
  String topluBildirimSilmeHatasi(Object e) {
    return 'Toplu bildirim silme hatası (bazıları zaten silinmiş olabilir): \\$e';
  }

  @override
  String get butonunaTiklayarakYeniBir =>
      'butonuna tıklayarak yeni bir hikaye oluşturabilirsiniz. Hikayenize başlık, kapak resmi, kategori, etiketler ve karakter bilgileri ekleyin. Ardından';

  @override
  String get satinAlmalarGeriYukleniyor => 'Satın almalar geri yükleniyor...';

  @override
  String get bolumlerHalinde => 'Bölümler halinde';

  @override
  String get okumaEkranininAltKismindaki =>
      'Okuma ekranının alt kısmındaki yorum ikonuna tıklayarak bölüm hakkında yorum yazabilirsiniz. Ayrıca metindeki bir paragrafı seçerek doğrudan o bölüme satır içi yorum bırakabilirsiniz.';

  @override
  String errorSyncingUserProfile(Object e) {
    return '❌ Error syncing user profile: $e';
  }

  @override
  String silentSyncStatsError(Object e) {
    return 'Silent sync stats error: $e';
  }

  @override
  String get haftalikLiderlikTablosu => 'Haftalık Liderlik Tablosu';

  @override
  String get toplamBegeni => 'Toplam Beğeni';

  @override
  String get okuyucuSeviyeGruplariRpg => 'OKUYUCU SEVİYE GRUPLARI (RPG)';

  @override
  String get ingilizceEn => 'İngilizce (EN)';

  @override
  String get dunyayiDegistirenBirBulusla => 'Dünyayı değiştiren bir buluşla';

  @override
  String get mutluDonus => 'Mutlu Dönüş';

  @override
  String get terkSayisi => 'Terk Sayısı';

  @override
  String get karanlikSular => 'Karanlık Sular';

  @override
  String get studyoMikseri => 'Stüdyo Mikseri';

  @override
  String get golgeSehir => 'Gölge Şehir';

  @override
  String get hikayeBasariylaYayinlandi => 'Hikaye başarıyla yayınlandı!';

  @override
  String get zirveOdakClimax => 'ZİRVE ODAK (CLIMAX)';

  @override
  String get okumayaHazirMisin => 'Okumaya Hazır mısın?';

  @override
  String get hikayeniziBirlikteYazabileceginizVeya =>
      'Hikayenizi birlikte yazabileceğiniz veya düzenleyebileceğiniz ortak yazarlar ekleyin.';

  @override
  String kullaniciAdiDegisikligiKisitli(
      Object days, Object giorni, Object jours) {
    return 'Kullanıcı adı değişikliği kısıtlı. $days gün sonra yeni bir isim seçebilirsiniz.';
  }

  @override
  String get oldumSenHangiKaraktersin =>
      '] oldum! Sen hangi karaktersin? #Codex';

  @override
  String get evreninSonKiyisindaDurdugumda =>
      'Evrenin son kıyısında durduğumda, geriye dönüp bakacak hiçbir şey kalmamıştı.';

  @override
  String get kitaplar => 'KİTAPLAR';

  @override
  String userProfileCachedCacheduserusername(Object cachedUser) {
    return '👤 User profile cached: $cachedUser.username';
  }

  @override
  String get codexCoinUygulamaIci =>
      'Codex Coin, uygulama içi sanal para birimidir. Aşağıdaki yollarla kazanabilirsiniz:\\n\\n• Günlük giriş yapma\\n• Hikaye okuma\\n• Yorum yapma\\n• Başarım rozeti kazanma\\n• Liderlik tablosunda üst sıralarda yer alma\\n\\nAyrıca Coin Mağazası\\';

  @override
  String get ikonunaTiklayarakYazaraCoin =>
      'ikonuna tıklayarak yazara coin bahşiş gönderebilirsiniz. Yazarı desteklemenin harika bir yoludur.';

  @override
  String get tumVerileriToplarim => 'Tüm verileri toplarım';

  @override
  String get matchBenzerOkumaZevklerine =>
      'Match, benzer okuma zevklerine sahip diğer okuyucularla eşleşmenizi sağlayan sosyal bir özelliktir. Tinder benzeri kaydırma arayüzüyle diğer kullanıcıları beğenebilir veya geçebilirsiniz. Karşılıklı beğeni olursa eşleşirsiniz ve doğrudan sohbet başlatabilirsiniz. Filtre ayarlarıyla tercih ettiğiniz tür ve dil kriterlerini belirleyebilirsiniz.';

  @override
  String get populer => 'POPÜLER';

  @override
  String get dunya => 'Dünya';

  @override
  String get henuzOkurKarariEklemediniznen =>
      'Henüz okur kararı eklemediniz.\\nEn fazla 2 farklı yol ekleyebilirsiniz.';

  @override
  String audioplayerOlusturulamadiE(Object e) {
    return 'AudioPlayer oluşturulamadı: $e';
  }

  @override
  String get abonelikGooglePlayUzerinden =>
      'Abonelik Google Play üzerinden yönetilir. Süre bitiminden en az 24 saat önce iptal edilmezse otomatik olarak yenilenir.';

  @override
  String get buyu => 'Büyü';

  @override
  String get yuksekOnemliBildirimler => 'Yüksek Önemli Bildirimler';

  @override
  String get isimsiz => 'İsimsiz';

  @override
  String get belcika => 'Belçika';

  @override
  String get ucretlendirmeBasariylaGuncellendi =>
      'Ücretlendirme başarıyla güncellendi! 🎉';

  @override
  String get wirHabenEinenBesttigungslink =>
      'Wir haben einen Bestätigungslink an email gesendet. Bitte überprüfen Sie Ihren Posteingang (und Spam-Ordner) und klicken Sie auf den Link.';

  @override
  String get degradeRengiSecin => 'Degrade Rengi Seçin';

  @override
  String get yazardanOzel => '📖 Yazardan özel';

  @override
  String get ozelLinkUrlHttps => 'Özel Link URL (https://...)';

  @override
  String get etiketler => 'ETİKETLER';

  @override
  String sistemOnarildiResult1(
      Object result, Object resultado, Object risultato) {
    return '✅ Sistem Onarıldı: $result[';
  }

  @override
  String get hemenHareketeGecerim => 'Hemen harekete geçerim';

  @override
  String hikayeAramaHatasiE(Object e) {
    return 'Hikaye Arama Hatası: $e';
  }

  @override
  String get bildirim => 'Bildirim';

  @override
  String get hayattaEnOnemliDegerin => 'Hayatta en önemli değerin?';

  @override
  String get buBolumSadeceYazarin =>
      'Bu bölüm sadece yazarın abonelerine özeldir. Okumak için yazara abone olmalısınız.';

  @override
  String yorumunaYanitVerdiContent(Object content) {
    return '] yorumuna yanıt verdi: $content';
  }

  @override
  String hivecacheservicekeyuserprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyUserProfile$currentUserId';
  }

  @override
  String get iconInTheReading =>
      'icon in the reading screen to send a coin tip to the author. It\\';

  @override
  String get epostaHenuzDogrulanmamisLutfen =>
      'E-posta henüz doğrulanmamış. Lütfen gelen kutunuzdaki bağlantıya tıklayın.';

  @override
  String get engellediginizKullanicilariListeleyinVe =>
      'Engellediğiniz kullanıcıları listeleyin ve yönetin.';

  @override
  String get gozlerimiOndanAlamiyordumYagmur =>
      'Gözlerimi ondan alamıyordum. Yağmur altında sadece ikimiz vardık ve sanki zaman durmuştu.';

  @override
  String get podcastStudyosuHikayeniziSesli =>
      'Podcast Stüdyosu, hikayenizi sesli olarak kaydetmenizi sağlayan profesyonel bir araçtır. Ses kaydı yapabilir, duraklatabilir, marker ekleyebilir, hızı ayarlayabilir ve kaydınızı düzenleyebilirsiniz. Kaydedilen sesler hikayenizin bölümlerine sesli anlatım olarak eklenebilir.';

  @override
  String get sifirlamaMailiGonderilemedi => 'Sıfırlama maili gönderilemedi:';

  @override
  String hataLogsnfailstacktrace(
      Object failStackTrace, Object logs, Object registros) {
    return 'Hata: $logs\\n$failStackTrace';
  }

  @override
  String get tamamlandi => 'Tamamlandı!';

  @override
  String get instagramKullaniciAdi => 'Instagram Kullanıcı Adı';

  @override
  String get reenviarEmailDeVerificaco => 'Reenviar e-mail de verificação';

  @override
  String arkaPlandaMesajAlindi(Object message) {
    return 'Arka planda mesaj alındı: $message.messageId';
  }

  @override
  String get chatOlusturmaHatasiKullanici =>
      'Chat oluşturma hatası: Kullanıcı verisi bulunamadı';

  @override
  String birthdateprofiledata(Object profileData) {
    return '- birthDate=$profileData![';
  }

  @override
  String justAudioPluginBulunamadi(Object e) {
    return 'Just Audio plugin bulunamadı: $e';
  }

  @override
  String get profildekiKanalAdi => 'Profildeki Kanal Adı';

  @override
  String get yonet => 'Yönet';

  @override
  String get yazarAdiVeyaKullanici => 'Yazar adı veya kullanıcı adı girin';

  @override
  String get hikayeAyarlariMetaVerileri => 'Hikaye Ayarları & Meta Verileri';

  @override
  String get toplulukGundemi => 'Topluluk Gündemi';

  @override
  String get userProfileSynced1 => '✅ User profile synced';

  @override
  String munakasaAramaHatasiE(Object e) {
    return 'Münakaşa Arama Hatası: $e';
  }

  @override
  String get hikayenizTamamlandiysaBuSecenegi =>
      'Hikayeniz tamamlandıysa bu seçeneği açın.';

  @override
  String countKullanici(int count, String pct) {
    return '$count kullanıcı (%$pct)';
  }

  @override
  String get caylak => 'Çaylak';

  @override
  String get baslangicSecildiIlerletip => 'Başlangıç seçildi. İlerletip';

  @override
  String get onayladiginizdaBelirtilenMiktarCuzdaninizdan =>
      'Onayladığınızda belirtilen miktar cüzdanınızdan düşülecektir. Desteğiniz doğrudan yazara ulaşır!';

  @override
  String get muzikServisiKullanilamiyorAtlaniyor =>
      'Müzik servisi kullanılamıyor - atlanıyor.';

  @override
  String girdiDosyasiBulunamadiInputpath(Object inputPath) {
    return 'Girdi dosyası bulunamadı: $inputPath';
  }

  @override
  String get zatenBirKanalinizVar =>
      'Zaten bir kanalınız var. Sadece bir kanal oluşturabilirsiniz.';

  @override
  String get enAktifKullanicilarOkuma =>
      '⏱️ EN AKTİF KULLANICILAR & OKUMA SÜRESİ';

  @override
  String get toplamBolum => 'TOPLAM BÖLÜM';

  @override
  String get emailAdresineBirDogrulama =>
      'email adresine bir doğrulama bağlantısı gönderdik. Lütfen gelen kutunuzu (ve spam kutusunu) kontrol ederek bağlantıya tıklayın.';

  @override
  String get isiHaritasi => 'Isı Haritası';

  @override
  String get interaktifHikayelerdeOkurlarYaptiklari =>
      'İnteraktif hikayelerde okurlar yaptıkları seçimlerle hikayenin gidişatını kendileri belirler.';

  @override
  String get yazarlarKilitliBolumlerindenElde =>
      'Yazarlar, kilitli bölümlerinden elde edilen coin gelirlerinin bir kısmını gerçek paraya dönüştürebilirler. Cüzdan ekranınızda brüt kazancınızı, vergi kesintilerini ve net kazancınızı görebilirsiniz. Minimum tutara ulaştığınızda para çekme talebi oluşturabilirsiniz.';

  @override
  String get favoriRepligimOldu => 'Favori repliğim oldu';

  @override
  String duyuruMetniKlanguagenamesselectedlangtabSelectedlangtabtouppercase(
      Object kLanguageNames) {
    return 'Duyuru Metni ($kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';
  }

  @override
  String localpriceCoins(Object localPrice) {
    return '$localPrice Coins';
  }

  @override
  String get binlerceOzgunHikayeOku =>
      'Binlerce özgün hikaye oku, kendi dünyanı kaleme al ve büyük okur topluluğuyla etkileşime geç.';

  @override
  String diffinminutesdkOnce(Object diff) {
    return '$diff.inMinutesdk önce';
  }

  @override
  String errorUserProfileE(Object e) {
    return 'Error user profile: $e';
  }

  @override
  String get birTehlikeyleKarsilastigindaIlk =>
      'Bir tehlikeyle karşılaştığında ilk tepkin ne olur?';

  @override
  String get maincharacters => 'mainCharacters';

  @override
  String get sehirVeUlkeDagilimi => '🏙️ ŞEHİR VE ÜLKE DAĞILIMI';

  @override
  String get deniseFrancais => 'Denise (Français)';

  @override
  String get istatistiklerSatislarParaCekme =>
      'İstatistikler, satışlar, para çekme talepleri, yazar onayları, vitrin ve sistem ayarları dahil tüm yönetim araçlarına erişin.';

  @override
  String get kelimelerDiplomasiEnIyi => 'Kelimeler — diplomasi en iyi silahtır';

  @override
  String get barisGetirenBirLider => 'Barış getiren bir lider olarak';

  @override
  String get abonelikBasvurulari => 'Abonelik Başvuruları';

  @override
  String get icerikBos => 'İçerik boş...';

  @override
  String get silver => 'SILVER';

  @override
  String userprofileuserid(Object ID_usuario, Object IDutente, Object userId) {
    return 'user_profile_$userId';
  }

  @override
  String get finansalGelirPipeline => 'FİNANSAL GELİR PIPELINE';

  @override
  String get emojiEkleHizliDokun => 'Emoji Ekle (Hızlı Dokun):';

  @override
  String get ortalamaBegeniHikaye => 'ORTALAMA BEĞENİ / HİKAYE';

  @override
  String get murdum => '🌙 Mürdüm';

  @override
  String get epostamiDogruladim => 'E-postamı Doğruladım';

  @override
  String get buEserUcretsizdirGelir =>
      'Bu eser ücretsizdir. Gelir istatistiklerini görebilmek için ayarlar panelinden eseri premium / ücretli yapmalısınız.';

  @override
  String unlockAllChaptersFor(Object price) {
    return 'Unlock all chapters for $price coins? (20% discount!)';
  }

  @override
  String failedToFetchUser(Object e) {
    return 'Failed to fetch user counter in CompleteProfileScreen: $e';
  }

  @override
  String get inceleniyor => 'İNCELENİYOR';

  @override
  String get premiumUyeliginizAktif => 'Premium üyeliğiniz aktif!';

  @override
  String get enPopuler => 'En Popüler';

  @override
  String get ispremium => 'isPremium';

  @override
  String get bizeUlasin => 'Bize Ulaşın';

  @override
  String get sesiTakipEt => 'Sesi takip et';

  @override
  String get startingCharacterSession => '🤖 Starting Character Session...';

  @override
  String localpriceCoin(
      Object localPrice, Object localPriceCoin, Object localPrixCoin) {
    return '$localPrice Coin';
  }

  @override
  String profilYuklemeHatasiE(Object e) {
    return 'Profil yükleme hatası: $e';
  }

  @override
  String get uygulamaIciMesajlasmaIle =>
      'Uygulama içi mesajlaşma ile diğer kullanıcılarla birebir sohbet edebilirsiniz. Ayrıca topluluk kanallarına (Channels) katılarak grup sohbetlerine dahil olabilirsiniz. Kanallar belirli konular etrafında organize edilir.';

  @override
  String get yeniKesifler => '✨ Yeni Keşifler';

  @override
  String get okumaAlaniGenisligi => 'Okuma Alanı Genişliği';

  @override
  String kesfetHatasiE(Object e) {
    return 'Keşfet Hatası: $e';
  }

  @override
  String get liderlikTablosuYazarlariCesitli =>
      'Liderlik Tablosu, yazarları çeşitli metriklere göre sıralar:\\n\\n• Kelime sayısı\\n• Eser sayısı\\n• Okunma sayısı\\n• Bölüm sayısı\\n• Değerlendirme puanı\\n• Yorum sayısı\\n• Takipçi sayısı\\n\\nFarklı metrikleri seçerek filtreleyebilirsiniz. İlk 3 kullanıcı podyumda özel olarak gösterilir.';

  @override
  String get bolumBasinaUcret => 'Bölüm Başına Ücret';

  @override
  String diffindaysGunOnce(Object diff) {
    return '$diff.inDays gün önce';
  }

  @override
  String gettiercoinsselectedtierCodexCoinIle(Object getTierCoins) {
    return '$getTierCoins(_selectedTier) Codex Coin ile Destekçi Ol';
  }

  @override
  String get codexTarziYorumlar => 'Codex Tarzı  Yorumlar';

  @override
  String get uyariDallananHikayelerYazmak =>
      'Uyarı: Dallanan hikayeler yazmak ciddi bir odaklanma ve planlama gerektirir. Çok zor bir türdür. Sadece deneyimli yazarlara tavsiye edilir.';

  @override
  String get okumaEkranindaAracCubugundaki =>
      'Okuma ekranında araç çubuğundaki hoparlör ikonuna tıklayarak Sesli Okuma modunu açabilirsiniz. Uygulama bölümü sesli olarak size okur. Okuma hızını ve sesi ayarlayabilirsiniz. İlerlemeniz otomatik olarak kaydedilir.';

  @override
  String get kategoriOlustur => 'Kategori Oluştur';

  @override
  String get premiumexpirydate => 'premiumExpiryDate';

  @override
  String get premiumSubscriptionProductNot =>
      'Premium subscription product not found';

  @override
  String get buOzellikSuAn =>
      'Bu özellik şu an yönetici tarafından devre dışı bırakılmıştır.';

  @override
  String get premiumBenefits => 'Premium Benefits';

  @override
  String get katiliSimdiAnladim => 'Katili şimdi anladım';

  @override
  String get gemiSeniFarkEtti =>
      'Gemi seni fark etti! Ailene ve evine sağ salim kavuştun.';

  @override
  String get onceki => 'Önceki';

  @override
  String get satirAraligi => 'Satır Aralığı';

  @override
  String get str0Bolum => '] ?? 0 Bölüm';

  @override
  String get butonunaTiklayarakKullaniciAdinizi =>
      'butonuna tıklayarak kullanıcı adınızı, biyografinizi, profil ve kapak fotoğrafınızı güncelleyebilirsiniz.';

  @override
  String baslatmaHatasiE(Object e) {
    return 'Başlatma hatası: $e';
  }

  @override
  String satinAlmalarGeriYuklenemedi(Object e) {
    return 'Satın almalar geri yüklenemedi: $e';
  }

  @override
  String get guncellendi => 'Güncellendi';

  @override
  String get ozetBlurb => 'ÖZET / BLURB';

  @override
  String get henuzAktifVeyaKayitli =>
      'Henüz aktif veya kayıtlı bir duyuru bulunmuyor';

  @override
  String get codexAiHikayeKarakterleriyle =>
      'Codex AI, hikaye karakterleriyle yapay zeka destekli sohbet etmenizi sağlar. AI modeli doğrudan cihazınızda çalışır (Codex AI 2B), internet gerektirmez ve verileriniz cihazınızdan çıkmaz. Karakter sohbetine hikaye detay sayfasından erişebilirsiniz.';

  @override
  String get gencKizEdebiyati => 'Genç Kız Edebiyatı';

  @override
  String get coinbalance => 'coinBalance';

  @override
  String sesliBolumtitlecontrollertextformattedtime(
      Object formattedTime, Object titleController) {
    return 'Sesli Bölüm: $titleController.text ($formattedTime)';
  }

  @override
  String get tumunuGor => 'Tümünü Gör >';

  @override
  String get bilgiler => 'BİLGİLER';

  @override
  String get aksam => 'Akşam';

  @override
  String get sifreSifirlamaBaglantisiAlmak =>
      'Şifre sıfırlama bağlantısı almak için e-posta adresinizi girin.';

  @override
  String bolumlerChapterslength(int count) {
    return 'Bölümler ($count.length)';
  }

  @override
  String get bilinmiyor => 'BİLİNMİYOR';

  @override
  String get okuyucuKitleniziEtkilesimleriVe =>
      'Okuyucu kitlenizi, etkileşimleri ve hikayenizin büyüme grafiğini inceleyin.';

  @override
  String get kaydirarakHikayeKesfet => 'Kaydırarak Hikaye Keşfet';

  @override
  String get dil => 'DİL *';

  @override
  String audioSetupHatasiE(Object e) {
    return 'Audio setup hatası: $e';
  }

  @override
  String get estetikOkumaTemalari => 'Estetik Okuma Temaları';

  @override
  String paylasiminaYorumYaptiCommenttext(Object commentText) {
    return '] paylaşımına yorum yaptı: $commentText';
  }

  @override
  String get edebiyatinVeHayalGucunun =>
      'Edebiyatın Ve Hayal Gücünün Dijital Dünyası';

  @override
  String get vitrinIcerik => 'VİTRİN & İÇERİK';

  @override
  String sesliBolumChaptertitle(Object chapterTitle) {
    return 'Sesli Bölüm: $chapterTitle ??';
  }

  @override
  String get yonetimMenusu => 'YÖNETİM MENÜSÜ';

  @override
  String get ozelKoleksiyonlar => 'Özel Koleksiyonlar';

  @override
  String isprofilesetupdoneprofiledata(Object profileData) {
    return '- isProfileSetupDone=$profileData![';
  }

  @override
  String get etiketYazipEnter => 'Etiket yazıp Enter';

  @override
  String badgeResetHatasiE(Object e) {
    return 'Badge reset hatası: $e';
  }

  @override
  String storytitleYeniBolum(Object storyTitle) {
    return '$storyTitle - Yeni Bölüm!';
  }

  @override
  String get characterThoughts => 'CHARACTER THOUGHTS';

  @override
  String get userprofilepic => 'userProfilePic';

  @override
  String currentindex1Bolum(Object currentIndex) {
    return '$currentIndex + 1. BÖLÜM';
  }

  @override
  String hataOlustu(String error) {
    return 'Hata oluştu: $error';
  }

  @override
  String authornameTartismasiCodex(Object authorName) {
    return '$authorName Tartışması - Codex';
  }

  @override
  String get fiyatUsd => 'Fiyat (\$ USD)';

  @override
  String get gunBatimi => 'Gün Batımı';

  @override
  String get netKazanc => 'Net Kazanç';

  @override
  String get onceAnalizEderim => 'Önce analiz ederim';

  @override
  String get kapiCalma => 'Kapı Çalma';

  @override
  String get butunKapilarKapandigindaPencerelerden =>
      'Bütün kapılar kapandığında, pencerelerden yıldızlar sızmaya başladı.';

  @override
  String get besttigungsemailErneutGesendetBitte =>
      'Bestätigungs-E-Mail erneut gesendet. Bitte überprüfen Sie Ihren Posteingang.';

  @override
  String get str45Yas => '45+ Yaş';

  @override
  String get bakiyeniziTakipEdinVe =>
      'Bakiyenizi takip edin ve ödeme taleplerinizi yönetin.';

  @override
  String get kapagiDegistir => 'Kapağı Değiştir';

  @override
  String appleGirisHatasiE1(Object e) {
    return 'Apple Giriş Hatası: $e';
  }

  @override
  String errorSavingCompleteProfile(Object e) {
    return 'Error saving complete profile: $e';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningAuthscreen =>
      '🎨 [DIAGNOSTIC] ProfileCheckWrapper -> Returning AuthScreen';

  @override
  String get abonelereOzelAvantajlar => 'Abonelere Özel Avantajlar:';

  @override
  String get cinsiyetDagilimi => 'CİNSİYET DAĞILIMI';

  @override
  String get yorumlardaVeProfildeParlayan =>
      '💎 Yorumlarda ve profilde parlayan özel Patron Rozeti';

  @override
  String playerDisposeHatasiE(Object e) {
    return 'Player dispose hatası: $e';
  }

  @override
  String get youCanCreateReading =>
      'You can create reading lists from your profile or the Explore section. Build themed collections to share with other users (e.g.,';

  @override
  String editorYuklemeHatasiE(Object e) {
    return 'Editör yükleme hatası: $e';
  }

  @override
  String get yazarStudyosu => 'Yazar Stüdyosu';

  @override
  String get verilerinizinNasilIslendigiHakkinda =>
      'Verilerinizin nasıl işlendiği hakkında bilgi edinin.';

  @override
  String get yoneticiPaneliCodex => 'Yönetici Paneli - Codex';

  @override
  String get aliciBulunamadi => 'Alıcı bulunamadı';

  @override
  String get buHikayeyiVeDiger =>
      'Bu hikayeyi ve diğer bölümleri okuyabilmek için lütfen Codex hesabınıza giriş yapın.';

  @override
  String get hikayeSayfasindaki => '👑 Hikaye sayfasındaki';

  @override
  String get epostaniziDogrulayin => 'E-postanızı Doğrulayın';

  @override
  String get yanitAlinamadi => 'Yanıt alınamadı.';

  @override
  String paylasimHatasiE(Object e) {
    return 'Paylaşım hatası: $e';
  }

  @override
  String get abonelikAyarlariniYonet => 'Abonelik Ayarlarını Yönet';

  @override
  String bolumI1(Object i) {
    return 'Bölüm $i+1';
  }

  @override
  String get sohbetMotoruBaslatilamadiLutfen =>
      'Sohbet motoru başlatılamadı. Lütfen uygulamayı kapatıp açarak tekrar deneyin.';

  @override
  String
      profilecheckwrapperDebugProviderdatacurrentuserproviderdatamappPprovideridtolist(
          Object currentUser) {
    return '🔍 ProfileCheckWrapper Debug: providerData=$currentUser?.providerData.map((p) => p.providerId).toList()';
  }

  @override
  String get codexPremiumAylikAbonelik =>
      'Codex Premium aylık abonelik ile şu avantajları sağlar:\\n\\n• Reklamsız deneyim\\n• Her ay 45 Codex Coin\\n• Profilinizde ve yorumlarınızda özel premium rozeti\\n\\nAbonelik Google Play üzerinden yönetilir.';

  @override
  String get emailDeVerificacoReenviado =>
      'E-mail de verificação reenviado. Verifique sua caixa de entrada.';

  @override
  String get francais => 'Français';

  @override
  String get yetersizCodexCoinBakiyesi => 'Yetersiz Codex Coin bakiyesi.';

  @override
  String get bolumdekiDigerOkurlar => 'Bölümdeki Diğer Okurlar';

  @override
  String get kategorisiz => 'Kategorisiz';

  @override
  String get yasGruplari => 'YAŞ GRUPLARI';

  @override
  String get monthlySubscriptionFeeCodex =>
      'Monthly Subscription Fee (Codex Coin):';

  @override
  String get isaret => 'İşaret';

  @override
  String get parazitFiltresi => 'Parazit Filtresi';

  @override
  String paragrafIndex1(int index) {
    return 'Paragraf #$index';
  }

  @override
  String get wennSieDieEmail =>
      'Wenn Sie die E-Mail nicht in Ihrem Posteingang sehen, überprüfen Sie bitte Ihren **Spam/Junk-Ordner**.';

  @override
  String get dengeliAkis => '🟢 Dengeli Akış';

  @override
  String get okumaEkranindaBirMetin =>
      'Okuma ekranında bir metin parçasını uzun basarak seçin, ardından';

  @override
  String get hikayeDetaySayfasindakiIndirme =>
      'Hikaye detay sayfasındaki indirme butonuna tıklayarak hikayeyi cihazınıza kaydedebilirsiniz. İndirilen hikayeler internet bağlantısı olmadan da okunabilir. Kütüphane > İndirilenler sekmesinden indirdiğiniz tüm hikayelere erişebilirsiniz.';

  @override
  String takipAkisiHatasiE(Object e) {
    return 'Takip Akışı Hatası: $e';
  }

  @override
  String get durumuAnalizEdipNeden =>
      'Durumu analiz edip neden anlamaya çalışırım';

  @override
  String get ilkYorumuSenYaz => 'İlk yorumu sen yaz! ✨';

  @override
  String get erisimi => 'erişimi';

  @override
  String get codexcoins => 'codexCoins';

  @override
  String authDurumuKontrolHatasi(Object e) {
    return 'Auth durumu kontrol hatası: $e';
  }

  @override
  String get eBasin => 'e basın.';

  @override
  String get kaydetVeUygula => 'KAYDET VE UYGULA';

  @override
  String commentcountYorum(Object comentarioContar, Object commentCount) {
    return '$commentCount Yorum';
  }

  @override
  String get biyografiHakkimda => 'Biyografi / Hakkımda';

  @override
  String get kararlilikVeGuc => 'Kararlılık ve güç';

  @override
  String get hikayeyiErkenAsamadaDestekle =>
      'Hikayeyi erken aşamada destekle, özel ayrıcalıklar kazan!';

  @override
  String get characteranalysis => 'characterAnalysis';

  @override
  String get edebiEstetikYaziTipleri => 'Edebi & Estetik Yazı Tipleri';

  @override
  String paragraphsidxviews(Object idx) {
    return 'paragraphs.$idx.views';
  }

  @override
  String averagereadingtimeminutestostringasfixed1DakikaKullanici(
      Object averageReadingTimeMinutes) {
    return '$averageReadingTimeMinutes.toStringAsFixed(1) Dakika / Kullanıcı';
  }

  @override
  String get ispanyolcaEspaol => '🇪🇸 İspanyolca (Español)';

  @override
  String get pasif => 'PASİF';

  @override
  String get studyodanCik => 'Stüdyodan Çık?';

  @override
  String get hedefKitleyiSecin => 'Hedef kitleyi seçin';

  @override
  String get yuzlesirimDogrudanKonusurum => 'Yüzleşirim, doğrudan konuşurum';

  @override
  String selectedcategorystorieslengthSonuc(
      Object selectedCategory, Object stories) {
    return '$selectedCategory ($stories.length Sonuç)';
  }

  @override
  String get takipEdiliyor => 'TAKİP EDİLİYOR';

  @override
  String get premiumAvantajlari => 'Premium Avantajları';

  @override
  String get isaretledigimizYerlereDokunarakHemen =>
      'İşaretlediğimiz yerlere dokunarak hemen yazmaya başlayabilirsin!';

  @override
  String get isminiSuAnGeri => 'ismini şu an geri alabilirsiniz.';

  @override
  String formatcountlikesBegeni(Object formatCount) {
    return '$formatCount(likes) Beğeni';
  }

  @override
  String get henuzYeniBirAktivite => 'Henüz yeni bir aktivite bulunmuyor.';

  @override
  String get str3544Yas => '35 - 44 Yaş';

  @override
  String get francais1 => '🇫🇷 Français';

  @override
  String get bolumleriniziDuzenliAraliklarlaYayinlamak =>
      'Bölümlerinizi düzenli aralıklarla yayınlamak ve okuyucularınızın yorumlarına yanıt vermek hikayenizin keşfedilme oranını %60 artırır.';

  @override
  String get gecersizDugum => 'Geçersiz Düğüm!';

  @override
  String get okuyucuSayfasi => 'Okuyucu Sayfası';

  @override
  String cacheClearallErrorE(Object e) {
    return '❌ Cache clearAll error: $e';
  }

  @override
  String get isprofilesetupdone => 'isProfileSetupDone';

  @override
  String get kategoriyiYenidenAdlandir => 'Kategoriyi Yeniden Adlandır';

  @override
  String get dogrulamaEpostasiTekrarGonder =>
      'Doğrulama E-postası Tekrar Gönder';

  @override
  String get authorispremium => 'authorIsPremium';

  @override
  String get llBeDirectedTo => 'll be directed to the Coin Store.';

  @override
  String get yoneticiPaneliYalnizcaSistem =>
      'Yönetici paneli yalnızca sistem yöneticilerine açıktır. Bu sayfaya erişim izniniz bulunmamaktadır.';

  @override
  String kullaniciPostlariGetirmeHatasi(Object e) {
    return 'Kullanıcı Postları Getirme Hatası: $e';
  }

  @override
  String diffindays365YilOnce(Object diff) {
    return '$diff.inDays ~/ 365 yıl önce';
  }

  @override
  String get paragraphindex => 'paragraphIndex';

  @override
  String get yeniPaketEkle => 'Yeni Paket Ekle';

  @override
  String get coin => 'Coin';

  @override
  String get hikayelerinEnCarpiciAlintilarini =>
      'Hikayelerin en çarpıcı alıntılarını ve sesli tanıtımlarını reels formatında izle & dinle.';

  @override
  String authornameYeniBirHikaye(Object authorName, Object storyTitle) {
    return '$authorName yeni bir hikaye yayınladı: $storyTitle';
  }

  @override
  String get buycoins => 'buyCoins';

  @override
  String get henriFrancais => 'Henri (Français)';

  @override
  String get sistemYonetimDenetlemeIstasyonu =>
      'Sistem Yönetim & Denetleme İstasyonu';

  @override
  String get hikayeBulunamadi => 'Hikaye bulunamadı.';

  @override
  String get italyancaIt => 'İtalyanca (IT)';

  @override
  String revenueTipYourConversion(Object conversionRate) {
    return 'Revenue Tip: Your conversion rate is $conversionRate.toStringAsFixed(1)%! Consider adjusting chapter pricing from 5 to 8 Coins to boost net income by nearly 60%.';
  }

  @override
  String get karakterAdiYazipEnter => 'Karakter adı yazıp Enter';

  @override
  String get arapca => '🇸🇦 Arapça (العربية)';

  @override
  String tumBolumleriPriceCoin(Object price) {
    return 'Tüm bölümleri $price coin ile açmak istiyor musun? (%20 indirimli!)';
  }

  @override
  String get yazarlikStudyosuCodex => 'Yazarlık Stüdyosu - Codex';

  @override
  String sifreOlusturulamadiE(Object e) {
    return 'Şifre oluşturulamadı: $e';
  }

  @override
  String chapterpriceCoinBolum(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice Coin / Bölüm';
  }

  @override
  String get bildirimlerCodex => 'Bildirimler - Codex';

  @override
  String get okumaModuTercihi => 'OKUMA MODU TERCİHİ';

  @override
  String get ilkBolumeTiklaVe =>
      'İlk bölüme tıkla ve hikayeni anlatmaya başla.';

  @override
  String get istatistik => 'İSTATİSTİK';

  @override
  String get suresiDoldu => 'SÜRESİ DOLDU';

  @override
  String get epostaGonder => 'E-posta Gönder';

  @override
  String get newProfileFrameUnlocked => 'New profile frame unlocked!';

  @override
  String get coinMagazasiCodex => 'Coin Mağazası - Codex';

  @override
  String selectedcollectionslengthKoleksiyonaEklendi(
      Object selectedCollections) {
    return '$selectedCollections.length koleksiyona eklendi';
  }

  @override
  String get sistemDuyurusu => 'Sistem Duyurusu';

  @override
  String get hikayeOzeti => 'HİKAYE ÖZETİ';

  @override
  String get spirituel => 'Spiritüel';

  @override
  String get herAyHesabinizaOtomatik =>
      'Her ay hesabınıza otomatik olarak 45 Codex Coin yüklenir.';

  @override
  String get henuzCody => 'Henüz Cody';

  @override
  String get sagUstMenudekiCekmece =>
      'Sağ üst menüdeki çekmece (drawer) menüsünden';

  @override
  String get oGeceSokakLambalari =>
      'O gece sokak lambaları hiç sönmedi. Ama karanlık her zamankinden daha keskindi. Beni bekleyen şeyin ne olduğunu bilmiyordum...';

  @override
  String get ingilizceEnglish => '🇬🇧 İngilizce (English)';

  @override
  String get goToProfileSettings1 =>
      'Go to Profile > Settings > Account Management to permanently delete your account. Password verification is required. This action cannot be undone and will permanently remove all your stories, comments, and data.';

  @override
  String get birDildeYazinTek =>
      'Bir dilde yazın, tek tıkla tüm dillere otomatik çevrilsin.';

  @override
  String get yourPremiumMembershipIs => 'Your premium membership is active!';

  @override
  String
      diagnosticProfilecheckwrapperbuildUseruseruidisprofileloadedisprofileloaded(
          Object isProfileLoaded, Object user, Object usuario, Object utente) {
    return '🎨 [DIAGNOSTIC] ProfileCheckWrapper.build: user=$user?.uid, _isProfileLoaded=$isProfileLoaded';
  }

  @override
  String profilResmiSecmeHatasi(Object e) {
    return 'Profil resmi seçme hatası: $e';
  }

  @override
  String get editorunSeckileri => 'Editörün Seçkileri';

  @override
  String get begeniOrani => 'Beğeni Oranı';

  @override
  String get someChaptersInOriginal =>
      'Some chapters in Original series stories may be locked. You can unlock them by spending coins. When you tap a locked chapter, the required coin amount is displayed. If you don\\';

  @override
  String get kaderiniSec => 'KADERİNİ SEÇ';

  @override
  String bildirimKaydetmeHatasiE(Object e) {
    return 'Bildirim kaydetme hatası: $e';
  }

  @override
  String get yazarBulunamadi => 'Yazar bulunamadı.';

  @override
  String get diplomatikBirSekildeCozum =>
      'Diplomatik bir şekilde çözüm bulurum';

  @override
  String userProfileSyncError(Object e) {
    return '❌ User profile sync error: $e';
  }

  @override
  String get hizliEmojiEkle => 'Hızlı Emoji Ekle:';

  @override
  String get latestversion => 'latestVersion';

  @override
  String get buKanalUygulamaIci => 'Bu kanal uygulama içi uyarılar içindir.';

  @override
  String get kilicDogrudanVeGuclu => 'Kılıç — doğrudan ve güçlü';

  @override
  String errorLoadingUserProfile(Object e) {
    return '❌ Error loading user profile: $e';
  }

  @override
  String get suresiz => 'Süresiz';

  @override
  String get duyurular => 'DUYURULAR';

  @override
  String get bilinmeyenYazar => 'Bilinmeyen Yazar';

  @override
  String get profilSayfanizdanVeyaKesfet =>
      'Profil sayfanızdan veya Keşfet bölümünden okuma listeleri oluşturabilirsiniz. Tematik listeler hazırlayarak diğer kullanıcılarla paylaşabilirsiniz (örn.';

  @override
  String get gizliSehir => 'Gizli Şehir';

  @override
  String get toUpdateYourUsername =>
      'to update your username, bio, profile photo, and cover image.';

  @override
  String calculatedpriceperchapterwithdiscountCoin(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount Coin';
  }

  @override
  String get agaclarinArasindanGelenTuhaf =>
      'Ağaçların arasından gelen tuhaf sesler seni korkutuyor. Ne yapacaksın?';

  @override
  String get kesfetCodex => 'Keşfet - Codex';

  @override
  String get cevriliyor => 'Çevriliyor...';

  @override
  String rawcoinsearnedCoins(Object rawCoins, Object rawCoinsEarned,
      Object rawCoinsMoedas, Object rawCoinsVerdiente) {
    return '$rawCoinsEarned Coins';
  }

  @override
  String fiyatCurrencysym1(String currencySym) {
    return 'Fiyat ($currencySym)';
  }

  @override
  String get grossCoins => 'Gross Coins';

  @override
  String get linkDeRedefinicoEnviado =>
      'Link de redefinição enviado para email. Verifique o spam.';

  @override
  String get sevdikleriyleHuzurluBirYasamla =>
      'Sevdikleriyle huzurlu bir yaşamla';

  @override
  String get immersifKaydirma => 'İmmersif Kaydırma';

  @override
  String get platformPayi30 => 'Platform Payı (%30)';

  @override
  String vcurrentversionVlatestversion(
      String currentVersion, String latestVersion) {
    return 'v$currentVersion → v$latestVersion';
  }

  @override
  String l10nfirstappearanceFirstappearance(
      Object firstAppearance, Object l10n) {
    return '$l10n.firstAppearance: $firstAppearance';
  }

  @override
  String get issizSahil => 'Issız Sahil';

  @override
  String profilepiccurrentuserid(Object currentUserId) {
    return 'profile_pic_$currentUserId';
  }

  @override
  String get kagit => '📄 Kağıt';

  @override
  String get ozetHizliAksiyon => 'Özet & Hızlı Aksiyon';

  @override
  String get profilEkraninizda => 'Profil ekranınızda';

  @override
  String get enCokBegeniAlan => 'EN ÇOK BEĞENİ ALAN YAZARLAR';

  @override
  String hivecacheservicekeyprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyProfile$currentUserId';
  }

  @override
  String get topluMesaj => 'Toplu Mesaj';

  @override
  String get ask => '#aşk';

  @override
  String titleYonetCodex(Object title, Object titolo) {
    return '$title - Yönet - Codex';
  }

  @override
  String get silindi => ']!) (Silindi)';

  @override
  String get etkilesim => 'ETKİLEŞİM';

  @override
  String valtrimKesfetCodex(Object val) {
    return '$val.trim() - Keşfet - Codex';
  }

  @override
  String get matchprofile => 'matchProfile';

  @override
  String get yayinlanmisBirHikayenizBulunmuyor =>
      'Yayınlanmış bir hikayeniz bulunmuyor. Bağımsız olarak da Cody';

  @override
  String get butonunuKullanarakDilediginizYazari =>
      'butonunu kullanarak dilediğiniz yazarı davet edebilirsiniz.';

  @override
  String get platformOzeti => 'PLATFORM ÖZETİ';

  @override
  String get sessizOkumaOdasiSilent => 'Sessiz Okuma Odası (Silent Lounge)';

  @override
  String merhabaBenCharacternameBu(Object characterName) {
    return 'Merhaba, ben $characterName. Bu benim sesim.';
  }

  @override
  String get profilAyarlarDilBolumunden =>
      'Profil > Ayarlar > Dil bölümünden uygulama dilini Türkçe, İngilizce veya diğer desteklenen diller arasında değiştirebilirsiniz.';

  @override
  String get kesifAkisi => 'Keşif Akışı';

  @override
  String get str14GunlukOkumaGrafigi => '14 Günlük Okuma Grafiği';

  @override
  String get marsGunlukleri => 'Mars Günlükleri';

  @override
  String get ruscaRu => 'Rusça (RU)';

  @override
  String get str2534Yas => '25 - 34 Yaş';

  @override
  String get sikSorulanSorular => 'Sık Sorulan Sorular';

  @override
  String get sicakKumlarVeUcsuz =>
      'Sıcak kumlar ve uçsuz bucaksız deniz... Ufukta bir karaltı var.';

  @override
  String get toplamOkunma => 'Toplam Okunma';

  @override
  String genderprofiledata(Object profileData) {
    return '- gender=$profileData![';
  }

  @override
  String get yazaraAboneOlabilmekIcin =>
      'Yazara abone olabilmek için lütfen Codex mobil uygulaması üzerinden abone olunuz.';

  @override
  String get tiktokKullaniciAdi => 'TikTok Kullanıcı Adı';

  @override
  String get kapali => 'Kapalı';

  @override
  String get kapakResmiIcin169 =>
      'Kapak resmi için 16:9 oranında (Geniş Ekran) yüksek çözünürlüklü bir görsel seçmeniz önerilir (Örn: 1920x1080px).';

  @override
  String get emelKadin => 'Emel (Kadın)';

  @override
  String get esyazar => 'Eş-Yazar';

  @override
  String get profilepic => 'profilePic';

  @override
  String failedToUpdateUser(Object e) {
    return 'Failed to update user counter in CompleteProfileScreen: $e';
  }

  @override
  String get onYourProfileScreen => 'On your profile screen, tap';

  @override
  String akisOnerisiOkurlarinCompletionrate(
      Object completion,
      Object completionPercentuale,
      Object completionRate,
      Object completionTasa,
      Object completionTaux,
      Object completionTaxa) {
    return 'Akış Önerisi: Okurların %$completionRate kadarı eseri sonuna kadar okudu. İlk bölümlerdeki cliffhanger (merak unsuru) oranlarını güçlendirebilirsiniz.';
  }

  @override
  String get yeniEklenenler => 'Yeni Eklenenler';

  @override
  String get insiraSeuEmailPara =>
      'Insira seu e-mail para receber um link de redefinição.';

  @override
  String get authorsCanConvertA =>
      'Authors can convert a share of coin revenue from their locked chapters into real money. In your Wallet screen, you can see your gross earnings, tax deductions, and net earnings. Once you reach the minimum threshold, you can submit a withdrawal request.';

  @override
  String get enCokYorumAlan => 'EN ÇOK YORUM ALAN YAZARLAR';

  @override
  String get abonelik => 'ABONELİK';

  @override
  String get tekrarGonderSecondss => 'Tekrar Gönder (secondss)';

  @override
  String get appleAppStoreGuvenli => 'Apple App Store Güvenli Ödeme (StoreKit)';

  @override
  String get cince => '🇨🇳 Çince (中文)';

  @override
  String tebriklerWidgetstorytitleHikayesininResmi(Object widget) {
    return 'Tebrikler! $widget.storyTitle hikayesinin resmi Melek Yatırımcısı oldunuz!';
  }

  @override
  String get okumakIcinGirisYapin => 'Okumak İçin Giriş Yapın';

  @override
  String get yayindanAl => 'Yayından Al';

  @override
  String get oglu => 'Oğlu';

  @override
  String get stratejikOyunlarOynarim => 'Stratejik oyunlar oynarım';

  @override
  String tokenHatasiE(Object e) {
    return 'Token hatası: $e';
  }

  @override
  String coins(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get herKarakterIcinFarkli =>
      'Her karakter için farklı bir ses seçin. TTS okuma sırasında diyaloglar otomatik olarak eşlenen sesle okunacak.';

  @override
  String get kizi => 'Kızı';

  @override
  String get hazirDegradeTemalari => 'Hazır Degrade Temaları';

  @override
  String paragraphslengthParagraf(Object paragraphs) {
    return '$paragraphs.length paragraf';
  }

  @override
  String kutuphaneIslemiHatasiE(Object e) {
    return 'Kütüphane işlemi hatası: $e';
  }

  @override
  String get ayarlarCodex => 'Ayarlar - Codex';

  @override
  String get eYukselterekNetGelirinizi => 'e yükselterek net gelirinizi %60';

  @override
  String get telifSecin => 'Telif seçin';

  @override
  String get anaKategori => 'Ana Kategori';

  @override
  String l10nmarathonwords(Object l10n) {
    return '$l10n.marathonWords';
  }

  @override
  String get ornekYeniBolumlere1 =>
      'Örnek: Yeni bölümlere 1 hafta erken erişim, karaktere isim verme hakkı...';

  @override
  String kurCekmeHatasiE(Object e) {
    return 'Kur çekme hatası: $e';
  }

  @override
  String platformHatasiMuzikE(Object e) {
    return 'Platform hatası (müzik): $e';
  }

  @override
  String get profilecheckwrapperInitializationTimedOut =>
      '⏳ ProfileCheckWrapper: initialization timed out after 15s';

  @override
  String get seceneginiKullaninEngellediginizKullanicilar =>
      'seçeneğini kullanın. Engellediğiniz kullanıcılar Ayarlar > Engellenen Kullanıcılar bölümünden yönetilebilir.';

  @override
  String get okunmaOrani => 'Okunma Oranı';

  @override
  String get brutKazanc => 'Brüt Kazanç';

  @override
  String get amerikaBirlesikDevletleri => 'Amerika Birleşik Devletleri';

  @override
  String get kullaniciAdinizi2Haftada =>
      'Kullanıcı adınızı 2 haftada bir değiştirebilirsiniz. Eski adınızı 2 hafta içinde geri alabilirsiniz.';

  @override
  String get cormorantGaramond => 'Cormorant Garamond';

  @override
  String bildirimServisiHatasiE(Object e) {
    return 'Bildirim servisi hatası: $e';
  }

  @override
  String get epostaBasariylaDogrulandi => 'E-posta başarıyla doğrulandı!';

  @override
  String get kufur2 => 'küfür2';

  @override
  String get telifHakki => 'TELİF HAKKI';

  @override
  String get konumSehir => 'Konum / Şehir';

  @override
  String get gorselYuklenemedi => 'Görsel Yüklenemedi';

  @override
  String get henuzYayinlanmisVeyaKayitli =>
      'Henüz yayınlanmış veya kayıtlı bir bölüm yok';

  @override
  String completeprofilescreenCheckRequirementsFailed(Object e) {
    return '⏳ CompleteProfileScreen: check requirements failed or timed out: $e';
  }

  @override
  String get tartismalarCodex => 'Tartışmalar - Codex';

  @override
  String get yazarlikAraclari => 'YAZARLIK ARAÇLARI';

  @override
  String get kapi => 'Kapı';

  @override
  String get birArkadasinSeniHayal =>
      'Bir arkadaşın seni hayal kırıklığına uğrattı. Ne yaparsın?';

  @override
  String get okurunSecimineGoreVaracagi =>
      'Okurun seçimine göre varacağı 2 farklı sonu yaz.';

  @override
  String get coinSales => 'Coin & Sales';

  @override
  String get ucretsizEser => 'Ücretsiz Eser';

  @override
  String hataOlustuE1(Object e) {
    return 'Hata oluştu: $e';
  }

  @override
  String get dahaSonraTekrarGorusmek => 'Daha sonra tekrar görüşmek üzere! 👋';

  @override
  String get iletisim => 'İletişim';

  @override
  String fotografYuklemeHatasiE(Object e) {
    return 'Fotoğraf yükleme hatası: $e';
  }

  @override
  String get telifHakkiLisansi => 'Telif Hakkı Lisansı';

  @override
  String get muzikBittiVeDurdu => 'Müzik bitti ve durdu.';

  @override
  String get altMenudeki => 'Alt menüdeki';

  @override
  String heropremiumstoryid(Object historia, Object storia, Object story) {
    return 'hero_premium_$story.id';
  }

  @override
  String get linkZumZurucksetzenAn =>
      'Link zum Zurücksetzen an email gesendet. Bitte Spam-Ordner prüfen.';

  @override
  String get bilinmeyenKullanici => 'Bilinmeyen Kullanıcı';

  @override
  String get seninleEtkilesimeGecti => 'seninle etkileşime geçti';

  @override
  String tarihformatdatedata1(Object formatDate) {
    return 'TARİH: $formatDate(data[';
  }

  @override
  String get str1317Yas => '13 - 17 Yaş';

  @override
  String get butonunaTiklayarakHikayeyiKutuphanenize =>
      'butonuna tıklayarak hikayeyi kütüphanenize ekleyebilirsiniz. Kütüphaneniz iki bölümden oluşur: Okuma Listesi (kaydettiğiniz hikayeler) ve İndirilenler (çevrimdışı okuma için indirdiğiniz hikayeler).';

  @override
  String get paraCekmeTalepleri => 'Para Çekme Talepleri';

  @override
  String get silver1 => 'Silver';

  @override
  String get basliksiz => 'BAŞLIKSIZ';

  @override
  String get enCokBegenilenler => 'EN ÇOK BEĞENİLENLER';

  @override
  String magazaHatasiResponseerror(Object response) {
    return 'Mağaza hatası: $response.error';
  }

  @override
  String get tanitimlar => '🎬 Tanıtımlar';

  @override
  String get ortakYazarAraEkle => 'Ortak Yazar Ara & Ekle';

  @override
  String get yazarlikStudyosu => 'Yazarlık Stüdyosu';

  @override
  String get durumuDiplomatikCozmeyeCalisirim =>
      'Durumu diplomatik çözmeye çalışırım';

  @override
  String get ozelLinkBasligi => 'Özel Link Başlığı';

  @override
  String get okuyucuReaksiyonlariDuygu => 'OKUYUCU REAKSİYONLARI (DUYGU)';

  @override
  String profileInitErrorE(Object e) {
    return 'Profile init error: $e';
  }

  @override
  String get sponsorlukIslemiTamamlanamadiYetersiz =>
      'Sponsorluk işlemi tamamlanamadı. Yetersiz bakiye olabilir.';

  @override
  String get hikayeyiYayinla => 'Hikayeyi Yayınla';

  @override
  String durdurmaHatasiE(Object e) {
    return 'Durdurma hatası: $e';
  }

  @override
  String get yazarTavsiyesi => 'Yazar Tavsiyesi';

  @override
  String get henuzBirOrtakYazar => 'Henüz bir ortak yazar eklenmedi.';

  @override
  String get abonelikAppStoreUzerinden =>
      'Abonelik App Store üzerinden yönetilir. Süre bitiminden en az 24 saat önce iptal edilmezse otomatik olarak yenilenir.';

  @override
  String get maraton => 'Maraton';

  @override
  String get characterdescription => 'characterDescription';

  @override
  String get karakterEskiSatoyaGirmeli =>
      'Karakter eski şatoya girmeli mi, yoksa ormana mı kaçmalı?';

  @override
  String get ilkMesajiGondererekSohbeti =>
      'İlk mesajı göndererek sohbeti başlatın!';

  @override
  String get uykudanOnceSurukleyiciGizem =>
      'Uykudan önce sürükleyici gizem & gerilim hikayeleri';

  @override
  String get yayinlananHikayeler => 'Yayınlanan Hikayeler';

  @override
  String get newprofileimage => 'newProfileImage';

  @override
  String adimcurrentstep13(Object currentStep) {
    return 'Adım $currentStep + 1 / 3';
  }

  @override
  String get seceneginiKullaninAlintinizHikaye =>
      'seçeneğini kullanın. Alıntınız hikaye kapağıyla birlikte şık bir görsel olarak oluşturulur ve sosyal medyada paylaşabilirsiniz.';

  @override
  String get cokDilliDuyuruSistemi => 'Çok Dilli Duyuru Sistemi';

  @override
  String get okumaDeneyiminiziBirUst =>
      'Okuma deneyiminizi bir üst seviyeye taşıyın';

  @override
  String storiesHikayefmtfollowersTakipci(Object fmt, Object stories) {
    return '$stories Hikaye • $fmt(followers) Takipçi';
  }

  @override
  String get hizliAtlanan => '⚡ Hızlı Atlanan';

  @override
  String get profilCodex => 'Profil - Codex';

  @override
  String get estetikOkumaTemalariPastel =>
      'Estetik Okuma Temaları & Pastel Modlar';

  @override
  String usernameprofiledata(Object profileData) {
    return '- username=$profileData![';
  }

  @override
  String get eserUcretlendirmeAyarlari => 'Eser Ücretlendirme Ayarları';

  @override
  String get askinBinbirTonu => 'Aşkın Binbir Tonu';

  @override
  String get fransizcaFr => 'Fransızca (FR)';

  @override
  String get kaldir => 'Kaldır';

  @override
  String selectedlanguageVitrindekiKitapSayisi(String lang, int count) {
    return '[$lang] Vitrin: $count / 5';
  }

  @override
  String get premiumprovider => 'premiumProvider';

  @override
  String get secenekA => 'Seçenek A';

  @override
  String get incele => 'İncele';

  @override
  String get enviamosUmLinkDe =>
      'Enviamos um link de verificação para email. Verifique sua caixa de entrada (e pasta de spam) e clique no link.';

  @override
  String get tartismalarToplulukUyelerininHikayeler =>
      'Tartışmalar, topluluk üyelerinin hikayeler hakkında veya genel konularda gönderi paylaşabildiği bir forum alanıdır. Gönderi oluşturabilir, yorum yapabilir, beğenebilir ve başkalarının gönderilerine katılabilirsiniz.';

  @override
  String get haftaninEnIyileri => 'HAFTANIN EN İYİLERİ';

  @override
  String get acikTema => 'Açık Tema';

  @override
  String get turkiye => 'Türkiye';

  @override
  String get sesli => 'SESLİ';

  @override
  String get tuzagaDustugunuSanmistinAma =>
      'Tuzağa düştüğünü sanmıştın ama kendini gelişmiş bir yer altı şehrinde buldun...';

  @override
  String get ispremiumonly => 'isPremiumOnly';

  @override
  String get enAktifAksam => 'En Aktif: Akşam';

  @override
  String get gezinmekIcinYonTuslari => 'Gezinmek için Yön Tuşları / Boşluk';

  @override
  String get narrationBasariylaYuklendi => 'Narration başarıyla yüklendi!';

  @override
  String userprofilescurrentuseriddatetimenowmillisecondssinceepochjpg(
      Object DateTime, Object currentUserId_) {
    return 'user_profiles/$currentUserId_$DateTime.now().millisecondsSinceEpoch.jpg';
  }

  @override
  String gorselSecmeHatasiE(Object e) {
    return 'Görsel seçme hatası: $e';
  }

  @override
  String get topluSistemMesaji1 => 'TOPLU SİSTEM MESAJI';

  @override
  String paragraphslastactiveparagraphdropoffs(Object lastActiveParagraph) {
    return 'paragraphs.$lastActiveParagraph.dropOffs';
  }

  @override
  String get zamanyolculugu => 'ZamanYolculuğu';

  @override
  String configDinlemeHatasiE(Object e) {
    return 'Config dinleme hatası: $e';
  }

  @override
  String markerEklendiformattimerecordingseconds(Object formatTime) {
    return 'Marker eklendi: $formatTime(_recordingSeconds)';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningLoading =>
      '🎨 [DIAGNOSTIC] ProfileCheckWrapper -> Returning Loading Scaffold';

  @override
  String get kullaniciDilDagilimi => '🌐 KULLANICI DİL DAĞILIMI';

  @override
  String get hikayeninBirSonrakiBolumunde =>
      'Hikayenin bir sonraki bölümünde ne olsun?';

  @override
  String get yazarAbonelikSistemineKatilip =>
      'Yazar abonelik sistemine katılıp okuyucularınızdan destek almak için başvurunuzu gönderebilirsiniz. Başvurunuz yöneticiler tarafından incelenecektir.';

  @override
  String get bagimsizCody => 'Bağımsız Cody';

  @override
  String konumHatasiE(Object e) {
    return 'Konum hatası: $e';
  }

  @override
  String get isiHaritasiIcinHenuz =>
      'Isı haritası için henüz yayınlanmış bir bölüm bulunmuyor.';

  @override
  String get sifreSifirlamaBaglantisiEmail =>
      'Şifre sıfırlama bağlantısı email adresine gönderildi. Gelen kutunuzu ve gereksiz (spam) klasörünüzü kontrol edin.';

  @override
  String get yazmayaDevamEtmekIcin => 'Yazmaya devam etmek için tıklayın';

  @override
  String get yorumunuBegendi => ' yorumunu beğendi.';

  @override
  String get studyoAraclari => 'Stüdyo Araçları';

  @override
  String get karanlikYaklasiyorHazirlikliOlmalisin =>
      'Karanlık yaklaşıyor, hazırlıklı olmalısın.';

  @override
  String get turkce => '🇹🇷 Türkçe';

  @override
  String get yeniKoleksiyonOlustur => 'Yeni Koleksiyon Oluştur';

  @override
  String get tebriklerOrmaninDerinliklerindeKayip =>
      'Tebrikler! Ormanın derinliklerinde kayıp hazineyi buldun ve zengin oldun.';

  @override
  String get yazarAbonesi => 'YAZAR ABONESİ';

  @override
  String get engellemekIstediginizKullanicininProfil =>
      'Engellemek istediğiniz kullanıcının profil sayfasına gidin ve menüden';

  @override
  String get ozelLinkUrl => 'Özel Link URL';

  @override
  String kutuphaneKontrolHatasiE(Object e) {
    return 'Kütüphane kontrol hatası: $e';
  }

  @override
  String get str1Bolum1 => '1. Bölüm';

  @override
  String get firebaseBaslatilamadiAuthAtlaniyor =>
      'Firebase başlatılamadı - Auth atlanıyor';

  @override
  String gonderiniAlintiladiContent(Object content) {
    return '] gönderini alıntıladı: $content';
  }

  @override
  String get arabulucuHerkesMutluOlsun => 'Arabulucu — herkes mutlu olsun';

  @override
  String get turkceAhmetemel => 'Türkçe (Ahmet/Emel)';

  @override
  String get codexKullanimKosullariVe =>
      'Codex kullanım koşulları ve topluluk kuralları.';

  @override
  String get coinGelir => 'Coin & Gelir';

  @override
  String get devamEtmekIcinRecord => 'Devam etmek için Record\\';

  @override
  String get hazirlaniyor => 'Hazırlanıyor...';

  @override
  String get moderasyonBasvuru => 'MODERASYON & BAŞVURU';

  @override
  String get codexAiLetsYou =>
      'Codex AI lets you chat with story characters using artificial intelligence. The AI model (Codex AI 2B) runs entirely on your device, requires no internet, and your data never leaves your phone. Access character chat from the story detail page.';

  @override
  String get iniKesfet => 'ını Keşfet';

  @override
  String get platformIstatistikleri => 'Platform İstatistikleri';

  @override
  String get charactername => 'characterName';

  @override
  String get hesabiniziKaliciOlarakSilin =>
      'Hesabınızı kalıcı olarak silin. Bu işlem geri alınamaz.';

  @override
  String get sadeceAbonelerIcin => 'Sadece Aboneler İçin';

  @override
  String get buyuBilgiGuctur => 'Büyü — bilgi güçtür';

  @override
  String get originalSerisiHikayelerindeBazi =>
      'Original serisi hikayelerinde bazı bölümler kilitli olabilir. Bu bölümleri coin harcayarak açabilirsiniz. Bir kilitli bölüme tıkladığınızda gerekli coin miktarı gösterilir. Yeterli bakiyeniz yoksa Coin Mağazası\\';

  @override
  String get ilgiAlanlariTurler => 'İlgi Alanları & Türler';

  @override
  String get ozelAbonelikSistemiIle =>
      'Özel abonelik sistemi ile gelir elde etmeye başlayın.';

  @override
  String storytitleCodexIleOlusturuldu(Object storyTitle) {
    return '📖 $storyTitle — Codex ile oluşturuldu';
  }

  @override
  String toplamSortedentrieslengthFarkliDil(Object sortedEntries) {
    return 'Toplam $sortedEntries.length Farklı Dil';
  }

  @override
  String get firstappearance => 'firstAppearance';

  @override
  String get kalabaliklaraIlhamVerdigini => 'Kalabalıklara ilham verdiğini';

  @override
  String get toplamOkunma1 => 'TOPLAM OKUNMA';

  @override
  String get secenekEklenmemisYolKesik => 'Seçenek Eklenmemiş (Yol Kesik)';

  @override
  String get oGeceSokakLambalari1 =>
      'O gece sokak lambaları hiç sönmedi. Ama karanlık her zamankinden daha keskindi.';

  @override
  String get ask1 => 'Aşk';

  @override
  String get hikayenizeCarpiciBirIsim => 'Hikayenize çarpıcı bir isim verin';

  @override
  String usernameIcinOzelMesaj(Object userName) {
    return '$userName İÇİN ÖZEL MESAJ';
  }

  @override
  String get henuzBirBolumYok => 'Henüz bir bölüm yok';

  @override
  String l10narabic(Object l10n) {
    return '🇸🇦 $l10n.arabic';
  }

  @override
  String get mesajlarCodex => 'Mesajlar - Codex';

  @override
  String get kullaniciAdiHandle => 'Kullanıcı Adı (@handle)';

  @override
  String get appStoreUzerinden => 'App Store üzerinden';

  @override
  String get anaKarakterler => 'ANA KARAKTERLER';

  @override
  String selectedgiftcostCoin(Object selectedGift) {
    return '$selectedGift!.cost Coin';
  }

  @override
  String get baslik => 'BAŞLIK *';

  @override
  String yazarSonrakiBolumuEn(Object poll) {
    return 'Yazar sonraki bölümü en çok oy alan seçeneğe göre yazacak! ($poll.totalVotes oy kullanıldı)';
  }

  @override
  String get efektlerUygulaniyor => 'Efektler uygulanıyor...';

  @override
  String get muzikManuelOlarakDurduruldu => 'Müzik manuel olarak durduruldu.';

  @override
  String get okuyuculariCezbedecekKisaBir =>
      'Okuyucuları cezbedecek kısa bir açıklama yazın. Bu, hikayenizin vitrin metnidir...';

  @override
  String get hikayeTaslagaAlindi => 'Hikaye taslağa alındı';

  @override
  String hataEmessage(Object e) {
    return 'Hata: $e.message';
  }

  @override
  String get motorBaslatilamadi => '(Motor başlatılamadı)';

  @override
  String get icgudumeGuvenirim => 'İçgüdüme güvenirim';

  @override
  String coincostCoinIleKilidi(Object coinCost) {
    return '$coinCost Coin ile Kilidi Aç';
  }

  @override
  String get kahramaninZihninden => 'KAHRAMANIN ZİHNİNDEN';

  @override
  String get enCokOkunanlar => 'EN ÇOK OKUNANLAR';

  @override
  String get birKullanici => 'Bir kullanıcı';

  @override
  String get evetYazarOlarakBolumlerinize =>
      'Evet! Yazar olarak bölümlerinize ses notu ekleyebilirsiniz. Okuyucular bölümü okurken yazarın ses notunu dinleyebilirler. Bu özellik okuyucu-yazar bağını güçlendirir.';

  @override
  String get fransizcaFrancais => '🇫🇷 Fransızca (Français)';

  @override
  String configYuklemeHatasiE(Object e) {
    return 'Config yükleme hatası: $e';
  }

  @override
  String get populerYazarlar => 'Popüler Yazarlar';

  @override
  String get yeniKurgulariniYazBolumlerini =>
      'Yeni kurgularını yaz, bölümlerini yönet ve okuyucu kitleni büyüt.';

  @override
  String yorumHatasiE(Object e) {
    return 'Yorum hatası: $e';
  }

  @override
  String get tutkuluAsklarUnutulmazKarsilasmalar =>
      'Tutkulu aşklar, unutulmaz karşılaşmalar ve yoğun duygular';

  @override
  String get premiumOnly => 'Premium Only';

  @override
  String get seniEnIyiTanimlayan => 'Seni en iyi tanımlayan özellik hangisi?';

  @override
  String get uyeliginizAktif => 'Üyeliğiniz Aktif';

  @override
  String get cografiKonum => 'COĞRAFİ KONUM';

  @override
  String get kararNoktasi => 'KARAR NOKTASI';

  @override
  String get example1WeekEarly =>
      'Example: 1 week early access to chapters, character naming rights...';

  @override
  String get mesajlasmayaBaslamakVeyaYeni =>
      'Mesajlaşmaya başlamak veya yeni bir görüşme açmak için sol paneli kullanın.';

  @override
  String get editorunVitrini => 'EDİTÖRÜN VİTRİNİ';

  @override
  String get paylastiginBirSeyiBegendi => 'paylaştığın bir şeyi beğendi';

  @override
  String get buKullaniciylaEtkilesimeGecemezsiniz =>
      'Bu kullanıcıyla etkileşime geçemezsiniz.';

  @override
  String get str0Coin => '] ?? 0 COIN';

  @override
  String countKullaniciPercentagetostringasfixed1(
      Object conta, Object contar, Object count, Object percentage) {
    return '$count kullanıcı (%$percentage.toStringAsFixed(1))';
  }

  @override
  String get yardimCagir => 'Yardım çağır';

  @override
  String get buyuluKralliklarEjderhalarVe =>
      'Büyülü krallıklar, ejderhalar ve efsanevi yolculuklar';

  @override
  String get bolumBitirmeOrani => 'Bölüm Bitirme Oranı';

  @override
  String get yetersiz => 'YETERSİZ';

  @override
  String get alintiBegeni => 'Alıntı / Beğeni';

  @override
  String get sonAktiviteler => 'SON AKTİVİTELER';

  @override
  String get codexOrijinal => 'CODEX ORİJİNAL';

  @override
  String get ingiltere => 'İngiltere';

  @override
  String get dogrulanmisYazarRozetiAlarak =>
      'Doğrulanmış yazar rozeti alarak güvenilirliğinizi artırın.';

  @override
  String get gunlukOkuma => 'Günlük Okuma';

  @override
  String get kullanicilariUygulamayaCekmekIcin =>
      'Kullanıcıları uygulamaya çekmek için emojili, ilgi çekici bildirimler gönderin.';

  @override
  String get bolumSonunaOkuyucularinOy =>
      'Bölüm sonuna okuyucuların oy verebileceği bir anket ekleyin.';

  @override
  String metinCikarmaHatasiE(Object e) {
    return 'Metin çıkarma hatası: $e';
  }

  @override
  String cikisHatasiE(Object e) {
    return 'Çıkış hatası: $e';
  }

  @override
  String get yasDagilimi => '🎂 YAŞ DAĞILIMI';

  @override
  String gelirOnerisiDonusumOraniniz(Object conversionRate) {
    return 'Gelir Önerisi: Dönüşüm oranınız %$conversionRate.toStringAsFixed(1) seviyesinde! Bölüm başı Coin bedelini 5';
  }

  @override
  String premiumStatusCheckFailed(Object e) {
    return 'Premium status check failed: $e';
  }

  @override
  String get cinsiyetDagilimi1 => '👥 CİNSİYET DAĞILIMI';

  @override
  String get birKullanici1 => 'Bir Kullanıcı';

  @override
  String get henuzBirMesajlasmaGecmisi => 'Henüz bir mesajlaşma geçmişi yok.';

  @override
  String fcmListenerHatasiE(Object e) {
    return 'FCM listener hatası: $e';
  }

  @override
  String get normalBolumUcreti => 'Normal Bölüm Ücreti';

  @override
  String get hikayeAciklamasiHenuzEklenmemis =>
      'Hikaye açıklaması henüz eklenmemiş.';

  @override
  String get sesNetlestirme => 'Ses Netleştirme';

  @override
  String kapakResmiSecmeHatasi(Object e) {
    return 'Kapak resmi seçme hatası: $e';
  }

  @override
  String selectedcollectionslengthKoleksiyonaEkle(Object selectedCollections) {
    return '$selectedCollections.length Koleksiyona Ekle';
  }

  @override
  String widgetgiftnameGonderildi(Object widget) {
    return '$widget.gift.name Gönderildi!';
  }

  @override
  String get seviyeAtladin => 'SEVİYE ATLADIN! 🎉';

  @override
  String get birGruptaHangiRolu => 'Bir grupta hangi rolü üstlenirsin?';

  @override
  String get finansMagaza => 'FİNANS & MAĞAZA';

  @override
  String get sagUstMenudekiCekmece1 =>
      'Sağ üst menüdeki çekmece menüsünden tema değiştirme anahtarını kullanarak Gece Modu ve Gündüz Modu arasında geçiş yapabilirsiniz.';

  @override
  String get enCokTakipciliYazarlar => 'EN ÇOK TAKİPÇİLİ YAZARLAR';

  @override
  String
      applocalizationsofcontextparagraphParagraphindex1Applocalizationsofcontextvoicenoteslabel(
          Object AppLocalizations, Object paragraphIndex) {
    return '$AppLocalizations.of(context)!.paragraph $paragraphIndex! + 1 - $AppLocalizations.of(context)!.voiceNotesLabel';
  }

  @override
  String get bolumunuHediyeEtti => 'bölümünü hediye etti!';

  @override
  String get firtinaHerSeyiYok =>
      'Fırtına her şeyi yok etti. Artık bu adanın yeni hükümdarı sensin...';

  @override
  String buHarikaInteraktifHikayeyi(Object storyTitle) {
    return 'Bu harika interaktif hikayeyi Codex uygulamasında oku: $storyTitle';
  }

  @override
  String get akisKayip => 'Akış & Kayıp';

  @override
  String trendGetirmeHatasiE(Object e) {
    return 'Trend Getirme Hatası: $e';
  }

  @override
  String get henuzBirBiyografiEklenmemis => 'Henüz bir biyografi eklenmemiş.';

  @override
  String get coinprice => 'coinPrice';

  @override
  String get sonYildizGemisi => 'Son Yıldız Gemisi';

  @override
  String get iyiBirBaslikVe =>
      'İyi bir başlık ve özet, okuyucunuzu %60 daha fazla çeker. Kısa ve merak uyandırıcı yazın.';

  @override
  String get profileimg => 'profileImg';

  @override
  String get ozgurluk => 'Özgürlük';

  @override
  String get cikarsanizKaydinizSilinecekEmin =>
      'Çıkarsanız kaydınız silinecek. Emin misiniz?';

  @override
  String get profilinizdeVeYorumlarinizdaOzel =>
      'Profilinizde ve yorumlarınızda özel premium rozeti görünür.';

  @override
  String get isvicre => 'İsviçre';

  @override
  String bolumDocid(Object doc) {
    return 'Bölüm $doc.id';
  }

  @override
  String get enCokYorumlananlar => 'EN ÇOK YORUMLANANLAR';

  @override
  String get kizilGezegendeYasaminIlk =>
      'Kızıl gezegende yaşamın ilk adımları.';

  @override
  String get azaz09cgiosucgiosu => '#[a-zA-Z0-9çğıöşüÇĞİÖŞÜ]+';

  @override
  String chatOlusturmaHatasiE(Object e) {
    return 'Chat oluşturma hatası: $e';
  }

  @override
  String get buBolgeHakkindaHenuz =>
      'Bu bölge hakkında henüz detaylı bir kronik veya açıklama girilmemiş.';

  @override
  String get yukle => 'Yükle';

  @override
  String get efsaneOlarakHatirlananBir =>
      'Efsane olarak hatırlanan bir kahramanla';

  @override
  String get hataOlustu1 => 'Hata oluştu:';

  @override
  String get sifirdanBaslayabilirVeyaHazir =>
      'Sıfırdan başlayabilir veya hazır şablonumuzu kullanarak saniyeler içinde hikayenizi kurabilirsiniz.';

  @override
  String get girisYapKayitOl => 'Giriş Yap / Kayıt Ol';

  @override
  String onPlandaMesajAlindi(Object message) {
    return 'Ön planda mesaj alındı: $message.notification?.title';
  }

  @override
  String get odayiYenidenAdlandir => 'Odayı Yeniden Adlandır';

  @override
  String get onemliBilgilendirme => '⚠️ ÖNEMLİ BİLGİLENDİRME';

  @override
  String get isimsizDugum => 'İsimsiz Düğüm';

  @override
  String diffindays30AyOnce(Object diff) {
    return '$diff.inDays ~/ 30 ay önce';
  }

  @override
  String get hesapSifreniziGuvenliBir =>
      'Hesap şifrenizi güvenli bir şekilde güncelleyin.';

  @override
  String get henuzOkumaGecmisinizYoknbir =>
      'Henüz okuma geçmişiniz yok.\\nBir hikaye okumaya başlayın!';

  @override
  String bolumI11(Object i) {
    return 'Bölüm $i + 1';
  }

  @override
  String get riskliTerkNoktasi => 'RİSKLİ TERK NOKTASI';

  @override
  String get gizliGucSessizceHallederim => 'Gizli güç — sessizce hallederim';

  @override
  String get gozleriniActigindaKendiniTanimadigin =>
      'Gözlerini açtığında kendini tanımadığın bir adada buldun. Önünde iki yol var...';

  @override
  String hosGeldinUsername(String userName) {
    return 'Hoş Geldin, $userName';
  }

  @override
  String googleGirisHatasiE(Object e) {
    return 'Google Giriş Hatası: $e';
  }

  @override
  String get cikVeSil => 'Çık ve Sil';

  @override
  String get codexIkiAnaHikaye =>
      'Codex iki ana hikaye formatı sunar:\\n\\n• Normal Hikaye: Geleneksel kitap tarzında bölümler yazma.\\n• Sohbet Hikayesi: Mesajlaşma formatında hikaye anlatma (WhatsApp tarzı diyalog).\\n\\nHer iki formatta da bölüm ekleme, düzenleme ve yayınlama yapabilirsiniz.';

  @override
  String get codexPremiumMonthlySubscription =>
      'Codex Premium monthly subscription provides:\\n\\n• Ad-free experience\\n• 45 Codex Coins every month\\n• Exclusive premium badge on your profile and comments\\n\\nSubscription is managed through Google Play.';

  @override
  String get twitterXKullaniciAdi => 'Twitter / X Kullanıcı Adı';

  @override
  String get bolumSayisi => 'Bölüm Sayısı';

  @override
  String get kitaplikta => 'Kitaplıkta';

  @override
  String get okurunYapabilecegi2Farkli =>
      'Okurun yapabileceği 2 farklı kararı düzenle.';

  @override
  String get yazarOnaylariMaviTik => 'Yazar Onayları (Mavi Tik)';

  @override
  String get yayinlananHikaye => 'YAYINLANAN HİKAYE';

  @override
  String get uygulamayiAcanKullanicilaraOzel =>
      'Uygulamayı açan kullanıcılara özel duyuru göstermek için yukarıdaki';

  @override
  String get yayinlaniyor => 'Yayınlanıyor...';

  @override
  String priceCoinay(Object precio, Object preis, Object prezzo, Object price) {
    return '$price Coin/ay';
  }

  @override
  String get farkliHesaplaGirisYap => 'Farklı Hesapla Giriş Yap / Çıkış Yap';

  @override
  String get buMesajPlatformdakiIstisnasiz =>
      'Bu mesaj platformdaki istisnasız tüm kullanıcılara gönderilecektir. Lütfen dikkatli kullanın.';

  @override
  String get zamanDaraliyorGercegiBulabilecek =>
      'Zaman daralıyor. Gerçeği bulabilecek miyiz?';

  @override
  String get yazarStudyosu1 => 'YAZAR STÜDYOSU';

  @override
  String get secki => 'SEÇKİ';

  @override
  String get danismanPlanYaparim => 'Danışman — plan yaparım';

  @override
  String get evreninSonKiyisindaDurdugumda1 =>
      'Evrenin son kıyısında durduğumda, geriye dönüp bakacak hiçbir şey kalmamıştı. Sadece bir fısıltı ve parlayan bir anı.';

  @override
  String sesliNotYuklemeHatasi(Object e) {
    return 'Sesli not yükleme hatası: $e';
  }

  @override
  String get herTurluSoruVe => 'Her türlü soru ve öneriniz için';

  @override
  String get sessizOdadakiOkurlarlaSenkronize =>
      'Sessiz odadaki okurlarla senkronize hafif yağmur & lofi ritmi';

  @override
  String get profilCodex1 => ' - Profil - Codex';

  @override
  String muzikCalmaHatasiE(Object e) {
    return 'Müzik çalma hatası: $e';
  }

  @override
  String get tapTheCommentIcon =>
      'Tap the comment icon at the bottom of the reading screen to write a comment about the chapter. You can also select a paragraph to leave an inline comment directly on that specific section.';

  @override
  String dunDateformathmformatdate(Object DateFormat) {
    return 'Dün $DateFormat.Hm().format(date)';
  }

  @override
  String get gozDinlendirmeMaviIsik =>
      '👁 Göz Dinlendirme (Mavi Işık Filtresi)';

  @override
  String get podcastTarzi => 'Podcast tarzı';

  @override
  String get tumHikayeler => 'Tüm Hikayeler';

  @override
  String get baslangic => 'Başlangıç';

  @override
  String get kararAnketiEkle => 'Karar Anketi Ekle';

  @override
  String get buttonInTheBottom =>
      'button in the bottom menu to create a new story. Add a title, cover image, category, tags, and character info. Then choose between';

  @override
  String get dileGoreBildirimGonder => 'DİLE GÖRE BİLDİRİM GÖNDER';

  @override
  String get anaSayfadaVeyaKesfet =>
      'Ana sayfada veya Keşfet bölümünde bir hikayeye tıklayın. Hikaye detay sayfasında';

  @override
  String get oGeceSokakLambalari2 =>
      'O gece sokak lambaları hiç sönmedi. Ama karanlık her zamankinden daha keskindi...';

  @override
  String get interaktif => 'İnteraktif';

  @override
  String get codexYazari => 'Codex Yazarı';

  @override
  String matchserviceSwipesOkumaHatasi(Object e) {
    return 'MatchService: Swipes okuma hatası (Kuralları kontrol edin): $e';
  }

  @override
  String get buYazaraAboneOlarak =>
      'Bu yazara abone olarak özel bölümlere, sahne arkası içeriklere ve yazar topluluğu ayrıcalıklarına erişebilirsiniz.';

  @override
  String diffinhourssOnce(Object diff) {
    return '$diff.inHourss önce';
  }

  @override
  String get comez => 'Çömez';

  @override
  String get introduceTuCorreoPara =>
      'Introduce tu correo para recibir un enlace de restablecimiento.';

  @override
  String get dileGoreBildirim => 'Dile Göre Bildirim';

  @override
  String get topluAlimdaBolumUcreti => 'Toplu Alımda Bölüm Ücreti';

  @override
  String get fotograf => 'Fotoğraf';

  @override
  String get donusumOrani => 'Dönüşüm Oranı';

  @override
  String get kategoriSecin => 'Kategori seçin';

  @override
  String get netGelirYazaraKalan => 'Net Gelir (Yazara Kalan)';

  @override
  String get sesliAnlatimaSahipBolumlerde =>
      'Sesli anlatıma sahip bölümlerde, premium bir ses oynatıcı açılır. Karaoke tarzı metin takibi, ekolayzır, yer imi ekleme, hız kontrolü, uyku zamanlayıcı ve indirme gibi özellikler sunar.';

  @override
  String get geceOkumalari => 'Gece Okumaları';

  @override
  String get ahmetYilmaz => 'Ahmet Yılmaz';

  @override
  String get anExclusiveBadgeAppears =>
      'An exclusive badge appears on your profile and comments.';

  @override
  String get profileimageurl => 'profileImageUrl';

  @override
  String get thisStoryIsFree =>
      'This story is free. Change pricing options in settings to start earning coins.';

  @override
  String get kullaniciDuzeltildi => '] kullanıcı düzeltildi.';

  @override
  String get buradaHerSeyGorundugunden =>
      'Burada her şey göründüğünden çok daha farklı...';

  @override
  String get genelBakis => 'GENEL BAKIŞ';

  @override
  String countKisi(int count) {
    return '$count kişi';
  }

  @override
  String hataE1(Object e) {
    return 'Hata: $e';
  }

  @override
  String get secenekB => 'Seçenek B';

  @override
  String get sdedidiyesordubagirdifisildadisoyledisw =>
      '»]\\s*(?:dedi|diye|sordu|bağırdı|fısıldadı|söyledi)\\s+(\\w+)';

  @override
  String get codexCoin1 => '] CODEX COIN';

  @override
  String get codexCoinsAreThe =>
      'Codex Coins are the in-app virtual currency. You can earn them by:\\n\\n• Daily login\\n• Reading stories\\n• Leaving comments\\n• Earning achievement badges\\n• Ranking high on the Leaderboard\\n\\nYou can also purchase coins from the Coin Store via Google Play.';

  @override
  String get yonetDuzenle => 'Yönet & Düzenle';

  @override
  String get sonSoruSeninHikyen => 'Son soru: Senin hikâyen nasıl bitsin?';

  @override
  String get butonunaBasarakOkumayaBaslayabilirsiniz =>
      'butonuna basarak okumaya başlayabilirsiniz. Okuma ekranında yazı boyutunu, fontunu, satır aralığını ve okuma temasını (Açık, Koyu, Sepia, Kağıt) değiştirebilirsiniz.';

  @override
  String get tamamlandi1 => 'Tamamlandı';

  @override
  String get takipciler => 'Takipçiler';

  @override
  String get dugum => 'Düğüm';

  @override
  String get kendiHikayeniYazmakToplulukla =>
      'Kendi hikayeni yazmak, toplulukla tartışmak ve daha fazlası için aramıza katıl.';

  @override
  String get premiumEserinizBulunmuyor => 'Premium Eseriniz Bulunmuyor';

  @override
  String get huzun => '#hüzün';

  @override
  String get buyukSavaslarVeZaferler => 'Büyük savaşlar ve zaferler';

  @override
  String get diagnosticProfilecheckwrapperReturningCompleteprofilescreen =>
      '🎨 [DIAGNOSTIC] ProfileCheckWrapper -> Returning CompleteProfileScreen';

  @override
  String get takipEt => 'TAKİP ET';

  @override
  String get noPremiumStoriesYet => 'No Premium Stories Yet';

  @override
  String get turkceTr => 'Türkçe (TR)';

  @override
  String get islemler => 'İşlemler';

  @override
  String get dengeliOkuma => 'DENGELİ OKUMA';

  @override
  String get gecmisinGolgeleriPesimiziBirakmiyor =>
      'Geçmişin gölgeleri peşimizi bırakmıyor...';

  @override
  String get ortKalmaSuresi => 'Ort. Kalma Süresi';

  @override
  String get kufur1 => 'küfür1';

  @override
  String bolumOptiontext(
      Object optionText, Object optionTexte, Object opzioneTesto) {
    return 'Bölüm: $optionText';
  }

  @override
  String get buYazariDestekleyerekDaha =>
      'Bu yazarı destekleyerek daha iyi hikayeler üretmesine ve yeni dünyalar yaratmasına yardımcı olun! 🌟';

  @override
  String get iniziYayinlanmisBirHikayenizle =>
      'ınızı yayınlanmış bir hikayenizle ilişkilendirin.';

  @override
  String get aktifKullanicilarGorecek => 'Aktif (Kullanıcılar görecek)';

  @override
  String activereadersOkurBuBolumde(Object activeReaders) {
    return '$activeReaders okur bu bölümde';
  }

  @override
  String queryKesfetCodex(Object query) {
    return '$query - Keşfet - Codex';
  }

  @override
  String get butonunaTiklayin => 'butonuna tıklayın.';

  @override
  String get sanaAnlatmamGerekenBuyuk =>
      'Sana anlatmam gereken büyük bir sırrım var... 🤫';

  @override
  String suAndaSeninleBirlikte(Object widget) {
    return 'Şu anda seninle birlikte $widget.readerCount kişi bu hikayeyi okuyor';
  }

  @override
  String titleTartismalarCodex(Object title) {
    return '$title - Tartışmalar - Codex';
  }

  @override
  String get channelNameOnProfile => 'Channel Name on Profile';

  @override
  String initialMessageHatasiE(Object e) {
    return 'Initial message hatası: $e';
  }

  @override
  String get gununAktifOkumaSaatleri => 'GÜNÜN AKTİF OKUMA SAATLERİ';

  @override
  String get profilimCodex => 'Profilim - Codex';

  @override
  String get secenegineTiklayarakOkudugunuzTum =>
      'seçeneğine tıklayarak okuduğunuz tüm hikayeleri, son kaldığınız bölümü ve okuma zamanınızı görebilirsiniz.';

  @override
  String get diagnosticProfilecheckwrapperReturningMainscreen =>
      '🎨 [DIAGNOSTIC] ProfileCheckWrapper -> Returning MainScreen!';

  @override
  String get bunuOkuyanlarSunuDa => 'Bunu Okuyanlar Şunu da Okudu';

  @override
  String get kullanicilarUygulamayiVeyaWeb =>
      'Kullanıcılar uygulamayı veya web sitesini açtığında karşılarına çıkacak duyuruları, sürelerini ve görüntülenme/tıklama oranlarını buradan yönetin.';

  @override
  String get banaGercektenGuveniyorMusun => 'Bana gerçekten güveniyor musun?';

  @override
  String get yazaski => 'YazAşkı';

  @override
  String get kagit1 => 'Kağıt';

  @override
  String get chaptersWithAudioNarration =>
      'Chapters with audio narration open a premium audio player featuring karaoke-style text tracking, an equalizer, bookmarking, speed control, sleep timer, and download options.';

  @override
  String get isimsizEser => 'İsimsiz Eser';

  @override
  String get henuzHikayeBulunamadi => 'Henüz hikaye bulunamadı';

  @override
  String categoryKesfetCodex(Object categoria, Object category) {
    return '$category - Keşfet - Codex';
  }

  @override
  String get gozleriniKapattigindaDuydugunSes =>
      'Gözlerini kapattığında duyduğun ses, aslında geçmişin sessiz çığlığıdır.';

  @override
  String get kullaniciYok => 'Kullanıcı yok!';

  @override
  String get str1824Yas => '18 - 24 Yaş';

  @override
  String get yorumOrani => 'Yorum Oranı';

  @override
  String get isimsizKitap => 'İsimsiz Kitap';

  @override
  String get muzikJustaudioIleBaslatildi => 'Müzik just_audio ile başlatıldı.';

  @override
  String get terkNoktasi => '🔴 Terk Noktası';

  @override
  String get italya => 'İtalya';

  @override
  String calculatedpriceperchapterwithdiscountCoins(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount Coins';
  }

  @override
  String get sistemYapilandirma => 'SİSTEM & YAPILANDIRMA';

  @override
  String diffinminutesDkOnce(Object diff) {
    return '$diff.inMinutes dk önce';
  }

  @override
  String get bosZamanlarindaNeYaparsin => 'Boş zamanlarında ne yaparsın?';

  @override
  String get ara => 'Ara...';

  @override
  String diffinhoursSaatOnce(Object diff) {
    return '$diff.inHours saat önce';
  }

  @override
  String netearnedCoins(Object netEarned, Object netMoedas) {
    return '$netEarned Coins';
  }

  @override
  String get acilisPopupDuyurulari => 'Açılış Pop-up Duyuruları';

  @override
  String get zorBirKararVermek =>
      'Zor bir karar vermek zorundasın. Ne yaparsın?';

  @override
  String get paylastiginBirSeyiBegendi1 => '] paylaştığın bir şeyi beğendi.';

  @override
  String get profilepicurl => 'profilePicUrl';

  @override
  String get satodakiGizliKapiyiAcsin => 'Şatodaki gizli kapıyı açsın';

  @override
  String get sistemMesaji => 'Sistem Mesajı';

  @override
  String get codex => 'Codex ✨';

  @override
  String get hedefDil => 'Hedef Dil';

  @override
  String get ozet => 'ÖZET';

  @override
  String get satislar => 'SATIŞLAR';

  @override
  String get odemeler => 'ÖDEMELER';

  @override
  String get magaza => 'MAĞAZA';

  @override
  String get belirtmekIstemiyorum => 'Belirtmek İstemiyorum';

  @override
  String get sohbetEt => 'Sohbet Et';

  @override
  String get begeni => 'Beğeni';

  @override
  String get yeniYanit => 'Yeni Yanıt';

  @override
  String get konumIzniReddedildi => 'Konum izni reddedildi';

  @override
  String get harikaBirHikayeYaz => 'Harika Bir Hikaye Yaz!';

  @override
  String get paylas => 'Paylaş';

  @override
  String get yolunSonuBelirsiz => 'Yolun sonu belirsiz...';

  @override
  String get paraKazanmaSatinAlmaVeSorumluluklar =>
      'Para kazanma, satın alma ve sorumluluklar';

  @override
  String get codexWrapped1 => 'Codex Wrapped';

  @override
  String get memberAddedSuccessfully => 'Member added successfully!';

  @override
  String get addMember => 'Add Member';

  @override
  String get searchByUsername => 'Search by username...';

  @override
  String get shareChannel => 'Share Channel';

  @override
  String get addMembers1 => 'Add Members';

  @override
  String get editChannel1 => 'Edit Channel';

  @override
  String get deleteChannel => 'Delete Channel';

  @override
  String get thisActionCannotBeUndone => 'This action cannot be undone';

  @override
  String get deleteChannel1 => 'Delete Channel?';

  @override
  String get leaveChannel => 'Leave Channel';

  @override
  String get youWillNoLongerReceiveMessages =>
      'You will no longer receive messages';

  @override
  String get leaveChannel1 => 'Leave Channel?';

  @override
  String get inviteOthersToJoin => 'Invite others to join';

  @override
  String get channelId => 'Channel ID';

  @override
  String get channelIdCopiedToClipboard => 'Channel ID copied to clipboard';

  @override
  String get channelOwner => 'CHANNEL OWNER';

  @override
  String get roomManagement => 'ROOM MANAGEMENT';

  @override
  String get changePassword1 => 'Change Password';

  @override
  String get detayPaneli => 'Detay Paneli';

  @override
  String get dilLanguage => 'Dil / Language';

  @override
  String get hedefDil1 => 'Hedef Dil:';

  @override
  String get sistemiOnar => 'Sistemi Onar';

  @override
  String get okuyucularinDikkatiniCekecekVurucuBirCumle =>
      'Okuyucuların dikkatini çekecek vurucu bir cümle veya alıntı yazın.';

  @override
  String get kisaBirAltNotVeyaBaglam =>
      'Kısa bir alt not veya bağlam ekleyebilirsiniz.';

  @override
  String get ozelBirArkaPlanFotografiYukleyin =>
      'Özel bir arka plan fotoğrafı yükleyin veya renk degradelerini özelleştirin.';

  @override
  String get hikayenizeCarpiciBirIsimVerin =>
      'Hikayenize çarpıcı bir isim verin';

  @override
  String get buHikayeninTelifHaklariBanaAittir =>
      'Bu hikayenin telif hakları bana aittir.';

  @override
  String get buHikayeYetiskinIcerikBarindirir =>
      'Bu hikaye yetişkin içerik barındırır.';

  @override
  String get codexOriginals1 => 'Codex Originals';

  @override
  String get toplulugunEnCokOkuduguVeKonustugu =>
      'Topluluğun en çok okuduğu ve konuştuğu hikayeler';

  @override
  String get enCokOkunan10Hikaye => 'En Çok Okunan 10 Hikaye';

  @override
  String get buyuMaceraOkulVeSurukleyiciEvrenler =>
      'Büyü, macera, okul ve sürükleyici evrenler';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyenGizliInciler =>
      'Yüksek puanlı, keşfedilmeyi bekleyen gizli inciler';

  @override
  String get hesapGuvenligiVeKullaniciTercihleriniziYonetin =>
      'Hesap güvenliği ve kullanıcı tercihlerinizi yönetin.';

  @override
  String get eserlerinizdenKazancEldeEdinYazarStatunuzu =>
      'Eserlerinizden kazanç elde edin, yazar statünüzü yükseltin ve etkinliklere katılın.';

  @override
  String get toplulukEtkinlikler => 'Topluluk & Etkinlikler';

  @override
  String get platformKurallariKullanimKosullariVeGizlilik =>
      'Platform kuralları, kullanım koşulları ve gizlilik politikaları.';

  @override
  String get sistemYonetimiModerasyonFinansVeVitrin =>
      'Sistem yönetimi, moderasyon, finans ve vitrin araçlarına erişin.';

  @override
  String get kutuphane => 'Kütüphane';

  @override
  String get romanVeyaOykuKurgusuOlusturun =>
      'Roman veya öykü kurgusu oluşturun';

  @override
  String get bolumHediyesi => '🎁 Bölüm Hediyesi!';

  @override
  String get buKanalUygulamaIciUyarilarIcindir =>
      'Bu kanal uygulama içi uyarılar içindir.';

  @override
  String get codexPremium1 => 'Codex Premium';

  @override
  String get kullanicilarinCihazDilineGoreEmojiliCicekli =>
      'Kullanıcıların cihaz diline göre emojili çiçekli bildirimler yollar.';

  @override
  String get addPeopleToRoom => 'Add People to Room';

  @override
  String get searchMembers1 => 'Search members';

  @override
  String get noAccessibleMembersFound => 'No accessible members found.';

  @override
  String get roomName => 'Room Name';

  @override
  String get categoryName => 'Category Name';

  @override
  String get voiceRoomFree => 'Voice Room (Free)';

  @override
  String get imageUrlOptional => 'Image URL (Optional)';

  @override
  String get perdePitch => 'Perde (Pitch)';

  @override
  String get syncStats => 'Sync Stats';

  @override
  String get shareToChannel => 'Share to Channel';

  @override
  String commentCountYorum(int count) {
    return '$count Yorum';
  }

  @override
  String storiesHikayeTakipci(String stories, String followers) {
    return '$stories Hikaye • $followers Takipçi';
  }

  @override
  String codexIleOlusturuldu(String storyTitle) {
    return '📖 $storyTitle — Codex ile oluşturuldu';
  }

  @override
  String priceCoinAy(String price) {
    return '$price Coin/ay';
  }

  @override
  String sleepTimerDk(int minutes) {
    return '$minutes dk';
  }

  @override
  String wordCountKelime(int count) {
    return '$count Kelime';
  }

  @override
  String durumStatus(String status) {
    return 'DURUM: $status';
  }

  @override
  String logoBoyutu(int size) {
    return 'LOGO BOYUTU: ${size}px';
  }

  @override
  String tarihFormatted(String date) {
    return 'TARİH: $date';
  }

  @override
  String get etiketYazipEnterBasin => 'Etiket yazıp Enter\'a basın';

  @override
  String get karakterAdiYazipEnterBasin => 'Karakter adı yazıp Enter\'a basın';

  @override
  String get yalnizaCodexteOkuyabilecaginizSeriler =>
      'Yalnızca Codex\'te okuyabileceğiniz seçkin seriler';

  @override
  String codexWrappedYear(String year) {
    return 'Codex Wrapped $year';
  }

  @override
  String codexWrappedYearEmoji(String year) {
    return '🎉 Codex Wrapped $year';
  }

  @override
  String storyTitleAuthorName(String storyTitle, String authorName) {
    return '📖 $storyTitle — $authorName';
  }

  @override
  String markerIndex(int index) {
    return 'İşaret $index';
  }

  @override
  String benCharacterName(String name, String description) {
    return 'Ben $name! $description';
  }

  @override
  String sistemOnarildi(String result) {
    return '✅ Sistem Onarıldı: $result';
  }

  @override
  String get varsayilan => 'VARSAYILAN';

  @override
  String get ornBolum4tenDiyalog =>
      'Örn: Bölüm 4\'ten unutulmaz bir diyalog...';

  @override
  String get profilFotografiSubtitle =>
      'Hikayelerinizde ve yorumlarınızda görünecek dairesel avatar.';

  @override
  String get kapakFotografiSubtitle =>
      'Profilinizin üst kısmında görünecek geniş görsel. Önerilen: 1500x500px';

  @override
  String bolumHediyesiBody(String senderName, String chapterTitle) {
    return '$senderName sana \"$chapterTitle\" bölümünü hediye etti!';
  }

  @override
  String get birOkur => 'Bir Okur';

  @override
  String get codysStudyo => 'CODY\'S STÜDYO';

  @override
  String get yeniCodysTeaserOlustur => 'Yeni Cody\'s Teaser Oluştur';

  @override
  String get codysYayinla => 'Cody\'s Yayınla';

  @override
  String get codysTeaseriniKesfetteYayinla =>
      'Cody\'s Teaser\'ını Keşfet\'te Yayınla';

  @override
  String get hikayeBaglantisiIstegeBagli =>
      '1. Hikaye Bağlantısı (İsteğe Bağlı)';

  @override
  String get hikayeBaglantisiSubtitle =>
      'Cody\'s teaser\'ınızı yayınlanmış bir hikayenizle ilişkilendirin.';

  @override
  String get alintiTeaserMetni => '2. Alıntı & Teaser Metni';

  @override
  String get yazarNotuAciklama => '3. Yazar Notu / Açıklama (İsteğe Bağlı)';

  @override
  String get gorselDegradeTasarimi => '4. Görsel & Degrade Tasarımı';

  @override
  String get bagimsizCodys => 'Bağımsız Cody\'s';

  @override
  String get yayinlanmisHikayeYokBagimsiz =>
      'Yayınlanmış bir hikayeniz bulunmuyor. Bağımsız olarak da Cody\'s yayınlayabilirsiniz.';

  @override
  String get codysPaylasmakIcinGirisYapmalisiniz =>
      'Cody\'s paylaşmak için giriş yapmalısınız.';

  @override
  String get codysBasariylaYayinlandi => 'Cody\'s başarıyla yayınlandı! 🎉';

  @override
  String get codysOlusturCodex => 'Cody\'s Oluştur - Codex';

  @override
  String dugumuSilmekIstediginizeEminMisiniz(String title) {
    return '\"$title\" düğümünü silmek istediğinize emin misiniz?';
  }

  @override
  String dugumSilindi(String title) {
    return '\"$title\" silindi.';
  }

  @override
  String interaktifHikayePaylasMetni(String storyTitle) {
    return 'Bu harika interaktif hikayeyi Codex uygulamasında oku: $storyTitle';
  }

  @override
  String get okuyuculariCezbedecekKisaBirAciklamaYazin =>
      'Okuyucuları cezbedecek kısa bir açıklama yazın. Bu, hikayenizin vitrin metnidir...';

  @override
  String sifreOlusturulamadi(String error) {
    return 'Şifre oluşturulamadı: $error';
  }

  @override
  String get buradanBaslaUst => '1. BURADAN BAŞLA';

  @override
  String get hikayeSonuUst => 'HİKAYE SONU';

  @override
  String get kararNoktasiUst => 'KARAR NOKTASI';

  @override
  String get son => 'Son';

  @override
  String get eksik => 'Eksik';

  @override
  String get baslikZorunlu => 'BAŞLIK *';

  @override
  String get kategoriZorunlu => 'KATEGORİ *';

  @override
  String get dilZorunlu => 'DİL *';

  @override
  String get hedefKitle => 'HEDEF KİTLE';

  @override
  String get kapakResmiUst => 'KAPAK RESMİ';

  @override
  String get orijinal => 'Orijinal';

  @override
  String get isimsizHikaye => 'İsimsiz Hikaye';

  @override
  String get azOnce => 'Az önce';

  @override
  String get begen => 'Beğen';

  @override
  String get yorum => 'Yorum';

  @override
  String get hediye => 'Hediye';

  @override
  String get geri => 'Geri';

  @override
  String get yetiskin => 'Yetişkin';

  @override
  String get karakterler => 'Karakterler';

  @override
  String get evet => 'Evet';

  @override
  String get hayir => 'Hayır';

  @override
  String get genel => 'Genel';

  @override
  String get detaylar => 'Detaylar';

  @override
  String get ayarlar => 'Ayarlar';

  @override
  String get yeniHikayeOlustur => 'Yeni Hikaye Oluştur';

  @override
  String get hikayenizinTemelBilgileriniBelirleyin =>
      'Hikayenizin temel bilgilerini belirleyin';

  @override
  String get anonim => 'Anonim';

  @override
  String get bolumlerUpper => 'BÖLÜMLER';

  @override
  String get yazarUpper => 'YAZAR';

  @override
  String get yorumlarUpper => 'YORUMLAR';

  @override
  String get duetBadge => 'DÜET';

  @override
  String get interaktifUpper => 'İNTERAKTİF';

  @override
  String get goruntulenmeStat => 'Görüntülenme';

  @override
  String get begeniStat => 'Beğeni';

  @override
  String get yorumStat => 'Yorum';

  @override
  String get kelimeStat => 'Kelime';

  @override
  String get okumaStat => 'Okuma';

  @override
  String get yayinTarihiLabel => 'Yayın Tarihi';

  @override
  String get durumLabel => 'Durum';

  @override
  String get dilLabel => 'Dil';

  @override
  String get telifLabel => 'Telif';

  @override
  String get hedefKitleLabel => 'Hedef Kitle';

  @override
  String get kelimeSuffix => 'kelime';

  @override
  String get dakikaSuffix => 'dk';

  @override
  String get saatSuffix => 's';

  @override
  String bolumParam(Object number) {
    return 'Bölüm $number';
  }

  @override
  String get badgeOriginal => 'ORİJİNAL';

  @override
  String get readsCountSuffix => 'Okunma';

  @override
  String get likesCountSuffix => 'Beğeni';

  @override
  String get collectionNightReadsTitle => 'Gece Okumaları';

  @override
  String get collectionNightReadsSubtitle =>
      'Uykudan önce sürükleyici gizem & gerilim hikayeleri';

  @override
  String get collectionEpicWorldsTitle => 'Epik Dünyalar';

  @override
  String get collectionEpicWorldsSubtitle =>
      'Büyülü krallıklar, ejderhalar ve efsanevi yolculuklar';

  @override
  String get collectionHeartbeatTitle => 'Kalp Çarpıntısı';

  @override
  String get collectionHeartbeatSubtitle =>
      'Tutkulu aşklar, unutulmaz karşılaşmalar ve yoğun duygular';

  @override
  String get tagTrailers => '🎬 Tanıtımlar';

  @override
  String get tagAudio => '🎙️ Sesli';

  @override
  String get tagNewDiscoveries => '✨ Yeni Keşifler';

  @override
  String get startCodysFeed => 'Cody\'s Akışını Başlat';

  @override
  String get firstChapter => '1. Bölüm';

  @override
  String get untitledBook => 'İsimsiz Kitap';

  @override
  String get tagGlobal => 'Global';

  @override
  String get enYeni => 'En Yeni';

  @override
  String get sonuc => 'Sonuç';

  @override
  String get aboutUs => 'Hakkımızda';

  @override
  String get rules => 'Topluluk Kuralları';

  @override
  String get contact => 'İletişim & Destek';

  @override
  String get legalNotice => 'Yasal Bilgilendirme';

  @override
  String get aboutUsTitle => 'Codex Hakkında';

  @override
  String get aboutUsContent =>
      'CODEX\'E HOŞ GELDİNİZ - DİJİTAL HİKAYE ANLATICILIĞININ GELECEĞİ\n\n1. BİZ KİMİZ?\nCodex; dünyanın dört bir yanındaki okurlar ve yazarlar için tasarlanmış yeni nesil interaktif hikaye okuma, yazma ve yaratıcı içerik platformudur. Modern görsel estetiği, dallara ayrılan karar mekanizmalarını, topluluk tartışmalarını ve yazar gelir modelini Web, iOS ve Android üzerinde kusursuz bir deneyimle birleştiriyoruz.\n\n2. İNTERAKTİF OKUMA DENEYİMİ\n- Okuyucu Kararları: Hikayenin gidişatını kritik yol ayrımlarında belirleyin ve alternatif sonları keşfedin.\n- Cody Kısa Alıntılar: Özel gradyan kartlarla hazırlanmış en çarpıcı hikaye anlarını, alıntıları ve replikleri keşfedin.\n- Ses & Anlatım: Zengin seslendirmeler ve atmosferik müzik eşliğinde hikayeleri dinleyin.\n- Canlı Tartışmalar & Satır İçi Yorumlar: Paragrafların hemen yanında diğer okurlarla düşüncelerinizi paylaşın.\n\n3. YAZARLAR VE ÜRETİCİLER İÇİN\n- Yazar Gelir Modeli: Kilitli bölümler, okuyucu bahşişleri ve özel abonelik sistemi ile eserlerinizden gelir elde edin.\n- Yazar Stüdyosu: Taslaklarınızı oluşturun, karakter kartları tanımlayın, karar düğümleri ekleyin ve bölüm fiyatlarını özelleştirin.\n- Doğrulanmış Yazar Rozeti: Güvenilirlik kazanın, vitrin listelerinde öne çıkın ve kazançlarınızı banka hesabınıza çekin.\n\n4. KÜRESEL ERİŞİLEBİLİRLİK\nCodex, 60 dünya diline tam yerelleştirilmiş altyapısı ve duyarlı web tasarımı ile her dilden okura ve yazara sınırsız kapılar açar.\n\nMisyonumuz: Her sesin kendi hikayesini özgürce anlatabilmesini ve okurların sınırsız evrenlerde kaybolmasını sağlamak.';

  @override
  String get communityRulesTitle => 'Topluluk Kuralları ve İçerik İlkeleri';

  @override
  String get communityRulesContent =>
      'CODEX TOPLULUK KURALLARI VE İÇERİK İLKELERİ\nSon Güncelleme: 2026\n\n1. SAYGI VE GÜVENLİK\nCodex, yaratıcı üretimin desteklendiği güvenli bir topluluktur. Aşağıdaki eylemlere sıfır tolerans gösterilir:\n- Irk, din, dil, cinsiyet, cinsel yönelim veya engellilik durumunu hedef alan nefret söylemleri, zorbalık ve tehditler.\n- Kişisel verilerin ifşa edilmesi (doxxing) veya başka kişilerin kimliğine bürünme (impersonation).\n\n2. FİKRİ MÜLKİYET VE ÖZGÜNLÜK\n- Codex üzerinde yazdığınız tüm özgün eserlerin telif hakkı %100 SİZE AİTTİR.\n- İzin alınmadan başkasının eserini kopyalamak (intihal), izinsiz çeviri yayınlamak veya telifli materyalleri yüklemek kesinlikle yasaktır.\n- Tekrarlanan telif ihlallerinde hesap kalıcı olarak kapatılır ve içerikler kaldırılır.\n\n3. YETİŞKİN VE HASSAS İÇERİKLER\n- Yetişkin temalar (şiddet, romantizm, psikolojik gerilim) içeren eserler yayınlanırken mutlaka 18+ Yetişkin etiketiyle işaretlenmelidir.\n- Reşit olmayanlara zarar veren veya etiketlenmemiş müstehcen içerikler derhal ve kalıcı olarak silinir.\n\n4. ADİL KULLANIM VE TOPLULUK DÜZENİ\n- Yorum alanlarını, panoları veya okuma listelerini reklam/spam amacıyla kullanmak yasaktır.\n- Okunma sayılarını yapay yollarla artırmak, bot hesaplar kullanmak veya hileli etkileşim oluşturmak kalıcı uzaklaştırma sebebidir.';

  @override
  String get contactUsTitle => 'İletişim & Yardım Merkezi';

  @override
  String get contactUsContent =>
      'YARDIMA MI İHTİYACINIZ VAR? BİZİMLE İLETİŞİME GEÇİN\n\n1. RESMİ DESTEK E-POSTASI\nTeknik sorunlar, hesap işlemleri, ödeme/cüzdan soruları veya önerileriniz için:\n- E-posta: hello@codexstories.com\n- Yanıt Süresi: 24-48 iş saati içerisinde.\n\n2. YAZAR VE DOĞRULAMA DESTEĞİ\nDoğrulanmış yazar başvurusu, abonelik ortaklığı veya telif sözleşmeleri için:\n- Konu başlığı: [Yazar Desteği] veya [Doğrulama Başvurusu]\n- İletişim: hello@codexstories.com\n\n3. TELİF HAKKI VE DMCA BİLDİRİMLERİ\nCodex üzerinde telif hakkınızın ihlal edildiğini düşünüyorsanız lütfen şu bilgileri iletin:\n- Telif hakkı sahibinin adı ve iletişim bilgileri.\n- İhlal edildiği iddia edilen eserin detayları ve Codex bağlantısı (URL).\n- Konu başlığı [DMCA Bildirimi] olarak hello@codexstories.com adresine iletilmelidir.\n\n4. SOSYAL MEDYA VE TOPLULUK\nYazma yarışmaları, okuma maratonları ve güncellemeler için resmi kanallarımızı takip edin.';

  @override
  String get legalDisclosureFullContent =>
      'YASAL BİLGİLENDİRME, GELİR POLİTİKASI VE SORUMLULUK REDDİ\nSon Güncelleme: 2026\n\n1. DİJİTAL JETON (COIN) EKONOMİSİ\n- Uygulama içinde satın alınan Jetonlar (Coins), yalnızca kilitli bölümleri açmak, yazarlara bahşiş göndermek ve dijital içeriklere erişmek için kullanılan sanal ürünlerdir.\n- Sanal jetonlar nakit para yerine geçmez, iade edilemez ve platform dışına transfer edilemez.\n\n2. YAZAR KAZANÇLARI VE PARA ÇEKME\n- Kilitli bölümler, abonelikler ve bahşişlerden jeton kazanan doğrulanmış yazarlar, Yazar Cüzdanı üzerinden banka hesaplarına ödeme talebinde bulunabilir.\n- Ödeme talepleri minimum çekim limitine, güvenlik kontrollerine ve yasal vergi düzenlemelerine tabidir.\n\n3. PLATFORM KOMİSYONU VE HİZMET BEDELİ\n- Codex; sunucu altyapısı, güvenli veri saklama, ödeme aracılık maliyetleri ve sürekli geliştirme için işlemlerden standart platform komisyonu kesintisi yapar.\n\n4. SORUMLULUK REDDİ\n- Kullanıcılar tarafından yüklenen hikaye ve yorumların hukuki sorumluluğu tamamen içeriği üreten kullanıcıya aittir.\n- Codex, kesintisiz hizmet garantisi vermemekle birlikte veri güvenliğini en üst seviyede tutmayı taahhüt eder.';

  @override
  String get webGuestBannerText =>
      'Codex\'teki hikayeleri ve bölümleri okumak için lütfen giriş yapın.';

  @override
  String get storyPricingSettings => 'Eser Ücretlendirme Ayarları';

  @override
  String get manageStory => 'Yönet';

  @override
  String get notificationsSeoDesc =>
      'Codex Bildirimler ve Geri Bildirim Merkezi.';

  @override
  String get notificationsSubtitle =>
      'Eserleriniz, okuma etkileşimleriniz ve topluluk duyuruları';

  @override
  String get markAllReadSuccess => 'Tüm bildirimler okundu olarak işaretlendi.';

  @override
  String get supportAndFeedback => 'Destek & Geri Bildirim';

  @override
  String get noNotificationsYet => 'Henüz bir bildiriminiz bulunmuyor.';

  @override
  String get contactCodexTeam => 'Codex Ekibine Ulaşın';

  @override
  String get contactCodexTeamDesc =>
      'Görüşleriniz, önerileriniz veya karşılaştığınız teknik sorunları bizimle paylaşabilirsiniz.';

  @override
  String get feedbackSentSuccess =>
      'Geri bildiriminiz başarıyla iletildi. Teşekkürler!';

  @override
  String get loginToViewNotifications =>
      'Bildirimlerinizi görmek için giriş yapın';

  @override
  String get leaderboardSeoDesc =>
      'Codex Lider Tablosu: En çok okunan yazarlar, en popüler eserler ve en aktif okurlar.';

  @override
  String get leaderboardSubtitle =>
      'Codex\'in en çok okunan yazarları, popüler eserleri ve aktif okurları';

  @override
  String get metricReads => 'Okunma';

  @override
  String get liste => 'Liste';

  @override
  String get alinti => 'Alıntı';

  @override
  String get kategorilerVeKanallar => 'Kategoriler ve Kanallar';

  @override
  String get tartismaBaslatAciklama =>
      'Toplulukla fikirlerini paylaş, sorular sor veya teorilerini tartış.';

  @override
  String get reklamKoduHtmlScript =>
      'Reklam Kodu (HTML / Script / Google AdSense)';

  @override
  String get yayinlaKisaYol => 'ile hızlı yayınla';

  @override
  String get gundemdekiKonular => 'Gündemdeki Konular';

  @override
  String get ilkTartismayiSenBaslat =>
      'Bu alanda henüz bir konu açılmamış. İlk tartışmayı başlatan sen ol!';

  @override
  String get etiketEkleHint => 'Etiket ekle (Örn: #fantastik, #karakter)...';

  @override
  String get tartismaIcerigi => 'Tartışma İçeriği';

  @override
  String get hikayeBagla => 'Hikaye Bağla';

  @override
  String get reklamKoduHint =>
      '<script>...</script> veya <ins class=\'adsbygoogle\'>...</ins> kodunuzu buraya yapıştırın';

  @override
  String get inceleDetay => 'İncele';

  @override
  String get sohbetlerdeAra => 'Sohbetlerde ara...';

  @override
  String get bannerBaslik => 'Banner Başlığı';

  @override
  String get reklamlariEtkinlestirAciklama =>
      'Web sitesi genelinde yerel ve script reklam alanlarını aktif eder.';

  @override
  String get saatOnce => 'saat önce';

  @override
  String get lutfenBirBaslikGirin => 'Lütfen bir başlık girin';

  @override
  String get sponsorlu => 'Sponsorlu';

  @override
  String get sponsorluIcerik => 'Sponsorlu İçerik';

  @override
  String get gorsel => 'Görsel';

  @override
  String get kanallardaAra => 'Kanallarda ara...';

  @override
  String get sen => 'Sen';

  @override
  String get tartismaBasariylaOlusturuldu => 'Tartışma başarıyla yayınlandı!';

  @override
  String get oku => 'Oku';

  @override
  String get tartismaIcerikHint =>
      'Neler düşünüyorsun? Detayları buraya yaz...';

  @override
  String get hikayeSec => 'Bir Hikaye Seç';

  @override
  String get tartismaBasligiHint =>
      'Tartışmanın ana konusunu özetleyen etkileyici bir başlık yaz...';

  @override
  String get sponsorluIcerikAciklama =>
      'Topluluğumuza özel seçilmiş öneriler ve yayıncı duyuruları.';

  @override
  String get baglantiPanoyaKopyalandi => 'Bağlantı panoya kopyalandı!';

  @override
  String get haftaninYazarlari => 'Haftanın Yazarları';

  @override
  String get egik => 'İtalik';

  @override
  String get birHataOlustu => 'Bir hata oluştu';

  @override
  String get teoriVeInceleme => 'Teori & İnceleme';

  @override
  String get yenile => 'Yenile';

  @override
  String get gorselEkle => 'Görsel Ekle';

  @override
  String get ayarlarBasariylaKaydedildi => 'Ayarlar başarıyla kaydedildi!';

  @override
  String get lutfenBirIcerikGirin => 'Lütfen tartışma içeriği girin';

  @override
  String get yazarlarYukleniyor => 'Yazarlar yükleniyor...';

  @override
  String get ozelSponsorBannerAyarlari =>
      'Özel Sponsor / Tanıtım Banner Ayarları';

  @override
  String get sonucBulunamadi => 'Sonuç bulunamadı';

  @override
  String get ornekBannerAciklama =>
      'Örn: Yeni fantastik kurgu serimizi şimdi keşfedin!';

  @override
  String get yeniBirTartismaBaslat => 'Yeni Bir Tartışma Başlat';

  @override
  String get iptal => 'İptal';

  @override
  String get dakikaOnce => 'dakika önce';

  @override
  String get mesajlar => 'Mesajlar';

  @override
  String get toplulukKurallariKisa =>
      'Saygılı bir dil kullanın, spoiler içerikleri uyarın ve telif haklarına özen gösterin.';

  @override
  String get ornekBannerBaslik => 'Örn: Haftanın Öne Çıkan Kitabı';

  @override
  String get birKanalSecin => 'Bir Kanal Seçin';

  @override
  String get reklamAyarlariniKaydet => 'Reklam Ayarlarını Kaydet';

  @override
  String get bannerHedefBaglanti => 'Banner Hedef Bağlantısı (URL)';

  @override
  String get kanallar => 'Kanallar';

  @override
  String get reklamlariEtkinlestir => 'Reklamları Etkinleştir';

  @override
  String get tartismaBasligi => 'Tartışma Başlığı';

  @override
  String get kalin => 'Kalın';

  @override
  String get hikayeAraHint => 'Hikaye adı veya yazar ara...';

  @override
  String get bagliHikaye => 'Bağlı Hikaye';

  @override
  String get yeniBirSohbetBaslatin =>
      'Bir okur veya yazarla sohbet başlatmak için arama yapın veya yeni mesaj butonunu kullanın.';

  @override
  String get tartismayiYayinla => 'Tartışmayı Yayınla';

  @override
  String get profil => 'Profil';

  @override
  String get yazarlikTavsiyesi => 'Yazarlık Tavsiyesi';

  @override
  String get kod => 'Kod';

  @override
  String get reklamYonetimi => 'Reklam Yönetimi';

  @override
  String get dusunceleriniTopluluklaPaylas =>
      'Düşüncelerini, teorilerini veya sorularını toplulukla paylaş...';

  @override
  String get reklamYonetimiAciklama =>
      'Web sitesindeki reklam ve sponsor alanlarını yapılandırın.';

  @override
  String get toplulukKurallari => 'Topluluk Kuralları';

  @override
  String get hikayeHakkinda => 'Hikaye Hakkında';

  @override
  String get bannerAciklama => 'Banner Açıklaması';

  @override
  String get bannerGorselUrl => 'Banner Görsel URL\'si';

  @override
  String get direktMesajlar => 'Direkt Mesajlar';

  @override
  String get kesfet => 'Keşfet';

  @override
  String get birSohbetSecin => 'Bir Sohbet Seçin';

  @override
  String get pulseSixtyLanguagesLiterature => '60 Dilde Edebiyat';

  @override
  String get pulseAudioStoriesAndNarration => 'Sesli Hikaye & Anlatı';

  @override
  String get pulseInteractiveAndCoAuthored => 'İnteraktif & Çok Yazarlı';

  @override
  String get pulseWriterAndReaderClubs => 'Yazar & Okur Kulüpleri';

  @override
  String get appleSignInAdminTitle => 'Apple ile Giriş Yap';

  @override
  String get appleSignInAdminSubtitle =>
      'Web ve mobil kullanıcıları için Apple ile giriş seçeneğini göster veya gizle.';

  @override
  String get secureAuthNote =>
      'Güvenli ve şifreli giriş • Gizliliğiniz korunur';

  @override
  String get kitapKulubu => 'Kitap Kulübü';

  @override
  String get yazarlikTavsiyeleri => 'Yazarlık Tavsiyeleri';

  @override
  String get karakterAnalizi => 'Karakter Analizi';

  @override
  String get evrenTasarimi => 'Evren Tasarımı';

  @override
  String get sesliHikayeler => 'Sesli Hikayeler';

  @override
  String get codexUyesi => 'Codex Üyesi';

  @override
  String get tartisma => 'Tartışma';

  @override
  String get tumAkis => 'Tüm Akış';

  @override
  String get populerVeTrend => 'Popüler & Trend';

  @override
  String get benimBasliklarim => 'Benim Başlıklarım';

  @override
  String get okur => 'Okur';

  @override
  String get anladim => 'ANLADIM';

  @override
  String get baglantiyiKopyala => 'Bağlantıyı Kopyala';

  @override
  String get tartisBaglantiKopyalandi => 'Tartışma bağlantısı kopyalandı!';

  @override
  String get buYorumuSilmekIstediginize =>
      'Bu yorumu silmek istediğinize emin misiniz?';

  @override
  String get yorumuSil => 'Yorumu Sil';

  @override
  String get userProfileNotFoundDesc =>
      'Aradığınız kullanıcı profili mevcut değil veya hesap silinmiş.';

  @override
  String get accountDeleted => 'Hesap Silinmiş';

  @override
  String get accountDeletedDesc =>
      'Bu kullanıcı hesabını sildi veya hesap artık aktif değil.';

  @override
  String get yazaraAboneOl => 'Yazara Abone Ol';

  @override
  String get jetonPaketleri => 'Jeton Paketleri';

  @override
  String get codyBaglantisiKopyalandi =>
      'Cody\'s bağlantısı panoya kopyalandı!';

  @override
  String get seckinIcerik => 'Seçkin İçerik';

  @override
  String get yazarProfilineGit => 'YAZAR PROFİLİNE GİT';

  @override
  String get kayitliKitaplar => 'Kayıtlı Kitaplar';

  @override
  String get kutuphanemdeAraHint => 'Kütüphanemde ara (başlık, yazar)...';

  @override
  String get sonEklenenler => 'Son Eklenenler';

  @override
  String get sonOkunanlar => 'Son Okunanlar';

  @override
  String get dilVeBolge => 'Dil ve Bölge';

  @override
  String get gorselIipucu => 'Görsel İpucu';

  @override
  String get galeriyiAc => 'Galeriyi Aç';

  @override
  String get versiyon => 'Versiyon';

  @override
  String get bugunKatildin => 'Bugün katıldın';

  @override
  String get bugunKatildi => 'Bugün katıldı';

  @override
  String get henuzHicbirYazaraAboneDegilsiniz =>
      'Henüz hiçbir yazara abone değilsiniz.';

  @override
  String get sevdiginizYazarlariDesteklemekIcin =>
      'Sevdiğiniz yazarları desteklemek için onlara abone olabilirsiniz.';

  @override
  String get toplamAbonelik => 'Toplam Abonelik';

  @override
  String get sizeOzelAvantajlar => 'Size Özel Avantajlar:';

  @override
  String get bolumOkundu => 'bölüm okundu';

  @override
  String get kararSorusu => 'Karar Sorusu';

  @override
  String get kararSorusuOrnek => 'Örn: Sarah kapıyı açmalı mı?';

  @override
  String get henuzAbonenizBulunmuyor => 'Henüz aboneniz bulunmuyor.';

  @override
  String get satinAlAction => 'SATIN AL';

  @override
  String get tumunuSatinAl => 'Tümünü Satın Al';

  @override
  String get tumBolumleriTekSeferdeAc => 'Tüm bölümleri tek seferde aç';

  @override
  String get tumBolumlerAcildi => 'Tüm bölümler açıldı! 🎉';

  @override
  String get fiyatlandirmaGuncellendi =>
      'Ücretlendirme başarıyla güncellendi! 🎉';

  @override
  String get premiumBolumlerUcretDuzenle =>
      'Premium bölümler ve toplu alım ücretlerini düzenleyin';

  @override
  String get yetersizBakiyeHata => 'Yetersiz bakiye veya bir hata oluştu.';

  @override
  String get readAction => 'Oku';

  @override
  String get inceleAction => 'İncele';

  @override
  String get yeniListeOlustur => 'Yeni Liste Oluştur';

  @override
  String get koleksiyonOlusturuldu => 'Koleksiyon oluşturuldu!';

  @override
  String get listeyiSil => 'Listeyi Sil';

  @override
  String get listeSilindi => 'Liste silindi.';

  @override
  String get inLibrary => 'Kütüphanede';

  @override
  String get addToLibrary => 'Kütüphaneye Ekle';

  @override
  String get harikaExclamation => 'Harika!';

  @override
  String get abonelereSunulanAvantajlar => 'Abonelere Sunulan Avantajlar:';

  @override
  String get toplamAbone => 'Toplam Abone';

  @override
  String get communityNewsHeadline => 'Topluluk Akışı';

  @override
  String get communityLiveBadge => 'CANLI';

  @override
  String communityUserJoined(String name) {
    return '$name aramıza katıldı! Hoş geldin! 🎉';
  }

  @override
  String communityFirstStoryPublished(String name, String title) {
    return '$name ilk kitabını yayınladı: «$title» 📚';
  }

  @override
  String communityNewStoryPublished(String name, String title) {
    return '$name yeni bir hikaye paylaştı: «$title» ✨';
  }

  @override
  String communityStoryTrending(String title) {
    return '«$title» trendlerde yükseliyor! 🔥';
  }

  @override
  String get communityJustNow => 'Az önce';

  @override
  String get communityViewAction => 'İncele';

  @override
  String get differentExperiences => 'Farklı Deneyimler';

  @override
  String get interactiveStoriesTitle => 'İnteraktif Hikayeler';

  @override
  String get interactiveStoriesSubtitle => 'Kararlarınla sonu sen belirle';

  @override
  String get interactiveStoriesBadge => 'Seçim Senin';

  @override
  String get duetStoriesTitle => 'Düet Hikayeler';

  @override
  String get duetStoriesSubtitle => 'İki yazar, tek bir efsane';

  @override
  String get duetStoriesBadge => 'Ortak Yazım';

  @override
  String dailyReadingStreak(int count) {
    return '$count Günlük Okuma Serisi';
  }

  @override
  String dailyGoalProgress(int current, int target) {
    return 'Bugün $current/$target dk okundu • Harika gidiyorsun!';
  }

  @override
  String get dailyQuoteTitle => 'GÜNÜN ALINTISI';

  @override
  String get quoteSampleText =>
      '“Kelimeler gökyüzündeki yıldızlar gibidir; tek başlarına parıldarlar ama bir araya geldiklerinde bir evren yaratırlar.”';

  @override
  String get quoteAuthor => 'Codex Edebiyat Kulübü';

  @override
  String get quoteStory => 'Yıldızların Fısıltısı';

  @override
  String shareProfileMessage(String name, String username, String url) {
    return '$name (@$username) profilini Codex\'te incele:\n$url';
  }

  @override
  String get channelTitle => 'Kanal';

  @override
  String monthlySupportCoins(int price) {
    return 'Aylık Destek: $price Codex Coin';
  }

  @override
  String get confirmUpper => 'ONAYLA';

  @override
  String get newReadingListTitle => 'Yeni Okuma Listesi';

  @override
  String get enterListNameHint => 'Liste adı girin...';

  @override
  String get addFirstBoardPhoto => 'İlk Görselini / Panonu Ekle';

  @override
  String get codysTeasersTitle => 'CODYS TANITIMLARI';

  @override
  String get followingStatus => 'Takipte';

  @override
  String get followAction => 'Takip Et';

  @override
  String get ratingUpper => 'PUAN';

  @override
  String get savedUpper => 'KAYIT';

  @override
  String get authorsNoteUpper => 'YAZARIN NOTU';

  @override
  String get showLess => 'Daha Az';

  @override
  String get readMore => 'Devamını Oku';

  @override
  String charactersCountNoun(int count) {
    return '$count karakter';
  }

  @override
  String get vibeDarkAtmosphere => 'Karanlık Atmosfer';

  @override
  String get vibeTimeTravel => 'Zaman Yolculuğu';

  @override
  String get vibeEmotionalDepth => 'Duygusal Derinlik';

  @override
  String get vibeMysteryIntrigue => 'Gizem & Merak';

  @override
  String get vibeFastPaced => 'Hızlı Tempolu';

  @override
  String get vibeEpicMagic => 'Epik Büyü';

  @override
  String get vibeImmersiveStory => 'Sürükleyici Anlatı';

  @override
  String get vibeUniqueWorld => 'Özgün Evren';

  @override
  String get storyVibesUpper => 'OKUMA HAVASI';

  @override
  String get characterThoughtsUpper => 'KAHRAMANIN ZİHNİNDEN';

  @override
  String get tableOfContentsUpper => 'İÇİNDEKİLER';

  @override
  String get searchChaptersTooltip => 'Bölümlerde Ara';

  @override
  String get sortNewestFirst => 'Yeniden Eskiye Sırala';

  @override
  String get sortOldestFirst => 'Eskiden Yeniye Sırala';

  @override
  String get searchChapterHint => 'Bölüm adı veya numarası ara...';

  @override
  String get noMatchingChapters => 'Eşleşen bölüm bulunamadı';

  @override
  String get audioUpper => 'SESLİ';

  @override
  String get nextUpper => 'SIRADAKİ';

  @override
  String readingTimeRemaining(int minutes) {
    return '$minutes dk okuma kaldı';
  }

  @override
  String get bookCompletedMessage => 'Kitap tamamlandı! 🎉';

  @override
  String get readingProgressUpper => 'OKUMA SÜRECİ';

  @override
  String reviewsCount(int count) {
    return '$count değerlendirme';
  }

  @override
  String get rateAndReview => 'Hikayeyi Değerlendir';

  @override
  String get rateAndReviewUpper => 'PUAN VER';

  @override
  String get rateAndReviewDesc =>
      'Hikaye hakkındaki düşüncelerini okurlarla paylaş.';

  @override
  String get writeReviewHint => 'Yorumunu buraya yaz...';

  @override
  String get reviewSharedSuccess => 'Değerlendirmeniz paylaşıldı!';

  @override
  String get submitReviewUpper => 'DEĞERLENDİRMEYİ GÖNDER';

  @override
  String get reReadUpper => 'TEKRAR OKU';

  @override
  String continueFromChapter(int chapter, int pct) {
    return 'BÖLÜM $chapter\'DEN DEVAM ET ($pct%)';
  }

  @override
  String get readersAlsoRead => 'Bunu Okuyanlar Şunu da Okudu';

  @override
  String angelInvestorSuccess(String title) {
    return 'Tebrikler! $title hikayesinin resmi Melek Yatırımcısı oldunuz!';
  }

  @override
  String get angelInvestorFailed =>
      'Sponsorluk işlemi tamamlanamadı. Yetersiz bakiye olabilir.';

  @override
  String get tierGold => 'Altın';

  @override
  String get perkPatronWall =>
      'Hikaye sayfasındaki \'Patron Duvarı\'nda sabit isim';

  @override
  String get perkSecretEpilogue =>
      'Yazardan özel \'Gizli Epilog / Sahne Arkası\' erişimi';

  @override
  String get perkPatronBadge =>
      'Yorumlarda ve profilde parlayan özel Patron Rozeti';

  @override
  String becomePatronWithCoins(int coins) {
    return '$coins Codex Coin ile Destekçi Ol';
  }

  @override
  String get exploreSubtitle => 'Hikayeleri, evrenleri ve yazarları keşfet';

  @override
  String get popularGenres => 'Popüler Türler';

  @override
  String get genresCountSuffix => 'Tür';

  @override
  String get curatedBadge => 'Küratör Seçkisi';

  @override
  String get topTenBadge => 'EN İYİ 10';

  @override
  String get trendingRankBadge => 'YÜKSELİŞTE';

  @override
  String get storyCountUnit => 'eser';

  @override
  String get codexOriginalBadge => 'CODEX ORİJİNAL';

  @override
  String get newReleases => 'Yeni Eklenenler';

  @override
  String get popularAuthors => 'Popüler Yazarlar';

  @override
  String get anonymousUser => 'Anonim';

  @override
  String get newBadge => 'YENİ';

  @override
  String get chapterDecisionPoll => 'BÖLÜM SONU KARAR ANKETİ';

  @override
  String get pollClosed => 'Sona Erdi';

  @override
  String pollSubtitleDesc(int count) {
    return 'Yazar sonraki bölümü en çok oy alan seçeneğe göre şekillendirebilir • $count oy';
  }

  @override
  String pollVoteCount(int count) {
    return '$count oy';
  }

  @override
  String get endOfChapterPollTitle => 'Bölüm Sonu Karar / Tahmin Anketi';

  @override
  String get addEndOfChapterPoll => 'Bölüm Sonu Anketi Ekle';

  @override
  String get endOfChapterPollDesc =>
      'Okuyucular bölüm sonunda hikayenin gidişatına veya tahminlere oy versin.';

  @override
  String get updateChapterAndPollDesc =>
      'Değişiklikleri ve anket ayarlarını güncelle.';

  @override
  String get pollBadge => 'Anketli';

  @override
  String get versionHistory => 'Sürüm Geçmişi';

  @override
  String get versionPreview => 'Sürüm Önizleme';

  @override
  String get restoreThisVersion => 'Bu Sürüme Dön';

  @override
  String get restoreVersionDialogTitle => 'Bu sürüme dön?';

  @override
  String get restoreVersionDialogDesc =>
      'Editördeki metin bu sürümle değiştirilecek. Yayınlanmaz; kaydedene kadar mevcut bölüm olduğu gibi kalır. Değişiklikler geri alınabilmesi için yeni bir sürüm olarak kaydedilir.';

  @override
  String get versionSourceInitial => 'İlk hâli';

  @override
  String get versionSourceRestore => 'Geri yüklendi';

  @override
  String get versionSourceSave => 'Kaydedildi';

  @override
  String get versionLatest => 'En son';

  @override
  String get versionNoText => 'Bu sürümde metin yok.';

  @override
  String get versionNoHistory =>
      'Henüz sürüm yok. Bölümü kaydettiğinde burada görünür.';

  @override
  String get versionLoadFailed => 'Sürümler yüklenemedi.';

  @override
  String get versionRestoredSnackbar =>
      'Sürüm geri yüklendi. Kaydettiğinde yeni sürüm olarak eklenir.';

  @override
  String get wordsUnit => 'kelime';

  @override
  String get vsCurrentText => 'şu anki metne göre';

  @override
  String differingParagraphs(int count) {
    return '$count farklı paragraf';
  }

  @override
  String get whatHappenedPreviously => 'Önceki Bölümlerde Neler Oldu?';

  @override
  String get onDeviceAiSummary => '🤖 Cihaz İçi AI Özeti';

  @override
  String get smartRecapReminder => '📖 Özet Hatırlatma';

  @override
  String get recapUnderstood => 'Tamam, hatırladım';

  @override
  String get summarizingChapter => 'Bölüm özetleniyor...';

  @override
  String get localAiAnalyzing => 'Cihaz içi AI modeli analiz ediyor...';

  @override
  String get chapterSummaryAiTitle => 'Bölüm Özeti (Codex AI)';

  @override
  String get chapterSummaryTitle => 'Bölüm Özeti';

  @override
  String get copySummary => 'Özeti Kopyala';

  @override
  String get summaryCopied => 'Özet panoya kopyalandı!';

  @override
  String get summarizeAction => 'Özetle';

  @override
  String get summaryFailed => 'Özet oluşturulamadı.';
}
