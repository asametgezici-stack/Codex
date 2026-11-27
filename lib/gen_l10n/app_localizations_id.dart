// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appName => 'Kodeks';

  @override
  String get codyTitle => 'milik Cody';

  @override
  String get codySubtitle => 'Temukan cerita baru dengan menggesek';

  @override
  String get publish => 'Publikasikan';

  @override
  String get selectStoryOptional => '1. Pilih Cerita (Opsional)';

  @override
  String get noStoryNeeded =>
      'Anda tidak perlu menautkan postingan Anda ke sebuah cerita.';

  @override
  String get independentPost => 'Pos Independen';

  @override
  String get selectColor => 'Pilih Warna';

  @override
  String get sendMessage => 'Kirim sebagai Pesan';

  @override
  String codyShareText(String teaserText) {
    return '$teaserText\n\nSaya menemukan Cody hebat ini di aplikasi Codex! ✨\nUnduh sekarang: play.google.com/store/apps/details?id=com.codex.story.official';
  }

  @override
  String get createCody => 'Buat Cody';

  @override
  String get livePreview => 'PRATINJAU LANGSUNG';

  @override
  String get quoteHint => 'Tulis kutipan yang menarik di sini...';

  @override
  String get gradientPresets => 'Preset Gradien';

  @override
  String get codySuccess => 'Cody berhasil menambahkan! 🎉';

  @override
  String get codyEmpty => 'Belum ada Cody.';

  @override
  String get saved => 'Disimpan';

  @override
  String get savedTeasersSubtitle => 'Postingan Anda yang disimpan';

  @override
  String get noSavedTeasers => 'Anda belum menyimpan postingan apa pun.';

  @override
  String get readingList => 'DAFTAR BACAAN';

  @override
  String get premiumMembership => 'Keanggotaan Premium';

  @override
  String get premiumBenefit => 'Membaca & menulis tanpa batas';

  @override
  String get readingHistory => 'Membaca Sejarah';

  @override
  String get coinStore => 'Toko Koin';

  @override
  String get dayMode => 'Modus Siang';

  @override
  String get nightMode => 'Modus Malam';

  @override
  String get helpSupport => 'Bantuan & Dukungan';

  @override
  String get shareApp => 'Bagikan Aplikasi';

  @override
  String get viewProfile => 'Lihat Profil';

  @override
  String get shareAppText =>
      'Codex - Platform Membaca & Menulis Cerita\n\nTemukan ribuan cerita, tulis cerita Anda sendiri!\n\nhttps://play.google.com/store/apps/details?id=com.codex.story.official';

  @override
  String get discover => 'Temukan';

  @override
  String get noDiscoverContent => 'Belum ada konten untuk ditemukan.';

  @override
  String sharedTeaser(String title) {
    return 'Berbagi Cody: $title';
  }

  @override
  String sentTo(String name) {
    return 'Dikirim ke $name';
  }

  @override
  String get sendToFriend => 'Kirim ke Teman';

  @override
  String get searchFriend => 'Cari teman...';

  @override
  String get ok => 'Oke';

  @override
  String get cancel => 'Batalkan';

  @override
  String get delete => 'Hapus';

  @override
  String error(String errorMessage) {
    return 'Kesalahan: $errorMessage';
  }

  @override
  String get loading => 'Memuat...';

  @override
  String get trendingStories => 'Cerita Trending 🔥';

  @override
  String get bestOfWeek => 'Terbaik Minggu Ini';

  @override
  String get bestOfWeekDesc => 'Paling banyak dibaca minggu ini';

  @override
  String get hiddenGems => 'Permata Tersembunyi';

  @override
  String get hiddenGemsDesc => 'Menunggu untuk ditemukan';

  @override
  String get shortAndSweet => 'Pendek & Manis';

  @override
  String get shortAndSweetDesc =>
      'Cerita yang bisa Anda selesaikan dalam sekali duduk';

  @override
  String get featuredCollections => 'Koleksi Unggulan';

  @override
  String get freshAuthors => 'PENULIS SEGAR 🌟';

  @override
  String get waitingToBeDiscovered => 'MENUNGGU UNTUK DITEMUKAN 💎';

  @override
  String get whatsYourMood => 'Bagaimana suasana hatimu?';

  @override
  String get moodSad => 'Sedih';

  @override
  String get moodExciting => 'Menyenangkan';

  @override
  String get moodRomantic => 'Romantis';

  @override
  String get moodScary => 'Menakutkan';

  @override
  String get moodRelaxing => 'Santai';

  @override
  String get moodMysterious => 'Misterius';

  @override
  String get moodFunny => 'Lucu';

  @override
  String get processing => 'Memproses...';

  @override
  String get save => 'Simpan';

  @override
  String get update => 'Pembaruan';

  @override
  String get add => 'Tambahkan';

  @override
  String get close => 'Tutup';

  @override
  String get send => 'Kirim';

  @override
  String get share => 'Bagikan';

  @override
  String get message => 'Pesan';

  @override
  String get linkCopied => 'Tautan disalin ke papan klip';

  @override
  String get edit => 'Sunting';

  @override
  String get remove => 'Hapus';

  @override
  String get unknown => 'Tidak diketahui';

  @override
  String get status => 'Status';

  @override
  String get reject => 'Tolak';

  @override
  String get pay => 'Bayar';

  @override
  String get price => 'Harga';

  @override
  String get yes => 'Ya';

  @override
  String get no => 'Tidak';

  @override
  String get all => 'Semua';

  @override
  String loginFailed(String error) {
    return 'Gagal masuk: $error';
  }

  @override
  String generalError(String message) {
    return 'Kesalahan Umum: $message';
  }

  @override
  String get googleUser => 'Pengguna Google';

  @override
  String get defaultBioReader => 'Halo, saya pembaca baru!';

  @override
  String get defaultBioWriter => 'Halo, saya seorang penulis baru!';

  @override
  String get fillAllFields => 'Silakan isi semua kolom.';

  @override
  String get ageRestrictionError =>
      'Anda harus berusia minimal 13 tahun untuk menggunakan aplikasi ini.';

  @override
  String get unknownError => 'Terjadi kesalahan, silakan coba lagi.';

  @override
  String get login => 'Masuk';

  @override
  String get signup => 'Daftar';

  @override
  String get email => 'Surel';

  @override
  String get invalidEmail => 'Anda memasukkan alamat email yang tidak valid.';

  @override
  String get username => 'Nama pengguna';

  @override
  String get usernameHint => 'Contoh: kutu buku';

  @override
  String get usernameLengthError => 'Setidaknya 4 karakter.';

  @override
  String get usernameSpaceError => 'Tidak boleh berisi spasi.';

  @override
  String get password => 'Kata sandi';

  @override
  String get passwordLengthError => 'Setidaknya 6 karakter.';

  @override
  String get gender => 'Jenis Kelamin';

  @override
  String get female => 'Perempuan';

  @override
  String get male => 'Laki-laki';

  @override
  String get preferNotToSay => 'Memilih untuk tidak mengatakannya';

  @override
  String get birthDate => 'Tanggal Lahir';

  @override
  String get select => 'Pilih';

  @override
  String get or => 'atau';

  @override
  String get google => 'Google';

  @override
  String get noAccountSignup => 'Belum punya akun? Daftar';

  @override
  String get haveAccountLogin => 'Sudah punya akun? Masuk';

  @override
  String get oneLastStep => 'Satu langkah terakhir! 🎉';

  @override
  String get completeInfoToContinue =>
      'Lengkapi informasi Anda untuk melanjutkan.';

  @override
  String get chooseUsername => 'Pilih Nama Pengguna';

  @override
  String get completeRegistration => 'Pendaftaran Lengkap';

  @override
  String get loginNeededTitle => 'Diperlukan Masuk';

  @override
  String get loginNeededSubtitle =>
      'Anda harus masuk untuk melakukan tindakan ini.';

  @override
  String get signInWithGoogle => 'Masuk dengan Google';

  @override
  String get signInWithApple => 'Masuk dengan Apple';

  @override
  String get otherLoginOptions => 'Opsi Masuk Lainnya';

  @override
  String get writerPortal => 'PORTAL PENULIS';

  @override
  String get continuingStories => 'BERLANGSUNG';

  @override
  String get completedStories => 'SELESAI';

  @override
  String get saving => 'MENYIMPAN...';

  @override
  String get storyPublished => 'CERITA DITERBITKAN!';

  @override
  String get draftCreated => 'DRAFT DIBUAT!';

  @override
  String get writeNewStory => 'TULIS CERITA BARU';

  @override
  String get noCompletedStories => 'Anda belum memiliki cerita yang lengkap.';

  @override
  String get noStoriesYet => 'Anda belum punya cerita apa pun.';

  @override
  String get untitled => 'TANPA JUDUL';

  @override
  String get draft => 'DRAFT';

  @override
  String get createNewStory => 'BUAT CERITA BARU';

  @override
  String get create => 'BUAT';

  @override
  String get selectCover => 'PILIH PENUTUP';

  @override
  String get storyTitleLabel => 'JUDUL CERITA';

  @override
  String get categoriesLabel => 'KATEGORI (PILIH HANYA 1)';

  @override
  String get selectCategory => 'PILIH KATEGORI';

  @override
  String get selectCategorySingle => 'PILIH KATEGORI (HANYA 1)';

  @override
  String get heroes => 'PAHLAWAN';

  @override
  String get addCharacterName => 'TAMBAHKAN NAMA KARAKTER';

  @override
  String get targetAudience => 'TARGET AUDIENSI';

  @override
  String get adultLabel => 'DEWASA (18+)';

  @override
  String get descriptionIntro => 'DESKRIPSI / INTRO';

  @override
  String get writeIntroWithAI => 'Tulis Intro dengan AI';

  @override
  String get summaryHint =>
      'Tulis intro atau ringkasan yang memikat pembaca...';

  @override
  String get addTagHint => 'Tambahkan Tag (Tekan Enter)';

  @override
  String get copyrights => 'HAK CIPTA';

  @override
  String get copyrightType => 'JENIS HAK CIPTA';

  @override
  String get allRightsReserved => 'Semua Hak Dilindungi Undang-undang';

  @override
  String get allRightsReservedDesc =>
      'Penulis memiliki semua hak atas karya ini. Tidak ada bagian yang boleh direproduksi tanpa izin.';

  @override
  String get publicDomain => 'Domain Publik';

  @override
  String get publicDomainDesc =>
      'Karya ini bebas dari batasan hak cipta. Siapa pun dapat menggunakan, memodifikasi, dan mendistribusikannya.';

  @override
  String get creativeCommonsAttribution => 'Creative Commons (Atribusi)';

  @override
  String get creativeCommonsAttributionDesc =>
      'Orang lain dapat membagikan dan mengadaptasi karya ini selama mereka memberikan penghargaan yang pantas kepada penulisnya.';

  @override
  String get creativeCommonsNonCommercial => 'Creative Commons (Non-Komersial)';

  @override
  String get creativeCommonsNonCommercialDesc =>
      'Orang lain dapat membagikan dan mengadaptasi karya ini untuk tujuan non-komersial saja, dengan kredit.';

  @override
  String get copyrightAccept =>
      'Saya telah membaca aturan hak cipta dan saya setuju bahwa cerita saya asli.';

  @override
  String get aiRequirementWarning =>
      'Silakan masukkan Judul, Kategori, dan setidaknya satu Karakter untuk AI.';

  @override
  String get aiGenerating => 'AI sedang menulis intro cerita... 🤖';

  @override
  String get introCreated => 'Intro dibuat! ✨';

  @override
  String get aiNoResponse => 'AI tidak bisa merespons.';

  @override
  String get draftManagement => 'DRAFT MANAJEMEN';

  @override
  String get published => 'DITERBITKAN';

  @override
  String get completed => 'SELESAI';

  @override
  String get storyCompletedMsg =>
      'Cerita akan ditandai sebagai SELESAI.\nIni menunjukkan cerita sudah selesai dan tidak ada chapter baru yang akan datang.\n\nCerita akan berpindah ke tab \'Selesai\'.';

  @override
  String get storyContinuingMsg =>
      'Cerita akan ditandai sebagai Sedang Berlangsung dan dipindahkan ke tab \'Sedang Berlangsung\'.';

  @override
  String get completeStoryQuestion => 'Cerita Lengkap?';

  @override
  String get continueStoryQuestion => 'Lanjutkan Cerita?';

  @override
  String get storyCompletedSuccess => 'Cerita selesai! 🎉';

  @override
  String get storyReactivated => 'Cerita diaktifkan kembali.';

  @override
  String get editStoryDetails => 'Edit Detail Cerita';

  @override
  String get isStoryPaidQuestion => 'Apakah cerita ini akan dibayar?';

  @override
  String get publishing => 'Penerbitan...';

  @override
  String get storyPublishedSuccess => 'Cerita Diterbitkan!';

  @override
  String get chapterUpdated => 'Bab diperbarui!';

  @override
  String get chapterAdded => 'Bab Ditambahkan';

  @override
  String get wordCountBonus => '🌟 1000+ kata! Poin diperoleh.';

  @override
  String get chapterDeleted => 'Bab dihapus.';

  @override
  String get deleteStoryQuestion => 'HAPUS CERITA?';

  @override
  String get deleteStoryWarning =>
      'Tindakan ini tidak dapat dibatalkan.\n\n- Cerita akan dihapus dari database.\n- Semua bab akan dihapus.\n- Ini akan dihapus dari perpustakaan pembaca.\n\nApa kamu yakin?';

  @override
  String get yesDelete => 'Ya, Hapus';

  @override
  String get generalStats => 'STATISTIK UMUM';

  @override
  String get totalWords => 'JUMLAH KATA';

  @override
  String get totalComments => 'JUMLAH KOMENTAR';

  @override
  String get totalLikes => 'JUMLAH SUKA';

  @override
  String get readDuration => 'DURASI BACA';

  @override
  String get chapterInteractionAnalysis => 'ANALISIS INTERAKSI BAB';

  @override
  String get mostRatedChapter => 'BAB YANG PALING DIPERINGKAT';

  @override
  String get mostCommentedChapter => 'BAB YANG PALING KOMENTAR';

  @override
  String get scopeAnalysis => 'ANALISIS RUANG LINGKUP';

  @override
  String get longestChapter => 'BAB TERPANJANG';

  @override
  String get shortestChapter => 'BAB TERPENDEK';

  @override
  String get noData => 'Tidak Ada Data';

  @override
  String get noChaptersAdded => 'BELUM ADA BAB YANG DITAMBAHKAN.';

  @override
  String get scheduled => 'DIJADWALKAN';

  @override
  String get publishToAddChapters =>
      'PUBLIKASIKAN CERITA TERLEBIH DAHULU UNTUK MENAMBAH BAB.';

  @override
  String get writeNewChapter => 'TULIS BAB BARU';

  @override
  String get untitledChapter => 'Bab Tanpa Judul';

  @override
  String get editorLoadError => 'Kesalahan memuat editor';

  @override
  String get chapterUpper => 'BAB';

  @override
  String get aiWriterAssistant => '✨ Asisten Penulis AI';

  @override
  String get continueStory => 'Lanjutkan Cerita';

  @override
  String get aiContinueDesc => 'Analisis bab sebelumnya dan lanjutkan.';

  @override
  String get createDraftScene => 'Membuat Draf / Adegan';

  @override
  String get aiDraftDesc => 'Berikan topik dan karakter, hasilkan adegan.';

  @override
  String get fixGrammar => 'Perbaiki Tata Bahasa & Alur';

  @override
  String get aiFixDesc => 'Mengedit teks saat ini.';

  @override
  String get sceneCreator => 'Pencipta Adegan';

  @override
  String get sceneTopic => 'Tema Adegan/Acara';

  @override
  String get sceneTopicHint => 'Contoh: Ahmed menemukan peti tua...';

  @override
  String get sceneCharacters => 'Karakter dalam Adegan';

  @override
  String get sceneCharactersHint => 'Contoh: Ahmed, Ayse...';

  @override
  String get aiReadingHistory =>
      'Membaca bab-bab sebelumnya dan melanjutkan... 📖';

  @override
  String get storyContinued => 'Cerita berlanjut! ✨';

  @override
  String get turkish => 'Turki';

  @override
  String get english => 'bahasa Inggris';

  @override
  String get russian => 'Rusia';

  @override
  String get german => 'Jerman';

  @override
  String get french => 'Perancis';

  @override
  String get spanish => 'Spanyol';

  @override
  String get italian => 'Italia';

  @override
  String get aiThinking => 'AI sedang berpikir... 🤖';

  @override
  String get added => 'Ditambahkan';

  @override
  String get aiResults => 'Hasil AI';

  @override
  String get publishingOptions => 'Opsi Penerbitan';

  @override
  String get publishNow => 'Publikasikan Sekarang';

  @override
  String get publishNowDesc => 'Bab menjadi terlihat segera.';

  @override
  String get schedulePublish => 'Jadwalkan Publikasi';

  @override
  String get schedulePublishDesc => 'Gulir untuk memilih tanggal dan waktu.';

  @override
  String get selectDate => 'Pilih Tanggal';

  @override
  String get deleteChapter => 'Hapus Bab';

  @override
  String get deleteChapterConfirm =>
      'Apakah Anda yakin ingin menghapus bab ini?';

  @override
  String get draftSaved => 'Draf disimpan.';

  @override
  String get editChapter => 'Sunting Bab';

  @override
  String get newChapter => 'Babak Baru';

  @override
  String get chapterTitleLabel => 'Judul Bab';

  @override
  String wordCount(int count) {
    return '$count Kata-kata';
  }

  @override
  String get attention => 'PERHATIAN!';

  @override
  String get seederWarning =>
      'Ini akan menambah 50 pengguna dan ratusan cerita ke database. Melanjutkan?';

  @override
  String get seederSuccess => 'Data pengujian berhasil dibuat!';

  @override
  String get fixingData => 'Memperbaiki data... Harap tunggu.';

  @override
  String get dataFixed =>
      'Data berhasil diperbaiki! Anda dapat mencari sekarang.';

  @override
  String get logoUpdated => 'LOGO DIPERBARUI!';

  @override
  String get logoReset => 'SETEL ULANG KE LOGO DEFAULT.';

  @override
  String get paymentSuccess => 'PEMBAYARAN BERHASIL.';

  @override
  String get requestRejected => 'PERMINTAAN DITOLAK';

  @override
  String get userVerified => 'DIVERIFIKASI PENGGUNA! CENTANG BIRU DIBERIKAN.';

  @override
  String get featuredLimitError =>
      'ANDA HANYA BISA MENAMBAHKAN 5 BUKU UNTUK DITAMPILKAN.';

  @override
  String get addedToFeatured => 'BUKU DITAMBAHKAN KE SHOWCASE!';

  @override
  String get removedFromFeatured => 'BUKU DIHAPUS DARI SHOWCASE!';

  @override
  String get addNewPackage => 'TAMBAHKAN PAKET BARU';

  @override
  String get editPackage => 'EDIT PAKET';

  @override
  String get coinAmountHint => 'JUMLAH KOIN (CONTOH: 100)';

  @override
  String get priceHint => 'HARGA (TL) (Contoh: 39,99)';

  @override
  String get deleteConfirmation => 'Hapus Konfirmasi';

  @override
  String get packageDeleteWarning => 'PAKET INI AKAN DIHAPUS DARI TOKO.';

  @override
  String get adminPanel => 'PANEL ADMIN';

  @override
  String get dashboard => 'DASBOR';

  @override
  String get sales => 'PENJUALAN';

  @override
  String get payments => 'PEMBAYARAN';

  @override
  String get approvals => 'PERSETUJUAN';

  @override
  String get store => 'TOKO';

  @override
  String get showcase => 'TAMPILKAN';

  @override
  String get settings => 'PENGATURAN';

  @override
  String get generalStatus => 'STATUS UMUM';

  @override
  String get totalRevenue => 'JUMLAH PENDAPATAN';

  @override
  String get totalExpense => 'JUMLAH BEBAN';

  @override
  String get netProfit => 'LABA BERSIH';

  @override
  String get totalSales => 'JUMLAH PENJUALAN';

  @override
  String get paidRequests => 'PERMINTAAN BERBAYAR';

  @override
  String get databaseTools => 'ALAT DATABASE';

  @override
  String get createTestData => 'BUAT DATA UJI (50 PENGGUNA)';

  @override
  String get fixData => 'PERBAIKI DATA YANG ADA (Tambahkan Kata Kunci)';

  @override
  String get searchNameOrEmail => 'CARI NAMA ATAU EMAIL';

  @override
  String get noRecordFound => 'TIDAK ADA REKAM YANG DITEMUKAN.';

  @override
  String get noRequests => 'TIDAK ADA BANDING.';

  @override
  String get noPendingRequests => 'TIDAK ADA BANDING YANG TERTUNDA.';

  @override
  String get noEmail => 'TIDAK ADA EMAIL';

  @override
  String get noPackagesAdd => 'TIDAK ADA PAKET. TAMBAHKAN (+)';

  @override
  String get codexCoin => 'KOIN KODEKS';

  @override
  String get searchBookTitle => 'CARI JUDUL BUKU...';

  @override
  String get bookNotFound => 'BUKU TIDAK DITEMUKAN.';

  @override
  String showcaseNumber(int number) {
    return 'Nomor Etalase: $number';
  }

  @override
  String get addToShowcase => 'TAMBAHKAN KE TAMPILKAN';

  @override
  String get full5of5 => 'PENUH (5/5)';

  @override
  String get appearanceLogo => 'PENAMPILAN & LOGO';

  @override
  String get currentLogo => 'LOGO SAAT INI';

  @override
  String get uploadLogo => 'UNGGAH LOGO';

  @override
  String get resetToDefault => 'RESET KE DEFAULT';

  @override
  String logoSize(int size) {
    return 'UKURAN LOGO: ${size}px';
  }

  @override
  String get themeColors => 'WARNA TEMA';

  @override
  String get primaryColor => 'Warna Primer';

  @override
  String get backgroundColor => 'WARNA LATAR BELAKANG';

  @override
  String get pickColor => 'Pilih Warna';

  @override
  String get editorsChoice => 'PILIHAN EDITOR';

  @override
  String get readNow => 'BACA SEKARANG';

  @override
  String get storiesOfTheDay => 'CERITA HARI INI 📅';

  @override
  String get completedStoriesSection => 'CERITA SELESAI ✅';

  @override
  String get codexPicks => 'PILIHAN CODEX ✨';

  @override
  String get immersiveStories => 'CERITA YANG MENAKJUBKAN 😲';

  @override
  String get codexOriginals => 'KODEKS ASLI';

  @override
  String get popularTrend => 'POPULER & TREN';

  @override
  String get browseCategories => 'JELAJAHI KATEGORI';

  @override
  String get homeTab => 'Rumah';

  @override
  String get exploreTab => 'JELAJAHI';

  @override
  String get writeTab => 'Menulis';

  @override
  String get libraryTab => 'PERPUSTAKAAN';

  @override
  String get profileTab => 'PROFIL';

  @override
  String get codexAiEnabled => 'CODEX AI DIAKTIFKAN';

  @override
  String get aiRequirementTitle => '💡 Persyaratan Sistem';

  @override
  String get aiRequirementBody =>
      'Codex AI adalah kecerdasan berkinerja tinggi yang memungkinkan interaksi real-time dengan karakter cerita. Untuk pengalaman terbaik, kami merekomendasikan spesifikasi berikut:';

  @override
  String get aiWarningRisk =>
      '⚠️ Peringatan: Perangkat di bawah persyaratan mungkin mengalami kelambatan atau kerusakan yang tidak terduga.';

  @override
  String get aiMinRam => '• RAM minimal 4GB (disarankan 6GB+)';

  @override
  String get aiGpuRequired => '• GPU dengan dukungan OpenCL';

  @override
  String get startAiChat => 'Mulai Obrolan AI';

  @override
  String get writersOfWeek => 'PENULIS MINGGU INI';

  @override
  String get mostActive => 'PALING AKTIF';

  @override
  String get continueReading => 'LANJUTKAN MEMBACA';

  @override
  String get whereYouLeftOff => 'Dimana Anda Tinggalkan';

  @override
  String get noStories => 'Belum ada cerita.';

  @override
  String get writersFlow => 'Aliran Penulis';

  @override
  String get storyDownloading => 'Pengunduhan Cerita...';

  @override
  String get downloadComplete => 'Unduh Selesai!';

  @override
  String get deleteConfirmationTitle => 'Hapus?';

  @override
  String get deleteConfirmationBody =>
      'Cerita ini akan dihapus dari perangkat Anda.';

  @override
  String get downloadsDeleted => 'Unduhan Dihapus.';

  @override
  String get addedToLibrary => 'Ditambahkan ke Perpustakaan!';

  @override
  String get removedFromLibrary => 'Dihapus dari Perpustakaan.';

  @override
  String get offlineWarning => 'Tidak ada internet dan cerita tidak diunduh.';

  @override
  String get offlineSelectChapter => 'Mode Offline: Silakan pilih satu bab.';

  @override
  String get noChapters => 'Belum ada bab.';

  @override
  String get chapter => 'Bab';

  @override
  String get chapters => 'bab';

  @override
  String get chapterNotDownloaded => 'Bab ini tidak diunduh!';

  @override
  String get lockedChapter => 'Bab Terkunci';

  @override
  String get lockedContentWarning =>
      'Ini adalah konten Codex Asli. Anda harus membuka kunci untuk membaca.';

  @override
  String get unlock => 'Buka kunci';

  @override
  String get unlockCost => 'Biaya: 5 Koin';

  @override
  String get chapterUnlockedEnjoy => 'Bab Tidak Terkunci! Menikmati.';

  @override
  String get insufficientCoins => 'Koin Tidak Cukup';

  @override
  String get insufficientCoinsBody =>
      'Anda tidak memiliki cukup saldo. Pergi ke toko?';

  @override
  String get goToStore => 'Pergi ke Toko';

  @override
  String get tipSent => 'Tip Terkirim!';

  @override
  String get supportAuthor => 'Penulis Dukungan';

  @override
  String get supportAuthorBody =>
      'Jika Anda menyukai cerita ini, Anda dapat mengirimkan Koin untuk mendukung penulisnya.';

  @override
  String get likes => 'Suka';

  @override
  String get comments => 'Komentar';

  @override
  String get views => 'dilihat';

  @override
  String get readingTime => 'min baca';

  @override
  String get offlineMode => 'Modus Luar Talian';

  @override
  String get storyDownloadedOfflineMsg =>
      'Cerita ini diunduh. Anda bisa mulai membaca.';

  @override
  String get deleteOfflineData => 'Hapus Cerita (Data Offline)';

  @override
  String get noInternetOrStoryNotFound =>
      'Tidak ada internet atau cerita tidak ditemukan.';

  @override
  String get author => 'Penulis';

  @override
  String get noSummary => 'Tidak ada ringkasan.';

  @override
  String get summary => 'Ringkasan';

  @override
  String get characters => 'Pahlawan';

  @override
  String get adultWarning => 'DEWASA (18+)';

  @override
  String get general => 'Umum';

  @override
  String get copyrightUnknown => 'Hak Cipta Tidak Diketahui';

  @override
  String get startReading => 'Mulai Membaca';

  @override
  String get youMayAlsoLike => 'Anda Mungkin Juga Menyukainya';

  @override
  String get cost5Coins => 'Biaya: 5 Koin';

  @override
  String get chapterUnlockedMsg => 'Bab Tidak Terkunci! Menikmati.';

  @override
  String get tipSentMsg => 'Tip Terkirim!';

  @override
  String get downloadCompleteMsg => 'Unduh Selesai!';

  @override
  String get insufficientBalance => 'SALDO TIDAK CUKUP';

  @override
  String get tipSentSuccess => 'TIPS DIKIRIM! 🎉';

  @override
  String get chapterLockedTitle => 'Bab Terkunci';

  @override
  String get chapterLockedDesc =>
      'Anda harus membuka kunci bab Codex Asli ini untuk membaca.';

  @override
  String get unlockWith5Coins => 'Buka kunci dengan 5 Koin';

  @override
  String get addInlineComment => 'Tambahkan Komentar Sebaris';

  @override
  String get commentedText => 'Teks yang Dikomentari:';

  @override
  String get yourComment => 'Komentar Anda:';

  @override
  String get writeYourOpinion => 'Tulis pendapat Anda...';

  @override
  String get saveComment => 'Simpan Komentar';

  @override
  String get inlineCommentSaved => 'Komentar sebaris disimpan!';

  @override
  String get chapterComments => 'Komentar Bab';

  @override
  String get inlineComments => 'Komentar sebaris';

  @override
  String get beFirstToComment => 'Jadilah yang pertama berkomentar!';

  @override
  String get noInlineComments =>
      'Belum ada komentar sebaris. Pilih teks untuk ditambahkan!';

  @override
  String get writeChapterComment => 'Tulis komentar Anda...';

  @override
  String get commentSent => 'Komentar terkirim!';

  @override
  String get appearanceSettings => 'Pengaturan Penampilan';

  @override
  String get theme => 'Tema';

  @override
  String get dayTheme => 'Hari';

  @override
  String get sepiaTheme => 'sepia';

  @override
  String get nightTheme => 'Malam';

  @override
  String get fontSize => 'Ukuran Huruf';

  @override
  String get fontType => 'Jenis Font';

  @override
  String get defaultFont => 'Bawaan';

  @override
  String get serifFont => 'Serif';

  @override
  String get monospaceFont => 'Ruang tunggal';

  @override
  String get supportWriterTitle => 'PENULIS DUKUNGAN 🎁';

  @override
  String get supportWriterDesc =>
      'Kirim koin untuk berterima kasih kepada penulis.';

  @override
  String get editProfile => 'EDIT PROFIL';

  @override
  String get setProfilePic => 'Tetapkan Gambar Profil';

  @override
  String get setCoverPic => 'Atur Gambar Sampul';

  @override
  String get usernameError =>
      'Nama pengguna minimal harus 4 karakter dan tanpa spasi.';

  @override
  String get basicInfo => 'INFORMASI DASAR';

  @override
  String get displayName => 'NAMA TAMPILAN';

  @override
  String get usernameLabel => 'NAMA PENGGUNA';

  @override
  String get bioLabel => 'BIO';

  @override
  String get details => 'RINCIAN';

  @override
  String get location => 'LOKASI';

  @override
  String get birthDateLabel => 'TANGGAL LAHIR (DD-MM-YYYY)';

  @override
  String get writingStyle => 'Gaya Penulisan';

  @override
  String get website => 'SITUS WEB';

  @override
  String get favGenre => 'Genre Favorit';

  @override
  String get updateFullStory => 'Perbarui Cerita Lengkap';

  @override
  String get updated => 'Diperbarui!';

  @override
  String get writerWallet => 'Dompet Penulis 💰';

  @override
  String get pleaseLogin => 'Silakan masuk.';

  @override
  String get walletNotFound => 'Data dompet tidak ditemukan.';

  @override
  String get activateWallet => 'Aktifkan Dompet';

  @override
  String get totalEarnings => 'Jumlah Penghasilan';

  @override
  String get earned => 'Diperoleh';

  @override
  String get commission => 'Komisi';

  @override
  String get net => 'bersih';

  @override
  String get withdrawMoney => 'Tarik Uang';

  @override
  String get lastTransactions => 'Transaksi Terakhir';

  @override
  String get noTransactions => 'Belum ada transaksi.';

  @override
  String get boughtChapter => 'membeli satu bab';

  @override
  String get withdrawalRequest => 'Permintaan Penarikan';

  @override
  String withdrawableAmount(double amount) {
    return 'Dapat ditarik: $amount ₺';
  }

  @override
  String get fullName => 'Nama Lengkap';

  @override
  String get iban => 'IBAN';

  @override
  String get amountTL => 'Jumlah (TL)';

  @override
  String get submitRequest => 'Kirim Permintaan';

  @override
  String get requestReceived => 'Permintaan penarikan diterima!';

  @override
  String get newFollower => 'Pengikut Baru 🎉';

  @override
  String get startedFollowingYou => 'mulai mengikutimu!';

  @override
  String get unfollow => 'BERHENTI';

  @override
  String get follow => 'Ikuti';

  @override
  String get weeklyRank => 'PERINGKAT MINGGUAN';

  @override
  String youAreRanked(int rank) {
    return 'ANDA PERINGKAT #$rank';
  }

  @override
  String get readingStats => 'STATISTIK MEMBACA';

  @override
  String get words => 'KATA-KATA';

  @override
  String get books => 'BUKU';

  @override
  String get points => 'POIN';

  @override
  String get streak => 'GARIS';

  @override
  String get badgeCollection => 'KOLEKSI LENCANA';

  @override
  String get favGenres => 'GENRE FAVORIT';

  @override
  String get viewTable => 'LIHAT TABEL';

  @override
  String get stories => 'CERITA';

  @override
  String get boards => 'PAPAN';

  @override
  String get achievements => 'PENCAPAIAN';

  @override
  String get about => 'TENTANG';

  @override
  String get addNewPhoto => 'TAMBAHKAN FOTO BARU';

  @override
  String get uploading => 'Mengunggah...';

  @override
  String get boardEmpty => 'PAPAN KOSONG';

  @override
  String get sharePhoto => 'BERBAGI FOTO';

  @override
  String get writeDescription => 'Tulis deskripsi...';

  @override
  String get fastUploadStarted => 'Pengunggahan cepat dimulai...';

  @override
  String get success => 'SUKSES!';

  @override
  String get deletePhotoWarning =>
      'Foto ini akan dihapus secara permanen dari papan Anda.';

  @override
  String get photoDeleted => 'Foto dihapus.';

  @override
  String get wordHunter => 'PEMBURU KATA';

  @override
  String get chapterBeast => 'BAB BINATANG';

  @override
  String get masterWriter => 'PENULIS UTAMA';

  @override
  String get wordWizard => 'PENYIHIR KATA';

  @override
  String get commentator => 'KOMENTATOR';

  @override
  String get critic => 'KRITIK';

  @override
  String get phenomenon => 'FENOMENA';

  @override
  String get explorer => 'PENJELAJAHI';

  @override
  String get streakCatcher => 'PENANGKAP STREAK';

  @override
  String get librarian => 'PERPUSTAKAAN';

  @override
  String noStoriesInCat(String category) {
    return 'Tidak ada cerita di \'$category\'.';
  }

  @override
  String get messages => 'Pesan';

  @override
  String get noMessagesYet => 'Belum ada pesan.';

  @override
  String get searchUser => 'Telusuri pengguna...';

  @override
  String get userNotFound => 'Pengguna tidak ditemukan';

  @override
  String get noChatHistory => 'Tidak ada sejarah. Katakan halo! 👋';

  @override
  String get photoMessage => '📷 Foto';

  @override
  String get writeMessage => 'Tulis pesan...';

  @override
  String get rooms => 'Kamar';

  @override
  String get pinnedMessages => 'Pesan yang Disematkan';

  @override
  String slowModeHint(int count) {
    return 'Mode lambat aktif (${count}s)';
  }

  @override
  String messageInRoomHint(String roomName) {
    return 'Pesan di $roomName...';
  }

  @override
  String get searchMessagesHint => 'Telusuri di pesan...';

  @override
  String get channelType => 'Jenis Saluran';

  @override
  String get generalChannel => 'Umum (Semua orang dapat memposting)';

  @override
  String get announcementChannel => 'Saluran Pengumuman';

  @override
  String get onlyAdminsCanPost => 'Hanya admin yang dapat memposting.';

  @override
  String get channelName => 'Nama Saluran';

  @override
  String get readingBuddy => 'Teman Membaca';

  @override
  String get matchModeClosed => 'Mode Pertandingan Ditutup';

  @override
  String get matchModeDesc =>
      'Aktifkan sistem pencocokan untuk bertemu orang-orang yang membaca buku yang sama dengan Anda.\n\nFoto dan minat Anda akan bertindak sebagai kartu Anda.';

  @override
  String get startMatching => 'Mulai Mencocokkan';

  @override
  String get whoAreYouLookingFor => 'Siapa yang kamu cari?';

  @override
  String get everyone => 'Semuanya';

  @override
  String get matchFound => '🔥 PERTANDINGAN DITEMUKAN!';

  @override
  String matchedWith(String name) {
    return 'Anda cocok dengan $name!';
  }

  @override
  String get startChattingDesc => 'Anda dapat mulai mengobrol di layar Pesan.';

  @override
  String get keepSwiping => 'Terus Menggesek';

  @override
  String get writeMessageBtn => 'Tulis Pesan';

  @override
  String get noOneLeft => 'Tidak ada pertandingan tersisa untuk saat ini.';

  @override
  String noOneInCat(String category) {
    return 'Tidak ada yang ditemukan di $category.';
  }

  @override
  String get resetHistoryRetry => 'Atur Ulang Riwayat & Coba Lagi';

  @override
  String get sameBookReason => 'Membaca Buku yang Sama 📖';

  @override
  String get commonInterestsReason => 'Minat Bersama 🎭';

  @override
  String get discoverNewReason => 'Temukan Seseorang yang Baru 👋';

  @override
  String get myLibrary => 'PERPUSTAKAAN SAYA';

  @override
  String get downloads => 'UNDUH';

  @override
  String get libraryEmpty =>
      'Perpustakaan kosong.\nTambahkan cerita dari Jelajahi!';

  @override
  String get downloadsEmpty =>
      'Tidak ada unduhan.\nAnda dapat mengunduh dari detail cerita.';

  @override
  String get deletingAllNotifications => 'Menghapus semua notifikasi...';

  @override
  String get noNotificationsToDelete =>
      'Tidak ada pemberitahuan untuk dihapus.';

  @override
  String notificationsDeletedSuccess(int count) {
    return '$count notifikasi dihapus.';
  }

  @override
  String deleteError(String error) {
    return 'Kesalahan saat menghapus: $error';
  }

  @override
  String get notifications => 'Pemberitahuan';

  @override
  String get deleteAllConfirm => 'Hapus Semua';

  @override
  String get deleteAllWarning =>
      'Semua notifikasi akan dihapus. Apa kamu yakin?';

  @override
  String get profileInfoMissing =>
      'Info profil hilang. Kesalahan registrasi notifikasi.';

  @override
  String get noNotifications => 'Belum ada pemberitahuan.';

  @override
  String get newChapterPrefix => 'Babak Baru:';

  @override
  String get newInlineCommentTitle => 'Komentar Sebaris Baru 💬';

  @override
  String commentedOnSelection(String name) {
    return '$name mengomentari pilihan Anda.';
  }

  @override
  String get deleteAccountWarning =>
      'Jika Anda login dalam waktu 30 hari, Anda dapat memulihkan akun Anda.\nSetelah 30 hari, semua data akan DIHAPUS SECARA PERMANEN.';

  @override
  String get continueBtn => 'LANJUTKAN';

  @override
  String get securityCheck => 'PEMERIKSAAN KEAMANAN';

  @override
  String get enterPasswordConfirm =>
      'Silakan masukkan kata sandi untuk mengonfirmasi.';

  @override
  String get verificationRequest => 'PERMINTAAN VERIFIKASI';

  @override
  String get verificationRequestDesc =>
      'Apakah Anda mengonfirmasi bahwa akun Anda asli dan terkenal?\n\nPermintaan akan dibuat di Panel Admin.';

  @override
  String get submitApplication => 'KIRIMKAN PERMOHONAN';

  @override
  String get applicationSent => 'Lamaran berhasil dikirim!';

  @override
  String get verifiedAccount => 'AKUN TERVERIFIKASI';

  @override
  String get applicationUnderReview => 'APLIKASI DALAM PENINJAUAN';

  @override
  String get requestVerification => 'PERMINTAAN VERIFIKASI';

  @override
  String get account => 'AKUN';

  @override
  String get logout => 'KELUAR';

  @override
  String get codexStore => 'Toko Codex 💎';

  @override
  String get webPaymentNotSupported => 'Pembayaran Web Tidak Didukung';

  @override
  String get useMobileForCoins =>
      'Silakan gunakan aplikasi seluler kami untuk membeli koin atau menonton iklan.';

  @override
  String get paymentFailed => 'Pembayaran gagal.';

  @override
  String coinsLoadedSuccess(int amount) {
    return 'Sukses! $amount Koin dimuat.';
  }

  @override
  String get freeCoin => 'Koin Gratis';

  @override
  String get watchAdEarnCoin => 'Tonton Iklan, Dapatkan 1 Koin!';

  @override
  String get watch => 'PERHATIKAN';

  @override
  String get googlePlayPackages => 'Paket Google Play';

  @override
  String get appStorePackages => 'Paket Toko Aplikasi';

  @override
  String get productNotFound => 'Produk tidak ditemukan.';

  @override
  String get storeConnectionFailed => 'Koneksi toko gagal.';

  @override
  String get leaderboard => 'Papan peringkat 🏆';

  @override
  String get metricWord => 'Kata';

  @override
  String get metricRating => 'Peringkat';

  @override
  String get metricFollower => 'Pengikut';

  @override
  String shareImageText(String url) {
    return 'Lihat ini di aplikasi Codex: $url';
  }

  @override
  String get ended => 'BERAKHIR';

  @override
  String get continueReadingBtn => 'Lanjutkan Membaca';

  @override
  String get newMatchGreeting => 'Ini Pertandingan! Ucapkan Halo 👋';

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
  String get createStoryTitle => 'Buat Cerita';

  @override
  String get createButton => 'Buat';

  @override
  String get coverSelect => 'Pilih Sampul';

  @override
  String get pickCategory => 'Pilih Kategori';

  @override
  String get addCharacterLabel => 'Tambahkan Karakter';

  @override
  String get targetAudienceLabel => 'Target Pemirsa';

  @override
  String get descriptionIntroLabel => 'Pendahuluan / Deskripsi';

  @override
  String get aiIntroButton => 'Tulis Intro dengan AI';

  @override
  String get introHint => 'Perkenalkan cerita Anda secara singkat...';

  @override
  String get addTagLabel => 'Tambahkan Tanda';

  @override
  String get copyrightsLabel => 'Hak Cipta';

  @override
  String get copyrightTypeLabel => 'Jenis Hak Cipta';

  @override
  String get copyrightAcceptLabel => 'Saya menerima hak cipta dan aturan.';

  @override
  String get searchHint => 'Cari buku, topik atau tag...';

  @override
  String categorySearchHint(String categoryName) {
    return 'Cari di $categoryName...';
  }

  @override
  String get works => 'Bekerja';

  @override
  String get woman => 'Wanita';

  @override
  String get man => 'Bung';

  @override
  String get startChatting => 'Mulai Mengobrol';

  @override
  String get matchScreenTitle => 'Layar Pertandingan';

  @override
  String get filter => 'Menyaring';

  @override
  String get noMatchesLeft => 'Tidak Ada Kecocokan Tersisa';

  @override
  String noMatchesFilter(String gender) {
    return 'Tidak ada kecocokan di $gender';
  }

  @override
  String get resetHistory => 'Atur Ulang Riwayat';

  @override
  String get notSpecified => 'Tidak Ditentukan';

  @override
  String get catAction => 'Tindakan';

  @override
  String get catSciFi => 'Fiksi Ilmiah';

  @override
  String get catDystopia => 'Distopia';

  @override
  String get catFantasy => 'Fantasi';

  @override
  String get catTeen => 'Fiksi Remaja';

  @override
  String get catChickLit => 'cewekLit';

  @override
  String get catThriller => 'film thriller';

  @override
  String get catMystery => 'Misteri';

  @override
  String get catHorror => 'Horor';

  @override
  String get catWerewolf => 'manusia serigala';

  @override
  String get catNonFiction => 'Non-Fiksi';

  @override
  String get catHumor => 'humor';

  @override
  String get catParanormal => 'paranormal';

  @override
  String get catRomance => 'Percintaan';

  @override
  String get catSpiritual => 'Rohani';

  @override
  String get catPoetry => 'Puisi';

  @override
  String get catHistorical => 'Fiksi Sejarah';

  @override
  String get catVampire => 'vampir';

  @override
  String get catLiterary => 'Fiksi Sastra';

  @override
  String get catFanfic => 'fiksi penggemar';

  @override
  String get catDrama => 'Drama';

  @override
  String get catFuturistic => 'Futuristik';

  @override
  String get catClassics => 'Klasik';

  @override
  String get catBiography => 'Biografi';

  @override
  String get catPhilosophy => 'Filsafat';

  @override
  String get catNovella => 'novella';

  @override
  String get cantStopReading => 'Tidak Bisa Berhenti Membaca';

  @override
  String get home => 'Rumah';

  @override
  String get explore => 'Jelajahi';

  @override
  String get write => 'Menulis';

  @override
  String get library => 'Perpustakaan';

  @override
  String get profile => 'Profil';

  @override
  String get writersOfTheWeek => 'Penulis Minggu Ini';

  @override
  String get downloaded => 'Diunduh';

  @override
  String get emptyLibrary =>
      'Perpustakaan kosong. Tambahkan cerita baru dari Jelajahi.';

  @override
  String get emptyDownloads => 'Belum ada cerita yang diunduh.';

  @override
  String get sendTip => 'Kirim Tip';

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
  String get joined => 'Bergabung';

  @override
  String get logOut => 'KELUAR';

  @override
  String get deleteAccount => 'Hapus Akun';

  @override
  String get noWorksYet => 'Belum ada karya yang dibagikan.';

  @override
  String get noReadingLists => 'Belum ada daftar bacaan yang dibuat.';

  @override
  String get editProfileTitle => 'Sunting Profil';

  @override
  String get changeProfilePhoto => 'Ubah Foto Profil';

  @override
  String get changeCoverPhoto => 'Ubah Foto Sampul';

  @override
  String get enterUsername => 'Masukkan nama pengguna';

  @override
  String get bioHint => 'Jelaskan secara singkat diri Anda...';

  @override
  String get websiteHint => 'Tautan situs web atau media sosial';

  @override
  String get locationHint => 'Kota, Negara';

  @override
  String get saveChanges => 'Simpan Perubahan';

  @override
  String get profileUpdated => 'Profil berhasil diperbarui!';

  @override
  String get uploadingImage => 'Mengunggah gambar...';

  @override
  String get imageUploadError => 'Terjadi kesalahan saat mengunggah gambar.';

  @override
  String get enterValidUrl => 'Silakan masukkan URL yang valid.';

  @override
  String get createdBoards => 'Papan yang Dibuat';

  @override
  String get earnedBadges => 'Lencana yang Diperoleh';

  @override
  String get totalPoints => 'Jumlah Poin';

  @override
  String get userBio => 'Bio Pengguna';

  @override
  String get noBadgesYet => 'Belum ada lencana yang diperoleh.';

  @override
  String get supportButton => 'Dukungan';

  @override
  String get sendGift => 'Kirim Hadiah';

  @override
  String get gift => 'Hadiah';

  @override
  String get supportConfirmTitle => 'Penulis Dukungan';

  @override
  String get supportConfirmMsg =>
      'Apakah Anda ingin mengirim Koin untuk mendukung cerita ini?';

  @override
  String get giftSentThanks => 'Terima kasih atas dukungan Anda! 🎁';

  @override
  String get onlineStatus => 'Daring';

  @override
  String get offlineStatus => 'Luring';

  @override
  String get typingStatus => 'Mengetik...';

  @override
  String lastSeen(String time) {
    return 'Terakhir terlihat: $time';
  }

  @override
  String get typeSomething => 'Ketik sesuatu...';

  @override
  String get deleteChatTitle => 'Hapus Obrolan';

  @override
  String get deleteChatConfirm =>
      'Obrolan ini akan dihapus secara permanen. Apa kamu yakin?';

  @override
  String get blockUserTitle => 'Blokir Pengguna';

  @override
  String get blockUserConfirm =>
      'Apakah Anda yakin ingin memblokir pengguna ini?';

  @override
  String get muteNotifications => 'Bisukan Notifikasi';

  @override
  String get unmuteNotifications => 'Suarakan Notifikasi';

  @override
  String get yesterday => 'Kemarin';

  @override
  String get audioMessage => 'Pesan Audio';

  @override
  String get videoMessage => 'video';

  @override
  String get fileMessage => 'Mengajukan';

  @override
  String get markAllRead => 'Tandai semua sebagai telah dibaca';

  @override
  String get clearAll => 'Hapus Semua';

  @override
  String get notificationSettings => 'Pengaturan Pemberitahuan';

  @override
  String newFollowerNotif(String name) {
    return '$name mulai mengikuti Anda.';
  }

  @override
  String likedStoryNotif(String name, String storyTitle) {
    return '$name menyukai cerita Anda: $name';
  }

  @override
  String commentedNotif(String name) {
    return '$name mengomentari cerita Anda.';
  }

  @override
  String newChapterNotif(String storyTitle) {
    return 'Babak Baru';
  }

  @override
  String get systemMessage => 'Pesan Sistem';

  @override
  String get earlier => 'Sebelumnya';

  @override
  String get newNotif => 'Baru';

  @override
  String get monthlyRank => 'Peringkat Bulanan';

  @override
  String get allTimeRank => 'Sepanjang Waktu';

  @override
  String get topWriters => 'Penulis Teratas';

  @override
  String get topReaders => 'Pembaca Teratas';

  @override
  String get rankColumn => 'Pangkat';

  @override
  String get scoreColumn => 'Skor';

  @override
  String get userColumn => 'Pengguna';

  @override
  String get retention => 'Retensi';

  @override
  String get audience => 'Penonton';

  @override
  String get avgReadingTime => 'Rata-rata Waktu Membaca';

  @override
  String get readerRetention => 'Retensi Pembaca';

  @override
  String get ageGroups => 'Kelompok Umur';

  @override
  String get dailyReadsTitle => 'Bacaan Harian (14 Hari Terakhir)';

  @override
  String get noDailyData => 'Belum ada data harian.';

  @override
  String get dailyDataDesc =>
      'Anda akan melihat grafik berdasarkan tanggal di sini saat pembacaan dimulai.';

  @override
  String get noReadingData => 'Belum ada data bacaan.';

  @override
  String get readingDataDesc => 'Grafik akan muncul saat pembaca membaca bab.';

  @override
  String get realReadingStats => 'Statistik membaca nyata per bab';

  @override
  String get noAudienceData => 'Data audiens tidak cukup.';

  @override
  String get audienceDataDesc =>
      'Data akan muncul seiring bertambahnya jumlah penonton.';

  @override
  String get writerSubscription => 'Langganan Penulis';

  @override
  String get subscribe => 'BERLANGGANAN';

  @override
  String get subscribed => 'Berlangganan';

  @override
  String subscriptionInfo(int amount) {
    return 'Berlangganan: $amount Koin / Bulan';
  }

  @override
  String get subscribeConfirm => 'Apakah Anda ingin berlangganan?';

  @override
  String subscribeDesc(String name, int amount) {
    return 'Dukung penulis $name dengan berlangganan bulanan.\n\nBiaya: $name Koin';
  }

  @override
  String get insufficientCoinsSub => 'Saldo Tidak Cukup. Pergi ke toko?';

  @override
  String get subscriptionSuccess => 'Berlangganan Berhasil!';

  @override
  String get subscriptionRevenue =>
      'Mendapatkan keuntungan dari keuntungan pendapatan';

  @override
  String get shareQuote => 'Bagikan Kutipan';

  @override
  String get shareAsImage => 'Bagikan sebagai Gambar';

  @override
  String get shareOnInstagram => 'Bagikan';

  @override
  String quoteFromStory(String storyTitle) {
    return 'Kutipan dari $storyTitle...';
  }

  @override
  String get codexOriginal => 'KODEKS ASLI';

  @override
  String get subscriptionApply => 'Aplikasi Penulis Pelanggan';

  @override
  String get subscriptionActive => 'Langganan Aktif';

  @override
  String get subscriptionPending => 'Permohonan Berlangganan Tertunda';

  @override
  String get subscriptionDialogTitle => 'APLIKASI BERLANGGANAN';

  @override
  String get subscriptionRequirementMsg =>
      'Untuk memperoleh pendapatan dan membuka langganan, Anda harus memenuhi:';

  @override
  String get subscriptionRequirement1 => 'Terbitkan minimal 1 buku';

  @override
  String get subscriptionRequirement2 => '10.000 total bacaan';

  @override
  String get verificationRequirement3 => '1.000 Pengikut';

  @override
  String get verificationRequirementMsg =>
      'Untuk Lencana Terverifikasi (Centang Biru), Anda harus memenuhi:';

  @override
  String get verificationApply => 'Aplikasi Verifikasi Akun';

  @override
  String get verificationPending => 'Permohonan Verifikasi Tertunda';

  @override
  String get verificationActive => 'Akun Terverifikasi';

  @override
  String get sendApplication => 'KIRIMKAN PERMOHONAN';

  @override
  String get cleanupFeatured => 'PEMBERSIHAN ENTRI YANG TIDAK VALID';

  @override
  String cleanupFeaturedSuccess(int count) {
    return 'Membersihkan $count entri yang tidak valid.';
  }

  @override
  String subscribeAuthorTitle(String name) {
    return 'Berlangganan $name!';
  }

  @override
  String get subscribeBenefit =>
      'Akses konten eksklusif dan dukung penulis Anda.';

  @override
  String get startSubscription => 'MULAI BERLANGGANAN';

  @override
  String get searchPlaceholder => 'Cari buku atau penulis...';

  @override
  String get noResultsFound => 'Tidak ada hasil yang ditemukan';

  @override
  String get offlineSyncError => 'Sinkronisasi data offline gagal.';

  @override
  String get minWithdrawLimit => 'Batas penarikan minimum';

  @override
  String get minWithdrawLimitShort => 'Minimal. Menarik diri';

  @override
  String get insufficientLimit => 'Batas Tidak Memadai';

  @override
  String get giftAndSales => 'Hadiah & Penjualan Bab';

  @override
  String get subscriptionEarnings => 'Penghasilan Berlangganan';

  @override
  String get grossEarnings => 'Penghasilan Kotor:';

  @override
  String get deductionRate => 'Tingkat Pengurangan:';

  @override
  String get netEarnings => 'Pendapatan Bersih:';

  @override
  String get subscriptionIncome => 'Pendapatan Berlangganan';

  @override
  String get chapterSaleIncome => 'Pendapatan Penjualan Bab';

  @override
  String get unknownReader => 'Pembaca Tidak Dikenal';

  @override
  String get globalPaymentInfo => 'Swift / Payoneer / ID Dompet';

  @override
  String get sponsoredAd => 'Iklan Bersponsor';

  @override
  String get adDescription => 'Hapus iklan dengan mendapatkan Premium!';

  @override
  String get lookNow => 'Periksa Sekarang';

  @override
  String crossedPathMsg(String roadName) {
    return 'Anda berpapasan di $roadName';
  }

  @override
  String get reportUser => 'Laporkan Pengguna';

  @override
  String get reportReasonDesc => 'Silakan nyatakan alasan Anda:';

  @override
  String get reason => 'Alasan...';

  @override
  String get userUnblocked => 'Pengguna tidak diblokir.';

  @override
  String get youBlockedThisUser =>
      'Anda memblokir pengguna ini. Tidak dapat mengirim pesan.';

  @override
  String get editMessage => 'Sunting';

  @override
  String get deleteMessage => 'Hapus Pesan';

  @override
  String get replyMessage => 'Membalas';

  @override
  String get messageDeleted => 'Pesan ini telah dihapus';

  @override
  String get messageEdited => '(diedit)';

  @override
  String get you => 'kamu';

  @override
  String get privacyPolicyTitle => 'Kebijakan Privasi';

  @override
  String get termsOfUseTitle => 'Ketentuan Penggunaan';

  @override
  String get privacyPolicyContent =>
      'KEBIJAKAN PRIVASI & PERLINDUNGAN DATA\nTerakhir Diperbarui: 27 Desember 2025\n\n1. PENDAHULUAN\nCodex (“Aplikasi”, “Kami”), berkomitmen untuk melindungi privasi pengguna kami (“Pengguna”, “Anda”). Kebijakan Privasi ini menjelaskan secara rinci bagaimana data pribadi Anda dikumpulkan, diproses, disimpan, dan dibagikan saat Anda menggunakan aplikasi seluler kami.\n\n2. DATA YANG DIKUMPULKAN\nUntuk menyediakan dan meningkatkan layanan kami, kami mengumpulkan jenis data berikut:\n\nA. Informasi yang Anda Berikan:\n• Informasi Akun: Alamat email, Nama Pengguna, Kata Sandi (terenkripsi), dan Foto Profil yang diberikan saat pendaftaran.\n• Konten Pengguna (UGC): Cerita yang ditulis, buku, isi bab, komentar, komentar sebaris, dan daftar bacaan dibuat.\n• Komunikasi: Korespondensi dengan tim dukungan kami.\n\nB. Informasi yang Dikumpulkan Secara Otomatis:\n• Informasi Perangkat: Model perangkat, versi sistem operasi, pengidentifikasi perangkat unik (ID Perangkat), alamat IP.\n• Data Penggunaan: Durasi membaca, halaman yang dilihat, klik, interaksi, dan riwayat navigasi dalam aplikasi.\n• Data Lokasi: Data lokasi umum (tingkat negara/kota) dapat digunakan untuk analisis (tidak ada pelacakan GPS yang tepat).\n\n3. TUJUAN PENGGUNAAN DATA\nKami menggunakan data yang dikumpulkan untuk tujuan berikut:\n• Penyediaan Layanan: Menyediakan fitur-fitur inti (membaca/menulis cerita).\n• Personalisasi: Untuk merekomendasikan buku yang sesuai dengan minat Anda dan menampilkan iklan yang relevan.\n• Keamanan: Untuk mencegah penipuan, memblokir konten spam, dan mengamankan akses akun.\n• Analytics: Untuk mengukur kinerja aplikasi dan memperbaiki bug.\n• Kewajiban Hukum: Untuk menanggapi permintaan hukum.\n\n4. LAYANAN & BERBAGI PIHAK KETIGA\nData Anda mungkin dibagikan dengan penyedia layanan pihak ketiga tepercaya berikut untuk pengoperasian aplikasi:\n\n• Google Firebase:\n  - Otentikasi: Untuk otentikasi identitas yang aman.\n  - Firestore & Storage: Untuk menyimpan data dan gambar Anda di cloud.\n  - Analisis: Untuk menganalisis statistik penggunaan secara anonim.\n  - Crashlytics: Untuk memeriksa laporan kerusakan aplikasi.\n\n• Google AdMob:\n  - Menggunakan pengidentifikasi perangkat (ID Iklan) untuk menayangkan iklan yang dipersonalisasi di aplikasi.\n\n5. KEAMANAN DATA\nData Anda dilindungi oleh protokol keamanan standar industri (enkripsi SSL/TLS) dan disimpan di server Firebase yang aman. Namun, tidak ada transmisi melalui internet yang dapat dijamin 100% aman.\n\n6. PRIVASI ANAK\nAplikasi kami tidak ditujukan untuk anak-anak di bawah 13 tahun. Jika kami menemukan bahwa kami dengan sengaja mengumpulkan data pribadi dari seorang anak di bawah 13 tahun, kami akan segera menghapusnya.\n\n7. PENGHAPUS DATA (PENGHAPUS AKUN)\nPengguna dapat menghapus akun mereka secara permanen dan semua data pribadi kapan saja menggunakan opsi \"Hapus Akun\" di Pengaturan. Proses penghapusan tidak dapat diubah, dan semua konten (cerita, komentar) dihapus dari database atau dianonimkan.\n\n8. HUBUNGI KAMI\nJika Anda memiliki pertanyaan tentang kebijakan ini, silakan hubungi kami:\nEmail: hello@codexstories.com';

  @override
  String get termsOfUseContent =>
      'PERSYARATAN PENGGUNAAN (EULA)\nTerakhir Diperbarui: 27 Desember 2025\n\n1. PESTA DAN PENERIMAAN\nKetentuan Penggunaan ini merupakan kontrak yang mengikat antara siapapun yang mengunduh dan menggunakan aplikasi Codex (“Pengguna”) dan Codex (“Perusahaan”). Dengan menggunakan aplikasi ini, Anda menyetujui ketentuan ini.\n\n2. KEAMANAN AKUN\n• Pengguna secara pribadi bertanggung jawab atas keamanan akun mereka.\n• Berbagi kata sandi sangat dilarang.\n• Membuat akun atas nama orang lain atau akun peniruan identitas tidak diperbolehkan.\n\n3. KEBIJAKAN KONTEN & PERILAKU PENGGUNA (UGC)\nCodex memungkinkan pengguna untuk menghasilkan konten. Tindakan berikut ini DILARANG KERAS dan akan berakibat pada penghentian akun secara permanen (ban):\n\nA. Konten yang Dilarang:\n• Perkataan Kebencian: Diskriminasi dan penghinaan berdasarkan ras, agama, gender, orientasi seksual, atau asal etnis.\n• Kekerasan & Penindasan: Ancaman, pelecehan, dorongan untuk bunuh diri, atau teks yang berisi kekerasan ekstrem.\n• Pornografi: Materi seksual eksplisit dan konten apa pun yang melibatkan pelecehan anak.\n• Aktivitas Ilegal: Perdagangan narkoba, penjualan senjata, atau hasutan untuk melakukan kejahatan.\n\nB. Spam & Manipulasi:\n• Komentar berulang, jumlah baca palsu, atau manipulasi sistem.\n\n4. KEKAYAAN INTELEKTUAL & HAK CIPTA\n• Hak Penulis: Hak cipta cerita dan buku yang ditulis di Codex 100% MILIK ANDA. Codex tidak mengklaim kepemilikan atas karya Anda.\n• Pemberian Lisensi: Dengan mengunggah konten ke aplikasi, Anda memberikan Codex lisensi bebas royalti yang berlaku di seluruh dunia untuk menampilkan, menerbitkan, mempromosikan, dan menyimpan konten ini dalam aplikasi.\n• Pelanggaran Hak Cipta: Dilarang menyalin karya orang lain tanpa izin (plagiarisme). Konten yang melanggar akan dihapus, dan akun yang melakukan pelanggaran berulang akan ditutup.\n\n5. BERLANGGANAN & PRODUK VIRTUAL (KOIN)\n• Sistem Koin: \"Koin\" yang dibeli di aplikasi adalah produk virtual dan bukan mata uang nyata.\n• Kebijakan Pengembalian Dana: Karena sifat barang digital, pembelian Koin tidak dapat dikembalikan.\n• Model Penghasilan: Penulis dapat meminta pembayaran yang diperoleh melalui sistem berlangganan sesuai aturan dan ambang batas yang ditetapkan oleh Codex.\n\n6. PENOLAKAN\nAplikasi disediakan \"APA ADANYA\". Codex tidak menjamin pengoperasian atau perlindungan data tanpa gangguan atau bebas kesalahan terhadap semua kerugian. Codex tidak bertanggung jawab atas konten yang dibagikan pengguna.\n\n7. PERUBAHAN\nCodex berhak memperbarui ketentuan ini kapan saja. Perubahan besar akan diberitahukan dalam aplikasi.';

  @override
  String get genreTraveler => 'Penjelajah Genre';

  @override
  String get marathonRunner => 'Pelari Maraton';

  @override
  String get speedReader => 'Pembaca Kecepatan';

  @override
  String get libraryWorm => 'Cacing Perpustakaan';

  @override
  String get loyalReader => 'Pembaca Setia';

  @override
  String get consistencyKing => 'Raja Konsistensi';

  @override
  String get bestSeller => 'Penjual Terbaik';

  @override
  String get lordOfWords => 'Penguasa Kata-kata';

  @override
  String get firstStep => 'Langkah Pertama';

  @override
  String get sharer => 'Pembagi';

  @override
  String get patron => 'Pelindung';

  @override
  String get founder => 'Anggota Pendiri';

  @override
  String get level => 'Tingkat';

  @override
  String get locked => 'TERKUNCI';

  @override
  String get writersOfTheDay => 'Penulis Hari Ini';

  @override
  String get noCommentsYet => 'Belum ada komentar.';

  @override
  String get storyWorld => 'Dunia Cerita';

  @override
  String get exploreStoryWorld => 'Jelajahi Dunia Cerita';

  @override
  String get worldAndGlossary => 'Dunia & Glosarium';

  @override
  String get timeline => 'Garis waktu';

  @override
  String get addCharacter => 'Tambahkan Karakter';

  @override
  String get editCharacter => 'Sunting Karakter';

  @override
  String get charNameLabel => 'Nama';

  @override
  String get charRoleLabel => 'Peran (Contoh: Protagonis)';

  @override
  String get charDescLabel => 'Sifat/Kepribadian';

  @override
  String get noCharactersYet => 'Belum ada karakter yang ditambahkan.';

  @override
  String get unnamed => 'Tanpa nama';

  @override
  String get newEntry => 'Entri Baru';

  @override
  String get termNameLabel => 'Nama Istilah';

  @override
  String get descriptionLabel => 'Deskripsi';

  @override
  String get typeLocation => 'Lokasi';

  @override
  String get typeTerm => 'Istilah';

  @override
  String get typeLocationLabel => 'Lokasi';

  @override
  String get typeTermLabel => 'Istilah';

  @override
  String get typeItem => 'Barang';

  @override
  String get typeMagic => 'Sihir';

  @override
  String get noDescription => 'Tidak ada deskripsi.';

  @override
  String get addEvent => 'Tambahkan Acara';

  @override
  String get eventHint => 'Petunjuk Acara';

  @override
  String get addToPlaylist => 'Tambahkan ke Daftar';

  @override
  String get createPlaylist => 'Buat Daftar Baru';

  @override
  String get playlistNameHint => 'Nama Daftar (Contoh: Cerita Horor Terbaik)';

  @override
  String get noPlaylists => 'Anda tidak memiliki daftar.';

  @override
  String get noPublicPlaylists => 'Tidak ada daftar publik untuk pengguna ini.';

  @override
  String get addedToPlaylist => 'Ditambahkan ke daftar';

  @override
  String get removedFromPlaylist => 'Dihapus dari daftar';

  @override
  String get deletePlaylistQuestion =>
      'Apakah Anda yakin ingin menghapus daftar ini?';

  @override
  String get discussionTitle => 'Diskusi';

  @override
  String get discussionPlaceholder => 'Bagikan pemikiran Anda...';

  @override
  String get globalFeed => 'Global';

  @override
  String get followingFeed => 'Mengikuti';

  @override
  String get repost => 'Posting ulang';

  @override
  String get reply => 'Membalas';

  @override
  String get loadMore => 'Muat Lebih Banyak';

  @override
  String characterLimit(int count) {
    return 'Tersisa: $count';
  }

  @override
  String get reposted => 'Diposting ulang';

  @override
  String get discussionDetailTitle => 'Detail Diskusi';

  @override
  String get discussionDeleted => 'Diskusi ini dihapus.';

  @override
  String get commentsTitle => 'Komentar';

  @override
  String get noComments => 'Belum ada komentar.';

  @override
  String get writeComment => 'Tulis komentar...';

  @override
  String replyingTo(String userName) {
    return 'Membalas ke $userName';
  }

  @override
  String get hintReply => 'Tulis balasan...';

  @override
  String get hintComment => 'Tulis komentar...';

  @override
  String get selectStory => 'Pilih Cerita';

  @override
  String get searchBook => 'Cari buku...';

  @override
  String get noResults => 'Tidak ada hasil.';

  @override
  String get anonymous => 'Anonim';

  @override
  String get emptyFollowing => 'Umpan berikut kosong.';

  @override
  String get quoteShared => 'Kutipan dibagikan!';

  @override
  String get quote => 'Kutipan';

  @override
  String get quoteSubtitle => 'Bagikan dengan komentar';

  @override
  String get reportReason => 'Alasan laporan...';

  @override
  String get writeSomething => 'Tulis sesuatu...';

  @override
  String get authorLabel => 'Penulis';

  @override
  String get readButton => 'BACA';

  @override
  String shareText(String content) {
    return '$content \n\nDibagikan di aplikasi Codex.';
  }

  @override
  String get timeJustNow => 'Baru saja';

  @override
  String timeMinutes(int count) {
    return '$count menit yang lalu';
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
  String get popularSearches => 'Pencarian Populer';

  @override
  String get discussionsTab => 'Diskusi';

  @override
  String get booksTab => 'Buku';

  @override
  String get noDiscussionFound => 'Tidak ditemukan diskusi yang cocok.';

  @override
  String get incomeSection => 'Pendapatan';

  @override
  String get blockUser => 'Pengguna yang Diblokir';

  @override
  String get noBlockedUsers => 'Tidak ada pengguna yang diblokir.';

  @override
  String get unblockSuccess => 'Pengguna tidak diblokir.';

  @override
  String get userBlocked => 'Pengguna Diblokir';

  @override
  String get reportSent => 'Laporan terkirim.';

  @override
  String get userBlockedDescription =>
      'Anda tidak dapat melihat profil ini karena Anda memblokir pengguna ini.';

  @override
  String get unblockUserCapital => 'BUKA BLOKIR';

  @override
  String get addToList => 'Tambahkan ke Daftar';

  @override
  String get createNewList => 'Buat Daftar Baru';

  @override
  String get listNameHint => 'Nama Daftar (Contoh: Cerita Sedih)';

  @override
  String get noListsYet => 'Anda belum memiliki daftar.';

  @override
  String get untitledList => 'Daftar Tanpa Judul';

  @override
  String get seeAll => 'Lihat Semua';

  @override
  String get noTrendingTags => 'Belum ada tag yang sedang tren';

  @override
  String get quickSearch => 'Pencarian Cepat';

  @override
  String get trendingTitle => 'Sedang Tren untuk Anda';

  @override
  String get confirmPassword => 'Konfirmasi Kata Sandi Baru';

  @override
  String get passwordsDoNotMatch => 'Kata sandi tidak cocok.';

  @override
  String get usernameAlreadyExists =>
      'Nama pengguna sudah dipakai, silakan coba yang lain.';

  @override
  String get googleAccountRestored => 'Akun lama berhasil dipulihkan.';

  @override
  String get ageRequiredForGoogle =>
      'Silakan pilih tanggal lahir untuk melanjutkan.';

  @override
  String get emailAlreadyInUse => 'Email sudah digunakan.';

  @override
  String get weakPassword => 'Kata sandi terlalu lemah.';

  @override
  String get passwordWrong => 'Kata sandi salah';

  @override
  String get logoutConfirmation => 'Apakah Anda yakin ingin logout?';

  @override
  String get pioneerBadge => 'Pelopor';

  @override
  String get pioneerBadgeDesc => 'Anggota awal Codex';

  @override
  String registrationRank(int rank) {
    return 'Peringkat Pendaftaran: $rank';
  }

  @override
  String get verifiedBadge => 'Terverifikasi';

  @override
  String get verifiedBadgeDesc => 'Penulis Terverifikasi';

  @override
  String get wordHunterDesc => 'Menemukan 10.000 kata';

  @override
  String get chapterBeastDesc => 'Baca 50 bab';

  @override
  String get genreTravelerDesc => 'Baca dalam 5 genre berbeda';

  @override
  String get marathonRunnerDesc => 'Membaca selama 3 jam nonstop';

  @override
  String get speedReaderDesc => 'Menyelesaikan sebuah buku dalam satu hari';

  @override
  String get libraryWormDesc => 'Menambahkan 20 buku ke perpustakaan';

  @override
  String get loyalReaderDesc => 'Masuk selama 7 hari berturut-turut';

  @override
  String get consistencyKingDesc => 'Menulis setiap hari selama sebulan';

  @override
  String get bestSellerDesc => 'Mencapai 1.000 pembaca';

  @override
  String get lordOfWordsDesc => 'Menulis lebih dari 100.000 kata';

  @override
  String get firstStepDesc => 'Cerita pertama yang diterbitkan';

  @override
  String get sharerDesc => 'Berbagi 10 cerita dengan teman';

  @override
  String get patronDesc => 'Mendukung seorang penulis dengan koin';

  @override
  String get founderDesc => 'Salah satu dari 100 anggota pertama';

  @override
  String get like => 'Suka';

  @override
  String get nope => 'Tidak';

  @override
  String get superLike => 'Sangat Suka';

  @override
  String get swipeLimitReached => 'Mencapai batas gesek harian!';

  @override
  String get hour => 'jam';

  @override
  String get minute => 'menit';

  @override
  String get second => 'detik';

  @override
  String get charImageLabel => 'Gambar Karakter';

  @override
  String get editEntry => 'Sunting Entri';

  @override
  String get type => 'Ketik';

  @override
  String get noEntriesYet => 'Belum ada entri.';

  @override
  String get editEvent => 'Sunting Acara';

  @override
  String get noEventsYet => 'Belum ada acara.';

  @override
  String get search => 'Cari';

  @override
  String get matureContentInfo =>
      'Apakah cerita ini mengandung konten dewasa (kekerasan, bahasa gaul, atau seksualitas)?';

  @override
  String get freeChaptersCount => 'Jumlah Bab Gratis';

  @override
  String get storyTitleHint => 'Beri judul pada ceritamu...';

  @override
  String get freeChaptersCountLabel => 'Jumlah Bab Gratis';

  @override
  String get storySummaryHint =>
      'Tulis ringkasan singkat untuk memikat pembaca.';

  @override
  String get trending => 'Sedang tren';

  @override
  String get newLabel => 'BARU';

  @override
  String get mostPopularWork => 'Karya Paling Populer';

  @override
  String get joinedAt => 'Bergabung Pada';

  @override
  String get socialMedia => 'Media Sosial';

  @override
  String get months => 'bulan';

  @override
  String get paymentMethodInfo => 'Info Metode Pembayaran';

  @override
  String get paymentMethodHint => 'Pilih atau tambahkan metode pembayaran';

  @override
  String get systemDeduction => 'Pengurangan Sistem';

  @override
  String get popularFeed => 'Umpan Populer';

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
    return 'Lihat daftar \'$name\'! Berisi cerita $name.';
  }

  @override
  String get sharePost => 'Bagikan';

  @override
  String get noDiscussions => 'Tenang di sini. Pecahkan kesunyian!';

  @override
  String get social => 'Sosial';

  @override
  String get system => 'Sistem';

  @override
  String get notificationsTitle => 'Pemberitahuan';

  @override
  String get unblockUser => 'Buka blokir';

  @override
  String get charactersLabel => 'Karakter';

  @override
  String get today => 'Hari ini';

  @override
  String get startDiscussion => 'Mulai Diskusi';

  @override
  String get reportPost => 'Laporkan';

  @override
  String get legalSection => 'Hukum';

  @override
  String get noTrending => 'Belum menjadi tren';

  @override
  String get amount => 'Jumlah';

  @override
  String get invalidFeaturedCleared =>
      'Entri unggulan yang tidak valid dibersihkan.';

  @override
  String get blockConfirmation =>
      'Apakah Anda yakin ingin memblokir pengguna ini?';

  @override
  String get recommendationsForYou => 'Rekomendasi untuk Anda';

  @override
  String get noRecommendations => 'Belum ada rekomendasi.';

  @override
  String get noStoriesFound => 'Tidak ada cerita yang ditemukan.';

  @override
  String get users => 'Pengguna';

  @override
  String get searchForUsers => 'Ketik untuk mencari pengguna...';

  @override
  String get noUsersFound => 'Tidak ada pengguna yang ditemukan.';

  @override
  String get requests => 'Permintaan';

  @override
  String get matches => 'Cocok';

  @override
  String get noMatchesYet => 'Belum ada kecocokan.';

  @override
  String get selected => 'Dipilih';

  @override
  String get mostLikedChapter => 'Bab Paling Disukai';

  @override
  String get cantMessage => 'Tidak dapat mengirim pesan';

  @override
  String get copy => 'Salin';

  @override
  String get addSection => 'Tambahkan Bagian';

  @override
  String get popularTags => 'Tag Populer';

  @override
  String get writerStats => 'Statistik Penulis';

  @override
  String get mustLogin => 'Anda Harus Masuk';

  @override
  String get readyToExploreWorld => 'Siap menjelajahi dunia baru?';

  @override
  String get viewWorld => 'Lihat Dunia';

  @override
  String get resume => 'Lanjutkan';

  @override
  String get finish => 'Selesai';

  @override
  String get tags => 'Tag';

  @override
  String get adultContentWarning => 'Peringatan Konten Dewasa (18+)';

  @override
  String get freeChapters => 'Bab Gratis';

  @override
  String get codexPremium => 'KODEKS PREMIUM';

  @override
  String get proLabel => 'PRO';

  @override
  String get user => 'Pengguna';

  @override
  String get photoSent => '📸 Foto terkirim';

  @override
  String get photoMessage2 => '📸 Foto';

  @override
  String get contentLoadError => 'Terjadi kesalahan saat memuat konten.';

  @override
  String get paymentError => 'Kesalahan pembayaran';

  @override
  String get errorGeneric => 'Kesalahan';

  @override
  String get storyLanguage => 'Bahasa Cerita';

  @override
  String get contentLanguagePref => 'Preferensi Bahasa Konten';

  @override
  String get contentLangDesc =>
      'Konten bahasa apa yang ingin Anda lihat di halaman Jelajahi?';

  @override
  String get contentSection => 'ISI';

  @override
  String get chinese => 'Cina';

  @override
  String get hindi => 'bahasa Hindi';

  @override
  String get portuguese => 'Portugis';

  @override
  String get japanese => 'Jepang';

  @override
  String get arabic => 'Arab';

  @override
  String get korean => 'Korea';

  @override
  String get sendFeedback => 'Kirim Masukan';

  @override
  String get feedbackPlaceholder => 'Tulis kesalahan, saran atau keluhan...';

  @override
  String get feedbackSent => 'Pesan terkirim!';

  @override
  String get noFeedback => 'Belum ada pesan.';

  @override
  String get writeReply => 'Tulis balasan Anda...';

  @override
  String get replySent => 'Balasan terkirim!';

  @override
  String get systemAndFeedback => 'Sistem';

  @override
  String get signature => 'Tanda tangan';

  @override
  String get codexTeam => 'Tim KODEX';

  @override
  String get feedbackTitle => 'Umpan balik';

  @override
  String get feedbackSubtitle => 'Kami ingin mendengar pendapat Anda!';

  @override
  String get feedbackHint => 'Tulis tanggapan Anda di sini...';

  @override
  String get feedbackError =>
      'Umpan balik tidak dapat dikirim. Silakan coba lagi nanti.';

  @override
  String get feedbackTypeLabel => 'Jenis Umpan Balik';

  @override
  String get bugReport => 'Laporan Bug';

  @override
  String get featureRequest => 'Permintaan Fitur';

  @override
  String get generalFeedback => 'Umpan Balik Umum';

  @override
  String get selectFeedbackType => 'Pilih jenis umpan balik';

  @override
  String get feedbackTypeRequired => 'Jenis umpan balik wajib diisi.';

  @override
  String get yourMessage => 'Pesan Anda';

  @override
  String get adminReply => 'Balasan Admin';

  @override
  String get waitingForReply => 'Menunggu balasan...';

  @override
  String get updateAvailableTitle => 'Pembaruan Baru Tersedia!';

  @override
  String get updateAvailableDesc =>
      'Unduh pembaruan untuk pengalaman yang lebih baik dan fitur baru.';

  @override
  String get updateRequiredDesc =>
      'Anda harus menginstal pembaruan ini untuk terus menggunakan aplikasi.';

  @override
  String get updateNowButton => 'Perbarui Sekarang';

  @override
  String get updateLaterButton => 'Nanti';

  @override
  String get updateRequiredWarning => 'Pembaruan ini diperlukan';

  @override
  String get tutorialHomeWalletTitle => 'Dompet & Toko';

  @override
  String get tutorialHomeWalletDesc =>
      'Lihat saldo Codex Coin Anda dan beli koin baru dari toko.';

  @override
  String get tutorialHomeNotificationsTitle => 'Pemberitahuan';

  @override
  String get tutorialHomeNotificationsDesc =>
      'Dapatkan pemberitahuan instan tentang cerita dan pengikut baru Anda.';

  @override
  String get tutorialHomeChatTitle => 'Pesan';

  @override
  String get tutorialHomeChatDesc => 'Pesan dengan penulis dan pembaca lain.';

  @override
  String get tutorialHomeForumTitle => 'Forum & Diskusi';

  @override
  String get tutorialHomeForumDesc =>
      'Gunakan di sini untuk berinteraksi dengan komunitas dan mendiskusikan topik.';

  @override
  String get tutorialHomeWriteTitle => 'Tulis Cerita';

  @override
  String get tutorialHomeWriteDesc =>
      'Klik tombol ini untuk membuat cerita Anda sendiri dan mengumumkannya kepada dunia.';

  @override
  String get tutorialHomeProfileTitle => 'Profil Saya';

  @override
  String get tutorialHomeProfileDesc =>
      'Buka di sini untuk mengelola cerita dan pengaturan profil Anda.';

  @override
  String get tutorialHomeMatchTitle => 'Pertandingan Penulis';

  @override
  String get tutorialHomeMatchDesc =>
      'Gunakan tombol ini untuk menemukan dan mencocokkan dengan penulis baru! Mari kita coba.';

  @override
  String get tutorialChatNewMsgTitle => 'Pesan Baru';

  @override
  String get tutorialChatNewMsgDesc => 'Mulai obrolan baru dari sini.';

  @override
  String get tutorialChatSearchTitle => 'Cari';

  @override
  String get tutorialChatSearchDesc => 'Cari di dalam obrolan Anda yang ada.';

  @override
  String get tutorialProfileEditTitle => 'Sunting Profil';

  @override
  String get tutorialProfileEditDesc =>
      'Perbarui bio, nama pengguna, dan foto profil Anda di sini.';

  @override
  String get tutorialProfileSettingsTitle => 'Pengaturan';

  @override
  String get tutorialProfileSettingsDesc =>
      'Kelola preferensi aplikasi, pengaturan privasi, dan tema di sini.';

  @override
  String get tutorialSearchTitle => 'Pencarian Komprehensif';

  @override
  String get tutorialSearchDesc =>
      'Cari berdasarkan nama cerita, penulis atau kata kunci.';

  @override
  String get tutorialSearchCategoriesTitle => 'Kategori';

  @override
  String get tutorialSearchCategoriesDesc =>
      'Filter cerita dengan memilih genre yang Anda minati.';

  @override
  String get tutorialDiscussionTitle => 'Topik Diskusi';

  @override
  String get tutorialDiscussionDesc =>
      'Lihat diskusi terkini di mana Anda dapat berinteraksi dengan komunitas.';

  @override
  String get tutorialDiscussionAddTitle => 'Buka Topik Baru';

  @override
  String get tutorialDiscussionAddDesc =>
      'Gunakan tombol ini untuk memulai topik diskusi Anda sendiri.';

  @override
  String get tutorialCoinPackagesTitle => 'Paket Koin Codex';

  @override
  String get tutorialCoinPackagesDesc =>
      'Dapatkan koin untuk mengakses cerita orisinal dan mendukung penulis.';

  @override
  String get tutorialCoinFreeTitle => 'Koin Gratis';

  @override
  String get tutorialCoinFreeDesc =>
      'Hasilkan koin gratis dengan menonton iklan atau bonus harian.';

  @override
  String get tutorialLeaderboardFiltersTitle => 'Filter Peringkat';

  @override
  String get tutorialLeaderboardFiltersDesc =>
      'Lihat yang terbaik mingguan, bulanan, atau sepanjang masa.';

  @override
  String get tutorialLeaderboardListTitle => 'podium';

  @override
  String get tutorialLeaderboardListDesc =>
      'Temukan penulis dan cerita paling populer di aplikasi.';

  @override
  String get tutorialCreateStoryCoverTitle => 'Sampul Cerita';

  @override
  String get tutorialCreateStoryCoverDesc =>
      'Unggah foto sampul yang menarik untuk mengesankan pembaca.';

  @override
  String get tutorialCreateStoryDetailsTitle => 'Detail Cerita';

  @override
  String get tutorialCreateStoryDetailsDesc =>
      'Tentukan cerita Anda dengan menetapkan judul, ringkasan, dan genre.';

  @override
  String get tutorialWriteStatsTitle => 'Statistik Penulis';

  @override
  String get tutorialWriteStatsDesc =>
      'Lacak total bacaan, suka, dan pengikut cerita Anda di sini.';

  @override
  String get tutorialWriteCreateTitle => 'Buat Cerita Baru';

  @override
  String get tutorialWriteCreateDesc =>
      'Bebaskan imajinasi Anda! Gunakan tombol ini untuk mulai menulis cerita baru.';

  @override
  String get tutorialReadingSettingsTitle => 'Pengaturan Penampilan';

  @override
  String get tutorialReadingSettingsDesc =>
      'Sesuaikan ukuran font, jenis dan warna latar belakang sesuka Anda.';

  @override
  String get tutorialReadingTtsTitle => 'Membaca Suara';

  @override
  String get tutorialReadingTtsDesc =>
      'Ingin mendengarkan ceritanya? Mulai membaca suara dengan tombol ini.';

  @override
  String get tutorialReadingLikeTitle => 'Suka dan Komentar';

  @override
  String get tutorialReadingLikeDesc =>
      'Sukai ceritanya untuk mendukung penulis dan berbagi pemikiran dalam komentar.';

  @override
  String get tutorialMatchCardTitle => 'Kartu Penulis';

  @override
  String get tutorialMatchCardDesc =>
      'Lihat profil penulis dan cerita populer di sini.';

  @override
  String get tutorialMatchLikeTitle => 'Suka';

  @override
  String get tutorialMatchLikeDesc =>
      'Geser ke kanan atau tekan tombol ini untuk menyukai penulisnya.';

  @override
  String get tutorialMatchDislikeTitle => 'Lulus';

  @override
  String get tutorialMatchDislikeDesc =>
      'Geser ke kiri atau tekan tombol ini jika tidak tertarik.';

  @override
  String get tutorialMatchSuperLikeTitle => 'Sangat Suka';

  @override
  String get tutorialMatchSuperLikeDesc =>
      'Sangat menyukainya? Sangat Suka untuk mendapatkan perhatian!';

  @override
  String get tutorialSkip => 'lewati';

  @override
  String get tutorialContinueReadingTitle => 'Lanjutkan Membaca';

  @override
  String get tutorialContinueReadingDesc =>
      'Lanjutkan cerita Anda dari bagian terakhir yang Anda tinggalkan.';

  @override
  String get tutorialStoryCardsTitle => 'Kartu Cerita';

  @override
  String get tutorialStoryCardsDesc =>
      'Ketuk untuk mulai membaca atau melihat detailnya.';

  @override
  String get tutorialLibraryTitle => 'Perpustakaan Anda';

  @override
  String get tutorialLibraryDesc =>
      'Akses cerita tersimpan, unduhan, dan daftar bacaan Anda di sini.';

  @override
  String get tutorialMenuSettingsTitle => 'Menu dan Pengaturan';

  @override
  String get tutorialMenuSettingsDesc =>
      'Temukan pengaturan, opsi tema, papan peringkat, dan lainnya di menu ini.';

  @override
  String get tutorialWelcomeTitle => 'Selamat datang di Codex!';

  @override
  String get tutorialWelcomeDesc =>
      'Mari perkenalkan aplikasinya kepada Anda. Ketuk di mana saja untuk melanjutkan atau melewati tur.';

  @override
  String get totalLabel => 'jumlah';

  @override
  String get reactionsLabel => 'Reaksi';

  @override
  String get voiceNotesLabel => 'Catatan Suara';

  @override
  String get recordLabel => 'Rekam';

  @override
  String get noVoiceNotes => 'Belum ada catatan suara';

  @override
  String get firstVoiceNotePrompt => 'Tinggalkan catatan suara pertama!';

  @override
  String get microphonePermissionRequired => 'Izin mikrofon diperlukan';

  @override
  String get saveVoiceNote => 'Simpan Catatan Suara';

  @override
  String paragraphRecordingLabel(int index) {
    return 'Rekaman suara untuk paragraf $index';
  }

  @override
  String maxRecordingTime(String time) {
    return 'Maks $time';
  }

  @override
  String get startRecordingPrompt => 'Ketuk tombol untuk mulai merekam';

  @override
  String get voiceNoteUploadError => 'Gagal mengunggah catatan suara';

  @override
  String get report => 'Laporkan';

  @override
  String get podcastStudio => 'Studio Podcast';

  @override
  String get soundEffects => 'Efek Suara';

  @override
  String get startNarrationPrompt =>
      'Ketuk tombol rekam untuk mulai menceritakan bab';

  @override
  String get narrationUploading => 'Narasi diunggah...';

  @override
  String get narrationUploadSuccess => 'Berhasil diunggah!';

  @override
  String get narrationUploadError => 'Gagal mengunggah';

  @override
  String get selectNarration => 'Pilih Narasi';

  @override
  String narratorLabel(String name) {
    return 'Narator: $name';
  }

  @override
  String get noNarrations => 'Belum ada narasi';

  @override
  String get firstNarrationPrompt => 'Rekam buku audio pertama!';

  @override
  String get pendingNarrationsEmpty => 'Tidak ada narasi yang tertunda';

  @override
  String get approve => 'Menyetujui';

  @override
  String get nowPlaying => 'SEKARANG BERMAIN';

  @override
  String get sleepTimer => 'Pengatur Waktu Tidur';

  @override
  String minutesLabel(int minutes) {
    return '$minutes menit';
  }

  @override
  String get endOfChapter => 'Akhir bab';

  @override
  String stopAfterMinutes(int minutes) {
    return 'Berhenti setelah $minutes menit';
  }

  @override
  String get newAudioChapter => 'Bab Audio Baru';

  @override
  String get editAudioChapter => 'Sunting Bab';

  @override
  String get recordingStatusLabel => 'Merekam...';

  @override
  String get recordingCompleteLabel => 'Perekaman Selesai';

  @override
  String get rerecordLabel => 'Rekam ulang';

  @override
  String get readyToRecordLabel => 'Siap Merekam';

  @override
  String get startRecordingActionLabel => 'Ketuk tombol untuk mulai merekam';

  @override
  String get storyFormat => 'Format Cerita';

  @override
  String get writtenStory => 'Cerita Tertulis';

  @override
  String get writeText => 'Tulis sebagai teks';

  @override
  String get audioStory => 'Cerita Audio';

  @override
  String get recordAudio => 'Rekam sebagai audio';

  @override
  String get audioStoryInfo =>
      'Anda akan merekam cerita Anda sebagai audio. Anda dapat membaca setiap bab dengan mikrofon.';

  @override
  String get effectRain => 'Hujan';

  @override
  String get effectThunder => 'Guntur';

  @override
  String get effectWind => 'Angin';

  @override
  String get effectFire => 'Api';

  @override
  String get effectOcean => 'Gelombang Laut';

  @override
  String get effectBirds => 'Burung';

  @override
  String get effectFootsteps => 'Langkah kaki';

  @override
  String get effectDoor => 'Pembukaan Pintu';

  @override
  String get effectKnock => 'Mengetuk Pintu';

  @override
  String get effectGlass => 'Pecahnya Kaca';

  @override
  String get effectSuspense => 'Ketegangan';

  @override
  String get effectRomantic => 'Romantis';

  @override
  String get effectHappy => 'Senang';

  @override
  String get effectSad => 'Sedih';

  @override
  String get effectHorror => 'Horor';

  @override
  String get effectCrowd => 'Kerumunan';

  @override
  String get effectCity => 'Kota';

  @override
  String get effectForest => 'Hutan';

  @override
  String get anonymousLabel => 'Anonim';

  @override
  String get categoryNature => 'Alam';

  @override
  String get categoryAction => 'Tindakan';

  @override
  String get categoryMusic => 'Musik';

  @override
  String get categoryAmbience => 'Suasana';

  @override
  String get pleaseEnterChapterTitle => 'Silakan masukkan judul bab';

  @override
  String get pleaseRecordAudio => 'Silakan rekam audio';

  @override
  String get paragraph => 'Paragraf';

  @override
  String get noPendingNarrations => 'Tidak ada narasi yang tertunda';

  @override
  String effectsCount(int count) {
    return '$count efek';
  }

  @override
  String get studioGain => 'Keuntungan';

  @override
  String get studioReverb => 'Gema';

  @override
  String get studioNoiseReduction => 'Pengurangan Kebisingan';

  @override
  String get micSettings => 'Pengaturan Mikrofon';

  @override
  String get waveform => 'Bentuk gelombang';

  @override
  String get fromYourVoice => 'Dari Suaramu';

  @override
  String get listenNow => 'Dengarkan Sekarang';

  @override
  String get minutes => 'Menit';

  @override
  String get effectPiano => 'piano';

  @override
  String get speed => 'Kecepatan';

  @override
  String get likeVerb => 'Suka';

  @override
  String get studioRecording => 'Rekaman';

  @override
  String get studioPaused => 'Dijeda';

  @override
  String get studioResume => 'Lanjutkan';

  @override
  String get studioStop => 'Berhenti';

  @override
  String get studioTrimStart => 'Pangkas Mulai';

  @override
  String get studioTrimEnd => 'Potong Akhir';

  @override
  String get studioDeleteSegment => 'Hapus Segmen';

  @override
  String get studioNoiseRemoval => 'Penghapusan Kebisingan';

  @override
  String get studioAudioCleaning => 'Pembersihan Audio';

  @override
  String get studioEffectsLibrary => 'Perpustakaan Efek';

  @override
  String get authorNote => 'Catatan Penulis';

  @override
  String get listenAuthorNote => 'Dengarkan Catatan Penulis';

  @override
  String get addToCollection => 'Tambahkan ke Koleksi';

  @override
  String get createCollection => 'Buat Koleksi';

  @override
  String get collectionName => 'Nama Koleksi';

  @override
  String get myCollections => 'Koleksi Saya';

  @override
  String get readyToRecord => 'Siap Merekam';

  @override
  String get script => 'naskah';

  @override
  String get autoScroll => 'Gulir Otomatis';

  @override
  String get discardRecordingTitle => 'Buang Rekaman';

  @override
  String get discardRecordingDesc => 'Buang Deskripsi Rekaman';

  @override
  String get uploadSuccess => 'Unggah Berhasil';

  @override
  String uploadFailed(String error) {
    return 'Pengunggahan Gagal';
  }

  @override
  String get narrationPublishedTitle => 'Narasi Diterbitkan';

  @override
  String get narrationPublishedDesc => 'Deskripsi Narasi yang Diterbitkan';

  @override
  String get micPermissionRequired => 'Izin mikrofon diperlukan';

  @override
  String get giftLabel => 'Label Hadiah';

  @override
  String get bookmark => 'Penanda buku';

  @override
  String get bookmarkAdded => 'Penanda ditambahkan';

  @override
  String get bookmarkRemoved => 'Penanda dihapus';

  @override
  String get selectGift => 'Pilih Hadiah';

  @override
  String giftSent(String name) {
    return 'Hadiah dikirim ke: $name';
  }

  @override
  String get premiumListening => 'Mendengarkan Premium';

  @override
  String get noCollectionsYet => 'Belum ada koleksi.';

  @override
  String get createFirstCollection => 'Buat koleksi pertama Anda!';

  @override
  String storiesCount(int count) {
    return '$count cerita';
  }

  @override
  String get addedToCollection => 'Ditambahkan ke koleksi';

  @override
  String get removedFromCollection => 'Dihapus dari koleksi';

  @override
  String get reviewRecording => 'Tinjau Rekaman';

  @override
  String get rerecord => 'Rekam ulang';

  @override
  String get exitRecordingTitle => 'Keluar dari Perekaman';

  @override
  String get exitRecordingMessage => 'Keluar dari Pesan Perekaman';

  @override
  String get effectAdded => 'Efek Ditambahkan';

  @override
  String get cutRegions => 'Potong Wilayah';

  @override
  String get recording => 'Rekaman';

  @override
  String get ready => 'Siap';

  @override
  String get voiceNote => 'Catatan Suara';

  @override
  String get ecoCancellation => 'Pembatalan Ramah Lingkungan';

  @override
  String get audioCompression => 'Kompresi Audio';

  @override
  String get scriptReading => 'Membaca';

  @override
  String get scriptWriting => 'Menulis';

  @override
  String get scriptWritingHint => 'Petunjuk Penulisan Naskah';

  @override
  String get enterScriptHint => 'Masukkan Petunjuk Skrip';

  @override
  String get audioEditor => 'Penyunting Audio';

  @override
  String get trimAudio => 'Potong Audio';

  @override
  String get audioEffects => 'Efek Audio';

  @override
  String get fadeEffects => 'Efek Pudar';

  @override
  String get backgroundMusic => 'Musik Latar Belakang';

  @override
  String get noiseReduction => 'Pengurangan Kebisingan';

  @override
  String get bassBoost => 'Peningkatan Bass';

  @override
  String get reverb => 'Gema';

  @override
  String get duration => 'Durasi';

  @override
  String get applyChanges => 'Terapkan Perubahan';

  @override
  String get bgMusicRain => 'Hujan';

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
  String get equalizer => 'Ekualiser';

  @override
  String get bass => 'Bas';

  @override
  String get treble => 'tiga kali lipat';

  @override
  String get reset => 'Setel ulang';

  @override
  String get addBookmark => 'Tambahkan Penanda';

  @override
  String get bookmarks => 'Bookmark';

  @override
  String get noBookmarks => 'Belum ada bookmark.';

  @override
  String get downloadForOffline => 'Unduh Offline';

  @override
  String get downloading => 'Mengunduh...';

  @override
  String get deleteDownload => 'Hapus Unduh';

  @override
  String get deleteDownloadConfirm => 'Hapus Konfirmasi Unduhan';

  @override
  String get shareAtTime => 'Bagikan pada Waktunya';

  @override
  String get searchWord => 'Pencarian Kata';

  @override
  String get chapterTitle => 'Judul Bab';

  @override
  String get apply => 'Terapkan';

  @override
  String get maxDistance => 'Jarak Maks';

  @override
  String get defaultUserName => 'Pengguna';

  @override
  String get insufficientCoinsForSuperLike =>
      'Koin tidak mencukupi untuk Pilihan Editor!';

  @override
  String get km => 'km';

  @override
  String get storyNotFound => 'Cerita tidak ditemukan';

  @override
  String get continueListening => 'Lanjutkan Mendengarkan';

  @override
  String get continueReadingPrefix => 'Di mana Anda pergi:';

  @override
  String get startListening => 'MULAI MENDENGARKAN';

  @override
  String get minutesAbbr => 'menit';

  @override
  String get audioNote => 'Catatan Audio';

  @override
  String get commentAction => 'Komentar';

  @override
  String get commentNotificationTitle => 'Komentar Baru di Cerita Anda! ✍️';

  @override
  String quoteCommentNotificationBody(String username, String comment) {
    return '$username mengomentari kutipan: \"$username\"';
  }

  @override
  String get tokenError => 'Info token tidak tersedia.';

  @override
  String get socialLikeNotifTitle => 'Suka Baru';

  @override
  String socialLikeNotifBody(String name, String postSnippet) {
    return '$name menyukai postingan Anda: \"$name\"';
  }

  @override
  String get socialCommentNotifTitle => 'Balasan Baru';

  @override
  String socialCommentNotifBody(String name, String commentText) {
    return '$name membalas postingan Anda: \"$name\"';
  }

  @override
  String get socialQuoteNotifTitle => 'Dikutip';

  @override
  String socialQuoteNotifBody(String name, String quoteText) {
    return '$name mengutip postingan Anda: \"$name\"';
  }

  @override
  String get socialRepostNotifTitle => 'Diposting ulang';

  @override
  String socialRepostNotifBody(String name) {
    return '$name mem-posting ulang postingan Anda.';
  }

  @override
  String get codexCoinRateTR => '1 Koin Codex = 3,00 TL';

  @override
  String get codexCoinRateUSD => '1 Koin Kodeks = 0,20';

  @override
  String codexCoinLabel(int amount) {
    return 'jumlah KOIN CODEX';
  }

  @override
  String get adminPanelSubtitle => 'Manajemen dan pengaturan';

  @override
  String get loginRequired => 'Silakan masuk';

  @override
  String get noDrafts => 'Tidak ada draf yang ditemukan.';

  @override
  String get defaultShareText => 'Kutipan dari cerita Codex...';

  @override
  String get requiredField => 'Bidang ini wajib diisi';

  @override
  String get passwordMismatch => 'Kata sandi tidak cocok';

  @override
  String get other => 'Lainnya';

  @override
  String get postUpdated => 'Posting diperbarui!';

  @override
  String get commentDeleted => 'Komentar dihapus!';

  @override
  String get editComment => 'Sunting Komentar';

  @override
  String get commentUpdated => 'Komentar diperbarui!';

  @override
  String get userBlockedYou => 'Pengguna ini memblokir Anda';

  @override
  String get unblock => 'Buka blokir';

  @override
  String get premiumSubscription => 'Kodeks Premium';

  @override
  String get premiumActive => 'AKTIF';

  @override
  String get premiumFeatureNoAds => 'Pengalaman bebas iklan';

  @override
  String get premiumFeatureMonthlyCoins => '45 Koin Codex setiap bulan';

  @override
  String get premiumFeatureBadge => 'Lencana premium eksklusif';

  @override
  String premiumExpiryDate(String date) {
    return 'Kedaluwarsa: $date';
  }

  @override
  String get purchaseButton => 'Beli';

  @override
  String get restorePurchases => 'Pulihkan Pembelian';

  @override
  String get coinPackageSubtitle => 'Paket Koin Codex';

  @override
  String get premiumActivated => 'Keanggotaan premium diaktifkan! 🎉';

  @override
  String get giftReceivedTitle => 'Hadiah Diterima! 🎁';

  @override
  String giftReceivedBody(String senderName, String storyTitle, int amount) {
    return '$senderName mengirimi Anda $senderName Koin untuk \'$senderName\'!';
  }

  @override
  String get giftSentTitle => 'Hadiah Terkirim ✅';

  @override
  String giftSentBody(String authorName, int amount) {
    return 'Anda mengirim $amount Koin ke penulis $amount.';
  }

  @override
  String get premiumActiveTitle => 'Premium Aktif! 🌟';

  @override
  String get premiumActiveBody =>
      'Keanggotaan Codex Premium Anda berhasil diaktifkan. Terima kasih!';

  @override
  String get coinsLoadedTitle => 'Koin Dimuat 💰';

  @override
  String coinsLoadedBody(int amount) {
    return '$amount Koin ditambahkan ke akun Anda. Selamat membaca!';
  }

  @override
  String get editorsChoiceDesc => 'Wajib dibaca, pasti dibaca';

  @override
  String get channels => 'Saluran';

  @override
  String get createChannel => 'Buat Saluran';

  @override
  String get channelDesc => 'Deskripsi';

  @override
  String get channelNameHint => 'Contoh: Klub Buku';

  @override
  String get joinChannel => 'Bergabunglah dengan Saluran';

  @override
  String get channelMembers => 'Anggota';

  @override
  String get noChannels => 'Belum ada saluran. Buat satu!';

  @override
  String get createChannelTitle => 'Buat Saluran';

  @override
  String get noPinnedMessages => 'Tidak ada pesan yang disematkan.';

  @override
  String pinnedBy(String senderName) {
    return 'Disematkan oleh $senderName';
  }

  @override
  String slowModeActive(int seconds) {
    return 'Mode lambat aktif. Harap tunggu ${seconds}s.';
  }

  @override
  String get uploadingMedia => 'Mengunggah media...';

  @override
  String get shareImage => 'Bagikan Gambar';

  @override
  String get shareVideo => 'Bagikan Video';

  @override
  String get camera => 'Kamera';

  @override
  String get moderationSettings => 'Pengaturan Moderasi';

  @override
  String get slowMode => 'Modus Lambat';

  @override
  String slowModeCooldownDesc(int seconds) {
    return '${seconds}s waktu tunggu antar pesan';
  }

  @override
  String get selectDuration => 'Pilih durasi';

  @override
  String userMutedFor(String duration) {
    return 'Pengguna dibisukan untuk $duration';
  }

  @override
  String get myProfile => 'Profil Saya';

  @override
  String get promoteToAdmin => 'Promosikan ke Admin';

  @override
  String get demoteAdmin => 'Hapus Admin';

  @override
  String get muteUser => 'Bisu';

  @override
  String get kick => 'Tendangan';

  @override
  String get ban => 'Larangan';

  @override
  String get unpinMessage => 'Lepas sematan Pesan';

  @override
  String get pinMessage => 'Sematkan Pesan';

  @override
  String welcomeToRoom(String roomName) {
    return 'Selamat datang di ruangan # $roomName!';
  }

  @override
  String get startConversation => 'Mulai percakapan.';

  @override
  String get typeToSearch => 'Ketik untuk mencari';

  @override
  String noResultsFor(String query) {
    return 'Tidak ada hasil untuk \"$query\"';
  }

  @override
  String get changePassword => 'Ubah Kata Sandi';

  @override
  String get oldPassword => 'Kata Sandi Lama';

  @override
  String get newPassword => 'Kata Sandi Baru';

  @override
  String get passwordRequired => 'Diperlukan kata sandi';

  @override
  String get incorrectPassword => 'Kata Sandi Salah';

  @override
  String get passwordUpdated => 'Kata sandi berhasil diperbarui';

  @override
  String enterRoomPassword(String roomName) {
    return 'Masukkan Kata Sandi untuk #$roomName';
  }

  @override
  String get textChannels => 'SALURAN TEKS';

  @override
  String get createTextChannel => 'Buat Saluran Teks';

  @override
  String get textChannel => 'Saluran Teks';

  @override
  String get lockedChannel => 'Saluran Terkunci (Terenkripsi)';

  @override
  String get editChannel => 'Sunting Saluran';

  @override
  String get channelDescription => 'Deskripsi Saluran';

  @override
  String get members => 'ANGGOTA';

  @override
  String get online => 'ONLINE';

  @override
  String get offline => 'Luring';

  @override
  String get owner => 'Pemilik';

  @override
  String get admin => 'Admin';

  @override
  String slowModeDesc(int seconds) {
    return 'Anggota dapat mengirim pesan setiap $seconds detik.';
  }

  @override
  String get channelCreated => 'Saluran berhasil dibuat';

  @override
  String get channelDeleted => 'Saluran dihapus';

  @override
  String get deleteChannelConfirm =>
      'Apakah Anda yakin ingin menghapus saluran ini? Tidak dapat dibatalkan.';

  @override
  String get leaveChannelConfirm =>
      'Apakah Anda yakin ingin keluar dari saluran ini?';

  @override
  String get messagePinned => 'Pesan disematkan';

  @override
  String get messageUnpinned => 'Pesan dilepas pinnya';

  @override
  String get searchChannels => 'Cari Saluran';

  @override
  String get searchMembers => 'Cari Anggota';

  @override
  String get noMembers => 'Tidak ada anggota yang ditemukan';

  @override
  String get gallery => 'Galeri';

  @override
  String get copyText => 'Salin Teks';

  @override
  String get readingListCreated => 'Daftar bacaan dibuat';

  @override
  String get readingListDeleted => 'Daftar bacaan dihapus';

  @override
  String get addToReadingList => 'Tambahkan ke Daftar Bacaan';

  @override
  String get createReadingList => 'Buat Daftar Bacaan';

  @override
  String get publicList => 'Publik';

  @override
  String get privateList => 'Daftar Pribadi';

  @override
  String get emptyReadingList => 'Daftar bacaan ini kosong';

  @override
  String get join => 'Bergabunglah';

  @override
  String get required => 'Diperlukan';

  @override
  String get closeSearch => 'Tutup Pencarian';

  @override
  String readingListShareMessage(String listName, int count) {
    return 'Lihat daftar bacaan \'$listName\' yang saya buat di Codex! Berisi $listName cerita hebat.';
  }

  @override
  String readingListShareSubject(String listName) {
    return 'Daftar Bacaan Codex Saya: $listName';
  }

  @override
  String get noReadingListsCreated => 'Anda belum membuat daftar apa pun.';

  @override
  String get noPublicReadingLists =>
      'Tidak ada daftar publik untuk pengguna ini.';

  @override
  String get untitledCollection => 'Koleksi Tanpa Judul';

  @override
  String get shareList => 'Bagikan Daftar';

  @override
  String get addMembers => 'Tambahkan Anggota';

  @override
  String get broadcastChannel => 'Saluran Siaran';

  @override
  String get broadcastRoom => 'Ruang Siaran';

  @override
  String get onlyAdminsCanPostInRoom =>
      'Hanya admin yang dapat memposting di ruangan ini.';

  @override
  String get roomCapacity => 'Kapasitas Ruangan';

  @override
  String get unlimited => 'Tidak terbatas';

  @override
  String usersCount(int count) {
    return '$count Pengguna';
  }

  @override
  String get roomFull => 'Kamar Penuh';

  @override
  String get joinRoom => 'Bergabunglah dengan Kamar';

  @override
  String chapterAge(String age) {
    return 'Bab $age';
  }

  @override
  String get synopsis => 'Sinopsis';

  @override
  String get nextBook => 'Buku Berikutnya';

  @override
  String get currentlyReading => 'Sedang Membaca';

  @override
  String get editorsChoiceAction => 'Pilihan Editor';

  @override
  String matchScore(int score) {
    return '%$score Cocok';
  }

  @override
  String get nearby => 'Terdekat';

  @override
  String get editMatchProfile => 'Edit Profil Pertandingan';

  @override
  String get photosMax5 => 'Foto (Maks 6)';

  @override
  String get booksReadCount => 'Buku Baca';

  @override
  String get favoriteBook => 'Buku Favorit';

  @override
  String get top10Books => 'Buku Favorit';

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
  String get codexChatTitle => 'Mengobrol dengan Codex';

  @override
  String get codexChatSubtitle => 'Ngobrol dengan karakter';

  @override
  String get codexChatBadge => 'AI';

  @override
  String get codexPreparing => 'Mempersiapkan Kodeks...';

  @override
  String get codexActivate => 'Aktifkan Kodeks';

  @override
  String get codexLoadingInfo =>
      'Mengunduh mesin Codex (~2,5 GB). Ini adalah proses satu kali untuk penggunaan offline sepenuhnya.';

  @override
  String get codexFirstTimeInfo =>
      'Untuk ngobrol dengan karakter ini, saya perlu mengunduh mesin Codex ke ponsel Anda (~2,5 GB). Setelah diunduh, ini berfungsi 100% offline.';

  @override
  String get stopDownload => 'Hentikan Unduhan';

  @override
  String get codexOfflineSupport =>
      'Tidak diperlukan internet setelah mengunduh';

  @override
  String get poweredByCodex => 'Didukung oleh Codex';

  @override
  String get aboutCodex => 'Tentang Kodeks';

  @override
  String get codexDescription =>
      'Codex adalah mesin AI berpemilik yang dikembangkan khusus untuk Codex Story. Semua pemrosesan terjadi langsung di perangkat Anda.';

  @override
  String get codexLabelEngine => '🚀 Mesin';

  @override
  String get codexLabelPrivacy => '🔒 Privasi';

  @override
  String get codexLabelInternet => '🌐 Internet';

  @override
  String get codexLabelChat => '💬 Obrolan';

  @override
  String get codexStatusUnlimitedChat => 'Pesan tanpa batas';

  @override
  String get codexStatusPrivacyInfo =>
      'Data tidak pernah meninggalkan perangkat';

  @override
  String get codexStatusNoInternet => 'Tidak diperlukan (Sepenuhnya offline)';

  @override
  String get codexStatusCheckingDevice => 'Memeriksa perangkat...';

  @override
  String get codexStatusCheckingModel => 'Memeriksa file model...';

  @override
  String get codexStatusLoadingContext => 'Memuat bab dan konteks karakter...';

  @override
  String get codexStatusStartingSession => 'Memulai sesi karakter...';

  @override
  String get codexToChatWith => 'untuk ngobrol dengan';

  @override
  String codexChatHint(String characterName) {
    return 'Bicara dengan $characterName...';
  }

  @override
  String get codexModelNotReady =>
      'File model tidak ditemukan. Silakan unduh terlebih dahulu.';

  @override
  String get storyWorldTitle => 'Dunia Cerita';

  @override
  String get charactersTab => 'Karakter';

  @override
  String get glossaryTab => 'Glosarium';

  @override
  String get timelineTab => 'Garis waktu';

  @override
  String get factionsTab => 'Fraksi';

  @override
  String get worldMapTab => 'Peta Dunia';

  @override
  String get relationMapTab => 'Peta Relasi';

  @override
  String get factionName => 'Nama Fraksi';

  @override
  String get factionMotto => 'Motto';

  @override
  String get factionMottoHint => 'Contoh: Persatuan adalah kekuatan...';

  @override
  String get factionDescription => 'Deskripsi';

  @override
  String get factionColor => 'Warna';

  @override
  String get factionMembers => 'Anggota';

  @override
  String get addFaction => 'Tambahkan Fraksi';

  @override
  String get editFaction => 'Sunting Fraksi';

  @override
  String get noFactionsYet => 'Belum ada faksi yang ditambahkan.';

  @override
  String get selectMembers => 'Pilih Anggota';

  @override
  String memberCount(int count) {
    return '$count Anggota';
  }

  @override
  String get addRelation => 'Tambahkan Relasi';

  @override
  String get editRelation => 'Sunting Relasi';

  @override
  String get relationType => 'Ketik';

  @override
  String get relationRomantic => '❤️ Romantis';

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
  String get relationPolitical => '🏛️ Politik';

  @override
  String get relationMysterious => '❓ Misterius';

  @override
  String get relationDescription => 'Deskripsi';

  @override
  String get relationStrength => 'Kekuatan Hubungan';

  @override
  String get relationDirection => 'Arah';

  @override
  String get oneWay => 'Satu arah';

  @override
  String get twoWay => 'Dua Arah';

  @override
  String get showAll => 'Semua';

  @override
  String get connections => 'koneksi';

  @override
  String get noRelationsYet => 'Belum ada hubungan karakter yang ditambahkan.';

  @override
  String get selectCharacter => 'Pilih Karakter';

  @override
  String get fromCharacter => 'Dari';

  @override
  String get toCharacter => 'Untuk';

  @override
  String get characterStatus => 'Status';

  @override
  String get statusAlive => 'Hidup';

  @override
  String get statusDead => 'Mati';

  @override
  String get statusMissing => 'Hilang';

  @override
  String get statusUnknown => 'Tidak diketahui';

  @override
  String get firstAppearance => 'Penampilan Pertama';

  @override
  String get firstAppearanceHint => 'Contoh: Bab 3';

  @override
  String get personalityTraits => 'Ciri-ciri Kepribadian';

  @override
  String get addTrait => 'Tambahkan Sifat';

  @override
  String get traitName => 'Nama Sifat';

  @override
  String get traitNameHint => 'Contoh: Keberanian';

  @override
  String get traitValue => 'Nilai (1-10)';

  @override
  String get characterGallery => 'Galeri Karakter';

  @override
  String get addImage => 'Tambahkan Gambar';

  @override
  String get characterProfile => 'Profil Karakter';

  @override
  String get worldMap => 'Peta Dunia';

  @override
  String get uploadMap => 'Unggah Peta';

  @override
  String get addPin => 'Tambahkan Pin';

  @override
  String get editPin => 'Sunting Pin';

  @override
  String get pinTitle => 'Nama Lokasi';

  @override
  String get pinDescription => 'Deskripsi Lokasi';

  @override
  String get noPinsYet => 'Belum ada pin yang ditambahkan.';

  @override
  String get noMapYet => 'Belum ada peta dunia yang diunggah.';

  @override
  String get tapToAddPin => 'Ketuk pada peta untuk menambahkan pin';

  @override
  String get authorControls => 'Kontrol Penulis';

  @override
  String get visibilitySettings => 'Pengaturan Visibilitas';

  @override
  String get hideItem => 'Sembunyikan';

  @override
  String get showItem => 'Tunjukkan';

  @override
  String get spoilerProtection => 'Perlindungan Spoiler';

  @override
  String get visibleAfterChapter => 'Terlihat setelah bab';

  @override
  String get worldStats => 'Statistik Dunia';

  @override
  String get hiddenItems => 'Barang Tersembunyi';

  @override
  String get visibleItems => 'Item yang Terlihat';

  @override
  String get exploreWorld => 'Jelajahi Dunia';

  @override
  String get worldBuilding => 'Bangunan Dunia';

  @override
  String get noContentYet => 'Belum ada konten yang ditambahkan.';

  @override
  String get writeToCreateStory => 'Menulis untuk membuat cerita';

  @override
  String get recordToCreateStory => 'Rekam untuk membuat cerita';

  @override
  String get voiceNoteManagementDesc =>
      'Ada catatan suara yang dilampirkan pada cerita Anda. Apa yang ingin kamu lakukan?';

  @override
  String get draftAutoLoaded => 'Draf dimuat secara otomatis';

  @override
  String get draftFound => 'Draf Ditemukan';

  @override
  String get draftRestoreQuestion =>
      'Anda memiliki draf yang belum disimpan. Apakah Anda ingin memuatnya?';

  @override
  String get noDelete => 'Tidak, Hapus';

  @override
  String get yesLoad => 'Ya, Muat';

  @override
  String get selectHint => 'Pilih...';

  @override
  String get currentMembers => 'Anggota Saat Ini';

  @override
  String get charactersCount => 'menghitung Karakter';

  @override
  String get wordCountLabel => 'menghitung Kata-kata';

  @override
  String get overview => 'Ikhtisar';

  @override
  String get analytics => 'Analisis';

  @override
  String get quickLook => 'Lihat Cepat';

  @override
  String get likesNoun => 'Suka';

  @override
  String get commentsNoun => 'Komentar';

  @override
  String get libraryNoun => 'Perpustakaan';

  @override
  String get authorNoteTab => 'Catatan Penulis';

  @override
  String get storyTip => 'Tip Cerita';

  @override
  String get dashboardAuthorNoteDesc =>
      'Pastikan gambar sampul Anda berkualitas tinggi. Pembaca mengklik sampul yang menarik 40% lebih banyak.';

  @override
  String get formatInteractive => 'Cerita Interaktif';

  @override
  String get formatStandard => 'Standar';

  @override
  String get interactiveStoryDesc =>
      'Buat fiksi interaktif dengan jalur percabangan dan akhiran berbeda berdasarkan pilihan pembaca.';

  @override
  String get standardStoryDesc =>
      'Pengalaman membaca linier tradisional ditulis bab demi bab.';

  @override
  String get nodes => 'Node';

  @override
  String get roadmap => 'Peta jalan';

  @override
  String get howToWriteInteractive =>
      'Bagaimana Cara Menulis Cerita Interaktif?';

  @override
  String get howToWriteStep1Title => 'Buat Node Awal';

  @override
  String get howToWriteStep1Desc =>
      'Node pertama yang Anda tambahkan menjadi titik masuk cerita.';

  @override
  String get howToWriteStep2Title => 'Menulis Teks Cerita';

  @override
  String get howToWriteStep2Desc =>
      'Tulis paragraf yang akan dilihat pembaca di dalam node.';

  @override
  String get howToWriteStep3Title => 'Tambahkan Opsi Keputusan';

  @override
  String get howToWriteStep3Desc =>
      'Tambahkan tombol seperti \'Ke kiri\', \'Ke kanan\' untuk pembaca.';

  @override
  String get howToWriteStep4Title => 'Tautkan Node Bersama';

  @override
  String get howToWriteStep4Desc =>
      'Pilih node mana yang menjadi tujuan setiap keputusan.';

  @override
  String get howToWriteStep5Title => 'Tetapkan Titik Akhir';

  @override
  String get howToWriteStep5Desc =>
      'Tandai titik akhir cerita sebagai \'Titik Akhir\'.';

  @override
  String get gotItClose => 'Oke, hampir';

  @override
  String get totalNodes => 'Jumlah Node';

  @override
  String get endPoints => 'Poin Akhir';

  @override
  String get noChoiceNodes => 'Tidak Ada Pilihan';

  @override
  String get unlinkedOptions => 'Tidak tertaut';

  @override
  String get fullyLinked => 'Tertaut Sepenuhnya';

  @override
  String get missingLink => 'Tautan Hilang';

  @override
  String get noOptions => 'Tidak Ada Pilihan';

  @override
  String get endNode => 'Node Akhir';

  @override
  String get unlinked => 'Tidak tertaut';

  @override
  String get notSet => 'Tidak Ditetapkan';

  @override
  String nodeOptions(int count) {
    return 'Pilihan: $count';
  }

  @override
  String get deleteNodeWarning =>
      'Apakah Anda yakin ingin menghapus node ini dan opsi tertautnya?';

  @override
  String get treeStartNode => 'Mulai Node';

  @override
  String get treeNormalNode => 'Node Reguler';

  @override
  String get treeEndNode => 'Node Akhir';

  @override
  String get treeWarning => 'Hilang/Kesalahan';

  @override
  String routeTo(String target) {
    return 'Sasaran: $target';
  }

  @override
  String get nodeEditor => 'Editor Node';

  @override
  String get addNode => 'Tambahkan Node Baru';

  @override
  String get editNode => 'Sunting Node';

  @override
  String get nodeTitle => 'Judul Node';

  @override
  String get nodeContent => 'Konten Cerita';

  @override
  String get nodeTitleHint => 'Contoh: Hutan Gelap';

  @override
  String get nodeContentHint =>
      'Apa yang terjadi di bagian cerita ini? Jelaskan adegan tersebut...';

  @override
  String get nodeIsEnd => 'Apakah ini titik AKHIR?';

  @override
  String get nodeIsEndDesc =>
      'Jika dipilih, tidak ada pilihan yang diberikan dan cerita berakhir di sini.';

  @override
  String get options => 'Pilihan';

  @override
  String get addOption => 'Tambahkan Opsi';

  @override
  String get optionTextHint => 'Contoh: Pergilah lebih jauh ke dalam hutan';

  @override
  String get targetNodeNotSet => 'Node target tidak ditetapkan';

  @override
  String targetNodeSet(String target) {
    return 'Sasaran: $target';
  }

  @override
  String get selectTargetNode => 'Pilih Node Target';

  @override
  String get nodeStartStart => 'Mulai dari awal';

  @override
  String nodeTransitions(int count) {
    return 'Langkah $count';
  }

  @override
  String get decisionRequired => 'Diperlukan Keputusan:';

  @override
  String get noOptionForReader =>
      'Tidak ada opsi yang ditambahkan untuk pembaca di sini.';

  @override
  String get optionNotLinked => 'Opsi ini belum tertaut ke node mana pun!';

  @override
  String get storyEnd => 'AKHIR';

  @override
  String storyEndSteps(int count) {
    return 'Anda mencapai akhir ini dalam $count langkah!';
  }

  @override
  String get storyEndChoices => 'Pilihan Anda membawa Anda ke akhir ini.';

  @override
  String get playAgainDiff => 'Mainkan Lagi dengan Pilihan Berbeda';

  @override
  String get badgeInteractive => 'INTERAKTIF';

  @override
  String get badgeDuet => 'DUET';

  @override
  String get badgeAudioBook => 'BUKU AUDIO';

  @override
  String get likeLoginRequired => 'Anda harus masuk untuk menyukai.';

  @override
  String get giftLoginRequired => 'Anda harus masuk untuk mengirim hadiah.';

  @override
  String giftSentSuccess(int amount) {
    return '$amount Koin dikirim ke penulis! Terima kasih 🎉';
  }

  @override
  String giftSentError(String error) {
    return 'Gagal mengirim hadiah: $error';
  }

  @override
  String errorOccurred(String error) {
    return 'Terjadi kesalahan: $error';
  }

  @override
  String get targetNodeNotFound => 'Node target tidak ditemukan.';

  @override
  String get noDataFound => 'Tidak ada data yang ditemukan.';

  @override
  String get goBack => 'Kembali';

  @override
  String welcomeUser(String name) {
    return 'Selamat datang, $name';
  }

  @override
  String get writeJourneyReady =>
      'Apa yang dapat Anda lakukan hari ini dalam perjalanan kepenulisan Anda?';

  @override
  String get coAuthors => 'Rekan Penulis';

  @override
  String get addCoAuthor => 'Tambahkan';

  @override
  String get noCoAuthorsYet => 'Belum ada rekan penulis.';

  @override
  String get searchUserHint => 'Cari dengan nama pengguna...';

  @override
  String get coAuthorInviteTitle => 'Undangan Rekan Penulis';

  @override
  String coAuthorInviteBody(String senderName, String storyTitle) {
    return '$senderName menambahkan Anda sebagai rekan penulis cerita \'$senderName\'!';
  }

  @override
  String get unnamedStory => 'Cerita Tanpa Nama';

  @override
  String get anonymousWriter => 'Seorang penulis';

  @override
  String currentlyEditing(String name) {
    return 'Sedang mengedit: $name';
  }

  @override
  String get unnamedCoAuthor => 'Rekan Penulis';

  @override
  String get codexOriginalsFreeChaptersInfo =>
      'Kami menyarankan untuk menyisakan setidaknya 3 bab gratis untuk Codex Originals. Jika pembaca menyukai bab pertama, mereka pasti ingin membeli cerita selanjutnya.';

  @override
  String get swipeUpForNextCody =>
      'Geser ke atas untuk melihat Cody berikutnya';

  @override
  String get featuresSection => 'FITUR';

  @override
  String get codexWrapped => 'Kodeks Dibungkus';

  @override
  String get codexWrappedDesc => 'Ringkasan bacaan tahunan Anda';

  @override
  String get readingChallenges => 'Tantangan Membaca';

  @override
  String get readingChallengesDesc => 'Tetapkan tujuan membaca Anda';

  @override
  String get writingStreak => 'Garis Tulisan';

  @override
  String get writingStreakDesc => 'Lacak kebiasaan menulis harian Anda';

  @override
  String get bookClubs => 'Klub Buku';

  @override
  String get bookClubsDesc => 'Baca dan diskusikan bersama';

  @override
  String get writingMarathon => 'Menulis Maraton';

  @override
  String get writingMarathonDesc => 'Acara bergaya NaNoWriMo';

  @override
  String get wrappedLoading => 'Meringkas tahun Anda...';

  @override
  String get wrappedNoData => 'Datanya belum cukup';

  @override
  String get wrappedNoDataDesc =>
      'Teruslah membaca dan menulis untuk membuka kunci Codex Wrapped Anda!';

  @override
  String get wrappedSwipe => 'Gesek';

  @override
  String wrappedYourYear(int year) {
    return '$year Adalah Tahun Anda!';
  }

  @override
  String get wrappedStoriesRead => 'cerita yang dibaca';

  @override
  String get wrappedTopGenre => 'Genre Teratas';

  @override
  String get wrappedTopGenreDesc => 'Genre yang mencuri hatimu';

  @override
  String get wrappedReadingTime => 'Total Waktu Membaca';

  @override
  String get wrappedReadingTimeDesc =>
      'berjam-jam dihabiskan untuk menyelami cerita';

  @override
  String get wrappedWordsRead => 'Kata Maraton';

  @override
  String get wrappedWordsReadDesc => 'kata-kata yang dibaca';

  @override
  String get wrappedWriterSoul => 'Jiwa Penulis';

  @override
  String get wrappedWriterSoulDesc => 'kata-kata tertulis';

  @override
  String wrappedPercentile(int percentile) {
    return 'Anda berada di $percentile% teratas!';
  }

  @override
  String get wrappedPercentileDesc => 'Di antara pembaca Codex';

  @override
  String get wrappedLongestStreak => 'Garis Terpanjang';

  @override
  String get wrappedLongestStreakDesc =>
      'hari penulisan berturut-turut — luar biasa!';

  @override
  String get quizTitle => 'Karakter manakah Anda?';

  @override
  String get quizDesc => 'Ikuti kuis kepribadian!';

  @override
  String get quizYouAre => 'kamu adalah...';

  @override
  String quizShareText(String name) {
    return 'Saya mendapat $name! Kamu termasuk karakter yang mana? #Kodeks';
  }

  @override
  String get quizChatBtn => 'Obrolan';

  @override
  String get quoteStudioTitle => 'Kartu Kutipan';

  @override
  String get quoteStudioShareBtn => 'Bagikan';

  @override
  String get quoteCardTitle => 'Kartu Kutipan';

  @override
  String get quoteShare => 'Bagikan';

  @override
  String get challengesTitle => 'Tantangan Membaca';

  @override
  String get challengesEmpty => 'Belum ada tujuan yang ditetapkan';

  @override
  String get challengesEmptyDesc =>
      'Tetapkan tujuan membaca untuk meningkatkan motivasi Anda!';

  @override
  String get challengesAddGoal => 'Tambahkan Sasaran';

  @override
  String get challengesPickGoal => 'Pilih Tujuan';

  @override
  String get challengesSetTarget => 'Tetapkan Target Anda';

  @override
  String challengesGoalSet(int target) {
    return 'Kumpulan sasaran: $target!';
  }

  @override
  String challengeYearlyBooks(int year) {
    return '$year Tujuan Membaca';
  }

  @override
  String get challengeGenreExplorer => 'Penjelajah Genre';

  @override
  String get challengeNewAuthors => 'Penemuan Penulis Baru';

  @override
  String get challengeReadingMarathon => 'Membaca Maraton';

  @override
  String get challengeChapterHunter => 'Bab Pemburu';

  @override
  String get streakTitle => 'Garis Tulisan';

  @override
  String get streakDaysInRow => 'hari berturut-turut';

  @override
  String streakLongest(int days) {
    return 'Terlama: $days hari';
  }

  @override
  String get streakCalendar => 'Menulis Kalender';

  @override
  String get streakDailyGoal => 'Tujuan Harian';

  @override
  String get streakRecordStreak => 'Rekor Beruntun';

  @override
  String get streakFreezing => 'Garisnya sangat dingin!';

  @override
  String get streakFreezingDesc =>
      'Anda belum menulis hari ini. Selamatkan pukulan Anda untuk 10 koin!';

  @override
  String get streakRescue => 'Penyelamatan';

  @override
  String get streakRescued => 'Pukulan beruntun diselamatkan! 🔥';

  @override
  String get streakNotEnoughCoins => 'Koin tidak cukup';

  @override
  String get streakLessLabel => 'Kurang';

  @override
  String get streakMoreLabel => 'Lebih lanjut';

  @override
  String get streakWords => 'Kata-kata';

  @override
  String get bookClubTitle => 'Klub Buku';

  @override
  String get bookClubDiscover => 'Temukan';

  @override
  String get bookClubMine => 'Klub Saya';

  @override
  String get bookClubCreate => 'Buat Klub';

  @override
  String get bookClubJoin => 'Bergabunglah';

  @override
  String get bookClubJoined => 'Bergabung dengan klub! 🎉';

  @override
  String get bookClubCreated => 'Klub dibuat! 🎉';

  @override
  String get bookClubNoClubs => 'Belum ada klub. Buat yang pertama!';

  @override
  String get bookClubNoJoined => 'Anda belum bergabung dengan klub mana pun';

  @override
  String get bookClubName => 'Nama Klub';

  @override
  String get bookClubDescription => 'Deskripsi';

  @override
  String get bookClubStoryId => 'ID Cerita (opsional)';

  @override
  String bookClubMembers(int count) {
    return '$count anggota';
  }

  @override
  String get liveReadingTitle => 'Membaca Langsung';

  @override
  String get liveLabel => 'LANGSUNG';

  @override
  String get liveListeners => 'pendengar';

  @override
  String get liveYouAreReading => 'Anda sedang membaca';

  @override
  String get liveYouAreListening => 'Mendengarkan';

  @override
  String get liveReading => 'Anda sedang membaca';

  @override
  String get liveListening => 'Mendengarkan';

  @override
  String get liveWriteMsg => 'Tulis pesan...';

  @override
  String get liveChatHint => 'Ketik pesan...';

  @override
  String get liveSessionEnded => 'Sesi berakhir';

  @override
  String get betaReaderTitle => 'Pilih Pembaca Beta';

  @override
  String get betaReaderInfo =>
      'Pembaca terpilih dapat membaca dan mengomentari bab tersebut sebelum diterbitkan. Anda dapat memilih hingga 5 orang.';

  @override
  String betaReaderSend(int count) {
    return 'Kirim ($count)';
  }

  @override
  String betaReaderSent(int count) {
    return 'Dikirim ke $count pembaca beta! 📬';
  }

  @override
  String get betaReaderNoFollowers => 'Tidak ada pengikut yang ditemukan';

  @override
  String get betaInviteTitle => '📝 Undangan Bacaan Beta';

  @override
  String betaInviteBody(String storyTitle, String chapterTitle) {
    return 'Anda diundang untuk membaca \"$storyTitle\" — $storyTitle sebelum diterbitkan!';
  }

  @override
  String get marathonTitle => 'Menulis Maraton';

  @override
  String get marathonStyle => 'Gaya NaNoWriMo';

  @override
  String get marathonActiveEvents => 'Acara Aktif';

  @override
  String get marathonLeaderboard => '🏆 Papan Peringkat';

  @override
  String get marathonNoEvents => 'Tidak ada acara aktif saat ini';

  @override
  String get marathonComingSoon => 'Maraton besar dimulai pada bulan November!';

  @override
  String get marathonJoin => 'Bergabunglah';

  @override
  String marathonTargetWords(int target) {
    return 'Target: $target kata';
  }

  @override
  String get marathonJoined => 'Anda bergabung dengan maraton! ✍️';

  @override
  String get marathonWords => 'kata-kata';

  @override
  String marathonTarget(int count) {
    return 'Target: $count kata';
  }

  @override
  String marathonWordCount(int count) {
    return '$count kata-kata';
  }

  @override
  String get giftChapterTitle => '🎁 Hadiah Episode!';

  @override
  String get giftChapterPrice => 'Untuk 5 koin';

  @override
  String get giftSearchUser => 'Telusuri pengguna...';

  @override
  String get giftSendBtn => 'Kirim 🎁';

  @override
  String get giftNotEnoughCoins => 'Koin tidak cukup';

  @override
  String get giftAlreadyOwned => 'Pengguna ini sudah memiliki bab ini';

  @override
  String get giftNotifTitle => '🎁 Hadiah Bab!';

  @override
  String giftNotifBody(String sender, String chapter) {
    return '$sender memberi Anda bab \"$sender\"!';
  }

  @override
  String get audioComments => 'Komentar Audio';

  @override
  String get audioCommentsRecord => 'Rekam';

  @override
  String get audioCommentsStop => 'Berhenti';

  @override
  String get audioCommentsEmpty =>
      'Belum ada komentar audio. Jadilah yang pertama! 🎙️';

  @override
  String get audioCommentAdded => 'Komentar audio ditambahkan!';

  @override
  String get spoilerLabel => '⚠️ Spoiler — Ketuk untuk mengungkapnya';

  @override
  String purchaseBuyAll(int price) {
    return 'Beli Semua (koin $price)';
  }

  @override
  String get purchaseBuyAllDesc => 'Buka kunci semua bab sekaligus';

  @override
  String get purchaseBuyAllTitle => 'Beli Semua Bab';

  @override
  String purchaseBuyAllConfirm(int price) {
    return 'Buka kunci semua bab untuk koin $price? (diskon 20%!)';
  }

  @override
  String get purchaseBuyBtn => 'MEMBELI';

  @override
  String get purchaseSuccess => 'Semua bab tidak terkunci! 🎉';

  @override
  String get pdfExportTitle => 'Unduh sebagai PDF';

  @override
  String get pdfExportDesc => 'Baca ceritanya secara offline';

  @override
  String get pdfGenerating => 'Menghasilkan PDF...';

  @override
  String get pdfGenerateError => 'Tidak dapat menghasilkan PDF';

  @override
  String get voiceMappingTitle => 'Pemetaan Suara';

  @override
  String get voiceMappingSave => 'Simpan';

  @override
  String get voiceMappingInfo =>
      'Pilih suara yang berbeda untuk setiap karakter. Pada pembacaan TTS, dialog akan dibacakan dengan suara yang dipetakan.';

  @override
  String get voiceMappingSaved => 'Pemetaan suara disimpan! 🎙️';

  @override
  String get voiceMappingNarrator => 'Narator';

  @override
  String get fanficLabel => 'Fiksi Penggemar';

  @override
  String get fanficOriginalStory => 'Cerita Asli';

  @override
  String get fanficBadge => 'FIKSI PENGGEMAR';

  @override
  String get fanficCreateLabel => 'Apakah ini fiksi penggemar?';

  @override
  String get fanficSelectOriginal => 'Pilih cerita aslinya';

  @override
  String get storyViews => 'Tampilan';

  @override
  String get storyLikes => 'Suka';

  @override
  String get storyStatus => 'Status';

  @override
  String get storyCompleted => 'Selesai';

  @override
  String get storyOngoing => 'Sedang berlangsung';

  @override
  String get storyCopyright => 'Hak Cipta';

  @override
  String get storyAllRightsReserved => 'Semua Hak Dilindungi Undang-undang';

  @override
  String get storyTargetAudience => 'Target Pemirsa';

  @override
  String get storyGeneral => 'Umum';

  @override
  String storyChapter(int num) {
    return 'Bab $num';
  }

  @override
  String get settingsLibrary => 'Perpustakaan';

  @override
  String get editorPicksManagement => 'Manajemen Pilihan Editor';

  @override
  String get editorPicksAddList => 'Tambahkan Daftar';

  @override
  String get editorPicksCreateNew => 'Buat Baru';

  @override
  String get editorPicksShowOnHome => 'Tampilkan di Beranda';

  @override
  String get editorPicksShowOnHomeSubtitle =>
      'Jika fitur ini dinonaktifkan, pilihan tidak akan muncul di halaman beranda.';

  @override
  String get editorPicksNoneYet => 'Belum ada pilihan editor';

  @override
  String get editorPicksGetStarted =>
      'Memulai dengan \"Tambahkan Daftar\" atau \"Buat Baru\"';

  @override
  String get editorPicksUntitled => 'Tanpa judul';

  @override
  String get editorPicksUnknown => 'Tidak diketahui';

  @override
  String editorPicksStoryCount(int count) {
    return '$count cerita';
  }

  @override
  String get editorPicksDeactivate => 'Nonaktifkan';

  @override
  String get editorPicksActivate => 'Aktifkan';

  @override
  String get editorPicksChangePriority => 'Ubah Prioritas';

  @override
  String get editorPicksEdit => 'Sunting';

  @override
  String get editorPicksDeleteLabel => 'Hapus';

  @override
  String get editorPicksPriorityHint => 'Prioritas (lebih tinggi = teratas)';

  @override
  String get editorPicksCancel => 'BATAL';

  @override
  String get editorPicksSave => 'SIMPAN';

  @override
  String get editorPicksDeleteTitle => 'Hapus Pilih';

  @override
  String editorPicksDeleteConfirm(String title) {
    return '\"$title\" akan dihapus. Apa kamu yakin?';
  }

  @override
  String get editorPicksDeleteButton => 'HAPUS';

  @override
  String get editorPicksImportPublicLists => 'Impor Daftar Publik';

  @override
  String get editorPicksNoPublicLists =>
      'Tidak ada daftar bacaan umum yang ditemukan';

  @override
  String get editorPicksUnnamed => 'Tanpa nama';

  @override
  String editorPicksCreatorSubtitle(String creator, int count) {
    return '$creator • $creator cerita';
  }

  @override
  String editorPicksAddedSuccess(String title) {
    return '\"$title\" ditambahkan ke pilihan editor!';
  }

  @override
  String get editorPicksDefaultCurator => 'Editor Kodeks';

  @override
  String get editorPicksNewPickTitle => 'Pilihan Editor Baru';

  @override
  String get editorPicksTitleLabel => 'Judul';

  @override
  String get editorPicksTitleHint => 'Untuk Hari Hujan...';

  @override
  String get editorPicksCuratorLabel => 'Nama Penyunting';

  @override
  String get editorPicksCoverUrlLabel => 'URL sampul (opsional)';

  @override
  String get editorPicksTagsLabel => 'Tag (dipisahkan koma)';

  @override
  String get editorPicksTagsHint => 'romantis, petualangan';

  @override
  String get editorPicksCreateButton => 'BUAT';

  @override
  String get editorPicksCreatedSuccess => 'Pilihan baru telah dibuat!';

  @override
  String get editorPicksEditTitle => 'Sunting Pilih';

  @override
  String get editorPicksCoverUrlShort => 'URL sampul';

  @override
  String get editorPicksTagsShortLabel => 'Tag (koma)';

  @override
  String get editorPicksUpdateButton => 'PEMBARUAN';

  @override
  String get editorPicksSectionTitle => 'Pilihan Editor';

  @override
  String get storyDnaTitle => 'DNA Cerita Anda';

  @override
  String get storyDnaSubtitle => 'Kebiasaan membaca Anda';

  @override
  String get writerStories => 'Cerita';

  @override
  String get writerReads => 'Membaca';

  @override
  String get writerFollowers => 'Pengikut';

  @override
  String get searchInStories => 'Telusuri di cerita...';

  @override
  String get collaboratorsTab => 'Kolaborator';

  @override
  String get quickActions => 'Tindakan Cepat';

  @override
  String get previewAction => 'Pratinjau';

  @override
  String get finishAction => 'Selesai';

  @override
  String get continueAction => 'Lanjutkan';

  @override
  String get mapTab => 'Peta';

  @override
  String get relationsTab => 'Hubungan';

  @override
  String get detailedAnalysis => 'Analisis Terperinci';

  @override
  String get analyticsSubtitle => 'Temukan performa cerita dan penonton Anda.';

  @override
  String get editMetadata => 'Sunting Metadata';

  @override
  String get markAsCompleted => 'Tandai sebagai Selesai';

  @override
  String get markAsOngoing => 'Tandai sebagai sedang berlangsung';

  @override
  String get dangerZone => 'Zona Bahaya';

  @override
  String get deleteStoryPermanently => 'Hapus Cerita Secara Permanen';

  @override
  String get globalRanking => 'PERINGKAT GLOBAL';

  @override
  String get newAudioChapterTitle => 'Bab Audio Baru';

  @override
  String get untitledStory => 'Tanpa Judul';

  @override
  String get anAuthor => 'Seorang Penulis';

  @override
  String get tapToContinue => 'Ketuk untuk melanjutkan';

  @override
  String get deleteDraft => 'Hapus Draf';

  @override
  String get deleteDraftConfirm =>
      'Apakah Anda yakin ingin menghapus draf ini secara permanen?';

  @override
  String get deleteAction => 'Hapus';

  @override
  String get analysisTab => 'Analisis';

  @override
  String get notEnoughChaptersForAnalysis =>
      'Tidak cukup bab untuk dianalisis.';

  @override
  String get engagementScore => 'Skor Keterlibatan';

  @override
  String get readingConsistency => 'Konsistensi Membaca';

  @override
  String get chapterTransitionRate => 'Tingkat Transisi Bab (%)';

  @override
  String chapterPrefixShort(int number) {
    return 'Ch$number';
  }

  @override
  String get manageSubscription => 'Kelola Langganan';

  @override
  String get mySubscribers => 'Pelanggan saya';

  @override
  String get mySubscribersDesc => 'Lihat pelanggan Anda';

  @override
  String get appearance => 'Penampilan';

  @override
  String get mySubscriptionsTitle => 'Langganan Saya';

  @override
  String get webVersionBeta => 'VERSI WEB (BETA)';

  @override
  String get webServer => 'Server Web';

  @override
  String webServerRunning(String url) {
    return 'Berjalan: $url';
  }

  @override
  String get webServerDesc => 'Tulis cerita Anda dari browser desktop Anda';

  @override
  String get addressCopied => 'Alamat disalin ke clipboard!';

  @override
  String get webVersionTitle => 'Versi Web Kodeks';

  @override
  String get betaLabel => 'BETA';

  @override
  String get webVersionDesc =>
      'Versi web Codex saat ini dalam versi beta dan sedang dalam pengembangan aktif. Fitur ini tersedia secara eksklusif bagi penulis yang menggunakan aplikasi.';

  @override
  String get whyWebVersion => 'Mengapa Versi Web?';

  @override
  String get webFeature1 =>
      'Menulis dengan nyaman di layar besar — gunakan layar lebar desktop dan keyboard lengkap untuk menulis cerita Anda dengan lebih efisien.';

  @override
  String get webFeature2 =>
      'Sinkronisasi instan — semua yang Anda tulis di ponsel atau web langsung muncul di platform lain.';

  @override
  String get webFeature3 =>
      'Pengalaman menulis profesional — tingkatkan pengalaman menulis Anda ke level berikutnya dengan editor yang lebih luas, toolbar canggih, dan antarmuka yang disesuaikan dengan desktop.';

  @override
  String get connectionInfo => 'Info Koneksi';

  @override
  String get connectionDesc =>
      'Buka alamat di atas di browser komputer Anda. Ponsel dan komputer Anda harus berada di jaringan Wi-Fi yang sama.';

  @override
  String get betaWarning =>
      'Beberapa fitur mungkin terbatas selama versi beta, atau kesalahan tak terduga mungkin terjadi. Ini mendukung 13 bahasa berbeda tetapi mungkin ada terjemahan yang hilang. Masukan Anda sangat berharga bagi kami.';

  @override
  String get okButton => 'Oke';

  @override
  String get themeTitle => 'Tema';

  @override
  String get themeLight => 'Ringan';

  @override
  String get themeDark => 'Gelap';

  @override
  String get themeSystem => 'Sistem';

  @override
  String get chooseTheme => 'Pilih tema';

  @override
  String get followDeviceSetting => 'Ikuti pengaturan perangkat';

  @override
  String get brightTheme => 'Tema cerah';

  @override
  String get darkThemeDesc => 'Tema gelap';

  @override
  String get wrappedTotalReadTime => 'Total Waktu Baca';

  @override
  String get wrappedReadHoursDesc => 'berjam-jam menyelami cerita';

  @override
  String get wrappedWordMarathon => 'Kata Maraton';

  @override
  String get wrappedAuthorSoul => 'Penulis Jiwa';

  @override
  String get wrappedWordsWrittenDesc => 'kata-kata tertulis';

  @override
  String wrappedTopPercentile(int percentile) {
    return '$percentile% teratas';
  }

  @override
  String get wrappedAmongReaders => 'Di antara pembaca Codex';

  @override
  String wrappedStreakDays(int days) {
    return '$days hari';
  }

  @override
  String get wrappedStreakDesc => 'menulis secara berurutan — luar biasa!';

  @override
  String get wrappedKeepExploring => 'Teruslah menjelajah!';

  @override
  String get challengeYearlyBooksDesc =>
      'Berapa banyak cerita yang akan Anda baca tahun ini?';

  @override
  String get challengeMonthlyGenres => 'Penjelajah Genre';

  @override
  String get challengeMonthlyGenresDesc =>
      'Baca cerita dalam genre berbeda bulan ini';

  @override
  String get challengeNewAuthorsDesc => 'Temukan penulis baru tahun ini';

  @override
  String get challengeReadingHours => 'Membaca Maraton';

  @override
  String get challengeReadingHoursDesc =>
      'Berapa jam Anda akan membaca tahun ini?';

  @override
  String get challengeChaptersRead => 'Bab Pemburu';

  @override
  String get challengeChaptersReadDesc =>
      'Berapa bab yang akan Anda selesaikan tahun ini?';

  @override
  String get challengeTypeTitle1 => 'Sasaran Bacaan Tahunan';

  @override
  String get challengeTypeTitle2 => 'Penjelajah Genre';

  @override
  String get challengeTypeTitle3 => 'Penemuan Penulis Baru';

  @override
  String get challengeTypeTitle4 => 'Membaca Maraton';

  @override
  String get challengeTypeTitle5 => 'Bab Pemburu';

  @override
  String get challengeTypeDesc1 => 'membaca cerita';

  @override
  String get challengeTypeDesc2 => 'temukan genre yang berbeda';

  @override
  String get challengeTypeDesc3 => 'menemukan penulis baru';

  @override
  String get challengeTypeDesc4 => 'membaca jam';

  @override
  String get challengeTypeDesc5 => 'menyelesaikan bab';

  @override
  String get bookClubNotStarted => 'Belum dimulai';

  @override
  String get bookClubDefaultName => 'Klub Buku';

  @override
  String get bookClubWeek1 => 'Minggu 1';

  @override
  String get challengeDefault => 'tantangan';

  @override
  String get challengeDefaultDesc => '';

  @override
  String get typing => 'Mengetik...';

  @override
  String get startChatConversation =>
      'Kirim pesan pertama untuk memulai percakapan.';

  @override
  String get chatBubblePost => 'Posting';

  @override
  String get chatBubblePostNotFound => 'Postingan tidak ditemukan';

  @override
  String get chatBubbleAnonymous => 'Anonim';

  @override
  String get chatBubbleStory => 'Cerita';

  @override
  String get chatBubbleRead => 'Baca';

  @override
  String get errorLoadingContent => 'Terjadi kesalahan saat memuat konten.';

  @override
  String get newLikeTitle => 'Suka Baru!';

  @override
  String chapterWithNumber(int number) {
    return 'Bab $number';
  }

  @override
  String get nextChapter => 'BAB BERIKUTNYA';

  @override
  String get prevChapter => 'BAB SEBELUMNYA';

  @override
  String get shareSelectedText => 'Bagikan teks yang dipilih';

  @override
  String get selectTextFirst => 'Pilih teks terlebih dahulu';

  @override
  String get shareAsDiscussionDescription =>
      'Bagikan sebagai postingan dalam diskusi';

  @override
  String get shareStoryToFriendDescription => 'Kirim cerita sebagai pesan';

  @override
  String get selectTextToShare => 'Pilih teks untuk dibagikan';

  @override
  String get autoArrange => 'Atur Otomatis';

  @override
  String get factionPowerInfluence => 'Nilai Kekuatan & Pengaruh';

  @override
  String get factionPower => 'Kekuatan';

  @override
  String get factionInfluence => 'Pengaruh';

  @override
  String get factionLeader => 'Pemimpin Fraksi';

  @override
  String get factionLeaderRole => 'Pemimpin';

  @override
  String get factionNoLeaderSelected => 'Tidak Ada Pemimpin yang Dipilih';

  @override
  String get factionNoLeader => 'Tidak Ada Pemimpin';

  @override
  String get factionNoMembers => 'Belum ada anggota di faksi ini.';

  @override
  String factionPowerPercent(String value) {
    return 'Kekuatan Fraksi: $value%';
  }

  @override
  String factionInfluencePercent(String value) {
    return 'Pengaruh: $value%';
  }

  @override
  String factionLeaderName(String name) {
    return 'Pemimpin: $name';
  }

  @override
  String get factionPowerLabel => 'Kekuatan';

  @override
  String get factionInfluenceLabel => 'Pengaruh';

  @override
  String get timelineDateLabel => 'Tanggal / Waktu';

  @override
  String get mapLoadError => 'Peta tidak dapat dimuat (CORS / Jaringan)';

  @override
  String get mapCartographyPanel => 'PANEL KARTOGRAFI';

  @override
  String get mapAllLocations => 'Semua Lokasi';

  @override
  String get mapNoLocationsFound => 'Tidak ada lokasi yang ditemukan.';

  @override
  String get mapPinLocationType => 'Jenis Lokasi';

  @override
  String get mapPinDefault => 'Poin Standar';

  @override
  String get mapPinCastle => 'Kastil / Benteng';

  @override
  String get mapPinCity => 'Kota/Pemukiman';

  @override
  String get mapPinForest => 'Hutan/Wilayah';

  @override
  String get mapPinDungeon => 'Penjara Bawah Tanah / Gudang Bawah Tanah';

  @override
  String get mapPinTemple => 'Kuil/Area Suci';

  @override
  String get relationTreeView => 'Pohon Keluarga';

  @override
  String get relationNetworkView => 'Jaringan Relasi';

  @override
  String generationLevel(int level) {
    return 'Generasi $level';
  }

  @override
  String get spouse => 'Pasangan';

  @override
  String get siblings => 'Saudara kandung';

  @override
  String get descendants => 'Keturunan';

  @override
  String get ancestors => 'Leluhur';

  @override
  String get familyTreeTab => 'Pohon Keluarga';

  @override
  String get moreFamilyTrees => 'Lebih lanjut';

  @override
  String get createFamilyTree => 'Buat Pohon Keluarga';

  @override
  String get familyTreeName => 'Nama Keluarga';

  @override
  String get familyTreeNameHint => 'misalnya Keluarga Crawley';

  @override
  String get addFamilyMember => 'Tambahkan Anggota';

  @override
  String get editFamilyMember => 'Sunting Anggota';

  @override
  String get memberName => 'Nama';

  @override
  String get memberNameHint => 'Masukkan nama orang';

  @override
  String get relatedTo => 'Terkait dengan';

  @override
  String get relationLabelTitle => 'Hubungan';

  @override
  String get relationLabelHint => 'misalnya Putra, Putri, Pasangan, Cucu...';

  @override
  String get familyFounder => 'Pendiri Keluarga';

  @override
  String get noFamilyTreesYet => 'Belum ada silsilah keluarga yang dibuat.';

  @override
  String get noMembersYet =>
      'Belum ada anggota di pohon ini.\nMulailah dengan menambahkan pendiri.';

  @override
  String get deleteFamilyTree => 'Hapus Pohon Keluarga';

  @override
  String get deleteMember => 'Hapus Anggota';

  @override
  String get familyTreeDeleteConfirm =>
      'Apakah Anda yakin ingin menghapus silsilah keluarga ini dan semua anggotanya?';

  @override
  String get memberDeleteConfirm =>
      'Apakah Anda yakin ingin menghapus anggota ini?';

  @override
  String get familyTreeCreated => 'Pohon keluarga dibuat.';

  @override
  String get selectNone => 'Tidak Ada (Leluhur Akar)';

  @override
  String get founderLabel => 'Pendiri';

  @override
  String get swipeUpDiscover => 'Geser ke atas untuk menemukan';

  @override
  String get postSaved => 'Postingan disimpan!';

  @override
  String get postUnsaved => 'Postingan dihapus dari simpanan.';

  @override
  String dailySwipesRemaining(int count) {
    return 'Gesek Harian ke Kiri: $count';
  }

  @override
  String get matchEveryone => 'Semuanya';

  @override
  String sharedInterestWithEmoji(String genre, String emoji) {
    return 'Minat Bersama: $genre $genre';
  }

  @override
  String get sharedFictionTaste => 'Rasa Fiksi Bersama ✍️';

  @override
  String get authorCompatibility => 'Kompatibilitas Penulis ✨';

  @override
  String get itsAMatch => 'INI PERTANDINGAN! 🎉';

  @override
  String get icebreakerPrompt =>
      'Pemecah Kebekuan: Tanyakan kepada mereka:\n“Apa yang paling menginspirasimu saat menulis?” ✍️';

  @override
  String get addBook => 'Tambahkan Buku';

  @override
  String get matchProfilePreviewReason => 'Pratinjau Profil ✨';

  @override
  String get profileDefaultName => 'Nama';

  @override
  String get genrePsychology => 'Psikologi';

  @override
  String get genrePersonalGrowth => 'Pertumbuhan Pribadi';

  @override
  String get focusModeTitle => 'Mode Fokus (Pomodoro)';

  @override
  String get focusModeTooltip => 'Mode Fokus (Pomodoro)';

  @override
  String get focusModeDescription =>
      'Atur waktu membaca Anda dan tetap fokus. Anda akan mendapatkan 25 XP ketika waktunya habis!';

  @override
  String get focusModeComplete =>
      'Anda telah berhasil menyelesaikan Mode Fokus! Anda mendapatkan 25 XP.';

  @override
  String get focusModeCongrats => 'Selamat!';

  @override
  String get focusModeClose => 'Tutup';

  @override
  String get focusModePause => 'Jeda';

  @override
  String get focusModeResume => 'Lanjutkan';

  @override
  String get focusModeStop => 'Berhenti';

  @override
  String get focusModeTestLabel => '10 Detik (Mode Uji)';

  @override
  String focusModeMinutes(int minutes) {
    return '$minutes Menit';
  }

  @override
  String get messagesTab => 'Pesan';

  @override
  String get newDiscussion => 'DISKUSI BARU';

  @override
  String get filters => 'FILTER';

  @override
  String get allPosts => 'Semua Postingan';

  @override
  String get popularTopics => 'Topik Populer';

  @override
  String get myPosts => 'Postingan saya';

  @override
  String get communityFeed => 'Umpan Komunitas';

  @override
  String get searchDiscussionsHint => 'Cari diskusi...';

  @override
  String get popupAnnouncements => 'Pengumuman Munculan';

  @override
  String get popupAnnouncementsDesc =>
      'Kelola popup pengumuman khusus yang ditampilkan kepada pengguna saat peluncuran aplikasi dan web.';

  @override
  String get newPopupAnnouncement => 'Pengumuman Popup Baru';

  @override
  String get editPopupAnnouncement => 'Sunting Pengumuman';

  @override
  String get popupTitle => 'Judul Pengumuman';

  @override
  String get popupMessage => 'Pesan Pengumuman';

  @override
  String get popupImageUrl => 'URL Gambar Spanduk (Opsional)';

  @override
  String get popupButtonText => 'Teks Tombol';

  @override
  String get popupActionUrl => 'Tautan Tindakan (URL - Opsional)';

  @override
  String get popupActiveDays => 'Durasi Tampilan';

  @override
  String get popupPlatform => 'Platform Sasaran';

  @override
  String get popupAllPlatforms => 'Semua Platform';

  @override
  String get popupOnlyMobile => 'Hanya Ponsel';

  @override
  String get popupOnlyWeb => 'Hanya Web';

  @override
  String get popupPublishNow => 'Publikasikan Sekarang';

  @override
  String get popupAutoTranslateAll => 'Terjemahkan ke Semua Bahasa';

  @override
  String get popupAutoTranslateSuccess =>
      '✨ Berhasil diterjemahkan secara otomatis ke dalam 13 bahasa! Periksa tab untuk meninjau.';

  @override
  String get popupPreview => 'Pratinjau';

  @override
  String get popupPreviewMode => 'Mode Pratinjau (Tes Admin)';

  @override
  String get popupStatistics => 'Statistik';

  @override
  String get popupViews => 'Tampilan';

  @override
  String get popupClicks => 'Klik';

  @override
  String get popupCtr => 'Rasio Klik-Tayang (RKT)';

  @override
  String get popupRemainingDays => 'Durasi yang Tersisa';

  @override
  String get popupUnlimited => 'Tidak terbatas / Tidak terbatas';

  @override
  String get popupResetStats => 'Atur Ulang Statistik';

  @override
  String get popupDeleteConfirm =>
      'Apakah Anda yakin ingin menghapus pengumuman ini?';

  @override
  String get popupResetStatsConfirm =>
      'Apakah Anda yakin ingin menyetel ulang penghitung statistik?';

  @override
  String get popupNoAnnouncements =>
      'Belum ada pengumuman popup yang ditambahkan.';

  @override
  String get popupInspectNow => 'Periksa Sekarang';

  @override
  String get subscriptionMobileOnlyNotice =>
      'Untuk berlangganan penulis dan mengakses konten premium, silakan gunakan aplikasi seluler Codex.';

  @override
  String get subscriptionRequiredNotice =>
      'Permohonan berlangganan tidak disetujui atau aktif.';

  @override
  String get directMessages => 'Pesan Langsung';

  @override
  String get selectChatToStart =>
      'Pilih percakapan dari daftar untuk mulai mengobrol.';

  @override
  String get searchChats => 'Cari obrolan atau pengguna...';

  @override
  String get typeYourMessage => 'Ketik pesan...';

  @override
  String get onlineNow => 'Daring';

  @override
  String get adminPortal => 'Portal Admin Kodeks';

  @override
  String get adminPortalSubtitle =>
      'Sistem lengkap, konten, dan pusat manajemen pengguna';

  @override
  String get creativeCommons => '';

  @override
  String get hikayeyiSil => 'Hapus Cerita';

  @override
  String get kullanicilarinCihazDilineGore =>
      'Ini mengirimkan pemberitahuan bunga emoji sesuai dengan bahasa perangkat pengguna.';

  @override
  String get profilBasariylaTamamlandi => 'Profil berhasil diselesaikan!';

  @override
  String get yetkisizErisim => '⛔ AKSES TIDAK SAH';

  @override
  String get yeniHikayeBaslat => 'Mulai Cerita Baru';

  @override
  String get profilinizinUstKismindaGorunecek =>
      'Gambar besar yang akan muncul di bagian atas profil Anda. Direkomendasikan: 1500x500 piksel';

  @override
  String get countKullaniciyaBildirimGonderildi =>
      '✅ Pemberitahuan dikirim untuk menghitung pengguna!';

  @override
  String get buHikayeYetiskinIcerik => 'Cerita ini mengandung konten dewasa.';

  @override
  String get gider => 'BEBAN';

  @override
  String get dugumKaydedildi => 'Node disimpan.';

  @override
  String get str1Bolum => '1 episode';

  @override
  String get yeniBolumYaz => 'Tulis Bab Baru';

  @override
  String get hikayeYayinlansinMi => 'Publikasikan Ceritanya?';

  @override
  String get kanalBulunamadi => 'Saluran tidak ditemukan.';

  @override
  String get str7Gun1Hafta => '7 Hari (1 Minggu)';

  @override
  String get hataNexterror => 'Kesalahan: berikutnya.kesalahan';

  @override
  String get paraKazanmaSatinAlma =>
      'Menghasilkan uang, pembelian, dan tanggung jawab';

  @override
  String get istatistiklerSifirlandi => 'Statistik telah diatur ulang.';

  @override
  String get henuzYorumYoknilkYorumu =>
      'Belum ada komentar.\\nJadilah yang pertama berkomentar!';

  @override
  String get ellerSerbestAkilliKaydirma => 'Pengguliran Cerdas Bebas Genggam';

  @override
  String get bolumBasligiYazin => 'Tulis Judul Bagian...';

  @override
  String get hikayeyiSil1 => 'HAPUS CERITA';

  @override
  String get bosBolumEkle => 'Tambahkan Bagian Kosong';

  @override
  String get kendiHikayenizeHediyeGonderemezsiniz =>
      'Anda tidak dapat mengirim hadiah ke cerita Anda sendiri!';

  @override
  String get ortalamaOkumaSuresi => 'WAKTU MEMBACA RATA-RATA';

  @override
  String get kapakFotografiGuncellendi => 'Foto sampul diperbarui!';

  @override
  String get buHikayeIcinHediye =>
      'Fitur pengiriman hadiah tidak aktif untuk cerita ini.';

  @override
  String get henuzTartismaBulunmuyor => 'Belum ada diskusi.';

  @override
  String get girisYapmalisiniz => 'Anda harus masuk.';

  @override
  String get sihirbazMaceraniziHazirladi =>
      'Penyihir telah mempersiapkan petualangan Anda!';

  @override
  String get magazaUrunIdSku => 'ID Produk Toko (SKU)';

  @override
  String get tumKullanicilaraBildirimGonder =>
      'KIRIM PEMBERITAHUAN KEPADA SEMUA PENGGUNA';

  @override
  String get bolumleriYonet => 'Kelola Bagian';

  @override
  String get girisYapmanizGerekiyor => 'Anda harus masuk';

  @override
  String get dugumEkledikcenyolHaritasiOtomatik =>
      'Saat Anda menambahkan node, peta jalan akan dibuat secara otomatis.';

  @override
  String get islemYapiliyor => 'Transaksi Sedang Berlangsung...';

  @override
  String get ulkeDagilimi => '🌍 DISTRIBUSI NEGARA';

  @override
  String get tarihformatdatedata => 'TANGGAL: _formatTanggal(data[';

  @override
  String get metinKopyalandi => 'Teks disalin';

  @override
  String get secenekI1Orn => 'Opsi i + 1 (Contoh: Pindah ke kiri)';

  @override
  String get profilFotografi => 'Foto Profil';

  @override
  String get sonGuncellenen => 'Terakhir Diperbarui';

  @override
  String get sesDosyasiBasariylaYuklendi =>
      'File audio telah berhasil diunggah.';

  @override
  String get buyut => 'memperbesar';

  @override
  String get hikayeBasariylaSilindi => 'Cerita telah berhasil dihapus.';

  @override
  String get henuzKullaniciDilVerisi => 'Belum ada data bahasa pengguna.';

  @override
  String get codexYoneticiKonsolu => 'Konsol Admin Codex';

  @override
  String get str30Gun1Ay => '30 Hari (1 Bulan)';

  @override
  String get sesEsleme => 'Pencocokan Suara';

  @override
  String get pleaseSelectAChannel => 'Silakan pilih gambar saluran';

  @override
  String get coinMiktari => 'JUMLAH KOIN';

  @override
  String get siralamayiGuncelle => 'Perbarui Peringkat';

  @override
  String get str2026CodexTumHaklari =>
      '© 2026 Kodeks. Semua hak dilindungi undang-undang.';

  @override
  String get oyunuzBasariylaKaydedildiHikayenin =>
      'Suara Anda telah berhasil didaftarkan! Nasib cerita sedang ditentukan.';

  @override
  String get gelir => 'PENGHASILAN';

  @override
  String get birMesajYazinGondermek =>
      'Ketik pesan... (Enter untuk mengirim, Shift+Enter untuk baris baru)';

  @override
  String get hesapGuvenligiVeKullanici =>
      'Kelola keamanan akun Anda dan preferensi pengguna.';

  @override
  String get profilFotografiGuncellendi => 'Foto profil diperbarui!';

  @override
  String get profiliGor => 'Lihat Profil';

  @override
  String get gelismisOzellikler => 'FITUR LANJUTAN';

  @override
  String get sekmeBulunamadi => 'Tab tidak ditemukan';

  @override
  String get appleGirisHatasiE => 'Kesalahan Masuk Apple: e';

  @override
  String get profiliGoruntule => 'Lihat Profil';

  @override
  String get detayIcinTikla => 'Klik untuk detailnya';

  @override
  String get yapayZekaOzellikleriniTum =>
      'Mengaktifkan/menonaktifkan fitur AI untuk semua pengguna.';

  @override
  String get str1BuradanBasla => '1. MULAI DI SINI';

  @override
  String get hesabinizdanCikisYapmakIstediginize =>
      'Apakah Anda yakin ingin keluar dari akun Anda?';

  @override
  String get ornekAlintiEkle => '🎲 Tambahkan Contoh Kutipan';

  @override
  String get str3Gun => '3 hari';

  @override
  String get hikayeDallanmaHaritasi => 'Peta Percabangan Cerita';

  @override
  String get enCokOkunan10 => '10 Cerita Paling Banyak Dibaca';

  @override
  String get yazarVeyaKullaniciAra => 'Cari penulis atau pengguna...';

  @override
  String get buyuMaceraOkulVe =>
      'Sihir, petualangan, sekolah, dan alam semesta yang imersif';

  @override
  String get ornCodex32Buyuk => 'Contoh: Pembaruan Besar Codex 3.2!';

  @override
  String get yeniBolumOlusturVe => 'Buat dan Pasang Partisi Baru';

  @override
  String get otomatikTaslakOlusturur => 'Secara otomatis membuat draf';

  @override
  String get yorumunuzuYazin => 'Tulis komentar Anda...';

  @override
  String get lutfenBirHikayeSecin => 'Silakan pilih sebuah cerita.';

  @override
  String get ucretliHikayeOlarakYayinlayin =>
      'Publikasikan sebagai cerita berbayar';

  @override
  String get degistir => 'Perubahan';

  @override
  String get languagesselectedlanguageDilindekiCountKullaniciya =>
      '✅ Pemberitahuan dikirim untuk menghitung pengguna dalam bahasa[Bahasa yang dipilih]!';

  @override
  String get oynatilacakDosyaBulunamadi =>
      'Tidak ada file yang ditemukan untuk diputar';

  @override
  String get yoneticiPaneliniAc => 'Buka Panel Admin';

  @override
  String get siralama => 'Pengaturan';

  @override
  String get henuzMesajinizYok => 'Anda belum mendapat pesan';

  @override
  String get str10801620Onerilir => '1080×1620 direkomendasikan';

  @override
  String get okumaHizi => 'Kecepatan Membaca';

  @override
  String get lutfenEnAzBir =>
      'Silakan isi judul dan teks pengumuman setidaknya dalam satu bahasa.';

  @override
  String get yonlendirmeLinkiUrlTum =>
      'Tautan Referensi (URL - Umum untuk Semua Bahasa)';

  @override
  String get str14Gun2Hafta => '14 Hari (2 Minggu)';

  @override
  String get str10Bolum => '10 episode';

  @override
  String get henuzCinsiyetVerisiBulunmuyor => 'Belum ada data gender.';

  @override
  String get platformKurallariKullanimKosullari =>
      'Aturan platform, ketentuan penggunaan, dan kebijakan privasi.';

  @override
  String get hikayelerinizdeVeYorumlarinizdaGorunecek =>
      'Avatar melingkar yang akan muncul di cerita dan komentar Anda.';

  @override
  String get sehirDagilimi => '🏙️ DISTRIBUSI KOTA';

  @override
  String get tumKullanicilaraBildirimGonderir =>
      'Mengirim pemberitahuan ke semua pengguna.';

  @override
  String get tumHayaletVerileriSiler =>
      'Menghapus semua data hantu dan menyinkronkan penghitung ke data nyata.';

  @override
  String get altin => 'Emas';

  @override
  String get enCokBegenilen => 'Paling Disukai';

  @override
  String get magazaUrunId => 'ID PRODUK TOKO';

  @override
  String get enFazla2Secenek => 'Maksimum 2 opsi';

  @override
  String get kisaBirAltNot =>
      'Anda dapat menambahkan catatan kaki atau konteks singkat.';

  @override
  String get kapakResmiSec => 'Pilih Gambar Sampul';

  @override
  String get kullanicilaraGosterilecekDuyuruMetni =>
      'Teks pengumuman yang akan ditampilkan kepada pengguna...';

  @override
  String get buBolumuSilmekIstediginize =>
      'Apakah Anda yakin ingin menghapus bagian ini? Tindakan ini tidak dapat dibatalkan.';

  @override
  String get nasilYapilir => 'Bagaimana caranya?';

  @override
  String get dileOzelBildirim => 'PEMBERITAHUAN KHUSUS BAHASA';

  @override
  String get fotografYuklenemediE => 'Gagal memuat foto: e';

  @override
  String get yeniBolumOlusturulduVe =>
      'Bagian baru dibuat dan ditautkan: placeholderTitle';

  @override
  String get kanalaHenuzMesajGonderilmemis =>
      'Belum ada pesan yang dikirim ke saluran tersebut.';

  @override
  String get ozelBirArkaPlan =>
      'Unggah foto latar belakang khusus atau sesuaikan gradien warna.';

  @override
  String get yeniDuyuru => 'PENGUMUMAN BARU';

  @override
  String get str90Gun3Ay => '90 Hari (3 Bulan)';

  @override
  String get duyuruSilindi => 'Pengumuman tersebut telah dihapus.';

  @override
  String get hataSnapshoterror => 'Kesalahan: snapshot.error';

  @override
  String get yorumGonderilemedi => 'Komentar tidak dapat dikirim.';

  @override
  String get duyuruyuSil => 'Hapus Pengumuman';

  @override
  String get buHikayeyeIlkYorumu =>
      'Jadilah orang pertama yang mengomentari cerita ini!';

  @override
  String get ilkBolumuYaz => 'Tulis Bab Pertama';

  @override
  String get gelismisDuzenleyici => 'Penyunting Tingkat Lanjut';

  @override
  String get bildirimIcerigi => 'Konten Pemberitahuan';

  @override
  String get bolumBasligi => 'Judul Bagian...';

  @override
  String get buHikayeninTelifHaklari =>
      'Hak cipta cerita ini adalah milik saya.';

  @override
  String get coinMiktari1 => 'Jumlah Koin';

  @override
  String get sesEslemeleriKaydedildi => 'Pertandingan suara direkam!';

  @override
  String get str3YazarNotuAciklama => '3. Catatan/Deskripsi Penulis (Opsional)';

  @override
  String get kirpBaslangic => 'Pangkas Mulai';

  @override
  String get eserlerinizdenKazancEldeEdin =>
      'Hasilkan uang dari karya Anda, tingkatkan status penulis Anda, dan berpartisipasi dalam acara.';

  @override
  String get enCokOkunan => 'Paling Banyak Dibaca';

  @override
  String get cokDilliPopupDuyuru =>
      '✅ Pengumuman pop-up multibahasa berhasil dipublikasikan!';

  @override
  String get sesliOkumaTts => 'Membaca dengan Keras (TTS)';

  @override
  String get fiyatCurrencysym => 'HARGA (mata uangSym)';

  @override
  String get onizleTest => 'Pratinjau (Uji)';

  @override
  String get ceviriHatasiE => 'Kesalahan penerjemahan: e';

  @override
  String get hataE => 'Kesalahan: e';

  @override
  String get sesDosyasiSecilirkenHata => 'Kesalahan memilih file audio: e';

  @override
  String get konumAlinamadiE => 'Gagal mendapatkan lokasi: e';

  @override
  String get kayitSirasiVerileriniOnarir => 'Perbaikan menyimpan data urutan.';

  @override
  String get tumKullanicilaraBasariylaIletildi =>
      '✅ Berhasil dikirimkan ke semua pengguna.';

  @override
  String get anaSayfayaDon => 'Kembali ke Halaman Beranda';

  @override
  String get yeniSohbetBaslat => 'Mulai Obrolan Baru';

  @override
  String get satis => 'PENJUALAN';

  @override
  String get vazgec => 'Batalkan';

  @override
  String get okuyucularinDikkatiniCekecekVurucu =>
      'Tulislah kalimat atau kutipan yang menarik yang akan menarik perhatian pembaca.';

  @override
  String get reklamsizDeneyimOzelBolumler =>
      'Tingkatkan versi untuk pengalaman bebas iklan, episode eksklusif, dan banyak lagi.';

  @override
  String get koleksiyonAdi => 'Nama koleksi...';

  @override
  String get yeniYorum => 'Komentar Baru';

  @override
  String get hikayenizOkuyucularaGorunurHale =>
      'Cerita Anda akan terlihat oleh pembaca. Apakah Anda ingin melanjutkan?';

  @override
  String get kucult => 'mengurangi';

  @override
  String get sistemOnarildiResult => '✅ Sistem Diperbaiki: hasil[';

  @override
  String get topluSistemMesaji => 'Pesan Sistem Massal';

  @override
  String get str365Gun1Yil => '365 Hari (1 Tahun)';

  @override
  String get burasiHenuzBaglanmadi => 'Tempat Ini Belum Terhubung!';

  @override
  String get dileOzelTopluBildirim => 'Pemberitahuan Massal Khusus Bahasa';

  @override
  String get mesajIcerigi => 'Isi Pesan';

  @override
  String get ustaSeslendirmenlerdenDinleyebileceginizBolumler =>
      'Episode yang dapat Anda dengarkan dari pengisi suara master';

  @override
  String get ayarlarYakindaEklenecek => 'Pengaturan akan segera ditambahkan';

  @override
  String get simdiYukselt => 'TINGKATKAN SEKARANG';

  @override
  String get yorumBegenisi => 'Komentar Suka';

  @override
  String get oynatmaHatasiE => 'Kesalahan pemutaran: e';

  @override
  String get gorselAfisUrlIstege => 'URL Gambar / Spanduk (Opsional - Umum)';

  @override
  String get hemenBaslayalim => 'Ayo Mulai Sekarang!';

  @override
  String get gecersizGorselUrl => '⚠️ URL Gambar tidak valid';

  @override
  String get ileri => 'Maju';

  @override
  String get gumus => 'Perak';

  @override
  String get yazarlar => 'Penulis';

  @override
  String get siteyeDon => 'Kembali ke Situs';

  @override
  String get destekYaniti => 'Respon Dukungan';

  @override
  String get kesifAkisindaAlintiPaylasin => 'Bagikan kutipan di umpan penemuan';

  @override
  String get str1HikayeBaglantisiIstege => '1. Tautan Cerita (Opsional)';

  @override
  String get usernameStreakGunSeri =>
      '@namapengguna • 🔥 serial hari beruntun • ⭐ xp';

  @override
  String get aylikOtomatikYenilenir =>
      'Diperpanjang secara otomatis setiap bulan';

  @override
  String get ornIncele => 'Contoh: Ulasan';

  @override
  String get yetiskinIcerik18 => 'Konten Dewasa (18+)';

  @override
  String get yorumunuzGonderildi => 'Komentar Anda telah dikirim!';

  @override
  String get baskaBirHikayedenIlham => 'Terinspirasi oleh cerita lain';

  @override
  String get baslikVeIcerikBos => 'Judul dan isi wajib diisi!';

  @override
  String get lutfenOnceBirDilde =>
      'Harap tulis judul dan pesan dalam satu bahasa terlebih dahulu, lalu terjemahkan otomatis.';

  @override
  String get herkeseGonder => 'KIRIM KE SEMUA ORANG';

  @override
  String get kapakFotografi => 'Foto Sampul';

  @override
  String get cikar => 'BUNGA';

  @override
  String get henuzYasVerisiBulunmuyor => 'Belum ada data umur.';

  @override
  String get baslikKlanguagenamesselectedlangtabSelectedlangtabtouppercase =>
      'Judul (kLanguageNames[selectedLangTab] ?? selectLangTab.toUpperCase()) *';

  @override
  String get lutfenBirAlintiVeya =>
      'Silakan masukkan kutipan atau teks teaser.';

  @override
  String get mesajiniz => 'Pesanmu...';

  @override
  String get hataOlustuE => 'Terjadi kesalahan: e';

  @override
  String get bildirimlerGonderiliyor => '🚀 Pemberitahuan sedang dikirim...';

  @override
  String get yalnizcaCodex => 'Hanya kodeks';

  @override
  String get toplulugunEnCokOkudugu =>
      'Kisah-kisah yang paling banyak dibaca dan dibicarakan komunitas';

  @override
  String get ortakliktanCikar => 'Keluar dari Kemitraan';

  @override
  String get bolumKaydedildi => 'Episode direkam';

  @override
  String get sistemYonetimiModerasyonFinans =>
      'Akses administrasi sistem, moderasi, keuangan, dan alat pameran.';

  @override
  String get alintilandi => 'Dikutip';

  @override
  String get dahaFazlaGor => 'Lihat Lebih Banyak';

  @override
  String get sihirbazlaBaslaGiris2 => 'Mulai dengan Wizard (Intro + 2 Akhiran)';

  @override
  String get str1Gun => '1 hari';

  @override
  String get gorselGonder => 'Kirim Gambar';

  @override
  String get bekleyenAbonelikBasvurusuYok =>
      'TIDAK ADA APLIKASI BERLANGGANAN YANG TERTUNDA.';

  @override
  String get sesliHikayelerAnlatilar => '🎙️ Cerita & Narasi Audio';

  @override
  String get bolumSilindi => 'Bagian dihapus';

  @override
  String get ornHarikaHaber => 'Contoh: Berita Hebat! 🌸';

  @override
  String get hikayeniziDetaylandirinVeDunyayla =>
      'Rincikan cerita Anda dan bagikan dengan dunia';

  @override
  String get hikayeleriniKesfetYazVe =>
      'Temukan, tulis, dan bagikan cerita Anda.';

  @override
  String get hikayeyiGoruntule => 'Lihat Cerita';

  @override
  String get bildirimBasligi => 'Judul Pemberitahuan';

  @override
  String get ornYeniBolumYayinlandi =>
      'Contoh: Episode baru telah dirilis, baca sekarang! 📖✨';

  @override
  String get toplulugunYeniParlayanYazarlari =>
      'Penulis komunitas baru yang bersinar';

  @override
  String get silinecek => 'Akan dihapus';

  @override
  String get buPaneleErismekIcin =>
      'Anda harus masuk untuk mengakses panel ini.';

  @override
  String get str2AlintiTeaserMetni => '2. Teks Kutipan & Penggoda';

  @override
  String get henuzAktifOkurVerisi => 'Belum ada data pembaca aktif.';

  @override
  String get tirnakIcineAl => '❝ Lampirkan dalam tanda petik';

  @override
  String get ornBolum4 => 'Contoh: Bab 4';

  @override
  String get cokDilliDuyuruGuncellendi =>
      '✅ Pengumuman multibahasa diperbarui!';

  @override
  String get countKullaniciGuncellendiRepaired =>
      '✅ hitung pengguna diperbarui, perbaiki profil yang hilang!';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyen =>
      'Mutiara tersembunyi dengan skor tinggi menunggu untuk ditemukan';

  @override
  String get fiyat => 'HARGA (\\)';

  @override
  String get kirpBitisSil => 'Potong Akhir (Hapus)';

  @override
  String get kapsamliSistemOnarimi => 'Perbaikan Sistem Komprehensif';

  @override
  String get romanVeyaOykuKurgusu => 'Buatlah novel atau cerita pendek';

  @override
  String get str4GorselDegradeTasarimi => '4. Desain Visual & Gradien';

  @override
  String get henuzBolumEklenmemis => 'Belum ada bab yang ditambahkan.';

  @override
  String get lutfenBirAlintiVeya1 =>
      'Silakan tulis kutipan atau uraian singkat.';

  @override
  String get teaserPaylas => 'Bagikan Penggoda';

  @override
  String get monetizationAndResponsibilities =>
      'Menghasilkan uang, pembelian, dan tanggung jawab';

  @override
  String get voiceMappingsSaved => 'Pertandingan suara direkam!';

  @override
  String get storyLinkOptional => '1. Tautan Cerita (Opsional)';

  @override
  String get quoteTeaserTextTitle => '2. Teks Kutipan & Penggoda';

  @override
  String get writeCatchySentenceOrQuote =>
      'Tulislah kalimat atau kutipan yang menarik yang akan menarik perhatian pembaca.';

  @override
  String get authorNoteOptional => '3. Catatan/Deskripsi Penulis (Opsional)';

  @override
  String get addShortNoteOrContext =>
      'Anda dapat menambahkan catatan kaki atau konteks singkat.';

  @override
  String get imageAndGradientDesign => '4. Desain Visual & Gradien';

  @override
  String get uploadCustomBackgroundOrGradients =>
      'Unggah foto latar belakang khusus atau sesuaikan gradien warna.';

  @override
  String get copyrightBelongsToMe => 'Hak cipta cerita ini adalah milik saya.';

  @override
  String get matureContent18 => 'Konten Dewasa (18+)';

  @override
  String get storyContainsMatureContent =>
      'Cerita ini mengandung konten dewasa.';

  @override
  String get exclusiveSeriesOnlyOnCodex =>
      'Seri eksklusif yang hanya bisa Anda baca di Codex';

  @override
  String get mostReadAndDiscussedStories =>
      'Kisah-kisah yang paling banyak dibaca dan dibicarakan komunitas';

  @override
  String get top10ReadStories => '10 Cerita Paling Banyak Dibaca';

  @override
  String get audioStoriesAndNarrations => '🎙️ Cerita & Narasi Audio';

  @override
  String get episodesNarratedByMasters =>
      'Episode yang dapat Anda dengarkan dari pengisi suara master';

  @override
  String get magicAdventureSchoolUniverses =>
      'Sihir, petualangan, sekolah, dan alam semesta yang imersif';

  @override
  String get newShiningAuthorsOfCommunity =>
      'Penulis komunitas baru yang bersinar';

  @override
  String get hiddenGemsWaitingToBeDiscovered =>
      'Mutiara tersembunyi dengan skor tinggi menunggu untuk ditemukan';

  @override
  String get manageAccountSecurityPreferences =>
      'Kelola keamanan akun Anda dan preferensi pengguna.';

  @override
  String get earnFromWorksAndJoinEvents =>
      'Hasilkan uang dari karya Anda, tingkatkan status penulis Anda, dan berpartisipasi dalam acara.';

  @override
  String get platformRulesTermsPrivacy =>
      'Aturan platform, ketentuan penggunaan, dan kebijakan privasi.';

  @override
  String get accessAdminToolsAndFinance =>
      'Akses administrasi sistem, moderasi, keuangan, dan alat pameran.';

  @override
  String get startNewStory => 'Mulai Cerita Baru';

  @override
  String get createNovelOrStoryPlot => 'Buatlah novel atau cerita pendek';

  @override
  String get shareQuoteInExploreFeed => 'Bagikan kutipan di umpan penemuan';

  @override
  String get supportReply => 'Respon Dukungan';

  @override
  String get invalidImageUrlWarning => '⚠️ URL Gambar tidak valid';

  @override
  String get incomeHeader => 'PENGHASILAN';

  @override
  String get expenseHeader => 'PERGI';

  @override
  String get salesHeader => 'DIJUAL';

  @override
  String get bulkSystemMessage => 'Pesan Sistem Massal';

  @override
  String get sendsNotificationToAllUsers =>
      'Mengirim pemberitahuan ke semua pengguna.';

  @override
  String get languageSpecificBulkNotification =>
      'Pemberitahuan Massal Khusus Bahasa';

  @override
  String get sendsDecoratedNotificationsByLang =>
      'Ini mengirimkan pemberitahuan bunga emoji sesuai dengan bahasa perangkat pengguna.';

  @override
  String get updateRankings => 'Perbarui Peringkat';

  @override
  String get repairsRecordOrderData => 'Perbaikan menyimpan data urutan.';

  @override
  String get comprehensiveSystemRepair => 'Perbaikan Sistem Komprehensif';

  @override
  String get deletesGhostDataAndSyncsCounters =>
      'Menghapus semua data hantu dan menyinkronkan penghitung ke data nyata.';

  @override
  String get coverPhotoLabel => 'Foto Sampul';

  @override
  String get coverPhotoDesc =>
      'Gambar besar yang akan muncul di bagian atas profil Anda. Direkomendasikan: 1500x500 piksel';

  @override
  String get profilePhotoLabel => 'Foto Profil';

  @override
  String get profilePhotoDesc =>
      'Avatar melingkar yang akan muncul di cerita dan komentar Anda.';

  @override
  String get silverTier => 'perak';

  @override
  String get goldTier => 'emas';

  @override
  String get payAction => 'MEMBAYAR';

  @override
  String get deleteStoryPermanentlyDesc =>
      'Tindakan ini tidak dapat dibatalkan. Cerita Anda, bab dan karakternya dihapus sepenuhnya.';

  @override
  String get sendAction => 'KIRIM';

  @override
  String get quotedLabel => 'Dikutip';

  @override
  String get likesLabel => 'seperti';

  @override
  String get commentLikesLabel => 'Komentar Suka';

  @override
  String get newReplyLabel => 'Balasan Baru';

  @override
  String get chaptersHeader => 'BAGIAN';

  @override
  String get appearanceHeader => 'LIHAT';

  @override
  String get libraryNav => 'perpustakaan';

  @override
  String get evetOkumaEkraninda => 'Iya! Di layar membaca';

  @override
  String get epikDunyalar => 'Dunia Epik';

  @override
  String get kaldiginYerdenDevamEt => 'Lanjutkan Di Mana Anda Tinggalkan';

  @override
  String get zamanBirYanilsamaydiBiz =>
      'Waktu hanyalah ilusi; Kami adalah dua jiwa yang tersesat dalam ilusi itu.';

  @override
  String get fiyatlandirmaAyarlariniDuzenlemekIcin =>
      'Untuk mengedit pengaturan harga, Anda harus terlebih dahulu menerbitkan karya asli berbayar dari portal penulis.';

  @override
  String get danAlmakGerekebilirVeya =>
      'Anda mungkin perlu mendapatkannya dari atau hanya MainScreen';

  @override
  String get sifremiUnuttum => 'Lupa kata sandi saya?';

  @override
  String get kalbimeDanisirim => 'Aku berkonsultasi dengan hatiku';

  @override
  String get hikayeDunyasiBirHikayenin =>
      'Story World adalah bagian khusus yang memungkinkan Anda merinci dunia cerita. Ini memiliki tiga tab:\\n\\n• Karakter: Profil, karakteristik, dan hubungan karakter dalam cerita.\\n• Dunia & Kamus: Istilah, tempat, dan konsep khusus untuk cerita.\\n• Garis Waktu: Urutan kronologis peristiwa dalam cerita.\\n\\nDi halaman detail cerita.';

  @override
  String get tartismaCodex => 'Diskusi - Kodeks';

  @override
  String chaptercountBolum(Object chapterCount) {
    return '$chapterCount Bab';
  }

  @override
  String yazarlikRozetHatasiE(Object e) {
    return 'Kesalahan lencana kepengarangan: $e';
  }

  @override
  String hivecacheservicekeypublicprofilewidgetuserid(
      Object HiveCacheService, Object widget) {
    return '$HiveCacheService.keyPublicProfile$HiveCacheService.userId';
  }

  @override
  String get performansMetrikleri => 'METRIK KINERJA';

  @override
  String get hikayeDiliniSecin => 'Pilih bahasa cerita';

  @override
  String get maceraVeKesif => 'Petualangan dan eksplorasi';

  @override
  String get baglanmadi => 'Tidak terhubung!';

  @override
  String get islemIptalEdildi => 'Transaksi telah dibatalkan.';

  @override
  String get googlePlayStoreGuvenli => 'Pembayaran Aman Google Play Store';

  @override
  String totallangsKayitliKullanici(Object totalLangs) {
    return '$totalLangs Pengguna Terdaftar';
  }

  @override
  String get bitisZamaniBaslangictanIleri =>
      'Akhir zaman harus mendahului permulaan!';

  @override
  String get kuslar => 'burung';

  @override
  String get ispanya => 'Spanyol';

  @override
  String get ctrOrani => 'Tingkat RKT';

  @override
  String get premium => 'Premium\\';

  @override
  String get hizliGecildi => 'ITU CEPAT';

  @override
  String unlockWithCoincostCoins(Object coinCost) {
    return 'Buka kunci dengan $coinCost Koin';
  }

  @override
  String eklenenWidgetcurrenteffectslength(Object widget) {
    return 'Ditambahkan: $widget.currentEffects!.length';
  }

  @override
  String arkaPlanMesajIsleyici(Object e) {
    return 'Kesalahan penanganan pesan latar belakang: $e';
  }

  @override
  String get topluAlimIndirimiTum => 'Diskon Pembelian Massal (Seluruh Buku)';

  @override
  String get aytugCan => 'Aytug Bisa';

  @override
  String get empatiVeSefkat => 'Empati dan kasih sayang';

  @override
  String get yetersizBakiyeVeyaBir =>
      'Dana tidak mencukupi atau terjadi kesalahan.';

  @override
  String get buBolumuSadeceAbonelerinize =>
      'Jadikan bagian ini hanya untuk pelanggan Anda.';

  @override
  String get codexCoinPackage => 'Paket Koin Codex';

  @override
  String get muzikZatenCaliyor => 'Musik sudah diputar.';

  @override
  String profilecheckwrapperDebugUidcurrentuseruid(Object currentUser) {
    return 'Debug ProfileCheckWrapper: uid=$currentUser?.uid';
  }

  @override
  String get satisRaporlari => 'Laporan Penjualan';

  @override
  String get subscriptionpricecoins => 'berlanggananPriceCoins';

  @override
  String get goToProfileSettings =>
      'Buka Profil > Pengaturan > Bahasa untuk beralih antara bahasa Turki, Inggris, dan bahasa lain yang didukung.';

  @override
  String get hakkimizda => 'Tentang kami';

  @override
  String get kategori => 'Kategori';

  @override
  String get guvendigimInsanlaraSorarim =>
      'Saya bertanya kepada orang yang saya percaya';

  @override
  String get kalpCarpintisi => 'Jantung berdebar-debar';

  @override
  String get sistemTemaAyarlari => 'Pengaturan Sistem & Tema';

  @override
  String scrollspeedtostringasfixed1xHiz(Object scrollSpeed) {
    return '$scrollSpeed.toStringAsFixed(1)x Kecepatan';
  }

  @override
  String platformfeeCoins(
      Object plataformaFee, Object plateformeFee, Object platformFee) {
    return '-$platformFee Koin';
  }

  @override
  String get butonuylaErisebilirsiniz =>
      'Anda dapat mengaksesnya dengan tombol.';

  @override
  String get epostayiGelenKutunuzdaGoremiyorsaniz =>
      'Jika Anda tidak melihat email di kotak masuk Anda, silakan periksa folder **Spam** Anda.';

  @override
  String diffindaysgOnce(Object diff) {
    return '$diff.dalam beberapa hari yang lalu';
  }

  @override
  String get savastaHangiSilahiSecersin =>
      'Senjata apa yang akan Anda pilih dalam pertempuran?';

  @override
  String get insanSesiniOnPlana => 'Mengutamakan suara manusia';

  @override
  String get ilkHikayeniziOlusturmakIcin => 'Untuk membuat cerita pertama Anda';

  @override
  String get aylikAbonelik => 'langganan bulanan';

  @override
  String get gonderiniYenidenPaylasti => '] membagikan ulang postingan Anda.';

  @override
  String get elaraYilmaz => 'Elara Yilmaz';

  @override
  String populerAkisHatasiE(Object e) {
    return 'Kesalahan Aliran Populer: $e';
  }

  @override
  String get istatistiklerPerformans => 'Statistik & Kinerja';

  @override
  String get butonunuKullanin => 'Gunakan tombolnya.';

  @override
  String get morRuya => 'Mimpi Ungu';

  @override
  String get ruyalarindaNeGorursun => 'Apa yang kamu lihat dalam mimpimu?';

  @override
  String get liderBenYonetirim => 'Pemimpin — saya memimpin';

  @override
  String get studyoYankisi => 'Studio Gema';

  @override
  String get yazarinMelekYatirimcisiOl => 'Menjadi Angel Investor Penulis';

  @override
  String get str45CodexCoinsCredited =>
      '45 Koin Codex dikreditkan ke akun Anda secara otomatis setiap bulan.';

  @override
  String get ustCubuktakiZilIkonundan =>
      'Anda dapat mengakses notifikasi Anda dari ikon lonceng di bilah atas. Anda akan menerima pemberitahuan acara seperti pengikut baru, suka episode, komentar, dan kecocokan.';

  @override
  String get formatindanBiriniSecerekBolumlerinizi =>
      'Mulailah menulis bab Anda dengan memilih salah satu format. Anda dapat memformat teks Anda dengan editor teks kaya tingkat lanjut.';

  @override
  String get baskalariniKorumayaCalisirim =>
      'Saya mencoba melindungi orang lain';

  @override
  String get hikayeninBuKisminiHenuz =>
      'Anda belum menulis bagian cerita ini...';

  @override
  String get digerBelirtilmemis => 'Lainnya / Tidak ditentukan';

  @override
  String get hikayeTamamlandiMi => 'Apakah Ceritanya Lengkap?';

  @override
  String errorFetchingProfileE(Object e) {
    return 'Kesalahan saat mengambil profil: $e';
  }

  @override
  String get profilAyarlarHesapYonetimi =>
      'Anda dapat menghapus akun Anda secara permanen dari Profil > Pengaturan > Manajemen Akun. Verifikasi kata sandi diperlukan untuk penghapusan. Tindakan ini tidak dapat diubah dan semua cerita, komentar, dan data Anda akan dihapus secara permanen.';

  @override
  String get abonelikBasarili => 'Berlangganan berhasil!';

  @override
  String get esi => 'istri';

  @override
  String get sirlar => 'rahasia';

  @override
  String get enKaliteliGorunumIcin =>
      'Untuk kualitas tampilan terbaik, sebaiknya pilih gambar dengan rasio 1:1 (Persegi) dan berukuran minimal 1080x1080px.';

  @override
  String get rusca => '🇷л Rusia (Русский)';

  @override
  String get kisaAciklamaSinopsisBlurb => 'Deskripsi Singkat (Sinopsis/Uraian)';

  @override
  String get kalkisaSonOnSaniye =>
      'Sepuluh detik hingga lepas landas. Saya tidak melihat ke belakang sampai dunia menjadi titik biru kecil di bawah. Kami adalah orang terakhir yang masih hidup.';

  @override
  String get ogle => 'tengah hari';

  @override
  String get eserUcretlendirmesi => 'Penetapan Harga Pekerjaan';

  @override
  String itemremainingdaysGun(Object item) {
    return '$item.hari tersisa hari';
  }

  @override
  String get birYereBaglanmadiSecmek =>
      'TIDAK TERHUBUNG KE MANA SAJA (Ketuk untuk memilih)';

  @override
  String get hikayeninMelekYatirimcilariPatron =>
      'Kisah Investor Malaikat (Boss Wall)';

  @override
  String get yonetimPaneli => 'Panel Administrasi';

  @override
  String get dogrulamaEpostasiTekrarGonderildi =>
      'Email verifikasi telah dikirim kembali. Silakan periksa kotak masuk Anda.';

  @override
  String get yeniProfilCercevenAktif => 'Bingkai profil baru Anda aktif!';

  @override
  String get karanlikOrmanaDogruKossun =>
      'Biarkan dia berlari menuju hutan yang gelap';

  @override
  String get yasSiniri => 'Batasan Usia';

  @override
  String get kategori1 => 'KATEGORI *';

  @override
  String get seftali => '🍑 Persik';

  @override
  String coinsCoin(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get basarili => 'berhasil';

  @override
  String get ispanyolcaEs => 'Spanyol (ES)';

  @override
  String get tumReklamlarKaldirilirKesintisiz =>
      'Semua iklan dihapus, pengalaman membaca tidak terganggu.';

  @override
  String get ortalamaOkunmaHikaye => 'RATA-RATA BACA / CERITA';

  @override
  String get derinSulardaGecenBir =>
      'Perjuangan untuk bertahan hidup di perairan dalam.';

  @override
  String get cevrimici => ') • Daring';

  @override
  String get gecmistenSil => 'Hapus dari Riwayat';

  @override
  String get sosyalMedyaBaglantilar => 'Media Sosial & Tautan';

  @override
  String chaptertitleYayindaHemenOkumaya(Object chapterTitle) {
    return '$chapterTitle sedang siaran langsung! Mulailah membaca sekarang.';
  }

  @override
  String get userProfileSynced => '👤 Profil pengguna disinkronkan';

  @override
  String get kapakResmi => 'GAMBAR SAMPUL';

  @override
  String nameProfilCodex(Object name, Object nombre, Object nome) {
    return '$name - Profil - Kodeks';
  }

  @override
  String get yazili => 'tertulis';

  @override
  String get tartismaKonusu => 'Topik Diskusi';

  @override
  String get googlePlayUzerinden => 'melalui Google Play';

  @override
  String
      widgetstorytitleWidgetchaptertitlenformatdurationpositionDakikasindanDinlenlink(
          Object formatDuration, Object link, Object widget) {
    return 'Dengarkan dari $widget.storyTitle - $widget.chapterTitle\\n$widget(_position):\\n$widget';
  }

  @override
  String discountTopluIndirim(Object Rabatt, Object de, Object desconto,
      Object descuento, Object discount, Object sconto) {
    return '%$discount Diskon Massal';
  }

  @override
  String paragraphsidxtotaldwell(Object idx) {
    return 'paragraf.$idx.totalDwell';
  }

  @override
  String get hikayeBasligi => 'Judul Cerita';

  @override
  String get hizSpeed => 'Kecepatan';

  @override
  String get yeniMesajYaz => 'Tulis Pesan Baru';

  @override
  String get yildizTozuGunlukleri => 'Kronik Debu Bintang';

  @override
  String get affederimHerkesHataYapar =>
      'Maaf, semua orang melakukan kesalahan';

  @override
  String get topluBildirimGonder => 'KIRIM PEMBERITAHUAN MASAL';

  @override
  String profilepicuserid(Object ID, Object userId) {
    return 'profil_pic_$userId';
  }

  @override
  String get gizemliAdaIlkAdim => 'Pulau Misterius: Langkah Pertama';

  @override
  String matchprofilesuseridfilenamejpg(Object fileName, Object userId) {
    return 'profil_cocok/$userId/$userId.jpg';
  }

  @override
  String get bildirimIzniVerildi => 'Izin pemberitahuan diberikan!';

  @override
  String get magarayaSaklan => 'bersembunyi di dalam gua';

  @override
  String get arabic1 => 'Arab';

  @override
  String get kitapOkurArastirmaYaparim =>
      'Saya membaca buku dan melakukan penelitian.';

  @override
  String chapterpriceCoinsChapter(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice Koin / Bab';
  }

  @override
  String formatcountviewsOkunma(Object formatCount) {
    return '$formatCount(dilihat) Dilihat';
  }

  @override
  String get earnedcoins => 'mendapatkanKoin';

  @override
  String get birHikayeninDetaySayfasinda => 'Di halaman detail sebuah cerita';

  @override
  String get arkadaslarimlaVakitGeciririm =>
      'Saya menghabiskan waktu bersama teman-teman saya';

  @override
  String get geriBildirimlerIletisim => 'Umpan Balik & Kontak';

  @override
  String get aylikAbonelikUcretiCodex =>
      'Biaya Berlangganan Bulanan (Codex Coin):';

  @override
  String topluBildirimSilmeHatasi(Object e) {
    return 'Kesalahan penghapusan notifikasi massal (beberapa mungkin sudah dihapus): \\$e';
  }

  @override
  String get butonunaTiklayarakYeniBir =>
      'Anda dapat membuat cerita baru dengan mengklik tombol. Tambahkan judul, gambar sampul, kategori, tag, dan informasi karakter ke cerita Anda. Lalu';

  @override
  String get satinAlmalarGeriYukleniyor => 'Memulihkan pembelian...';

  @override
  String get bolumlerHalinde => 'di beberapa bagian';

  @override
  String get okumaEkranininAltKismindaki =>
      'Anda dapat mengomentari episode tersebut dengan mengklik ikon komentar di bagian bawah layar membaca. Anda juga dapat memilih paragraf dalam teks dan meninggalkan komentar sebaris langsung ke bagian tersebut.';

  @override
  String errorSyncingUserProfile(Object e) {
    return '❌ Kesalahan saat menyinkronkan profil pengguna: $e';
  }

  @override
  String silentSyncStatsError(Object e) {
    return 'Kesalahan statistik sinkronisasi senyap: $e';
  }

  @override
  String get haftalikLiderlikTablosu => 'Papan Peringkat Mingguan';

  @override
  String get toplamBegeni => 'Jumlah Suka';

  @override
  String get okuyucuSeviyeGruplariRpg => 'KELOMPOK TINGKAT PEMBACA (RPG)';

  @override
  String get ingilizceEn => 'Bahasa Inggris (EN)';

  @override
  String get dunyayiDegistirenBirBulusla =>
      'Dengan penemuan yang mengubah dunia';

  @override
  String get mutluDonus => 'Selamat Kembali';

  @override
  String get terkSayisi => 'Jumlah Putus Sekolah';

  @override
  String get karanlikSular => 'Perairan Gelap';

  @override
  String get studyoMikseri => 'Pencampur Studio';

  @override
  String get golgeSehir => 'Kota Bayangan';

  @override
  String get hikayeBasariylaYayinlandi => 'Cerita berhasil diterbitkan!';

  @override
  String get zirveOdakClimax => 'FOKUS Klimaks (KLIMAKS)';

  @override
  String get okumayaHazirMisin => 'Apakah Anda Siap Membaca?';

  @override
  String get hikayeniziBirlikteYazabileceginizVeya =>
      'Tambahkan rekan penulis yang dapat Anda ajak menulis atau mengedit cerita Anda.';

  @override
  String kullaniciAdiDegisikligiKisitli(
      Object days, Object giorni, Object jours) {
    return 'Perubahan nama pengguna dibatasi. Setelah $days Anda dapat memilih nama baru.';
  }

  @override
  String get oldumSenHangiKaraktersin =>
      'Saya menjadi ]! Kamu termasuk karakter yang mana? #Kodeks';

  @override
  String get evreninSonKiyisindaDurdugumda =>
      'Saat saya berdiri di ujung terakhir alam semesta, tidak ada lagi yang bisa dilihat kembali.';

  @override
  String get kitaplar => 'BUKU';

  @override
  String userProfileCachedCacheduserusername(Object cachedUser) {
    return '👤 Profil pengguna di-cache: $cachedUser.nama pengguna';
  }

  @override
  String get codexCoinUygulamaIci =>
      'Codex Coin adalah mata uang virtual dalam aplikasi. Anda dapat memperoleh penghasilan dengan cara berikut:\\n\\n• Login harian\\n• Membaca cerita\\n• Mengomentari\\n• Mendapatkan lencana pencapaian\\n• Mendapat peringkat tinggi di papan peringkat\\n\\nJuga di Toko Koin\\n';

  @override
  String get ikonunaTiklayarakYazaraCoin =>
      'Anda dapat mengirimkan tip koin kepada penulis dengan mengklik ikon. Ini cara yang bagus untuk mendukung penulis.';

  @override
  String get tumVerileriToplarim => 'Saya mengumpulkan semua data';

  @override
  String get matchBenzerOkumaZevklerine =>
      'Match adalah fitur sosial yang memungkinkan Anda mencocokkan dengan pembaca lain yang memiliki selera membaca serupa. Anda dapat menyukai atau melewati pengguna lain dengan antarmuka gesek seperti Tinder. Jika ada yang saling suka, Anda akan dijodohkan dan bisa langsung memulai obrolan. Anda dapat menentukan genre pilihan dan kriteria bahasa dengan pengaturan filter.';

  @override
  String get populer => 'POPULER';

  @override
  String get dunya => 'dunia';

  @override
  String get henuzOkurKarariEklemediniznen =>
      'Anda belum menambahkan keputusan pembaca.\\nAnda dapat menambahkan maksimal 2 cara berbeda.';

  @override
  String audioplayerOlusturulamadiE(Object e) {
    return 'Tidak dapat membuat AudioPlayer: $e';
  }

  @override
  String get abonelikGooglePlayUzerinden =>
      'Langganan dikelola melalui Google Play. Ini akan diperpanjang secara otomatis kecuali dibatalkan setidaknya 24 jam sebelum tanggal kedaluwarsa.';

  @override
  String get buyu => 'sihir';

  @override
  String get yuksekOnemliBildirimler => 'Pemberitahuan Penting Tinggi';

  @override
  String get isimsiz => 'Tanpa judul';

  @override
  String get belcika => 'Belgia';

  @override
  String get ucretlendirmeBasariylaGuncellendi =>
      'Harga berhasil diperbarui! 🎉';

  @override
  String get wirHabenEinenBesttigungslink =>
      'Kami telah melakukan Bestätigungslink email gesendet. Bitte überprüfen Sie Ihren Postingang (dan Spam-Ordner) dan klik Sie auf den Link.';

  @override
  String get degradeRengiSecin => 'Pilih Warna Gradien';

  @override
  String get yazardanOzel => '📖 Spesial dari penulis';

  @override
  String get ozelLinkUrlHttps => 'URL Tautan Khusus (https://...)';

  @override
  String get etiketler => 'TAG';

  @override
  String sistemOnarildiResult1(
      Object result, Object resultado, Object risultato) {
    return '✅ Sistem Diperbaiki: $result[';
  }

  @override
  String get hemenHareketeGecerim => 'Saya akan segera mengambil tindakan';

  @override
  String hikayeAramaHatasiE(Object e) {
    return 'Kesalahan Pencarian Cerita: $e';
  }

  @override
  String get bildirim => 'pemberitahuan';

  @override
  String get hayattaEnOnemliDegerin => 'Apa nilai terpenting Anda dalam hidup?';

  @override
  String get buBolumSadeceYazarin =>
      'Bagian ini eksklusif untuk pelanggan penulis saja. Anda harus berlangganan penulisnya untuk membacanya.';

  @override
  String yorumunaYanitVerdiContent(Object content) {
    return '] membalas komentar: $content';
  }

  @override
  String hivecacheservicekeyuserprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.keyUserProfile$HiveCacheService';
  }

  @override
  String get iconInTheReading =>
      'ikon di layar membaca untuk mengirim tip koin kepada penulis. Itu\\';

  @override
  String get epostaHenuzDogrulanmamisLutfen =>
      'Emailnya belum diverifikasi. Silakan klik tautan di kotak masuk Anda.';

  @override
  String get engellediginizKullanicilariListeleyinVe =>
      'Daftar dan kelola pengguna yang telah Anda blokir.';

  @override
  String get gozlerimiOndanAlamiyordumYagmur =>
      'Aku tidak bisa mengalihkan pandanganku darinya. Hanya ada kami berdua di tengah hujan dan waktu seperti berhenti.';

  @override
  String get podcastStudyosuHikayeniziSesli =>
      'Podcast Studio adalah alat profesional yang memungkinkan Anda merekam cerita Anda dengan audio. Anda dapat merekam audio, menjedanya, menambahkan penanda, menyesuaikan kecepatan, dan mengedit rekaman Anda. Rekaman suara dapat ditambahkan ke bagian cerita Anda sebagai narasi suara.';

  @override
  String get sifirlamaMailiGonderilemedi => 'Gagal mengirim email setel ulang:';

  @override
  String hataLogsnfailstacktrace(
      Object failStackTrace, Object logs, Object registros) {
    return 'Kesalahan: $logs\\n$logs';
  }

  @override
  String get tamamlandi => 'Selesai!';

  @override
  String get instagramKullaniciAdi => 'Nama Pengguna Instagram';

  @override
  String get reenviarEmailDeVerificaco =>
      'Kirim ulang email juga untuk diverifikasi';

  @override
  String arkaPlandaMesajAlindi(Object message) {
    return 'Pesan diterima di latar belakang: $message.messageId';
  }

  @override
  String get chatOlusturmaHatasiKullanici =>
      'Kesalahan pembuatan obrolan: Tidak ditemukan data pengguna';

  @override
  String birthdateprofiledata(Object profileData) {
    return '- Tanggal lahir=$profileData![';
  }

  @override
  String justAudioPluginBulunamadi(Object e) {
    return 'Hanya plugin Audio tidak ditemukan: $e';
  }

  @override
  String get profildekiKanalAdi => 'Nama Saluran di Profil';

  @override
  String get yonet => 'Kelola';

  @override
  String get yazarAdiVeyaKullanici =>
      'Masukkan nama penulis atau nama pengguna';

  @override
  String get hikayeAyarlariMetaVerileri => 'Pengaturan & Metadata Cerita';

  @override
  String get toplulukGundemi => 'Agenda Komunitas';

  @override
  String get userProfileSynced1 => '✅ Profil pengguna disinkronkan';

  @override
  String munakasaAramaHatasiE(Object e) {
    return 'Kesalahan Pencarian Argumen: $e';
  }

  @override
  String get hikayenizTamamlandiysaBuSecenegi =>
      'Jika cerita Anda sudah selesai, aktifkan opsi ini.';

  @override
  String countKullanici(int count, String pct) {
    return '$count pengguna (%$count)';
  }

  @override
  String get caylak => 'pemula';

  @override
  String get baslangicSecildiIlerletip => 'Mulai dipilih. muka';

  @override
  String get onayladiginizdaBelirtilenMiktarCuzdaninizdan =>
      'Setelah Anda mengonfirmasi, jumlah yang ditentukan akan dipotong dari dompet Anda. Dukungan Anda sampai ke penulis secara langsung!';

  @override
  String get muzikServisiKullanilamiyorAtlaniyor =>
      'Layanan musik tidak tersedia - dilewati.';

  @override
  String girdiDosyasiBulunamadiInputpath(Object inputPath) {
    return 'File masukan tidak ditemukan: $inputPath';
  }

  @override
  String get zatenBirKanalinizVar =>
      'Anda sudah memiliki saluran. Anda hanya dapat membuat satu saluran.';

  @override
  String get enAktifKullanicilarOkuma =>
      '⏱️ PENGGUNA PALING AKTIF & WAKTU BACA';

  @override
  String get toplamBolum => 'BAGIAN JUMLAH';

  @override
  String get emailAdresineBirDogrulama =>
      'Kami telah mengirimkan link verifikasi ke email. Silakan periksa kotak masuk Anda (dan spam) dan klik tautannya.';

  @override
  String get isiHaritasi => 'Peta panas';

  @override
  String get interaktifHikayelerdeOkurlarYaptiklari =>
      'Dalam cerita interaktif, pembaca menentukan jalannya cerita dengan pilihan yang mereka buat.';

  @override
  String get yazarlarKilitliBolumlerindenElde =>
      'Penulis dapat mengubah sebagian pendapatan koin dari bagian terkunci menjadi uang nyata. Anda dapat melihat penghasilan kotor, potongan pajak, dan penghasilan bersih di layar dompet Anda. Anda dapat membuat permintaan penarikan ketika Anda mencapai jumlah minimum.';

  @override
  String get favoriRepligimOldu => 'Itu menjadi kalimat favoritku';

  @override
  String duyuruMetniKlanguagenamesselectedlangtabSelectedlangtabtouppercase(
      Object kLanguageNames) {
    return 'Teks Pengumuman ($kLanguageNames[selectedLangTab] ??selectedLangTab.toUpperCase()) *';
  }

  @override
  String localpriceCoins(Object localPrice) {
    return '$localPrice Koin';
  }

  @override
  String get binlerceOzgunHikayeOku =>
      'Baca ribuan cerita orisinal, tulis dunia Anda sendiri, dan berinteraksi dengan komunitas pembaca yang besar.';

  @override
  String diffinminutesdkOnce(Object diff) {
    return '$diff.dalam beberapa menit yang lalu';
  }

  @override
  String errorUserProfileE(Object e) {
    return 'Profil pengguna kesalahan: $e';
  }

  @override
  String get birTehlikeyleKarsilastigindaIlk =>
      'Apa reaksi pertama Anda ketika menghadapi bahaya?';

  @override
  String get maincharacters => 'karakter utama';

  @override
  String get sehirVeUlkeDagilimi => '🏙️ DISTRIBUSI KOTA DAN NEGARA';

  @override
  String get deniseFrancais => 'Denise (Perancis)';

  @override
  String get istatistiklerSatislarParaCekme =>
      'Akses semua alat administratif termasuk statistik, penjualan, permintaan penarikan, konfirmasi penulis, etalase, dan pengaturan sistem.';

  @override
  String get kelimelerDiplomasiEnIyi =>
      'Kata-kata — diplomasi adalah senjata terbaik';

  @override
  String get barisGetirenBirLider => 'Sebagai pemimpin yang membawa perdamaian';

  @override
  String get abonelikBasvurulari => 'Aplikasi Berlangganan';

  @override
  String get icerikBos => 'Isinya kosong...';

  @override
  String get silver => 'PERAK';

  @override
  String userprofileuserid(Object ID_usuario, Object IDutente, Object userId) {
    return 'profil_pengguna_$userId';
  }

  @override
  String get finansalGelirPipeline => 'PIPA PENDAPATAN KEUANGAN';

  @override
  String get emojiEkleHizliDokun => 'Tambahkan Emoji (Ketuk Cepat):';

  @override
  String get ortalamaBegeniHikaye => 'RATA-RATA SUKA / CERITA';

  @override
  String get murdum => '🌙 Plum';

  @override
  String get epostamiDogruladim => 'Saya Memverifikasi Email Saya';

  @override
  String get buEserUcretsizdirGelir =>
      'Pekerjaan ini gratis. Untuk melihat statistik pendapatan, Anda harus menjadikan produk premium/berbayar dari panel pengaturan.';

  @override
  String unlockAllChaptersFor(Object price) {
    return 'Buka kunci semua bab untuk koin $price? (diskon 20%!)';
  }

  @override
  String failedToFetchUser(Object e) {
    return 'Gagal mengambil penghitung pengguna di CompleteProfileScreen: $e';
  }

  @override
  String get inceleniyor => 'DALAM TINJAUAN';

  @override
  String get premiumUyeliginizAktif => 'Keanggotaan premium Anda aktif!';

  @override
  String get enPopuler => 'Paling Populer';

  @override
  String get ispremium => 'adalahPremium';

  @override
  String get bizeUlasin => 'Hubungi Kami';

  @override
  String get sesiTakipEt => 'ikuti suaranya';

  @override
  String get startingCharacterSession => '🤖 Memulai Sesi Karakter...';

  @override
  String localpriceCoin(
      Object localPrice, Object localPriceCoin, Object localPrixCoin) {
    return '$localPriceCoin';
  }

  @override
  String profilYuklemeHatasiE(Object e) {
    return 'Kesalahan pemuatan profil: $e';
  }

  @override
  String get uygulamaIciMesajlasmaIle =>
      'Anda dapat mengobrol satu lawan satu dengan pengguna lain melalui perpesanan dalam aplikasi. Anda juga dapat berpartisipasi dalam obrolan grup dengan bergabung dalam saluran komunitas. Saluran diatur berdasarkan topik tertentu.';

  @override
  String get yeniKesifler => '✨ Penemuan Baru';

  @override
  String get okumaAlaniGenisligi => 'Lebar Area Baca';

  @override
  String kesfetHatasiE(Object e) {
    return 'Temukan Kesalahan: $e';
  }

  @override
  String get liderlikTablosuYazarlariCesitli =>
      'Papan Peringkat mengurutkan penulis berdasarkan berbagai metrik:\\n\\n• Jumlah kata\\n• Jumlah karya\\n• Jumlah bacaan\\n• Jumlah bab\\n• Skor ulasan\\n• Jumlah komentar\\n• Jumlah pengikut\\n\\nAnda dapat memfilter dengan memilih metrik yang berbeda. 3 pengguna teratas ditampilkan secara khusus di podium.';

  @override
  String get bolumBasinaUcret => 'Harga per Episode';

  @override
  String diffindaysGunOnce(Object diff) {
    return '$diff.dalam beberapa hari yang lalu';
  }

  @override
  String gettiercoinsselectedtierCodexCoinIle(Object getTierCoins) {
    return '$getTierCoins(_selectedTier) Menjadi Pendukung dengan Codex Coin';
  }

  @override
  String get codexTarziYorumlar => 'Komentar Gaya Codex';

  @override
  String get uyariDallananHikayelerYazmak =>
      'Peringatan: Menulis cerita yang bercabang membutuhkan fokus dan perencanaan yang serius. Ini adalah spesies yang sangat sulit. Direkomendasikan hanya untuk penulis berpengalaman.';

  @override
  String get okumaEkranindaAracCubugundaki =>
      'Anda dapat mengaktifkan mode Membaca dengan Keras dengan mengklik ikon speaker di toolbar pada layar membaca. Aplikasi ini membacakan bagian tersebut dengan lantang untuk Anda. Anda dapat mengatur kecepatan dan volume membaca. Kemajuan Anda disimpan secara otomatis.';

  @override
  String get kategoriOlustur => 'Buat Kategori';

  @override
  String get premiumexpirydate => 'Tanggal Kedaluwarsa premium';

  @override
  String get premiumSubscriptionProductNot =>
      'Produk berlangganan premium tidak ditemukan';

  @override
  String get buOzellikSuAn =>
      'Fitur ini saat ini dinonaktifkan oleh administrator.';

  @override
  String get premiumBenefits => 'Manfaat Premi';

  @override
  String get katiliSimdiAnladim => 'Saya mengerti pembunuhnya sekarang';

  @override
  String get gemiSeniFarkEtti =>
      'Kapal itu memperhatikanmu! Anda bersatu kembali dengan keluarga dan rumah Anda dengan selamat.';

  @override
  String get onceki => 'Sebelumnya';

  @override
  String get satirAraligi => 'Spasi Garis';

  @override
  String get str0Bolum => '] ?? 0 Bagian';

  @override
  String get butonunaTiklayarakKullaniciAdinizi =>
      'Anda dapat memperbarui nama pengguna, biografi, profil, dan foto sampul Anda dengan mengklik tombol.';

  @override
  String baslatmaHatasiE(Object e) {
    return 'Kesalahan inisialisasi: $e';
  }

  @override
  String satinAlmalarGeriYuklenemedi(Object e) {
    return 'Pembelian tidak dapat dikembalikan: $e';
  }

  @override
  String get guncellendi => 'Diperbarui';

  @override
  String get ozetBlurb => 'RINGKASAN / Uraian';

  @override
  String get henuzAktifVeyaKayitli =>
      'Belum ada pengumuman aktif atau terdaftar';

  @override
  String get codexAiHikayeKarakterleriyle =>
      'Codex AI memungkinkan Anda melakukan obrolan bertenaga AI dengan karakter cerita. Model AI bekerja langsung di perangkat Anda (Codex AI 2B), tidak memerlukan internet dan data Anda tidak keluar dari perangkat Anda. Anda dapat mengakses obrolan karakter dari halaman detail cerita.';

  @override
  String get gencKizEdebiyati => 'Sastra Gadis Muda';

  @override
  String get coinbalance => 'saldo koin';

  @override
  String sesliBolumtitlecontrollertextformattedtime(
      Object formattedTime, Object titleController) {
    return 'Bagian Audio: $titleController.teks ($titleController)';
  }

  @override
  String get tumunuGor => 'Lihat Semua >';

  @override
  String get bilgiler => 'INFORMASI';

  @override
  String get aksam => 'malam';

  @override
  String get sifreSifirlamaBaglantisiAlmak =>
      'Masukkan alamat email Anda untuk menerima tautan pengaturan ulang kata sandi.';

  @override
  String bolumlerChapterslength(int count) {
    return 'Bab ($count.panjang)';
  }

  @override
  String get bilinmiyor => 'TIDAK DIKETAHUI';

  @override
  String get okuyucuKitleniziEtkilesimleriVe =>
      'Periksa jumlah pembaca, interaksi, dan grafik pertumbuhan cerita Anda.';

  @override
  String get kaydirarakHikayeKesfet => 'Temukan Cerita dengan Menggesek';

  @override
  String get dil => 'BAHASA *';

  @override
  String audioSetupHatasiE(Object e) {
    return 'Kesalahan pengaturan audio: $e';
  }

  @override
  String get estetikOkumaTemalari => 'Tema Bacaan Estetika';

  @override
  String paylasiminaYorumYaptiCommenttext(Object commentText) {
    return '] mengomentari postingannya: $commentText';
  }

  @override
  String get edebiyatinVeHayalGucunun => 'Dunia Digital Sastra dan Imajinasi';

  @override
  String get vitrinIcerik => 'TAMPILKAN & ISI';

  @override
  String sesliBolumChaptertitle(Object chapterTitle) {
    return 'Episode Audio: $chapterTitle ??';
  }

  @override
  String get yonetimMenusu => 'MENU MANAJEMEN';

  @override
  String get ozelKoleksiyonlar => 'Koleksi Khusus';

  @override
  String isprofilesetupdoneprofiledata(Object profileData) {
    return '- isProfileSetupDone=$profileData![';
  }

  @override
  String get etiketYazipEnter => 'Ketikkan tag dan Enter';

  @override
  String badgeResetHatasiE(Object e) {
    return 'Kesalahan penyetelan ulang lencana: $e';
  }

  @override
  String storytitleYeniBolum(Object storyTitle) {
    return '$storyTitle - Babak Baru!';
  }

  @override
  String get characterThoughts => 'PIKIRAN KARAKTER';

  @override
  String get userprofilepic => 'Profil penggunaPic';

  @override
  String currentindex1Bolum(Object currentIndex) {
    return '$currentIndex + 1. BAB';
  }

  @override
  String hataOlustu(String error) {
    return 'Terjadi kesalahan: $error';
  }

  @override
  String authornameTartismasiCodex(Object authorName) {
    return '$authorName Diskusi - Kodeks';
  }

  @override
  String get fiyatUsd => 'Harga (\$USD)';

  @override
  String get gunBatimi => 'matahari terbenam';

  @override
  String get netKazanc => 'Pendapatan Bersih';

  @override
  String get onceAnalizEderim => 'saya analisa dulu';

  @override
  String get kapiCalma => 'Mengetuk Pintu';

  @override
  String get butunKapilarKapandigindaPencerelerden =>
      'Ketika semua pintu tertutup, bintang mulai bersinar melalui jendela.';

  @override
  String get besttigungsemailErneutGesendetBitte =>
      'Email Terbaik tidak dapat diterima. Bitte überprüfen Sie Ihren Posteingang.';

  @override
  String get str45Yas => 'Usia 45+';

  @override
  String get bakiyeniziTakipEdinVe =>
      'Lacak saldo Anda dan kelola permintaan pembayaran Anda.';

  @override
  String get kapagiDegistir => 'Ganti Penutup';

  @override
  String appleGirisHatasiE1(Object e) {
    return 'Kesalahan Masuk Apple: $e';
  }

  @override
  String errorSavingCompleteProfile(Object e) {
    return 'Terjadi kesalahan saat menyimpan profil lengkap: $e';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningAuthscreen =>
      '🎨 [DIAGNOSTIK] ProfileCheckWrapper -> Mengembalikan AuthScreen';

  @override
  String get abonelereOzelAvantajlar => 'Keuntungan Khusus untuk Pelanggan:';

  @override
  String get cinsiyetDagilimi => 'DISTRIBUSI GENDER';

  @override
  String get yorumlardaVeProfildeParlayan =>
      '💎 Lencana Bos Spesial yang bersinar di komentar dan profil';

  @override
  String playerDisposeHatasiE(Object e) {
    return 'Kesalahan pembuangan pemain: $e';
  }

  @override
  String get youCanCreateReading =>
      'Anda dapat membuat daftar bacaan dari profil Anda atau bagian Jelajahi. Bangun koleksi bertema untuk dibagikan dengan pengguna lain (misalnya,';

  @override
  String editorYuklemeHatasiE(Object e) {
    return 'Kesalahan memuat editor: $e';
  }

  @override
  String get yazarStudyosu => 'Studio Penulis';

  @override
  String get verilerinizinNasilIslendigiHakkinda =>
      'Pelajari tentang bagaimana data Anda diproses.';

  @override
  String get yoneticiPaneliCodex => 'Panel Admin - Kodeks';

  @override
  String get aliciBulunamadi => 'Pembeli tidak ditemukan';

  @override
  String get buHikayeyiVeDiger =>
      'Untuk membaca cerita ini dan bab lainnya, silakan masuk ke akun Codex Anda.';

  @override
  String get hikayeSayfasindaki => '👑 Di halaman cerita';

  @override
  String get epostaniziDogrulayin => 'Verifikasi Email Anda';

  @override
  String get yanitAlinamadi => 'Tidak ada tanggapan yang diterima.';

  @override
  String paylasimHatasiE(Object e) {
    return 'Kesalahan berbagi: $e';
  }

  @override
  String get abonelikAyarlariniYonet => 'Kelola Pengaturan Langganan';

  @override
  String bolumI1(Object i) {
    return 'Bagian $i+1';
  }

  @override
  String get sohbetMotoruBaslatilamadiLutfen =>
      'Mesin obrolan gagal dihidupkan. Silakan coba lagi dengan menutup dan membuka aplikasi.';

  @override
  String
      profilecheckwrapperDebugProviderdatacurrentuserproviderdatamappPprovideridtolist(
          Object currentUser) {
    return '🔍 Debug ProfileCheckWrapper: providerData=$currentUser?.providerData.map((p) => p.providerId).toList()';
  }

  @override
  String get codexPremiumAylikAbonelik =>
      'Codex Premium memberikan manfaat berikut dengan langganan bulanan:\\n\\n• Pengalaman bebas iklan\\n• 45 Koin Codex setiap bulan\\n• Lencana premium khusus di profil dan komentar Anda\\n\\nLangganan dikelola melalui Google Play.';

  @override
  String get emailDeVerificacoReenviado =>
      'Verifikasi email kembali. Verifikasikan rahasia entri Anda.';

  @override
  String get francais => 'frençais';

  @override
  String get yetersizCodexCoinBakiyesi => 'Saldo Codex Coin tidak mencukupi.';

  @override
  String get bolumdekiDigerOkurlar => 'Pembaca Lain di Bagian ini';

  @override
  String get kategorisiz => 'Tidak dikategorikan';

  @override
  String get yasGruplari => 'KELOMPOK USIA';

  @override
  String get monthlySubscriptionFeeCodex =>
      'Biaya Berlangganan Bulanan (Codex Coin):';

  @override
  String get isaret => 'tanda tangan';

  @override
  String get parazitFiltresi => 'Penyaring Kebisingan';

  @override
  String paragrafIndex1(int index) {
    return 'Paragraf #$index';
  }

  @override
  String get wennSieDieEmail =>
      'Jika E-Mail tidak masuk ke dalam Postegang, Anda akan terkirim **Spam/Junk-Ordner**.';

  @override
  String get dengeliAkis => '🟢 Aliran Seimbang';

  @override
  String get okumaEkranindaBirMetin =>
      'Di layar membaca, pilih sepotong teks dengan menekannya lama, lalu';

  @override
  String get hikayeDetaySayfasindakiIndirme =>
      'Anda dapat menyimpan cerita ke perangkat Anda dengan mengklik tombol unduh di halaman detail cerita. Cerita yang diunduh dapat dibaca tanpa koneksi internet. Anda dapat mengakses semua cerita yang telah Anda unduh dari tab Perpustakaan > Unduhan.';

  @override
  String takipAkisiHatasiE(Object e) {
    return 'Ikuti Kesalahan Aliran: $e';
  }

  @override
  String get durumuAnalizEdipNeden =>
      'Saya menganalisis situasinya dan mencoba memahami alasannya';

  @override
  String get ilkYorumuSenYaz => 'Jadilah yang pertama berkomentar! ✨';

  @override
  String get erisimi => 'akses';

  @override
  String get codexcoins => 'codexCoins';

  @override
  String authDurumuKontrolHatasi(Object e) {
    return 'Kesalahan pemeriksaan status autentikasi: $e';
  }

  @override
  String get eBasin => 'Tekan .';

  @override
  String get kaydetVeUygula => 'SIMPAN DAN BERLAKU';

  @override
  String commentcountYorum(Object comentarioContar, Object commentCount) {
    return '$commentCount Komentar';
  }

  @override
  String get biyografiHakkimda => 'Biografi / Tentang Saya';

  @override
  String get kararlilikVeGuc => 'Tekad dan kekuatan';

  @override
  String get hikayeyiErkenAsamadaDestekle =>
      'Dukung ceritanya sejak awal dan dapatkan hak istimewa!';

  @override
  String get characteranalysis => 'Analisis karakter';

  @override
  String get edebiEstetikYaziTipleri => 'Font Sastra & Estetika';

  @override
  String paragraphsidxviews(Object idx) {
    return 'paragraf.$idx.tampilan';
  }

  @override
  String averagereadingtimeminutestostringasfixed1DakikaKullanici(
      Object averageReadingTimeMinutes) {
    return '$averageReadingTimeMinutes.toStringAsFixed(1) Menit / Pengguna';
  }

  @override
  String get ispanyolcaEspaol => '🇪🇪 Spanyol (Español)';

  @override
  String get pasif => 'PASIF';

  @override
  String get studyodanCik => 'Keluar dari Studio?';

  @override
  String get hedefKitleyiSecin => 'Pilih audiens target';

  @override
  String get yuzlesirimDogrudanKonusurum =>
      'Saya menghadapi, saya berbicara secara langsung';

  @override
  String selectedcategorystorieslengthSonuc(
      Object selectedCategory, Object stories) {
    return '$selectedCategory ($selectedCategory.hasil panjang)';
  }

  @override
  String get takipEdiliyor => 'DIIKUTI';

  @override
  String get premiumAvantajlari => 'Manfaat Premi';

  @override
  String get isaretledigimizYerlereDokunarakHemen =>
      'Anda dapat segera mulai menulis dengan menyentuh tempat yang kami tandai!';

  @override
  String get isminiSuAnGeri =>
      'Anda bisa mendapatkan nama Anda kembali sekarang.';

  @override
  String formatcountlikesBegeni(Object formatCount) {
    return '$formatCount(suka) Suka';
  }

  @override
  String get henuzYeniBirAktivite => 'Belum ada aktivitas baru.';

  @override
  String get str3544Yas => '35 - 44 Tahun';

  @override
  String get francais1 => '🇫🇷Français';

  @override
  String get bolumleriniziDuzenliAraliklarlaYayinlamak =>
      'Menerbitkan bab Anda secara teratur dan menanggapi komentar pembaca akan meningkatkan tingkat penemuan cerita Anda sebesar 60%.';

  @override
  String get gecersizDugum => 'Node Tidak Valid!';

  @override
  String get okuyucuSayfasi => 'Halaman Pembaca';

  @override
  String cacheClearallErrorE(Object e) {
    return '❌ Hapus cache Semua kesalahan: $e';
  }

  @override
  String get isprofilesetupdone => 'adalahProfileSetupDone';

  @override
  String get kategoriyiYenidenAdlandir => 'Ganti Nama Kategori';

  @override
  String get dogrulamaEpostasiTekrarGonder => 'Kirim Ulang Email Verifikasi';

  @override
  String get authorispremium => 'penulisIsPremium';

  @override
  String get llBeDirectedTo => 'akan diarahkan ke Toko Koin.';

  @override
  String get yoneticiPaneliYalnizcaSistem =>
      'Panel admin hanya tersedia untuk administrator sistem. Anda tidak memiliki izin untuk mengakses halaman ini.';

  @override
  String kullaniciPostlariGetirmeHatasi(Object e) {
    return 'Kesalahan Saat Mengambil Postingan Pengguna: $e';
  }

  @override
  String diffindays365YilOnce(Object diff) {
    return '$diff.dalam hari ~/ 365 tahun yang lalu';
  }

  @override
  String get paragraphindex => 'paragrafIndeks';

  @override
  String get yeniPaketEkle => 'Tambahkan Paket Baru';

  @override
  String get coin => 'Koin';

  @override
  String get hikayelerinEnCarpiciAlintilarini =>
      'Tonton & dengarkan kutipan paling mencolok dan cuplikan audio dari cerita dalam format gulungan.';

  @override
  String authornameYeniBirHikaye(Object authorName, Object storyTitle) {
    return '$authorName menerbitkan cerita baru: $authorName';
  }

  @override
  String get buycoins => 'membeli Koin';

  @override
  String get henriFrancais => 'Henri (Perancis)';

  @override
  String get sistemYonetimDenetlemeIstasyonu =>
      'Manajemen Sistem & Stasiun Kontrol';

  @override
  String get hikayeBulunamadi => 'Tidak ada cerita yang ditemukan.';

  @override
  String get italyancaIt => 'Italia (IT)';

  @override
  String revenueTipYourConversion(Object conversionRate) {
    return 'Tip Pendapatan: Tingkat konversi Anda adalah $conversionRate.toStringAsFixed(1)%! Pertimbangkan untuk menyesuaikan harga chapter dari 5 menjadi 8 Koin untuk meningkatkan laba bersih hampir 60%.';
  }

  @override
  String get karakterAdiYazipEnter => 'Ketik nama karakter dan Enter';

  @override
  String get arapca => 'Arab Saudi (العربية)';

  @override
  String tumBolumleriPriceCoin(Object price) {
    return 'Apakah Anda ingin membuka kunci semua bab dengan koin $price? (Diskon 20%!)';
  }

  @override
  String get yazarlikStudyosuCodex => 'Studio Penulisan - Kodeks';

  @override
  String sifreOlusturulamadiE(Object e) {
    return 'Tidak dapat membuat kata sandi: $e';
  }

  @override
  String chapterpriceCoinBolum(Object chapterPrecio, Object chapterPrezzo,
      Object chapterPrice, Object chapterPrix) {
    return '$chapterPrice Koin / Bab';
  }

  @override
  String get bildirimlerCodex => 'Pemberitahuan - Kodeks';

  @override
  String get okumaModuTercihi => 'PREFERENSI MODE MEMBACA';

  @override
  String get ilkBolumeTiklaVe =>
      'Klik pada bab pertama dan mulailah menceritakan kisah Anda.';

  @override
  String get istatistik => 'STATISTIK';

  @override
  String get suresiDoldu => 'KEDALUWARSA';

  @override
  String get epostaGonder => 'Kirim Email';

  @override
  String get newProfileFrameUnlocked => 'Bingkai profil baru tidak terkunci!';

  @override
  String get coinMagazasiCodex => 'Toko Koin - Kodeks';

  @override
  String selectedcollectionslengthKoleksiyonaEklendi(
      Object selectedCollections) {
    return '$selectedCollections.length ditambahkan ke koleksi';
  }

  @override
  String get sistemDuyurusu => 'Pengumuman Sistem';

  @override
  String get hikayeOzeti => 'RINGKASAN CERITA';

  @override
  String get spirituel => 'rohani';

  @override
  String get herAyHesabinizaOtomatik =>
      '45 Koin Codex secara otomatis ditambahkan ke akun Anda setiap bulan.';

  @override
  String get henuzCody => 'Cody belum';

  @override
  String get sagUstMenudekiCekmece => 'Dari menu laci di menu kanan atas';

  @override
  String get oGeceSokakLambalari =>
      'Lampu jalan tidak pernah padam malam itu. Tapi kegelapan lebih tajam dari sebelumnya. Aku tidak tahu apa yang menungguku...';

  @override
  String get ingilizceEnglish => '🇮🇧 Bahasa Inggris';

  @override
  String get goToProfileSettings1 =>
      'Buka Profil > Pengaturan > Manajemen Akun untuk menghapus akun Anda secara permanen. Verifikasi kata sandi diperlukan. Tindakan ini tidak dapat dibatalkan dan akan menghapus semua cerita, komentar, dan data Anda secara permanen.';

  @override
  String get birDildeYazinTek =>
      'Tulis dalam satu bahasa dan itu akan otomatis diterjemahkan ke semua bahasa dengan satu klik.';

  @override
  String get yourPremiumMembershipIs => 'Keanggotaan premium Anda aktif!';

  @override
  String
      diagnosticProfilecheckwrapperbuildUseruseruidisprofileloadedisprofileloaded(
          Object isProfileLoaded, Object user, Object usuario, Object utente) {
    return '🎨 [DIAGNOSTIK] ProfileCheckWrapper.build: pengguna=$user?.uid, _isProfileLoaded=$user';
  }

  @override
  String profilResmiSecmeHatasi(Object e) {
    return 'Kesalahan pemilihan gambar profil: $e';
  }

  @override
  String get editorunSeckileri => 'Pilihan Editor';

  @override
  String get begeniOrani => 'Suka Nilai';

  @override
  String get someChaptersInOriginal =>
      'Beberapa bab dalam cerita seri Asli mungkin dikunci. Anda dapat membukanya dengan mengeluarkan koin. Saat Anda mengetuk bab yang terkunci, jumlah koin yang diperlukan akan ditampilkan. Jika tidak';

  @override
  String get kaderiniSec => 'PILIH TAKDIR ANDA';

  @override
  String bildirimKaydetmeHatasiE(Object e) {
    return 'Kesalahan penyimpanan notifikasi: $e';
  }

  @override
  String get yazarBulunamadi => 'Penulis tidak ditemukan.';

  @override
  String get diplomatikBirSekildeCozum =>
      'Saya akan mencari solusinya secara diplomatis';

  @override
  String userProfileSyncError(Object e) {
    return '❌ Kesalahan sinkronisasi profil pengguna: $e';
  }

  @override
  String get hizliEmojiEkle => 'Tambahkan Emoji Cepat:';

  @override
  String get latestversion => 'Versi terbaru';

  @override
  String get buKanalUygulamaIci =>
      'Saluran ini untuk peringatan dalam aplikasi.';

  @override
  String get kilicDogrudanVeGuclu => 'Pedang — langsung dan kuat';

  @override
  String errorLoadingUserProfile(Object e) {
    return '❌ Kesalahan saat memuat profil pengguna: $e';
  }

  @override
  String get suresiz => 'Tanpa batas waktu';

  @override
  String get duyurular => 'PENGUMUMAN';

  @override
  String get bilinmeyenYazar => 'Penulis Tidak Dikenal';

  @override
  String get profilSayfanizdanVeyaKesfet =>
      'Anda dapat membuat daftar bacaan dari halaman profil Anda atau bagian Jelajahi. Anda dapat menyiapkan daftar tematik dan membaginya dengan pengguna lain (mis.';

  @override
  String get gizliSehir => 'Kota Rahasia';

  @override
  String get toUpdateYourUsername =>
      'untuk memperbarui nama pengguna, bio, foto profil, dan gambar sampul Anda.';

  @override
  String calculatedpriceperchapterwithdiscountCoin(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount Koin';
  }

  @override
  String get agaclarinArasindanGelenTuhaf =>
      'Suara-suara aneh yang datang dari pepohonan membuat Anda takut. Apa yang akan kamu lakukan?';

  @override
  String get kesfetCodex => 'Temukan - Kodeks';

  @override
  String get cevriliyor => 'Menerjemahkan...';

  @override
  String rawcoinsearnedCoins(Object rawCoins, Object rawCoinsEarned,
      Object rawCoinsMoedas, Object rawCoinsVerdiente) {
    return '$rawCoinsEarned Koin';
  }

  @override
  String fiyatCurrencysym1(String currencySym) {
    return 'Harga ($currencySym)';
  }

  @override
  String get grossCoins => 'koin kotor';

  @override
  String get linkDeRedefinicoEnviado =>
      'Tautan definisi ulang dikirim ke email. Verifikasi atau spam.';

  @override
  String get sevdikleriyleHuzurluBirYasamla =>
      'Kehidupan yang damai bersama orang-orang terkasih';

  @override
  String get immersifKaydirma => 'Pergeseran yang Mendalam';

  @override
  String get platformPayi30 => 'Pangsa Platform (30%)';

  @override
  String vcurrentversionVlatestversion(
      String currentVersion, String latestVersion) {
    return 'v$currentVersion → v$currentVersion';
  }

  @override
  String l10nfirstappearanceFirstappearance(
      Object firstAppearance, Object l10n) {
    return '$l10n.Penampilan pertama: $l10n';
  }

  @override
  String get issizSahil => 'Pantai Sepi';

  @override
  String profilepiccurrentuserid(Object currentUserId) {
    return 'profil_pic_$currentUserId';
  }

  @override
  String get kagit => '📄 Kertas';

  @override
  String get ozetHizliAksiyon => 'Ringkasan & Tindakan Cepat';

  @override
  String get profilEkraninizda => 'Di layar profil Anda';

  @override
  String get enCokBegeniAlan => 'PENULIS YANG PALING DISUKAI';

  @override
  String hivecacheservicekeyprofilecurrentuserid(
      Object HiveCacheService, Object currentUserId) {
    return '$HiveCacheService.profil kunci$HiveCacheService';
  }

  @override
  String get topluMesaj => 'Pesan Massal';

  @override
  String get ask => '#cinta';

  @override
  String titleYonetCodex(Object title, Object titolo) {
    return '$title - Kelola - Codex';
  }

  @override
  String get silindi => ']!) (Dihapus)';

  @override
  String get etkilesim => 'INTERAKSI';

  @override
  String valtrimKesfetCodex(Object val) {
    return '$val.trim() - Temukan - Codex';
  }

  @override
  String get matchprofile => 'profil pertandingan';

  @override
  String get yayinlanmisBirHikayenizBulunmuyor =>
      'Anda tidak memiliki cerita yang dipublikasikan. Cody juga mandiri';

  @override
  String get butonunuKullanarakDilediginizYazari =>
      'Anda dapat mengundang penulis mana pun yang Anda inginkan dengan menggunakan tombol.';

  @override
  String get platformOzeti => 'RINGKASAN PLATFORM';

  @override
  String get sessizOkumaOdasiSilent => 'Ruang Baca Senyap (Ruang Senyap)';

  @override
  String merhabaBenCharacternameBu(Object characterName) {
    return 'Halo, saya $characterName. Ini suaraku.';
  }

  @override
  String get profilAyarlarDilBolumunden =>
      'Anda dapat mengubah bahasa aplikasi antara Turki, Inggris, atau bahasa lain yang didukung di bagian Profil > Pengaturan > Bahasa.';

  @override
  String get kesifAkisi => 'Aliran Penemuan';

  @override
  String get str14GunlukOkumaGrafigi => 'Bagan Bacaan 14 Hari';

  @override
  String get marsGunlukleri => 'Kronik Mars';

  @override
  String get ruscaRu => 'Rusia (RU)';

  @override
  String get str2534Yas => '25 - 34 Tahun';

  @override
  String get sikSorulanSorular => 'Pertanyaan yang Sering Diajukan';

  @override
  String get sicakKumlarVeUcsuz =>
      'Pasir hangat dan laut tak berujung... Ada siluet di cakrawala.';

  @override
  String get toplamOkunma => 'Jumlah Bacaan';

  @override
  String genderprofiledata(Object profileData) {
    return '- jenis kelamin=$profileData![';
  }

  @override
  String get yazaraAboneOlabilmekIcin =>
      'Untuk berlangganan penulis, silakan berlangganan melalui aplikasi seluler Codex.';

  @override
  String get tiktokKullaniciAdi => 'Nama Pengguna TikTok';

  @override
  String get kapali => 'Tertutup';

  @override
  String get kapakResmiIcin169 =>
      'Untuk gambar sampul, disarankan memilih gambar beresolusi tinggi dengan rasio 16:9 (Layar Lebar) (Contoh: 1920x1080px).';

  @override
  String get emelKadin => 'Emel (Wanita)';

  @override
  String get esyazar => 'Rekan Penulis';

  @override
  String get profilepic => 'profilFoto';

  @override
  String failedToUpdateUser(Object e) {
    return 'Gagal memperbarui penghitung pengguna di CompleteProfileScreen: $e';
  }

  @override
  String get onYourProfileScreen => 'Di layar profil Anda, ketuk';

  @override
  String akisOnerisiOkurlarinCompletionrate(
      Object completion,
      Object completionPercentuale,
      Object completionRate,
      Object completionTasa,
      Object completionTaux,
      Object completionTaxa) {
    return 'Rekomendasi Streaming: %$completionRate pembaca membaca buku sampai akhir. Anda dapat memperkuat tingkat cliffhanger (elemen rasa ingin tahu) di bab-bab pertama.';
  }

  @override
  String get yeniEklenenler => 'Baru Ditambahkan';

  @override
  String get insiraSeuEmailPara =>
      'Masukkan email Anda untuk menerima tautan definisi ulang.';

  @override
  String get authorsCanConvertA =>
      'Penulis dapat mengubah sebagian pendapatan koin dari chapter mereka yang terkunci menjadi uang sungguhan. Di layar Dompet, Anda dapat melihat penghasilan kotor, potongan pajak, dan penghasilan bersih. Setelah Anda mencapai ambang minimum, Anda dapat mengajukan permintaan penarikan.';

  @override
  String get enCokYorumAlan => 'PENULIS DENGAN KOMENTAR TERBANYAK';

  @override
  String get abonelik => 'BERLANGGANAN';

  @override
  String get tekrarGonderSecondss => 'Kirim ulang (detik)';

  @override
  String get appleAppStoreGuvenli =>
      'Pembayaran Aman Apple App Store (StoreKit)';

  @override
  String get cince => 'CNY Cina (中文)';

  @override
  String tebriklerWidgetstorytitleHikayesininResmi(Object widget) {
    return 'Selamat! Anda telah menjadi Angel Investor resmi $widget.storyTitle!';
  }

  @override
  String get okumakIcinGirisYapin => 'Masuk untuk Membaca';

  @override
  String get yayindanAl => 'Ambil';

  @override
  String get oglu => 'nak';

  @override
  String get stratejikOyunlarOynarim => 'Saya memainkan permainan strategis';

  @override
  String tokenHatasiE(Object e) {
    return 'Kesalahan token: $e';
  }

  @override
  String coins(Object coins, Object moedas, Object monedas, Object monete) {
    return '$coins';
  }

  @override
  String get herKarakterIcinFarkli =>
      'Pilih suara yang berbeda untuk setiap karakter. Selama pembacaan TTS, dialog akan otomatis terbaca dengan suara yang dipasangkan.';

  @override
  String get kizi => 'putri';

  @override
  String get hazirDegradeTemalari => 'Tema Gradien Siap';

  @override
  String paragraphslengthParagraf(Object paragraphs) {
    return '$paragraphs.panjang paragraf';
  }

  @override
  String kutuphaneIslemiHatasiE(Object e) {
    return 'Kesalahan pengoperasian perpustakaan: $e';
  }

  @override
  String get ayarlarCodex => 'Pengaturan - Kodeks';

  @override
  String get eYukselterekNetGelirinizi =>
      'Tingkatkan pendapatan bersih Anda sebesar 60% dengan meningkatkan';

  @override
  String get telifSecin => 'Pilih hak cipta';

  @override
  String get anaKategori => 'Kategori Utama';

  @override
  String l10nmarathonwords(Object l10n) {
    return '$l10n.marathonKata-kata';
  }

  @override
  String get ornekYeniBolumlere1 =>
      'Contoh: Akses awal 1 minggu ke episode baru, hak untuk memberi nama karakter...';

  @override
  String kurCekmeHatasiE(Object e) {
    return 'Kesalahan penarikan nilai tukar: $e';
  }

  @override
  String platformHatasiMuzikE(Object e) {
    return 'Kesalahan platform (musik): $e';
  }

  @override
  String get profilecheckwrapperInitializationTimedOut =>
      '⏳ ProfileCheckWrapper: waktu inisialisasi habis setelah 15 detik';

  @override
  String get seceneginiKullaninEngellediginizKullanicilar =>
      'Gunakan opsi tersebut. Pengguna yang Anda blokir dapat dikelola di Pengaturan > Pengguna yang Diblokir.';

  @override
  String get okunmaOrani => 'Tingkat Baca';

  @override
  String get brutKazanc => 'Pendapatan Kotor';

  @override
  String get amerikaBirlesikDevletleri => 'Amerika Serikat';

  @override
  String get kullaniciAdinizi2Haftada =>
      'Anda dapat mengubah nama pengguna Anda setiap 2 minggu. Anda bisa mendapatkan kembali nama lama Anda dalam waktu 2 minggu.';

  @override
  String get cormorantGaramond => 'Burung Kormoran Garamond';

  @override
  String bildirimServisiHatasiE(Object e) {
    return 'Kesalahan layanan notifikasi: $e';
  }

  @override
  String get epostaBasariylaDogrulandi => 'Email berhasil diverifikasi!';

  @override
  String get kufur2 => 'sumpah serapah2';

  @override
  String get telifHakki => 'HAK CIPTA';

  @override
  String get konumSehir => 'Lokasi / Kota';

  @override
  String get gorselYuklenemedi => 'Gambar Gagal Dimuat';

  @override
  String get henuzYayinlanmisVeyaKayitli =>
      'Belum ada episode yang dirilis atau direkam';

  @override
  String completeprofilescreenCheckRequirementsFailed(Object e) {
    return '⏳ CompleteProfileScreen: persyaratan pemeriksaan gagal atau waktu habis: $e';
  }

  @override
  String get tartismalarCodex => 'Diskusi - Kodeks';

  @override
  String get yazarlikAraclari => 'ALAT MENULIS';

  @override
  String get kapi => 'pintu';

  @override
  String get birArkadasinSeniHayal =>
      'Seorang teman mengecewakanmu. Apa pun yang kamu lakukan?';

  @override
  String get okurunSecimineGoreVaracagi =>
      'Tulis 2 akhiran yang berbeda tergantung pilihan pembaca.';

  @override
  String get coinSales => 'Koin & Penjualan';

  @override
  String get ucretsizEser => 'Pekerjaan Gratis';

  @override
  String hataOlustuE1(Object e) {
    return 'Terjadi kesalahan: $e';
  }

  @override
  String get dahaSonraTekrarGorusmek => 'Sampai jumpa lagi nanti! 👋';

  @override
  String get iletisim => 'Kontak';

  @override
  String fotografYuklemeHatasiE(Object e) {
    return 'Kesalahan pengunggahan foto: $e';
  }

  @override
  String get telifHakkiLisansi => 'Lisensi Hak Cipta';

  @override
  String get muzikBittiVeDurdu => 'Musik berakhir dan berhenti.';

  @override
  String get altMenudeki => 'Di submenu';

  @override
  String heropremiumstoryid(Object historia, Object storia, Object story) {
    return 'hero_premium_$story.id';
  }

  @override
  String get linkZumZurucksetzenAn =>
      'Tautan zum Zurücksetzen ke email gesendet. Bitte Spam-Ordner prüfen.';

  @override
  String get bilinmeyenKullanici => 'Pengguna Tidak Dikenal';

  @override
  String get seninleEtkilesimeGecti => 'berinteraksi dengan Anda';

  @override
  String tarihformatdatedata1(Object formatDate) {
    return 'TANGGAL: $formatDate(data[';
  }

  @override
  String get str1317Yas => '13 - 17 Tahun';

  @override
  String get butonunaTiklayarakHikayeyiKutuphanenize =>
      'Anda dapat menambahkan cerita ke perpustakaan Anda dengan mengklik tombol. Perpustakaan Anda terdiri dari dua bagian: Daftar Bacaan (cerita yang Anda simpan) dan Unduhan (cerita yang Anda unduh untuk dibaca secara offline).';

  @override
  String get paraCekmeTalepleri => 'Permintaan Penarikan';

  @override
  String get silver1 => 'Perak';

  @override
  String get basliksiz => 'TANPA JUDUL';

  @override
  String get enCokBegenilenler => 'PALING SUKA';

  @override
  String magazaHatasiResponseerror(Object response) {
    return 'Kesalahan penyimpanan: $response.error';
  }

  @override
  String get tanitimlar => '🎬 Promosi';

  @override
  String get ortakYazarAraEkle => 'Cari & Tambahkan Rekan Penulis';

  @override
  String get yazarlikStudyosu => 'Studio Penulisan';

  @override
  String get durumuDiplomatikCozmeyeCalisirim =>
      'Saya akan mencoba menyelesaikan situasi ini secara diplomatis.';

  @override
  String get ozelLinkBasligi => 'Judul Tautan Khusus';

  @override
  String get okuyucuReaksiyonlariDuygu => 'REAKSI PEMBACA (EMOSI)';

  @override
  String profileInitErrorE(Object e) {
    return 'Kesalahan init profil: $e';
  }

  @override
  String get sponsorlukIslemiTamamlanamadiYetersiz =>
      'Proses sponsorship tidak dapat diselesaikan. Dana mungkin tidak mencukupi.';

  @override
  String get hikayeyiYayinla => 'Publikasikan Ceritanya';

  @override
  String durdurmaHatasiE(Object e) {
    return 'Kesalahan berhenti: $e';
  }

  @override
  String get yazarTavsiyesi => 'Rekomendasi Penulis';

  @override
  String get henuzBirOrtakYazar => 'Belum ada rekan penulis yang ditambahkan.';

  @override
  String get abonelikAppStoreUzerinden =>
      'Langganan dikelola melalui App Store. Ini akan diperpanjang secara otomatis kecuali dibatalkan setidaknya 24 jam sebelum tanggal kedaluwarsa.';

  @override
  String get maraton => 'maraton';

  @override
  String get characterdescription => 'Deskripsi karakter';

  @override
  String get karakterEskiSatoyaGirmeli =>
      'Haruskah karakter tersebut memasuki kastil lama atau melarikan diri ke hutan?';

  @override
  String get ilkMesajiGondererekSohbeti =>
      'Mulailah percakapan dengan mengirimkan pesan pertama!';

  @override
  String get uykudanOnceSurukleyiciGizem =>
      'Kisah misteri & thriller yang mendalam sebelum tidur';

  @override
  String get yayinlananHikayeler => 'Cerita yang Diterbitkan';

  @override
  String get newprofileimage => 'Gambar Profil baru';

  @override
  String adimcurrentstep13(Object currentStep) {
    return 'Langkah $currentStep + 1/3';
  }

  @override
  String get seceneginiKullaninAlintinizHikaye =>
      'Gunakan opsi tersebut. Kutipan Anda akan dibuat sebagai visual penuh gaya dengan sampul cerita dan Anda dapat membagikannya di media sosial.';

  @override
  String get cokDilliDuyuruSistemi => 'Sistem Pengumuman Multibahasa';

  @override
  String get okumaDeneyiminiziBirUst =>
      'Tingkatkan pengalaman membaca Anda ke level berikutnya';

  @override
  String storiesHikayefmtfollowersTakipci(Object fmt, Object stories) {
    return '$stories Cerita • $stories(pengikut) Pengikut';
  }

  @override
  String get hizliAtlanan => '⚡ Lewati Cepat';

  @override
  String get profilCodex => 'Profil - Kodeks';

  @override
  String get estetikOkumaTemalariPastel => 'Tema Bacaan Estetika & Mode Pastel';

  @override
  String usernameprofiledata(Object profileData) {
    return '- nama pengguna=$profileData![';
  }

  @override
  String get eserUcretlendirmeAyarlari => 'Pengaturan Harga Pekerjaan';

  @override
  String get askinBinbirTonu => 'Seribu Nuansa Cinta';

  @override
  String get fransizcaFr => 'Perancis (FR)';

  @override
  String get kaldir => 'Hapus';

  @override
  String selectedlanguageVitrindekiKitapSayisi(String lang, int count) {
    return '[$lang] Etalase: $lang / 5';
  }

  @override
  String get premiumprovider => 'Penyedia premium';

  @override
  String get secenekA => 'Opsi A';

  @override
  String get incele => 'Ulasan';

  @override
  String get enviamosUmLinkDe =>
      'Kirimkan tautan verifikasi ke email. Verifikasikan caixa de entrada (dan pasta de spam) dan klik no link.';

  @override
  String get tartismalarToplulukUyelerininHikayeler =>
      'Diskusi adalah area forum dimana anggota komunitas dapat memposting tentang cerita atau topik umum. Anda dapat membuat postingan, mengomentari, menyukai, dan bergabung dengan postingan orang lain.';

  @override
  String get haftaninEnIyileri => 'TERBAIK MINGGU INI';

  @override
  String get acikTema => 'Buka Tema';

  @override
  String get turkiye => 'Turki';

  @override
  String get sesli => 'KERAS';

  @override
  String get tuzagaDustugunuSanmistinAma =>
      'Anda mengira Anda terjebak, tetapi Anda menemukan diri Anda berada di kota bawah tanah yang maju...';

  @override
  String get ispremiumonly => 'adalah Premium Saja';

  @override
  String get enAktifAksam => 'Paling Aktif: Sore';

  @override
  String get gezinmekIcinYonTuslari => 'Tombol Panah / Spasi untuk Menavigasi';

  @override
  String get narrationBasariylaYuklendi => 'Narasi berhasil diunggah!';

  @override
  String userprofilescurrentuseriddatetimenowmillisecondssinceepochjpg(
      Object DateTime, Object currentUserId_) {
    return 'user_profiles/$currentUserId_$currentUserId_.now().milidetikSejakEpoch.jpg';
  }

  @override
  String gorselSecmeHatasiE(Object e) {
    return 'Kesalahan pemilihan gambar: $e';
  }

  @override
  String get topluSistemMesaji1 => 'PESAN SISTEM MASSAL';

  @override
  String paragraphslastactiveparagraphdropoffs(Object lastActiveParagraph) {
    return 'paragraf.$lastActiveParagraph.dropOff';
  }

  @override
  String get zamanyolculugu => 'Perjalanan Waktu';

  @override
  String configDinlemeHatasiE(Object e) {
    return 'Kesalahan mendengarkan konfigurasi: $e';
  }

  @override
  String markerEklendiformattimerecordingseconds(Object formatTime) {
    return 'Penanda ditambahkan: $formatTime(_recordingSeconds)';
  }

  @override
  String get diagnosticProfilecheckwrapperReturningLoading =>
      '🎨 [DIAGNOSTIK] ProfileCheckWrapper -> Mengembalikan Loading Scaffold';

  @override
  String get kullaniciDilDagilimi => '🌐 DISTRIBUSI BAHASA PENGGUNA';

  @override
  String get hikayeninBirSonrakiBolumunde =>
      'Apa yang terjadi selanjutnya dalam cerita tersebut?';

  @override
  String get yazarAbonelikSistemineKatilip =>
      'Anda dapat bergabung dengan sistem berlangganan penulis dan mengirimkan aplikasi Anda untuk mendapatkan dukungan dari pembaca Anda. Permohonan Anda akan ditinjau oleh administrator.';

  @override
  String get bagimsizCody => 'Cody Independen';

  @override
  String konumHatasiE(Object e) {
    return 'Kesalahan lokasi: $e';
  }

  @override
  String get isiHaritasiIcinHenuz =>
      'Belum ada bagian yang dipublikasikan untuk peta panas.';

  @override
  String get sifreSifirlamaBaglantisiEmail =>
      'Tautan pengaturan ulang kata sandi telah dikirim ke email. Periksa kotak masuk dan folder spam Anda.';

  @override
  String get yazmayaDevamEtmekIcin => 'Klik untuk melanjutkan menulis';

  @override
  String get yorumunuBegendi => 'menyukai komentar Anda.';

  @override
  String get studyoAraclari => 'Alat Studio';

  @override
  String get karanlikYaklasiyorHazirlikliOlmalisin =>
      'Kegelapan akan datang, Anda harus bersiap.';

  @override
  String get turkce => '🇹🇷 Turki';

  @override
  String get yeniKoleksiyonOlustur => 'Buat Koleksi Baru';

  @override
  String get tebriklerOrmaninDerinliklerindeKayip =>
      'Selamat! Anda menemukan harta karun yang hilang jauh di dalam hutan dan menjadi kaya.';

  @override
  String get yazarAbonesi => 'PELANGGAN PENULIS';

  @override
  String get engellemekIstediginizKullanicininProfil =>
      'Buka halaman profil pengguna yang ingin Anda blokir dan dari menu';

  @override
  String get ozelLinkUrl => 'URL Tautan Khusus';

  @override
  String kutuphaneKontrolHatasiE(Object e) {
    return 'Kesalahan pemeriksaan perpustakaan: $e';
  }

  @override
  String get str1Bolum1 => 'Bagian 1';

  @override
  String get firebaseBaslatilamadiAuthAtlaniyor =>
      'Gagal menginisialisasi Firebase - Melewatkan Auth';

  @override
  String gonderiniAlintiladiContent(Object content) {
    return '] mengutip postingan Anda: $content';
  }

  @override
  String get arabulucuHerkesMutluOlsun =>
      'Mediator — semoga semua orang bahagia';

  @override
  String get turkceAhmetemel => 'Turki (Ahmet/Emel)';

  @override
  String get codexKullanimKosullariVe =>
      'Ketentuan penggunaan Codex dan pedoman komunitas.';

  @override
  String get coinGelir => 'Koin & Pendapatan';

  @override
  String get devamEtmekIcinRecord => 'Rekam\\untuk melanjutkan.';

  @override
  String get hazirlaniyor => 'Bersiap...';

  @override
  String get moderasyonBasvuru => 'MODERASI & APLIKASI';

  @override
  String get codexAiLetsYou =>
      'Codex AI memungkinkan Anda mengobrol dengan karakter cerita menggunakan kecerdasan buatan. Model AI (Codex AI 2B) berjalan sepenuhnya di perangkat Anda, tidak memerlukan internet, dan data Anda tidak pernah keluar dari ponsel Anda. Akses obrolan karakter dari halaman detail cerita.';

  @override
  String get iniKesfet => 'Temukan';

  @override
  String get platformIstatistikleri => 'Statistik Platform';

  @override
  String get charactername => 'nama karakter';

  @override
  String get hesabiniziKaliciOlarakSilin =>
      'Hapus akun Anda secara permanen. Tindakan ini tidak dapat dibatalkan.';

  @override
  String get sadeceAbonelerIcin => 'Hanya Untuk Pelanggan';

  @override
  String get buyuBilgiGuctur => 'Sihir — pengetahuan adalah kekuatan';

  @override
  String get originalSerisiHikayelerindeBazi =>
      'Beberapa bab dalam cerita seri Asli mungkin dikunci. Anda dapat membuka bagian ini dengan mengeluarkan koin. Saat Anda mengklik bagian yang terkunci, jumlah koin yang diperlukan akan ditampilkan. Jika Anda tidak memiliki cukup dana, kunjungi Coin Store\\';

  @override
  String get ilgiAlanlariTurler => 'Minat & Genre';

  @override
  String get ozelAbonelikSistemiIle =>
      'Mulailah mendapatkan penghasilan dengan sistem berlangganan khusus.';

  @override
  String storytitleCodexIleOlusturuldu(Object storyTitle) {
    return '📖 $storyTitle — Dibuat dengan Codex';
  }

  @override
  String toplamSortedentrieslengthFarkliDil(Object sortedEntries) {
    return 'Total $sortedEntries.panjang Bahasa Berbeda';
  }

  @override
  String get firstappearance => 'Penampilan pertama';

  @override
  String get kalabaliklaraIlhamVerdigini => 'Menginspirasi orang banyak';

  @override
  String get toplamOkunma1 => 'JUMLAH BACA';

  @override
  String get secenekEklenmemisYolKesik =>
      'Tidak Ada Opsi yang Ditambahkan (Jalan Buntu)';

  @override
  String get oGeceSokakLambalari1 =>
      'Lampu jalan tidak pernah padam malam itu. Tapi kegelapan lebih tajam dari sebelumnya.';

  @override
  String get ask1 => 'cinta';

  @override
  String get hikayenizeCarpiciBirIsim =>
      'Berikan cerita Anda nama yang menarik';

  @override
  String usernameIcinOzelMesaj(Object userName) {
    return 'PESAN KHUSUS UNTUK $userName';
  }

  @override
  String get henuzBirBolumYok => 'Belum ada bab';

  @override
  String l10narabic(Object l10n) {
    return '``Arabic`` $l10n';
  }

  @override
  String get mesajlarCodex => 'Pesan - Kodeks';

  @override
  String get kullaniciAdiHandle => 'Nama pengguna (@pegangan)';

  @override
  String get appStoreUzerinden => 'melalui Toko Aplikasi';

  @override
  String get anaKarakterler => 'KARAKTER UTAMA';

  @override
  String selectedgiftcostCoin(Object selectedGift) {
    return '$selectedGift!.koin biaya';
  }

  @override
  String get baslik => 'JUDUL *';

  @override
  String yazarSonrakiBolumuEn(Object poll) {
    return 'Penulis akan menulis bab selanjutnya sesuai dengan opsi dengan suara terbanyak! ($poll.totalVotes suara yang diberikan)';
  }

  @override
  String get efektlerUygulaniyor => 'Efek diterapkan...';

  @override
  String get muzikManuelOlarakDurduruldu => 'Musik dihentikan secara manual.';

  @override
  String get okuyuculariCezbedecekKisaBir =>
      'Tulis deskripsi singkat yang akan menarik pembaca. Ini adalah teks etalase untuk cerita Anda...';

  @override
  String get hikayeTaslagaAlindi => 'Cerita disusun';

  @override
  String hataEmessage(Object e) {
    return 'Kesalahan: $e.pesan';
  }

  @override
  String get motorBaslatilamadi => '(Mesin gagal dihidupkan)';

  @override
  String get icgudumeGuvenirim => 'Saya percaya insting saya';

  @override
  String coincostCoinIleKilidi(Object coinCost) {
    return 'Buka kunci dengan $coinCost Koin';
  }

  @override
  String get kahramaninZihninden => 'DARI PIKIRAN PAHLAWAN';

  @override
  String get enCokOkunanlar => 'PALING BACA';

  @override
  String get birKullanici => 'seorang pengguna';

  @override
  String get evetYazarOlarakBolumlerinize =>
      'Iya! Sebagai seorang penulis, Anda dapat menambahkan catatan suara ke bab Anda. Pembaca dapat mendengarkan voice note penulis saat membaca bab tersebut. Fitur ini memperkuat ikatan pembaca-penulis.';

  @override
  String get fransizcaFrancais => '🇫🇷 Perancis (Français)';

  @override
  String configYuklemeHatasiE(Object e) {
    return 'Kesalahan pemuatan konfigurasi: $e';
  }

  @override
  String get populerYazarlar => 'Penulis Populer';

  @override
  String get yeniKurgulariniYazBolumlerini =>
      'Tulis fiksi baru, arahkan bab, dan tingkatkan jumlah pembaca Anda.';

  @override
  String yorumHatasiE(Object e) {
    return 'Kesalahan komentar: $e';
  }

  @override
  String get tutkuluAsklarUnutulmazKarsilasmalar =>
      'Cinta yang penuh gairah, pertemuan yang tak terlupakan, dan emosi yang intens';

  @override
  String get premiumOnly => 'Hanya Premium';

  @override
  String get seniEnIyiTanimlayan =>
      'Fitur mana yang paling menggambarkan Anda?';

  @override
  String get uyeliginizAktif => 'Keanggotaan Anda Aktif';

  @override
  String get cografiKonum => 'LOKASI GEOGRAFIS';

  @override
  String get kararNoktasi => 'TITIK KEPUTUSAN';

  @override
  String get example1WeekEarly =>
      'Contoh: akses awal 1 minggu ke bab, hak penamaan karakter...';

  @override
  String get mesajlasmayaBaslamakVeyaYeni =>
      'Gunakan panel kiri untuk mulai mengirim pesan atau membuka percakapan baru.';

  @override
  String get editorunVitrini => 'TAMPILKAN EDITOR';

  @override
  String get paylastiginBirSeyiBegendi => 'menyukai sesuatu yang Anda bagikan';

  @override
  String get buKullaniciylaEtkilesimeGecemezsiniz =>
      'Anda tidak dapat berinteraksi dengan pengguna ini.';

  @override
  String get str0Coin => '] ?? 0 KOIN';

  @override
  String countKullaniciPercentagetostringasfixed1(
      Object conta, Object contar, Object count, Object percentage) {
    return '$count pengguna (%$count.toStringAsFixed(1))';
  }

  @override
  String get yardimCagir => 'meminta bantuan';

  @override
  String get buyuluKralliklarEjderhalarVe =>
      'Kerajaan magis, naga, dan perjalanan legendaris';

  @override
  String get bolumBitirmeOrani => 'Tingkat Penyelesaian Departemen';

  @override
  String get yetersiz => 'TIDAK CUKUP';

  @override
  String get alintiBegeni => 'Kutipan / Suka';

  @override
  String get sonAktiviteler => 'AKTIVITAS TERBARU';

  @override
  String get codexOrijinal => 'KODEKS ASLI';

  @override
  String get ingiltere => 'Inggris';

  @override
  String get dogrulanmisYazarRozetiAlarak =>
      'Tingkatkan kredibilitas Anda dengan mendapatkan lencana penulis terverifikasi.';

  @override
  String get gunlukOkuma => 'Bacaan Harian';

  @override
  String get kullanicilariUygulamayaCekmekIcin =>
      'Kirim notifikasi menarik dengan emoji untuk menarik pengguna ke aplikasi.';

  @override
  String get bolumSonunaOkuyucularinOy =>
      'Tambahkan jajak pendapat di akhir bagian tempat pembaca dapat memilih.';

  @override
  String metinCikarmaHatasiE(Object e) {
    return 'Kesalahan ekstraksi teks: $e';
  }

  @override
  String cikisHatasiE(Object e) {
    return 'Kesalahan keluaran: $e';
  }

  @override
  String get yasDagilimi => '🎂 DISTRIBUSI USIA';

  @override
  String gelirOnerisiDonusumOraniniz(Object conversionRate) {
    return 'Tip Penghasilan: Tingkat konversi Anda berada pada $conversionRate.toStringAsFixed(1)%! Biaya koin per episode: 5';
  }

  @override
  String premiumStatusCheckFailed(Object e) {
    return 'Pemeriksaan status premium gagal: $e';
  }

  @override
  String get cinsiyetDagilimi1 => '👥 DISTRIBUSI GENDER';

  @override
  String get birKullanici1 => 'Seorang Pengguna';

  @override
  String get henuzBirMesajlasmaGecmisi => 'Belum ada riwayat pesan.';

  @override
  String fcmListenerHatasiE(Object e) {
    return 'Kesalahan pendengar FCM: $e';
  }

  @override
  String get normalBolumUcreti => 'Biaya Bagian Normal';

  @override
  String get hikayeAciklamasiHenuzEklenmemis =>
      'Deskripsi cerita belum ditambahkan.';

  @override
  String get sesNetlestirme => 'Klarifikasi Suara';

  @override
  String kapakResmiSecmeHatasi(Object e) {
    return 'Kesalahan pemilihan gambar sampul: $e';
  }

  @override
  String selectedcollectionslengthKoleksiyonaEkle(Object selectedCollections) {
    return '$selectedCollections.length Tambahkan ke Koleksi';
  }

  @override
  String widgetgiftnameGonderildi(Object widget) {
    return '$widget.hadiah.nama Terkirim!';
  }

  @override
  String get seviyeAtladin => 'ANDA NAIK TINGKAT! 🎉';

  @override
  String get birGruptaHangiRolu =>
      'Peran apa yang Anda mainkan dalam kelompok?';

  @override
  String get finansMagaza => 'KEUANGAN & TOKO';

  @override
  String get sagUstMenudekiCekmece1 =>
      'Anda dapat beralih antara Mode Malam dan Mode Siang menggunakan sakelar tema dari menu laci di menu kanan atas.';

  @override
  String get enCokTakipciliYazarlar => 'PENULIS YANG PALING DIIKUTI';

  @override
  String
      applocalizationsofcontextparagraphParagraphindex1Applocalizationsofcontextvoicenoteslabel(
          Object AppLocalizations, Object paragraphIndex) {
    return '$AppLocalizations.of(konteks)!.paragraf $AppLocalizations! + 1 - $AppLocalizations.of(konteks)!.voiceNotesLabel';
  }

  @override
  String get bolumunuHediyeEtti => 'Dia memberikan bagiannya!';

  @override
  String get firtinaHerSeyiYok =>
      'Badai menghancurkan segalanya. Anda sekarang adalah penguasa baru pulau ini...';

  @override
  String buHarikaInteraktifHikayeyi(Object storyTitle) {
    return 'Baca cerita interaktif hebat ini di aplikasi Codex: $storyTitle';
  }

  @override
  String get akisKayip => 'Arus & Kerugian';

  @override
  String trendGetirmeHatasiE(Object e) {
    return 'Kesalahan Pengambilan Tren: $e';
  }

  @override
  String get henuzBirBiyografiEklenmemis =>
      'Belum ada biografi yang ditambahkan.';

  @override
  String get coinprice => 'harga koin';

  @override
  String get sonYildizGemisi => 'Kapal Luar Angkasa Terakhir';

  @override
  String get iyiBirBaslikVe =>
      'Judul dan ringkasan yang bagus menarik pembaca Anda 60% lebih banyak. Tulislah singkat dan menarik.';

  @override
  String get profileimg => 'profilImg';

  @override
  String get ozgurluk => 'kebebasan';

  @override
  String get cikarsanizKaydinizSilinecekEmin =>
      'Jika Anda keluar, pendaftaran Anda akan dihapus. Apa kamu yakin?';

  @override
  String get profilinizdeVeYorumlarinizdaOzel =>
      'Lencana premium khusus muncul di profil dan komentar Anda.';

  @override
  String get isvicre => 'Swiss';

  @override
  String bolumDocid(Object doc) {
    return 'Bagian $doc.id';
  }

  @override
  String get enCokYorumlananlar => 'PALING KOMENTAR';

  @override
  String get kizilGezegendeYasaminIlk =>
      'Langkah pertama kehidupan di planet merah.';

  @override
  String get azaz09cgiosucgiosu => '#[a-zA-Z0-9çğıöşüÇĞİÖŞÜ]+';

  @override
  String chatOlusturmaHatasiE(Object e) {
    return 'Kesalahan pembuatan obrolan: $e';
  }

  @override
  String get buBolgeHakkindaHenuz =>
      'Belum ada kronik atau penjelasan rinci mengenai wilayah ini.';

  @override
  String get yukle => 'Unggah';

  @override
  String get efsaneOlarakHatirlananBir =>
      'Dengan seorang pahlawan yang dikenang sebagai legenda';

  @override
  String get hataOlustu1 => 'Terjadi kesalahan:';

  @override
  String get sifirdanBaslayabilirVeyaHazir =>
      'Anda dapat memulai dari awal atau menyiapkan cerita Anda dalam hitungan detik menggunakan template siap pakai kami.';

  @override
  String get girisYapKayitOl => 'Masuk / Daftar';

  @override
  String onPlandaMesajAlindi(Object message) {
    return 'Pesan diterima di latar depan: $message.notification?.title';
  }

  @override
  String get odayiYenidenAdlandir => 'Ganti Nama Ruangan';

  @override
  String get onemliBilgilendirme => '⚠️ INFORMASI PENTING';

  @override
  String get isimsizDugum => 'Node Tanpa Judul';

  @override
  String diffindays30AyOnce(Object diff) {
    return '$diff.inDays ~/ 30 bulan yang lalu';
  }

  @override
  String get hesapSifreniziGuvenliBir =>
      'Perbarui kata sandi akun Anda dengan aman.';

  @override
  String get henuzOkumaGecmisinizYoknbir =>
      'Anda belum memiliki riwayat membaca apa pun.\\nMulailah membaca cerita!';

  @override
  String bolumI11(Object i) {
    return 'Bagian $i + 1';
  }

  @override
  String get riskliTerkNoktasi => 'TITIK PENGABDIAN BERISIKO';

  @override
  String get gizliGucSessizceHallederim =>
      'Kekuatan tersembunyi - Saya menanganinya dengan tenang';

  @override
  String get gozleriniActigindaKendiniTanimadigin =>
      'Saat Anda membuka mata, Anda menemukan diri Anda berada di pulau asing. Ada dua jalan di hadapanmu...';

  @override
  String hosGeldinUsername(String userName) {
    return 'Selamat datang, $userName';
  }

  @override
  String googleGirisHatasiE(Object e) {
    return 'Kesalahan Masuk Google: $e';
  }

  @override
  String get cikVeSil => 'Keluar dan Hapus';

  @override
  String get codexIkiAnaHikaye =>
      'Codex menawarkan dua format cerita utama:\\n\\n• Cerita Normal: Menulis bab dengan gaya buku tradisional.\\n• Cerita Obrolan: Bercerita dalam format pesan (dialog bergaya WhatsApp).\\n\\nAnda dapat menambahkan, mengedit, dan menerbitkan bab dalam kedua format.';

  @override
  String get codexPremiumMonthlySubscription =>
      'Langganan bulanan Codex Premium memberikan:\\n\\n• Pengalaman bebas iklan\\n• 45 Koin Codex setiap bulan\\n• Lencana premium eksklusif di profil dan komentar Anda\\n\\nLangganan dikelola melalui Google Play.';

  @override
  String get twitterXKullaniciAdi => 'Nama Pengguna Twitter/X';

  @override
  String get bolumSayisi => 'Jumlah Episode';

  @override
  String get kitaplikta => 'di perpustakaan';

  @override
  String get okurunYapabilecegi2Farkli =>
      'Sebutkan 2 keputusan berbeda yang dapat diambil pembaca.';

  @override
  String get yazarOnaylariMaviTik => 'Persetujuan Penulis (Centang Biru)';

  @override
  String get yayinlananHikaye => 'CERITA YANG DITERBITKAN';

  @override
  String get uygulamayiAcanKullanicilaraOzel =>
      'Klik di atas untuk menampilkan pengumuman khusus kepada pengguna yang membuka aplikasi.';

  @override
  String get yayinlaniyor => 'Penerbitan...';

  @override
  String priceCoinay(Object precio, Object preis, Object prezzo, Object price) {
    return '$price Koin/bulan';
  }

  @override
  String get farkliHesaplaGirisYap => 'Masuk/Keluar Dengan Akun Berbeda';

  @override
  String get buMesajPlatformdakiIstisnasiz =>
      'Pesan ini akan dikirimkan ke semua pengguna di platform tanpa kecuali. Silakan gunakan dengan hati-hati.';

  @override
  String get zamanDaraliyorGercegiBulabilecek =>
      'Waktu hampir habis. Akankah kita menemukan kebenarannya?';

  @override
  String get yazarStudyosu1 => 'STUDIO PENULIS';

  @override
  String get secki => 'SELEKSI';

  @override
  String get danismanPlanYaparim => 'Konsultan - Saya membuat rencana';

  @override
  String get evreninSonKiyisindaDurdugumda1 =>
      'Saat saya berdiri di ujung terakhir alam semesta, tidak ada lagi yang bisa dilihat kembali. Hanya bisikan dan kenangan yang bersinar.';

  @override
  String sesliNotYuklemeHatasi(Object e) {
    return 'Kesalahan pengunggahan memo suara: $e';
  }

  @override
  String get herTurluSoruVe => 'Untuk pertanyaan dan saran apa pun';

  @override
  String get sessizOdadakiOkurlarlaSenkronize =>
      'Hujan rintik-rintik & ritme lofi selaras dengan pembaca di ruangan yang sunyi';

  @override
  String get profilCodex1 => '- Profil - Kodeks';

  @override
  String muzikCalmaHatasiE(Object e) {
    return 'Kesalahan pemutaran musik: $e';
  }

  @override
  String get tapTheCommentIcon =>
      'Ketuk ikon komentar di bagian bawah layar membaca untuk menulis komentar tentang bab tersebut. Anda juga dapat memilih paragraf untuk memberikan komentar sebaris langsung di bagian tertentu.';

  @override
  String dunDateformathmformatdate(Object DateFormat) {
    return 'Kemarin $DateFormat.Hm().format(tanggal)';
  }

  @override
  String get gozDinlendirmeMaviIsik => '👁 Istirahat Mata (Filter Cahaya Biru)';

  @override
  String get podcastTarzi => 'gaya podcast';

  @override
  String get tumHikayeler => 'Semua Cerita';

  @override
  String get baslangic => 'Mulai';

  @override
  String get kararAnketiEkle => 'Tambahkan Survei Keputusan';

  @override
  String get buttonInTheBottom =>
      'tombol di menu bawah untuk membuat cerita baru. Tambahkan judul, gambar sampul, kategori, tag, dan info karakter. Kemudian pilih di antara';

  @override
  String get dileGoreBildirimGonder => 'KIRIM PEMBERITAHUAN BERDASARKAN BAHASA';

  @override
  String get anaSayfadaVeyaKesfet =>
      'Klik cerita di halaman beranda atau di bagian Jelajahi. Di halaman detail cerita';

  @override
  String get oGeceSokakLambalari2 =>
      'Lampu jalan tidak pernah padam malam itu. Tapi kegelapan lebih tajam dari sebelumnya...';

  @override
  String get interaktif => 'interaktif';

  @override
  String get codexYazari => 'Penulis Kodeks';

  @override
  String matchserviceSwipesOkumaHatasi(Object e) {
    return 'MatchService: Kesalahan membaca Gesek (Periksa Aturan): $e';
  }

  @override
  String get buYazaraAboneOlarak =>
      'Dengan berlangganan penulis ini, Anda mendapatkan akses ke episode eksklusif, konten di balik layar, dan hak istimewa komunitas penulis.';

  @override
  String diffinhourssOnce(Object diff) {
    return '$diff.dalam beberapa jam yang lalu';
  }

  @override
  String get comez => 'pemula';

  @override
  String get introduceTuCorreoPara =>
      'Perkenalkan Anda benar untuk menerima wadah yang dapat direstorasi.';

  @override
  String get dileGoreBildirim => 'Pemberitahuan berdasarkan Bahasa';

  @override
  String get topluAlimdaBolumUcreti => 'Biaya Bagian untuk Pembelian Massal';

  @override
  String get fotograf => 'foto';

  @override
  String get donusumOrani => 'Tingkat Konversi';

  @override
  String get kategoriSecin => 'Pilih kategori';

  @override
  String get netGelirYazaraKalan => 'Pendapatan Bersih (Sisa Penulis)';

  @override
  String get sesliAnlatimaSahipBolumlerde =>
      'Di bab dengan narasi audio, pemutar audio premium terbuka. Ia menawarkan fitur-fitur seperti pelacakan teks bergaya karaoke, equalizer, bookmark, kontrol kecepatan, pengatur waktu tidur, dan unduhan.';

  @override
  String get geceOkumalari => 'Bacaan Malam';

  @override
  String get ahmetYilmaz => 'Ahmed Yilmaz';

  @override
  String get anExclusiveBadgeAppears =>
      'Lencana eksklusif muncul di profil dan komentar Anda.';

  @override
  String get profileimageurl => 'profilImageUrl';

  @override
  String get thisStoryIsFree =>
      'Cerita ini gratis. Ubah opsi harga di pengaturan untuk mulai mendapatkan koin.';

  @override
  String get kullaniciDuzeltildi => '] pengguna dikoreksi.';

  @override
  String get buradaHerSeyGorundugunden =>
      'Segala sesuatu di sini jauh berbeda dari yang terlihat...';

  @override
  String get genelBakis => 'GAMBARAN UMUM';

  @override
  String countKisi(int count) {
    return '$count orang';
  }

  @override
  String hataE1(Object e) {
    return 'Kesalahan: $e';
  }

  @override
  String get secenekB => 'Pilihan B';

  @override
  String get sdedidiyesordubagirdifisildadisoyledisw =>
      '»]\\s*(?:kata|dia bertanya|berteriak|berbisik|berkata)\\s+(\\w+)';

  @override
  String get codexCoin1 => '] KOIN KODEX';

  @override
  String get codexCoinsAreThe =>
      'Codex Coins adalah mata uang virtual dalam aplikasi. Anda bisa mendapatkannya dengan:\\n\\n• Login harian\\n• Membaca cerita\\n• Keluar\\n• Mendapatkan lencana pencapaian\\n• Mendapatkan peringkat tinggi di Papan Peringkat\\n\\nAnda juga dapat membeli koin dari Toko Koin melalui Google Play.';

  @override
  String get yonetDuzenle => 'Kelola & Edit';

  @override
  String get sonSoruSeninHikyen =>
      'Pertanyaan terakhir: Bagaimana seharusnya cerita Anda berakhir?';

  @override
  String get butonunaBasarakOkumayaBaslayabilirsiniz =>
      'Anda dapat mulai membaca dengan menekan tombol. Anda dapat mengubah ukuran teks, font, spasi baris, dan tema membaca (Terang, Gelap, Sepia, Kertas) di layar membaca.';

  @override
  String get tamamlandi1 => 'selesai';

  @override
  String get takipciler => 'pengikut';

  @override
  String get dugum => 'simpul';

  @override
  String get kendiHikayeniYazmakToplulukla =>
      'Bergabunglah dengan kami untuk menulis cerita Anda sendiri, berdiskusi dengan komunitas, dan banyak lagi.';

  @override
  String get premiumEserinizBulunmuyor =>
      'Anda Tidak Memiliki Pekerjaan Premium';

  @override
  String get huzun => '#kesedihan';

  @override
  String get buyukSavaslarVeZaferler => 'Pertempuran dan kemenangan besar';

  @override
  String get diagnosticProfilecheckwrapperReturningCompleteprofilescreen =>
      '🎨 [DIAGNOSTIK] ProfileCheckWrapper -> Mengembalikan Layar Profil Lengkap';

  @override
  String get takipEt => 'IKUTI';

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
      'Bayangan masa lalu mengikuti kita...';

  @override
  String get ortKalmaSuresi => 'Rata-rata Lama Tinggal';

  @override
  String get kufur1 => 'sumpah serapah1';

  @override
  String bolumOptiontext(
      Object optionText, Object optionTexte, Object opzioneTesto) {
    return 'Bagian: $optionText';
  }

  @override
  String get buYazariDestekleyerekDaha =>
      'Bantu penulis ini menghasilkan cerita yang lebih baik dan menciptakan dunia baru dengan mendukungnya! 🌟';

  @override
  String get iniziYayinlanmisBirHikayenizle =>
      'Tautkan cerita Anda ke cerita Anda yang diterbitkan.';

  @override
  String get aktifKullanicilarGorecek => 'Aktif (Pengguna akan melihat)';

  @override
  String activereadersOkurBuBolumde(Object activeReaders) {
    return '$activeReaders dibaca di bagian ini';
  }

  @override
  String queryKesfetCodex(Object query) {
    return '$query - Temukan - Codex';
  }

  @override
  String get butonunaTiklayin => 'Klik tombolnya.';

  @override
  String get sanaAnlatmamGerekenBuyuk =>
      'Aku punya rahasia besar yang ingin kuberitahukan padamu... 🤫';

  @override
  String suAndaSeninleBirlikte(Object widget) {
    return '$widget.readerCount orang yang sedang membaca cerita ini bersama Anda';
  }

  @override
  String titleTartismalarCodex(Object title) {
    return '$title - Diskusi - Kodeks';
  }

  @override
  String get channelNameOnProfile => 'Nama Saluran di Profil';

  @override
  String initialMessageHatasiE(Object e) {
    return 'Kesalahan pesan awal: $e';
  }

  @override
  String get gununAktifOkumaSaatleri => 'JAM BACA AKTIF SETIAP HARI';

  @override
  String get profilimCodex => 'Profil Saya - Codex';

  @override
  String get secenegineTiklayarakOkudugunuzTum =>
      'Dengan mengklik , Anda dapat melihat semua cerita yang telah Anda baca, episode terakhir yang Anda tinggalkan, dan waktu membaca Anda.';

  @override
  String get diagnosticProfilecheckwrapperReturningMainscreen =>
      '🎨 [DIAGNOSTIK] ProfileCheckWrapper -> Mengembalikan Layar Utama!';

  @override
  String get bunuOkuyanlarSunuDa => 'Orang yang Membaca Ini Juga Membaca Ini';

  @override
  String get kullanicilarUygulamayiVeyaWeb =>
      'Kelola pengumuman yang muncul saat pengguna membuka aplikasi atau situs web, durasinya, dan rasio lihat/klik di sini.';

  @override
  String get banaGercektenGuveniyorMusun =>
      'Apakah kamu benar-benar percaya padaku?';

  @override
  String get yazaski => 'Cinta Musim Panas';

  @override
  String get kagit1 => 'kertas';

  @override
  String get chaptersWithAudioNarration =>
      'Bab dengan narasi audio membuka pemutar audio premium yang menampilkan pelacakan teks bergaya karaoke, equalizer, bookmark, kontrol kecepatan, pengatur waktu tidur, dan opsi pengunduhan.';

  @override
  String get isimsizEser => 'Karya Tanpa Judul';

  @override
  String get henuzHikayeBulunamadi => 'Belum ada cerita yang ditemukan';

  @override
  String categoryKesfetCodex(Object categoria, Object category) {
    return '$category - Jelajahi - Codex';
  }

  @override
  String get gozleriniKapattigindaDuydugunSes =>
      'Suara yang terdengar saat memejamkan mata sebenarnya adalah jeritan hening masa lalu.';

  @override
  String get kullaniciYok => 'Tidak ada pengguna!';

  @override
  String get str1824Yas => '18 - 24 Tahun';

  @override
  String get yorumOrani => 'Nilai Komentar';

  @override
  String get isimsizKitap => 'Buku Tanpa Judul';

  @override
  String get muzikJustaudioIleBaslatildi => 'Musik dimulai dengan just_audio.';

  @override
  String get terkNoktasi => '🔴 Titik Pengabaian';

  @override
  String get italya => 'Italia';

  @override
  String calculatedpriceperchapterwithdiscountCoins(
      Object Precio,
      Object Prezzo,
      Object calculadoPricePerChapterWithDiscount,
      Object calculatedPricePerChapterWithDiscount) {
    return '~$calculatedPricePerChapterWithDiscount Koin';
  }

  @override
  String get sistemYapilandirma => 'SISTEM & KONFIGURASI';

  @override
  String diffinminutesDkOnce(Object diff) {
    return '$diff.dalam beberapa menit yang lalu';
  }

  @override
  String get bosZamanlarindaNeYaparsin =>
      'Apa yang Anda lakukan di waktu luang Anda?';

  @override
  String get ara => 'Cari...';

  @override
  String diffinhoursSaatOnce(Object diff) {
    return '$diff.inJam beberapa jam yang lalu';
  }

  @override
  String netearnedCoins(Object netEarned, Object netMoedas) {
    return '$netEarned Koin';
  }

  @override
  String get acilisPopupDuyurulari => 'Membuka Pengumuman Pop-up';

  @override
  String get zorBirKararVermek =>
      'Anda harus membuat keputusan yang sulit. Apa pun yang kamu lakukan?';

  @override
  String get paylastiginBirSeyiBegendi1 =>
      '] menyukai sesuatu yang Anda bagikan.';

  @override
  String get profilepicurl => 'profilPicUrl';

  @override
  String get satodakiGizliKapiyiAcsin =>
      'Biarkan dia membuka pintu rahasia di kastil';

  @override
  String get sistemMesaji => 'Pesan Sistem';

  @override
  String get codex => 'Kodeks ✨';

  @override
  String get hedefDil => 'Bahasa Sasaran';

  @override
  String get ozet => 'RINGKASAN';

  @override
  String get satislar => 'PENJUALAN';

  @override
  String get odemeler => 'PEMBAYARAN';

  @override
  String get magaza => 'TOKO';

  @override
  String get belirtmekIstemiyorum => 'Memilih untuk Tidak Mengatakan';

  @override
  String get sohbetEt => 'Obrolan';

  @override
  String get begeni => 'Suka';

  @override
  String get yeniYanit => 'Balasan Baru';

  @override
  String get konumIzniReddedildi => 'Izin lokasi ditolak';

  @override
  String get harikaBirHikayeYaz => 'Tulis Cerita yang Hebat!';

  @override
  String get paylas => 'Bagikan';

  @override
  String get yolunSonuBelirsiz => 'Akhir dari jalan itu tidak pasti...';

  @override
  String get paraKazanmaSatinAlmaVeSorumluluklar =>
      'Penghasilan, pembelian dan tanggung jawab';

  @override
  String get codexWrapped1 => 'Kodeks Dibungkus';

  @override
  String get memberAddedSuccessfully => 'Anggota berhasil ditambahkan!';

  @override
  String get addMember => 'Tambahkan Anggota';

  @override
  String get searchByUsername => 'Telusuri berdasarkan nama pengguna...';

  @override
  String get shareChannel => 'Bagikan Saluran';

  @override
  String get addMembers1 => 'Tambahkan Anggota';

  @override
  String get editChannel1 => 'Sunting Saluran';

  @override
  String get deleteChannel => 'Hapus Saluran';

  @override
  String get thisActionCannotBeUndone => 'Tindakan ini tidak dapat dibatalkan';

  @override
  String get deleteChannel1 => 'Hapus Saluran?';

  @override
  String get leaveChannel => 'Keluar dari Saluran';

  @override
  String get youWillNoLongerReceiveMessages =>
      'Anda tidak akan lagi menerima pesan';

  @override
  String get leaveChannel1 => 'Keluar dari Saluran?';

  @override
  String get inviteOthersToJoin => 'Undang orang lain untuk bergabung';

  @override
  String get channelId => 'ID Saluran';

  @override
  String get channelIdCopiedToClipboard => 'ID Saluran disalin ke papan klip';

  @override
  String get channelOwner => 'PEMILIK SALURAN';

  @override
  String get roomManagement => 'MANAJEMEN RUANG';

  @override
  String get changePassword1 => 'Ubah Kata Sandi';

  @override
  String get detayPaneli => 'Panel Detil';

  @override
  String get dilLanguage => 'Bahasa';

  @override
  String get hedefDil1 => 'Hedef Dil:';

  @override
  String get sistemiOnar => 'Sistem Perbaikan';

  @override
  String get okuyucularinDikkatiniCekecekVurucuBirCumle =>
      'Tulislah kalimat atau kutipan yang mencolok untuk menarik pembaca.';

  @override
  String get kisaBirAltNotVeyaBaglam =>
      'Anda dapat menambahkan subtitle atau konteks pendek.';

  @override
  String get ozelBirArkaPlanFotografiYukleyin =>
      'Unggah foto latar belakang khusus atau sesuaikan gradien warna.';

  @override
  String get hikayenizeCarpiciBirIsimVerin =>
      'Berikan cerita Anda nama yang menarik';

  @override
  String get buHikayeninTelifHaklariBanaAittir =>
      'Saya pemilik hak cipta cerita ini.';

  @override
  String get buHikayeYetiskinIcerikBarindirir =>
      'Cerita ini mengandung konten dewasa.';

  @override
  String get codexOriginals1 => 'Kodeks Asli';

  @override
  String get toplulugunEnCokOkuduguVeKonustugu =>
      'Cerita yang paling banyak dibaca dan didiskusikan oleh komunitas';

  @override
  String get enCokOkunan10Hikaye => '10 Cerita Paling Banyak Dibaca';

  @override
  String get buyuMaceraOkulVeSurukleyiciEvrenler =>
      'Sihir, petualangan, sekolah, dan alam semesta yang imersif';

  @override
  String get yuksekPuanliKesfedilmeyiBekleyenGizliInciler =>
      'Permata tersembunyi dan bernilai tinggi menunggu untuk ditemukan';

  @override
  String get hesapGuvenligiVeKullaniciTercihleriniziYonetin =>
      'Kelola keamanan akun Anda dan preferensi pengguna.';

  @override
  String get eserlerinizdenKazancEldeEdinYazarStatunuzu =>
      'Hasilkan uang dari karya Anda, tingkatkan status penulis Anda, dan ikuti acara.';

  @override
  String get toplulukEtkinlikler => 'Komunitas & Acara';

  @override
  String get platformKurallariKullanimKosullariVeGizlilik =>
      'Aturan platform, ketentuan penggunaan, dan kebijakan privasi.';

  @override
  String get sistemYonetimiModerasyonFinansVeVitrin =>
      'Akses manajemen sistem, moderasi, keuangan, dan alat etalase.';

  @override
  String get kutuphane => 'Perpustakaan';

  @override
  String get romanVeyaOykuKurgusuOlusturun => 'Buatlah novel atau cerita fiksi';

  @override
  String get bolumHediyesi => '🎁 Bölum Hediyesi!';

  @override
  String get buKanalUygulamaIciUyarilarIcindir =>
      'Saluran ini untuk peringatan dalam aplikasi.';

  @override
  String get codexPremium1 => 'Kodeks Premium';

  @override
  String get kullanicilarinCihazDilineGoreEmojiliCicekli =>
      'Mengirim pemberitahuan emoji berdasarkan bahasa perangkat.';

  @override
  String get addPeopleToRoom => 'Tambahkan Orang ke Kamar';

  @override
  String get searchMembers1 => 'Cari anggota';

  @override
  String get noAccessibleMembersFound =>
      'Tidak ditemukan anggota yang dapat diakses.';

  @override
  String get roomName => 'Nama Kamar';

  @override
  String get categoryName => 'Nama Kategori';

  @override
  String get voiceRoomFree => 'Ruang Suara (Gratis)';

  @override
  String get imageUrlOptional => 'URL Gambar (Opsional)';

  @override
  String get perdePitch => 'Pitch';

  @override
  String get syncStats => 'Statistik Sinkronisasi';

  @override
  String get shareToChannel => 'Bagikan ke Saluran';

  @override
  String commentCountYorum(int count) {
    return '$count Komentar';
  }

  @override
  String storiesHikayeTakipci(String stories, String followers) {
    return '$stories Cerita • $stories Pengikut';
  }

  @override
  String codexIleOlusturuldu(String storyTitle) {
    return '📖 $storyTitle — Dibuat dengan Codex';
  }

  @override
  String priceCoinAy(String price) {
    return '$price Koin/bulan';
  }

  @override
  String sleepTimerDk(int minutes) {
    return '$minutes menit';
  }

  @override
  String wordCountKelime(int count) {
    return '$count Kata-kata';
  }

  @override
  String durumStatus(String status) {
    return 'STATUS: $status';
  }

  @override
  String logoBoyutu(int size) {
    return 'UKURAN LOGO: ${size}px';
  }

  @override
  String tarihFormatted(String date) {
    return 'TANGGAL: $date';
  }

  @override
  String get etiketYazipEnterBasin => 'Ketikkan tag dan tekan Enter';

  @override
  String get karakterAdiYazipEnterBasin =>
      'Ketikkan nama karakter dan tekan Enter';

  @override
  String get yalnizaCodexteOkuyabilecaginizSeriler =>
      'Seri eksklusif yang hanya bisa Anda baca di Codex';

  @override
  String codexWrappedYear(String year) {
    return 'Kodeks Dibungkus $year';
  }

  @override
  String codexWrappedYearEmoji(String year) {
    return '🎉 Codex Dibungkus $year';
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
    return '✅ Sistem Diperbaiki: $result';
  }

  @override
  String get varsayilan => 'DEFAULT';

  @override
  String get ornBolum4tenDiyalog =>
      'Misalnya, Dialog yang tak terlupakan dari Bab 4...';

  @override
  String get profilFotografiSubtitle =>
      'Avatar melingkar yang akan muncul di cerita dan komentar Anda.';

  @override
  String get kapakFotografiSubtitle =>
      'Visual lebar untuk muncul di bagian atas profil Anda. Direkomendasikan: 1500x500 piksel';

  @override
  String bolumHediyesiBody(String senderName, String chapterTitle) {
    return '$senderName memberi Anda bab \"$senderName\"!';
  }

  @override
  String get birOkur => 'Seorang Pembaca';

  @override
  String get codysStudyo => 'STUDIO CODY';

  @override
  String get yeniCodysTeaserOlustur => 'Buat Teaser Cody Baru';

  @override
  String get codysYayinla => 'Publikasikan Cody\'s';

  @override
  String get codysTeaseriniKesfetteYayinla =>
      'Publikasikan Teaser Cody di Jelajahi';

  @override
  String get hikayeBaglantisiIstegeBagli => '1. Koneksi Cerita (Opsional)';

  @override
  String get hikayeBaglantisiSubtitle =>
      'Tautkan teaser Cody Anda ke salah satu cerita yang Anda terbitkan.';

  @override
  String get alintiTeaserMetni => '2. Teks Kutipan & Penggoda';

  @override
  String get yazarNotuAciklama => '3. Catatan Penulis / Deskripsi (Opsional)';

  @override
  String get gorselDegradeTasarimi => '4. Desain Visual & Gradien';

  @override
  String get bagimsizCodys => 'Cody Independen';

  @override
  String get yayinlanmisHikayeYokBagimsiz =>
      'Anda tidak memiliki cerita yang dipublikasikan. Anda juga dapat menerbitkan Cody\'s secara mandiri.';

  @override
  String get codysPaylasmakIcinGirisYapmalisiniz =>
      'Anda harus masuk untuk membagikan Cody.';

  @override
  String get codysBasariylaYayinlandi => 'Cody berhasil diterbitkan! 🎉';

  @override
  String get codysOlusturCodex => 'Buat Cody\'s - Codex';

  @override
  String dugumuSilmekIstediginizeEminMisiniz(String title) {
    return 'Apakah Anda yakin ingin menghapus simpul \"$title\"?';
  }

  @override
  String dugumSilindi(String title) {
    return '\"$title\" dihapus.';
  }

  @override
  String interaktifHikayePaylasMetni(String storyTitle) {
    return 'Baca cerita interaktif luar biasa ini di aplikasi Codex: $storyTitle';
  }

  @override
  String get okuyuculariCezbedecekKisaBirAciklamaYazin =>
      'Tulis deskripsi singkat untuk memikat pembaca. Ini adalah teks etalase untuk cerita Anda...';

  @override
  String sifreOlusturulamadi(String error) {
    return 'Kata sandi tidak dapat dibuat: $error';
  }

  @override
  String get buradanBaslaUst => '1. MULAI DI SINI';

  @override
  String get hikayeSonuUst => 'AKHIR CERITA';

  @override
  String get kararNoktasiUst => 'TITIK KEPUTUSAN';

  @override
  String get son => 'Akhir';

  @override
  String get eksik => 'Hilang';

  @override
  String get baslikZorunlu => 'JUDUL *';

  @override
  String get kategoriZorunlu => 'KATEGORI *';

  @override
  String get dilZorunlu => 'BAHASA *';

  @override
  String get hedefKitle => 'TARGET AUDIENSI';

  @override
  String get kapakResmiUst => 'GAMBAR SAMPUL';

  @override
  String get orijinal => 'Asli';

  @override
  String get isimsizHikaye => 'Cerita Tanpa Judul';

  @override
  String get azOnce => 'Baru saja';

  @override
  String get begen => 'Suka';

  @override
  String get yorum => 'Komentar';

  @override
  String get hediye => 'Hadiah';

  @override
  String get geri => 'Kembali';

  @override
  String get yetiskin => 'Dewasa';

  @override
  String get karakterler => 'Karakter';

  @override
  String get evet => 'Ya';

  @override
  String get hayir => 'Tidak';

  @override
  String get genel => 'Umum';

  @override
  String get detaylar => 'Detail';

  @override
  String get ayarlar => 'Pengaturan';

  @override
  String get yeniHikayeOlustur => 'Buat Cerita Baru';

  @override
  String get hikayenizinTemelBilgileriniBelirleyin =>
      'Tentukan informasi dasar cerita Anda';

  @override
  String get anonim => 'Anonim';

  @override
  String get bolumlerUpper => 'BAB';

  @override
  String get yazarUpper => 'PENULIS';

  @override
  String get yorumlarUpper => 'KOMENTAR';

  @override
  String get duetBadge => 'DUET';

  @override
  String get interaktifUpper => 'INTERAKTIF';

  @override
  String get goruntulenmeStat => 'Tampilan';

  @override
  String get begeniStat => 'Suka';

  @override
  String get yorumStat => 'Komentar';

  @override
  String get kelimeStat => 'Kata-kata';

  @override
  String get okumaStat => 'Waktu Baca';

  @override
  String get yayinTarihiLabel => 'Tanggal Diterbitkan';

  @override
  String get durumLabel => 'Status';

  @override
  String get dilLabel => 'Bahasa';

  @override
  String get telifLabel => 'Hak Cipta';

  @override
  String get hedefKitleLabel => 'Target Pemirsa';

  @override
  String get kelimeSuffix => 'kata-kata';

  @override
  String get dakikaSuffix => 'menit';

  @override
  String get saatSuffix => 'h';

  @override
  String bolumParam(Object number) {
    return 'Bab $number';
  }

  @override
  String get badgeOriginal => 'ASLI';

  @override
  String get readsCountSuffix => 'Membaca';

  @override
  String get likesCountSuffix => 'Suka';

  @override
  String get collectionNightReadsTitle => 'Bacaan Malam';

  @override
  String get collectionNightReadsSubtitle =>
      'Kisah misteri & thriller yang mendalam sebelum tidur';

  @override
  String get collectionEpicWorldsTitle => 'Dunia Epik';

  @override
  String get collectionEpicWorldsSubtitle =>
      'Kerajaan magis, naga, dan perjalanan legendaris';

  @override
  String get collectionHeartbeatTitle => 'Detak jantung';

  @override
  String get collectionHeartbeatSubtitle =>
      'Kisah cinta yang penuh gairah, pertemuan yang tak terlupakan, dan emosi yang intens';

  @override
  String get tagTrailers => '🎬 Trailer';

  @override
  String get tagAudio => '🎙️ Audio';

  @override
  String get tagNewDiscoveries => '✨ Penemuan Baru';

  @override
  String get startCodysFeed => 'Mulai Umpan Cody';

  @override
  String get firstChapter => 'Bab 1';

  @override
  String get untitledBook => 'Buku Tanpa Judul';

  @override
  String get tagGlobal => 'Global';

  @override
  String get enYeni => 'Terbaru';

  @override
  String get sonuc => 'Hasil';

  @override
  String get aboutUs => 'Tentang Kami';

  @override
  String get rules => 'Aturan Komunitas';

  @override
  String get contact => 'Kontak & Dukungan';

  @override
  String get legalNotice => 'Pemberitahuan Hukum';

  @override
  String get aboutUsTitle => 'Tentang Kodeks';

  @override
  String get aboutUsContent =>
      'SELAMAT DATANG DI CODEX - MASA DEPAN CERITA DIGITAL\n\n1. SIAPA KITA\nCodex adalah platform membaca cerita interaktif dan menulis kreatif generasi berikutnya yang dirancang untuk pembaca dan penulis di seluruh dunia. Kami memadukan desain visual yang mendalam, mekanisme pilihan naratif berbasis cabang, diskusi komunitas, dan monetisasi pembuat konten ke dalam pengalaman lintas platform tanpa batas yang tersedia di Web, iOS, dan Android.\n\n2. PENGALAMAN MEMBACA INTERAKTIF\n- Pilihan Pembaca: Bentuk alur cerita di titik persimpangan utama dan jelajahi akhiran alternatif.\n- Kutipan Singkat Cody: Temukan momen cerita menawan, kutipan, dan penggoda yang dibuat dengan kartu gradien khusus.\n- Audio & Narasi: Dengarkan cerita dengan audio narasi yang kaya dan pemutaran soundtrack yang imersif.\n- Diskusi Langsung & Komentar Sebaris: Terhubung dengan rekan pembaca langsung di dalam paragraf bab.\n\n3. UNTUK PENULIS & PENCIPTA\n- Monetisasi Kreator: Dapatkan penghasilan dari cerita Anda melalui kunci bab premium, tip pembaca, dan langganan penulis eksklusif.\n- Creator Studio: Membuat draf cerita, mengelola lembar karakter, mengatur node cabang, melacak analitik, dan menyesuaikan harga pembukaan bab.\n- Lencana Penulis Terverifikasi: Bangun reputasi, dapatkan kemudahan untuk ditemukan di papan reklame yang sedang tren, dan tarik penghasilan langsung ke rekening bank Anda.\n\n4. AKSESIBILITAS GLOBAL\nCodex dilokalkan ke dalam 60 bahasa global dengan terjemahan instan dan desain web responsif, memberdayakan pencerita dan pembaca di setiap benua.\n\nMisi: Untuk memberdayakan setiap suara untuk menceritakan kisah mereka dan memberikan pembaca dunia imersif tanpa batas.';

  @override
  String get communityRulesTitle => 'Pedoman Komunitas & Aturan Konten';

  @override
  String get communityRulesContent =>
      'PEDOMAN KOMUNITAS CODEX & KEBIJAKAN KONTEN\nTerakhir Diperbarui: 2026\n\n1. HORMAT DAN KESELAMATAN\nCodex adalah komunitas yang menyambut ekspresi kreatif. Kami tidak memberikan toleransi terhadap:\n- Pelecehan, intimidasi, ancaman, atau ujaran kebencian yang menargetkan ras, etnis, agama, disabilitas, gender, atau orientasi seksual.\n- Melakukan doxxing, membagikan detail pribadi, atau meniru identitas individu atau pencipta lain.\n\n2. KEKAYAAN INTELEKTUAL & KARYA ASLI\n- Anda memegang 100% hak kekayaan intelektual Anda atas cerita asli yang dipublikasikan di Codex.\n- Dilarang keras melakukan plagiarisme, menyalin, menerjemahkan tanpa izin tertulis, atau mengunggah karya berhak cipta.\n- Pelanggaran hak cipta yang berulang mengakibatkan penangguhan akun permanen dan penghapusan konten.\n\n3. KONTEN DEWASA & SENSITIF\n- Cerita yang mengandung tema dewasa (kekerasan, romansa eksplisit, thriller psikologis) harus diberi label 18+ Dewasa dengan benar pada saat dipublikasikan.\n- Konten eksplisit tanpa label atau konten yang membahayakan anak di bawah umur akan segera dihapus secara permanen.\n\n4. PENGGUNAAN WAJAR & PERILAKU MASYARAKAT\n- Jangan mengirim spam ke bagian komentar, papan diskusi, atau daftar bacaan dengan tautan promosi atau konten yang tidak relevan.\n- Manipulasi pembacaan metrik, peningkatan suara buatan, atau pembotolan akun dilarang keras.';

  @override
  String get contactUsTitle => 'Kontak & Pusat Bantuan';

  @override
  String get contactUsContent =>
      'BUTUH BANTUAN ATAU ADA PERTANYAAN? KAMI DI SINI UNTUK ANDA\n\n1. EMAIL DUKUNGAN RESMI\nUntuk bantuan teknis, pertanyaan akun, pertanyaan pembayaran/dompet, atau masukan umum:\n- Email: hello@codexstories.com\n- Waktu Respons Khas: Dalam 24-48 jam kerja.\n\n2. DUKUNGAN PENULIS & VERIFIKASI\nJika Anda seorang penulis yang mengajukan permohonan status lencana terverifikasi, kemitraan pendapatan langganan, atau pertanyaan kontrak:\n- Awalan baris subjek: [Dukungan Penulis] atau [Permintaan Verifikasi]\n- Kirim ke: hello@codexstories.com\n\n3. PEMBERITAHUAN HAK CIPTA & PENGHAPUSAN DMCA\nJika Anda yakin konten di Codex melanggar hak cipta Anda, berikan:\n- Identifikasi karya berhak cipta.\n- URL/Tautan materi yang melanggar.\n- Bukti kepemilikan dan informasi kontak.\n- Kirim ke: hello@codexstories.com dengan subjek [Pemberitahuan DMCA].\n\n4. SOSIAL & MASYARAKAT\nIkuti saluran resmi kami untuk pembaruan platform, kompetisi menulis, dan tantangan membaca.';

  @override
  String get legalDisclosureFullContent =>
      'INFORMASI HUKUM, KEBIJAKAN MONETISASI & DISCLAIMER\nTerakhir Diperbarui: 2026\n\n1. EKONOMI KOIN DIGITAL\n- Koin yang dibeli dalam Codex adalah barang virtual dalam aplikasi yang digunakan secara eksklusif untuk membuka bab premium, memberi tip kepada penulis, dan mengakses konten eksklusif.\n- Koin virtual tidak memiliki uang tunai dan tidak dapat dikembalikan atau ditransfer ke luar platform.\n\n2. PENDAPATAN & PENARIKAN PENULIS\n- Penulis terverifikasi yang mendapatkan koin melalui bab terkunci, tiket pelanggan, dan tip dapat meminta pembayaran fiat melalui Dompet Penulis.\n- Permintaan pembayaran tunduk pada ambang batas penarikan minimum, verifikasi pemrosesan standar, dan peraturan pajak daerah.\n\n3. BIAYA PLATFORM & BIAYA OPERASI\n- Codex mengenakan biaya platform standar untuk menutupi infrastruktur server, penyimpanan data cloud, komisi pemroses pembayaran, dan pemeliharaan fitur berkelanjutan.\n\n4. PENOLAKAN TANGGUNG JAWAB\n- Semua cerita, komentar, dan diskusi yang dibuat pengguna hanya mewakili pandangan penulisnya masing-masing.\n- Codex tidak menjamin bahwa layanan tidak akan terganggu atau bebas dari kesalahan, namun berupaya untuk keandalan dan integritas data maksimum.';

  @override
  String get webGuestBannerText =>
      'Silakan masuk untuk membaca cerita dan bab di Codex.';

  @override
  String get storyPricingSettings => 'Pengaturan Harga Cerita';

  @override
  String get manageStory => 'Mengelola';

  @override
  String get notificationsSeoDesc =>
      'Pusat Pemberitahuan dan Umpan Balik Codex.';

  @override
  String get notificationsSubtitle =>
      'Aktivitas di cerita Anda, interaksi membaca, dan pengumuman komunitas';

  @override
  String get markAllReadSuccess =>
      'Semua notifikasi ditandai sebagai telah dibaca.';

  @override
  String get supportAndFeedback => 'Dukungan & Umpan Balik';

  @override
  String get noNotificationsYet => 'Belum ada pemberitahuan.';

  @override
  String get contactCodexTeam => 'Hubungi Tim Codex';

  @override
  String get contactCodexTeamDesc =>
      'Bagikan masukan, ide fitur, atau masalah teknis Anda kepada kami.';

  @override
  String get feedbackSentSuccess =>
      'Masukan Anda telah berhasil dikirim. Terima kasih!';

  @override
  String get loginToViewNotifications => 'Masuk untuk melihat notifikasi Anda';

  @override
  String get leaderboardSeoDesc =>
      'Papan Peringkat Codex: Penulis peringkat teratas, karya yang sedang tren, dan pembaca paling aktif.';

  @override
  String get leaderboardSubtitle =>
      'Penulis peringkat teratas, karya yang sedang tren, dan pembaca paling aktif di Codex';

  @override
  String get metricReads => 'Membaca';

  @override
  String get liste => 'Daftar';

  @override
  String get alinti => 'Kutipan';

  @override
  String get kategorilerVeKanallar => 'Kategori dan Saluran';

  @override
  String get tartismaBaslatAciklama =>
      'Bagikan pemikiran Anda dengan komunitas, ajukan pertanyaan atau diskusikan teori.';

  @override
  String get reklamKoduHtmlScript => 'Kode Iklan (HTML/Script/Google AdSense)';

  @override
  String get yayinlaKisaYol => 'untuk mempublikasikan dengan cepat';

  @override
  String get gundemdekiKonular => 'Topik Trending';

  @override
  String get ilkTartismayiSenBaslat =>
      'Belum ada topik yang dibuka di sini. Jadilah yang pertama memulai diskusi!';

  @override
  String get etiketEkleHint =>
      'Tambahkan tag (misalnya #fantasi, #karakter)...';

  @override
  String get tartismaIcerigi => 'Konten Diskusi';

  @override
  String get hikayeBagla => 'Lampirkan Cerita';

  @override
  String get reklamKoduHint =>
      'Tempelkan kode <script>...</script> atau <ins class=\'adsbygoogle\'>...</ins> Anda di sini';

  @override
  String get inceleDetay => 'Jelajahi';

  @override
  String get sohbetlerdeAra => 'Cari di obrolan...';

  @override
  String get bannerBaslik => 'Judul Spanduk';

  @override
  String get reklamlariEtkinlestirAciklama =>
      'Mengaktifkan penempatan iklan asli dan skrip di seluruh situs web.';

  @override
  String get saatOnce => 'beberapa jam yang lalu';

  @override
  String get lutfenBirBaslikGirin => 'Silakan masukkan judul';

  @override
  String get sponsorlu => 'Disponsori';

  @override
  String get sponsorluIcerik => 'Konten Bersponsor';

  @override
  String get gorsel => 'Gambar';

  @override
  String get kanallardaAra => 'Cari di saluran...';

  @override
  String get sen => 'kamu';

  @override
  String get tartismaBasariylaOlusturuldu => 'Diskusi berhasil dipublikasikan!';

  @override
  String get oku => 'Baca';

  @override
  String get tartismaIcerikHint =>
      'Apa pendapat Anda? Tulis detailnya di sini...';

  @override
  String get hikayeSec => 'Pilih Cerita';

  @override
  String get tartismaBasligiHint =>
      'Tulislah judul yang menarik yang merangkum topik utama...';

  @override
  String get sponsorluIcerikAciklama =>
      'Rekomendasi pilihan dan pengumuman penerbit untuk komunitas kami.';

  @override
  String get baglantiPanoyaKopyalandi => 'Tautan disalin ke papan klip!';

  @override
  String get haftaninYazarlari => 'Penulis Minggu Ini';

  @override
  String get egik => 'miring';

  @override
  String get birHataOlustu => 'Terjadi kesalahan';

  @override
  String get teoriVeInceleme => 'Teori & Review';

  @override
  String get yenile => 'Segarkan';

  @override
  String get gorselEkle => 'Tambahkan Gambar';

  @override
  String get ayarlarBasariylaKaydedildi => 'Pengaturan berhasil disimpan!';

  @override
  String get lutfenBirIcerikGirin => 'Silakan masukkan konten diskusi';

  @override
  String get yazarlarYukleniyor => 'Memuat penulis...';

  @override
  String get ozelSponsorBannerAyarlari =>
      'Pengaturan Sponsor/Banner Promosi Khusus';

  @override
  String get sonucBulunamadi => 'Tidak ada hasil yang ditemukan';

  @override
  String get ornekBannerAciklama =>
      'misalnya: Temukan serial fantasi baru kami sekarang!';

  @override
  String get yeniBirTartismaBaslat => 'Mulai Diskusi Baru';

  @override
  String get iptal => 'Batalkan';

  @override
  String get dakikaOnce => 'beberapa menit yang lalu';

  @override
  String get mesajlar => 'Pesan';

  @override
  String get toplulukKurallariKisa =>
      'Gunakan bahasa yang sopan, peringatkan tentang spoiler, dan hormati hak cipta.';

  @override
  String get ornekBannerBaslik => 'misalnya: Buku Unggulan Minggu Ini';

  @override
  String get birKanalSecin => 'Pilih Saluran';

  @override
  String get reklamAyarlariniKaydet => 'Simpan Pengaturan Iklan';

  @override
  String get bannerHedefBaglanti => 'Tautan Target Spanduk (URL)';

  @override
  String get kanallar => 'Saluran';

  @override
  String get reklamlariEtkinlestir => 'Aktifkan Iklan';

  @override
  String get tartismaBasligi => 'Judul Diskusi';

  @override
  String get kalin => 'Berani';

  @override
  String get hikayeAraHint => 'Cari judul cerita atau penulis...';

  @override
  String get bagliHikaye => 'Cerita Terlampir';

  @override
  String get yeniBirSohbetBaslatin =>
      'Cari atau gunakan tombol pesan baru untuk mulai mengobrol dengan pembaca atau penulis.';

  @override
  String get tartismayiYayinla => 'Publikasikan Diskusi';

  @override
  String get profil => 'Profil';

  @override
  String get yazarlikTavsiyesi => 'Saran Menulis';

  @override
  String get kod => 'Kode';

  @override
  String get reklamYonetimi => 'Manajemen Iklan';

  @override
  String get dusunceleriniTopluluklaPaylas =>
      'Bagikan pemikiran, teori, atau pertanyaan Anda dengan komunitas...';

  @override
  String get reklamYonetimiAciklama =>
      'Konfigurasikan ruang iklan dan sponsor di seluruh situs web.';

  @override
  String get toplulukKurallari => 'Pedoman Komunitas';

  @override
  String get hikayeHakkinda => 'Tentang Cerita';

  @override
  String get bannerAciklama => 'Deskripsi Spanduk';

  @override
  String get bannerGorselUrl => 'URL Gambar Spanduk';

  @override
  String get direktMesajlar => 'Pesan Langsung';

  @override
  String get kesfet => 'Jelajahi';

  @override
  String get birSohbetSecin => 'Pilih Obrolan';

  @override
  String get pulseSixtyLanguagesLiterature => 'Sastra dalam 60 Bahasa';

  @override
  String get pulseAudioStoriesAndNarration => 'Cerita Audio & Narasi';

  @override
  String get pulseInteractiveAndCoAuthored => 'Interaktif & Multi-Penulis';

  @override
  String get pulseWriterAndReaderClubs => 'Klub Penulis & Pembaca';

  @override
  String get appleSignInAdminTitle => 'Masuk dengan Apple';

  @override
  String get appleSignInAdminSubtitle =>
      'Tampilkan atau sembunyikan opsi Masuk dengan Apple untuk pengguna web dan seluler.';

  @override
  String get secureAuthNote =>
      'Login aman & terenkripsi • Privasi Anda terlindungi';

  @override
  String get kitapKulubu => 'Klub Buku';

  @override
  String get yazarlikTavsiyeleri => 'Saran Menulis';

  @override
  String get karakterAnalizi => 'Analisis Karakter';

  @override
  String get evrenTasarimi => 'Pembangunan Dunia';

  @override
  String get sesliHikayeler => 'Cerita Audio';

  @override
  String get codexUyesi => 'Anggota Codex';

  @override
  String get tartisma => 'Diskusi';

  @override
  String get tumAkis => 'Semua Feed';

  @override
  String get populerVeTrend => 'Populer & Tren';

  @override
  String get benimBasliklarim => 'Topik Saya';

  @override
  String get okur => 'Pembaca';

  @override
  String get anladim => 'MENGERTI';

  @override
  String get baglantiyiKopyala => 'Salin Tautan';

  @override
  String get tartisBaglantiKopyalandi =>
      'Tautan diskusi disalin ke papan klip!';

  @override
  String get buYorumuSilmekIstediginize =>
      'Apakah Anda yakin ingin menghapus komentar ini?';

  @override
  String get yorumuSil => 'Hapus Komentar';

  @override
  String get userProfileNotFoundDesc =>
      'Profil pengguna yang Anda cari tidak ada atau telah dihapus.';

  @override
  String get accountDeleted => 'Akun Dihapus';

  @override
  String get accountDeletedDesc =>
      'Pengguna ini telah menghapus akunnya atau akun tersebut sudah tidak aktif lagi.';

  @override
  String get yazaraAboneOl => 'Berlangganan Penulis';

  @override
  String get jetonPaketleri => 'Paket Koin';

  @override
  String get codyBaglantisiKopyalandi =>
      'Tautan Cody\'s disalin ke papan klip!';

  @override
  String get seckinIcerik => 'Konten Premium';

  @override
  String get yazarProfilineGit => 'KE PROFIL';

  @override
  String get kayitliKitaplar => 'Cerita Tersimpan';

  @override
  String get kutuphanemdeAraHint => 'Cari di perpustakaan (judul, penulis)...';

  @override
  String get sonEklenenler => 'Baru Ditambahkan';

  @override
  String get sonOkunanlar => 'Baru Dibaca';

  @override
  String get dilVeBolge => 'Bahasa & Wilayah';

  @override
  String get gorselIipucu => 'Kiat Gambar';

  @override
  String get galeriyiAc => 'Buka Galeri';

  @override
  String get versiyon => 'Versi';

  @override
  String get bugunKatildin => 'Bergabung hari ini';

  @override
  String get bugunKatildi => 'Bergabung hari ini';

  @override
  String get henuzHicbirYazaraAboneDegilsiniz =>
      'Anda belum berlangganan ke penulis mana pun.';

  @override
  String get sevdiginizYazarlariDesteklemekIcin =>
      'Anda dapat berlangganan ke penulis favorit untuk mendukung mereka.';

  @override
  String get toplamAbonelik => 'Total Langganan';

  @override
  String get sizeOzelAvantajlar => 'Keuntungan Eksklusif Anda:';

  @override
  String get bolumOkundu => 'bab dibaca';

  @override
  String get kararSorusu => 'Pertanyaan Keputusan';

  @override
  String get kararSorusuOrnek => 'cth. Haruskah Sarah membuka pintu?';

  @override
  String get henuzAbonenizBulunmuyor => 'Anda belum memiliki pelanggan.';

  @override
  String get satinAlAction => 'BELI';

  @override
  String get tumunuSatinAl => 'Beli Semua Bab';

  @override
  String get tumBolumleriTekSeferdeAc => 'Buka semua bab sekaligus';

  @override
  String get tumBolumlerAcildi => 'Semua bab terbuka! 🎉';

  @override
  String get fiyatlandirmaGuncellendi =>
      'Penetapan harga berhasil diperbarui! 🎉';

  @override
  String get premiumBolumlerUcretDuzenle =>
      'Atur harga bab kustom dan buka kunci massal';

  @override
  String get yetersizBakiyeHata =>
      'Saldo tidak mencukupi atau terjadi kesalahan.';

  @override
  String get readAction => 'Baca';

  @override
  String get inceleAction => 'Lihat';

  @override
  String get yeniListeOlustur => 'Buat Daftar Baru';

  @override
  String get koleksiyonOlusturuldu => 'Koleksi dibuat!';

  @override
  String get listeyiSil => 'Hapus Daftar';

  @override
  String get listeSilindi => 'Daftar dihapus.';

  @override
  String get inLibrary => 'Di Perpustakaan';

  @override
  String get addToLibrary => 'Tambah ke Perpustakaan';

  @override
  String get harikaExclamation => 'Luar biasa!';

  @override
  String get abonelereSunulanAvantajlar => 'Manfaat untuk Pelanggan:';

  @override
  String get toplamAbone => 'Total Pelanggan';

  @override
  String get communityNewsHeadline => 'Kabar Komunitas';

  @override
  String get communityLiveBadge => 'LANGSUNG';

  @override
  String communityUserJoined(String name) {
    return '$name bergabung dengan Codex! Selamat datang! 🎉';
  }

  @override
  String communityFirstStoryPublished(String name, String title) {
    return '$name menerbitkan buku pertamanya: «$title» 📚';
  }

  @override
  String communityNewStoryPublished(String name, String title) {
    return '$name membagikan cerita baru: «$title» ✨';
  }

  @override
  String communityStoryTrending(String title) {
    return '«$title» sedang tren sekarang! 🔥';
  }

  @override
  String get communityJustNow => 'Baru saja';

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
  String get exploreSubtitle => 'Temukan cerita, alam semesta, dan penulis';

  @override
  String get popularGenres => 'Genre Populer';

  @override
  String get genresCountSuffix => 'Genre';

  @override
  String get curatedBadge => 'Pilihan';

  @override
  String get topTenBadge => 'TOP 10';

  @override
  String get trendingRankBadge => 'TREN';

  @override
  String get storyCountUnit => 'karya';

  @override
  String get codexOriginalBadge => 'CODEX ASLI';

  @override
  String get newReleases => 'Rilisan Baru';

  @override
  String get popularAuthors => 'Penulis Populer';

  @override
  String get anonymousUser => 'Anonim';

  @override
  String get newBadge => 'BARU';

  @override
  String get chapterDecisionPoll => 'JAJAK PENDAPAT AKHIR BAB';

  @override
  String get pollClosed => 'Ditutup';

  @override
  String pollSubtitleDesc(int count) {
    return 'Penulis dapat menyusun bab berikutnya berdasarkan pilihan terbanyak • $count suara';
  }

  @override
  String pollVoteCount(int count) {
    return '$count suara';
  }

  @override
  String get endOfChapterPollTitle => 'Jajak Pendapat / Prediksi Akhir Bab';

  @override
  String get addEndOfChapterPoll => 'Tambah Jajak Pendapat Akhir Bab';

  @override
  String get endOfChapterPollDesc =>
      'Pembaca dapat memberikan suara pada pilihan cerita di akhir bab.';

  @override
  String get updateChapterAndPollDesc =>
      'Perbarui perubahan dan pengaturan jajak pendapat.';

  @override
  String get pollBadge => 'Jajak Pendapat';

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
