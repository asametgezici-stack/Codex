// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Malay (`ms`).
class AppLocalizationsMs extends AppLocalizations {
  AppLocalizationsMs([String locale = 'ms']) : super(locale);

  @override
  String get appName => 'Codex';

  @override
  String get codyTitle => 'Cody\'s';

  @override
  String get codySubtitle => 'Cari cerita baharu dengan meleret';

  @override
  String get publish => 'Terbitkan';

  @override
  String get selectStoryOptional => '1. Pilih Cerita (Pilihan)';

  @override
  String get noStoryNeeded =>
      'Anda tidak perlu memautkan siaran anda kepada cerita.';

  @override
  String get independentPost => 'Jawatan Bebas';

  @override
  String get selectColor => 'Pilih Warna';

  @override
  String get sendMessage => 'Hantar sebagai Mesej';

  @override
  String codyShareText(String teaserText) {
    return '$teaserText\n\nSaya menemui Cody yang hebat ini pada apl Codex! ✨\nMuat turun sekarang: play.google.com/store/apps/details?id=com.codex.story.official';
  }

  @override
  String get createCody => 'Buat Cody';

  @override
  String get livePreview => 'PREVIEW LANGSUNG';

  @override
  String get quoteHint => 'Tulis petikan yang menarik di sini...';

  @override
  String get gradientPresets => 'Pratetap Kecerunan';

  @override
  String get codySuccess => 'Cody berjaya menambah! 🎉';

  @override
  String get codyEmpty => 'Belum ada Codys.';

  @override
  String get saved => 'Disimpan';

  @override
  String get savedTeasersSubtitle => 'Catatan anda yang disimpan';

  @override
  String get noSavedTeasers => 'Anda belum menyimpan sebarang siaran lagi.';

  @override
  String get readingList => 'SENARAI BACAAN';

  @override
  String get premiumMembership => 'Keahlian Premium';

  @override
  String get premiumBenefit => 'Membaca & menulis tanpa had';

  @override
  String get readingHistory => 'Membaca Sejarah';

  @override
  String get coinStore => 'Kedai Syiling';

  @override
  String get dayMode => 'Mod Hari';

  @override
  String get nightMode => 'Mod Malam';

  @override
  String get helpSupport => 'Bantuan & Sokongan';

  @override
  String get shareApp => 'Kongsi Apl';

  @override
  String get viewProfile => 'Lihat Profil';

  @override
  String get shareAppText =>
      'Codex - Platform Membaca & Menulis Cerita\n\nTemui beribu-ribu cerita, tulis sendiri!\n\nhttps://play.google.com/store/apps/details?id=com.codex.story.official';

  @override
  String get discover => 'Temui';

  @override
  String get noDiscoverContent => 'Tiada kandungan untuk ditemui lagi.';

  @override
  String sharedTeaser(String title) {
    return 'Berkongsi Cody: $title';
  }

  @override
  String sentTo(String name) {
    return 'Dihantar kepada $name';
  }

  @override
  String get sendToFriend => 'Hantar kepada Rakan';

  @override
  String get searchFriend => 'Cari kawan...';

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'Batal';

  @override
  String get delete => 'Padam';

  @override
  String error(String errorMessage) {
    return 'Ralat: $errorMessage';
  }

  @override
  String get loading => 'Memuatkan...';

  @override
  String get trendingStories => 'Cerita Trending 🔥';

  @override
  String get bestOfWeek => 'Terbaik Minggu Ini';

  @override
  String get bestOfWeekDesc => 'Paling banyak dibaca minggu ini';

  @override
  String get hiddenGems => 'Permata Tersembunyi';

  @override
  String get hiddenGemsDesc => 'Menunggu untuk ditemui';

  @override
  String get shortAndSweet => 'Pendek & Manis';

  @override
  String get shortAndSweetDesc =>
      'Cerita yang anda boleh selesaikan dalam satu sesi';

  @override
  String get featuredCollections => 'Koleksi Pilihan';

  @override
  String get freshAuthors => 'PENULIS SEGAR 🌟';

  @override
  String get waitingToBeDiscovered => 'MENUNGGU UNTUK DITEMUI 💎';

  @override
  String get whatsYourMood => 'Apa mood awak?';

  @override
  String get moodSad => 'Sedih';

  @override
  String get moodExciting => 'mengujakan';

  @override
  String get moodRomantic => 'Romantik';

  @override
  String get moodScary => 'menakutkan';

  @override
  String get moodRelaxing => 'Bersantai';

  @override
  String get moodMysterious => 'Misteri';

  @override
  String get moodFunny => 'kelakar';

  @override
  String get processing => 'Memproses...';

  @override
  String get save => 'Jimat';

  @override
  String get update => 'Kemas kini';

  @override
  String get add => 'Tambah';

  @override
  String get close => 'tutup';

  @override
  String get send => 'Hantar';

  @override
  String get share => 'Kongsi';

  @override
  String get message => 'Mesej';

  @override
  String get linkCopied => 'Pautan disalin ke papan keratan';

  @override
  String get edit => 'Sunting';

  @override
  String get remove => 'Alih keluar';

  @override
  String get unknown => 'Tidak diketahui';

  @override
  String get status => 'Status';

  @override
  String get reject => 'Tolak';

  @override
  String get pay => 'bayar';

  @override
  String get price => 'harga';

  @override
  String get yes => 'ya';

  @override
  String get no => 'Tidak';

  @override
  String get all => 'Semua';

  @override
  String loginFailed(String error) {
    return 'Log masuk gagal: $error';
  }

  @override
  String generalError(String message) {
    return 'Ralat Umum: $message';
  }

  @override
  String get googleUser => 'Pengguna Google';

  @override
  String get defaultBioReader => 'Hello, saya pembaca baru!';

  @override
  String get defaultBioWriter => 'Hello, saya seorang penulis baru!';

  @override
  String get fillAllFields => 'Sila isi semua ruangan.';

  @override
  String get ageRestrictionError =>
      'Anda mesti berumur sekurang-kurangnya 13 tahun untuk menggunakan aplikasi ini.';

  @override
  String get unknownError => 'Ralat telah berlaku, sila cuba lagi.';

  @override
  String get login => 'Log masuk';

  @override
  String get signup => 'Daftar';

  @override
  String get email => 'E-mel';

  @override
  String get invalidEmail => 'Anda memasukkan alamat e-mel yang tidak sah.';

  @override
  String get username => 'Nama pengguna';

  @override
  String get usernameHint => 'Cth: ulat buku';

  @override
  String get usernameLengthError => 'Sekurang-kurangnya 4 aksara.';

  @override
  String get usernameSpaceError => 'Tidak boleh mengandungi ruang.';

  @override
  String get password => 'Kata laluan';

  @override
  String get passwordLengthError => 'Sekurang-kurangnya 6 aksara.';

  @override
  String get gender => 'Jantina';

  @override
  String get female => 'perempuan';

  @override
  String get male => 'jantan';

  @override
  String get preferNotToSay => 'Lebih suka untuk tidak berkata';

  @override
  String get birthDate => 'Tarikh Lahir';

  @override
  String get select => 'Pilih';

  @override
  String get or => 'atau';

  @override
  String get google => 'Google';

  @override
  String get noAccountSignup => 'Tiada akaun? Daftar';

  @override
  String get haveAccountLogin => 'Sudah mempunyai akaun? Log masuk';

  @override
  String get oneLastStep => 'Satu langkah terakhir! 🎉';

  @override
  String get completeInfoToContinue =>
      'Lengkapkan maklumat anda untuk meneruskan.';

  @override
  String get chooseUsername => 'Pilih Nama Pengguna';

  @override
  String get completeRegistration => 'Pendaftaran Lengkap';

  @override
  String get loginNeededTitle => 'Log masuk Diperlukan';

  @override
  String get loginNeededSubtitle =>
      'Anda perlu log masuk untuk melakukan tindakan ini.';

  @override
  String get signInWithGoogle => 'Log masuk dengan Google';

  @override
  String get signInWithApple => 'Log masuk dengan Apple';

  @override
  String get otherLoginOptions => 'Pilihan Log Masuk Lain';

  @override
  String get writerPortal => 'PORTAL PENULIS';

  @override
  String get continuingStories => 'SEDANG BERLANGSUNG';

  @override
  String get completedStories => 'SELESAI';

  @override
  String get saving => 'MENJIMATKAN...';

  @override
  String get storyPublished => 'CERITA DITERBITKAN!';

  @override
  String get draftCreated => 'DRAFT DIBUAT!';

  @override
  String get writeNewStory => 'TULIS CERITA BARU';

  @override
  String get noCompletedStories =>
      'Anda belum mempunyai sebarang cerita yang lengkap.';

  @override
  String get noStoriesYet => 'Anda belum mempunyai sebarang cerita.';

  @override
  String get untitled => 'TAK BERTAJUK';

  @override
  String get draft => 'DRAF';

  @override
  String get createNewStory => 'CIPTA CERITA BARU';

  @override
  String get create => 'CIPTA';

  @override
  String get selectCover => 'PILIH TUDUNG';

  @override
  String get storyTitleLabel => 'TAJUK CERITA';

  @override
  String get categoriesLabel => 'KATEGORI (PILIH 1 SAHAJA)';

  @override
  String get selectCategory => 'PILIH KATEGORI';

  @override
  String get selectCategorySingle => 'PILIH KATEGORI (1 SAHAJA)';

  @override
  String get heroes => 'WIRA';

  @override
  String get addCharacterName => 'TAMBAHKAN NAMA WATAK';

  @override
  String get targetAudience => 'PENONTON SASARAN';

  @override
  String get adultLabel => 'DEWASA (18+)';

  @override
  String get descriptionIntro => 'PENERANGAN / INTRO';

  @override
  String get writeIntroWithAI => 'Tulis Pengenalan dengan AI';

  @override
  String get summaryHint =>
      'Tulis intro atau ringkasan yang menarik minat pembaca...';

  @override
  String get addTagHint => 'Tambah Tag (Tekan Enter)';

  @override
  String get copyrights => 'HAK CIPTA';

  @override
  String get copyrightType => 'JENIS HAK CIPTA';

  @override
  String get allRightsReserved => 'Hak Cipta Terpelihara';

  @override
  String get allRightsReservedDesc =>
      'Penulis memiliki semua hak untuk karya ini. Tiada bahagian daripadanya boleh diterbitkan semula tanpa kebenaran.';

  @override
  String get publicDomain => 'Domain Awam';

  @override
  String get publicDomainDesc =>
      'Karya ini bebas daripada sekatan hak cipta. Sesiapa sahaja boleh menggunakan, mengubah suai dan mengedarkannya.';

  @override
  String get creativeCommonsAttribution => 'Creative Commons (Atribusi)';

  @override
  String get creativeCommonsAttributionDesc =>
      'Orang lain boleh berkongsi dan menyesuaikan karya ini asalkan mereka memberi penghargaan yang sewajarnya kepada penulis.';

  @override
  String get creativeCommonsNonCommercial =>
      'Creative Commons (Bukan Komersial)';

  @override
  String get creativeCommonsNonCommercialDesc =>
      'Orang lain boleh berkongsi dan menyesuaikan karya ini untuk tujuan bukan komersial sahaja, dengan kredit.';

  @override
  String get copyrightAccept =>
      'Saya telah membaca peraturan hak cipta dan saya bersetuju bahawa cerita saya adalah asli.';

  @override
  String get aiRequirementWarning =>
      'Sila masukkan Tajuk, Kategori dan sekurang-kurangnya satu Aksara untuk AI.';

  @override
  String get aiGenerating => 'AI sedang menulis intro cerita... 🤖';

  @override
  String get introCreated => 'Intro dibuat! ✨';

  @override
  String get aiNoResponse => 'AI tidak dapat bertindak balas.';

  @override
  String get draftManagement => 'PENGURUSAN DRAF';

  @override
  String get published => 'DITERBITKAN';

  @override
  String get completed => 'SELESAI';

  @override
  String get storyCompletedMsg =>
      'Cerita akan ditanda sebagai SELESAI.\nIni menunjukkan cerita sudah selesai dan tiada bab baru akan datang.\n\nCerita akan beralih ke tab \'Selesai\'.';

  @override
  String get storyContinuingMsg =>
      'Cerita akan ditandakan sebagai SEDANG BERLANGSUNG dan dialihkan ke tab \'Sedang berlangsung\'.';

  @override
  String get completeStoryQuestion => 'Cerita Lengkap?';

  @override
  String get continueStoryQuestion => 'Teruskan Cerita?';

  @override
  String get storyCompletedSuccess => 'Cerita selesai! 🎉';

  @override
  String get storyReactivated => 'Cerita diaktifkan semula.';

  @override
  String get editStoryDetails => 'Edit Butiran Cerita';

  @override
  String get isStoryPaidQuestion => 'Adakah cerita ini akan dibayar?';

  @override
  String get publishing => 'Menerbitkan...';

  @override
  String get storyPublishedSuccess => 'Cerita Diterbitkan!';

  @override
  String get chapterUpdated => 'Bab dikemas kini!';

  @override
  String get chapterAdded => 'Bab Ditambah';

  @override
  String get wordCountBonus => '🌟 1000+ perkataan! Mata diperolehi.';

  @override
  String get chapterDeleted => 'Bab dipadamkan.';

  @override
  String get deleteStoryQuestion => 'PADAM CERITA?';

  @override
  String get deleteStoryWarning =>
      'Tindakan ini tidak boleh dibuat asal.\n\n- Cerita akan dipadamkan daripada pangkalan data.\n- Semua bab akan dipadamkan.\n- Ia akan dialih keluar daripada perpustakaan pembaca.\n\nAdakah anda pasti?';

  @override
  String get yesDelete => 'Ya, Padam';

  @override
  String get generalStats => 'STATIS UMUM';

  @override
  String get totalWords => 'JUMLAH PERKATAAN';

  @override
  String get totalComments => 'JUMLAH KOMEN';

  @override
  String get totalLikes => 'JUMLAH SUKA';

  @override
  String get readDuration => 'TEMPOH BACA';

  @override
  String get chapterInteractionAnalysis => 'ANALISIS INTERAKSI BAB';

  @override
  String get mostRatedChapter => 'BAB PALING DIHARAPKAN';

  @override
  String get mostCommentedChapter => 'BAB PALING DIULAS';

  @override
  String get scopeAnalysis => 'ANALISIS SKOP';

  @override
  String get longestChapter => 'BAB PANJANG';

  @override
  String get shortestChapter => 'BAB PALING PENDEK';

  @override
  String get noData => 'Tiada Data';

  @override
  String get noChaptersAdded => 'BELUM TAMBAH BAB.';

  @override
  String get scheduled => 'DIJADUALKAN';

  @override
  String get publishToAddChapters =>
      'TERBITKAN CERITA DULU UNTUK MENAMBAH BAB.';

  @override
  String get writeNewChapter => 'TULIS BAB BARU';

  @override
  String get untitledChapter => 'Bab Tanpa Tajuk';

  @override
  String get editorLoadError => 'Ralat memuatkan editor';

  @override
  String get chapterUpper => 'BAB';

  @override
  String get aiWriterAssistant => '✨ Pembantu Penulis AI';

  @override
  String get continueStory => 'Sambung Cerita';

  @override
  String get aiContinueDesc => 'Menganalisis bab sebelumnya dan bersambung.';

  @override
  String get createDraftScene => 'Buat Draf / Adegan';

  @override
  String get aiDraftDesc => 'Berikan topik dan watak, jana adegan.';

  @override
  String get fixGrammar => 'Betulkan Tatabahasa & Aliran';

  @override
  String get aiFixDesc => 'Mengedit teks semasa.';

  @override
  String get sceneCreator => 'Pencipta Adegan';

  @override
  String get sceneTopic => 'Adegan Topik / Peristiwa';

  @override
  String get sceneTopicHint => 'Cth: Ahmed menemui peti tua...';

  @override
  String get sceneCharacters => 'Watak dalam Scene';

  @override
  String get sceneCharactersHint => 'Cth: Ahmed, Ayse...';

  @override
  String get aiReadingHistory => 'Membaca bab yang lalu dan meneruskan... 📖';

  @override
  String get storyContinued => 'Cerita bersambung! ✨';

  @override
  String get turkish => 'bahasa Turki';

  @override
  String get english => 'Inggeris';

  @override
  String get russian => 'bahasa Rusia';

  @override
  String get german => 'Jerman';

  @override
  String get french => 'Perancis';

  @override
  String get spanish => 'bahasa Sepanyol';

  @override
  String get italian => 'Itali';

  @override
  String get aiThinking => 'AI sedang berfikir... 🤖';

  @override
  String get added => 'Ditambah';

  @override
  String get aiResults => 'Keputusan AI';

  @override
  String get publishingOptions => 'Pilihan Penerbitan';

  @override
  String get publishNow => 'Terbitkan Sekarang';

  @override
  String get publishNowDesc => 'Bab menjadi kelihatan serta-merta.';

  @override
  String get schedulePublish => 'Jadual Terbitkan';

  @override
  String get schedulePublishDesc => 'Tatal untuk memilih tarikh dan masa.';

  @override
  String get selectDate => 'Pilih Tarikh';

  @override
  String get deleteChapter => 'Padam Bab';

  @override
  String get deleteChapterConfirm =>
      'Adakah anda pasti mahu memadamkan bab ini?';

  @override
  String get draftSaved => 'Draf disimpan.';

  @override
  String get editChapter => 'Edit Bab';

  @override
  String get newChapter => 'Bab Baru';

  @override
  String get chapterTitleLabel => 'Tajuk Bab';

  @override
  String wordCount(int count) {
    return '$count Perkataan';
  }

  @override
  String get attention => 'PERHATIAN!';

  @override
  String get seederWarning =>
      'Ini akan menambah 50 pengguna dan beratus-ratus cerita ke pangkalan data. teruskan?';

  @override
  String get seederSuccess => 'Data ujian berjaya dibuat!';

  @override
  String get fixingData => 'Membetulkan data... Sila tunggu.';

  @override
  String get dataFixed =>
      'Data berjaya diperbaiki! Anda boleh mencari sekarang.';

  @override
  String get logoUpdated => 'LOGO DIKEMASKINI!';

  @override
  String get logoReset => 'TETAP SEMULA KEPADA LOGO LALAI.';

  @override
  String get paymentSuccess => 'PEMBAYARAN BERJAYA.';

  @override
  String get requestRejected => 'PERMINTAAN DITOLAK';

  @override
  String get userVerified => 'PENGGUNA DISAHKAN! TANDA BIRU DIBERI.';

  @override
  String get featuredLimitError =>
      'ANDA HANYA BOLEH TAMBAH 5 BUKU UNTUK DIPAPARKAN.';

  @override
  String get addedToFeatured => 'BUKU DITAMBAH KE PADANG!';

  @override
  String get removedFromFeatured => 'BUKU DIKELUARKAN DARI TAYANGAN!';

  @override
  String get addNewPackage => 'TAMBAH PAKEJ BARU';

  @override
  String get editPackage => 'EDIT PAKEJ';

  @override
  String get coinAmountHint => 'JUMLAH SYiling (Cth: 100)';

  @override
  String get priceHint => 'HARGA (TL) (Cth: 39.99)';

  @override
  String get deleteConfirmation => 'Padamkan Pengesahan';

  @override
  String get packageDeleteWarning => 'PAKEJ INI AKAN DIKELUARKAN DARI KEDAI.';

  @override
  String get adminPanel => 'PANEL ADMIN';

  @override
  String get dashboard => 'PAPAN PEmuka';

  @override
  String get sales => 'JUALAN';

  @override
  String get payments => 'PEMBAYARAN';

  @override
  String get approvals => 'KELULUSAN';

  @override
  String get store => 'KEDAI';

  @override
  String get showcase => 'TAYANGAN';

  @override
  String get settings => 'TETAPAN';

  @override
  String get generalStatus => 'STATUS AM';

  @override
  String get totalRevenue => 'JUMLAH PENDAPATAN';

  @override
  String get totalExpense => 'JUMLAH PERBELANJAAN';

  @override
  String get netProfit => 'UNTUNG BERSIH';

  @override
  String get totalSales => 'JUMLAH JUALAN';

  @override
  String get paidRequests => 'PERMINTAAN DIBAYAR';

  @override
  String get databaseTools => 'ALAT PANGKALAN DATA';

  @override
  String get createTestData => 'CIPTA DATA UJIAN (50 PENGGUNA)';

  @override
  String get fixData => 'BETULKAN DATA SEDIA ADA (Tambah Kata Kunci)';

  @override
  String get searchNameOrEmail => 'CARI NAMA ATAU EMEL';

  @override
  String get noRecordFound => 'TIADA REKOD DITEMUI.';

  @override
  String get noRequests => 'TIADA RAYUAN.';

  @override
  String get noPendingRequests => 'TIADA RAYUAN YANG MENUNGGU.';

  @override
  String get noEmail => 'TIADA EMEL';

  @override
  String get noPackagesAdd => 'TIADA PAKEJ. TAMBAH (+)';

  @override
  String get codexCoin => 'SYILING CODEX';

  @override
  String get searchBookTitle => 'CARI TAJUK BUKU...';

  @override
  String get bookNotFound => 'BUKU TIDAK DIJUMPAI.';

  @override
  String showcaseNumber(int number) {
    return 'Nombor Pameran: $number';
  }

  @override
  String get addToShowcase => 'TAMBAHKAN PADA TAYANGAN';

  @override
  String get full5of5 => 'PENUH (5/5)';

  @override
  String get appearanceLogo => 'PENAMPILAN & LOGO';

  @override
  String get currentLogo => 'LOGO SEMASA';

  @override
  String get uploadLogo => 'MUAT NAIK LOGO';

  @override
  String get resetToDefault => 'TETAP SEMULA KEPADA LALAI';

  @override
  String logoSize(int size) {
    return 'SAIZ LOGO: ${size}px';
  }

  @override
  String get themeColors => 'WARNA TEMA';

  @override
  String get primaryColor => 'Warna Utama';

  @override
  String get backgroundColor => 'WARNA LATAR BELAKANG';

  @override
  String get pickColor => 'Pilih Warna';

  @override
  String get editorsChoice => 'PILIHAN EDITOR';

  @override
  String get readNow => 'BACA SEKARANG';

  @override
  String get storiesOfTheDay => 'KISAH HARI INI 📅';

  @override
  String get completedStoriesSection => 'CERITA SIAP ✅';

  @override
  String get codexPicks => 'PILIHAN CODEX ✨';

  @override
  String get immersiveStories => 'KISAH YANG MENARIK 😲';

  @override
  String get codexOriginals => 'CODEX ASAL';

  @override
  String get popularTrend => 'POPULAR & TRENDING';

  @override
  String get browseCategories => 'LAYARI KATEGORI';

  @override
  String get homeTab => 'Rumah';

  @override
  String get exploreTab => 'MENEROKA';

  @override
  String get writeTab => 'tulis';

  @override
  String get libraryTab => 'PERPUSTAKAAN';

  @override
  String get profileTab => 'PROFIL';

  @override
  String get codexAiEnabled => 'CODEX AI DIDAYAKAN';

  @override
  String get aiRequirementTitle => '💡 Keperluan Sistem';

  @override
  String get aiRequirementBody =>
      'Codex AI ialah kecerdasan berprestasi tinggi yang membolehkan interaksi masa nyata dengan watak cerita. Untuk pengalaman terbaik, kami mengesyorkan spesifikasi berikut:';

  @override
  String get aiWarningRisk =>
      '⚠️ Amaran: Peranti di bawah keperluan mungkin mengalami ketinggalan atau ranap sistem yang tidak dijangka.';

  @override
  String get aiMinRam => '• Minimum 4GB RAM (6GB+ disyorkan)';

  @override
  String get aiGpuRequired => '• GPU dengan sokongan OpenCL';

  @override
  String get startAiChat => 'Mulakan AI Chat';

  @override
  String get writersOfWeek => 'PENULIS MINGGU';

  @override
  String get mostActive => 'PALING AKTIF';

  @override
  String get continueReading => 'TERUSKAN MEMBACA';

  @override
  String get whereYouLeftOff => 'Tempat Anda Berhenti';

  @override
  String get noStories => 'Tiada cerita lagi.';

  @override
  String get writersFlow => 'Aliran Penulis';

  @override
  String get storyDownloading => 'Memuat Turun Cerita...';

  @override
  String get downloadComplete => 'Muat Turun Selesai!';

  @override
  String get deleteConfirmationTitle => 'Padam?';

  @override
  String get deleteConfirmationBody =>
      'Cerita ini akan dipadamkan daripada peranti anda.';

  @override
  String get downloadsDeleted => 'Muat Turun Dipadamkan.';

  @override
  String get addedToLibrary => 'Ditambah pada Perpustakaan!';

  @override
  String get removedFromLibrary => 'Dialih keluar daripada Perpustakaan.';

  @override
  String get offlineWarning => 'Tiada internet dan cerita tidak dimuat turun.';

  @override
  String get offlineSelectChapter => 'Mod Luar Talian: Sila pilih bab.';

  @override
  String get noChapters => 'Belum ada bab.';

  @override
  String get chapter => 'Bab';

  @override
  String get chapters => 'Bab';

  @override
  String get chapterNotDownloaded => 'Bab ini tidak dimuat turun!';

  @override
  String get lockedChapter => 'Bab Terkunci';

  @override
  String get lockedContentWarning =>
      'Ini ialah kandungan Asal Codex. Anda mesti membuka kunci untuk membaca.';

  @override
  String get unlock => 'Buka kunci';

  @override
  String get unlockCost => 'Kos: 5 Syiling';

  @override
  String get chapterUnlockedEnjoy => 'Bab Dibuka! Nikmati.';

  @override
  String get insufficientCoins => 'Syiling tidak mencukupi';

  @override
  String get insufficientCoinsBody =>
      'Anda tidak mempunyai baki yang mencukupi. Pergi ke kedai?';

  @override
  String get goToStore => 'Pergi ke Kedai';

  @override
  String get tipSent => 'Petua Dihantar!';

  @override
  String get supportAuthor => 'Pengarang Sokongan';

  @override
  String get supportAuthorBody =>
      'Jika anda menyukai cerita ini, anda boleh menghantar Syiling untuk menyokong penulis.';

  @override
  String get likes => 'suka';

  @override
  String get comments => 'Komen';

  @override
  String get views => 'pandangan';

  @override
  String get readingTime => 'min baca';

  @override
  String get offlineMode => 'Mod Luar Talian';

  @override
  String get storyDownloadedOfflineMsg =>
      'Cerita ini dimuat turun. Anda boleh mula membaca.';

  @override
  String get deleteOfflineData => 'Padamkan Cerita (Data Luar Talian)';

  @override
  String get noInternetOrStoryNotFound =>
      'Tiada internet atau cerita tidak ditemui.';

  @override
  String get author => 'Pengarang';

  @override
  String get noSummary => 'Tiada ringkasan.';

  @override
  String get summary => 'Ringkasan';

  @override
  String get characters => 'Wira';

  @override
  String get adultWarning => 'DEWASA (18+)';

  @override
  String get general => 'Umum';

  @override
  String get copyrightUnknown => 'Hak Cipta Tidak Diketahui';

  @override
  String get startReading => 'Mulakan Membaca';

  @override
  String get youMayAlsoLike => 'Anda Mungkin Juga Suka';

  @override
  String get cost5Coins => 'Kos: 5 Syiling';

  @override
  String get chapterUnlockedMsg => 'Bab Dibuka! Nikmati.';

  @override
  String get tipSentMsg => 'Petua Dihantar!';

  @override
  String get downloadCompleteMsg => 'Muat Turun Selesai!';

  @override
  String get insufficientBalance => 'BAKI TIDAK MENCUKUPI';

  @override
  String get tipSentSuccess => 'TIP DIHANTAR! 🎉';

  @override
  String get chapterLockedTitle => 'Bab Dikunci';

  @override
  String get chapterLockedDesc =>
      'Anda mesti membuka kunci bab Asal Codex ini untuk membaca.';

  @override
  String get unlockWith5Coins => 'Buka kunci dengan 5 Syiling';

  @override
  String get addInlineComment => 'Tambah Komen Sebaris';

  @override
  String get commentedText => 'Teks Ulasan:';

  @override
  String get yourComment => 'Komen anda:';

  @override
  String get writeYourOpinion => 'Tulis pendapat anda...';

  @override
  String get saveComment => 'Simpan Komen';

  @override
  String get inlineCommentSaved => 'Ulasan sebaris disimpan!';

  @override
  String get chapterComments => 'Komen Bab';

  @override
  String get inlineComments => 'Komen Sebaris';

  @override
  String get beFirstToComment => 'Jadilah yang pertama untuk mengulas!';

  @override
  String get noInlineComments =>
      'Tiada ulasan sebaris lagi. Pilih teks untuk menambah satu!';

  @override
  String get writeChapterComment => 'Tulis komen anda...';

  @override
  String get commentSent => 'Komen dihantar!';

  @override
  String get appearanceSettings => 'Tetapan Penampilan';

  @override
  String get theme => 'Tema';

  @override
  String get dayTheme => 'Hari';

  @override
  String get sepiaTheme => 'Sepia';

  @override
  String get nightTheme => 'Malam';

  @override
  String get fontSize => 'Saiz Font';

  @override
  String get fontType => 'Jenis Fon';

  @override
  String get defaultFont => 'Lalai';

  @override
  String get serifFont => 'Serif';

  @override
  String get monospaceFont => 'Monospace';

  @override
  String get supportWriterTitle => 'PENULIS SOKONGAN 🎁';

  @override
  String get supportWriterDesc =>
      'Hantar syiling untuk berterima kasih kepada pengarang.';

  @override
  String get editProfile => 'EDIT PROFIL';

  @override
  String get setProfilePic => 'Tetapkan Gambar Profil';

  @override
  String get setCoverPic => 'Tetapkan Gambar Muka Depan';

  @override
  String get usernameError =>
      'Nama pengguna mestilah sekurang-kurangnya 4 aksara dan tiada ruang.';

  @override
  String get basicInfo => 'INFO ASAS';

  @override
  String get displayName => 'PAPARAN NAMA';

  @override
  String get usernameLabel => 'USERNAME';

  @override
  String get bioLabel => 'BIO';

  @override
  String get details => 'BUTIRAN';

  @override
  String get location => 'LOKASI';

  @override
  String get birthDateLabel => 'TARIKH LAHIR (DD-MM-YYYY)';

  @override
  String get writingStyle => 'Gaya Penulisan';

  @override
  String get website => 'LAMAN WEB';

  @override
  String get favGenre => 'Genre Kegemaran';

  @override
  String get updateFullStory => 'Kemas kini Kisah Penuh';

  @override
  String get updated => 'Dikemas kini!';

  @override
  String get writerWallet => 'Dompet Penulis 💰';

  @override
  String get pleaseLogin => 'Sila log masuk.';

  @override
  String get walletNotFound => 'Data dompet tidak ditemui.';

  @override
  String get activateWallet => 'Aktifkan Wallet';

  @override
  String get totalEarnings => 'Jumlah Pendapatan';

  @override
  String get earned => 'Diperolehi';

  @override
  String get commission => 'Suruhanjaya';

  @override
  String get net => 'jaring';

  @override
  String get withdrawMoney => 'Keluarkan Wang';

  @override
  String get lastTransactions => 'Transaksi Terakhir';

  @override
  String get noTransactions => 'Tiada transaksi lagi.';

  @override
  String get boughtChapter => 'membeli satu bab';

  @override
  String get withdrawalRequest => 'Permintaan Pengeluaran';

  @override
  String withdrawableAmount(double amount) {
    return 'Boleh ditarik balik: $amount ₺';
  }

  @override
  String get fullName => 'Nama Penuh';

  @override
  String get iban => 'IBAN';

  @override
  String get amountTL => 'Amaun (TL)';

  @override
  String get submitRequest => 'Hantar Permintaan';

  @override
  String get requestReceived => 'Permintaan pengeluaran diterima!';

  @override
  String get newFollower => 'Pengikut Baru 🎉';

  @override
  String get startedFollowingYou => 'mula mengikuti anda!';

  @override
  String get unfollow => 'UNFOLLOW';

  @override
  String get follow => 'Ikut';

  @override
  String get weeklyRank => 'PANGKAT MINGGUAN';

  @override
  String youAreRanked(int rank) {
    return 'ANDA BERKEDUDUKAN #$rank';
  }

  @override
  String get readingStats => 'STATS MEMBACA';

  @override
  String get words => 'PERKATAAN';

  @override
  String get books => 'BUKU';

  @override
  String get points => 'MATA';

  @override
  String get streak => 'STREK';

  @override
  String get badgeCollection => 'KOLEKSI LENCANA';

  @override
  String get favGenres => 'GENRE KEGEMARAN';

  @override
  String get viewTable => 'LIHAT JADUAL';

  @override
  String get stories => 'CERITA';

  @override
  String get boards => 'LEMBAGA';

  @override
  String get achievements => 'PENCAPAIAN';

  @override
  String get about => 'TENTANG';

  @override
  String get addNewPhoto => 'TAMBAH FOTO BARU';

  @override
  String get uploading => 'Memuat naik...';

  @override
  String get boardEmpty => 'PAPAN KOSONG';

  @override
  String get sharePhoto => 'KONGSI FOTO';

  @override
  String get writeDescription => 'Tulis huraian...';

  @override
  String get fastUploadStarted => 'Muat naik pantas bermula...';

  @override
  String get success => 'BERJAYA!';

  @override
  String get deletePhotoWarning =>
      'Foto ini akan dipadamkan secara kekal daripada papan anda.';

  @override
  String get photoDeleted => 'Foto dipadamkan.';

  @override
  String get wordHunter => 'PEMBURU KATA';

  @override
  String get chapterBeast => 'BAB BINATANG';

  @override
  String get masterWriter => 'MASTER WRITER';

  @override
  String get wordWizard => 'WORD WIZARD';

  @override
  String get commentator => 'PENGULAS';

  @override
  String get critic => 'KRITIK';

  @override
  String get phenomenon => 'FENOMENA';

  @override
  String get explorer => 'PENJELAJAH';

  @override
  String get streakCatcher => 'PENANGKAP STREAK';

  @override
  String get librarian => 'PUSTAKA';

  @override
  String noStoriesInCat(String category) {
    return 'Tiada cerita dalam \'$category\'.';
  }

  @override
  String get messages => 'Mesej';

  @override
  String get noMessagesYet => 'Tiada mesej lagi.';

  @override
  String get searchUser => 'Cari pengguna...';

  @override
  String get userNotFound => 'Pengguna tidak ditemui';

  @override
  String get noChatHistory => 'Tiada sejarah. Tanya khabar! 👋';

  @override
  String get photoMessage => '📷 Foto';

  @override
  String get writeMessage => 'Tulis mesej...';

  @override
  String get rooms => 'bilik';

  @override
  String get pinnedMessages => 'Mesej Disemat';

  @override
  String slowModeHint(int count) {
    return 'Mod perlahan aktif (${count}s)';
  }

  @override
  String messageInRoomHint(String roomName) {
    return 'Mesej dalam $roomName...';
  }

  @override
  String get searchMessagesHint => 'Cari dalam mesej...';

  @override
  String get channelType => 'Jenis Saluran';

  @override
  String get generalChannel => 'Umum (Semua orang boleh menyiarkan)';

  @override
  String get announcementChannel => 'Saluran Pengumuman';

  @override
  String get onlyAdminsCanPost => 'Hanya pentadbir boleh membuat siaran.';

  @override
  String get channelName => 'Nama Saluran';

  @override
  String get readingBuddy => 'Kawan Membaca';

  @override
  String get matchModeClosed => 'Mod Padanan Ditutup';

  @override
  String get matchModeDesc =>
      'Dayakan sistem padanan untuk bertemu orang yang membaca buku yang sama seperti anda.\n\nFoto dan minat anda akan bertindak sebagai kad anda.';

  @override
  String get startMatching => 'Mulakan Padanan';

  @override
  String get whoAreYouLookingFor => 'Siapa yang anda cari?';

  @override
  String get everyone => 'Semua orang';

  @override
  String get matchFound => '🔥 PERLAWANAN DITEMUI!';

  @override
  String matchedWith(String name) {
    return 'Anda sepadan dengan $name!';
  }

  @override
  String get startChattingDesc =>
      'Anda boleh mula bersembang dalam skrin Mesej.';

  @override
  String get keepSwiping => 'Terus Leret';

  @override
  String get writeMessageBtn => 'Tulis Mesej';

  @override
  String get noOneLeft => 'Tiada perlawanan lagi buat masa ini.';

  @override
  String noOneInCat(String category) {
    return 'Tiada sesiapa ditemui dalam $category.';
  }

  @override
  String get resetHistoryRetry => 'Tetapkan Semula Sejarah & Cuba Semula';

  @override
  String get sameBookReason => 'Membaca Buku Yang Sama 📖';

  @override
  String get commonInterestsReason => 'Minat Bersama 🎭';

  @override
  String get discoverNewReason => 'Temui Seseorang Baru 👋';

  @override
  String get myLibrary => 'PERPUSTAKAAN SAYA';

  @override
  String get downloads => 'MUAT TURUN';

  @override
  String get libraryEmpty =>
      'Perpustakaan kosong.\nTambah cerita daripada Explore!';

  @override
  String get downloadsEmpty =>
      'Tiada muat turun.\nAnda boleh memuat turun dari butiran cerita.';

  @override
  String get deletingAllNotifications => 'Memadamkan semua pemberitahuan...';

  @override
  String get noNotificationsToDelete => 'Tiada pemberitahuan untuk dipadamkan.';

  @override
  String notificationsDeletedSuccess(int count) {
    return '$count pemberitahuan dipadamkan.';
  }

  @override
  String deleteError(String error) {
    return 'Ralat semasa memadam: $error';
  }

  @override
  String get notifications => 'Pemberitahuan';

  @override
  String get deleteAllConfirm => 'Padam Semua';

  @override
  String get deleteAllWarning =>
      'Semua pemberitahuan akan dipadamkan. Adakah anda pasti?';

  @override
  String get profileInfoMissing =>
      'Maklumat profil tiada. Ralat pendaftaran pemberitahuan.';

  @override
  String get noNotifications => 'Tiada pemberitahuan lagi.';

  @override
  String get newChapterPrefix => 'Bab Baharu:';

  @override
  String get newInlineCommentTitle => 'Komen Sebaris Baharu 💬';

  @override
  String commentedOnSelection(String name) {
    return '$name mengulas pada pilihan anda.';
  }

  @override
  String get deleteAccountWarning =>
      'Jika anda log masuk dalam masa 30 hari, anda boleh memulihkan akaun anda.\nSelepas 30 hari, semua data akan DIPADAMKAN KEKAL.';

  @override
  String get continueBtn => 'TERUSKAN';

  @override
  String get securityCheck => 'SEMAK KESELAMATAN';

  @override
  String get enterPasswordConfirm =>
      'Sila masukkan kata laluan untuk mengesahkan.';

  @override
  String get verificationRequest => 'PERMINTAAN PENGESAHAN';

  @override
  String get verificationRequestDesc =>
      'Adakah anda mengesahkan akaun anda adalah asli dan ketara?\n\nPermintaan akan dibuat dalam Panel Pentadbiran.';

  @override
  String get submitApplication => 'HANTAR PERMOHONAN';

  @override
  String get applicationSent => 'Permohonan berjaya dihantar!';

  @override
  String get verifiedAccount => 'AKAUN DISAHKAN';

  @override
  String get applicationUnderReview => 'PERMOHONAN DALAM SEMAKAN';

  @override
  String get requestVerification => 'MINTA VERIFIKASI';

  @override
  String get account => 'AKAUN';

  @override
  String get logout => 'LOG KELUAR';

  @override
  String get codexStore => 'Kedai Codex 💎';

  @override
  String get webPaymentNotSupported => 'Pembayaran Web Tidak Disokong';

  @override
  String get useMobileForCoins =>
      'Sila gunakan aplikasi mudah alih kami untuk membeli syiling atau menonton iklan.';

  @override
  String get paymentFailed => 'Pembayaran gagal.';

  @override
  String coinsLoadedSuccess(int amount) {
    return 'Berjaya! $amount Syiling dimuatkan.';
  }

  @override
  String get freeCoin => 'Syiling Percuma';

  @override
  String get watchAdEarnCoin => 'Tonton Iklan, Dapatkan 1 Syiling!';

  @override
  String get watch => 'TONTON';

  @override
  String get googlePlayPackages => 'Pakej Google Play';

  @override
  String get appStorePackages => 'Pakej App Store';

  @override
  String get productNotFound => 'Produk tidak ditemui.';

  @override
  String get storeConnectionFailed => 'Sambungan kedai gagal.';

  @override
  String get leaderboard => 'Papan pendahulu 🏆';

  @override
  String get metricWord => 'Firman';

  @override
  String get metricRating => 'Penilaian';

  @override
  String get metricFollower => 'Pengikut';

  @override
  String shareImageText(String url) {
    return 'Semak ini pada apl Codex: $url';
  }

  @override
  String get ended => 'TAMAT';

  @override
  String get continueReadingBtn => 'Teruskan Membaca';

  @override
  String get newMatchGreeting => 'Ia adalah Perlawanan! Katakan Hello 👋';

  @override
  String get ongoing => 'Sedang berlangsung';

  @override
  String get newStory => 'Cerita Baru';

  @override
  String get categorySelectLabel => 'Pemilihan Kategori';

  @override
  String get youngAdult => 'Dewasa Muda';

  @override
  String get newAdult => 'Dewasa Baru';

  @override
  String get adult => 'Dewasa';

  @override
  String get createStoryTitle => 'Cipta Cerita';

  @override
  String get createButton => 'Buat';

  @override
  String get coverSelect => 'Pilih Penutup';

  @override
  String get pickCategory => 'Pilih Kategori';

  @override
  String get addCharacterLabel => 'Tambah Watak';

  @override
  String get targetAudienceLabel => 'Khalayak Sasaran';

  @override
  String get descriptionIntroLabel => 'Pengenalan / Penerangan';

  @override
  String get aiIntroButton => 'Tulis Pengenalan dengan AI';

  @override
  String get introHint => 'Perkenalkan cerita anda secara ringkas...';

  @override
  String get addTagLabel => 'Tambah Tag';

  @override
  String get copyrightsLabel => 'Hak Cipta';

  @override
  String get copyrightTypeLabel => 'Jenis Hak Cipta';

  @override
  String get copyrightAcceptLabel => 'Saya menerima hak cipta dan peraturan.';

  @override
  String get searchHint => 'Cari buku, topik atau tag...';

  @override
  String categorySearchHint(String categoryName) {
    return 'Cari dalam $categoryName...';
  }

  @override
  String get works => 'Berfungsi';

  @override
  String get woman => 'perempuan';

  @override
  String get man => 'Lelaki';

  @override
  String get startChatting => 'Mula Berbual';

  @override
  String get matchScreenTitle => 'Skrin Padanan';

  @override
  String get filter => 'Penapis';

  @override
  String get noMatchesLeft => 'Tiada Perlawanan Lagi';

  @override
  String noMatchesFilter(String gender) {
    return 'Tiada padanan dalam $gender';
  }

  @override
  String get resetHistory => 'Tetapkan Semula Sejarah';

  @override
  String get notSpecified => 'Tidak Dinyatakan';

  @override
  String get catAction => 'Tindakan';

  @override
  String get catSciFi => 'Sci-Fi';

  @override
  String get catDystopia => 'Dystopian';

  @override
  String get catFantasy => 'Fantasi';

  @override
  String get catTeen => 'Fiksyen Remaja';

  @override
  String get catChickLit => 'ChickLit';

  @override
  String get catThriller => 'Thriller';

  @override
  String get catMystery => 'Misteri';

  @override
  String get catHorror => 'Seram';

  @override
  String get catWerewolf => 'Werewolf';

  @override
  String get catNonFiction => 'Bukan Fiksyen';

  @override
  String get catHumor => 'Humor';

  @override
  String get catParanormal => 'paranormal';

  @override
  String get catRomance => 'percintaan';

  @override
  String get catSpiritual => 'rohaniah';

  @override
  String get catPoetry => 'Puisi';

  @override
  String get catHistorical => 'Fiksyen Sejarah';

  @override
  String get catVampire => 'pontianak';

  @override
  String get catLiterary => 'Fiksyen Sastera';

  @override
  String get catFanfic => 'Fanfic';

  @override
  String get catDrama => 'Drama';

  @override
  String get catFuturistic => 'Futuristik';

  @override
  String get catClassics => 'Klasik';

  @override
  String get catBiography => 'Biografi';

  @override
  String get catPhilosophy => 'Falsafah';

  @override
  String get catNovella => 'novella';

  @override
  String get cantStopReading => 'Tidak Boleh Berhenti Membaca';

  @override
  String get home => 'Rumah';

  @override
  String get explore => 'Teroka';

  @override
  String get write => 'tulis';

  @override
  String get library => 'Perpustakaan';

  @override
  String get profile => 'Profil';

  @override
  String get writersOfTheWeek => 'Penulis Minggu ini';

  @override
  String get downloaded => 'Dimuat turun';

  @override
  String get emptyLibrary =>
      'Perpustakaan kosong. Tambahkan cerita baharu daripada Explore.';

  @override
  String get emptyDownloads => 'Tiada cerita dimuat turun lagi.';

  @override
  String get sendTip => 'Hantar Petua';

  @override
  String get profileTitle => 'Profil';

  @override
  String get followers => 'pengikut';

  @override
  String get following => 'Mengikuti';

  @override
  String get readingLists => 'KOLEKSI';

  @override
  String get aboutMe => 'Tentang Saya';

  @override
  String get joined => 'Menyertai';

  @override
  String get logOut => 'LOG KELUAR';

  @override
  String get deleteAccount => 'Padam Akaun';

  @override
  String get noWorksYet => 'Tiada karya dikongsi lagi.';

  @override
  String get noReadingLists => 'Tiada senarai bacaan dibuat lagi.';

  @override
  String get editProfileTitle => 'Edit Profil';

  @override
  String get changeProfilePhoto => 'Tukar Foto Profil';

  @override
  String get changeCoverPhoto => 'Tukar Foto Muka Depan';

  @override
  String get enterUsername => 'Masukkan nama pengguna';

  @override
  String get bioHint => 'Terangkan diri anda secara ringkas...';

  @override
  String get websiteHint => 'Pautan laman web atau media sosial';

  @override
  String get locationHint => 'Bandar, Negara';

  @override
  String get saveChanges => 'Simpan Perubahan';

  @override
  String get profileUpdated => 'Profil berjaya dikemas kini!';

  @override
  String get uploadingImage => 'Memuat naik imej...';

  @override
  String get imageUploadError => 'Ralat memuat naik imej.';

  @override
  String get enterValidUrl => 'Sila masukkan URL yang sah.';

  @override
  String get createdBoards => 'Papan yang Dicipta';

  @override
  String get earnedBadges => 'Lencana Diperolehi';

  @override
  String get totalPoints => 'Jumlah Mata';

  @override
  String get userBio => 'Bio pengguna';

  @override
  String get noBadgesYet => 'Tiada lencana diperoleh lagi.';

  @override
  String get supportButton => 'Sokongan';

  @override
  String get sendGift => 'Hantar Hadiah';

  @override
  String get gift => 'Hadiah';

  @override
  String get supportConfirmTitle => 'Penulis Sokongan';

  @override
  String get supportConfirmMsg =>
      'Adakah anda ingin menghantar Syiling untuk menyokong cerita ini?';

  @override
  String get giftSentThanks => 'Terima kasih atas sokongan anda! 🎁';

  @override
  String get onlineStatus => 'dalam talian';

  @override
  String get offlineStatus => 'Luar talian';

  @override
  String get typingStatus => 'Menaip...';

  @override
  String lastSeen(String time) {
    return 'Terakhir dilihat: $time';
  }

  @override
  String get typeSomething => 'Taip sesuatu...';

  @override
  String get deleteChatTitle => 'Padamkan Sembang';

  @override
  String get deleteChatConfirm =>
      'Sembang ini akan dipadamkan secara kekal. Adakah anda pasti?';

  @override
  String get blockUserTitle => 'Sekat Pengguna';

  @override
  String get blockUserConfirm =>
      'Adakah anda pasti mahu menyekat pengguna ini?';

  @override
  String get muteNotifications => 'Redamkan Pemberitahuan';

  @override
  String get unmuteNotifications => 'Nyahredam Pemberitahuan';

  @override
  String get yesterday => 'Semalam';

  @override
  String get audioMessage => 'Mesej Audio';

  @override
  String get videoMessage => 'video';

  @override
  String get fileMessage => 'Fail';

  @override
  String get markAllRead => 'Tandai semua sebagai dibaca';

  @override
  String get clearAll => 'Kosongkan Semua';

  @override
  String get notificationSettings => 'Tetapan Pemberitahuan';

  @override
  String newFollowerNotif(String name) {
    return '$name mula mengikuti anda.';
  }

  @override
  String likedStoryNotif(String name, String storyTitle) {
    return '$name menyukai cerita anda: $name';
  }

  @override
  String commentedNotif(String name) {
    return '$name mengulas pada cerita anda.';
  }

  @override
  String newChapterNotif(String storyTitle) {
    return 'Bab Baru';
  }

  @override
  String get systemMessage => 'Mesej Sistem';

  @override
  String get earlier => 'Tadi';

  @override
  String get newNotif => 'baru';

  @override
  String get monthlyRank => 'Kedudukan Bulanan';

  @override
  String get allTimeRank => 'Sepanjang Masa';

  @override
  String get topWriters => 'Penulis Teratas';

  @override
  String get topReaders => 'Pembaca Teratas';

  @override
  String get rankColumn => 'pangkat';

  @override
  String get scoreColumn => 'skor';

  @override
  String get userColumn => 'pengguna';

  @override
  String get retention => 'Pengekalan';

  @override
  String get audience => 'Penonton';

  @override
  String get avgReadingTime => 'Purata Masa Membaca';

  @override
  String get readerRetention => 'Pengekalan Pembaca';

  @override
  String get ageGroups => 'Kumpulan Umur';

  @override
  String get dailyReadsTitle => 'Bacaan Harian (14 Hari Terakhir)';

  @override
  String get noDailyData => 'Tiada data harian lagi.';

  @override
  String get dailyDataDesc =>
      'Anda akan melihat graf berasaskan tarikh di sini semasa bacaan bermula.';

  @override
  String get noReadingData => 'Tiada data bacaan lagi.';

  @override
  String get readingDataDesc => 'Graf akan muncul semasa pembaca membaca bab.';

  @override
  String get realReadingStats => 'Statistik bacaan sebenar mengikut bab';

  @override
  String get noAudienceData => 'Data khalayak tidak mencukupi.';

  @override
  String get audienceDataDesc => 'Data akan muncul apabila khalayak bertambah.';

  @override
  String get writerSubscription => 'Langganan Penulis';

  @override
  String get subscribe => 'LANGGAN';

  @override
  String get subscribed => 'Dilanggan';

  @override
  String subscriptionInfo(int amount) {
    return 'Langganan: $amount Syiling / Bulan';
  }

  @override
  String get subscribeConfirm => 'Adakah anda ingin melanggan?';

  @override
  String subscribeDesc(String name, int amount) {
    return 'Sokong pengarang $name dengan melanggan setiap bulan.\n\nKos: $name Syiling';
  }

  @override
  String get insufficientCoinsSub => 'Baki Tidak Mencukupi. Pergi ke kedai?';

  @override
  String get subscriptionSuccess => 'Berjaya melanggan!';

  @override
  String get subscriptionRevenue =>
      'Mendapat manfaat daripada kelebihan pendapatan';

  @override
  String get shareQuote => 'Kongsi Sebut Harga';

  @override
  String get shareAsImage => 'Kongsi sebagai Imej';

  @override
  String get shareOnInstagram => 'Kongsi';

  @override
  String quoteFromStory(String storyTitle) {
    return 'Petikan daripada $storyTitle...';
  }

  @override
  String get codexOriginal => 'CODEX ORIGINAL';

  @override
  String get subscriptionApply => 'Aplikasi Pengarang Pelanggan';

  @override
  String get subscriptionActive => 'Langganan Aktif';

  @override
  String get subscriptionPending => 'Permohonan Langganan Belum Selesai';

  @override
  String get subscriptionDialogTitle => 'PERMOHONAN LANGGANAN';

  @override
  String get subscriptionRequirementMsg =>
      'Untuk memperoleh hasil dan membuka langganan, anda mesti memenuhi:';

  @override
  String get subscriptionRequirement1 => 'Terbitkan sekurang-kurangnya 1 buku';

  @override
  String get subscriptionRequirement2 => '10,000 jumlah bacaan';

  @override
  String get verificationRequirement3 => '1,000 Pengikut';

  @override
  String get verificationRequirementMsg =>
      'Untuk Lencana Disahkan (Tick Biru), anda mesti memenuhi:';

  @override
  String get verificationApply => 'Permohonan Pengesahan Akaun';

  @override
  String get verificationPending => 'Permohonan Pengesahan Belum Selesai';

  @override
  String get verificationActive => 'Akaun Disahkan';

  @override
  String get sendApplication => 'HANTAR PERMOHONAN';

  @override
  String get cleanupFeatured => 'PEMBERSIHAN ENTRI TIDAK SAH';

  @override
  String cleanupFeaturedSuccess(int count) {
    return '$count entri tidak sah dibersihkan.';
  }

  @override
  String subscribeAuthorTitle(String name) {
    return 'Langgan $name!';
  }

  @override
  String get subscribeBenefit =>
      'Akses kandungan eksklusif dan sokong pengarang anda.';

  @override
  String get startSubscription => 'MULAKAN LANGGANAN';

  @override
  String get searchPlaceholder => 'Cari buku atau pengarang...';

  @override
  String get noResultsFound => 'Tiada hasil ditemui';

  @override
  String get offlineSyncError => 'Penyegerakan data luar talian gagal.';

  @override
  String get minWithdrawLimit => 'Had pengeluaran minimum';

  @override
  String get minWithdrawLimitShort => 'Min. tarik diri';

  @override
  String get insufficientLimit => 'Had Tidak Mencukupi';

  @override
  String get giftAndSales => 'Hadiah & Jualan Bab';

  @override
  String get subscriptionEarnings => 'Pendapatan Langganan';

  @override
  String get grossEarnings => 'Pendapatan Kasar:';

  @override
  String get deductionRate => 'Kadar Potongan:';

  @override
  String get netEarnings => 'Pendapatan Bersih:';

  @override
  String get subscriptionIncome => 'Pendapatan Langganan';

  @override
  String get chapterSaleIncome => 'Pendapatan Jualan Bab';

  @override
  String get unknownReader => 'Pembaca Tidak Dikenali';

  @override
  String get globalPaymentInfo => 'Swift / Payoneer / ID Dompet';

  @override
  String get sponsoredAd => 'Iklan Tajaan';

  @override
  String get adDescription => 'Alih keluar iklan dengan mendapatkan Premium!';

  @override
  String get lookNow => 'Semak Sekarang';

  @override
  String crossedPathMsg(String roadName) {
    return 'Anda melintasi laluan di $roadName';
  }

  @override
  String get reportUser => 'Laporkan Pengguna';

  @override
  String get reportReasonDesc => 'Sila nyatakan alasan anda:';

  @override
  String get reason => 'Sebab...';

  @override
  String get userUnblocked => 'Pengguna dinyahsekat.';

  @override
  String get youBlockedThisUser =>
      'Anda telah menyekat pengguna ini. Tidak boleh menghantar mesej.';

  @override
  String get editMessage => 'Sunting';

  @override
  String get deleteMessage => 'Padam Mesej';

  @override
  String get replyMessage => 'Balas';

  @override
  String get messageDeleted => 'Mesej ini telah dipadamkan';

  @override
  String get messageEdited => '(sunting)';

  @override
  String get you => 'awak';

  @override
  String get privacyPolicyTitle => 'Dasar Privasi';

  @override
  String get termsOfUseTitle => 'Syarat Penggunaan';

  @override
  String get privacyPolicyContent =>
      'DASAR PRIVASI & PERLINDUNGAN DATA\nKemas Kini Terakhir: 27 Disember 2025\n\n1. PENGENALAN\nCodex (\"Aplikasi\", \"Kami\"), komited untuk melindungi privasi pengguna kami (\"Pengguna\", \"Anda\"). Dasar Privasi ini menerangkan secara terperinci cara data peribadi anda dikumpul, diproses, disimpan dan dikongsi apabila anda menggunakan aplikasi mudah alih kami.\n\n2. DATA DIKUMPUL\nUntuk menyediakan dan menambah baik perkhidmatan kami, kami mengumpul jenis data berikut:\n\nA. Maklumat yang Anda Berikan:\n• Maklumat Akaun: Alamat e-mel, Nama Pengguna, Kata Laluan (disulitkan) dan Foto Profil disediakan semasa pendaftaran.\n• Kandungan Pengguna (UGC): Cerita yang ditulis, buku, kandungan bab, ulasan, ulasan sebaris dan senarai bacaan yang dibuat.\n• Komunikasi: Surat-menyurat dengan pasukan sokongan kami.\n\nB. Maklumat Dikumpul Secara Automatik:\n• Maklumat Peranti: Model peranti, versi sistem pengendalian, pengecam peranti unik (ID Peranti), alamat IP.\n• Data Penggunaan: Tempoh pembacaan, halaman dilihat, klik, interaksi dan sejarah navigasi dalam apl.\n• Data Lokasi: Data lokasi umum (peringkat negara/bandar) boleh digunakan untuk analitis (tiada penjejakan GPS yang tepat).\n\n3. TUJUAN PENGGUNAAN DATA\nKami menggunakan data yang dikumpul untuk tujuan berikut:\n• Peruntukan Perkhidmatan: Untuk menyediakan ciri teras (membaca/menulis cerita).\n• Pemperibadian: Untuk mengesyorkan buku yang sesuai dengan minat anda dan memaparkan iklan yang berkaitan.\n• Keselamatan: Untuk mengelakkan penipuan, menyekat kandungan spam dan akses akaun selamat.\n• Analitis: Untuk mengukur prestasi aplikasi dan membetulkan pepijat.\n• Kewajipan Undang-undang: Untuk menjawab permintaan undang-undang.\n\n4. PERKHIDMATAN & PERKONGSIAN PIHAK KETIGA\nData anda mungkin dikongsi dengan pembekal perkhidmatan pihak ketiga yang dipercayai berikut untuk pengendalian aplikasi:\n\n• Google Firebase:\n  - Pengesahan: Untuk pengesahan identiti yang selamat.\n  - Firestore & Storage: Untuk menyimpan data dan imej anda dalam awan.\n  - Analitis: Untuk menganalisis statistik penggunaan secara awanama.\n  - Crashlytics: Untuk memeriksa laporan ranap aplikasi.\n\n• Google AdMob:\n  - Menggunakan pengecam peranti (ID Pengiklanan) untuk menyiarkan iklan yang diperibadikan dalam apl.\n\n5. KESELAMATAN DATA\nData anda dilindungi oleh protokol keselamatan standard industri (penyulitan SSL/TLS) dan disimpan pada pelayan Firebase yang selamat. Walau bagaimanapun, tiada penghantaran melalui internet boleh dijamin 100% selamat.\n\n6. PRIVASI KANAK-KANAK\nPermohonan kami tidak bertujuan untuk kanak-kanak di bawah 13 tahun. Jika kami mendapati bahawa kami telah mengumpul data peribadi daripada kanak-kanak di bawah umur 13 tahun dengan sengaja, kami akan memadamkannya serta-merta.\n\n7. PENGHAPUSAN DATA (PADAM AKAUN)\nPengguna boleh memadam akaun mereka dan semua data peribadi secara kekal pada bila-bila masa menggunakan pilihan \"Padam Akaun\" dalam Tetapan. Proses pemadaman tidak boleh diterbalikkan, dan semua kandungan (cerita, ulasan) dialih keluar daripada pangkalan data atau tanpa nama.\n\n8. HUBUNGI KAMI\nJika anda mempunyai soalan tentang dasar ini, sila hubungi kami:\nE-mel: hello@codexstories.com';

  @override
  String get termsOfUseContent =>
      'SYARAT PENGGUNAAN (EULA)\nKemas Kini Terakhir: 27 Disember 2025\n\n1. PIHAK DAN PENERIMAAN\nSyarat Penggunaan ini adalah kontrak yang mengikat antara sesiapa sahaja yang memuat turun dan menggunakan aplikasi Codex (\"Pengguna\") dan Codex (\"Syarikat\"). Dengan menggunakan aplikasi, anda bersetuju menerima syarat ini.\n\n2. KESELAMATAN AKAUN\n• Pengguna bertanggungjawab secara peribadi untuk keselamatan akaun mereka.\n• Perkongsian kata laluan adalah dilarang sama sekali.\n• Mencipta akaun bagi pihak orang lain atau akaun penyamaran adalah tidak dibenarkan.\n\n3. DASAR KANDUNGAN & KELAKUAN PENGGUNA (UGC)\nCodex membolehkan pengguna menghasilkan kandungan. Tindakan berikut adalah DILARANG SAMA SEKALI dan akan mengakibatkan penamatan akaun kekal (larangan):\n\nA. Kandungan Terlarang:\n• Ucapan Kebencian: Diskriminasi dan penghinaan berdasarkan kaum, agama, jantina, orientasi seksual atau asal etnik.\n• Keganasan & Buli: Ugutan, gangguan, galakan bunuh diri atau teks yang mengandungi keganasan melampau.\n• Pornografi: Bahan seksual eksplisit dan sebarang kandungan yang melibatkan penderaan kanak-kanak.\n• Aktiviti Haram: Pengedaran dadah, penjualan senjata, atau hasutan kepada jenayah.\n\nB. Spam & Manipulasi:\n• Komen berulang, kiraan bacaan palsu atau manipulasi sistem.\n\n4. HARTA INTELEK & HAK CIPTA\n• Hak Pengarang: Hak cipta cerita dan buku yang ditulis pada Codex MILIK 100% KEPADA ANDA. Codex tidak menuntut pemilikan ke atas kerja anda.\n• Pemberian Lesen: Dengan memuat naik kandungan ke apl, anda memberikan Codex lesen bebas royalti di seluruh dunia untuk memaparkan, menerbitkan, mempromosikan dan menyimpan kandungan ini dalam apl.\n• Pelanggaran Hak Cipta: Menyalin karya orang lain tanpa kebenaran (plagiarisme) adalah dilarang. Kandungan yang melanggar akan dialih keluar dan akaun pesalah berulang akan ditutup.\n\n5. LANGGANAN & PRODUK MAYA (SYILING)\n• Sistem Syiling: \"Syiling\" yang dibeli dalam apl adalah produk maya dan bukan mata wang sebenar.\n• Polisi Bayaran Balik: Disebabkan sifat barangan digital, pembelian Syiling tidak boleh dikembalikan.\n• Model Pendapatan: Pengarang boleh meminta pembayaran yang diperoleh melalui sistem langganan dalam peraturan dan ambang yang ditetapkan oleh Codex.\n\n6. PENAFIAN\nPermohonan disediakan \"SEBAGAIMANA ADANYA\". Codex tidak menjamin operasi tanpa gangguan atau bebas ralat atau perlindungan data terhadap semua kerugian. Codex tidak bertanggungjawab untuk kandungan yang dikongsi pengguna.\n\n7. PERUBAHAN\nCodex berhak untuk mengemas kini syarat ini pada bila-bila masa. Perubahan besar akan dimaklumkan dalam aplikasi.';

  @override
  String get genreTraveler => 'Pengembara Genre';

  @override
  String get marathonRunner => 'Pelari Marathon';

  @override
  String get speedReader => 'Pembaca Kelajuan';

  @override
  String get libraryWorm => 'Cacing Perpustakaan';

  @override
  String get loyalReader => 'Pembaca Setia';

  @override
  String get consistencyKing => 'Raja Konsisten';

  @override
  String get bestSeller => 'Best Seller';

  @override
  String get lordOfWords => 'Tuhan Kata-kata';

  @override
  String get firstStep => 'Langkah Pertama';

  @override
  String get sharer => 'Pekongsi';

  @override
  String get patron => 'Penaung';

  @override
  String get founder => 'Ahli Pengasas';

  @override
  String get level => 'Tahap';

  @override
  String get locked => 'BERKUNCI';

  @override
  String get writersOfTheDay => 'Penulis Hari ini';

  @override
  String get noCommentsYet => 'Tiada ulasan lagi.';

  @override
  String get storyWorld => 'Dunia Cerita';

  @override
  String get exploreStoryWorld => 'Terokai Dunia Cerita';

  @override
  String get worldAndGlossary => 'Dunia & Glosari';

  @override
  String get timeline => 'Garis masa';

  @override
  String get addCharacter => 'Tambah Watak';

  @override
  String get editCharacter => 'Edit Aksara';

  @override
  String get charNameLabel => 'Nama';

  @override
  String get charRoleLabel => 'Peranan (Cth: Protagonis)';

  @override
  String get charDescLabel => 'Sifat/Keperibadian';

  @override
  String get noCharactersYet => 'Tiada aksara ditambahkan lagi.';

  @override
  String get unnamed => 'Tidak bernama';

  @override
  String get newEntry => 'Kemasukan Baru';

  @override
  String get termNameLabel => 'Nama Istilah';

  @override
  String get descriptionLabel => 'Penerangan';

  @override
  String get typeLocation => 'Lokasi';

  @override
  String get typeTerm => 'Penggal';

  @override
  String get typeLocationLabel => 'Lokasi';

  @override
  String get typeTermLabel => 'Penggal';

  @override
  String get typeItem => 'item';

  @override
  String get typeMagic => 'Sihir';

  @override
  String get noDescription => 'Tiada penerangan.';

  @override
  String get addEvent => 'Tambah Acara';

  @override
  String get eventHint => 'Petunjuk Peristiwa';

  @override
  String get addToPlaylist => 'Tambahkan ke Senarai';

  @override
  String get createPlaylist => 'Buat Senarai Baharu';

  @override
  String get playlistNameHint => 'Nama Senarai (Cth: Cerita Seram Terbaik)';

  @override
  String get noPlaylists => 'Anda tiada senarai.';

  @override
  String get noPublicPlaylists => 'Tiada senarai awam untuk pengguna ini.';

  @override
  String get addedToPlaylist => 'Ditambah pada senarai';

  @override
  String get removedFromPlaylist => 'Dialih keluar daripada senarai';

  @override
  String get deletePlaylistQuestion =>
      'Adakah anda pasti mahu memadamkan senarai ini?';

  @override
  String get discussionTitle => 'Perbincangan';

  @override
  String get discussionPlaceholder => 'Kongsi pendapat anda...';

  @override
  String get globalFeed => 'Global';

  @override
  String get followingFeed => 'Mengikuti';

  @override
  String get repost => 'Siar semula';

  @override
  String get reply => 'Balas';

  @override
  String get loadMore => 'Muatkan Lagi';

  @override
  String characterLimit(int count) {
    return 'Baki: $count';
  }

  @override
  String get reposted => 'Disiarkan semula';

  @override
  String get discussionDetailTitle => 'Butiran Perbincangan';

  @override
  String get discussionDeleted => 'Perbincangan ini dipadamkan.';

  @override
  String get commentsTitle => 'Komen';

  @override
  String get noComments => 'Tiada ulasan lagi.';

  @override
  String get writeComment => 'Tulis komen...';

  @override
  String replyingTo(String userName) {
    return 'Membalas kepada $userName';
  }

  @override
  String get hintReply => 'Tulis balasan...';

  @override
  String get hintComment => 'Tulis komen...';

  @override
  String get selectStory => 'Pilih Cerita';

  @override
  String get searchBook => 'Cari buku...';

  @override
  String get noResults => 'Tiada hasil.';

  @override
  String get anonymous => 'Tanpa Nama';

  @override
  String get emptyFollowing => 'Suapan berikut kosong.';

  @override
  String get quoteShared => 'Petikan dikongsi!';

  @override
  String get quote => 'petikan';

  @override
  String get quoteSubtitle => 'Kongsi dengan komen';

  @override
  String get reportReason => 'Laporkan sebab...';

  @override
  String get writeSomething => 'Tulis sesuatu...';

  @override
  String get authorLabel => 'Pengarang';

  @override
  String get readButton => 'BACA';

  @override
  String shareText(String content) {
    return '$content \n\nDikongsi pada apl Codex.';
  }

  @override
  String get timeJustNow => 'tadi';

  @override
  String timeMinutes(int count) {
    return '$count minit yang lalu';
  }

  @override
  String timeHours(int count) {
    return '$count jam yang lalu';
  }

  @override
  String timeDays(int count) {
    return '$count hari yang lalu';
  }

  @override
  String get popularSearches => 'Carian Popular';

  @override
  String get discussionsTab => 'Perbincangan';

  @override
  String get booksTab => 'Buku';

  @override
  String get noDiscussionFound => 'Tiada perbincangan yang sepadan ditemui.';

  @override
  String get incomeSection => 'pendapatan';

  @override
  String get blockUser => 'Pengguna yang Disekat';

  @override
  String get noBlockedUsers => 'Tiada pengguna yang disekat.';

  @override
  String get unblockSuccess => 'Pengguna dinyahsekat.';

  @override
  String get userBlocked => 'Pengguna Disekat';

  @override
  String get reportSent => 'Laporan dihantar.';

  @override
  String get userBlockedDescription =>
      'Anda tidak boleh melihat profil ini kerana anda menyekat pengguna ini.';

  @override
  String get unblockUserCapital => 'NYAHSEKAT';

  @override
  String get addToList => 'Tambahkan ke Senarai';

  @override
  String get createNewList => 'Buat Senarai Baharu';

  @override
  String get listNameHint => 'Nama Senarai (Cth: Kisah Sedih)';

  @override
  String get noListsYet => 'Anda belum mempunyai senarai.';

  @override
  String get untitledList => 'Senarai Tanpa Tajuk';

  @override
  String get seeAll => 'Lihat Semua';

  @override
  String get noTrendingTags => 'Tiada teg sohor kini';

  @override
  String get quickSearch => 'Carian Pantas';

  @override
  String get trendingTitle => 'Trend untuk Anda';

  @override
  String get confirmPassword => 'Sahkan Kata Laluan Baharu';

  @override
  String get passwordsDoNotMatch => 'Kata laluan tidak sepadan.';

  @override
  String get usernameAlreadyExists =>
      'Nama pengguna sudah diambil, sila cuba yang lain.';

  @override
  String get googleAccountRestored => 'Akaun lama berjaya dipulihkan.';

  @override
  String get ageRequiredForGoogle =>
      'Sila pilih tarikh lahir untuk meneruskan.';

  @override
  String get emailAlreadyInUse => 'E-mel sudah digunakan.';

  @override
  String get weakPassword => 'Kata laluan terlalu lemah.';

  @override
  String get passwordWrong => 'Kata laluan salah';

  @override
  String get logoutConfirmation => 'Adakah anda pasti mahu log keluar?';

  @override
  String get pioneerBadge => 'perintis';

  @override
  String get pioneerBadgeDesc => 'Ahli awal Codex';

  @override
  String registrationRank(int rank) {
    return 'Kedudukan Pendaftaran: $rank';
  }

  @override
  String get verifiedBadge => 'Disahkan';

  @override
  String get verifiedBadgeDesc => 'Penulis Disahkan';

  @override
  String get wordHunterDesc => 'Menjumpai 10,000 patah perkataan';

  @override
  String get chapterBeastDesc => 'Baca 50 bab';

  @override
  String get genreTravelerDesc => 'Baca dalam 5 genre berbeza';

  @override
  String get marathonRunnerDesc => 'Baca selama 3 jam tanpa henti';

  @override
  String get speedReaderDesc => 'Menghabiskan buku dalam satu hari';

  @override
  String get libraryWormDesc => 'Menambah 20 buku ke perpustakaan';

  @override
  String get loyalReaderDesc => 'Log masuk selama 7 hari berturut-turut';

  @override
  String get consistencyKingDesc => 'Menulis setiap hari selama sebulan';

  @override
  String get bestSellerDesc => 'Mencapai 1,000 pembaca';

  @override
  String get lordOfWordsDesc => 'Menulis lebih 100,000 patah perkataan';

  @override
  String get firstStepDesc => 'Diterbitkan cerita pertama';

  @override
  String get sharerDesc => 'Berkongsi 10 cerita dengan rakan-rakan';

  @override
  String get patronDesc => 'Menyokong pengarang dengan syiling';

  @override
  String get founderDesc => 'Salah satu daripada 100 ahli terawal';

  @override
  String get like => 'Suka';

  @override
  String get nope => 'Tidak';

  @override
  String get superLike => 'Suka Super';

  @override
  String get swipeLimitReached => 'Mencapai had leret harian!';

  @override
  String get hour => 'jam';

  @override
  String get minute => 'min';

  @override
  String get second => 'sec';

  @override
  String get charImageLabel => 'Imej Watak';

  @override
  String get editEntry => 'Edit Entri';

  @override
  String get type => 'taip';

  @override
  String get noEntriesYet => 'Tiada penyertaan lagi.';

  @override
  String get editEvent => 'Edit Acara';

  @override
  String get noEventsYet => 'Belum ada acara.';

  @override
  String get search => 'Cari';

  @override
  String get matureContentInfo =>
      'Adakah cerita ini mengandungi kandungan matang (kekerasan, slanga atau seksualiti)?';

  @override
  String get freeChaptersCount => 'Kiraan Bab Percuma';

  @override
  String get storyTitleHint => 'Beri tajuk cerita anda...';

  @override
  String get freeChaptersCountLabel => 'Kiraan Bab Percuma';

  @override
  String get storySummaryHint =>
      'Tulis ringkasan ringkas untuk menarik pembaca.';

  @override
  String get trending => 'Trending';

  @override
  String get newLabel => 'BARU';

  @override
  String get mostPopularWork => 'Kerja Paling Popular';

  @override
  String get joinedAt => 'Menyertai Pada';

  @override
  String get socialMedia => 'Media Sosial';

  @override
  String get months => 'bulan';

  @override
  String get paymentMethodInfo => 'Maklumat Kaedah Pembayaran';

  @override
  String get paymentMethodHint => 'Pilih atau tambah kaedah pembayaran';

  @override
  String get systemDeduction => 'Potongan Sistem';

  @override
  String get popularFeed => 'Suapan Popular';

  @override
  String get discussionSearchHint => 'Cari buku, topik atau tag...';

  @override
  String viewReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Lihat $count balasan',
      one: 'Lihat 1 balasan',
    );
    return '$_temp0';
  }

  @override
  String storiesInList(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Cerita',
      one: '1 Cerita',
    );
    return '$_temp0';
  }

  @override
  String sharePlaylistMsg(String name, int count) {
    return 'Lihat senarai \'$name\'! Mengandungi $name cerita.';
  }

  @override
  String get sharePost => 'Kongsi';

  @override
  String get noDiscussions => 'Sunyi di sini. Pecah kesunyian!';

  @override
  String get social => 'sosial';

  @override
  String get system => 'Sistem';

  @override
  String get notificationsTitle => 'Pemberitahuan';

  @override
  String get unblockUser => 'Nyahsekat';

  @override
  String get charactersLabel => 'Watak';

  @override
  String get today => 'Hari ini';

  @override
  String get startDiscussion => 'Mulakan Perbincangan';

  @override
  String get reportPost => 'Laporan';

  @override
  String get legalSection => 'sah';

  @override
  String get noTrending => 'Belum trending lagi';

  @override
  String get amount => 'Jumlah';

  @override
  String get invalidFeaturedCleared =>
      'Entri yang ditampilkan tidak sah dibersihkan.';

  @override
  String get blockConfirmation =>
      'Adakah anda pasti mahu menyekat pengguna ini?';

  @override
  String get recommendationsForYou => 'Cadangan untuk Anda';

  @override
  String get noRecommendations => 'Tiada cadangan lagi.';

  @override
  String get noStoriesFound => 'Tiada cerita ditemui.';

  @override
  String get users => 'Pengguna';

  @override
  String get searchForUsers => 'Taip untuk mencari pengguna...';

  @override
  String get noUsersFound => 'Tiada pengguna ditemui.';

  @override
  String get requests => 'Permintaan';

  @override
  String get matches => 'Perlawanan';

  @override
  String get noMatchesYet => 'Belum ada perlawanan.';

  @override
  String get selected => 'Dipilih';

  @override
  String get mostLikedChapter => 'Bab Paling Disukai';

  @override
  String get cantMessage => 'Tidak boleh menghantar mesej';

  @override
  String get copy => 'salin';

  @override
  String get addSection => 'Tambah Bahagian';

  @override
  String get popularTags => 'Tag Popular';

  @override
  String get writerStats => 'Statistik Penulis';

  @override
  String get mustLogin => 'Anda Mesti Log Masuk';

  @override
  String get readyToExploreWorld => 'Bersedia untuk meneroka dunia baharu?';

  @override
  String get viewWorld => 'Lihat Dunia';

  @override
  String get resume => 'Sambung semula';

  @override
  String get finish => 'Selesai';

  @override
  String get tags => 'Tag';

  @override
  String get adultContentWarning => 'Amaran Kandungan Matang (18+)';

  @override
  String get freeChapters => 'Bab Percuma';

  @override
  String get codexPremium => 'CODEX PREMIUM';

  @override
  String get proLabel => 'PRO';

  @override
  String get user => 'pengguna';

  @override
  String get photoSent => '📸 Gambar dihantar';

  @override
  String get photoMessage2 => '📸 Foto';

  @override
  String get contentLoadError => 'Ralat memuatkan kandungan.';

  @override
  String get paymentError => 'Ralat pembayaran';

  @override
  String get errorGeneric => 'ralat';

  @override
  String get storyLanguage => 'Bahasa Cerita';

  @override
  String get contentLanguagePref => 'Keutamaan Bahasa Kandungan';

  @override
  String get contentLangDesc =>
      'Kandungan bahasa manakah yang anda ingin lihat pada halaman Teroka?';

  @override
  String get contentSection => 'KANDUNGAN';

  @override
  String get chinese => 'cina';

  @override
  String get hindi => 'Hindi';

  @override
  String get portuguese => 'Portugis';

  @override
  String get japanese => 'Jepun';

  @override
  String get arabic => 'bahasa arab';

  @override
  String get korean => 'Korea';

  @override
  String get sendFeedback => 'Hantar Maklum Balas';

  @override
  String get feedbackPlaceholder => 'Tulis ralat, cadangan atau aduan...';

  @override
  String get feedbackSent => 'Mesej dihantar!';

  @override
  String get noFeedback => 'Tiada mesej lagi.';

  @override
  String get writeReply => 'Tulis jawapan anda...';

  @override
  String get replySent => 'Balasan dihantar!';

  @override
  String get systemAndFeedback => 'Sistem';

  @override
  String get signature => 'Tandatangan';

  @override
  String get codexTeam => 'Pasukan CODEX';

  @override
  String get feedbackTitle => 'Maklum balas';

  @override
  String get feedbackSubtitle => 'Kami ingin mendengar daripada anda!';

  @override
  String get feedbackHint => 'Tulis maklum balas anda di sini...';

  @override
  String get feedbackError =>
      'Maklum balas tidak dapat dihantar. Sila cuba lagi kemudian.';

  @override
  String get feedbackTypeLabel => 'Jenis Maklum Balas';

  @override
  String get bugReport => 'Laporan pepijat';

  @override
  String get featureRequest => 'Permintaan Ciri';

  @override
  String get generalFeedback => 'Maklum Balas Umum';

  @override
  String get selectFeedbackType => 'Pilih jenis maklum balas';

  @override
  String get feedbackTypeRequired => 'Jenis maklum balas diperlukan.';

  @override
  String get yourMessage => 'Mesej Anda';

  @override
  String get adminReply => 'Balas Admin';

  @override
  String get waitingForReply => 'Menunggu balasan...';

  @override
  String get updateAvailableTitle => 'Kemas Kini Baharu Tersedia!';

  @override
  String get updateAvailableDesc =>
      'Muat turun kemas kini untuk pengalaman yang lebih baik dan ciri baharu.';

  @override
  String get updateRequiredDesc =>
      'Anda mesti memasang kemas kini ini untuk terus menggunakan apl.';

  @override
  String get updateNowButton => 'Kemas kini Sekarang';

  @override
  String get updateLaterButton => 'Nanti';

  @override
  String get updateRequiredWarning => 'Kemas kini ini diperlukan';

  @override
  String get tutorialHomeWalletTitle => 'Dompet & Kedai';

  @override
  String get tutorialHomeWalletDesc =>
      'Lihat baki Codex Coin anda dan beli syiling baharu dari kedai.';

  @override
  String get tutorialHomeNotificationsTitle => 'Pemberitahuan';

  @override
  String get tutorialHomeNotificationsDesc =>
      'Dapatkan pemberitahuan segera tentang cerita anda dan pengikut baharu.';

  @override
  String get tutorialHomeChatTitle => 'Mesej';

  @override
  String get tutorialHomeChatDesc => 'Mesej dengan penulis dan pembaca lain.';

  @override
  String get tutorialHomeForumTitle => 'Forum & Perbincangan';

  @override
  String get tutorialHomeForumDesc =>
      'Gunakan di sini untuk berinteraksi dengan komuniti dan membincangkan topik.';

  @override
  String get tutorialHomeWriteTitle => 'Tulis Cerita';

  @override
  String get tutorialHomeWriteDesc =>
      'Klik butang ini untuk mencipta cerita anda sendiri dan mengumumkannya kepada dunia.';

  @override
  String get tutorialHomeProfileTitle => 'Profil Saya';

  @override
  String get tutorialHomeProfileDesc =>
      'Pergi ke sini untuk mengurus cerita dan tetapan profil anda.';

  @override
  String get tutorialHomeMatchTitle => 'Perlawanan Penulis';

  @override
  String get tutorialHomeMatchDesc =>
      'Gunakan butang ini untuk menemui dan padankan dengan penulis baharu! Jom cuba.';

  @override
  String get tutorialChatNewMsgTitle => 'Mesej Baru';

  @override
  String get tutorialChatNewMsgDesc => 'Mulakan sembang baharu dari sini.';

  @override
  String get tutorialChatSearchTitle => 'Cari';

  @override
  String get tutorialChatSearchDesc => 'Cari dalam sembang sedia ada anda.';

  @override
  String get tutorialProfileEditTitle => 'Edit Profil';

  @override
  String get tutorialProfileEditDesc =>
      'Kemas kini bio, nama pengguna dan foto profil anda di sini.';

  @override
  String get tutorialProfileSettingsTitle => 'tetapan';

  @override
  String get tutorialProfileSettingsDesc =>
      'Urus pilihan apl, tetapan privasi dan tema di sini.';

  @override
  String get tutorialSearchTitle => 'Carian Komprehensif';

  @override
  String get tutorialSearchDesc =>
      'Cari mengikut nama cerita, pengarang atau kata kunci.';

  @override
  String get tutorialSearchCategoriesTitle => 'Kategori';

  @override
  String get tutorialSearchCategoriesDesc =>
      'Tapis cerita dengan memilih genre yang anda minati.';

  @override
  String get tutorialDiscussionTitle => 'Topik Perbincangan';

  @override
  String get tutorialDiscussionDesc =>
      'Lihat perbincangan semasa di mana anda boleh berinteraksi dengan komuniti.';

  @override
  String get tutorialDiscussionAddTitle => 'Buka Topik Baharu';

  @override
  String get tutorialDiscussionAddDesc =>
      'Gunakan butang ini untuk memulakan topik perbincangan anda sendiri.';

  @override
  String get tutorialCoinPackagesTitle => 'Pakej Syiling Codex';

  @override
  String get tutorialCoinPackagesDesc =>
      'Dapatkan syiling untuk mengakses cerita asal dan menyokong penulis.';

  @override
  String get tutorialCoinFreeTitle => 'Syiling Percuma';

  @override
  String get tutorialCoinFreeDesc =>
      'Dapatkan syiling percuma dengan menonton iklan atau bonus harian.';

  @override
  String get tutorialLeaderboardFiltersTitle => 'Penapis Kedudukan';

  @override
  String get tutorialLeaderboardFiltersDesc =>
      'Lihat mingguan, bulanan atau sepanjang masa.';

  @override
  String get tutorialLeaderboardListTitle => 'podium';

  @override
  String get tutorialLeaderboardListDesc =>
      'Temui penulis dan cerita paling popular bagi apl itu.';

  @override
  String get tutorialCreateStoryCoverTitle => 'Muka Depan Cerita';

  @override
  String get tutorialCreateStoryCoverDesc =>
      'Muat naik foto muka depan yang menarik untuk menarik perhatian pembaca.';

  @override
  String get tutorialCreateStoryDetailsTitle => 'Butiran Cerita';

  @override
  String get tutorialCreateStoryDetailsDesc =>
      'Tentukan cerita anda dengan menetapkan tajuk, ringkasan dan genre.';

  @override
  String get tutorialWriteStatsTitle => 'Statistik Penulis';

  @override
  String get tutorialWriteStatsDesc =>
      'Jejaki jumlah bacaan, suka dan pengikut cerita anda di sini.';

  @override
  String get tutorialWriteCreateTitle => 'Cipta Cerita Baru';

  @override
  String get tutorialWriteCreateDesc =>
      'Lepaskan imaginasi anda! Gunakan butang ini untuk mula menulis cerita baharu.';

  @override
  String get tutorialReadingSettingsTitle => 'Tetapan Penampilan';

  @override
  String get tutorialReadingSettingsDesc =>
      'Laraskan saiz fon, jenis dan warna latar belakang yang anda suka.';

  @override
  String get tutorialReadingTtsTitle => 'Bacaan Suara';

  @override
  String get tutorialReadingTtsDesc =>
      'Nak dengar cerita? Mulakan bacaan suara dengan butang ini.';

  @override
  String get tutorialReadingLikeTitle => 'Like dan Komen';

  @override
  String get tutorialReadingLikeDesc =>
      'Suka cerita untuk menyokong pengarang dan berkongsi pemikiran dalam komen.';

  @override
  String get tutorialMatchCardTitle => 'Kad Penulis';

  @override
  String get tutorialMatchCardDesc =>
      'Lihat profil penulis dan cerita popular di sini.';

  @override
  String get tutorialMatchLikeTitle => 'Suka';

  @override
  String get tutorialMatchLikeDesc =>
      'Leret ke kanan atau tekan butang ini untuk menyukai penulis.';

  @override
  String get tutorialMatchDislikeTitle => 'lulus';

  @override
  String get tutorialMatchDislikeDesc =>
      'Leret ke kiri atau tekan butang ini jika tidak berminat.';

  @override
  String get tutorialMatchSuperLikeTitle => 'Suka Super';

  @override
  String get tutorialMatchSuperLikeDesc =>
      'Suka sangat? Super Suka untuk menarik perhatian!';

  @override
  String get tutorialSkip => 'SKIP';

  @override
  String get tutorialContinueReadingTitle => 'Teruskan Membaca';

  @override
  String get tutorialContinueReadingDesc =>
      'Teruskan cerita anda dari tempat anda berhenti.';

  @override
  String get tutorialStoryCardsTitle => 'Kad Cerita';

  @override
  String get tutorialStoryCardsDesc =>
      'Ketik untuk mula membaca atau melihat butiran.';

  @override
  String get tutorialLibraryTitle => 'Perpustakaan Anda';

  @override
  String get tutorialLibraryDesc =>
      'Akses cerita, muat turun dan senarai bacaan anda yang disimpan di sini.';

  @override
  String get tutorialMenuSettingsTitle => 'Menu dan Tetapan';

  @override
  String get tutorialMenuSettingsDesc =>
      'Cari tetapan, pilihan tema, papan pendahulu dan banyak lagi dalam menu ini.';

  @override
  String get tutorialWelcomeTitle => 'Selamat datang ke Codex!';

  @override
  String get tutorialWelcomeDesc =>
      'Mari perkenalkan apl itu kepada anda. Ketik di mana-mana untuk meneruskan atau melangkau lawatan.';

  @override
  String get totalLabel => 'jumlah';

  @override
  String get reactionsLabel => 'Reaksi';

  @override
  String get voiceNotesLabel => 'Nota Suara';

  @override
  String get recordLabel => 'Rekod';

  @override
  String get noVoiceNotes => 'Tiada nota suara lagi';

  @override
  String get firstVoiceNotePrompt => 'Tinggalkan nota suara pertama!';

  @override
  String get microphonePermissionRequired => 'Kebenaran mikrofon diperlukan';

  @override
  String get saveVoiceNote => 'Simpan Nota Suara';

  @override
  String paragraphRecordingLabel(int index) {
    return 'Rakaman suara untuk perenggan $index';
  }

  @override
  String maxRecordingTime(String time) {
    return 'Maks $time';
  }

  @override
  String get startRecordingPrompt => 'Ketik butang untuk mula merakam';

  @override
  String get voiceNoteUploadError => 'Muat naik nota suara gagal';

  @override
  String get report => 'Laporan';

  @override
  String get podcastStudio => 'Studio Podcast';

  @override
  String get soundEffects => 'Kesan Bunyi';

  @override
  String get startNarrationPrompt =>
      'Ketik butang rekod untuk mula menceritakan bab';

  @override
  String get narrationUploading => 'Narasi memuat naik...';

  @override
  String get narrationUploadSuccess => 'Berjaya dimuat naik!';

  @override
  String get narrationUploadError => 'Muat naik gagal';

  @override
  String get selectNarration => 'Pilih Narasi';

  @override
  String narratorLabel(String name) {
    return 'Pencerita: $name';
  }

  @override
  String get noNarrations => 'Tiada riwayat lagi';

  @override
  String get firstNarrationPrompt => 'Rakam buku audio pertama!';

  @override
  String get pendingNarrationsEmpty => 'Tiada riwayat yang belum selesai';

  @override
  String get approve => 'Luluskan';

  @override
  String get nowPlaying => 'SEKARANG BERMAIN';

  @override
  String get sleepTimer => 'Pemasa Tidur';

  @override
  String minutesLabel(int minutes) {
    return '$minutes minit';
  }

  @override
  String get endOfChapter => 'Tamat bab';

  @override
  String stopAfterMinutes(int minutes) {
    return 'Berhenti selepas $minutes minit';
  }

  @override
  String get newAudioChapter => 'Bab Audio Baharu';

  @override
  String get editAudioChapter => 'Edit Bab';

  @override
  String get recordingStatusLabel => 'Rakaman...';

  @override
  String get recordingCompleteLabel => 'Rakaman Selesai';

  @override
  String get rerecordLabel => 'Rakam semula';

  @override
  String get readyToRecordLabel => 'Sedia untuk Rakam';

  @override
  String get startRecordingActionLabel => 'Ketik butang untuk mula merakam';

  @override
  String get storyFormat => 'Format Cerita';

  @override
  String get writtenStory => 'Cerita Bertulis';

  @override
  String get writeText => 'Tulis sebagai teks';

  @override
  String get audioStory => 'Cerita Audio';

  @override
  String get recordAudio => 'Rakam sebagai audio';

  @override
  String get audioStoryInfo =>
      'Anda akan merakam cerita anda sebagai audio. Anda boleh membaca setiap bab dengan mikrofon.';

  @override
  String get effectRain => 'hujan';

  @override
  String get effectThunder => 'Guruh';

  @override
  String get effectWind => 'Angin';

  @override
  String get effectFire => 'kebakaran';

  @override
  String get effectOcean => 'Gelombang Lautan';

  @override
  String get effectBirds => 'burung';

  @override
  String get effectFootsteps => 'Langkah kaki';

  @override
  String get effectDoor => 'Pembukaan Pintu';

  @override
  String get effectKnock => 'Mengetuk Pintu';

  @override
  String get effectGlass => 'Pecah Kaca';

  @override
  String get effectSuspense => 'Suspen';

  @override
  String get effectRomantic => 'Romantik';

  @override
  String get effectHappy => 'gembira';

  @override
  String get effectSad => 'Sedih';

  @override
  String get effectHorror => 'Seram';

  @override
  String get effectCrowd => 'Orang ramai';

  @override
  String get effectCity => 'Bandar';

  @override
  String get effectForest => 'Hutan';

  @override
  String get anonymousLabel => 'Tanpa Nama';

  @override
  String get categoryNature => 'alam semula jadi';

  @override
  String get categoryAction => 'Tindakan';

  @override
  String get categoryMusic => 'Muzik';

  @override
  String get categoryAmbience => 'suasana';

  @override
  String get pleaseEnterChapterTitle => 'Sila masukkan tajuk bab';

  @override
  String get pleaseRecordAudio => 'Sila rakam audio';

  @override
  String get paragraph => 'Perenggan';

  @override
  String get noPendingNarrations => 'Tiada riwayat yang belum selesai';

  @override
  String effectsCount(int count) {
    return '$count kesan';
  }

  @override
  String get studioGain => 'Keuntungan';

  @override
  String get studioReverb => 'Reverb';

  @override
  String get studioNoiseReduction => 'Pengurangan Bunyi';

  @override
  String get micSettings => 'Tetapan Mic';

  @override
  String get waveform => 'bentuk gelombang';

  @override
  String get fromYourVoice => 'Dari Suara Anda';

  @override
  String get listenNow => 'Dengar Sekarang';

  @override
  String get minutes => 'minit';

  @override
  String get effectPiano => 'Piano';

  @override
  String get speed => 'Kelajuan';

  @override
  String get likeVerb => 'Suka';

  @override
  String get studioRecording => 'Rakaman';

  @override
  String get studioPaused => 'Dijeda';

  @override
  String get studioResume => 'Sambung semula';

  @override
  String get studioStop => 'Berhenti';

  @override
  String get studioTrimStart => 'Pangkas Mula';

  @override
  String get studioTrimEnd => 'Trim End';

  @override
  String get studioDeleteSegment => 'Padamkan Segmen';

  @override
  String get studioNoiseRemoval => 'Penghapusan Bunyi';

  @override
  String get studioAudioCleaning => 'Pembersihan Audio';

  @override
  String get studioEffectsLibrary => 'Pustaka Kesan';

  @override
  String get authorNote => 'Nota Pengarang';

  @override
  String get listenAuthorNote => 'Dengar Nota Pengarang';

  @override
  String get addToCollection => 'Tambahkan pada Koleksi';

  @override
  String get createCollection => 'Buat Koleksi';

  @override
  String get collectionName => 'Nama Koleksi';

  @override
  String get myCollections => 'Koleksi Saya';

  @override
  String get readyToRecord => 'Sedia untuk Rakam';

  @override
  String get script => 'Skrip';

  @override
  String get autoScroll => 'Tatal Auto';

  @override
  String get discardRecordingTitle => 'Buang Rakaman';

  @override
  String get discardRecordingDesc => 'Buang Penerangan Rakaman';

  @override
  String get uploadSuccess => 'Kejayaan Muat Naik';

  @override
  String uploadFailed(String error) {
    return 'Muat naik Gagal';
  }

  @override
  String get narrationPublishedTitle => 'Riwayat Diterbitkan';

  @override
  String get narrationPublishedDesc => 'Penerangan Terbitan Narasi';

  @override
  String get micPermissionRequired => 'Kebenaran mikrofon diperlukan';

  @override
  String get giftLabel => 'Label Hadiah';

  @override
  String get bookmark => 'Penanda buku';

  @override
  String get bookmarkAdded => 'Penanda halaman ditambah';

  @override
  String get bookmarkRemoved => 'Penanda halaman dialih keluar';

  @override
  String get selectGift => 'Pilih Hadiah';

  @override
  String giftSent(String name) {
    return 'Hadiah dihantar kepada: $name';
  }

  @override
  String get premiumListening => 'Mendengar Premium';

  @override
  String get noCollectionsYet => 'Tiada koleksi lagi.';

  @override
  String get createFirstCollection => 'Buat koleksi pertama anda!';

  @override
  String storiesCount(int count) {
    return '$count cerita';
  }

  @override
  String get addedToCollection => 'Ditambah pada koleksi';

  @override
  String get removedFromCollection => 'Dialih keluar daripada koleksi';

  @override
  String get reviewRecording => 'Semakan Rakaman';

  @override
  String get rerecord => 'Rakam semula';

  @override
  String get exitRecordingTitle => 'Keluar dari Rakaman';

  @override
  String get exitRecordingMessage => 'Keluar Mesej Rakaman';

  @override
  String get effectAdded => 'Kesan Ditambah';

  @override
  String get cutRegions => 'Potong Kawasan';

  @override
  String get recording => 'Rakaman';

  @override
  String get ready => 'sedia';

  @override
  String get voiceNote => 'Nota Suara';

  @override
  String get ecoCancellation => 'Pembatalan Eko';

  @override
  String get audioCompression => 'Pemampatan Audio';

  @override
  String get scriptReading => 'Membaca';

  @override
  String get scriptWriting => 'Menulis';

  @override
  String get scriptWritingHint => 'Petua Penulisan Skrip';

  @override
  String get enterScriptHint => 'Masukkan Petunjuk Skrip';

  @override
  String get audioEditor => 'Editor Audio';

  @override
  String get trimAudio => 'Potong Audio';

  @override
  String get audioEffects => 'Kesan Audio';

  @override
  String get fadeEffects => 'Kesan Pudar';

  @override
  String get backgroundMusic => 'Muzik Latar Belakang';

  @override
  String get noiseReduction => 'Pengurangan Bunyi';

  @override
  String get bassBoost => 'Peningkatan Bass';

  @override
  String get reverb => 'Reverb';

  @override
  String get duration => 'Tempoh';

  @override
  String get applyChanges => 'Gunakan Perubahan';

  @override
  String get bgMusicRain => 'hujan';

  @override
  String get bgMusicForest => 'Hutan';

  @override
  String get bgMusicPiano => 'piano';

  @override
  String get bgMusicLofi => 'Lofi';

  @override
  String get bgMusicOcean => 'Lautan';

  @override
  String get bgMusicCafe => 'Kafe';

  @override
  String get equalizer => 'Penyamaan';

  @override
  String get bass => 'Bass';

  @override
  String get treble => 'Treble';

  @override
  String get reset => 'Tetapkan semula';

  @override
  String get addBookmark => 'Tambah Penanda Halaman';

  @override
  String get bookmarks => 'Penanda buku';

  @override
  String get noBookmarks => 'Tiada penanda halaman lagi.';

  @override
  String get downloadForOffline => 'Muat turun Luar Talian';

  @override
  String get downloading => 'Memuat turun...';

  @override
  String get deleteDownload => 'Padam Muat Turun';

  @override
  String get deleteDownloadConfirm => 'Padam Muat Turun Sahkan';

  @override
  String get shareAtTime => 'Kongsi pada Masa';

  @override
  String get searchWord => 'Cari Word';

  @override
  String get chapterTitle => 'Tajuk Bab';

  @override
  String get apply => 'Mohon';

  @override
  String get maxDistance => 'Jarak Maks';

  @override
  String get defaultUserName => 'pengguna';

  @override
  String get insufficientCoinsForSuperLike =>
      'Syiling tidak mencukupi untuk Pilihan Editor!';

  @override
  String get km => 'km';

  @override
  String get storyNotFound => 'Cerita tidak ditemui';

  @override
  String get continueListening => 'Teruskan Mendengar';

  @override
  String get continueReadingPrefix => 'Tempat anda pergi:';

  @override
  String get startListening => 'MULA MENDENGAR';

  @override
  String get minutesAbbr => 'min';

  @override
  String get audioNote => 'Nota Audio';

  @override
  String get commentAction => 'Komen';

  @override
  String get commentNotificationTitle => 'Komen Baharu pada Kisah Anda! ✍️';

  @override
  String quoteCommentNotificationBody(String username, String comment) {
    return '$username mengulas pada petikan: \"$username\"';
  }

  @override
  String get tokenError => 'Maklumat token tidak tersedia.';

  @override
  String get socialLikeNotifTitle => 'Suka Baru';

  @override
  String socialLikeNotifBody(String name, String postSnippet) {
    return '$name menyukai siaran anda: \"$name\"';
  }

  @override
  String get socialCommentNotifTitle => 'Balasan Baru';

  @override
  String socialCommentNotifBody(String name, String commentText) {
    return '$name membalas siaran anda: \"$name\"';
  }

  @override
  String get socialQuoteNotifTitle => 'Dipetik';

  @override
  String socialQuoteNotifBody(String name, String quoteText) {
    return '$name memetik siaran anda: \"$name\"';
  }

  @override
  String get socialRepostNotifTitle => 'Disiarkan semula';

  @override
  String socialRepostNotifBody(String name) {
    return '$name menyiarkan semula siaran anda.';
  }

  @override
  String get codexCoinRateTR => '1 Syiling Codex = 3.00 TL';

  @override
  String get codexCoinRateUSD => '1 Syiling Codex = 0.20';

  @override
  String codexCoinLabel(int amount) {
    return 'jumlah CODEX COIN';
  }

  @override
  String get adminPanelSubtitle => 'Pengurusan dan tetapan';

  @override
  String get loginRequired => 'Sila log masuk';

  @override
  String get noDrafts => 'Tiada draf ditemui.';

  @override
  String get defaultShareText => 'Petikan daripada cerita Codex...';

  @override
  String get requiredField => 'Medan ini diperlukan';

  @override
  String get passwordMismatch => 'Kata laluan tidak sepadan';

  @override
  String get other => 'Lain-lain';

  @override
  String get postUpdated => 'Siaran dikemas kini!';

  @override
  String get commentDeleted => 'Ulasan dipadamkan!';

  @override
  String get editComment => 'Edit Komen';

  @override
  String get commentUpdated => 'Komen dikemas kini!';

  @override
  String get userBlockedYou => 'Pengguna ini menyekat anda';

  @override
  String get unblock => 'Nyahsekat';

  @override
  String get premiumSubscription => 'Codex Premium';

  @override
  String get premiumActive => 'AKTIF';

  @override
  String get premiumFeatureNoAds => 'Pengalaman bebas iklan';

  @override
  String get premiumFeatureMonthlyCoins => '45 Syiling Codex setiap bulan';

  @override
  String get premiumFeatureBadge => 'Lencana premium eksklusif';

  @override
  String premiumExpiryDate(String date) {
    return 'Tamat tempoh: $date';
  }

  @override
  String get purchaseButton => 'Belian';

  @override
  String get restorePurchases => 'Pulihkan Pembelian';

  @override
  String get coinPackageSubtitle => 'Pakej Syiling Codex';

  @override
  String get premiumActivated => 'Keahlian premium diaktifkan! 🎉';

  @override
  String get giftReceivedTitle => 'Hadiah Diterima! 🎁';

  @override
  String giftReceivedBody(String senderName, String storyTitle, int amount) {
    return '$senderName menghantar $senderName Syiling kepada anda untuk \'$senderName\'!';
  }

  @override
  String get giftSentTitle => 'Hadiah Dihantar ✅';

  @override
  String giftSentBody(String authorName, int amount) {
    return 'Anda menghantar $amount Syiling kepada pengarang $amount.';
  }

  @override
  String get premiumActiveTitle => 'Premium Aktif! 🌟';

  @override
  String get premiumActiveBody =>
      'Keahlian Codex Premium anda berjaya diaktifkan. Terima kasih!';

  @override
  String get coinsLoadedTitle => 'Syiling Dimuatkan 💰';

  @override
  String coinsLoadedBody(int amount) {
    return '$amount Syiling ditambahkan pada akaun anda. Selamat membaca!';
  }

  @override
  String get editorsChoiceDesc => 'Mesti dibaca, pasti lihat';

  @override
  String get channels => 'Saluran';

  @override
  String get createChannel => 'Buat Saluran';

  @override
  String get channelDesc => 'Penerangan';

  @override
  String get channelNameHint => 'Cth: Kelab Buku';

  @override
  String get joinChannel => 'Sertai Saluran';

  @override
  String get channelMembers => 'ahli';

  @override
  String get noChannels => 'Tiada saluran lagi. Buat satu!';

  @override
  String get createChannelTitle => 'Buat Saluran';

  @override
  String get noPinnedMessages => 'Tiada mesej yang disematkan.';

  @override
  String pinnedBy(String senderName) {
    return 'Disemat oleh $senderName';
  }

  @override
  String slowModeActive(int seconds) {
    return 'Mod perlahan aktif. Sila tunggu ${seconds}s.';
  }

  @override
  String get uploadingMedia => 'Memuat naik media...';

  @override
  String get shareImage => 'Kongsi Imej';

  @override
  String get shareVideo => 'Kongsi Video';

  @override
  String get camera => 'Kamera';

  @override
  String get moderationSettings => 'Tetapan Kesederhanaan';

  @override
  String get slowMode => 'Mod Perlahan';

  @override
  String slowModeCooldownDesc(int seconds) {
    return '${seconds}s masa menunggu antara mesej';
  }

  @override
  String get selectDuration => 'Pilih tempoh';

  @override
  String userMutedFor(String duration) {
    return 'Pengguna diredamkan untuk $duration';
  }

  @override
  String get myProfile => 'Profil Saya';

  @override
  String get promoteToAdmin => 'Naikkan pangkat kepada Admin';

  @override
  String get demoteAdmin => 'Alih keluar Pentadbir';

  @override
  String get muteUser => 'bisu';

  @override
  String get kick => 'sepak';

  @override
  String get ban => 'Larangan';

  @override
  String get unpinMessage => 'Nyahsemat Mesej';

  @override
  String get pinMessage => 'Semat Mesej';

  @override
  String welcomeToRoom(String roomName) {
    return 'Selamat datang ke bilik # $roomName!';
  }

  @override
  String get startConversation => 'Mulakan perbualan.';

  @override
  String get typeToSearch => 'Taip untuk mencari';

  @override
  String noResultsFor(String query) {
    return 'Tiada hasil untuk \"$query\"';
  }

  @override
  String get changePassword => 'Tukar Kata Laluan';

  @override
  String get oldPassword => 'Kata Laluan Lama';

  @override
  String get newPassword => 'Kata Laluan Baharu';

  @override
  String get passwordRequired => 'Kata laluan diperlukan';

  @override
  String get incorrectPassword => 'Kata Laluan Salah';

  @override
  String get passwordUpdated => 'Kata laluan berjaya dikemas kini';

  @override
  String enterRoomPassword(String roomName) {
    return 'Masukkan Kata Laluan untuk #$roomName';
  }

  @override
  String get textChannels => 'SALURAN TEKS';

  @override
  String get createTextChannel => 'Buat Saluran Teks';

  @override
  String get textChannel => 'Saluran Teks';

  @override
  String get lockedChannel => 'Saluran Terkunci (Disulitkan)';

  @override
  String get editChannel => 'Edit Saluran';

  @override
  String get channelDescription => 'Penerangan Saluran';

  @override
  String get members => 'AHLI';

  @override
  String get online => 'DALAM TALIAN';

  @override
  String get offline => 'Luar talian';

  @override
  String get owner => 'Pemilik';

  @override
  String get admin => 'Admin';

  @override
  String slowModeDesc(int seconds) {
    return 'Ahli boleh menghantar mesej setiap $seconds saat.';
  }

  @override
  String get channelCreated => 'Saluran berjaya dibuat';

  @override
  String get channelDeleted => 'Saluran dipadamkan';

  @override
  String get deleteChannelConfirm =>
      'Adakah anda pasti mahu memadamkan saluran ini? Tidak boleh dibuat asal.';

  @override
  String get leaveChannelConfirm =>
      'Adakah anda pasti mahu meninggalkan saluran ini?';

  @override
  String get messagePinned => 'Mesej disematkan';

  @override
  String get messageUnpinned => 'Mesej dinyahsemat';

  @override
  String get searchChannels => 'Cari Saluran';

  @override
  String get searchMembers => 'Cari Ahli';

  @override
  String get noMembers => 'Tiada ahli ditemui';

  @override
  String get gallery => 'Galeri';

  @override
  String get copyText => 'Salin Teks';

  @override
  String get readingListCreated => 'Senarai bacaan dibuat';

  @override
  String get readingListDeleted => 'Senarai bacaan dipadamkan';

  @override
  String get addToReadingList => 'Tambahkan ke Senarai Bacaan';

  @override
  String get createReadingList => 'Buat Senarai Bacaan';

  @override
  String get publicList => 'Awam';

  @override
  String get privateList => 'Senarai Peribadi';

  @override
  String get emptyReadingList => 'Senarai bacaan ini kosong';

  @override
  String get join => 'Sertai';

  @override
  String get required => 'Diperlukan';

  @override
  String get closeSearch => 'Tutup Carian';

  @override
  String readingListShareMessage(String listName, int count) {
    return 'Lihat senarai bacaan \'$listName\' yang saya buat pada Codex! Mengandungi $listName cerita hebat.';
  }

  @override
  String readingListShareSubject(String listName) {
    return 'Senarai Bacaan Codex Saya: $listName';
  }

  @override
  String get noReadingListsCreated =>
      'Anda belum membuat sebarang senarai lagi.';

  @override
  String get noPublicReadingLists => 'Tiada senarai awam untuk pengguna ini.';

  @override
  String get untitledCollection => 'Koleksi Tanpa Judul';

  @override
  String get shareList => 'Senarai Kongsi';

  @override
  String get addMembers => 'Tambah Ahli';

  @override
  String get broadcastChannel => 'Saluran Penyiaran';

  @override
  String get broadcastRoom => 'Bilik Siaran';

  @override
  String get onlyAdminsCanPostInRoom =>
      'Hanya pentadbir boleh membuat siaran dalam bilik ini.';

  @override
  String get roomCapacity => 'Kapasiti Bilik';

  @override
  String get unlimited => 'Tidak terhad';

  @override
  String usersCount(int count) {
    return '$count Pengguna';
  }

  @override
  String get roomFull => 'Bilik Penuh';

  @override
  String get joinRoom => 'Sertai Bilik';

  @override
  String chapterAge(String age) {
    return 'Bab $age';
  }

  @override
  String get synopsis => 'Sinopsis';

  @override
  String get nextBook => 'Buku Seterusnya';

  @override
  String get currentlyReading => 'Sedang Membaca';

  @override
  String get editorsChoiceAction => 'Pilihan Editor';

  @override
  String matchScore(int score) {
    return '%$score Padanan';
  }

  @override
  String get nearby => 'Berdekatan';

  @override
  String get editMatchProfile => 'Edit Profil Padanan';

  @override
  String get photosMax5 => 'Foto (Maksimum 6)';

  @override
  String get booksReadCount => 'Buku Dibaca';

  @override
  String get favoriteBook => 'Buku Kegemaran';

  @override
  String get top10Books => 'Buku Kegemaran';

  @override
  String get bookLabel => 'Buku';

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
  String get publishedANewStory => 'menerbitkan cerita baru';

  @override
  String get publishedANewChapter => 'menerbitkan bab baru';

  @override
  String get codexChatTitle => 'Berbual dengan Codex';

  @override
  String get codexChatSubtitle => 'Berbual dengan watak';

  @override
  String get codexChatBadge => 'AI';

  @override
  String get codexPreparing => 'Menyediakan Codex...';

  @override
  String get codexActivate => 'Aktifkan Codex';

  @override
  String get codexLoadingInfo =>
      'Memuat turun enjin Codex (~2.5 GB). Ini adalah proses sekali sahaja untuk kegunaan luar talian sepenuhnya.';

  @override
  String get codexFirstTimeInfo =>
      'Untuk bersembang dengan watak ini, saya perlu memuat turun enjin Codex ke telefon anda (~2.5 GB). Setelah dimuat turun, ia berfungsi 100% di luar talian.';

  @override
  String get stopDownload => 'Hentikan Muat Turun';

  @override
  String get codexOfflineSupport =>
      'Tiada internet diperlukan selepas muat turun';

  @override
  String get poweredByCodex => 'Dikuasakan oleh Codex';

  @override
  String get aboutCodex => 'Mengenai Codex';

  @override
  String get codexDescription =>
      'Codex ialah enjin AI proprietari yang dibangunkan khusus untuk Codex Story. Semua pemprosesan berlaku terus pada peranti anda.';

  @override
  String get codexLabelEngine => '🚀 Enjin';

  @override
  String get codexLabelPrivacy => '🔒 Privasi';

  @override
  String get codexLabelInternet => '🌐 Internet';

  @override
  String get codexLabelChat => '💬 Sembang';

  @override
  String get codexStatusUnlimitedChat => 'Pemesejan tanpa had';

  @override
  String get codexStatusPrivacyInfo => 'Data tidak pernah meninggalkan peranti';

  @override
  String get codexStatusNoInternet =>
      'Tidak diperlukan (Luar talian sepenuhnya)';

  @override
  String get codexStatusCheckingDevice => 'Menyemak peranti...';

  @override
  String get codexStatusCheckingModel => 'Menyemak fail model...';

  @override
  String get codexStatusLoadingContext => 'Memuatkan bab dan konteks watak...';

  @override
  String get codexStatusStartingSession => 'Memulakan sesi watak...';

  @override
  String get codexToChatWith => 'untuk berbual dengan';

  @override
  String codexChatHint(String characterName) {
    return 'Bercakap dengan $characterName...';
  }

  @override
  String get codexModelNotReady =>
      'Fail model tidak ditemui. Sila muat turun dahulu.';

  @override
  String get storyWorldTitle => 'Dunia Cerita';

  @override
  String get charactersTab => 'Watak';

  @override
  String get glossaryTab => 'Glosari';

  @override
  String get timelineTab => 'Garis masa';

  @override
  String get factionsTab => 'Puak-puak';

  @override
  String get worldMapTab => 'Peta Dunia';

  @override
  String get relationMapTab => 'Peta Perkaitan';

  @override
  String get factionName => 'Nama Puak';

  @override
  String get factionMotto => 'Moto';

  @override
  String get factionMottoHint => 'Cth: Perpaduan adalah kekuatan...';

  @override
  String get factionDescription => 'Penerangan';

  @override
  String get factionColor => 'warna';

  @override
  String get factionMembers => 'ahli';

  @override
  String get addFaction => 'Tambah Puak';

  @override
  String get editFaction => 'Edit Puak';

  @override
  String get noFactionsYet => 'Tiada puak ditambah lagi.';

  @override
  String get selectMembers => 'Pilih Ahli';

  @override
  String memberCount(int count) {
    return '$count Ahli';
  }

  @override
  String get addRelation => 'Tambah Perkaitan';

  @override
  String get editRelation => 'Edit Perkaitan';

  @override
  String get relationType => 'taip';

  @override
  String get relationRomantic => '❤️ Romantik';

  @override
  String get relationEnemy => '⚔️ Musuh';

  @override
  String get relationFamily => '👨‍👩‍👧 Keluarga';

  @override
  String get relationAlly => '🤝 Sekutu';

  @override
  String get relationRival => '🔥 Saingan';

  @override
  String get relationMentor => '🎓 Mentor';

  @override
  String get relationBetrayal => '💔 Pengkhianatan';

  @override
  String get relationServant => '🛡️ Hamba';

  @override
  String get relationPolitical => '🏛️ Berpolitik';

  @override
  String get relationMysterious => '❓ Misteri';

  @override
  String get relationDescription => 'Penerangan';

  @override
  String get relationStrength => 'Kekuatan Perhubungan';

  @override
  String get relationDirection => 'Arah';

  @override
  String get oneWay => 'Sehala';

  @override
  String get twoWay => 'Dua Hala';

  @override
  String get showAll => 'Semua';

  @override
  String get connections => 'sambungan';

  @override
  String get noRelationsYet => 'Tiada hubungan watak ditambah lagi.';

  @override
  String get selectCharacter => 'Pilih Watak';

  @override
  String get fromCharacter => 'daripada';

  @override
  String get toCharacter => 'Kepada';

  @override
  String get characterStatus => 'Status';

  @override
  String get statusAlive => 'Hidup';

  @override
  String get statusDead => 'Mati';

  @override
  String get statusMissing => 'hilang';

  @override
  String get statusUnknown => 'Tidak diketahui';

  @override
  String get firstAppearance => 'Penampilan Pertama';

  @override
  String get firstAppearanceHint => 'Cth: Bab 3';

  @override
  String get personalityTraits => 'Ciri Keperibadian';

  @override
  String get addTrait => 'Tambah Sifat';

  @override
  String get traitName => 'Nama Sifat';

  @override
  String get traitNameHint => 'Cth: Keberanian';

  @override
  String get traitValue => 'Nilai (1-10)';

  @override
  String get characterGallery => 'Galeri Watak';

  @override
  String get addImage => 'Tambah Imej';

  @override
  String get characterProfile => 'Profil Watak';

  @override
  String get worldMap => 'Peta Dunia';

  @override
  String get uploadMap => 'Muat naik Peta';

  @override
  String get addPin => 'Tambah Pin';

  @override
  String get editPin => 'Edit Pin';

  @override
  String get pinTitle => 'Nama Lokasi';

  @override
  String get pinDescription => 'Penerangan Lokasi';

  @override
  String get noPinsYet => 'Tiada pin ditambahkan lagi.';

  @override
  String get noMapYet => 'Belum ada peta dunia dimuat naik.';

  @override
  String get tapToAddPin => 'Ketik pada peta untuk menambah pin';

  @override
  String get authorControls => 'Kawalan Pengarang';

  @override
  String get visibilitySettings => 'Tetapan Keterlihatan';

  @override
  String get hideItem => 'Sembunyi';

  @override
  String get showItem => 'Tunjukkan';

  @override
  String get spoilerProtection => 'Perlindungan Spoiler';

  @override
  String get visibleAfterChapter => 'Kelihatan selepas bab';

  @override
  String get worldStats => 'Statistik Dunia';

  @override
  String get hiddenItems => 'Item Tersembunyi';

  @override
  String get visibleItems => 'Item Boleh Nampak';

  @override
  String get exploreWorld => 'Terokai Dunia';

  @override
  String get worldBuilding => 'Bangunan Dunia';

  @override
  String get noContentYet => 'Tiada kandungan ditambah lagi.';

  @override
  String get writeToCreateStory => 'Menulis untuk mencipta cerita';

  @override
  String get recordToCreateStory => 'Rakam untuk mencipta cerita';

  @override
  String get voiceNoteManagementDesc =>
      'Terdapat nota suara yang dilampirkan pada cerita anda. Apa yang anda ingin lakukan?';

  @override
  String get draftAutoLoaded => 'Draf dimuatkan secara automatik';

  @override
  String get draftFound => 'Draf Ditemui';

  @override
  String get draftRestoreQuestion =>
      'Anda mempunyai draf yang belum disimpan. Adakah anda ingin memuatkannya?';

  @override
  String get noDelete => 'Tidak, Padam';

  @override
  String get yesLoad => 'Ya, Muatkan';

  @override
  String get selectHint => 'Pilih...';

  @override
  String get currentMembers => 'Ahli Semasa';

  @override
  String get charactersCount => 'mengira Aksara';

  @override
  String get wordCountLabel => 'mengira Perkataan';

  @override
  String get overview => 'Gambaran keseluruhan';

  @override
  String get analytics => 'Analitis';

  @override
  String get quickLook => 'Pandang Cepat';

  @override
  String get likesNoun => 'suka';

  @override
  String get commentsNoun => 'Komen';

  @override
  String get libraryNoun => 'Perpustakaan';

  @override
  String get authorNoteTab => 'Nota Pengarang';

  @override
  String get storyTip => 'Petua Cerita';

  @override
  String get dashboardAuthorNoteDesc =>
      'Pastikan imej muka depan anda berkualiti tinggi. Pembaca klik pada sampul yang menarik 40% lagi.';

  @override
  String get formatInteractive => 'Cerita Interaktif';

  @override
  String get formatStandard => 'Standard';

  @override
  String get interactiveStoryDesc =>
      'Cipta fiksyen interaktif dengan laluan bercabang dan pengakhiran yang berbeza berdasarkan pilihan pembaca.';

  @override
  String get standardStoryDesc =>
      'Pengalaman membaca linear tradisional yang ditulis bab demi bab.';

  @override
  String get nodes => 'Nod';

  @override
  String get roadmap => 'Pelan hala tuju';

  @override
  String get howToWriteInteractive =>
      'Bagaimana untuk Menulis Cerita Interaktif?';

  @override
  String get howToWriteStep1Title => 'Cipta Nod Mula';

  @override
  String get howToWriteStep1Desc =>
      'Nod pertama yang anda tambahkan menjadi titik masuk cerita.';

  @override
  String get howToWriteStep2Title => 'Tulis Teks Cerita';

  @override
  String get howToWriteStep2Desc =>
      'Tulis perenggan yang pembaca akan lihat di dalam nod.';

  @override
  String get howToWriteStep3Title => 'Tambah Pilihan Keputusan';

  @override
  String get howToWriteStep3Desc =>
      'Tambah butang seperti \'Ke kiri\', \'Ke kanan\' untuk pembaca.';

  @override
  String get howToWriteStep4Title => 'Pautkan Nod Bersama';

  @override
  String get howToWriteStep4Desc =>
      'Pilih nod yang membawa kepada setiap keputusan.';

  @override
  String get howToWriteStep5Title => 'Tetapkan Titik Tamat';

  @override
  String get howToWriteStep5Desc =>
      'Tandai nod tempat cerita berakhir sebagai \'Titik Tamat\'.';

  @override
  String get gotItClose => 'Faham, dekat';

  @override
  String get totalNodes => 'Jumlah Nod';

  @override
  String get endPoints => 'Mata Tamat';

  @override
  String get noChoiceNodes => 'Tiada Pilihan';

  @override
  String get unlinkedOptions => 'Dinyahpautkan';

  @override
  String get fullyLinked => 'Berpaut Sepenuhnya';

  @override
  String get missingLink => 'Pautan hilang';

  @override
  String get noOptions => 'Tiada Pilihan';

  @override
  String get endNode => 'Nod Tamat';

  @override
  String get unlinked => 'Dinyahpautkan';

  @override
  String get notSet => 'Tidak Ditetapkan';

  @override
  String nodeOptions(int count) {
    return 'Pilihan: $count';
  }

  @override
  String get deleteNodeWarning =>
      'Adakah anda pasti mahu memadamkan nod ini dan pilihan terpautnya?';

  @override
  String get treeStartNode => 'Mulakan Nod';

  @override
  String get treeNormalNode => 'Nod Biasa';

  @override
  String get treeEndNode => 'Nod Tamat';

  @override
  String get treeWarning => 'Hilang/Ralat';

  @override
  String routeTo(String target) {
    return 'Sasaran: $target';
  }

  @override
  String get nodeEditor => 'Editor Nod';

  @override
  String get addNode => 'Tambah Nod Baharu';

  @override
  String get editNode => 'Edit Nod';

  @override
  String get nodeTitle => 'Tajuk Nod';

  @override
  String get nodeContent => 'Isi Cerita';

  @override
  String get nodeTitleHint => 'Cth: Hutan Gelap';

  @override
  String get nodeContentHint =>
      'Apa yang berlaku dalam bahagian cerita ini? Terangkan adegan...';

  @override
  String get nodeIsEnd => 'Adakah ini titik TAMAT?';

  @override
  String get nodeIsEndDesc =>
      'Jika dipilih, tiada pilihan diberikan dan cerita berakhir di sini.';

  @override
  String get options => 'Pilihan';

  @override
  String get addOption => 'Tambah Pilihan';

  @override
  String get optionTextHint => 'Cth: Pergi lebih dalam ke dalam hutan';

  @override
  String get targetNodeNotSet => 'Nod sasaran tidak ditetapkan';

  @override
  String targetNodeSet(String target) {
    return 'Sasaran: $target';
  }

  @override
  String get selectTargetNode => 'Pilih Nod Sasaran';

  @override
  String get nodeStartStart => 'Mulakan semula';

  @override
  String nodeTransitions(int count) {
    return 'Langkah $count';
  }

  @override
  String get decisionRequired => 'Keputusan Diperlukan:';

  @override
  String get noOptionForReader =>
      'Tiada pilihan ditambahkan untuk pembaca di sini.';

  @override
  String get optionNotLinked =>
      'Pilihan ini belum dipautkan kepada mana-mana nod lagi!';

  @override
  String get storyEnd => 'AKHIRNYA';

  @override
  String storyEndSteps(int count) {
    return 'Anda mencapai penghujung ini dalam $count langkah!';
  }

  @override
  String get storyEndChoices => 'Pilihan anda membawa anda ke penghujung ini.';

  @override
  String get playAgainDiff => 'Main Lagi dengan Pilihan Berbeza';

  @override
  String get badgeInteractive => 'INTERAKTIF';

  @override
  String get badgeDuet => 'DUET';

  @override
  String get badgeAudioBook => 'BUKU AUDIO';

  @override
  String get likeLoginRequired => 'Anda perlu log masuk untuk suka.';

  @override
  String get giftLoginRequired =>
      'Anda perlu log masuk untuk menghantar hadiah.';

  @override
  String giftSentSuccess(int amount) {
    return '$amount Syiling dihantar kepada pengarang! Terima kasih 🎉';
  }

  @override
  String giftSentError(String error) {
    return 'Gagal menghantar hadiah: $error';
  }

  @override
  String errorOccurred(String error) {
    return 'Ralat berlaku: $error';
  }

  @override
  String get targetNodeNotFound => 'Nod sasaran tidak ditemui.';

  @override
  String get noDataFound => 'Tiada data ditemui.';

  @override
  String get goBack => 'Pergi Balik';

  @override
  String welcomeUser(String name) {
    return 'Selamat datang, $name';
  }

  @override
  String get writeJourneyReady =>
      'Apa yang boleh anda lakukan hari ini dalam perjalanan kepengarangan anda?';

  @override
  String get coAuthors => 'Pengarang Bersama';

  @override
  String get addCoAuthor => 'Tambah';

  @override
  String get noCoAuthorsYet => 'Belum ada pengarang bersama.';

  @override
  String get searchUserHint => 'Cari dengan nama pengguna...';

  @override
  String get coAuthorInviteTitle => 'Jemputan Pengarang Bersama';

  @override
  String coAuthorInviteBody(String senderName, String storyTitle) {
    return '$senderName menambahkan anda sebagai pengarang bersama kepada cerita \'$senderName\'!';
  }

  @override
  String get unnamedStory => 'Kisah Tanpa Nama';

  @override
  String get anonymousWriter => 'Seorang penulis';

  @override
  String currentlyEditing(String name) {
    return 'Sedang mengedit: $name';
  }

  @override
  String get unnamedCoAuthor => 'Pengarang Bersama';

  @override
  String get codexOriginalsFreeChaptersInfo =>
      'Kami mengesyorkan meninggalkan sekurang-kurangnya 3 bab percuma untuk Codex Originals. Jika pembaca menikmati bab pertama, mereka akan mahu membeli cerita yang lain.';

  @override
  String get swipeUpForNextCody => 'Leret ke atas untuk Cody\'s seterusnya';

  @override
  String get featuresSection => 'CIRI-CIRI';

  @override
  String get codexWrapped => 'Codex Dibalut';

  @override
  String get codexWrappedDesc => 'Ringkasan bacaan tahunan anda';

  @override
  String get readingChallenges => 'Cabaran Membaca';

  @override
  String get readingChallengesDesc => 'Tetapkan matlamat membaca anda';

  @override
  String get writingStreak => 'Garisan Penulisan';

  @override
  String get writingStreakDesc => 'Jejaki tabiat menulis harian anda';

  @override
  String get bookClubs => 'Kelab Buku';

  @override
  String get bookClubsDesc => 'Baca dan bincang bersama';

  @override
  String get writingMarathon => 'Menulis Marathon';

  @override
  String get writingMarathonDesc => 'Acara gaya NaNoWriMo';

  @override
  String get wrappedLoading => 'Meringkaskan tahun anda...';

  @override
  String get wrappedNoData => 'Belum cukup data';

  @override
  String get wrappedNoDataDesc =>
      'Teruskan membaca dan menulis untuk membuka kunci Codex Wrapped anda!';

  @override
  String get wrappedSwipe => 'Leret';

  @override
  String wrappedYourYear(int year) {
    return '$year Adalah Tahun Anda!';
  }

  @override
  String get wrappedStoriesRead => 'cerita yang dibaca';

  @override
  String get wrappedTopGenre => 'Genre Teratas';

  @override
  String get wrappedTopGenreDesc => 'Genre yang mencuri hati anda';

  @override
  String get wrappedReadingTime => 'Jumlah Masa Membaca';

  @override
  String get wrappedReadingTimeDesc =>
      'berjam-jam dihabiskan untuk menyelami cerita';

  @override
  String get wrappedWordsRead => 'Marathon Perkataan';

  @override
  String get wrappedWordsReadDesc => 'perkataan yang dibaca';

  @override
  String get wrappedWriterSoul => 'Jiwa Penulis';

  @override
  String get wrappedWriterSoulDesc => 'perkataan yang ditulis';

  @override
  String wrappedPercentile(int percentile) {
    return 'Anda berada di $percentile% teratas!';
  }

  @override
  String get wrappedPercentileDesc => 'Antara pembaca Codex';

  @override
  String get wrappedLongestStreak => 'Rentak Terpanjang';

  @override
  String get wrappedLongestStreakDesc =>
      'hari penulisan berturut-turut — hebat!';

  @override
  String get quizTitle => 'Watak Anda Yang Mana?';

  @override
  String get quizDesc => 'Ambil kuiz personaliti!';

  @override
  String get quizYouAre => 'awak adalah...';

  @override
  String quizShareText(String name) {
    return 'Saya mendapat $name! Watak yang manakah anda? #Codex';
  }

  @override
  String get quizChatBtn => 'Sembang';

  @override
  String get quoteStudioTitle => 'Kad Sebut Harga';

  @override
  String get quoteStudioShareBtn => 'Kongsi';

  @override
  String get quoteCardTitle => 'Kad Sebut Harga';

  @override
  String get quoteShare => 'Kongsi';

  @override
  String get challengesTitle => 'Cabaran Membaca';

  @override
  String get challengesEmpty => 'Tiada matlamat ditetapkan lagi';

  @override
  String get challengesEmptyDesc =>
      'Tetapkan matlamat membaca untuk meningkatkan motivasi anda!';

  @override
  String get challengesAddGoal => 'Tambah Matlamat';

  @override
  String get challengesPickGoal => 'Pilih Matlamat';

  @override
  String get challengesSetTarget => 'Tetapkan Sasaran Anda';

  @override
  String challengesGoalSet(int target) {
    return 'Set matlamat: $target!';
  }

  @override
  String challengeYearlyBooks(int year) {
    return '$year Matlamat Membaca';
  }

  @override
  String get challengeGenreExplorer => 'Penjelajah Genre';

  @override
  String get challengeNewAuthors => 'Penemuan Pengarang Baharu';

  @override
  String get challengeReadingMarathon => 'Membaca Marathon';

  @override
  String get challengeChapterHunter => 'Bab Pemburu';

  @override
  String get streakTitle => 'Garisan Penulisan';

  @override
  String get streakDaysInRow => 'hari berturut-turut';

  @override
  String streakLongest(int days) {
    return 'Paling lama: $days hari';
  }

  @override
  String get streakCalendar => 'Menulis Kalendar';

  @override
  String get streakDailyGoal => 'Matlamat Harian';

  @override
  String get streakRecordStreak => 'Rekod Rekor';

  @override
  String get streakFreezing => 'Streak membeku!';

  @override
  String get streakFreezingDesc =>
      'Anda belum menulis hari ini. Selamatkan rentetan anda untuk 10 syiling!';

  @override
  String get streakRescue => 'menyelamat';

  @override
  String get streakRescued => 'Streak diselamatkan! 🔥';

  @override
  String get streakNotEnoughCoins => 'Syiling tak cukup';

  @override
  String get streakLessLabel => 'Kurang';

  @override
  String get streakMoreLabel => 'Lagi';

  @override
  String get streakWords => 'perkataan';

  @override
  String get bookClubTitle => 'Kelab Buku';

  @override
  String get bookClubDiscover => 'Temui';

  @override
  String get bookClubMine => 'Kelab Saya';

  @override
  String get bookClubCreate => 'Buat Kelab';

  @override
  String get bookClubJoin => 'Sertai';

  @override
  String get bookClubJoined => 'Menyertai kelab! 🎉';

  @override
  String get bookClubCreated => 'Kelab dicipta! 🎉';

  @override
  String get bookClubNoClubs => 'Tiada kelab lagi. Buat yang pertama!';

  @override
  String get bookClubNoJoined => 'Anda belum menyertai mana-mana kelab lagi';

  @override
  String get bookClubName => 'Nama Kelab';

  @override
  String get bookClubDescription => 'Penerangan';

  @override
  String get bookClubStoryId => 'ID cerita (pilihan)';

  @override
  String bookClubMembers(int count) {
    return '$count ahli';
  }

  @override
  String get liveReadingTitle => 'Bacaan Langsung';

  @override
  String get liveLabel => 'LIVE';

  @override
  String get liveListeners => 'pendengar';

  @override
  String get liveYouAreReading => 'Anda sedang membaca';

  @override
  String get liveYouAreListening => 'Mendengar';

  @override
  String get liveReading => 'Anda sedang membaca';

  @override
  String get liveListening => 'Mendengar';

  @override
  String get liveWriteMsg => 'Tulis mesej...';

  @override
  String get liveChatHint => 'Taip mesej...';

  @override
  String get liveSessionEnded => 'Sesi tamat';

  @override
  String get betaReaderTitle => 'Pilih Pembaca Beta';

  @override
  String get betaReaderInfo =>
      'Pembaca terpilih boleh membaca dan mengulas bab tersebut sebelum ia diterbitkan. Anda boleh memilih sehingga 5 orang.';

  @override
  String betaReaderSend(int count) {
    return 'Hantar ($count)';
  }

  @override
  String betaReaderSent(int count) {
    return 'Dihantar kepada $count pembaca beta! 📬';
  }

  @override
  String get betaReaderNoFollowers => 'Tiada pengikut ditemui';

  @override
  String get betaInviteTitle => '📝 Jemputan Membaca Beta';

  @override
  String betaInviteBody(String storyTitle, String chapterTitle) {
    return 'Anda telah dijemput untuk membaca \"$storyTitle\" — $storyTitle sebelum diterbitkan!';
  }

  @override
  String get marathonTitle => 'Menulis Marathon';

  @override
  String get marathonStyle => 'Gaya NaNoWriMo';

  @override
  String get marathonActiveEvents => 'Acara Aktif';

  @override
  String get marathonLeaderboard => '🏆 Papan pendahulu';

  @override
  String get marathonNoEvents => 'Tiada acara aktif sekarang';

  @override
  String get marathonComingSoon => 'Maraton besar bermula pada bulan November!';

  @override
  String get marathonJoin => 'Sertai';

  @override
  String marathonTargetWords(int target) {
    return 'Sasaran: $target perkataan';
  }

  @override
  String get marathonJoined => 'Anda menyertai maraton! ✍️';

  @override
  String get marathonWords => 'perkataan';

  @override
  String marathonTarget(int count) {
    return 'Sasaran: $count perkataan';
  }

  @override
  String marathonWordCount(int count) {
    return '$count perkataan';
  }

  @override
  String get giftChapterTitle => '🎁 Hadiah Episod!';

  @override
  String get giftChapterPrice => 'Untuk 5 syiling';

  @override
  String get giftSearchUser => 'Cari pengguna...';

  @override
  String get giftSendBtn => 'Hantar 🎁';

  @override
  String get giftNotEnoughCoins => 'Syiling tak cukup';

  @override
  String get giftAlreadyOwned => 'Pengguna ini sudah memiliki bab ini';

  @override
  String get giftNotifTitle => '🎁 Hadiah Bab!';

  @override
  String giftNotifBody(String sender, String chapter) {
    return '$sender menghadiahkan anda bab \"$sender\"!';
  }

  @override
  String get audioComments => 'Komen Audio';

  @override
  String get audioCommentsRecord => 'Rekod';

  @override
  String get audioCommentsStop => 'Berhenti';

  @override
  String get audioCommentsEmpty =>
      'Tiada ulasan audio lagi. Jadilah yang pertama! 🎙️';

  @override
  String get audioCommentAdded => 'Komen audio ditambah!';

  @override
  String get spoilerLabel => '⚠️ Spoiler — Ketik untuk mendedahkan';

  @override
  String purchaseBuyAll(int price) {
    return 'Beli Semua ($price syiling)';
  }

  @override
  String get purchaseBuyAllDesc => 'Buka kunci semua bab sekaligus';

  @override
  String get purchaseBuyAllTitle => 'Beli Semua Bab';

  @override
  String purchaseBuyAllConfirm(int price) {
    return 'Buka kunci semua bab untuk $price syiling? (Diskaun 20%!)';
  }

  @override
  String get purchaseBuyBtn => 'BELI';

  @override
  String get purchaseSuccess => 'Semua bab dibuka! 🎉';

  @override
  String get pdfExportTitle => 'Muat turun sebagai PDF';

  @override
  String get pdfExportDesc => 'Baca cerita di luar talian';

  @override
  String get pdfGenerating => 'Menjana PDF...';

  @override
  String get pdfGenerateError => 'Tidak dapat menjana PDF';

  @override
  String get voiceMappingTitle => 'Pemetaan Suara';

  @override
  String get voiceMappingSave => 'Jimat';

  @override
  String get voiceMappingInfo =>
      'Pilih suara yang berbeza untuk setiap watak. Semasa membaca TTS, dialog akan dibaca dengan suara yang dipetakan.';

  @override
  String get voiceMappingSaved => 'Pemetaan suara disimpan! 🎙️';

  @override
  String get voiceMappingNarrator => 'Pencerita';

  @override
  String get fanficLabel => 'Fiksyen Peminat';

  @override
  String get fanficOriginalStory => 'Cerita Asal';

  @override
  String get fanficBadge => 'FIKSYEN PEMINAT';

  @override
  String get fanficCreateLabel => 'Adakah ini fiksyen peminat?';

  @override
  String get fanficSelectOriginal => 'Pilih cerita asal';

  @override
  String get storyViews => 'Pandangan';

  @override
  String get storyLikes => 'suka';

  @override
  String get storyStatus => 'Status';

  @override
  String get storyCompleted => 'Selesai';

  @override
  String get storyOngoing => 'Sedang berlangsung';

  @override
  String get storyCopyright => 'Hak Cipta';

  @override
  String get storyAllRightsReserved => 'Hak Cipta Terpelihara';

  @override
  String get storyTargetAudience => 'Khalayak Sasaran';

  @override
  String get storyGeneral => 'Umum';

  @override
  String storyChapter(int num) {
    return 'Bab $num';
  }

  @override
  String get settingsLibrary => 'Perpustakaan';

  @override
  String get editorPicksManagement => 'Pengurusan Pilihan Editor';

  @override
  String get editorPicksAddList => 'Tambah Senarai';

  @override
  String get editorPicksCreateNew => 'Buat Baharu';

  @override
  String get editorPicksShowOnHome => 'Tunjukkan di Laman Utama';

  @override
  String get editorPicksShowOnHomeSubtitle =>
      'Apabila ciri ini dimatikan, pilihan tidak akan muncul di halaman utama.';

  @override
  String get editorPicksNoneYet => 'Tiada pilihan editor lagi';

  @override
  String get editorPicksGetStarted =>
      'Bermula dengan \"Tambah Senarai\" atau \"Buat Baharu\"';

  @override
  String get editorPicksUntitled => 'Tidak bertajuk';

  @override
  String get editorPicksUnknown => 'Tidak diketahui';

  @override
  String editorPicksStoryCount(int count) {
    return '$count cerita';
  }

  @override
  String get editorPicksDeactivate => 'Nyahaktifkan';

  @override
  String get editorPicksActivate => 'Aktifkan';

  @override
  String get editorPicksChangePriority => 'Tukar Keutamaan';

  @override
  String get editorPicksEdit => 'Sunting';

  @override
  String get editorPicksDeleteLabel => 'Padam';

  @override
  String get editorPicksPriorityHint => 'Keutamaan (lebih tinggi = atas)';

  @override
  String get editorPicksCancel => 'BATALKAN';

  @override
  String get editorPicksSave => 'JIMAT';

  @override
  String get editorPicksDeleteTitle => 'Padamkan Pilih';

  @override
  String editorPicksDeleteConfirm(String title) {
    return '\"$title\" akan dipadamkan. Adakah anda pasti?';
  }

  @override
  String get editorPicksDeleteButton => 'PADAM';

  @override
  String get editorPicksImportPublicLists => 'Import Senarai Awam';

  @override
  String get editorPicksNoPublicLists => 'Tiada senarai bacaan awam ditemui';

  @override
  String get editorPicksUnnamed => 'Tidak bernama';

  @override
  String editorPicksCreatorSubtitle(String creator, int count) {
    return '$creator • $creator cerita';
  }

  @override
  String editorPicksAddedSuccess(String title) {
    return '\"$title\" ditambahkan pada pilihan editor!';
  }

  @override
  String get editorPicksDefaultCurator => 'Editor Codex';

  @override
  String get editorPicksNewPickTitle => 'Pilihan Editor Baharu';

  @override
  String get editorPicksTitleLabel => 'Tajuk';

  @override
  String get editorPicksTitleHint => 'Untuk Hari Hujan...';

  @override
  String get editorPicksCuratorLabel => 'Nama Editor';

  @override
  String get editorPicksCoverUrlLabel => 'URL muka depan (pilihan)';

  @override
  String get editorPicksTagsLabel => 'Teg (dipisahkan koma)';

  @override
  String get editorPicksTagsHint => 'romantis, pengembaraan';

  @override
  String get editorPicksCreateButton => 'CIPTA';

  @override
  String get editorPicksCreatedSuccess => 'Pilihan baharu dibuat!';

  @override
  String get editorPicksEditTitle => 'Edit Pilih';

  @override
  String get editorPicksCoverUrlShort => 'URL muka depan';

  @override
  String get editorPicksTagsShortLabel => 'Tag (koma)';

  @override
  String get editorPicksUpdateButton => 'KEMASKINI';

  @override
  String get editorPicksSectionTitle => 'Pilihan Editor';

  @override
  String get storyDnaTitle => 'DNA Kisah Anda';

  @override
  String get storyDnaSubtitle => 'Tabiat membaca anda';

  @override
  String get writerStories => 'Cerita';

  @override
  String get writerReads => 'Membaca';

  @override
  String get writerFollowers => 'Pengikut';

  @override
  String get searchInStories => 'Cari dalam cerita...';

  @override
  String get collaboratorsTab => 'Kolaborator';

  @override
  String get quickActions => 'Tindakan Pantas';

  @override
  String get previewAction => 'Pratonton';

  @override
  String get finishAction => 'Selesai';

  @override
  String get continueAction => 'teruskan';

  @override
  String get mapTab => 'Peta';

  @override
  String get relationsTab => 'perhubungan';

  @override
  String get detailedAnalysis => 'Analisis Terperinci';

  @override
  String get analyticsSubtitle => 'Temui prestasi cerita dan khalayak anda.';

  @override
  String get editMetadata => 'Edit Metadata';

  @override
  String get markAsCompleted => 'Tandai sebagai Selesai';

  @override
  String get markAsOngoing => 'Tandai sebagai Sedang Berterusan';

  @override
  String get dangerZone => 'Zon Bahaya';

  @override
  String get deleteStoryPermanently => 'Padamkan Cerita Secara Kekal';

  @override
  String get globalRanking => 'KEDUDUKAN GLOBAL';

  @override
  String get newAudioChapterTitle => 'Bab Audio Baharu';

  @override
  String get untitledStory => 'Tanpa Tajuk';

  @override
  String get anAuthor => 'Seorang Pengarang';

  @override
  String get tapToContinue => 'Ketik untuk meneruskan';

  @override
  String get deleteDraft => 'Padamkan Draf';

  @override
  String get deleteDraftConfirm =>
      'Adakah anda pasti mahu memadamkan draf ini secara kekal?';

  @override
  String get deleteAction => 'Padam';

  @override
  String get analysisTab => 'Analisis';

  @override
  String get notEnoughChaptersForAnalysis => 'Tidak cukup bab untuk analisis.';

  @override
  String get engagementScore => 'Skor Penglibatan';

  @override
  String get readingConsistency => 'Konsisten Membaca';

  @override
  String get chapterTransitionRate => 'Kadar Peralihan Bab (%)';

  @override
  String chapterPrefixShort(int number) {
    return 'Ch$number';
  }

  @override
  String get manageSubscription => 'Urus Langganan';

  @override
  String get mySubscribers => 'Pelanggan Saya';

  @override
  String get mySubscribersDesc => 'Lihat pelanggan anda';

  @override
  String get appearance => 'Penampilan';

  @override
  String get mySubscriptionsTitle => 'Langganan Saya';

  @override
  String get webVersionBeta => 'VERSI WEB (BETA)';

  @override
  String get webServer => 'Pelayan Web';

  @override
  String webServerRunning(String url) {
    return 'Berlari: $url';
  }

  @override
  String get webServerDesc =>
      'Tulis cerita anda dari penyemak imbas desktop anda';

  @override
  String get addressCopied => 'Alamat disalin ke papan keratan!';

  @override
  String get webVersionTitle => 'Versi Web Codex';

  @override
  String get betaLabel => 'BETA';

  @override
  String get webVersionDesc =>
      'Versi web Codex kini dalam versi beta dan dalam pembangunan aktif. Ciri ini tersedia secara eksklusif kepada pengarang yang menggunakan aplikasi.';

  @override
  String get whyWebVersion => 'Mengapa Versi Web?';

  @override
  String get webFeature1 =>
      'Tulis dengan selesa pada skrin besar — gunakan skrin lebar dan papan kekunci penuh desktop anda untuk menulis cerita anda dengan lebih cekap.';

  @override
  String get webFeature2 =>
      'Penyegerakan segera — semua yang anda tulis pada telefon atau web anda serta-merta muncul pada platform lain.';

  @override
  String get webFeature3 =>
      'Pengalaman menulis profesional — bawa pengalaman pengarang anda ke peringkat seterusnya dengan editor yang lebih luas, bar alat lanjutan dan antara muka yang disesuaikan dengan desktop.';

  @override
  String get connectionInfo => 'Maklumat Sambungan';

  @override
  String get connectionDesc =>
      'Buka alamat di atas dalam penyemak imbas komputer anda. Telefon dan komputer anda mesti berada pada rangkaian Wi-Fi yang sama.';

  @override
  String get betaWarning =>
      'Sesetengah ciri mungkin terhad semasa beta, atau ralat yang tidak dijangka mungkin berlaku. Ia menyokong 13 bahasa berbeza tetapi mungkin terdapat terjemahan yang hilang. Maklum balas anda sangat berharga bagi kami.';

  @override
  String get okButton => 'OK';

  @override
  String get themeTitle => 'Tema';

  @override
  String get themeLight => 'Cahaya';

  @override
  String get themeDark => 'Gelap';

  @override
  String get themeSystem => 'Sistem';

  @override
  String get chooseTheme => 'Pilih tema';

  @override
  String get followDeviceSetting => 'Ikut tetapan peranti';

  @override
  String get brightTheme => 'Tema terang';

  @override
  String get darkThemeDesc => 'Tema gelap';

  @override
  String get wrappedTotalReadTime => 'Jumlah Masa Baca';

  @override
  String get wrappedReadHoursDesc => 'jam menyelam ke dalam cerita';

  @override
  String get wrappedWordMarathon => 'Marathon Perkataan';

  @override
  String get wrappedAuthorSoul => 'Pengarang Jiwa';

  @override
  String get wrappedWordsWrittenDesc => 'perkataan yang ditulis';

  @override
  String wrappedTopPercentile(int percentile) {
    return '$percentile% teratas';
  }

  @override
  String get wrappedAmongReaders => 'Antara pembaca Codex';

  @override
  String wrappedStreakDays(int days) {
    return '$days hari';
  }

  @override
  String get wrappedStreakDesc => 'menulis berturut-turut — menakjubkan!';

  @override
  String get wrappedKeepExploring => 'Teruskan meneroka!';

  @override
  String get challengeYearlyBooksDesc =>
      'Berapa banyak cerita yang akan anda baca tahun ini?';

  @override
  String get challengeMonthlyGenres => 'Penjelajah Genre';

  @override
  String get challengeMonthlyGenresDesc =>
      'Baca cerita dalam genre yang berbeza bulan ini';

  @override
  String get challengeNewAuthorsDesc => 'Temui pengarang baharu tahun ini';

  @override
  String get challengeReadingHours => 'Membaca Marathon';

  @override
  String get challengeReadingHoursDesc =>
      'Berapa jam anda akan membaca tahun ini?';

  @override
  String get challengeChaptersRead => 'Bab Pemburu';

  @override
  String get challengeChaptersReadDesc =>
      'Berapa banyak bab yang akan anda habiskan tahun ini?';

  @override
  String get challengeTypeTitle1 => 'Matlamat Membaca Tahunan';

  @override
  String get challengeTypeTitle2 => 'Penjelajah Genre';

  @override
  String get challengeTypeTitle3 => 'Penemuan Pengarang Baharu';

  @override
  String get challengeTypeTitle4 => 'Membaca Marathon';

  @override
  String get challengeTypeTitle5 => 'Bab Pemburu';

  @override
  String get challengeTypeDesc1 => 'baca cerita';

  @override
  String get challengeTypeDesc2 => 'menemui genre yang berbeza';

  @override
  String get challengeTypeDesc3 => 'menemui pengarang baharu';

  @override
  String get challengeTypeDesc4 => 'baca jam';

  @override
  String get challengeTypeDesc5 => 'selesai bab';

  @override
  String get bookClubNotStarted => 'Belum bermula lagi';

  @override
  String get bookClubDefaultName => 'Kelab Buku';

  @override
  String get bookClubWeek1 => 'Minggu 1';

  @override
  String get challengeDefault => 'cabaran';

  @override
  String get challengeDefaultDesc => '';

  @override
  String get typing => 'Menaip...';

  @override
  String get startChatConversation =>
      'Hantar mesej pertama untuk memulakan perbualan.';

  @override
  String get chatBubblePost => 'Pos';

  @override
  String get chatBubblePostNotFound => 'Catatan tidak ditemui';

  @override
  String get chatBubbleAnonymous => 'Tanpa Nama';

  @override
  String get chatBubbleStory => 'cerita';

  @override
  String get chatBubbleRead => 'Baca';

  @override
  String get errorLoadingContent => 'Ralat memuatkan kandungan.';

  @override
  String get newLikeTitle => 'Suka Baru!';

  @override
  String chapterWithNumber(int number) {
    return 'Bab $number';
  }

  @override
  String get nextChapter => 'BAB SETERUSNYA';

  @override
  String get prevChapter => 'BAB SEBELUM INI';

  @override
  String get shareSelectedText => 'Kongsi teks yang dipilih';

  @override
  String get selectTextFirst => 'Pilih teks dahulu';

  @override
  String get shareAsDiscussionDescription =>
      'Kongsi sebagai siaran dalam perbincangan';

  @override
  String get shareStoryToFriendDescription => 'Hantar cerita sebagai mesej';

  @override
  String get selectTextToShare => 'Pilih teks untuk dikongsi';

  @override
  String get autoArrange => 'Auto-Susun';

  @override
  String get factionPowerInfluence => 'Kuasa & Nilai Pengaruh';

  @override
  String get factionPower => 'kuasa';

  @override
  String get factionInfluence => 'Pengaruh';

  @override
  String get factionLeader => 'Ketua Puak';

  @override
  String get factionLeaderRole => 'Pemimpin';

  @override
  String get factionNoLeaderSelected => 'Tiada Pemimpin Dipilih';

  @override
  String get factionNoLeader => 'Tiada Pemimpin';

  @override
  String get factionNoMembers => 'Belum ada ahli dalam puak ini.';

  @override
  String factionPowerPercent(String value) {
    return 'Kuasa Puak: $value%';
  }

  @override
  String factionInfluencePercent(String value) {
    return 'Pengaruh: $value%';
  }

  @override
  String factionLeaderName(String name) {
    return 'Ketua: $name';
  }

  @override
  String get factionPowerLabel => 'kuasa';

  @override
  String get factionInfluenceLabel => 'Pengaruh';

  @override
  String get timelineDateLabel => 'Tarikh / Masa';

  @override
  String get mapLoadError => 'Peta tidak dapat dimuatkan (CORS / Rangkaian)';

  @override
  String get mapCartographyPanel => 'PANEL KARTOGRAFI';

  @override
  String get mapAllLocations => 'Semua Lokasi';

  @override
  String get mapNoLocationsFound => 'Tiada lokasi ditemui.';

  @override
  String get mapPinLocationType => 'Jenis Lokasi';

  @override
  String get mapPinDefault => 'Titik Standard';

  @override
  String get mapPinCastle => 'Istana / Kubu kuat';

  @override
  String get mapPinCity => 'Bandar / Petempatan';

  @override
  String get mapPinForest => 'Hutan / Wilayah';

  @override
  String get mapPinDungeon => 'Penjara / Ruang Bawah Tanah';

  @override
  String get mapPinTemple => 'Kuil / Kawasan Suci';

  @override
  String get relationTreeView => 'Salasilah Keluarga';

  @override
  String get relationNetworkView => 'Rangkaian Perhubungan';

  @override
  String generationLevel(int level) {
    return 'Generasi $level';
  }

  @override
  String get spouse => 'pasangan';

  @override
  String get siblings => 'adik beradik';

  @override
  String get descendants => 'Keturunan';

  @override
  String get ancestors => 'Nenek moyang';

  @override
  String get familyTreeTab => 'Salasilah Keluarga';

  @override
  String get moreFamilyTrees => 'Lagi';

  @override
  String get createFamilyTree => 'Buat Salasilah Keluarga';

  @override
  String get familyTreeName => 'Nama Keluarga';

  @override
  String get familyTreeNameHint => 'cth. Keluarga Crawley';

  @override
  String get addFamilyMember => 'Tambah Ahli';

  @override
  String get editFamilyMember => 'Edit Ahli';

  @override
  String get memberName => 'Nama';

  @override
  String get memberNameHint => 'Masukkan nama orang';

  @override
  String get relatedTo => 'Berkaitan Dengan';

  @override
  String get relationLabelTitle => 'Perhubungan';

  @override
  String get relationLabelHint =>
      'cth. Anak lelaki, anak perempuan, isteri, cucu...';

  @override
  String get familyFounder => 'Pengasas Keluarga';

  @override
  String get noFamilyTreesYet => 'Belum ada salasilah keluarga yang dibuat.';

  @override
  String get noMembersYet =>
      'Belum ada ahli dalam pokok ini.\nMulakan dengan menambah pengasas.';

  @override
  String get deleteFamilyTree => 'Padamkan Salasilah Keluarga';

  @override
  String get deleteMember => 'Padam Ahli';

  @override
  String get familyTreeDeleteConfirm =>
      'Adakah anda pasti mahu memadamkan salasilah keluarga ini dan semua ahlinya?';

  @override
  String get memberDeleteConfirm =>
      'Adakah anda pasti mahu memadamkan ahli ini?';

  @override
  String get familyTreeCreated => 'Pohon keluarga dibuat.';

  @override
  String get selectNone => 'Tiada (Root Ancestor)';

  @override
  String get founderLabel => 'Pengasas';

  @override
  String get swipeUpDiscover => 'Leret ke atas untuk menemui';

  @override
  String get postSaved => 'Catatan disimpan!';

  @override
  String get postUnsaved => 'Siaran dialih keluar daripada disimpan.';

  @override
  String dailySwipesRemaining(int count) {
    return 'Leretan Harian ke Kiri: $count';
  }

  @override
  String get matchEveryone => 'Semua orang';

  @override
  String sharedInterestWithEmoji(String genre, String emoji) {
    return 'Minat Dikongsi: $genre $genre';
  }

  @override
  String get sharedFictionTaste => 'Rasa Fiksyen Dikongsi ✍️';

  @override
  String get authorCompatibility => 'Keserasian Pengarang ✨';

  @override
  String get itsAMatch => 'ITU PERLAWANAN! 🎉';

  @override
  String get icebreakerPrompt =>
      'Pemecah ais: Tanya mereka:\n\"Apakah yang paling memberi inspirasi kepada anda semasa menulis?\" ✍️';

  @override
  String get addBook => 'Tambah Buku';

  @override
  String get matchProfilePreviewReason => 'Pratonton Profil ✨';

  @override
  String get profileDefaultName => 'Nama';

  @override
  String get genrePsychology => 'Psikologi';

  @override
  String get genrePersonalGrowth => 'Pertumbuhan Peribadi';

  @override
  String get focusModeTitle => 'Mod Fokus (Pomodoro)';

  @override
  String get focusModeTooltip => 'Mod Fokus (Pomodoro)';

  @override
  String get focusModeDescription =>
      'Tetapkan masa membaca anda dan kekal fokus. Anda akan memperoleh 25 XP apabila masa tamat!';

  @override
  String get focusModeComplete =>
      'Anda telah berjaya melengkapkan Mod Fokus! Anda memperoleh 25 XP.';

  @override
  String get focusModeCongrats => 'tahniah!';

  @override
  String get focusModeClose => 'tutup';

  @override
  String get focusModePause => 'jeda';

  @override
  String get focusModeResume => 'Sambung semula';

  @override
  String get focusModeStop => 'Berhenti';

  @override
  String get focusModeTestLabel => '10 Saat (Mod Ujian)';

  @override
  String focusModeMinutes(int minutes) {
    return '$minutes Min';
  }

  @override
  String get messagesTab => 'Mesej';

  @override
  String get newDiscussion => 'PERBINCANGAN BARU';

  @override
  String get filters => 'PENAPIS';

  @override
  String get allPosts => 'Semua Siaran';

  @override
  String get popularTopics => 'Topik Popular';

  @override
  String get myPosts => 'Catatan Saya';

  @override
  String get communityFeed => 'Suapan Komuniti';

  @override
  String get searchDiscussionsHint => 'Cari perbincangan...';

  @override
  String get popupAnnouncements => 'Pengumuman Pop Timbul';

  @override
  String get popupAnnouncementsDesc =>
      'Urus pop timbul pengumuman tersuai yang dipaparkan kepada pengguna pada pelancaran apl dan web.';

  @override
  String get newPopupAnnouncement => 'Pengumuman Pop Timbul Baharu';

  @override
  String get editPopupAnnouncement => 'Edit Pengumuman';

  @override
  String get popupTitle => 'Tajuk Pengumuman';

  @override
  String get popupMessage => 'Mesej Pengumuman';

  @override
  String get popupImageUrl => 'URL Imej Sepanduk (Pilihan)';

  @override
  String get popupButtonText => 'Teks Butang';

  @override
  String get popupActionUrl => 'Pautan Tindakan (URL - Pilihan)';

  @override
  String get popupActiveDays => 'Tempoh Paparan';

  @override
  String get popupPlatform => 'Platform Sasaran';

  @override
  String get popupAllPlatforms => 'Semua Platform';

  @override
  String get popupOnlyMobile => 'Hanya Mudah Alih';

  @override
  String get popupOnlyWeb => 'Hanya Web';

  @override
  String get popupPublishNow => 'Terbitkan Sekarang';

  @override
  String get popupAutoTranslateAll => 'Terjemah ke Semua Bahasa';

  @override
  String get popupAutoTranslateSuccess =>
      '✨ Berjaya diterjemahkan secara automatik ke dalam 13 bahasa! Semak tab untuk menyemak.';

  @override
  String get popupPreview => 'Pratonton';

  @override
  String get popupPreviewMode => 'Mod Pratonton (Ujian Pentadbiran)';

  @override
  String get popupStatistics => 'Perangkaan';

  @override
  String get popupViews => 'Pandangan';

  @override
  String get popupClicks => 'Klik';

  @override
  String get popupCtr => 'Kadar Klik Lalu (CTR)';

  @override
  String get popupRemainingDays => 'Tempoh Baki';

  @override
  String get popupUnlimited => 'Tidak terhad / Tidak Tertentu';

  @override
  String get popupResetStats => 'Tetapkan Semula Statistik';

  @override
  String get popupDeleteConfirm =>
      'Adakah anda pasti mahu memadamkan pengumuman ini?';

  @override
  String get popupResetStatsConfirm =>
      'Adakah anda pasti mahu menetapkan semula kaunter statistik?';

  @override
  String get popupNoAnnouncements => 'Tiada pengumuman timbul lagi.';

  @override
  String get popupInspectNow => 'Periksa Sekarang';

  @override
  String get subscriptionMobileOnlyNotice =>
      'Untuk melanggan pengarang dan mengakses kandungan premium, sila gunakan aplikasi mudah alih Codex.';

  @override
  String get subscriptionRequiredNotice =>
      'Permohonan langganan tidak diluluskan atau aktif.';

  @override
  String get directMessages => 'Mesej Langsung';

  @override
  String get selectChatToStart =>
      'Pilih perbualan daripada senarai untuk mula bersembang.';

  @override
  String get searchChats => 'Cari sembang atau pengguna...';

  @override
  String get typeYourMessage => 'Taip mesej...';

  @override
  String get onlineNow => 'dalam talian';

  @override
  String get adminPortal => 'Portal Pentadbiran Codex';

  @override
  String get adminPortalSubtitle =>
      'Sistem lengkap, kandungan dan pusat pengurusan pengguna';

  @override
  String get creativeCommons => '';

  @override
  String get hikayeyiSil => 'Padamkan Cerita';

  @override
  String get kullanicilarinCihazDilineGore =>
      'Ia menghantar pemberitahuan bunga emoji mengikut bahasa peranti pengguna.';

  @override
  String get profilBasariylaTamamlandi => 'Profil berjaya diselesaikan!';

  @override
  String get yetkisizErisim => '⛔ AKSES TANPA KEBENARAN';

  @override
  String get yeniHikayeBaslat => 'Mulakan Cerita Baru';

  @override
  String get profilinizinUstKismindaGorunecek =>
      'Imej besar yang akan muncul di bahagian atas profil anda. Disyorkan: 1500x500px';

  @override
  String get countKullaniciyaBildirimGonderildi =>
      '✅ Pemberitahuan dihantar untuk mengira pengguna!';

  @override
  String get buHikayeYetiskinIcerik =>
      'Cerita ini mengandungi kandungan dewasa.';

  @override
  String get gider => 'PERBELANJAAN';

  @override
  String get dugumKaydedildi => 'Nod disimpan.';

  @override
  String get str1Bolum => '1 episod';

  @override
  String get yeniBolumYaz => 'Tulis Bab Baru';

  @override
  String get hikayeYayinlansinMi => 'Terbitkan Cerita?';

  @override
  String get kanalBulunamadi => 'Saluran tidak ditemui.';

  @override
  String get str7Gun1Hafta => '7 Hari (1 Minggu)';

  @override
  String get hataNexterror => 'Ralat: seterusnya.ralat';

  @override
  String get paraKazanmaSatinAlma => 'Mendapat wang, membeli dan tanggungjawab';

  @override
  String get istatistiklerSifirlandi => 'Statistik telah ditetapkan semula.';

  @override
  String get henuzYorumYoknilkYorumu =>
      'Tiada ulasan lagi.\\nJadilah yang pertama mengulas!';

  @override
  String get ellerSerbestAkilliKaydirma => 'Tatal Pintar Bebas Tangan';

  @override
  String get bolumBasligiYazin => 'Tulis Tajuk Bahagian...';

  @override
  String get hikayeyiSil1 => 'PADAMKAN CERITA';

  @override
  String get bosBolumEkle => 'Tambah Bahagian Kosong';

  @override
  String get kendiHikayenizeHediyeGonderemezsiniz =>
      'Anda tidak boleh menghantar hadiah kepada cerita anda sendiri!';

  @override
  String get ortalamaOkumaSuresi => 'PURATA MASA MEMBACA';

  @override
  String get kapakFotografiGuncellendi => 'Foto muka depan dikemas kini!';

  @override
  String get buHikayeIcinHediye =>
      'Ciri penghantaran hadiah tidak aktif untuk cerita ini.';

  @override
  String get henuzTartismaBulunmuyor => 'Belum ada perbincangan lagi.';

  @override
  String get girisYapmalisiniz => 'Anda mesti log masuk.';

  @override
  String get sihirbazMaceraniziHazirladi =>
      'Ahli sihir telah menyediakan pengembaraan anda!';

  @override
  String get magazaUrunIdSku => 'ID Produk Kedai (SKU)';

  @override
  String get tumKullanicilaraBildirimGonder =>
      'HANTAR NOTIFIKASI KEPADA SEMUA PENGGUNA';

  @override
  String get bolumleriYonet => 'Urus Bahagian';

  @override
  String get girisYapmanizGerekiyor => 'Anda perlu log masuk';

  @override
  String get dugumEkledikcenyolHaritasiOtomatik =>
      'Semasa anda menambah nod, peta jalan akan dibuat secara automatik.';

  @override
  String get islemYapiliyor => 'Urus Niaga Sedang Dijalankan...';

  @override
  String get ulkeDagilimi => '🌍 AGIHAN NEGARA';

  @override
  String get tarihformatdatedata => 'TARIKH: _formatDate(data[';

  @override
  String get metinKopyalandi => 'Teks disalin';

  @override
  String get secenekI1Orn => 'Pilihan i + 1 (Cth: Bergerak ke kiri)';

  @override
  String get profilFotografi => 'Foto Profil';

  @override
  String get sonGuncellenen => 'Kemas Kini Terakhir';

  @override
  String get sesDosyasiBasariylaYuklendi =>
      'Fail audio telah berjaya dimuat naik.';

  @override
  String get buyut => 'besarkan';

  @override
  String get hikayeBasariylaSilindi => 'Cerita telah berjaya dipadamkan.';

  @override
  String get henuzKullaniciDilVerisi => 'Tiada data bahasa pengguna lagi.';

  @override
  String get codexYoneticiKonsolu => 'Konsol Pentadbir Codex';

  @override
  String get str30Gun1Ay => '30 Hari (1 Bulan)';

  @override
  String get sesEsleme => 'Padanan Suara';

  @override
  String get pleaseSelectAChannel => 'Sila pilih imej saluran';

  @override
  String get coinMiktari => 'JUMLAH SYILING';

  @override
  String get siralamayiGuncelle => 'Kemas kini Kedudukan';

  @override
  String get str2026CodexTumHaklari => '© 2026 Codex. Semua hak terpelihara.';

  @override
  String get oyunuzBasariylaKaydedildiHikayenin =>
      'Undian anda telah berjaya didaftarkan! Nasib cerita sedang ditentukan.';

  @override
  String get gelir => 'PENDAPATAN';

  @override
  String get birMesajYazinGondermek =>
      'Taip mesej... (Enter untuk menghantar, Shift+Enter untuk baris baharu)';

  @override
  String get hesapGuvenligiVeKullanici =>
      'Urus keselamatan akaun anda dan pilihan pengguna.';

  @override
  String get profilFotografiGuncellendi => 'Foto profil dikemas kini!';

  @override
  String get profiliGor => 'Lihat Profil';

  @override
  String get gelismisOzellikler => 'CIRI-CIRI LANJUTAN';

  @override
  String get sekmeBulunamadi => 'Tab tidak ditemui';

  @override
  String get appleGirisHatasiE => 'Ralat Log Masuk Apple: e';

  @override
  String get profiliGoruntule => 'Lihat Profil';

  @override
  String get detayIcinTikla => 'Klik untuk butiran';

  @override
  String get yapayZekaOzellikleriniTum =>
      'Hidupkan/matikan ciri AI untuk semua pengguna.';

  @override
  String get str1BuradanBasla => '1. MULAKAN DI SINI';

  @override
  String get hesabinizdanCikisYapmakIstediginize =>
      'Adakah anda pasti mahu log keluar daripada akaun anda?';

  @override
  String get ornekAlintiEkle => '🎲 Tambah Contoh Sebut Harga';

  @override
  String get str3Gun => '3 Hari';

  @override
  String get hikayeDallanmaHaritasi => 'Peta Cawangan Cerita';

  @override
  String get enCokOkunan10 => 'Top 10 Cerita Paling Banyak Dibaca';

  @override
  String get yazarVeyaKullaniciAra => 'Cari pengarang atau pengguna...';

  @override
  String get buyuMaceraOkulVe =>
      'Sihir, pengembaraan, sekolah dan alam semesta yang mengasyikkan';

  @override
  String get ornCodex32Buyuk => 'Cth: Kemas Kini Utama Codex 3.2!';

  @override
  String get yeniBolumOlusturVe => 'Buat dan Lekapkan Partition Baharu';

  @override
  String get otomatikTaslakOlusturur => 'Membuat draf secara automatik';

  @override
  String get yorumunuzuYazin => 'Tulis komen anda...';

  @override
  String get lutfenBirHikayeSecin => 'Sila pilih cerita.';

  @override
  String get ucretliHikayeOlarakYayinlayin =>
      'Terbitkan sebagai cerita berbayar';

  @override
  String get degistir => 'Berubah';

  @override
  String get languagesselectedlanguageDilindekiCountKullaniciya =>
      '✅ Pemberitahuan dihantar untuk mengira pengguna dalam bahasa[selectedLanguage]!';

  @override
  String get oynatilacakDosyaBulunamadi => 'Tiada fail ditemui untuk dimainkan';

  @override
  String get yoneticiPaneliniAc => 'Buka Panel Pentadbiran';

  @override
  String get siralama => 'Susunan';

  @override
  String get henuzMesajinizYok => 'Anda belum mempunyai mesej lagi';

  @override
  String get str10801620Onerilir => '1080×1620 disyorkan';

  @override
  String get okumaHizi => 'Kelajuan Membaca';

  @override
  String get lutfenEnAzBir =>
      'Sila isikan tajuk dan teks pengumuman dalam sekurang-kurangnya satu bahasa.';

  @override
  String get yonlendirmeLinkiUrlTum =>
      'Pautan Rujukan (URL - Biasa untuk Semua Bahasa)';

  @override
  String get str14Gun2Hafta => '14 Hari (2 Minggu)';

  @override
  String get str10Bolum => '10 episod';

  @override
  String get henuzCinsiyetVerisiBulunmuyor => 'Belum ada data jantina.';

  @override
  String get platformKurallariKullanimKosullari =>
      'Peraturan platform, syarat penggunaan dan dasar privasi.';

  @override
  String get hikayelerinizdeVeYorumlarinizdaGorunecek =>
      'Avatar bulat yang akan muncul dalam cerita dan ulasan anda.';

  @override
  String get sehirDagilimi => '🏙️ AGIHAN BANDARAYA';

  @override
  String get tumKullanicilaraBildirimGonderir =>
      'Menghantar pemberitahuan kepada semua pengguna.';

  @override
  String get tumHayaletVerileriSiler =>
      'Memadam semua data hantu dan menyegerakkan pembilang kepada data sebenar.';

  @override
  String get altin => 'emas';

  @override
  String get enCokBegenilen => 'Paling Disukai';

  @override
  String get magazaUrunId => 'ID PRODUK KEDAI';

  @override
  String get enFazla2Secenek => 'Maksimum 2 pilihan';

  @override
  String get kisaBirAltNot =>
      'Anda boleh menambah nota kaki atau konteks ringkas.';

  @override
  String get kapakResmiSec => 'Pilih Imej Muka Depan';

  @override
  String get kullanicilaraGosterilecekDuyuruMetni =>
      'Teks pengumuman untuk ditunjukkan kepada pengguna...';

  @override
  String get buBolumuSilmekIstediginize =>
      'Adakah anda pasti mahu memadamkan bahagian ini? Tindakan ini tidak boleh dibuat asal.';

  @override
  String get nasilYapilir => 'Bagaimana Untuk?';

  @override
  String get dileOzelBildirim => 'NOTIS KHUSUS BAHASA';

  @override
  String get fotografYuklenemediE => 'Gagal memuatkan foto: e';

  @override
  String get yeniBolumOlusturulduVe =>
      'Bahagian baharu dibuat dan dipautkan: placeholderTitle';

  @override
  String get kanalaHenuzMesajGonderilmemis =>
      'Tiada mesej telah dihantar ke saluran itu lagi.';

  @override
  String get ozelBirArkaPlan =>
      'Muat naik foto latar belakang tersuai atau sesuaikan kecerunan warna.';

  @override
  String get yeniDuyuru => 'PENGUMUMAN BARU';

  @override
  String get str90Gun3Ay => '90 Hari (3 Bulan)';

  @override
  String get duyuruSilindi => 'Pengumuman telah dipadamkan.';

  @override
  String get hataSnapshoterror => 'Ralat: snapshot.error';

  @override
  String get yorumGonderilemedi => 'Ulasan tidak dapat dihantar.';

  @override
  String get duyuruyuSil => 'Padamkan Pengumuman';

  @override
  String get buHikayeyeIlkYorumu => 'Jadilah yang pertama mengulas cerita ini!';

  @override
  String get ilkBolumuYaz => 'Tulis Bab Pertama';

  @override
  String get gelismisDuzenleyici => 'Editor Lanjutan';

  @override
  String get bildirimIcerigi => 'Kandungan Pemberitahuan';

  @override
  String get bolumBasligi => 'Tajuk Bahagian...';

  @override
  String get buHikayeninTelifHaklari =>
      'Hak cipta cerita ini adalah milik saya.';

  @override
  String get coinMiktari1 => 'Jumlah Syiling';

  @override
  String get sesEslemeleriKaydedildi => 'Padanan suara dirakam!';

  @override
  String get str3YazarNotuAciklama =>
      '3. Nota Pengarang / Penerangan (Pilihan)';

  @override
  String get kirpBaslangic => 'Pangkas Mula';

  @override
  String get eserlerinizdenKazancEldeEdin =>
      'Dapatkan wang daripada karya anda, tingkatkan status pengarang anda dan sertai acara.';

  @override
  String get enCokOkunan => 'Paling Banyak Dibaca';

  @override
  String get cokDilliPopupDuyuru =>
      '✅ Pengumuman pop timbul berbilang bahasa berjaya diterbitkan!';

  @override
  String get sesliOkumaTts => 'Baca dengan lantang (TTS)';

  @override
  String get fiyatCurrencysym => 'PRICE (currencySym)';

  @override
  String get onizleTest => 'Pratonton (Ujian)';

  @override
  String get ceviriHatasiE => 'Ralat terjemahan: e';

  @override
  String get hataE => 'Ralat: e';

  @override
  String get sesDosyasiSecilirkenHata => 'Ralat semasa memilih fail audio: e';

  @override
  String get konumAlinamadiE => 'Gagal mendapatkan lokasi: e';

  @override
  String get kayitSirasiVerileriniOnarir => 'Pembaikan menyimpan data urutan.';

  @override
  String get tumKullanicilaraBasariylaIletildi =>
      '✅ Berjaya dihantar kepada semua pengguna.';

  @override
  String get anaSayfayaDon => 'Kembali ke Halaman Utama';

  @override
  String get yeniSohbetBaslat => 'Mulakan Sembang Baharu';

  @override
  String get satis => 'JUALAN';

  @override
  String get vazgec => 'Batal';

  @override
  String get okuyucularinDikkatiniCekecekVurucu =>
      'Tulis satu ayat atau petikan yang menarik perhatian pembaca.';

  @override
  String get reklamsizDeneyimOzelBolumler =>
      'Naik taraf untuk pengalaman tanpa iklan, episod eksklusif dan banyak lagi.';

  @override
  String get koleksiyonAdi => 'Nama koleksi...';

  @override
  String get yeniYorum => 'Komen Baru';

  @override
  String get hikayenizOkuyucularaGorunurHale =>
      'Cerita anda akan kelihatan kepada pembaca. Adakah anda mahu meneruskan?';

  @override
  String get kucult => 'kurangkan';

  @override
  String get sistemOnarildiResult => '✅ Sistem Dibaiki: hasil[';

  @override
  String get topluSistemMesaji => 'Mesej Sistem Pukal';

  @override
  String get str365Gun1Yil => '365 Hari (1 Tahun)';

  @override
  String get burasiHenuzBaglanmadi => 'Tempat Ini Belum Bersambung!';

  @override
  String get dileOzelTopluBildirim => 'Pemberitahuan Pukal Khusus Bahasa';

  @override
  String get mesajIcerigi => 'Kandungan Mesej';

  @override
  String get ustaSeslendirmenlerdenDinleyebileceginizBolumler =>
      'Episod yang anda boleh dengar daripada pelakon suara induk';

  @override
  String get ayarlarYakindaEklenecek => 'Tetapan akan ditambah tidak lama lagi';

  @override
  String get simdiYukselt => 'NAIK TARAF SEKARANG';

  @override
  String get yorumBegenisi => 'Suka Komen';

  @override
  String get oynatmaHatasiE => 'Ralat main balik: e';

  @override
  String get gorselAfisUrlIstege => 'URL Imej / Sepanduk (Pilihan - Biasa)';

  @override
  String get hemenBaslayalim => 'Jom Mulakan Sekarang!';

  @override
  String get gecersizGorselUrl => '⚠️ URL Imej Tidak Sah';

  @override
  String get ileri => 'ke hadapan';

  @override
  String get gumus => 'Perak';

  @override
  String get yazarlar => 'Pengarang';

  @override
  String get siteyeDon => 'Kembali ke Tapak';

  @override
  String get destekYaniti => 'Respons Sokongan';

  @override
  String get kesifAkisindaAlintiPaylasin =>
      'Kongsi petikan dalam suapan penemuan';

  @override
  String get str1HikayeBaglantisiIstege => '1. Pautan Cerita (Pilihan)';

  @override
  String get usernameStreakGunSeri =>
      '@nama pengguna • 🔥 siri hari coretan • ⭐ xp';

  @override
  String get aylikOtomatikYenilenir =>
      'Diperbaharui secara automatik setiap bulan';

  @override
  String get ornIncele => 'Cth: Semakan';

  @override
  String get yetiskinIcerik18 => 'Kandungan Dewasa (18+)';

  @override
  String get yorumunuzGonderildi => 'Komen anda telah dihantar!';

  @override
  String get baskaBirHikayedenIlham => 'Diinspirasikan oleh cerita lain';

  @override
  String get baslikVeIcerikBos => 'Tajuk dan kandungan tidak boleh kosong!';

  @override
  String get lutfenOnceBirDilde =>
      'Sila tulis tajuk dan mesej dalam satu bahasa dahulu, kemudian terjemah secara automatik.';

  @override
  String get herkeseGonder => 'HANTAR KEPADA SEMUA';

  @override
  String get kapakFotografi => 'Foto Muka Depan';

  @override
  String get cikar => 'MINAT';

  @override
  String get henuzYasVerisiBulunmuyor => 'Tiada data umur lagi.';

  @override
  String get baslikKlanguagenamesselectedlangtabSelectedlangtabtouppercase =>
      'Tajuk (kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';

  @override
  String get lutfenBirAlintiVeya => 'Sila masukkan petikan atau teks penggoda.';

  @override
  String get mesajiniz => 'Mesej anda...';

  @override
  String get hataOlustuE => 'Ralat berlaku: e';

  @override
  String get bildirimlerGonderiliyor => '🚀 Pemberitahuan sedang dihantar...';

  @override
  String get yalnizcaCodex => 'Codex sahaja';

  @override
  String get toplulugunEnCokOkudugu =>
      'Cerita yang paling banyak dibaca dan diperkatakan oleh masyarakat';

  @override
  String get ortakliktanCikar => 'Keluar dari Perkongsian';

  @override
  String get bolumKaydedildi => 'Episod dirakam';

  @override
  String get sistemYonetimiModerasyonFinans =>
      'Akses pentadbiran sistem, penyederhanaan, kewangan dan alat pameran.';

  @override
  String get alintilandi => 'Dipetik';

  @override
  String get dahaFazlaGor => 'Lihat Lagi';

  @override
  String get sihirbazlaBaslaGiris2 =>
      'Mulakan dengan Wizard (Pengenalan + 2 Pengakhiran)';

  @override
  String get str1Gun => '1 Hari';

  @override
  String get gorselGonder => 'Hantar Imej';

  @override
  String get bekleyenAbonelikBasvurusuYok =>
      'TIADA PERMOHONAN LANGGANAN YANG MENUNGGU.';

  @override
  String get sesliHikayelerAnlatilar => '🎙️ Cerita & Naratif Audio';

  @override
  String get bolumSilindi => 'Bahagian dipadamkan';

  @override
  String get ornHarikaHaber => 'Cth: Berita Gembira! 🌸';

  @override
  String get hikayeniziDetaylandirinVeDunyayla =>
      'Perincikan cerita anda dan kongsi dengan dunia';

  @override
  String get hikayeleriniKesfetYazVe => 'Temui, tulis dan kongsi cerita anda.';

  @override
  String get hikayeyiGoruntule => 'Lihat Cerita';

  @override
  String get bildirimBasligi => 'Tajuk Pemberitahuan';

  @override
  String get ornYeniBolumYayinlandi =>
      'Cth: Episod baharu telah dikeluarkan, baca sekarang! 📖✨';

  @override
  String get toplulugunYeniParlayanYazarlari =>
      'Penulis baru masyarakat yang bersinar';

  @override
  String get silinecek => 'Akan dipadamkan';

  @override
  String get buPaneleErismekIcin =>
      'Anda mesti log masuk untuk mengakses panel ini.';

  @override
  String get str2AlintiTeaserMetni => '2. Teks Petikan & Teaser';

  @override
  String get henuzAktifOkurVerisi => 'Tiada data pembaca aktif lagi.';

  @override
  String get tirnakIcineAl => '❝ Sertakan dalam petikan';

  @override
  String get ornBolum4 => 'Cth: Bab 4';

  @override
  String get cokDilliDuyuruGuncellendi =>
      '✅ Pengumuman berbilang bahasa dikemas kini!';

  @override
  String get countKullaniciGuncellendiRepaired =>
      '✅ kira pengguna dikemas kini, profil hilang dibaiki!';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyen =>
      'Mutiara tersembunyi dengan markah tinggi menunggu untuk ditemui';

  @override
  String get fiyat => 'HARGA (\\)';

  @override
  String get kirpBitisSil => 'Potong Tamat (Padam)';

  @override
  String get kapsamliSistemOnarimi => 'Pembaikan Sistem Komprehensif';

  @override
  String get romanVeyaOykuKurgusu => 'Buat novel atau cerpen';

  @override
  String get str4GorselDegradeTasarimi => '4. Reka Bentuk Visual & Gradien';

  @override
  String get henuzBolumEklenmemis => 'Tiada bab telah ditambah lagi.';

  @override
  String get lutfenBirAlintiVeya1 => 'Sila tulis petikan atau blurb.';

  @override
  String get teaserPaylas => 'Kongsi Teaser';

  @override
  String get monetizationAndResponsibilities =>
      'Mendapat wang, membeli dan tanggungjawab';

  @override
  String get voiceMappingsSaved => 'Padanan suara dirakam!';

  @override
  String get storyLinkOptional => '1. Pautan Cerita (Pilihan)';

  @override
  String get quoteTeaserTextTitle => '2. Teks Petikan & Teaser';

  @override
  String get writeCatchySentenceOrQuote =>
      'Tulis satu ayat atau petikan yang menarik perhatian pembaca.';

  @override
  String get authorNoteOptional => '3. Nota Pengarang / Penerangan (Pilihan)';

  @override
  String get addShortNoteOrContext =>
      'Anda boleh menambah nota kaki atau konteks ringkas.';

  @override
  String get imageAndGradientDesign => '4. Reka Bentuk Visual & Gradien';

  @override
  String get uploadCustomBackgroundOrGradients =>
      'Muat naik foto latar belakang tersuai atau sesuaikan kecerunan warna.';

  @override
  String get copyrightBelongsToMe => 'Hak cipta cerita ini adalah milik saya.';

  @override
  String get matureContent18 => 'Kandungan Dewasa (18+)';

  @override
  String get storyContainsMatureContent =>
      'Cerita ini mengandungi kandungan dewasa.';

  @override
  String get exclusiveSeriesOnlyOnCodex =>
      'Siri eksklusif yang anda hanya boleh baca di Codex';

  @override
  String get mostReadAndDiscussedStories =>
      'Cerita yang paling banyak dibaca dan diperkatakan oleh masyarakat';

  @override
  String get top10ReadStories => 'Top 10 Cerita Paling Banyak Dibaca';

  @override
  String get audioStoriesAndNarrations => '🎙️ Cerita & Naratif Audio';

  @override
  String get episodesNarratedByMasters =>
      'Episod yang anda boleh dengar daripada pelakon suara induk';

  @override
  String get magicAdventureSchoolUniverses =>
      'Sihir, pengembaraan, sekolah dan alam semesta yang mengasyikkan';

  @override
  String get newShiningAuthorsOfCommunity =>
      'Penulis baru masyarakat yang bersinar';

  @override
  String get hiddenGemsWaitingToBeDiscovered =>
      'Mutiara tersembunyi dengan markah tinggi menunggu untuk ditemui';

  @override
  String get manageAccountSecurityPreferences =>
      'Urus keselamatan akaun anda dan pilihan pengguna.';

  @override
  String get earnFromWorksAndJoinEvents =>
      'Dapatkan wang daripada karya anda, tingkatkan status pengarang anda dan sertai acara.';

  @override
  String get platformRulesTermsPrivacy =>
      'Peraturan platform, syarat penggunaan dan dasar privasi.';

  @override
  String get accessAdminToolsAndFinance =>
      'Akses pentadbiran sistem, penyederhanaan, kewangan dan alat pameran.';

  @override
  String get startNewStory => 'Mulakan Cerita Baru';

  @override
  String get createNovelOrStoryPlot => 'Buat novel atau cerpen';

  @override
  String get shareQuoteInExploreFeed => 'Kongsi petikan dalam suapan penemuan';

  @override
  String get supportReply => 'Respons Sokongan';

  @override
  String get invalidImageUrlWarning => '⚠️ URL Imej Tidak Sah';

  @override
  String get incomeHeader => 'PENDAPATAN';

  @override
  String get expenseHeader => 'PERGI';

  @override
  String get salesHeader => 'JUALAN';

  @override
  String get bulkSystemMessage => 'Mesej Sistem Pukal';

  @override
  String get sendsNotificationToAllUsers =>
      'Menghantar pemberitahuan kepada semua pengguna.';

  @override
  String get languageSpecificBulkNotification =>
      'Pemberitahuan Pukal Khusus Bahasa';

  @override
  String get sendsDecoratedNotificationsByLang =>
      'Ia menghantar pemberitahuan bunga emoji mengikut bahasa peranti pengguna.';

  @override
  String get updateRankings => 'Kemas kini Kedudukan';

  @override
  String get repairsRecordOrderData => 'Pembaikan menyimpan data urutan.';

  @override
  String get comprehensiveSystemRepair => 'Pembaikan Sistem Komprehensif';

  @override
  String get deletesGhostDataAndSyncsCounters =>
      'Memadam semua data hantu dan menyegerakkan pembilang kepada data sebenar.';

  @override
  String get coverPhotoLabel => 'Foto Muka Depan';

  @override
  String get coverPhotoDesc =>
      'Imej besar yang akan muncul di bahagian atas profil anda. Disyorkan: 1500x500px';

  @override
  String get profilePhotoLabel => 'Foto Profil';

  @override
  String get profilePhotoDesc =>
      'Avatar bulat yang akan muncul dalam cerita dan ulasan anda.';

  @override
  String get silverTier => 'perak';

  @override
  String get goldTier => 'emas';

  @override
  String get payAction => 'BAYAR';

  @override
  String get deleteStoryPermanentlyDesc =>
      'Tindakan ini tidak boleh dibuat asal. Cerita anda, bab dan wataknya dipadamkan sepenuhnya.';

  @override
  String get sendAction => 'HANTAR';

  @override
  String get quotedLabel => 'Dipetik';

  @override
  String get likesLabel => 'suka';

  @override
  String get commentLikesLabel => 'Suka Komen';

  @override
  String get newReplyLabel => 'Balasan Baru';

  @override
  String get chaptersHeader => 'BAHAGIAN';

  @override
  String get appearanceHeader => 'LIHAT';

  @override
  String get libraryNav => 'perpustakaan';

  @override
  String get evetOkumaEkraninda => 'Ya! Pada skrin bacaan';

  @override
  String get epikDunyalar => 'Dunia Epik';

  @override
  String get kaldiginYerdenDevamEt => 'Teruskan Di Tempat Anda Berhenti';

  @override
  String get zamanBirYanilsamaydiBiz =>
      'Masa adalah ilusi; Kami adalah dua jiwa yang hilang dalam ilusi itu.';

  @override
  String get fiyatlandirmaAyarlariniDuzenlemekIcin =>
      'Untuk mengedit tetapan harga, anda mesti terlebih dahulu menerbitkan karya asal berbayar daripada portal pengarang.';

  @override
  String get danAlmakGerekebilirVeya =>
      'Anda mungkin perlu mendapatkannya daripada atau hanya Skrin Utama';

  @override
  String get sifremiUnuttum => 'Lupa kata laluan saya?';

  @override
  String get kalbimeDanisirim => 'Saya berunding dengan hati saya';

  @override
  String get hikayeDunyasiBirHikayenin =>
      'Dunia Cerita ialah bahagian khas yang membolehkan anda memperincikan alam semesta sesuatu cerita. Ia mempunyai tiga tab:\\n\\n• Watak: Profil, ciri dan hubungan watak dalam cerita.\\n• Dunia & Kamus: Istilah, tempat dan konsep khusus untuk cerita.\\n• Garis masa: Susunan kronologi peristiwa dalam cerita.\\n\\nPada halaman butiran cerita.';

  @override
  String get tartismaCodex => 'Perbincangan - Codex';

  @override
  String chaptercountBolum(Object chapterCount) {
    return '$chapterCount Bab';
  }

  @override
  String yazarlikRozetHatasiE(Object e) {
    return 'Ralat lencana pengarang: $e';
  }

  @override
  String hivecacheservicekeypublicprofilewidgetuserid(
      Object HiveCacheService, Object widget) {
    return '$HiveCacheService.keyPublicProfile$HiveCacheService.userId';
  }

  @override
  String get performansMetrikleri => 'METRIK PRESTASI';

  @override
  String get hikayeDiliniSecin => 'Pilih bahasa cerita';

  @override
  String get maceraVeKesif => 'Pengembaraan dan penerokaan';

  @override
  String get baglanmadi => 'Tidak bersambung!';

  @override
  String get islemIptalEdildi => 'Urus niaga telah dibatalkan.';

  @override
  String get googlePlayStoreGuvenli => 'Pembayaran Selamat Gedung Google Play';

  @override
  String totallangsKayitliKullanici(Object totalLangs) {
    return '$totalLangs Pengguna Berdaftar';
  }

  @override
  String get bitisZamaniBaslangictanIleri =>
      'Masa akhir mesti lebih awal daripada permulaan!';

  @override
  String get kuslar => 'burung';

  @override
  String get ispanya => 'Sepanyol';

  @override
  String get ctrOrani => 'Kadar CTR';

  @override
  String get premium => 'Premium\\';

  @override
  String get hizliGecildi => 'IA DAH CEPAT';

  @override
  String unlockWithCoincostCoins(Object coinCost) {
    return 'Buka kunci dengan $coinCost Syiling';
  }

  @override
  String eklenenWidgetcurrenteffectslength(Object widget) {
    return 'Ditambah: $widget.currentEffects!.panjang';
  }

  @override
  String arkaPlanMesajIsleyici(Object e) {
    return 'Ralat pengendali mesej latar belakang: $e';
  }

  @override
  String get topluAlimIndirimiTum => 'Diskaun Belian Pukal (Seluruh Buku)';

  @override
  String get aytugCan => 'Aytug Boleh';

  @override
  String get empatiVeSefkat => 'Empati dan belas kasihan';

  @override
  String get yetersizBakiyeVeyaBir =>
      'Dana tidak mencukupi atau ralat telah berlaku.';

  @override
  String get buBolumuSadeceAbonelerinize =>
      'Jadikan bahagian ini hanya untuk pelanggan anda.';

  @override
  String get codexCoinPackage => 'Pakej Syiling Codex';

  @override
  String get muzikZatenCaliyor => 'Muzik sudah dimainkan.';

  @override
  String profilecheckwrapperDebugUidcurrentuseruid(Object currentUser) {
    return '🔍 Nyahpepijat ProfileCheckWrapper: uid=$currentUser?.uid';
  }

  @override
  String get satisRaporlari => 'Laporan Jualan';

  @override
  String get subscriptionpricecoins => 'langgananPriceCoins';

  @override
  String get goToProfileSettings =>
      'Pergi ke Profil > Tetapan > Bahasa untuk bertukar antara bahasa Turki, Inggeris dan bahasa lain yang disokong.';

  @override
  String get hakkimizda => 'Tentang kami';

  @override
  String get kategori => 'kategori';

  @override
  String get guvendigimInsanlaraSorarim =>
      'Saya bertanya kepada orang yang saya percayai';

  @override
  String get kalpCarpintisi => 'Jantung Berdebar';

  @override
  String get sistemTemaAyarlari => 'Tetapan Sistem & Tema';

  @override
  String scrollspeedtostringasfixed1xHiz(Object scrollSpeed) {
    return '$scrollSpeed.toStringAsFixed(1)x Kelajuan';
  }

  @override
  String platformfeeCoins(
      Object plataformaFee, Object plateformeFee, Object platformFee) {
    return '-$platformFee Syiling';
  }

  @override
  String get butonuylaErisebilirsiniz =>
      'Anda boleh mengaksesnya dengan butang.';

  @override
  String get epostayiGelenKutunuzdaGoremiyorsaniz =>
      'Jika anda tidak melihat e-mel dalam peti masuk anda, sila semak folder **Spam** anda.';

  @override
  String diffindaysgOnce(Object diff) {
    return '$diff.inDaysg lalu';
  }

  @override
  String get savastaHangiSilahiSecersin =>
      'Senjata mana yang akan anda pilih dalam pertempuran?';

  @override
  String get insanSesiniOnPlana => 'Membawa suara manusia ke hadapan';

  @override
  String get ilkHikayeniziOlusturmakIcin =>
      'Untuk mencipta cerita pertama anda';

  @override
  String get aylikAbonelik => 'langganan bulanan';

  @override
  String get gonderiniYenidenPaylasti => '] berkongsi semula siaran anda.';

  @override
  String get elaraYilmaz => 'Elara Yilmaz';

  @override
  String populerAkisHatasiE(Object e) {
    return 'Ralat Strim Popular: $e';
  }

  @override
  String get istatistiklerPerformans => 'Statistik & Prestasi';

  @override
  String get butonunuKullanin => 'Gunakan butang.';

  @override
  String get morRuya => 'Mimpi Ungu';

  @override
  String get ruyalarindaNeGorursun => 'Apa yang anda lihat dalam mimpi anda?';

  @override
  String get liderBenYonetirim => 'Pemimpin - Saya memimpin';

  @override
  String get studyoYankisi => 'Studio Echo';

  @override
  String get yazarinMelekYatirimcisiOl => 'Menjadi Pelabur Malaikat Pengarang';

  @override
  String get str45CodexCoinsCredited =>
      '45 Codex Syiling dikreditkan ke akaun anda secara automatik setiap bulan.';

  @override
  String get ustCubuktakiZilIkonundan =>
      'Anda boleh mengakses pemberitahuan anda daripada ikon loceng di bar atas. Anda akan menerima pemberitahuan acara seperti pengikut baharu, suka episod, ulasan dan perlawanan.';

  @override
  String get formatindanBiriniSecerekBolumlerinizi =>
      'Mula menulis bab anda dengan memilih salah satu format. Anda boleh memformat teks anda dengan editor teks kaya lanjutan.';

  @override
  String get baskalariniKorumayaCalisirim => 'Saya cuba melindungi orang lain';

  @override
  String get hikayeninBuKisminiHenuz =>
      'Anda belum menulis bahagian cerita ini lagi...';

  @override
  String get digerBelirtilmemis => 'Lain-lain / Tidak Ditentukan';

  @override
  String get hikayeTamamlandiMi => 'Adakah Cerita Lengkap?';

  @override
  String errorFetchingProfileE(Object e) {
    return 'Ralat mengambil profil: $e';
  }

  @override
  String get profilAyarlarHesapYonetimi =>
      'Anda boleh memadamkan akaun anda secara kekal daripada Profil > Tetapan > Pengurusan Akaun. Pengesahan kata laluan diperlukan untuk pemadaman. Tindakan ini tidak boleh diterbalikkan dan semua cerita, ulasan dan data anda akan dipadamkan secara kekal.';

  @override
  String get abonelikBasarili => 'Langganan berjaya!';

  @override
  String get esi => 'isteri';

  @override
  String get sirlar => 'rahsia';

  @override
  String get enKaliteliGorunumIcin =>
      'Untuk paparan kualiti terbaik, kami mengesyorkan memilih imej dengan nisbah 1:1 (Petak Segiempat) dan saiz sekurang-kurangnya 1080x1080px.';

  @override
  String get rusca => '🇷🇺 Rusia (Русский)';

  @override
  String get kisaAciklamaSinopsisBlurb =>
      'Penerangan Ringkas (Sinopsis / Blurb)';

  @override
  String get kalkisaSonOnSaniye =>
      'Sepuluh saat sebelum berlepas. Saya tidak menoleh ke belakang sehingga dunia menjadi titik biru kecil di bawah. Kami adalah orang terakhir yang hidup.';

  @override
  String get ogle => 'tengah hari';

  @override
  String get eserUcretlendirmesi => 'Harga Kerja';

  @override
  String itemremainingdaysGun(Object item) {
    return '$item.hari yang tinggal';
  }

  @override
  String get birYereBaglanmadiSecmek =>
      'TIDAK BERSAMBUNG KE MANA-MANA (Ketik untuk memilih)';

  @override
  String get hikayeninMelekYatirimcilariPatron =>
      'Angel Investors of the Story (Boss Wall)';

  @override
  String get yonetimPaneli => 'Panel Pentadbiran';

  @override
  String get dogrulamaEpostasiTekrarGonderildi =>
      'E-mel pengesahan telah dihantar semula. Sila semak peti masuk anda.';

  @override
  String get yeniProfilCercevenAktif => 'Bingkai profil baharu anda aktif!';

  @override
  String get karanlikOrmanaDogruKossun =>
      'Biarkan dia berlari ke arah hutan gelap';

  @override
  String get yasSiniri => 'Had Umur';

  @override
  String get kategori1 => 'KATEGORI *';

  @override
  String get seftali => '🍑 pic';

  @override
  String coinsCoin(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get basarili => 'berjaya';

  @override
  String get ispanyolcaEs => 'Sepanyol (ES)';

  @override
  String get tumReklamlarKaldirilirKesintisiz =>
      'Semua iklan dialih keluar, pengalaman membaca tanpa gangguan.';

  @override
  String get ortalamaOkunmaHikaye => 'PURATA BACA / CERITA';

  @override
  String get derinSulardaGecenBir =>
      'Perjuangan untuk terus hidup di perairan dalam.';

  @override
  String get cevrimici => ') • Dalam talian';

  @override
  String get gecmistenSil => 'Padam daripada Sejarah';

  @override
  String get sosyalMedyaBaglantilar => 'Media Sosial & Pautan';

  @override
  String chaptertitleYayindaHemenOkumaya(Object chapterTitle) {
    return '$chapterTitle bersiaran langsung! Mulakan membaca sekarang.';
  }

  @override
  String get userProfileSynced => '👤 Profil pengguna disegerakkan';

  @override
  String get kapakResmi => 'GAMBAR muka depan';

  @override
  String nameProfilCodex(Object name, Object nombre, Object nome) {
    return '$name - Profil - Codex';
  }

  @override
  String get yazili => 'bertulis';

  @override
  String get tartismaKonusu => 'Tajuk Perbincangan';

  @override
  String get googlePlayUzerinden => 'melalui Google Play';

  @override
  String
      widgetstorytitleWidgetchaptertitlenformatdurationpositionDakikasindanDinlenlink(
          Object formatDuration, Object link, Object widget) {
    return 'Dengar dari $widget.storyTitle - $widget.chapterTitle\\n$widget(_position):\\n$widget';
  }

  @override
  String discountTopluIndirim(Object Rabatt, Object de, Object desconto,
      Object descuento, Object discount, Object sconto) {
    return '%$discount Diskaun Pukal';
  }

  @override
  String paragraphsidxtotaldwell(Object idx) {
    return 'perenggan.$idx.totalDwell';
  }

  @override
  String get hikayeBasligi => 'Tajuk Cerita';

  @override
  String get hizSpeed => 'Kelajuan';

  @override
  String get yeniMesajYaz => 'Tulis Mesej Baharu';

  @override
  String get yildizTozuGunlukleri => 'Tawarikh Stardust';

  @override
  String get affederimHerkesHataYapar =>
      'Saya minta maaf, semua orang melakukan kesilapan';

  @override
  String get topluBildirimGonder => 'HANTAR PEMBERITAHUAN BERAMAI-RAMAI';

  @override
  String profilepicuserid(Object ID, Object userId) {
    return 'profile_pic_$userId';
  }

  @override
  String get gizemliAdaIlkAdim => 'Pulau Misteri: Langkah Pertama';

  @override
  String matchprofilesuseridfilenamejpg(Object fileName, Object userId) {
    return 'match_profiles/$userId/$userId.jpg';
  }

  @override
  String get bildirimIzniVerildi => 'Kebenaran pemberitahuan diberikan!';

  @override
  String get magarayaSaklan => 'bersembunyi di dalam gua';

  @override
  String get arabic1 => 'bahasa arab';

  @override
  String get kitapOkurArastirmaYaparim =>
      'Saya membaca buku dan membuat kajian.';

  @override
  String chapterpriceCoinsChapter(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice Syiling / Bab';
  }

  @override
  String formatcountviewsOkunma(Object formatCount) {
    return '$formatCount(pandangan) Pandangan';
  }

  @override
  String get earnedcoins => 'earnedCoins';

  @override
  String get birHikayeninDetaySayfasinda => 'Pada halaman terperinci cerita';

  @override
  String get arkadaslarimlaVakitGeciririm =>
      'Saya menghabiskan masa dengan kawan-kawan saya';

  @override
  String get geriBildirimlerIletisim => 'Maklum Balas & Kenalan';

  @override
  String get aylikAbonelikUcretiCodex =>
      'Yuran Langganan Bulanan (Codex Coin):';

  @override
  String topluBildirimSilmeHatasi(Object e) {
    return 'Ralat pemadaman pemberitahuan pukal (sesetengahnya mungkin telah dipadamkan): \\$e';
  }

  @override
  String get butonunaTiklayarakYeniBir =>
      'Anda boleh mencipta cerita baharu dengan mengklik butang. Tambahkan tajuk, imej muka depan, kategori, tag dan maklumat watak pada cerita anda. Kemudian';

  @override
  String get satinAlmalarGeriYukleniyor => 'Memulihkan pembelian...';

  @override
  String get bolumlerHalinde => 'dalam bahagian';

  @override
  String get okumaEkranininAltKismindaki =>
      'Anda boleh mengulas pada episod dengan mengklik ikon ulasan di bahagian bawah skrin bacaan. Anda juga boleh memilih perenggan dalam teks dan meninggalkan ulasan sebaris terus ke bahagian itu.';

  @override
  String errorSyncingUserProfile(Object e) {
    return '❌ Ralat menyegerakkan profil pengguna: $e';
  }

  @override
  String silentSyncStatsError(Object e) {
    return 'Ralat statistik penyegerakan senyap: $e';
  }

  @override
  String get haftalikLiderlikTablosu => 'Papan Pendahulu Mingguan';

  @override
  String get toplamBegeni => 'Jumlah Suka';

  @override
  String get okuyucuSeviyeGruplariRpg => 'KUMPULAN PERINGKAT PEMBACA (RPG)';

  @override
  String get ingilizceEn => 'Inggeris (EN)';

  @override
  String get dunyayiDegistirenBirBulusla =>
      'Dengan ciptaan yang mengubah dunia';

  @override
  String get mutluDonus => 'Selamat Kembali';

  @override
  String get terkSayisi => 'Bilangan Keciciran';

  @override
  String get karanlikSular => 'Air Gelap';

  @override
  String get studyoMikseri => 'Pengadun Studio';

  @override
  String get golgeSehir => 'Kota Bayangan';

  @override
  String get hikayeBasariylaYayinlandi => 'Cerita berjaya diterbitkan!';

  @override
  String get zirveOdakClimax => 'FOKUS SIDANG (KLIMAKS)';

  @override
  String get okumayaHazirMisin => 'Adakah Anda Bersedia untuk Membaca?';

  @override
  String get hikayeniziBirlikteYazabileceginizVeya =>
      'Tambah pengarang bersama yang anda boleh menulis atau mengedit cerita anda.';

  @override
  String kullaniciAdiDegisikligiKisitli(
      Object days, Object giorni, Object jours) {
    return 'Perubahan nama pengguna adalah terhad. Selepas $days anda boleh memilih nama baharu.';
  }

  @override
  String get oldumSenHangiKaraktersin =>
      'Saya menjadi]! Watak yang manakah anda? #Codex';

  @override
  String get evreninSonKiyisindaDurdugumda =>
      'Apabila saya berdiri di tepi terakhir alam semesta, tiada apa-apa lagi untuk dilihat kembali.';

  @override
  String get kitaplar => 'BUKU';

  @override
  String userProfileCachedCacheduserusername(Object cachedUser) {
    return '👤 Profil pengguna dicache: $cachedUser.nama pengguna';
  }

  @override
  String get codexCoinUygulamaIci =>
      'Codex Coin ialah mata wang maya dalam apl. Anda boleh memperoleh pendapatan melalui cara berikut:\\n\\n• Log masuk setiap hari\\n• Membaca cerita\\n• Mengulas\\n• Memperoleh lencana pencapaian\\n• Kedudukan tinggi di papan pendahulu\\n\\nJuga Kedai Syiling\\n';

  @override
  String get ikonunaTiklayarakYazaraCoin =>
      'Anda boleh menghantar petua syiling kepada pengarang dengan mengklik ikon. Ia adalah cara yang baik untuk menyokong penulis.';

  @override
  String get tumVerileriToplarim => 'Saya mengumpul semua data';

  @override
  String get matchBenzerOkumaZevklerine =>
      'Padanan ialah ciri sosial yang membolehkan anda dipadankan dengan pembaca lain yang mempunyai citarasa bacaan yang serupa. Anda boleh menyukai atau lulus pengguna lain dengan antara muka leret seperti Tinder. Jika ada suka bersama, anda akan dipadankan dan anda boleh memulakan sembang secara langsung. Anda boleh menentukan genre dan kriteria bahasa pilihan anda dengan tetapan penapis.';

  @override
  String get populer => 'POPULAR';

  @override
  String get dunya => 'dunia';

  @override
  String get henuzOkurKarariEklemediniznen =>
      'Anda belum menambah keputusan pembaca lagi.\\nAnda boleh menambah maksimum 2 cara berbeza.';

  @override
  String audioplayerOlusturulamadiE(Object e) {
    return 'Tidak dapat mencipta AudioPlayer: $e';
  }

  @override
  String get abonelikGooglePlayUzerinden =>
      'Langganan diuruskan melalui Google Play. Ia akan diperbaharui secara automatik melainkan dibatalkan sekurang-kurangnya 24 jam sebelum tarikh tamat tempoh.';

  @override
  String get buyu => 'sihir';

  @override
  String get yuksekOnemliBildirimler => 'Pemberitahuan Penting Tinggi';

  @override
  String get isimsiz => 'Tidak bertajuk';

  @override
  String get belcika => 'Belgium';

  @override
  String get ucretlendirmeBasariylaGuncellendi =>
      'Harga berjaya dikemas kini! 🎉';

  @override
  String get wirHabenEinenBesttigungslink =>
      'Wir haben einen Bestätigungslink e-mel gesendet. Bitte überprüfen Sie Ihren Posteingang (dan Spam-Ordner) dan klik Sie auf den Link.';

  @override
  String get degradeRengiSecin => 'Pilih Warna Gradien';

  @override
  String get yazardanOzel => '📖 Istimewa dari penulis';

  @override
  String get ozelLinkUrlHttps => 'URL Pautan Tersuai (https://...)';

  @override
  String get etiketler => 'TAG';

  @override
  String sistemOnarildiResult1(
      Object result, Object resultado, Object risultato) {
    return '✅ Sistem Dibaiki: $result[';
  }

  @override
  String get hemenHareketeGecerim => 'Saya akan ambil tindakan segera';

  @override
  String hikayeAramaHatasiE(Object e) {
    return 'Ralat Carian Cerita: $e';
  }

  @override
  String get bildirim => 'pemberitahuan';

  @override
  String get hayattaEnOnemliDegerin =>
      'Apakah nilai paling penting anda dalam hidup?';

  @override
  String get buBolumSadeceYazarin =>
      'Bahagian ini eksklusif untuk pelanggan pengarang sahaja. Anda mesti melanggan pengarang untuk membacanya.';

  @override
  String yorumunaYanitVerdiContent(Object content) {
    return '] membalas ulasan: $content';
  }

  @override
  String hivecacheservicekeyuserprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyUserProfile$HiveCacheService';
  }

  @override
  String get iconInTheReading =>
      'ikon dalam skrin bacaan untuk menghantar tip syiling kepada pengarang. Ia\\';

  @override
  String get epostaHenuzDogrulanmamisLutfen =>
      'E-mel belum disahkan lagi. Sila klik pautan di peti masuk anda.';

  @override
  String get engellediginizKullanicilariListeleyinVe =>
      'Senaraikan dan urus pengguna yang telah anda sekat.';

  @override
  String get gozlerimiOndanAlamiyordumYagmur =>
      'Saya tidak dapat mengalihkan pandangan saya darinya. Ia hanya kami berdua dalam hujan dan ia seperti masa telah berhenti.';

  @override
  String get podcastStudyosuHikayeniziSesli =>
      'Podcast Studio ialah alat profesional yang membolehkan anda merakam cerita anda dengan audio. Anda boleh merakam audio, menjedanya, menambah penanda, melaraskan kelajuan dan mengedit rakaman anda. Bunyi yang dirakam boleh ditambahkan pada bahagian cerita anda sebagai narasi suara.';

  @override
  String get sifirlamaMailiGonderilemedi =>
      'Gagal menghantar e-mel tetapan semula:';

  @override
  String hataLogsnfailstacktrace(
      Object failStackTrace, Object logs, Object registros) {
    return 'Ralat: $logs\\n$logs';
  }

  @override
  String get tamamlandi => 'Selesai!';

  @override
  String get instagramKullaniciAdi => 'Nama Pengguna Instagram';

  @override
  String get reenviarEmailDeVerificaco => 'Reenviar e-mel juga verificação';

  @override
  String arkaPlandaMesajAlindi(Object message) {
    return 'Mesej diterima di latar belakang: $message.messageId';
  }

  @override
  String get chatOlusturmaHatasiKullanici =>
      'Ralat penciptaan sembang: Tiada data pengguna ditemui';

  @override
  String birthdateprofiledata(Object profileData) {
    return '- Tarikh lahir=$profileData![';
  }

  @override
  String justAudioPluginBulunamadi(Object e) {
    return 'Hanya pemalam Audio tidak ditemui: $e';
  }

  @override
  String get profildekiKanalAdi => 'Nama Saluran dalam Profil';

  @override
  String get yonet => 'Uruskan';

  @override
  String get yazarAdiVeyaKullanici =>
      'Masukkan nama pengarang atau nama pengguna';

  @override
  String get hikayeAyarlariMetaVerileri => 'Tetapan Cerita & Metadata';

  @override
  String get toplulukGundemi => 'Agenda Komuniti';

  @override
  String get userProfileSynced1 => '✅ Profil pengguna disegerakkan';

  @override
  String munakasaAramaHatasiE(Object e) {
    return 'Ralat Carian Argumen: $e';
  }

  @override
  String get hikayenizTamamlandiysaBuSecenegi =>
      'Jika cerita anda sudah lengkap, hidupkan pilihan ini.';

  @override
  String countKullanici(int count, String pct) {
    return '$count pengguna (%$count)';
  }

  @override
  String get caylak => 'rookie';

  @override
  String get baslangicSecildiIlerletip => 'Mula dipilih. terlebih dahulu';

  @override
  String get onayladiginizdaBelirtilenMiktarCuzdaninizdan =>
      'Sebaik sahaja anda mengesahkan, jumlah yang dinyatakan akan ditolak daripada dompet anda. Sokongan anda sampai kepada pengarang secara langsung!';

  @override
  String get muzikServisiKullanilamiyorAtlaniyor =>
      'Perkhidmatan muzik tidak tersedia - dilangkau.';

  @override
  String girdiDosyasiBulunamadiInputpath(Object inputPath) {
    return 'Fail input tidak ditemui: $inputPath';
  }

  @override
  String get zatenBirKanalinizVar =>
      'Anda sudah mempunyai saluran. Anda hanya boleh membuat satu saluran.';

  @override
  String get enAktifKullanicilarOkuma =>
      '⏱️ PENGGUNA PALING AKTIF & MASA MEMBACA';

  @override
  String get toplamBolum => 'JUMLAH BAHAGIAN';

  @override
  String get emailAdresineBirDogrulama =>
      'Kami telah menghantar pautan pengesahan ke e-mel. Sila semak peti masuk anda (dan spam) dan klik pada pautan.';

  @override
  String get isiHaritasi => 'Peta haba';

  @override
  String get interaktifHikayelerdeOkurlarYaptiklari =>
      'Dalam cerita interaktif, pembaca menentukan perjalanan cerita dengan pilihan yang mereka buat.';

  @override
  String get yazarlarKilitliBolumlerindenElde =>
      'Pengarang boleh menukar sebahagian daripada pendapatan syiling daripada bahagian terkunci mereka kepada wang sebenar. Anda boleh melihat pendapatan kasar, potongan cukai dan pendapatan bersih anda pada skrin dompet anda. Anda boleh membuat permintaan pengeluaran apabila anda mencapai jumlah minimum.';

  @override
  String get favoriRepligimOldu => 'Ia menjadi talian kegemaran saya';

  @override
  String duyuruMetniKlanguagenamesselectedlangtabSelectedlangtabtouppercase(
      Object kLanguageNames) {
    return 'Teks Pengumuman ($kLanguageNames[selectedLangTab] ?? selectedLangTab.toUpperCase()) *';
  }

  @override
  String localpriceCoins(Object localPrice) {
    return '$localPrice Syiling';
  }

  @override
  String get binlerceOzgunHikayeOku =>
      'Baca beribu-ribu cerita asli, tulis dunia anda sendiri dan berinteraksi dengan komuniti pembaca yang besar.';

  @override
  String diffinminutesdkOnce(Object diff) {
    return '$diff.inMinutesmin lalu';
  }

  @override
  String errorUserProfileE(Object e) {
    return 'Profil pengguna ralat: $e';
  }

  @override
  String get birTehlikeyleKarsilastigindaIlk =>
      'Apakah reaksi pertama anda apabila anda menghadapi bahaya?';

  @override
  String get maincharacters => 'Watak utama';

  @override
  String get sehirVeUlkeDagilimi => '🏙️ AGIHAN BANDAR DAN NEGARA';

  @override
  String get deniseFrancais => 'Denise (Français)';

  @override
  String get istatistiklerSatislarParaCekme =>
      'Akses semua alat pentadbiran termasuk statistik, jualan, permintaan pengeluaran, pengesahan pengarang, etalase dan tetapan sistem.';

  @override
  String get kelimelerDiplomasiEnIyi =>
      'Kata-kata — diplomasi adalah senjata terbaik';

  @override
  String get barisGetirenBirLider => 'Sebagai pemimpin yang membawa keamanan';

  @override
  String get abonelikBasvurulari => 'Aplikasi Langganan';

  @override
  String get icerikBos => 'Kandungan kosong...';

  @override
  String get silver => 'PERAK';

  @override
  String userprofileuserid(Object ID_usuario, Object IDutente, Object userId) {
    return 'profil_pengguna_$userId';
  }

  @override
  String get finansalGelirPipeline => 'TALIAN PENDAPATAN KEWANGAN';

  @override
  String get emojiEkleHizliDokun => 'Tambah Emoji (Ketik Cepat):';

  @override
  String get ortalamaBegeniHikaye => 'PURATA SUKA / CERITA';

  @override
  String get murdum => '🌙 Plum';

  @override
  String get epostamiDogruladim => 'Saya Mengesahkan E-mel Saya';

  @override
  String get buEserUcretsizdirGelir =>
      'Kerja ini adalah percuma. Untuk melihat statistik hasil, anda mesti menjadikan produk premium / dibayar daripada panel tetapan.';

  @override
  String unlockAllChaptersFor(Object price) {
    return 'Buka kunci semua bab untuk $price syiling? (Diskaun 20%!)';
  }

  @override
  String failedToFetchUser(Object e) {
    return 'Gagal mengambil kaunter pengguna dalam CompleteProfileScreen: $e';
  }

  @override
  String get inceleniyor => 'DALAM SEMAKAN';

  @override
  String get premiumUyeliginizAktif => 'Keahlian premium anda aktif!';

  @override
  String get enPopuler => 'Paling Popular';

  @override
  String get ispremium => 'isPremium';

  @override
  String get bizeUlasin => 'Hubungi Kami';

  @override
  String get sesiTakipEt => 'ikut suara';

  @override
  String get startingCharacterSession => '🤖 Memulakan Sesi Watak...';

  @override
  String localpriceCoin(
      Object localPrice, Object localPriceCoin, Object localPrixCoin) {
    return '$localPriceCoin';
  }

  @override
  String profilYuklemeHatasiE(Object e) {
    return 'Ralat memuatkan profil: $e';
  }

  @override
  String get uygulamaIciMesajlasmaIle =>
      'Anda boleh bersembang satu-satu dengan pengguna lain melalui pemesejan dalam apl. Anda juga boleh mengambil bahagian dalam sembang kumpulan dengan menyertai saluran komuniti. Saluran disusun mengikut topik tertentu.';

  @override
  String get yeniKesifler => '✨ Penemuan Baru';

  @override
  String get okumaAlaniGenisligi => 'Lebar Kawasan Bacaan';

  @override
  String kesfetHatasiE(Object e) {
    return 'Ralat Temui: $e';
  }

  @override
  String get liderlikTablosuYazarlariCesitli =>
      'Papan Pendahulu meletakkan kedudukan pengarang mengikut pelbagai metrik:\\n\\n• Bilangan perkataan\\n• Bilangan karya\\n• Bilangan bacaan\\n• Bilangan bab\\n• Skor ulasan\\n• Bilangan ulasan\\n• Bilangan pengikut\\n\\nAnda boleh menapis dengan memilih metrik yang berbeza. 3 pengguna teratas ditampilkan khas di podium.';

  @override
  String get bolumBasinaUcret => 'Harga setiap Episod';

  @override
  String diffindaysGunOnce(Object diff) {
    return '$diff.inDays hari yang lalu';
  }

  @override
  String gettiercoinsselectedtierCodexCoinIle(Object getTierCoins) {
    return '$getTierCoins(_selectedTier) Menjadi Penyokong dengan Codex Coin';
  }

  @override
  String get codexTarziYorumlar => 'Komen Gaya Codex';

  @override
  String get uyariDallananHikayelerYazmak =>
      'Amaran: Menulis cerita bercabang memerlukan tumpuan dan perancangan yang serius. Ia adalah spesies yang sangat sukar. Disyorkan hanya untuk penulis berpengalaman.';

  @override
  String get okumaEkranindaAracCubugundaki =>
      'Anda boleh menghidupkan mod Membaca lantang dengan mengklik ikon pembesar suara dalam bar alat pada skrin bacaan. Apl membaca bahagian itu dengan kuat kepada anda. Anda boleh melaraskan kelajuan dan kelantangan bacaan. Kemajuan anda disimpan secara automatik.';

  @override
  String get kategoriOlustur => 'Buat Kategori';

  @override
  String get premiumexpirydate => 'premiumExpiryDate';

  @override
  String get premiumSubscriptionProductNot =>
      'Produk langganan premium tidak ditemui';

  @override
  String get buOzellikSuAn =>
      'Ciri ini dilumpuhkan pada masa ini oleh pentadbir.';

  @override
  String get premiumBenefits => 'Faedah Premium';

  @override
  String get katiliSimdiAnladim => 'Saya faham pembunuh itu sekarang';

  @override
  String get gemiSeniFarkEtti =>
      'Kapal itu perasan awak! Anda bersatu semula dengan keluarga dan rumah anda dengan selamat.';

  @override
  String get onceki => 'Sebelumnya';

  @override
  String get satirAraligi => 'Jarak Garisan';

  @override
  String get str0Bolum => '] ?? 0 Bahagian';

  @override
  String get butonunaTiklayarakKullaniciAdinizi =>
      'Anda boleh mengemas kini nama pengguna, biografi, profil dan foto muka depan anda dengan mengklik butang.';

  @override
  String baslatmaHatasiE(Object e) {
    return 'Ralat permulaan: $e';
  }

  @override
  String satinAlmalarGeriYuklenemedi(Object e) {
    return 'Pembelian tidak dapat dipulihkan: $e';
  }

  @override
  String get guncellendi => 'dikemas kini';

  @override
  String get ozetBlurb => 'RINGKASAN / BLURB';

  @override
  String get henuzAktifVeyaKayitli =>
      'Tiada pengumuman aktif atau berdaftar lagi';

  @override
  String get codexAiHikayeKarakterleriyle =>
      'Codex AI membolehkan anda mempunyai sembang dikuasakan AI dengan watak cerita. Model AI berfungsi secara langsung pada peranti anda (Codex AI 2B), tidak memerlukan internet dan data anda tidak meninggalkan peranti anda. Anda boleh mengakses sembang watak dari halaman butiran cerita.';

  @override
  String get gencKizEdebiyati => 'Sastera Gadis Muda';

  @override
  String get coinbalance => 'coinBalance';

  @override
  String sesliBolumtitlecontrollertextformattedtime(
      Object formattedTime, Object titleController) {
    return 'Bahagian Audio: $titleController.text ($titleController)';
  }

  @override
  String get tumunuGor => 'Lihat Semua >';

  @override
  String get bilgiler => 'MAKLUMAT';

  @override
  String get aksam => 'petang';

  @override
  String get sifreSifirlamaBaglantisiAlmak =>
      'Masukkan alamat e-mel anda untuk menerima pautan tetapan semula kata laluan.';

  @override
  String bolumlerChapterslength(int count) {
    return 'Bab ($count.panjang)';
  }

  @override
  String get bilinmiyor => 'TIDAK DIKENALI';

  @override
  String get okuyucuKitleniziEtkilesimleriVe =>
      'Periksa jumlah pembaca, interaksi dan carta pertumbuhan cerita anda.';

  @override
  String get kaydirarakHikayeKesfet => 'Temui Cerita dengan Meleret';

  @override
  String get dil => 'BAHASA *';

  @override
  String audioSetupHatasiE(Object e) {
    return 'Ralat persediaan audio: $e';
  }

  @override
  String get estetikOkumaTemalari => 'Tema Bacaan Estetik';

  @override
  String paylasiminaYorumYaptiCommenttext(Object commentText) {
    return '] mengulas pada siarannya: $commentText';
  }

  @override
  String get edebiyatinVeHayalGucunun => 'Dunia Digital Sastera dan Imaginasi';

  @override
  String get vitrinIcerik => 'TAYANGAN & KANDUNGAN';

  @override
  String sesliBolumChaptertitle(Object chapterTitle) {
    return 'Episod Audio: $chapterTitle ??';
  }

  @override
  String get yonetimMenusu => 'MENU PENGURUSAN';

  @override
  String get ozelKoleksiyonlar => 'Koleksi Istimewa';

  @override
  String isprofilesetupdoneprofiledata(Object profileData) {
    return '- isProfileSetupDone=$profileData![';
  }

  @override
  String get etiketYazipEnter => 'Taip teg dan Enter';

  @override
  String badgeResetHatasiE(Object e) {
    return 'Ralat tetapan semula lencana: $e';
  }

  @override
  String storytitleYeniBolum(Object storyTitle) {
    return '$storyTitle - Bab Baharu!';
  }

  @override
  String get characterThoughts => 'PEMIKIRAN PERWATAKAN';

  @override
  String get userprofilepic => 'userProfilePic';

  @override
  String currentindex1Bolum(Object currentIndex) {
    return '$currentIndex + 1. BAB';
  }

  @override
  String hataOlustu(String error) {
    return 'Ralat berlaku: $error';
  }

  @override
  String authornameTartismasiCodex(Object authorName) {
    return '$authorName Perbincangan - Codex';
  }

  @override
  String get fiyatUsd => 'Harga (\$ USD)';

  @override
  String get gunBatimi => 'matahari terbenam';

  @override
  String get netKazanc => 'Pendapatan Bersih';

  @override
  String get onceAnalizEderim => 'Saya menganalisis dahulu';

  @override
  String get kapiCalma => 'Mengetuk Pintu';

  @override
  String get butunKapilarKapandigindaPencerelerden =>
      'Apabila semua pintu ditutup, bintang mula bersinar melalui tingkap.';

  @override
  String get besttigungsemailErneutGesendetBitte =>
      'Bestätigungs-E-Mail erneut gesendet. Bitte überprüfen Sie Ihren Posteingang.';

  @override
  String get str45Yas => 'Umur 45+';

  @override
  String get bakiyeniziTakipEdinVe =>
      'Jejaki baki anda dan uruskan permintaan pembayaran anda.';

  @override
  String get kapagiDegistir => 'Gantikan Penutup';

  @override
  String appleGirisHatasiE1(Object e) {
    return 'Ralat Log Masuk Apple: $e';
  }

  @override
  String errorSavingCompleteProfile(Object e) {
    return 'Ralat menyimpan profil lengkap: $e';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningAuthscreen =>
      '🎨 [DIAGNOSTIK] ProfileCheckWrapper -> Mengembalikan AuthScreen';

  @override
  String get abonelereOzelAvantajlar => 'Kelebihan Khas untuk Pelanggan:';

  @override
  String get cinsiyetDagilimi => 'AGIHAN JANTINA';

  @override
  String get yorumlardaVeProfildeParlayan =>
      '💎 Lencana Bos Istimewa yang bersinar dalam komen dan profil';

  @override
  String playerDisposeHatasiE(Object e) {
    return 'Ralat pelupusan pemain: $e';
  }

  @override
  String get youCanCreateReading =>
      'Anda boleh membuat senarai bacaan daripada profil anda atau bahagian Teroka. Bina koleksi bertema untuk dikongsi dengan pengguna lain (mis.,';

  @override
  String editorYuklemeHatasiE(Object e) {
    return 'Ralat memuatkan editor: $e';
  }

  @override
  String get yazarStudyosu => 'Studio Penulis';

  @override
  String get verilerinizinNasilIslendigiHakkinda =>
      'Ketahui tentang cara data anda diproses.';

  @override
  String get yoneticiPaneliCodex => 'Panel Pentadbiran - Codex';

  @override
  String get aliciBulunamadi => 'Pembeli tidak ditemui';

  @override
  String get buHikayeyiVeDiger =>
      'Untuk membaca cerita ini dan bab lain, sila log masuk ke akaun Codex anda.';

  @override
  String get hikayeSayfasindaki => '👑 Pada halaman cerita';

  @override
  String get epostaniziDogrulayin => 'Sahkan E-mel Anda';

  @override
  String get yanitAlinamadi => 'Tiada maklum balas diterima.';

  @override
  String paylasimHatasiE(Object e) {
    return 'Ralat perkongsian: $e';
  }

  @override
  String get abonelikAyarlariniYonet => 'Urus Tetapan Langganan';

  @override
  String bolumI1(Object i) {
    return 'Bahagian $i+1';
  }

  @override
  String get sohbetMotoruBaslatilamadiLutfen =>
      'Enjin sembang gagal dihidupkan. Sila cuba lagi dengan menutup dan membuka aplikasi.';

  @override
  String
      profilecheckwrapperDebugProviderdatacurrentuserproviderdatamappPprovideridtolist(
          Object currentUser) {
    return '🔍 ProfileCheckWrapper Debug: providerData=$currentUser?.providerData.map((p) => p.providerId).toList()';
  }

  @override
  String get codexPremiumAylikAbonelik =>
      'Codex Premium menyediakan faedah berikut dengan langganan bulanan:\\n\\n• Pengalaman tanpa iklan\\n• 45 Codex Coins setiap bulan\\n• Lencana premium istimewa pada profil dan ulasan anda\\n\\nLangganan diurus melalui Google Play.';

  @override
  String get emailDeVerificacoReenviado =>
      'Verificação reenviado e-mel. Verifique sua caixa de entrada.';

  @override
  String get francais => 'frençais';

  @override
  String get yetersizCodexCoinBakiyesi => 'Baki syiling Codex tidak mencukupi.';

  @override
  String get bolumdekiDigerOkurlar => 'Pembaca Lain di Bahagian';

  @override
  String get kategorisiz => 'Tidak dikategorikan';

  @override
  String get yasGruplari => 'GOLONGAN UMUR';

  @override
  String get monthlySubscriptionFeeCodex =>
      'Yuran Langganan Bulanan (Codex Coin):';

  @override
  String get isaret => 'tanda';

  @override
  String get parazitFiltresi => 'Penapis Bunyi';

  @override
  String paragrafIndex1(int index) {
    return 'Perenggan #$index';
  }

  @override
  String get wennSieDieEmail =>
      'Wenn Sie die E-Mail nicht in Ihrem Posteingang sehen, überprüfen Sie bitte Ihren **Spam/Junk-Ordner**.';

  @override
  String get dengeliAkis => '🟢 Aliran Seimbang';

  @override
  String get okumaEkranindaBirMetin =>
      'Pada skrin bacaan, pilih sekeping teks dengan menekannya lama, kemudian';

  @override
  String get hikayeDetaySayfasindakiIndirme =>
      'Anda boleh menyimpan cerita ke peranti anda dengan mengklik butang muat turun pada halaman butiran cerita. Cerita yang dimuat turun boleh dibaca tanpa sambungan internet. Anda boleh mengakses semua cerita yang telah anda muat turun daripada tab Perpustakaan > Muat Turun.';

  @override
  String takipAkisiHatasiE(Object e) {
    return 'Ralat Ikuti Strim: $e';
  }

  @override
  String get durumuAnalizEdipNeden =>
      'Saya menganalisis keadaan dan cuba memahami sebabnya';

  @override
  String get ilkYorumuSenYaz => 'Jadilah yang pertama untuk mengulas! ✨';

  @override
  String get erisimi => 'akses';

  @override
  String get codexcoins => 'codexCoins';

  @override
  String authDurumuKontrolHatasi(Object e) {
    return 'Ralat semakan status pengesahan: $e';
  }

  @override
  String get eBasin => 'Tekan .';

  @override
  String get kaydetVeUygula => 'SIMPAN DAN APPLY';

  @override
  String commentcountYorum(Object comentarioContar, Object commentCount) {
    return '$commentCount Komen';
  }

  @override
  String get biyografiHakkimda => 'Biografi / Tentang Saya';

  @override
  String get kararlilikVeGuc => 'Keazaman dan kekuatan';

  @override
  String get hikayeyiErkenAsamadaDestekle =>
      'Sokong cerita pada peringkat awal dan dapatkan keistimewaan istimewa!';

  @override
  String get characteranalysis => 'Analisis watak';

  @override
  String get edebiEstetikYaziTipleri => 'Font Sastera & Estetik';

  @override
  String paragraphsidxviews(Object idx) {
    return 'perenggan.$idx.pandangan';
  }

  @override
  String averagereadingtimeminutestostringasfixed1DakikaKullanici(
      Object averageReadingTimeMinutes) {
    return '$averageReadingTimeMinutes.toStringAsFixed(1) Minit / Pengguna';
  }

  @override
  String get ispanyolcaEspaol => '🇪🇸 Bahasa Sepanyol (Español)';

  @override
  String get pasif => 'PASIF';

  @override
  String get studyodanCik => 'Tinggalkan Studio?';

  @override
  String get hedefKitleyiSecin => 'Pilih khalayak sasaran';

  @override
  String get yuzlesirimDogrudanKonusurum =>
      'Saya berdepan, saya bercakap terus';

  @override
  String selectedcategorystorieslengthSonuc(
      Object selectedCategory, Object stories) {
    return '$selectedCategory ($selectedCategory.keputusan panjang)';
  }

  @override
  String get takipEdiliyor => 'DIIKUTI';

  @override
  String get premiumAvantajlari => 'Faedah Premium';

  @override
  String get isaretledigimizYerlereDokunarakHemen =>
      'Anda boleh mula menulis dengan segera dengan menyentuh tempat yang kami tandai!';

  @override
  String get isminiSuAnGeri =>
      'Anda boleh mendapatkan semula nama anda sekarang.';

  @override
  String formatcountlikesBegeni(Object formatCount) {
    return '$formatCount(suka) Suka';
  }

  @override
  String get henuzYeniBirAktivite => 'Belum ada aktiviti baru.';

  @override
  String get str3544Yas => '35 - 44 Tahun';

  @override
  String get francais1 => '🇫🇷Français';

  @override
  String get bolumleriniziDuzenliAraliklarlaYayinlamak =>
      'Menerbitkan bab anda dengan kerap dan membalas komen pembaca anda meningkatkan kadar penemuan cerita anda sebanyak 60%.';

  @override
  String get gecersizDugum => 'Nod Tidak Sah!';

  @override
  String get okuyucuSayfasi => 'Halaman Pembaca';

  @override
  String cacheClearallErrorE(Object e) {
    return '❌ Cache kosongkanSemua ralat: $e';
  }

  @override
  String get isprofilesetupdone => 'isProfileSetupDone';

  @override
  String get kategoriyiYenidenAdlandir => 'Namakan semula Kategori';

  @override
  String get dogrulamaEpostasiTekrarGonder => 'Hantar semula E-mel Pengesahan';

  @override
  String get authorispremium => 'authorIsPremium';

  @override
  String get llBeDirectedTo => 'akan diarahkan ke Kedai Syiling.';

  @override
  String get yoneticiPaneliYalnizcaSistem =>
      'Panel pentadbir hanya tersedia untuk pentadbir sistem. Anda tidak mempunyai kebenaran untuk mengakses halaman ini.';

  @override
  String kullaniciPostlariGetirmeHatasi(Object e) {
    return 'Ralat Mengambil Siaran Pengguna: $e';
  }

  @override
  String diffindays365YilOnce(Object diff) {
    return '$diff.inDays ~/ 365 tahun yang lalu';
  }

  @override
  String get paragraphindex => 'perengganIndex';

  @override
  String get yeniPaketEkle => 'Tambah Pakej Baru';

  @override
  String get coin => 'syiling';

  @override
  String get hikayelerinEnCarpiciAlintilarini =>
      'Tonton & dengar petikan dan treler audio yang paling menarik bagi cerita dalam format gulungan.';

  @override
  String authornameYeniBirHikaye(Object authorName, Object storyTitle) {
    return '$authorName menerbitkan cerita baharu: $authorName';
  }

  @override
  String get buycoins => 'beli Syiling';

  @override
  String get henriFrancais => 'Henri (Français)';

  @override
  String get sistemYonetimDenetlemeIstasyonu =>
      'Stesen Pengurusan & Kawalan Sistem';

  @override
  String get hikayeBulunamadi => 'Tiada cerita ditemui.';

  @override
  String get italyancaIt => 'Itali (IT)';

  @override
  String revenueTipYourConversion(Object conversionRate) {
    return 'Petua Hasil: Kadar penukaran anda ialah $conversionRate.toStringAsFixed(1)%! Pertimbangkan untuk melaraskan harga bab daripada 5 kepada 8 Syiling untuk meningkatkan pendapatan bersih hampir 60%.';
  }

  @override
  String get karakterAdiYazipEnter => 'Taip nama aksara dan Enter';

  @override
  String get arapca => '🇸🇦 Arab (العربية)';

  @override
  String tumBolumleriPriceCoin(Object price) {
    return 'Adakah anda mahu membuka kunci semua bab dengan syiling $price? (Diskaun 20%!)';
  }

  @override
  String get yazarlikStudyosuCodex => 'Studio Penulisan - Codex';

  @override
  String sifreOlusturulamadiE(Object e) {
    return 'Tidak dapat mencipta kata laluan: $e';
  }

  @override
  String chapterpriceCoinBolum(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice Syiling / Bab';
  }

  @override
  String get bildirimlerCodex => 'Pemberitahuan - Codex';

  @override
  String get okumaModuTercihi => 'KEUTAMAAN MOD MEMBACA';

  @override
  String get ilkBolumeTiklaVe =>
      'Klik pada bab pertama dan mula menceritakan kisah anda.';

  @override
  String get istatistik => 'STATISTIK';

  @override
  String get suresiDoldu => 'TAMAT TEMPOH';

  @override
  String get epostaGonder => 'Hantar E-mel';

  @override
  String get newProfileFrameUnlocked =>
      'Bingkai profil baharu dibuka kuncinya!';

  @override
  String get coinMagazasiCodex => 'Kedai Syiling - Codex';

  @override
  String selectedcollectionslengthKoleksiyonaEklendi(
      Object selectedCollections) {
    return '$selectedCollections.panjang ditambahkan pada koleksi';
  }

  @override
  String get sistemDuyurusu => 'Pengumuman Sistem';

  @override
  String get hikayeOzeti => 'RINGKASAN CERITA';

  @override
  String get spirituel => 'rohaniah';

  @override
  String get herAyHesabinizaOtomatik =>
      '45 Codex Syiling ditambahkan secara automatik pada akaun anda setiap bulan.';

  @override
  String get henuzCody => 'Cody lagi';

  @override
  String get sagUstMenudekiCekmece =>
      'Daripada menu laci di menu atas sebelah kanan';

  @override
  String get oGeceSokakLambalari =>
      'Lampu jalan tidak pernah padam malam itu. Tetapi kegelapan itu lebih tajam daripada sebelumnya. Saya tidak tahu apa yang sedang menunggu saya...';

  @override
  String get ingilizceEnglish => '🇬🇧 Bahasa Inggeris';

  @override
  String get goToProfileSettings1 =>
      'Pergi ke Profil > Tetapan > Pengurusan Akaun untuk memadamkan akaun anda secara kekal. Pengesahan kata laluan diperlukan. Tindakan ini tidak boleh dibuat asal dan akan mengalih keluar semua cerita, ulasan dan data anda secara kekal.';

  @override
  String get birDildeYazinTek =>
      'Tulis dalam satu bahasa dan ia akan diterjemahkan secara automatik ke dalam semua bahasa dengan satu klik.';

  @override
  String get yourPremiumMembershipIs => 'Keahlian premium anda aktif!';

  @override
  String
      diagnosticProfilecheckwrapperbuildUseruseruidisprofileloadedisprofileloaded(
          Object isProfileLoaded, Object user, Object usuario, Object utente) {
    return '🎨 [DIAGNOSTIK] ProfileCheckWrapper.build: user=$user?.uid, _isProfileLoaded=$user';
  }

  @override
  String profilResmiSecmeHatasi(Object e) {
    return 'Ralat pemilihan gambar profil: $e';
  }

  @override
  String get editorunSeckileri => 'Pilihan Editor';

  @override
  String get begeniOrani => 'Suka Kadar';

  @override
  String get someChaptersInOriginal =>
      'Beberapa bab dalam cerita siri Asal mungkin dikunci. Anda boleh membuka kuncinya dengan membelanjakan syiling. Apabila anda mengetik bab yang dikunci, jumlah syiling yang diperlukan dipaparkan. Jika anda tidak';

  @override
  String get kaderiniSec => 'PILIH TAKDIR ANDA';

  @override
  String bildirimKaydetmeHatasiE(Object e) {
    return 'Ralat simpan pemberitahuan: $e';
  }

  @override
  String get yazarBulunamadi => 'Pengarang tidak ditemui.';

  @override
  String get diplomatikBirSekildeCozum =>
      'Saya akan mencari penyelesaian secara diplomatik';

  @override
  String userProfileSyncError(Object e) {
    return '❌ Ralat penyegerakan profil pengguna: $e';
  }

  @override
  String get hizliEmojiEkle => 'Tambah Emoji Pantas:';

  @override
  String get latestversion => 'Versi terkini';

  @override
  String get buKanalUygulamaIci =>
      'Saluran ini adalah untuk makluman dalam apl.';

  @override
  String get kilicDogrudanVeGuclu => 'Pedang — langsung dan berkuasa';

  @override
  String errorLoadingUserProfile(Object e) {
    return '❌ Ralat memuatkan profil pengguna: $e';
  }

  @override
  String get suresiz => 'selama-lamanya';

  @override
  String get duyurular => 'PENGUMUMAN';

  @override
  String get bilinmeyenYazar => 'Pengarang Tidak Dikenali';

  @override
  String get profilSayfanizdanVeyaKesfet =>
      'Anda boleh membuat senarai bacaan daripada halaman profil anda atau bahagian Teroka. Anda boleh menyediakan senarai tematik dan berkongsinya dengan pengguna lain (cth.';

  @override
  String get gizliSehir => 'Bandar Rahsia';

  @override
  String get toUpdateYourUsername =>
      'untuk mengemas kini nama pengguna, bio, foto profil dan imej muka depan anda.';

  @override
  String calculatedpriceperchapterwithdiscountCoin(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount Syiling';
  }

  @override
  String get agaclarinArasindanGelenTuhaf =>
      'Bunyi pelik yang datang dari pokok menakutkan anda. Apa yang anda akan lakukan?';

  @override
  String get kesfetCodex => 'Temui - Codex';

  @override
  String get cevriliyor => 'Menterjemah...';

  @override
  String rawcoinsearnedCoins(Object rawCoins, Object rawCoinsEarned,
      Object rawCoinsMoedas, Object rawCoinsVerdiente) {
    return '$rawCoinsEarned Syiling';
  }

  @override
  String fiyatCurrencysym1(String currencySym) {
    return 'Harga ($currencySym)';
  }

  @override
  String get grossCoins => 'syiling kasar';

  @override
  String get linkDeRedefinicoEnviado =>
      'Pautan definição enviado untuk e-mel. Sahkan atau spam.';

  @override
  String get sevdikleriyleHuzurluBirYasamla =>
      'Kehidupan yang damai bersama orang tersayang';

  @override
  String get immersifKaydirma => 'Anjakan Imersif';

  @override
  String get platformPayi30 => 'Bahagian Platform (30%)';

  @override
  String vcurrentversionVlatestversion(
      String currentVersion, String latestVersion) {
    return 'v$currentVersion → v$currentVersion';
  }

  @override
  String l10nfirstappearanceFirstappearance(
      Object firstAppearance, Object l10n) {
    return '$l10n.firstPenampilan: $l10n';
  }

  @override
  String get issizSahil => 'Pantai Terpencil';

  @override
  String profilepiccurrentuserid(Object currentUserId) {
    return 'profile_pic_$currentUserId';
  }

  @override
  String get kagit => '📄 Kertas';

  @override
  String get ozetHizliAksiyon => 'Ringkasan & Tindakan Pantas';

  @override
  String get profilEkraninizda => 'Pada skrin profil anda';

  @override
  String get enCokBegeniAlan => 'PENULIS PALING SUKA';

  @override
  String hivecacheservicekeyprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyProfile$HiveCacheService';
  }

  @override
  String get topluMesaj => 'Mesej Pukal';

  @override
  String get ask => '#cinta';

  @override
  String titleYonetCodex(Object title, Object titolo) {
    return '$title - Urus - Codex';
  }

  @override
  String get silindi => ']!) (Dipadamkan)';

  @override
  String get etkilesim => 'INTERAKSI';

  @override
  String valtrimKesfetCodex(Object val) {
    return '$val.trim() - Discover - Codex';
  }

  @override
  String get matchprofile => 'matchProfile';

  @override
  String get yayinlanmisBirHikayenizBulunmuyor =>
      'Anda tidak mempunyai cerita yang diterbitkan. Cody juga secara bebas';

  @override
  String get butonunuKullanarakDilediginizYazari =>
      'Anda boleh menjemput mana-mana pengarang yang anda mahu dengan menggunakan butang.';

  @override
  String get platformOzeti => 'RINGKASAN PLATFORM';

  @override
  String get sessizOkumaOdasiSilent => 'Bilik Bacaan Senyap (Silent Lounge)';

  @override
  String merhabaBenCharacternameBu(Object characterName) {
    return 'Helo, saya $characterName. Ini suara saya.';
  }

  @override
  String get profilAyarlarDilBolumunden =>
      'Anda boleh menukar bahasa aplikasi antara bahasa Turki, Inggeris atau bahasa lain yang disokong dalam bahagian Profil > Tetapan > Bahasa.';

  @override
  String get kesifAkisi => 'Aliran Penemuan';

  @override
  String get str14GunlukOkumaGrafigi => 'Carta Bacaan 14 Hari';

  @override
  String get marsGunlukleri => 'Mars Chronicles';

  @override
  String get ruscaRu => 'Rusia (RU)';

  @override
  String get str2534Yas => '25 - 34 Tahun';

  @override
  String get sikSorulanSorular => 'Soalan Lazim';

  @override
  String get sicakKumlarVeUcsuz =>
      'Pasir hangat dan laut yang tidak berkesudahan... Terdapat bayang di kaki langit.';

  @override
  String get toplamOkunma => 'Jumlah Bacaan';

  @override
  String genderprofiledata(Object profileData) {
    return '- jantina=$profileData![';
  }

  @override
  String get yazaraAboneOlabilmekIcin =>
      'Untuk melanggan pengarang, sila langgan melalui aplikasi mudah alih Codex.';

  @override
  String get tiktokKullaniciAdi => 'Nama Pengguna TikTok';

  @override
  String get kapali => 'tertutup';

  @override
  String get kapakResmiIcin169 =>
      'Untuk imej muka depan, adalah disyorkan agar anda memilih imej resolusi tinggi dengan nisbah 16:9 (Skrin Lebar) (Cth: 1920x1080px).';

  @override
  String get emelKadin => 'Emel (Perempuan)';

  @override
  String get esyazar => 'Pengarang Bersama';

  @override
  String get profilepic => 'profilePic';

  @override
  String failedToUpdateUser(Object e) {
    return 'Gagal mengemas kini kaunter pengguna dalam CompleteProfileScreen: $e';
  }

  @override
  String get onYourProfileScreen => 'Pada skrin profil anda, ketik';

  @override
  String akisOnerisiOkurlarinCompletionrate(
      Object completion,
      Object completionPercentuale,
      Object completionRate,
      Object completionTasa,
      Object completionTaux,
      Object completionTaxa) {
    return 'Syor Penstriman: %$completionRate pembaca membaca buku hingga tamat. Anda boleh mengukuhkan kadar cliffhanger (unsur rasa ingin tahu) dalam bab pertama.';
  }

  @override
  String get yeniEklenenler => 'Baru Ditambah';

  @override
  String get insiraSeuEmailPara =>
      'Sila masukkan e-mel untuk menerima pautan definição.';

  @override
  String get authorsCanConvertA =>
      'Pengarang boleh menukar bahagian hasil syiling daripada bab terkunci mereka kepada wang sebenar. Dalam skrin Wallet anda, anda boleh melihat pendapatan kasar, potongan cukai dan pendapatan bersih anda. Sebaik sahaja anda mencapai ambang minimum, anda boleh menyerahkan permintaan pengeluaran.';

  @override
  String get enCokYorumAlan => 'PENULIS YANG MEMPUNYAI KOMEN TERBANYAK';

  @override
  String get abonelik => 'LANGGANAN';

  @override
  String get tekrarGonderSecondss => 'Hantar semula (saat)';

  @override
  String get appleAppStoreGuvenli =>
      'Pembayaran Selamat Apple App Store (StoreKit)';

  @override
  String get cince => '🇨🇳 Cina (中文)';

  @override
  String tebriklerWidgetstorytitleHikayesininResmi(Object widget) {
    return 'tahniah! Anda telah menjadi Pelabur Malaikat rasmi $widget.storyTitle!';
  }

  @override
  String get okumakIcinGirisYapin => 'Log masuk untuk Baca';

  @override
  String get yayindanAl => 'Dapatkan semula';

  @override
  String get oglu => 'nak';

  @override
  String get stratejikOyunlarOynarim => 'Saya bermain permainan strategik';

  @override
  String tokenHatasiE(Object e) {
    return 'Ralat token: $e';
  }

  @override
  String coins(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get herKarakterIcinFarkli =>
      'Pilih suara yang berbeza untuk setiap watak. Semasa membaca TTS, dialog akan dibaca secara automatik dengan suara berpasangan.';

  @override
  String get kizi => 'anak perempuan';

  @override
  String get hazirDegradeTemalari => 'Tema Kecerunan Sedia';

  @override
  String paragraphslengthParagraf(Object paragraphs) {
    return '$paragraphs.perenggan panjang';
  }

  @override
  String kutuphaneIslemiHatasiE(Object e) {
    return 'Ralat pengendalian perpustakaan: $e';
  }

  @override
  String get ayarlarCodex => 'Tetapan - Codex';

  @override
  String get eYukselterekNetGelirinizi =>
      'Tingkatkan pendapatan bersih anda sebanyak 60% dengan meningkatkan';

  @override
  String get telifSecin => 'Pilih hak cipta';

  @override
  String get anaKategori => 'Kategori Utama';

  @override
  String l10nmarathonwords(Object l10n) {
    return '$l10n.perkataan maraton';
  }

  @override
  String get ornekYeniBolumlere1 =>
      'Contoh: Akses awal 1 minggu kepada episod baharu, hak untuk menamakan watak...';

  @override
  String kurCekmeHatasiE(Object e) {
    return 'Ralat pengeluaran kadar pertukaran: $e';
  }

  @override
  String platformHatasiMuzikE(Object e) {
    return 'Ralat platform (muzik): $e';
  }

  @override
  String get profilecheckwrapperInitializationTimedOut =>
      '⏳ ProfileCheckWrapper: permulaan tamat masa selepas 15s';

  @override
  String get seceneginiKullaninEngellediginizKullanicilar =>
      'Gunakan pilihan. Pengguna yang telah anda sekat boleh diurus dalam Tetapan > Pengguna Disekat.';

  @override
  String get okunmaOrani => 'Kadar Baca';

  @override
  String get brutKazanc => 'Pendapatan Kasar';

  @override
  String get amerikaBirlesikDevletleri => 'Amerika Syarikat';

  @override
  String get kullaniciAdinizi2Haftada =>
      'Anda boleh menukar nama pengguna anda setiap 2 minggu. Anda boleh mendapatkan semula nama lama anda dalam masa 2 minggu.';

  @override
  String get cormorantGaramond => 'Cormorant Garamond';

  @override
  String bildirimServisiHatasiE(Object e) {
    return 'Ralat perkhidmatan pemberitahuan: $e';
  }

  @override
  String get epostaBasariylaDogrulandi => 'E-mel berjaya disahkan!';

  @override
  String get kufur2 => 'mengumpat2';

  @override
  String get telifHakki => 'HAK CIPTA';

  @override
  String get konumSehir => 'Lokasi / Bandar';

  @override
  String get gorselYuklenemedi => 'Imej Gagal Dimuatkan';

  @override
  String get henuzYayinlanmisVeyaKayitli =>
      'Tiada episod dikeluarkan atau dirakam lagi';

  @override
  String completeprofilescreenCheckRequirementsFailed(Object e) {
    return '⏳ CompleteProfileScreen: semakan keperluan gagal atau tamat masa: $e';
  }

  @override
  String get tartismalarCodex => 'Perbincangan - Codex';

  @override
  String get yazarlikAraclari => 'ALAT MENULIS';

  @override
  String get kapi => 'pintu';

  @override
  String get birArkadasinSeniHayal =>
      'Seorang kawan mengecewakan anda. Apa sahaja yang anda lakukan?';

  @override
  String get okurunSecimineGoreVaracagi =>
      'Tulis 2 kesudahan berbeza bergantung pada pilihan pembaca.';

  @override
  String get coinSales => 'Syiling & Jualan';

  @override
  String get ucretsizEser => 'Kerja Percuma';

  @override
  String hataOlustuE1(Object e) {
    return 'Ralat berlaku: $e';
  }

  @override
  String get dahaSonraTekrarGorusmek => 'Jumpa lagi nanti! 👋';

  @override
  String get iletisim => 'Kenalan';

  @override
  String fotografYuklemeHatasiE(Object e) {
    return 'Ralat muat naik foto: $e';
  }

  @override
  String get telifHakkiLisansi => 'Lesen Hak Cipta';

  @override
  String get muzikBittiVeDurdu => 'Muzik tamat dan berhenti.';

  @override
  String get altMenudeki => 'Dalam submenu';

  @override
  String heropremiumstoryid(Object historia, Object storia, Object story) {
    return 'hero_premium_$story.id';
  }

  @override
  String get linkZumZurucksetzenAn =>
      'Paut zum Zurücksetzen dengan e-mel yang dihantar. Bitte Spam-Ordner prüfen.';

  @override
  String get bilinmeyenKullanici => 'Pengguna Tidak Diketahui';

  @override
  String get seninleEtkilesimeGecti => 'berinteraksi dengan anda';

  @override
  String tarihformatdatedata1(Object formatDate) {
    return 'TARIKH: $formatDate(data[';
  }

  @override
  String get str1317Yas => '13 - 17 Tahun';

  @override
  String get butonunaTiklayarakHikayeyiKutuphanenize =>
      'Anda boleh menambah cerita pada pustaka anda dengan mengklik butang. Pustaka anda terdiri daripada dua bahagian: Senarai Bacaan (cerita yang telah anda simpan) dan Muat Turun (cerita yang telah anda muat turun untuk bacaan luar talian).';

  @override
  String get paraCekmeTalepleri => 'Permintaan Pengeluaran';

  @override
  String get silver1 => 'Perak';

  @override
  String get basliksiz => 'TAK BERTAJUK';

  @override
  String get enCokBegenilenler => 'PALING SUKA';

  @override
  String magazaHatasiResponseerror(Object response) {
    return 'Ralat kedai: $response.error';
  }

  @override
  String get tanitimlar => '🎬 Promosi';

  @override
  String get ortakYazarAraEkle => 'Cari & Tambah Pengarang Bersama';

  @override
  String get yazarlikStudyosu => 'Studio Penulisan';

  @override
  String get durumuDiplomatikCozmeyeCalisirim =>
      'Saya akan cuba menyelesaikan keadaan secara diplomatik.';

  @override
  String get ozelLinkBasligi => 'Tajuk Pautan Tersuai';

  @override
  String get okuyucuReaksiyonlariDuygu => 'REAKSI PEMBACA (EMOSI)';

  @override
  String profileInitErrorE(Object e) {
    return 'Ralat init profil: $e';
  }

  @override
  String get sponsorlukIslemiTamamlanamadiYetersiz =>
      'Proses penajaan tidak dapat diselesaikan. Mungkin ada dana yang tidak mencukupi.';

  @override
  String get hikayeyiYayinla => 'Terbitkan Cerita';

  @override
  String durdurmaHatasiE(Object e) {
    return 'Hentikan ralat: $e';
  }

  @override
  String get yazarTavsiyesi => 'Cadangan Pengarang';

  @override
  String get henuzBirOrtakYazar => 'Tiada pengarang bersama telah ditambahkan.';

  @override
  String get abonelikAppStoreUzerinden =>
      'Langganan diuruskan melalui App Store. Ia akan diperbaharui secara automatik melainkan dibatalkan sekurang-kurangnya 24 jam sebelum tarikh tamat tempoh.';

  @override
  String get maraton => 'maraton';

  @override
  String get characterdescription => 'watakPenerangan';

  @override
  String get karakterEskiSatoyaGirmeli =>
      'Patutkah watak itu memasuki istana lama atau melarikan diri ke dalam hutan?';

  @override
  String get ilkMesajiGondererekSohbeti =>
      'Mulakan perbualan dengan menghantar mesej pertama!';

  @override
  String get uykudanOnceSurukleyiciGizem =>
      'Cerita misteri & thriller yang mengasyikkan sebelum tidur';

  @override
  String get yayinlananHikayeler => 'Cerita yang Diterbitkan';

  @override
  String get newprofileimage => 'newProfileImage';

  @override
  String adimcurrentstep13(Object currentStep) {
    return 'Langkah $currentStep + 1 / 3';
  }

  @override
  String get seceneginiKullaninAlintinizHikaye =>
      'Gunakan pilihan. Petikan anda akan dibuat sebagai visual yang bergaya dengan kulit cerita dan anda boleh berkongsinya di media sosial.';

  @override
  String get cokDilliDuyuruSistemi => 'Sistem Pengumuman Berbilang Bahasa';

  @override
  String get okumaDeneyiminiziBirUst =>
      'Bawa pengalaman membaca anda ke peringkat seterusnya';

  @override
  String storiesHikayefmtfollowersTakipci(Object fmt, Object stories) {
    return '$stories Cerita • $stories(pengikut) Pengikut';
  }

  @override
  String get hizliAtlanan => '⚡ Langkau Cepat';

  @override
  String get profilCodex => 'Profil - Codex';

  @override
  String get estetikOkumaTemalariPastel => 'Tema Bacaan Estetik & Mod Pastel';

  @override
  String usernameprofiledata(Object profileData) {
    return '- nama pengguna=$profileData![';
  }

  @override
  String get eserUcretlendirmeAyarlari => 'Tetapan Harga Kerja';

  @override
  String get askinBinbirTonu => 'Seribu Warna Cinta';

  @override
  String get fransizcaFr => 'Perancis (FR)';

  @override
  String get kaldir => 'Alih keluar';

  @override
  String selectedlanguageVitrindekiKitapSayisi(String lang, int count) {
    return '[$lang] Pameran: $lang / 5';
  }

  @override
  String get premiumprovider => 'premiumProvider';

  @override
  String get secenekA => 'Pilihan A';

  @override
  String get incele => 'Semakan';

  @override
  String get enviamosUmLinkDe =>
      'Enviamos um pautan de verificação untuk e-mel. Sahkan dengan memasukkan data (entah pasta spam) dan klik tiada pautan.';

  @override
  String get tartismalarToplulukUyelerininHikayeler =>
      'Perbincangan ialah kawasan forum di mana ahli komuniti boleh menyiarkan tentang cerita atau topik umum. Anda boleh membuat siaran, mengulas, suka dan menyertai siaran orang lain.';

  @override
  String get haftaninEnIyileri => 'TERBAIK MINGGU';

  @override
  String get acikTema => 'Buka Tema';

  @override
  String get turkiye => 'Turki';

  @override
  String get sesli => 'KUAT';

  @override
  String get tuzagaDustugunuSanmistinAma =>
      'Anda fikir anda terperangkap, tetapi anda mendapati diri anda berada di bandar bawah tanah yang maju...';

  @override
  String get ispremiumonly => 'adalahPremiumSahaja';

  @override
  String get enAktifAksam => 'Paling Aktif: Petang';

  @override
  String get gezinmekIcinYonTuslari =>
      'Kekunci Anak Panah / Bar Ruang untuk Navigasi';

  @override
  String get narrationBasariylaYuklendi => 'Narasi berjaya dimuat naik!';

  @override
  String userprofilescurrentuseriddatetimenowmillisecondssinceepochjpg(
      Object DateTime, Object currentUserId_) {
    return 'profil_pengguna/$currentUserId_$currentUserId_.now().milisaatSejakEpoch.jpg';
  }

  @override
  String gorselSecmeHatasiE(Object e) {
    return 'Ralat pemilihan imej: $e';
  }

  @override
  String get topluSistemMesaji1 => 'MESEJ SISTEM PUKAL';

  @override
  String paragraphslastactiveparagraphdropoffs(Object lastActiveParagraph) {
    return 'perenggan.$lastActiveParagraph.dropOffs';
  }

  @override
  String get zamanyolculugu => 'TimeTravel';

  @override
  String configDinlemeHatasiE(Object e) {
    return 'Ralat mendengar konfigurasi: $e';
  }

  @override
  String markerEklendiformattimerecordingseconds(Object formatTime) {
    return 'Penanda ditambah: $formatTime(_recordingSeconds)';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningLoading =>
      '🎨 [DIAGNOSTIK] ProfileCheckWrapper -> Memulangan Perancah Memuatkan';

  @override
  String get kullaniciDilDagilimi => '🌐 AGIHAN BAHASA PENGGUNA';

  @override
  String get hikayeninBirSonrakiBolumunde =>
      'Apa yang berlaku seterusnya dalam cerita itu?';

  @override
  String get yazarAbonelikSistemineKatilip =>
      'Anda boleh menyertai sistem langganan pengarang dan menyerahkan permohonan anda untuk mendapatkan sokongan daripada pembaca anda. Permohonan anda akan disemak oleh pentadbir.';

  @override
  String get bagimsizCody => 'Cody bebas';

  @override
  String konumHatasiE(Object e) {
    return 'Ralat lokasi: $e';
  }

  @override
  String get isiHaritasiIcinHenuz =>
      'Tiada bahagian yang diterbitkan untuk peta haba lagi.';

  @override
  String get sifreSifirlamaBaglantisiEmail =>
      'Pautan tetapan semula kata laluan telah dihantar ke e-mel. Semak peti masuk dan folder spam anda.';

  @override
  String get yazmayaDevamEtmekIcin => 'Klik untuk terus menulis';

  @override
  String get yorumunuBegendi => 'menyukai komen anda.';

  @override
  String get studyoAraclari => 'Alatan Studio';

  @override
  String get karanlikYaklasiyorHazirlikliOlmalisin =>
      'Kegelapan akan datang, anda mesti bersedia.';

  @override
  String get turkce => '🇹🇷 Turki';

  @override
  String get yeniKoleksiyonOlustur => 'Buat Koleksi Baharu';

  @override
  String get tebriklerOrmaninDerinliklerindeKayip =>
      'tahniah! Anda menemui harta karun yang hilang jauh di dalam hutan dan menjadi kaya.';

  @override
  String get yazarAbonesi => 'PELANGGAN PENULIS';

  @override
  String get engellemekIstediginizKullanicininProfil =>
      'Pergi ke halaman profil pengguna yang anda ingin sekat dan dari menu';

  @override
  String get ozelLinkUrl => 'URL Pautan Tersuai';

  @override
  String kutuphaneKontrolHatasiE(Object e) {
    return 'Ralat semakan perpustakaan: $e';
  }

  @override
  String get str1Bolum1 => 'Bahagian 1';

  @override
  String get firebaseBaslatilamadiAuthAtlaniyor =>
      'Gagal memulakan Firebase - Melangkau Auth';

  @override
  String gonderiniAlintiladiContent(Object content) {
    return '] memetik siaran anda: $content';
  }

  @override
  String get arabulucuHerkesMutluOlsun =>
      'Pengantara - semoga semua orang gembira';

  @override
  String get turkceAhmetemel => 'Turki (Ahmet/Emel)';

  @override
  String get codexKullanimKosullariVe =>
      'Syarat penggunaan Codex dan garis panduan komuniti.';

  @override
  String get coinGelir => 'Syiling & Pendapatan';

  @override
  String get devamEtmekIcinRecord => 'Rakam\\untuk meneruskan.';

  @override
  String get hazirlaniyor => 'Bersiap sedia...';

  @override
  String get moderasyonBasvuru => 'MODERASI & APLIKASI';

  @override
  String get codexAiLetsYou =>
      'Codex AI membolehkan anda bersembang dengan watak cerita menggunakan kecerdasan buatan. Model AI (Codex AI 2B) berjalan sepenuhnya pada peranti anda, tidak memerlukan internet dan data anda tidak pernah meninggalkan telefon anda. Akses sembang watak daripada halaman butiran cerita.';

  @override
  String get iniKesfet => 'Temui';

  @override
  String get platformIstatistikleri => 'Statistik Platform';

  @override
  String get charactername => 'Nama watak';

  @override
  String get hesabiniziKaliciOlarakSilin =>
      'Padamkan akaun anda secara kekal. Tindakan ini tidak boleh dibuat asal.';

  @override
  String get sadeceAbonelerIcin => 'Untuk Pelanggan Sahaja';

  @override
  String get buyuBilgiGuctur => 'Sihir - pengetahuan adalah kuasa';

  @override
  String get originalSerisiHikayelerindeBazi =>
      'Beberapa bab dalam cerita siri Asal mungkin dikunci. Anda boleh membuka bahagian ini dengan membelanjakan syiling. Apabila anda mengklik pada bahagian yang dikunci, jumlah syiling yang diperlukan ditunjukkan. Jika anda tidak mempunyai dana yang mencukupi, lawati Coin Store\\';

  @override
  String get ilgiAlanlariTurler => 'Minat & Genre';

  @override
  String get ozelAbonelikSistemiIle =>
      'Mula menjana pendapatan dengan sistem langganan khas.';

  @override
  String storytitleCodexIleOlusturuldu(Object storyTitle) {
    return '📖 $storyTitle — Dicipta dengan Codex';
  }

  @override
  String toplamSortedentrieslengthFarkliDil(Object sortedEntries) {
    return 'Jumlah $sortedEntries.panjang Bahasa Berbeza';
  }

  @override
  String get firstappearance => 'pertama Penampilan';

  @override
  String get kalabaliklaraIlhamVerdigini => 'Menginspirasi orang ramai';

  @override
  String get toplamOkunma1 => 'JUMLAH BACAAN';

  @override
  String get secenekEklenmemisYolKesik => 'Tiada Pilihan Ditambah (Dead End)';

  @override
  String get oGeceSokakLambalari1 =>
      'Lampu jalan tidak pernah padam malam itu. Tetapi kegelapan itu lebih tajam daripada sebelumnya.';

  @override
  String get ask1 => 'cinta';

  @override
  String get hikayenizeCarpiciBirIsim =>
      'Berikan cerita anda nama yang menarik';

  @override
  String usernameIcinOzelMesaj(Object userName) {
    return 'MESEJ KHAS UNTUK $userName';
  }

  @override
  String get henuzBirBolumYok => 'Belum ada bab';

  @override
  String l10narabic(Object l10n) {
    return '🇸🇦 $l10n.bahasa arab';
  }

  @override
  String get mesajlarCodex => 'Mesej - Codex';

  @override
  String get kullaniciAdiHandle => 'Nama pengguna (@penangan)';

  @override
  String get appStoreUzerinden => 'melalui App Store';

  @override
  String get anaKarakterler => 'WATAK UTAMA';

  @override
  String selectedgiftcostCoin(Object selectedGift) {
    return '$selectedGift!.kos Syiling';
  }

  @override
  String get baslik => 'TAJUK *';

  @override
  String yazarSonrakiBolumuEn(Object poll) {
    return 'Penulis akan menulis bab seterusnya mengikut pilihan dengan undian terbanyak! ($poll.totalVotes undian)';
  }

  @override
  String get efektlerUygulaniyor => 'Kesan digunakan...';

  @override
  String get muzikManuelOlarakDurduruldu => 'Muzik dihentikan secara manual.';

  @override
  String get okuyuculariCezbedecekKisaBir =>
      'Tulis penerangan ringkas yang akan menarik minat pembaca. Ini ialah teks pameran untuk cerita anda...';

  @override
  String get hikayeTaslagaAlindi => 'Cerita dirangka';

  @override
  String hataEmessage(Object e) {
    return 'Ralat: $e.message';
  }

  @override
  String get motorBaslatilamadi => '(Enjin gagal dihidupkan)';

  @override
  String get icgudumeGuvenirim => 'Saya percaya naluri saya';

  @override
  String coincostCoinIleKilidi(Object coinCost) {
    return 'Buka kunci dengan $coinCost Coin';
  }

  @override
  String get kahramaninZihninden => 'DARI MINDA HERO';

  @override
  String get enCokOkunanlar => 'PALING BACA';

  @override
  String get birKullanici => 'seorang pengguna';

  @override
  String get evetYazarOlarakBolumlerinize =>
      'Ya! Sebagai pengarang, anda boleh menambahkan nota suara pada bab anda. Pembaca boleh mendengar nota suara pengarang semasa membaca bab tersebut. Ciri ini mengukuhkan ikatan pembaca-penulis.';

  @override
  String get fransizcaFrancais => '🇫🇷 Perancis (Français)';

  @override
  String configYuklemeHatasiE(Object e) {
    return 'Ralat pemuatan konfigurasi: $e';
  }

  @override
  String get populerYazarlar => 'Pengarang Popular';

  @override
  String get yeniKurgulariniYazBolumlerini =>
      'Tulis fiksyen baharu, arahkan bab dan tingkatkan bilangan pembaca anda.';

  @override
  String yorumHatasiE(Object e) {
    return 'Ralat ulasan: $e';
  }

  @override
  String get tutkuluAsklarUnutulmazKarsilasmalar =>
      'Cinta yang ghairah, pertemuan yang tidak dapat dilupakan dan emosi yang sengit';

  @override
  String get premiumOnly => 'Premium Sahaja';

  @override
  String get seniEnIyiTanimlayan =>
      'Ciri manakah yang paling mentakrifkan anda?';

  @override
  String get uyeliginizAktif => 'Keahlian Anda Aktif';

  @override
  String get cografiKonum => 'LOKASI GEOGRAFI';

  @override
  String get kararNoktasi => 'TITIK KEPUTUSAN';

  @override
  String get example1WeekEarly =>
      'Contoh: 1 minggu akses awal kepada bab, hak penamaan watak...';

  @override
  String get mesajlasmayaBaslamakVeyaYeni =>
      'Gunakan panel kiri untuk memulakan pemesejan atau membuka perbualan baharu.';

  @override
  String get editorunVitrini => 'TAYANGAN EDITOR';

  @override
  String get paylastiginBirSeyiBegendi => 'menyukai sesuatu yang anda kongsi';

  @override
  String get buKullaniciylaEtkilesimeGecemezsiniz =>
      'Anda tidak boleh berinteraksi dengan pengguna ini.';

  @override
  String get str0Coin => '] ?? 0 SYILING';

  @override
  String countKullaniciPercentagetostringasfixed1(
      Object conta, Object contar, Object count, Object percentage) {
    return '$count pengguna (%$count.toStringAsFixed(1))';
  }

  @override
  String get yardimCagir => 'memanggil bantuan';

  @override
  String get buyuluKralliklarEjderhalarVe =>
      'Kerajaan ajaib, naga dan perjalanan legenda';

  @override
  String get bolumBitirmeOrani => 'Kadar Siap Jabatan';

  @override
  String get yetersiz => 'TIDAK MENCUKUPI';

  @override
  String get alintiBegeni => 'Petikan / Suka';

  @override
  String get sonAktiviteler => 'AKTIVITI TERKINI';

  @override
  String get codexOrijinal => 'CODEX ORIGINAL';

  @override
  String get ingiltere => 'england';

  @override
  String get dogrulanmisYazarRozetiAlarak =>
      'Tingkatkan kredibiliti anda dengan mendapatkan lencana pengarang yang disahkan.';

  @override
  String get gunlukOkuma => 'Bacaan Harian';

  @override
  String get kullanicilariUygulamayaCekmekIcin =>
      'Hantar pemberitahuan menarik dengan emoji untuk menarik pengguna ke apl.';

  @override
  String get bolumSonunaOkuyucularinOy =>
      'Tambahkan tinjauan pendapat di penghujung bahagian tempat pembaca boleh mengundi.';

  @override
  String metinCikarmaHatasiE(Object e) {
    return 'Ralat pengekstrakan teks: $e';
  }

  @override
  String cikisHatasiE(Object e) {
    return 'Ralat output: $e';
  }

  @override
  String get yasDagilimi => '🎂 AGIHAN UMUR';

  @override
  String gelirOnerisiDonusumOraniniz(Object conversionRate) {
    return 'Petua Pendapatan: Kadar penukaran anda adalah pada $conversionRate.toStringAsFixed(1)%! Kos syiling setiap episod: 5';
  }

  @override
  String premiumStatusCheckFailed(Object e) {
    return 'Semakan status premium gagal: $e';
  }

  @override
  String get cinsiyetDagilimi1 => '👥 AGIHAN JANTINA';

  @override
  String get birKullanici1 => 'Seorang Pengguna';

  @override
  String get henuzBirMesajlasmaGecmisi => 'Tiada sejarah pemesejan lagi.';

  @override
  String fcmListenerHatasiE(Object e) {
    return 'Ralat pendengar FCM: $e';
  }

  @override
  String get normalBolumUcreti => 'Yuran Bahagian Biasa';

  @override
  String get hikayeAciklamasiHenuzEklenmemis =>
      'Perihalan cerita belum ditambah lagi.';

  @override
  String get sesNetlestirme => 'Penjelasan Suara';

  @override
  String kapakResmiSecmeHatasi(Object e) {
    return 'Ralat pemilihan imej muka depan: $e';
  }

  @override
  String selectedcollectionslengthKoleksiyonaEkle(Object selectedCollections) {
    return '$selectedCollections.panjang Tambahkan pada Koleksi';
  }

  @override
  String widgetgiftnameGonderildi(Object widget) {
    return '$widget.hadiah.nama Dihantar!';
  }

  @override
  String get seviyeAtladin => 'ANDA NAIK TINGKAT! 🎉';

  @override
  String get birGruptaHangiRolu =>
      'Apakah peranan yang anda mainkan dalam kumpulan?';

  @override
  String get finansMagaza => 'KEWANGAN & KEDAI';

  @override
  String get sagUstMenudekiCekmece1 =>
      'Anda boleh bertukar antara Mod Malam dan Mod Siang menggunakan suis togol tema daripada menu laci di menu bahagian atas sebelah kanan.';

  @override
  String get enCokTakipciliYazarlar => 'PENULIS PALING DIIKUTI';

  @override
  String
      applocalizationsofcontextparagraphParagraphindex1Applocalizationsofcontextvoicenoteslabel(
          Object AppLocalizations, Object paragraphIndex) {
    return '$AppLocalizations.of(context)!.perenggan $AppLocalizations! + 1 - $AppLocalizations.of(context)!.voiceNotesLabel';
  }

  @override
  String get bolumunuHediyeEtti => 'Dia menghadiahkan bahagiannya!';

  @override
  String get firtinaHerSeyiYok =>
      'Ribut memusnahkan segala-galanya. Anda kini penguasa baru pulau ini...';

  @override
  String buHarikaInteraktifHikayeyi(Object storyTitle) {
    return 'Baca cerita interaktif yang hebat ini dalam apl Codex: $storyTitle';
  }

  @override
  String get akisKayip => 'Aliran & Kerugian';

  @override
  String trendGetirmeHatasiE(Object e) {
    return 'Ralat Pengambilan Aliran: $e';
  }

  @override
  String get henuzBirBiyografiEklenmemis =>
      'Tiada biografi telah ditambah lagi.';

  @override
  String get coinprice => 'syilingHarga';

  @override
  String get sonYildizGemisi => 'Kapal Bintang Terakhir';

  @override
  String get iyiBirBaslikVe =>
      'Tajuk dan ringkasan yang baik menarik pembaca anda 60% lagi. Tulis pendek dan menarik.';

  @override
  String get profileimg => 'profileImg';

  @override
  String get ozgurluk => 'kebebasan';

  @override
  String get cikarsanizKaydinizSilinecekEmin =>
      'Jika anda keluar, pendaftaran anda akan dipadamkan. Adakah anda pasti?';

  @override
  String get profilinizdeVeYorumlarinizdaOzel =>
      'Lencana premium khas muncul pada profil dan ulasan anda.';

  @override
  String get isvicre => 'Switzerland';

  @override
  String bolumDocid(Object doc) {
    return 'Bahagian $doc.id';
  }

  @override
  String get enCokYorumlananlar => 'TERBANYAK KOMEN';

  @override
  String get kizilGezegendeYasaminIlk =>
      'Langkah pertama kehidupan di planet merah.';

  @override
  String get azaz09cgiosucgiosu => '#[a-zA-Z0-9çğıöşüÇĞİÖŞÜ]+';

  @override
  String chatOlusturmaHatasiE(Object e) {
    return 'Ralat penciptaan sembang: $e';
  }

  @override
  String get buBolgeHakkindaHenuz =>
      'Belum ada kronik atau penjelasan terperinci tentang wilayah ini.';

  @override
  String get yukle => 'Muat naik';

  @override
  String get efsaneOlarakHatirlananBir =>
      'Dengan hero yang diingati sebagai lagenda';

  @override
  String get hataOlustu1 => 'Ralat berlaku:';

  @override
  String get sifirdanBaslayabilirVeyaHazir =>
      'Anda boleh bermula dari awal atau menyediakan cerita anda dalam beberapa saat menggunakan templat siap sedia kami.';

  @override
  String get girisYapKayitOl => 'Log masuk / Daftar';

  @override
  String onPlandaMesajAlindi(Object message) {
    return 'Mesej diterima di latar depan: $message.pemberitahuan?.tajuk';
  }

  @override
  String get odayiYenidenAdlandir => 'Namakan semula Bilik';

  @override
  String get onemliBilgilendirme => '⚠️ MAKLUMAT PENTING';

  @override
  String get isimsizDugum => 'Nod Tanpa Tajuk';

  @override
  String diffindays30AyOnce(Object diff) {
    return '$diff.inDays ~/ 30 bulan yang lalu';
  }

  @override
  String get hesapSifreniziGuvenliBir =>
      'Kemas kini kata laluan akaun anda dengan selamat.';

  @override
  String get henuzOkumaGecmisinizYoknbir =>
      'Anda belum mempunyai sejarah membaca.\\nMulakan membaca cerita!';

  @override
  String bolumI11(Object i) {
    return 'Bahagian $i + 1';
  }

  @override
  String get riskliTerkNoktasi => 'TITIK PENINGKATAN BERISIKO';

  @override
  String get gizliGucSessizceHallederim =>
      'Kuasa tersembunyi - Saya mengendalikannya dengan senyap';

  @override
  String get gozleriniActigindaKendiniTanimadigin =>
      'Apabila anda membuka mata anda, anda mendapati diri anda berada di sebuah pulau yang tidak dikenali. Ada dua jalan di hadapanmu...';

  @override
  String hosGeldinUsername(String userName) {
    return 'Selamat datang, $userName';
  }

  @override
  String googleGirisHatasiE(Object e) {
    return 'Ralat Log Masuk Google: $e';
  }

  @override
  String get cikVeSil => 'Berhenti dan Padam';

  @override
  String get codexIkiAnaHikaye =>
      'Codex menawarkan dua format cerita utama:\\n\\n• Cerita Biasa: Menulis bab dalam gaya buku tradisional.\\n• Cerita Sembang: Bercerita dalam format pemesejan (dialog gaya WhatsApp).\\n\\nAnda boleh menambah, mengedit dan menerbitkan bab dalam kedua-dua format.';

  @override
  String get codexPremiumMonthlySubscription =>
      'Langganan bulanan Codex Premium menyediakan:\\n\\n• Pengalaman tanpa iklan\\n• 45 Syiling Codex setiap bulan\\n• Lencana premium eksklusif pada profil dan ulasan anda\\n\\nLangganan diurus melalui Google Play.';

  @override
  String get twitterXKullaniciAdi => 'Nama Pengguna Twitter/X';

  @override
  String get bolumSayisi => 'Bilangan Episod';

  @override
  String get kitaplikta => 'di perpustakaan';

  @override
  String get okurunYapabilecegi2Farkli =>
      'Senaraikan 2 keputusan berbeza yang boleh dibuat oleh pembaca.';

  @override
  String get yazarOnaylariMaviTik => 'Kelulusan Pengarang (Tick Biru)';

  @override
  String get yayinlananHikaye => 'KISAH TERBITAN';

  @override
  String get uygulamayiAcanKullanicilaraOzel =>
      'Klik di atas untuk menunjukkan pengumuman khas kepada pengguna yang membuka aplikasi.';

  @override
  String get yayinlaniyor => 'Menerbitkan...';

  @override
  String priceCoinay(Object precio, Object preis, Object prezzo, Object price) {
    return '$price Syiling/bulan';
  }

  @override
  String get farkliHesaplaGirisYap =>
      'Log Masuk/Log Keluar Dengan Akaun Berlainan';

  @override
  String get buMesajPlatformdakiIstisnasiz =>
      'Mesej ini akan dihantar kepada semua pengguna di platform tanpa pengecualian. Sila gunakan dengan berhati-hati.';

  @override
  String get zamanDaraliyorGercegiBulabilecek =>
      'Masa semakin suntuk. Adakah kita akan menemui kebenaran?';

  @override
  String get yazarStudyosu1 => 'STUDIO PENULIS';

  @override
  String get secki => 'PEMILIHAN';

  @override
  String get danismanPlanYaparim => 'Perunding — Saya membuat perancangan';

  @override
  String get evreninSonKiyisindaDurdugumda1 =>
      'Apabila saya berdiri di tepi terakhir alam semesta, tiada apa-apa lagi untuk dilihat kembali. Hanya bisikan dan ingatan yang bersinar.';

  @override
  String sesliNotYuklemeHatasi(Object e) {
    return 'Ralat muat naik memo suara: $e';
  }

  @override
  String get herTurluSoruVe => 'Untuk sebarang pertanyaan dan cadangan';

  @override
  String get sessizOdadakiOkurlarlaSenkronize =>
      'Hujan renyai & irama lofi selari dengan pembaca dalam bilik sunyi';

  @override
  String get profilCodex1 => '- Profil - Codex';

  @override
  String muzikCalmaHatasiE(Object e) {
    return 'Ralat main balik muzik: $e';
  }

  @override
  String get tapTheCommentIcon =>
      'Ketik ikon ulasan di bahagian bawah skrin bacaan untuk menulis ulasan tentang bab tersebut. Anda juga boleh memilih perenggan untuk meninggalkan ulasan sebaris terus pada bahagian tertentu itu.';

  @override
  String dunDateformathmformatdate(Object DateFormat) {
    return 'Semalam $DateFormat.Hm().format(tarikh)';
  }

  @override
  String get gozDinlendirmeMaviIsik => '👁 Rehat Mata (Penapis Cahaya Biru)';

  @override
  String get podcastTarzi => 'gaya podcast';

  @override
  String get tumHikayeler => 'Semua Cerita';

  @override
  String get baslangic => 'Mulakan';

  @override
  String get kararAnketiEkle => 'Tambah Tinjauan Keputusan';

  @override
  String get buttonInTheBottom =>
      'butang di menu bawah untuk mencipta cerita baharu. Tambahkan tajuk, imej muka depan, kategori, teg dan maklumat watak. Kemudian pilih antara';

  @override
  String get dileGoreBildirimGonder => 'HANTAR PEMBERITAHUAN MENGIKUT BAHASA';

  @override
  String get anaSayfadaVeyaKesfet =>
      'Klik cerita pada halaman utama atau dalam bahagian Teroka. Pada halaman butiran cerita';

  @override
  String get oGeceSokakLambalari2 =>
      'Lampu jalan tidak pernah padam malam itu. Tetapi kegelapan itu lebih tajam dari sebelumnya...';

  @override
  String get interaktif => 'interaktif';

  @override
  String get codexYazari => 'Penulis Codex';

  @override
  String matchserviceSwipesOkumaHatasi(Object e) {
    return 'MatchService: Ralat membaca Leret (Semak Peraturan): $e';
  }

  @override
  String get buYazaraAboneOlarak =>
      'Dengan melanggan pengarang ini, anda mendapat akses kepada episod eksklusif, kandungan di sebalik tabir dan keistimewaan komuniti pengarang.';

  @override
  String diffinhourssOnce(Object diff) {
    return '$diff.inHourss lalu';
  }

  @override
  String get comez => 'orang baru';

  @override
  String get introduceTuCorreoPara =>
      'Perkenalkan tu correo para recibir un enlace de restablecimiento.';

  @override
  String get dileGoreBildirim => 'Pemberitahuan mengikut Bahasa';

  @override
  String get topluAlimdaBolumUcreti => 'Yuran Bahagian untuk Pembelian Pukal';

  @override
  String get fotograf => 'foto';

  @override
  String get donusumOrani => 'Kadar Penukaran';

  @override
  String get kategoriSecin => 'Pilih kategori';

  @override
  String get netGelirYazaraKalan => 'Pendapatan Bersih (Baki kepada Pengarang)';

  @override
  String get sesliAnlatimaSahipBolumlerde =>
      'Dalam bab dengan penceritaan audio, pemain audio premium dibuka. Ia menawarkan ciri seperti penjejakan teks gaya karaoke, penyamaan, penanda halaman, kawalan kelajuan, pemasa tidur dan muat turun.';

  @override
  String get geceOkumalari => 'Bacaan Malam';

  @override
  String get ahmetYilmaz => 'Ahmet Yilmaz';

  @override
  String get anExclusiveBadgeAppears =>
      'Lencana eksklusif muncul pada profil dan ulasan anda.';

  @override
  String get profileimageurl => 'profilImageUrl';

  @override
  String get thisStoryIsFree =>
      'Cerita ini percuma. Tukar pilihan harga dalam tetapan untuk mula memperoleh syiling.';

  @override
  String get kullaniciDuzeltildi => '] pengguna diperbetulkan.';

  @override
  String get buradaHerSeyGorundugunden =>
      'Segala-galanya di sini jauh berbeza daripada yang kelihatan...';

  @override
  String get genelBakis => 'GAMBARAN KESELURUHAN';

  @override
  String countKisi(int count) {
    return '$count orang';
  }

  @override
  String hataE1(Object e) {
    return 'Ralat: $e';
  }

  @override
  String get secenekB => 'Pilihan B';

  @override
  String get sdedidiyesordubagirdifisildadisoyledisw =>
      '»]\\s*(?:berkata|dia bertanya|menjerit|berbisik|berkata)\\s+(\\w+)';

  @override
  String get codexCoin1 => '] SYILING CODEX';

  @override
  String get codexCoinsAreThe =>
      'Syiling Codex ialah mata wang maya dalam apl. Anda boleh memperolehnya dengan:\\n\\n• Log masuk setiap hari\\n• Membaca cerita\\n• Meninggalkan\\n• Memperoleh lencana pencapaian\\n• Kedudukan tinggi di Papan Pendahulu\\n\\nAnda juga boleh membeli syiling daripada Kedai Syiling melalui Google Play.';

  @override
  String get yonetDuzenle => 'Urus & Edit';

  @override
  String get sonSoruSeninHikyen =>
      'Soalan terakhir: Bagaimanakah kisah anda sepatutnya berakhir?';

  @override
  String get butonunaBasarakOkumayaBaslayabilirsiniz =>
      'Anda boleh mula membaca dengan menekan butang. Anda boleh menukar saiz teks, fon, jarak baris dan tema bacaan (Terang, Gelap, Sepia, Kertas) pada skrin bacaan.';

  @override
  String get tamamlandi1 => 'selesai';

  @override
  String get takipciler => 'pengikut';

  @override
  String get dugum => 'Nod';

  @override
  String get kendiHikayeniYazmakToplulukla =>
      'Sertai kami untuk menulis cerita anda sendiri, berbincang dengan komuniti dan banyak lagi.';

  @override
  String get premiumEserinizBulunmuyor => 'Anda Tiada Kerja Premium';

  @override
  String get huzun => '#kesedihan';

  @override
  String get buyukSavaslarVeZaferler => 'Pertempuran dan kemenangan yang hebat';

  @override
  String get diagnosticProfilecheckwrapperReturningCompleteprofilescreen =>
      '🎨 [DIAGNOSTIK] ProfileCheckWrapper -> Mengembalikan SkrinProfil Lengkap';

  @override
  String get takipEt => 'IKUT';

  @override
  String get noPremiumStoriesYet => 'Belum Ada Cerita Premium';

  @override
  String get turkceTr => 'Turki (TR)';

  @override
  String get islemler => 'Transaksi';

  @override
  String get dengeliOkuma => 'BACAAN SEIMBANG';

  @override
  String get gecmisinGolgeleriPesimiziBirakmiyor =>
      'Bayang-bayang masa lalu mengikuti kita...';

  @override
  String get ortKalmaSuresi => 'Purata Tempoh Tinggal';

  @override
  String get kufur1 => 'mengumpat1';

  @override
  String bolumOptiontext(
      Object optionText, Object optionTexte, Object opzioneTesto) {
    return 'Bahagian: $optionText';
  }

  @override
  String get buYazariDestekleyerekDaha =>
      'Bantu pengarang ini menghasilkan cerita yang lebih baik dan cipta dunia baharu dengan menyokongnya! 🌟';

  @override
  String get iniziYayinlanmisBirHikayenizle =>
      'Pautkan anda kepada cerita anda yang diterbitkan.';

  @override
  String get aktifKullanicilarGorecek => 'Aktif (Pengguna akan melihat)';

  @override
  String activereadersOkurBuBolumde(Object activeReaders) {
    return '$activeReaders dibaca dalam bahagian ini';
  }

  @override
  String queryKesfetCodex(Object query) {
    return '$query - Temui - Codex';
  }

  @override
  String get butonunaTiklayin => 'Klik butang.';

  @override
  String get sanaAnlatmamGerekenBuyuk =>
      'Saya ada rahsia besar nak bagitahu awak... 🤫';

  @override
  String suAndaSeninleBirlikte(Object widget) {
    return '$widget.readerCount orang sedang membaca cerita ini bersama anda';
  }

  @override
  String titleTartismalarCodex(Object title) {
    return '$title - Perbincangan - Codex';
  }

  @override
  String get channelNameOnProfile => 'Nama Saluran pada Profil';

  @override
  String initialMessageHatasiE(Object e) {
    return 'Ralat mesej awal: $e';
  }

  @override
  String get gununAktifOkumaSaatleri => 'WAKTU BACAAN AKTIF DALAM HARI';

  @override
  String get profilimCodex => 'Profil Saya - Codex';

  @override
  String get secenegineTiklayarakOkudugunuzTum =>
      'Dengan mengklik , anda boleh melihat semua cerita yang telah anda baca, episod terakhir yang anda tinggalkan dan masa membaca anda.';

  @override
  String get diagnosticProfilecheckwrapperReturningMainscreen =>
      '🎨 [DIAGNOSTIK] ProfileCheckWrapper -> Skrin Utama Kembali!';

  @override
  String get bunuOkuyanlarSunuDa => 'Orang Yang Membaca Ini Juga Membaca Ini';

  @override
  String get kullanicilarUygulamayiVeyaWeb =>
      'Uruskan pengumuman yang muncul apabila pengguna membuka aplikasi atau tapak web, tempoh mereka dan kadar lihat/klik di sini.';

  @override
  String get banaGercektenGuveniyorMusun =>
      'Adakah anda benar-benar mempercayai saya?';

  @override
  String get yazaski => 'SummerLove';

  @override
  String get kagit1 => 'kertas';

  @override
  String get chaptersWithAudioNarration =>
      'Bab dengan penceritaan audio membuka pemain audio premium yang menampilkan penjejakan teks gaya karaoke, penyamaan, penanda halaman, kawalan kelajuan, pemasa tidur dan pilihan muat turun.';

  @override
  String get isimsizEser => 'Kerja Tanpa Judul';

  @override
  String get henuzHikayeBulunamadi => 'Tiada cerita ditemui lagi';

  @override
  String categoryKesfetCodex(Object categoria, Object category) {
    return '$category - Teroka - Codex';
  }

  @override
  String get gozleriniKapattigindaDuydugunSes =>
      'Bunyi yang anda dengar apabila anda menutup mata anda sebenarnya adalah jeritan senyap masa lalu.';

  @override
  String get kullaniciYok => 'Tiada pengguna!';

  @override
  String get str1824Yas => '18 - 24 Tahun';

  @override
  String get yorumOrani => 'Kadar Komen';

  @override
  String get isimsizKitap => 'Buku Tanpa Judul';

  @override
  String get muzikJustaudioIleBaslatildi => 'Muzik bermula dengan just_audio.';

  @override
  String get terkNoktasi => '🔴 Titik Pengabaian';

  @override
  String get italya => 'Itali';

  @override
  String calculatedpriceperchapterwithdiscountCoins(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount Syiling';
  }

  @override
  String get sistemYapilandirma => 'SISTEM & KONFIGURASI';

  @override
  String diffinminutesDkOnce(Object diff) {
    return '$diff.inMinutes minit yang lalu';
  }

  @override
  String get bosZamanlarindaNeYaparsin =>
      'Apa yang anda lakukan pada masa lapang anda?';

  @override
  String get ara => 'Cari...';

  @override
  String diffinhoursSaatOnce(Object diff) {
    return '$diff.inHours jam yang lalu';
  }

  @override
  String netearnedCoins(Object netEarned, Object netMoedas) {
    return '$netEarned Syiling';
  }

  @override
  String get acilisPopupDuyurulari => 'Membuka Pengumuman Pop Timbul';

  @override
  String get zorBirKararVermek =>
      'Anda perlu membuat keputusan yang sukar. Apa sahaja yang anda lakukan?';

  @override
  String get paylastiginBirSeyiBegendi1 =>
      '] menyukai sesuatu yang anda kongsi.';

  @override
  String get profilepicurl => 'profilPicUrl';

  @override
  String get satodakiGizliKapiyiAcsin =>
      'Biarkan dia membuka pintu rahsia di istana';

  @override
  String get sistemMesaji => 'Mesej Sistem';

  @override
  String get codex => 'Codex ✨';

  @override
  String get hedefDil => 'Bahasa Sasaran';

  @override
  String get ozet => 'RINGKASAN';

  @override
  String get satislar => 'JUALAN';

  @override
  String get odemeler => 'PEMBAYARAN';

  @override
  String get magaza => 'KEDAI';

  @override
  String get belirtmekIstemiyorum => 'Lebih suka Tidak Berkata';

  @override
  String get sohbetEt => 'Sembang';

  @override
  String get begeni => 'Suka';

  @override
  String get yeniYanit => 'Balasan Baru';

  @override
  String get konumIzniReddedildi => 'Kebenaran lokasi ditolak';

  @override
  String get harikaBirHikayeYaz => 'Tulis Kisah Hebat!';

  @override
  String get paylas => 'Kongsi';

  @override
  String get yolunSonuBelirsiz => 'Penghujung jalan tidak pasti...';

  @override
  String get paraKazanmaSatinAlmaVeSorumluluklar =>
      'Pendapatan, pembelian dan tanggungjawab';

  @override
  String get codexWrapped1 => 'Codex Dibalut';

  @override
  String get memberAddedSuccessfully => 'Ahli berjaya ditambahkan!';

  @override
  String get addMember => 'Tambah Ahli';

  @override
  String get searchByUsername => 'Cari mengikut nama pengguna...';

  @override
  String get shareChannel => 'Kongsi Saluran';

  @override
  String get addMembers1 => 'Tambah Ahli';

  @override
  String get editChannel1 => 'Edit Saluran';

  @override
  String get deleteChannel => 'Padamkan Saluran';

  @override
  String get thisActionCannotBeUndone => 'Tindakan ini tidak boleh dibuat asal';

  @override
  String get deleteChannel1 => 'Padamkan Saluran?';

  @override
  String get leaveChannel => 'Tinggalkan Saluran';

  @override
  String get youWillNoLongerReceiveMessages =>
      'Anda tidak akan menerima mesej lagi';

  @override
  String get leaveChannel1 => 'Tinggalkan Saluran?';

  @override
  String get inviteOthersToJoin => 'Jemput orang lain untuk menyertai';

  @override
  String get channelId => 'ID Saluran';

  @override
  String get channelIdCopiedToClipboard =>
      'ID saluran disalin ke papan keratan';

  @override
  String get channelOwner => 'PEMILIK SALURAN';

  @override
  String get roomManagement => 'PENGURUSAN BILIK';

  @override
  String get changePassword1 => 'Tukar Kata Laluan';

  @override
  String get detayPaneli => 'Panel Perincian';

  @override
  String get dilLanguage => 'Bahasa';

  @override
  String get hedefDil1 => 'Hedef Dil:';

  @override
  String get sistemiOnar => 'Sistem Pembaikan';

  @override
  String get okuyucularinDikkatiniCekecekVurucuBirCumle =>
      'Tulis ayat atau petikan yang menarik untuk menarik perhatian pembaca.';

  @override
  String get kisaBirAltNotVeyaBaglam =>
      'Anda boleh menambah sari kata atau konteks pendek.';

  @override
  String get ozelBirArkaPlanFotografiYukleyin =>
      'Muat naik foto latar belakang tersuai atau sesuaikan kecerunan warna.';

  @override
  String get hikayenizeCarpiciBirIsimVerin =>
      'Berikan cerita anda nama yang menarik';

  @override
  String get buHikayeninTelifHaklariBanaAittir =>
      'Saya memiliki hak cipta cerita ini.';

  @override
  String get buHikayeYetiskinIcerikBarindirir =>
      'Cerita ini mengandungi kandungan dewasa.';

  @override
  String get codexOriginals1 => 'Codex Originals';

  @override
  String get toplulugunEnCokOkuduguVeKonustugu =>
      'Cerita yang paling banyak dibaca dan dibincangkan oleh masyarakat';

  @override
  String get enCokOkunan10Hikaye => 'Top 10 Cerita Paling Banyak Dibaca';

  @override
  String get buyuMaceraOkulVeSurukleyiciEvrenler =>
      'Sihir, pengembaraan, sekolah dan alam semesta yang mengasyikkan';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyenGizliInciler =>
      'Permata tersembunyi yang dinilai tinggi menunggu untuk ditemui';

  @override
  String get hesapGuvenligiVeKullaniciTercihleriniziYonetin =>
      'Urus keselamatan akaun anda dan pilihan pengguna.';

  @override
  String get eserlerinizdenKazancEldeEdinYazarStatunuzu =>
      'Peroleh hasil kerja anda, tingkatkan status pengarang anda dan sertai acara.';

  @override
  String get toplulukEtkinlikler => 'Komuniti & Acara';

  @override
  String get platformKurallariKullanimKosullariVeGizlilik =>
      'Peraturan platform, syarat penggunaan dan dasar privasi.';

  @override
  String get sistemYonetimiModerasyonFinansVeVitrin =>
      'Akses pengurusan sistem, penyederhanaan, kewangan dan alatan pameran.';

  @override
  String get kutuphane => 'Perpustakaan';

  @override
  String get romanVeyaOykuKurgusuOlusturun => 'Cipta novel atau cerita fiksyen';

  @override
  String get bolumHediyesi => '🎁 Bölüm Hediyesi!';

  @override
  String get buKanalUygulamaIciUyarilarIcindir =>
      'Saluran ini adalah untuk makluman dalam apl.';

  @override
  String get codexPremium1 => 'Codex Premium';

  @override
  String get kullanicilarinCihazDilineGoreEmojiliCicekli =>
      'Menghantar pemberitahuan emoji berdasarkan bahasa peranti.';

  @override
  String get addPeopleToRoom => 'Tambahkan Orang ke Bilik';

  @override
  String get searchMembers1 => 'Cari ahli';

  @override
  String get noAccessibleMembersFound =>
      'Tiada ahli yang boleh diakses ditemui.';

  @override
  String get roomName => 'Nama Bilik';

  @override
  String get categoryName => 'Nama Kategori';

  @override
  String get voiceRoomFree => 'Bilik Suara (Percuma)';

  @override
  String get imageUrlOptional => 'URL Imej (Pilihan)';

  @override
  String get perdePitch => 'Pitch';

  @override
  String get syncStats => 'Statistik Penyegerakan';

  @override
  String get shareToChannel => 'Kongsi ke Saluran';

  @override
  String commentCountYorum(int count) {
    return '$count Komen';
  }

  @override
  String storiesHikayeTakipci(String stories, String followers) {
    return '$stories Cerita • $stories Pengikut';
  }

  @override
  String codexIleOlusturuldu(String storyTitle) {
    return '📖 $storyTitle — Dicipta dengan Codex';
  }

  @override
  String priceCoinAy(String price) {
    return '$price Syiling/bulan';
  }

  @override
  String sleepTimerDk(int minutes) {
    return '$minutes min';
  }

  @override
  String wordCountKelime(int count) {
    return '$count Perkataan';
  }

  @override
  String durumStatus(String status) {
    return 'STATUS: $status';
  }

  @override
  String logoBoyutu(int size) {
    return 'SAIZ LOGO: ${size}px';
  }

  @override
  String tarihFormatted(String date) {
    return 'TARIKH: $date';
  }

  @override
  String get etiketYazipEnterBasin => 'Taip teg dan tekan Enter';

  @override
  String get karakterAdiYazipEnterBasin =>
      'Taipkan nama aksara dan tekan Enter';

  @override
  String get yalnizaCodexteOkuyabilecaginizSeriler =>
      'Siri eksklusif yang anda hanya boleh baca di Codex';

  @override
  String codexWrappedYear(String year) {
    return 'Codex Dibalut $year';
  }

  @override
  String codexWrappedYearEmoji(String year) {
    return '🎉 Codex Dibalut $year';
  }

  @override
  String storyTitleAuthorName(String storyTitle, String authorName) {
    return '📖 $storyTitle — $storyTitle';
  }

  @override
  String markerIndex(int index) {
    return 'Penanda $index';
  }

  @override
  String benCharacterName(String name, String description) {
    return 'Saya $name! $name';
  }

  @override
  String sistemOnarildi(String result) {
    return '✅ Sistem Dibaiki: $result';
  }

  @override
  String get varsayilan => 'lalai';

  @override
  String get ornBolum4tenDiyalog =>
      'Cth., Dialog yang tidak dapat dilupakan daripada Bab 4...';

  @override
  String get profilFotografiSubtitle =>
      'Avatar bulat yang akan muncul dalam cerita dan ulasan anda.';

  @override
  String get kapakFotografiSubtitle =>
      'Visual yang luas untuk dipaparkan di bahagian atas profil anda. Disyorkan: 1500x500px';

  @override
  String bolumHediyesiBody(String senderName, String chapterTitle) {
    return '$senderName menghadiahkan anda bab \"$senderName\"!';
  }

  @override
  String get birOkur => 'Seorang Pembaca';

  @override
  String get codysStudyo => 'STUDIO CODY';

  @override
  String get yeniCodysTeaserOlustur => 'Buat Teaser Cody Baharu';

  @override
  String get codysYayinla => 'Terbitkan Cody\'s';

  @override
  String get codysTeaseriniKesfetteYayinla =>
      'Terbitkan Teaser Cody di Explore';

  @override
  String get hikayeBaglantisiIstegeBagli => '1. Sambungan Cerita (Pilihan)';

  @override
  String get hikayeBaglantisiSubtitle =>
      'Pautkan penggoda Cody anda kepada salah satu cerita anda yang diterbitkan.';

  @override
  String get alintiTeaserMetni => '2. Teks Petikan & Teaser';

  @override
  String get yazarNotuAciklama => '3. Nota Pengarang / Penerangan (Pilihan)';

  @override
  String get gorselDegradeTasarimi => '4. Reka Bentuk Visual & Gradien';

  @override
  String get bagimsizCodys => 'Cody bebas';

  @override
  String get yayinlanmisHikayeYokBagimsiz =>
      'Anda tidak mempunyai sebarang cerita yang diterbitkan. Anda juga boleh menerbitkan Cody\'s secara bebas.';

  @override
  String get codysPaylasmakIcinGirisYapmalisiniz =>
      'Anda mesti log masuk untuk berkongsi Cody\'s.';

  @override
  String get codysBasariylaYayinlandi => 'Cody berjaya diterbitkan! 🎉';

  @override
  String get codysOlusturCodex => 'Cipta Cody\'s - Codex';

  @override
  String dugumuSilmekIstediginizeEminMisiniz(String title) {
    return 'Adakah anda pasti mahu memadamkan nod \"$title\"?';
  }

  @override
  String dugumSilindi(String title) {
    return '\"$title\" dipadamkan.';
  }

  @override
  String interaktifHikayePaylasMetni(String storyTitle) {
    return 'Baca cerita interaktif yang menakjubkan ini pada apl Codex: $storyTitle';
  }

  @override
  String get okuyuculariCezbedecekKisaBirAciklamaYazin =>
      'Tulis penerangan ringkas untuk memikat hati pembaca. Ini ialah teks pameran untuk cerita anda...';

  @override
  String sifreOlusturulamadi(String error) {
    return 'Kata laluan tidak dapat dibuat: $error';
  }

  @override
  String get buradanBaslaUst => '1. MULAKAN DI SINI';

  @override
  String get hikayeSonuUst => 'TAMAT CERITA';

  @override
  String get kararNoktasiUst => 'TITIK KEPUTUSAN';

  @override
  String get son => 'tamat';

  @override
  String get eksik => 'hilang';

  @override
  String get baslikZorunlu => 'TAJUK *';

  @override
  String get kategoriZorunlu => 'KATEGORI *';

  @override
  String get dilZorunlu => 'BAHASA *';

  @override
  String get hedefKitle => 'PENONTON SASARAN';

  @override
  String get kapakResmiUst => 'GAMBAR muka depan';

  @override
  String get orijinal => 'Asal';

  @override
  String get isimsizHikaye => 'Cerita Tanpa Judul';

  @override
  String get azOnce => 'tadi';

  @override
  String get begen => 'Suka';

  @override
  String get yorum => 'Komen';

  @override
  String get hediye => 'Hadiah';

  @override
  String get geri => 'belakang';

  @override
  String get yetiskin => 'matang';

  @override
  String get karakterler => 'Watak';

  @override
  String get evet => 'ya';

  @override
  String get hayir => 'Tidak';

  @override
  String get genel => 'Umum';

  @override
  String get detaylar => 'Butiran';

  @override
  String get ayarlar => 'tetapan';

  @override
  String get yeniHikayeOlustur => 'Cipta Cerita Baru';

  @override
  String get hikayenizinTemelBilgileriniBelirleyin =>
      'Tentukan maklumat asas cerita anda';

  @override
  String get anonim => 'Tanpa Nama';

  @override
  String get bolumlerUpper => 'BAB';

  @override
  String get yazarUpper => 'PENULIS';

  @override
  String get yorumlarUpper => 'KOMEN';

  @override
  String get duetBadge => 'DUET';

  @override
  String get interaktifUpper => 'INTERAKTIF';

  @override
  String get goruntulenmeStat => 'Pandangan';

  @override
  String get begeniStat => 'suka';

  @override
  String get yorumStat => 'Komen';

  @override
  String get kelimeStat => 'perkataan';

  @override
  String get okumaStat => 'Masa Baca';

  @override
  String get yayinTarihiLabel => 'Tarikh Diterbitkan';

  @override
  String get durumLabel => 'Status';

  @override
  String get dilLabel => 'Bahasa';

  @override
  String get telifLabel => 'Hak Cipta';

  @override
  String get hedefKitleLabel => 'Khalayak Sasaran';

  @override
  String get kelimeSuffix => 'perkataan';

  @override
  String get dakikaSuffix => 'min';

  @override
  String get saatSuffix => 'h';

  @override
  String bolumParam(Object number) {
    return 'Bab $number';
  }

  @override
  String get badgeOriginal => 'ORIGINAL';

  @override
  String get readsCountSuffix => 'Membaca';

  @override
  String get likesCountSuffix => 'suka';

  @override
  String get collectionNightReadsTitle => 'Bacaan Malam';

  @override
  String get collectionNightReadsSubtitle =>
      'Cerita misteri & thriller yang mengasyikkan sebelum tidur';

  @override
  String get collectionEpicWorldsTitle => 'Dunia Epik';

  @override
  String get collectionEpicWorldsSubtitle =>
      'Kerajaan ajaib, naga dan perjalanan legenda';

  @override
  String get collectionHeartbeatTitle => 'Degupan jantung';

  @override
  String get collectionHeartbeatSubtitle =>
      'Percintaan yang penuh ghairah, pertemuan yang tidak dapat dilupakan, dan emosi yang sengit';

  @override
  String get tagTrailers => '🎬 Treler';

  @override
  String get tagAudio => '🎙️ Audio';

  @override
  String get tagNewDiscoveries => '✨ Penemuan Baru';

  @override
  String get startCodysFeed => 'Mulakan Suapan Cody';

  @override
  String get firstChapter => 'Bab 1';

  @override
  String get untitledBook => 'Buku Tanpa Judul';

  @override
  String get tagGlobal => 'Global';

  @override
  String get enYeni => 'Terbaru';

  @override
  String get sonuc => 'Keputusan';

  @override
  String get aboutUs => 'Tentang Kami';

  @override
  String get rules => 'Peraturan Komuniti';

  @override
  String get contact => 'Hubungi & Sokongan';

  @override
  String get legalNotice => 'Notis Undang-undang';

  @override
  String get aboutUsTitle => 'Mengenai Codex';

  @override
  String get aboutUsContent =>
      'SELAMAT DATANG KE CODEX - MASA DEPAN CERITA DIGITAL\n\n1. SIAPA KITA\nCodex ialah platform pembacaan cerita interaktif dan penulisan kreatif generasi seterusnya yang direka untuk pembaca dan pengarang di seluruh dunia. Kami menggabungkan reka bentuk visual yang mengasyikkan, mekanik pilihan naratif berasaskan cawangan, perbincangan komuniti dan pengewangan pencipta ke dalam pengalaman merentas platform yang lancar yang tersedia di Web, iOS dan Android.\n\n2. PENGALAMAN MEMBACA INTERAKTIF\n- Pilihan Pembaca: Bentuk jalan cerita di titik persimpangan utama dan teroka pengakhiran alternatif.\n- Petikan Pendek Cody: Temui detik-detik cerita yang menawan, petikan dan penggoda yang dibuat dengan kad kecerunan tersuai.\n- Audio & Narasi: Dengar cerita dengan audio narasi yang kaya dan main balik runut bunyi yang mengasyikkan.\n- Perbincangan Langsung & Komen Dalam Talian: Berhubung dengan rakan pembaca di dalam perenggan bab.\n\n3. UNTUK PENULIS & PENCIPTA\n- Pengewangan Pencipta: Peroleh pendapatan daripada cerita anda melalui kunci bab premium, tip pembaca dan langganan pengarang eksklusif.\n- Studio Pencipta: Draf cerita, urus helaian aksara, tetapkan nod cawangan, jejak analitis dan sesuaikan harga buka kunci bab.\n- Lencana Pengarang Disahkan: Bina reputasi, dapatkan kebolehtemuan pada papan iklan sohor kini dan keluarkan pendapatan terus ke akaun bank anda.\n\n4. KETERAMPILAN GLOBAL\nCodex disetempatkan ke dalam 60 bahasa global dengan terjemahan serta-merta dan reka bentuk web responsif, memperkasakan pencerita dan pembaca di setiap benua.\n\nMisi: Untuk memperkasakan setiap suara untuk menceritakan kisah mereka dan menyediakan pembaca dengan dunia yang mengasyikkan tanpa sempadan.';

  @override
  String get communityRulesTitle =>
      'Garis Panduan Komuniti & Peraturan Kandungan';

  @override
  String get communityRulesContent =>
      'GARIS PANDUAN KOMUNITI CODEX & DASAR KANDUNGAN\nKemas Kini Terakhir: 2026\n\n1. HORMAT DAN KESELAMATAN\nCodex ialah komuniti yang mengalu-alukan untuk ekspresi kreatif. Kami mengekalkan toleransi sifar untuk:\n- Gangguan, buli, ugutan atau ucapan benci yang menyasarkan kaum, etnik, agama, kecacatan, jantina atau orientasi seksual.\n- Doxxing, berkongsi butiran peribadi peribadi atau menyamar sebagai individu atau pencipta lain.\n\n2. HARTA INTELEK & KARYA ASAL\n- Anda mengekalkan 100% hak harta intelek anda untuk cerita asal yang diterbitkan di Codex.\n- Plagiarisme, menyalin, menterjemah tanpa kebenaran yang jelas, atau memuat naik karya berhak cipta adalah dilarang sama sekali.\n- Pelanggaran hak cipta berulang mengakibatkan penggantungan akaun kekal dan pengalihan keluar kandungan.\n\n3. KANDUNGAN MATANG & SENSITIF\n- Cerita yang mengandungi tema matang (ganas, percintaan eksplisit, thriller psikologi) mesti ditandakan dengan betul dengan label 18+ Matang semasa diterbitkan.\n- Kandungan eksplisit yang tidak berlabel atau kandungan yang melibatkan bahaya kepada kanak-kanak bawah umur akan dipadamkan secara kekal serta-merta.\n\n4. PENGGUNAAN ADIL & KELAKUAN MASYARAKAT\n- Jangan spam bahagian ulasan, papan perbincangan atau senarai bacaan dengan pautan promosi atau kandungan yang tidak berkaitan.\n- Manipulasi metrik bacaan, peningkatan undian buatan atau akaun pembotolan dilarang sama sekali.';

  @override
  String get contactUsTitle => 'Hubungi & Pusat Bantuan';

  @override
  String get contactUsContent =>
      'PERLUKAN BANTUAN ATAU ADA SOALAN? KAMI ADA UNTUK ANDA\n\n1. EMEL SOKONGAN RASMI\nUntuk bantuan teknikal, pertanyaan akaun, soalan pembayaran/dompet atau maklum balas umum:\n- E-mel: hello@codexstories.com\n- Masa Tindak Balas Biasa: Dalam 24-48 jam perniagaan.\n\n2. PENULIS & SOKONGAN PENGESAHAN\nJika anda seorang penulis yang memohon status lencana yang disahkan, perkongsian hasil langganan atau pertanyaan kontrak:\n- Awalan baris subjek: [Sokongan Pengarang] atau [Permintaan Pengesahan]\n- Hantar ke: hello@codexstories.com\n\n3. HAK CIPTA & NOTIS PENGAMBILAN DMCA\nJika anda percaya kandungan pada Codex melanggar hak cipta anda, sila berikan:\n- Pengenalpastian karya berhak cipta.\n- URL/Pautan bahan yang melanggar.\n- Bukti pemilikan dan maklumat hubungan.\n- Hantar ke: hello@codexstories.com dengan subjek [Notis DMCA].\n\n4. SOSIAL & KOMUNITI\nIkuti saluran rasmi kami untuk kemas kini platform, pertandingan menulis dan cabaran membaca.';

  @override
  String get legalDisclosureFullContent =>
      'MAKLUMAT UNDANG-UNDANG, POLISI PENGEWANGAN & PENAFIAN\nKemas Kini Terakhir: 2026\n\n1. EKONOMI SYILING DIGITAL\n- Syiling yang dibeli dalam Codex ialah barangan dalam apl maya yang digunakan secara eksklusif untuk membuka kunci bab premium, pengarang tip dan mengakses kandungan eksklusif.\n- Syiling maya tidak memegang wang tunai yang setara dan tidak boleh dikembalikan atau dipindahkan ke luar platform.\n\n2. PENDAPATAN & PENGELUARAN PENULIS\n- Penulis disahkan yang memperoleh syiling melalui bab terkunci, pas pelanggan dan petua boleh meminta pembayaran fiat melalui Dompet Penulis.\n- Permintaan pembayaran tertakluk pada ambang pengeluaran minimum, pengesahan pemprosesan standard dan peraturan cukai wilayah.\n\n3. YURAN PLATFORM & KOS OPERASI\n- Codex mengekalkan yuran platform standard untuk meliputi infrastruktur pelayan, penyimpanan data awan, komisen pemproses pembayaran dan penyelenggaraan ciri berterusan.\n\n4. PENAFIAN LIABILITI\n- Semua cerita, ulasan dan perbincangan yang dijana pengguna mewakili pandangan pengarang masing-masing semata-mata.\n- Codex tidak menjamin bahawa perkhidmatan tidak akan terganggu atau bebas ralat, tetapi berusaha untuk kebolehpercayaan maksimum dan integriti data.';

  @override
  String get webGuestBannerText =>
      'Sila log masuk untuk membaca cerita dan bab tentang Codex.';

  @override
  String get storyPricingSettings => 'Tetapan Harga Cerita';

  @override
  String get manageStory => 'Uruskan';

  @override
  String get notificationsSeoDesc =>
      'Pusat Pemberitahuan dan Maklum Balas Codex.';

  @override
  String get notificationsSubtitle =>
      'Aktiviti pada cerita anda, interaksi membaca dan pengumuman komuniti';

  @override
  String get markAllReadSuccess =>
      'Semua pemberitahuan ditandai sebagai dibaca.';

  @override
  String get supportAndFeedback => 'Sokongan & Maklum Balas';

  @override
  String get noNotificationsYet => 'Tiada pemberitahuan lagi.';

  @override
  String get contactCodexTeam => 'Hubungi Pasukan Codex';

  @override
  String get contactCodexTeamDesc =>
      'Kongsi maklum balas anda, idea ciri atau isu teknikal dengan kami.';

  @override
  String get feedbackSentSuccess =>
      'Maklum balas anda telah berjaya dihantar. terima kasih!';

  @override
  String get loginToViewNotifications =>
      'Log masuk untuk melihat pemberitahuan anda';

  @override
  String get leaderboardSeoDesc =>
      'Papan Pendahulu Codex: Penulis kedudukan teratas, karya sohor kini dan pembaca paling aktif.';

  @override
  String get leaderboardSubtitle =>
      'Penulis kedudukan teratas, karya sohor kini dan pembaca paling aktif di Codex';

  @override
  String get metricReads => 'Membaca';

  @override
  String get liste => 'Senaraikan';

  @override
  String get alinti => 'petikan';

  @override
  String get kategorilerVeKanallar => 'Kategori dan Saluran';

  @override
  String get tartismaBaslatAciklama =>
      'Kongsi pendapat anda dengan komuniti, tanya soalan atau bincangkan teori.';

  @override
  String get reklamKoduHtmlScript =>
      'Kod Iklan (HTML / Skrip / Google AdSense)';

  @override
  String get yayinlaKisaYol => 'untuk menerbitkan dengan cepat';

  @override
  String get gundemdekiKonular => 'Topik Arah Aliran';

  @override
  String get ilkTartismayiSenBaslat =>
      'Belum ada topik dibuka di sini. Jadilah orang pertama untuk memulakan perbincangan!';

  @override
  String get etiketEkleHint =>
      'Tambahkan tanda nama (cth. #fantasi, #watak)...';

  @override
  String get tartismaIcerigi => 'Kandungan Perbincangan';

  @override
  String get hikayeBagla => 'Lampirkan Cerita';

  @override
  String get reklamKoduHint =>
      'Tampalkan kod <script>...</script> atau <ins class=\'adsbygoogle\'>...</ins> anda di sini';

  @override
  String get inceleDetay => 'Teroka';

  @override
  String get sohbetlerdeAra => 'Cari dalam sembang...';

  @override
  String get bannerBaslik => 'Tajuk Banner';

  @override
  String get reklamlariEtkinlestirAciklama =>
      'Mendayakan peletakan iklan asli dan skrip merentas tapak web.';

  @override
  String get saatOnce => 'jam yang lalu';

  @override
  String get lutfenBirBaslikGirin => 'Sila masukkan tajuk';

  @override
  String get sponsorlu => 'Ditaja';

  @override
  String get sponsorluIcerik => 'Kandungan Tajaan';

  @override
  String get gorsel => 'Imej';

  @override
  String get kanallardaAra => 'Cari dalam saluran...';

  @override
  String get sen => 'awak';

  @override
  String get tartismaBasariylaOlusturuldu =>
      'Perbincangan berjaya diterbitkan!';

  @override
  String get oku => 'Baca';

  @override
  String get tartismaIcerikHint =>
      'Apakah pendapat anda? Tulis butiran di sini...';

  @override
  String get hikayeSec => 'Pilih Cerita';

  @override
  String get tartismaBasligiHint =>
      'Tulis tajuk yang menarik yang meringkaskan topik utama...';

  @override
  String get sponsorluIcerikAciklama =>
      'Pengesyoran terpilih dan pengumuman penerbit untuk komuniti kami.';

  @override
  String get baglantiPanoyaKopyalandi => 'Pautan disalin ke papan keratan!';

  @override
  String get haftaninYazarlari => 'Penulis Minggu ini';

  @override
  String get egik => 'Italic';

  @override
  String get birHataOlustu => 'Ralat berlaku';

  @override
  String get teoriVeInceleme => 'Teori & Kajian';

  @override
  String get yenile => 'Segarkan semula';

  @override
  String get gorselEkle => 'Tambah Imej';

  @override
  String get ayarlarBasariylaKaydedildi => 'Tetapan berjaya disimpan!';

  @override
  String get lutfenBirIcerikGirin => 'Sila masukkan kandungan perbincangan';

  @override
  String get yazarlarYukleniyor => 'Memuatkan penulis...';

  @override
  String get ozelSponsorBannerAyarlari =>
      'Tetapan Penaja / Sepanduk Promosi Tersuai';

  @override
  String get sonucBulunamadi => 'Tiada hasil ditemui';

  @override
  String get ornekBannerAciklama =>
      'cth.: Temui siri fantasi baharu kami sekarang!';

  @override
  String get yeniBirTartismaBaslat => 'Mulakan Perbincangan Baru';

  @override
  String get iptal => 'Batal';

  @override
  String get dakikaOnce => 'minit yang lalu';

  @override
  String get mesajlar => 'Mesej';

  @override
  String get toplulukKurallariKisa =>
      'Gunakan bahasa hormat, beri amaran tentang perosak dan hormati hak cipta.';

  @override
  String get ornekBannerBaslik => 'cth.: Buku Pilihan Minggu Ini';

  @override
  String get birKanalSecin => 'Pilih Saluran';

  @override
  String get reklamAyarlariniKaydet => 'Simpan Tetapan Iklan';

  @override
  String get bannerHedefBaglanti => 'Pautan Sasaran Sepanduk (URL)';

  @override
  String get kanallar => 'Saluran';

  @override
  String get reklamlariEtkinlestir => 'Dayakan Iklan';

  @override
  String get tartismaBasligi => 'Tajuk Perbincangan';

  @override
  String get kalin => 'berani';

  @override
  String get hikayeAraHint => 'Cari tajuk cerita atau pengarang...';

  @override
  String get bagliHikaye => 'Kisah Terlampir';

  @override
  String get yeniBirSohbetBaslatin =>
      'Cari atau gunakan butang mesej baharu untuk mula bersembang dengan pembaca atau penulis.';

  @override
  String get tartismayiYayinla => 'Terbitkan Perbincangan';

  @override
  String get profil => 'Profil';

  @override
  String get yazarlikTavsiyesi => 'Nasihat Penulisan';

  @override
  String get kod => 'Kod';

  @override
  String get reklamYonetimi => 'Pengurusan Iklan';

  @override
  String get dusunceleriniTopluluklaPaylas =>
      'Kongsi pendapat, teori atau soalan anda dengan komuniti...';

  @override
  String get reklamYonetimiAciklama =>
      'Konfigurasikan ruang iklan dan penaja di seluruh tapak web.';

  @override
  String get toplulukKurallari => 'Garis Panduan Komuniti';

  @override
  String get hikayeHakkinda => 'Tentang Cerita';

  @override
  String get bannerAciklama => 'Penerangan Sepanduk';

  @override
  String get bannerGorselUrl => 'URL Imej Sepanduk';

  @override
  String get direktMesajlar => 'Mesej Langsung';

  @override
  String get kesfet => 'Teroka';

  @override
  String get birSohbetSecin => 'Pilih Sembang';

  @override
  String get pulseSixtyLanguagesLiterature => 'Kesusasteraan dalam 60 Bahasa';

  @override
  String get pulseAudioStoriesAndNarration => 'Cerita Audio & Narasi';

  @override
  String get pulseInteractiveAndCoAuthored => 'Interaktif & Pelbagai Penulis';

  @override
  String get pulseWriterAndReaderClubs => 'Kelab Penulis & Pembaca';

  @override
  String get appleSignInAdminTitle => 'Log masuk dengan Apple';

  @override
  String get appleSignInAdminSubtitle =>
      'Tunjukkan atau sembunyikan pilihan Log masuk dengan Apple untuk pengguna web dan mudah alih.';

  @override
  String get secureAuthNote =>
      'Log masuk selamat & disulitkan • Privasi anda dilindungi';

  @override
  String get kitapKulubu => 'Kelab Buku';

  @override
  String get yazarlikTavsiyeleri => 'Nasihat Penulisan';

  @override
  String get karakterAnalizi => 'Analisis Watak';

  @override
  String get evrenTasarimi => 'Pembinaan Dunia';

  @override
  String get sesliHikayeler => 'Cerita Audio';

  @override
  String get codexUyesi => 'Ahli Codex';

  @override
  String get tartisma => 'Perbincangan';

  @override
  String get tumAkis => 'Semua Suapan';

  @override
  String get populerVeTrend => 'Popular & Arah Aliran';

  @override
  String get benimBasliklarim => 'Topik Saya';

  @override
  String get okur => 'Pembaca';

  @override
  String get anladim => 'FAHAM';

  @override
  String get baglantiyiKopyala => 'Salin Pautan';

  @override
  String get tartisBaglantiKopyalandi =>
      'Pautan perbincangan disalin ke papan keratan!';

  @override
  String get buYorumuSilmekIstediginize =>
      'Adakah anda pasti mahu memadamkan ulasan ini?';

  @override
  String get yorumuSil => 'Padam Ulasan';

  @override
  String get userProfileNotFoundDesc =>
      'Profil pengguna yang anda cari tidak wujud atau telah dipadamkan.';

  @override
  String get accountDeleted => 'Akaun Dipadamkan';

  @override
  String get accountDeletedDesc =>
      'Pengguna ini telah memadamkan akaun mereka atau akaun itu tidak lagi aktif.';

  @override
  String get yazaraAboneOl => 'Langgan Pengarang';

  @override
  String get jetonPaketleri => 'Pakej Syiling';

  @override
  String get codyBaglantisiKopyalandi =>
      'Pautan Cody\'s disalin ke papan keratan!';

  @override
  String get seckinIcerik => 'Kandungan Premium';

  @override
  String get yazarProfilineGit => 'PERGI KE PROFIL';

  @override
  String get kayitliKitaplar => 'Cerita Disimpan';

  @override
  String get kutuphanemdeAraHint => 'Cari dalam pustaka (tajuk, pengarang)...';

  @override
  String get sonEklenenler => 'Baru Ditambah';

  @override
  String get sonOkunanlar => 'Baru Dibaca';

  @override
  String get dilVeBolge => 'Bahasa & Wilayah';

  @override
  String get gorselIipucu => 'Petua Imej';

  @override
  String get galeriyiAc => 'Buka Galeri';

  @override
  String get versiyon => 'Versi';

  @override
  String get bugunKatildin => 'Menyertai hari ini';

  @override
  String get bugunKatildi => 'Menyertai hari ini';

  @override
  String get henuzHicbirYazaraAboneDegilsiniz =>
      'Anda belum melanggan mana-mana pengarang.';

  @override
  String get sevdiginizYazarlariDesteklemekIcin =>
      'Anda boleh melanggan penulis kegemaran anda untuk menyokong mereka.';

  @override
  String get toplamAbonelik => 'Jumlah Langganan';

  @override
  String get sizeOzelAvantajlar => 'Faedah Eksklusif Anda:';

  @override
  String get bolumOkundu => 'bab dibaca';

  @override
  String get kararSorusu => 'Soalan Keputusan';

  @override
  String get kararSorusuOrnek => 'cth. Patutkah Sarah membuka pintu?';

  @override
  String get henuzAbonenizBulunmuyor => 'Anda belum mempunyai pelanggan.';

  @override
  String get satinAlAction => 'BELI';

  @override
  String get tumunuSatinAl => 'Beli Semua Bab';

  @override
  String get tumBolumleriTekSeferdeAc => 'Buka kunci semua bab sekaligus';

  @override
  String get tumBolumlerAcildi => 'Semua bab dibuka kunci! 🎉';

  @override
  String get fiyatlandirmaGuncellendi => 'Harga berjaya dikemas kini! 🎉';

  @override
  String get premiumBolumlerUcretDuzenle =>
      'Tetapkan harga bab dan buka kunci pukal';

  @override
  String get yetersizBakiyeHata => 'Baki tidak mencukupi atau ralat berlaku.';

  @override
  String get readAction => 'Baca';

  @override
  String get inceleAction => 'Lihat';

  @override
  String get yeniListeOlustur => 'Cipta Senarai Baharu';

  @override
  String get koleksiyonOlusturuldu => 'Koleksi dicipta!';

  @override
  String get listeyiSil => 'Padam Senarai';

  @override
  String get listeSilindi => 'Senarai dipadamkan.';

  @override
  String get inLibrary => 'Dalam Pustaka';

  @override
  String get addToLibrary => 'Tambah ke Pustaka';

  @override
  String get harikaExclamation => 'Hebat!';

  @override
  String get abonelereSunulanAvantajlar => 'Faedah untuk Pelanggan:';

  @override
  String get toplamAbone => 'Jumlah Pelanggan';

  @override
  String get communityNewsHeadline => 'Nadi Komuniti';

  @override
  String get communityLiveBadge => 'LANGSUNG';

  @override
  String communityUserJoined(String name) {
    return '$name telah menyertai Codex! Selamat datang! 🎉';
  }

  @override
  String communityFirstStoryPublished(String name, String title) {
    return '$name menerbitkan buku pertama mereka: «$title» 📚';
  }

  @override
  String communityNewStoryPublished(String name, String title) {
    return '$name berkongsi cerita baharu: «$title» ✨';
  }

  @override
  String communityStoryTrending(String title) {
    return '«$title» sedang sohor kini! 🔥';
  }

  @override
  String get communityJustNow => 'Sebentar tadi';

  @override
  String get communityViewAction => 'Lihat';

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
  String get exploreSubtitle => 'Temui cerita, alam semesta dan pengarang';

  @override
  String get popularGenres => 'Genre Popular';

  @override
  String get genresCountSuffix => 'Genre';

  @override
  String get curatedBadge => 'Pilihan';

  @override
  String get topTenBadge => 'TOP 10';

  @override
  String get trendingRankBadge => 'TRENDING';

  @override
  String get storyCountUnit => 'karya';

  @override
  String get codexOriginalBadge => 'CODEX ASLI';

  @override
  String get newReleases => 'Keluaran Baru';

  @override
  String get popularAuthors => 'Pengarang Popular';

  @override
  String get anonymousUser => 'Tanpa nama';

  @override
  String get newBadge => 'BARU';

  @override
  String get chapterDecisionPoll => 'TINJAUAN KEPUTUSAN AKHIR BAB';

  @override
  String get pollClosed => 'Ditutup';

  @override
  String pollSubtitleDesc(int count) {
    return 'Pengarang boleh membentuk bab seterusnya berdasarkan undian terbanyak • $count undi';
  }

  @override
  String pollVoteCount(int count) {
    return '$count undi';
  }

  @override
  String get endOfChapterPollTitle => 'Tinjauan Keputusan / Ramalan Akhir Bab';

  @override
  String get addEndOfChapterPoll => 'Tambah Tinjauan Akhir Bab';

  @override
  String get endOfChapterPollDesc =>
      'Pembaca boleh mengundi pilihan cerita pada akhir bab.';

  @override
  String get updateChapterAndPollDesc =>
      'Kemas kini perubahan dan tetapan tinjauan.';

  @override
  String get pollBadge => 'Tinjauan';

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
