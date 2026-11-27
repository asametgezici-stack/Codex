import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

class HelpSupportScreen extends StatefulWidget {
  const HelpSupportScreen({super.key});

  @override
  State<HelpSupportScreen> createState() => _HelpSupportScreenState();
}

class _HelpSupportScreenState extends State<HelpSupportScreen> {
  String _appVersion = '';

  @override
  void initState() {
    super.initState();
    _loadVersion();
  }

  Future<void> _loadVersion() async {
    final info = await PackageInfo.fromPlatform();
    if (mounted) {
      setState(() => _appVersion = '${info.version} (${info.buildNumber})');
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;
    final isTr = l10n.localeName == 'tr';

    final isApple = !kIsWeb && (Platform.isIOS || Platform.isMacOS);
    final faqItems = (isTr ? _faqTr : _faqEn).map((faq) {
      if (isApple) {
        return {
          'q': faq['q']!,
          'a': faq['a']!
              .replaceAll("Google Play üzerinden", "App Store üzerinden")
              .replaceAll("Google Play'den", "App Store'dan")
              .replaceAll("via Google Play", "via App Store")
              .replaceAll("through Google Play", "through App Store")
              .replaceAll("Google Play", "App Store"),
        };
      }
      return faq;
    }).toList();

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0D0D1A) : Colors.grey.shade50,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          isTr ? 'Yardım & Destek' : 'Help & Support',
          style: GoogleFonts.outfit(fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_rounded,
              color: isDark ? Colors.white : Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Contact Section
            _buildContactCard(context, isDark, isTr),
            const SizedBox(height: 24),

            // FAQ Header
            Padding(
              padding: const EdgeInsets.only(left: 4, bottom: 12),
              child: Text(
                isTr ? 'Sık Sorulan Sorular' : 'Frequently Asked Questions',
                style: GoogleFonts.outfit(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: isDark ? Colors.white : Colors.black87,
                ),
              ),
            ),

            // FAQ Items
            ...faqItems.map((faq) => _FaqTile(
                  question: faq['q']!,
                  answer: faq['a']!,
                  isDark: isDark,
                )),

            const SizedBox(height: 32),

            // App info footer
            Center(
              child: Column(
                children: [
                  Image.asset('assets/images/logo.png', height: 48),
                  const SizedBox(height: 8),
                  Text(l10n.appName, style: GoogleFonts.merriweather(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white54 : Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${l10n.versiyon}: $_appVersion',
                    style: GoogleFonts.outfit(
                      fontSize: 12,
                      color: isDark ? Colors.white38 : Colors.grey.shade500,
                    ),
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContactCard(BuildContext context, bool isDark, bool isTr) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isDark
              ? [const Color(0xFF1A1A2E), const Color(0xFF16213E)]
              : [Colors.blue.shade50, Colors.indigo.shade50],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark ? Colors.white10 : Colors.blue.shade100,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.blue.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child:
                    const Icon(Icons.headset_mic_rounded, color: Colors.blue, size: 24),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isTr ? 'Bize Ulaşın' : 'Contact Us',
                      style: GoogleFonts.outfit(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                    ),
                    Text(
                      isTr
                          ? 'Her türlü soru ve öneriniz için'
                          : 'For any questions or suggestions',
                      style: GoogleFonts.outfit(
                        fontSize: 12,
                        color: isDark ? Colors.white54 : Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Email button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () => _sendEmail(),
              icon: const Icon(Icons.email_outlined, size: 18),
              label: Text(
                isTr ? 'E-posta Gönder' : 'Send Email',
                style: GoogleFonts.outfit(fontWeight: FontWeight.w600),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Center(
            child: Text(
              'hello@codexstories.com',
              style: GoogleFonts.outfit(
                fontSize: 12,
                color: isDark ? Colors.white38 : Colors.grey,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _sendEmail() async {
    final uri = Uri(
      scheme: 'mailto',
      path: 'hello@codexstories.com',
      queryParameters: {
        'subject': 'Codex App - Destek Talebi',
        'body': 'Merhaba,\n\nUygulama Versiyonu: $_appVersion\n\n',
      },
    );
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  static const List<Map<String, String>> _faqTr = [
    // ── Okuma ──
    {
      'q': 'Hikaye nasıl okunur?',
      'a':
          'Ana sayfada veya Keşfet bölümünde bir hikayeye tıklayın. Hikaye detay sayfasında "Oku" butonuna basarak okumaya başlayabilirsiniz. Okuma ekranında yazı boyutunu, fontunu, satır aralığını ve okuma temasını (Açık, Koyu, Sepia, Kağıt) değiştirebilirsiniz.',
    },
    {
      'q': 'Sesli okuma (TTS) özelliği nasıl kullanılır?',
      'a':
          'Okuma ekranında araç çubuğundaki hoparlör ikonuna tıklayarak Sesli Okuma modunu açabilirsiniz. Uygulama bölümü sesli olarak size okur. Okuma hızını ve sesi ayarlayabilirsiniz. İlerlemeniz otomatik olarak kaydedilir.',
    },
    {
      'q': 'Bölüme nasıl yorum yapılır?',
      'a':
          'Okuma ekranının alt kısmındaki yorum ikonuna tıklayarak bölüm hakkında yorum yazabilirsiniz. Ayrıca metindeki bir paragrafı seçerek doğrudan o bölüme satır içi yorum bırakabilirsiniz.',
    },
    {
      'q': 'Alıntı paylaşımı nasıl yapılır?',
      'a':
          'Okuma ekranında bir metin parçasını uzun basarak seçin, ardından "Alıntı Paylaş" seçeneğini kullanın. Alıntınız hikaye kapağıyla birlikte şık bir görsel olarak oluşturulur ve sosyal medyada paylaşabilirsiniz.',
    },
    // ── Yazma ──
    {
      'q': 'Hikaye nasıl yazılır?',
      'a':
          'Alt menüdeki "Yaz" butonuna tıklayarak yeni bir hikaye oluşturabilirsiniz. Hikayenize başlık, kapak resmi, kategori, etiketler ve karakter bilgileri ekleyin. Ardından "Normal Hikaye" veya "Sohbet Hikayesi" formatından birini seçerek bölümlerinizi yazmaya başlayın. Gelişmiş zengin metin editörü ile metninizi biçimlendirebilirsiniz.',
    },
    {
      'q': 'Hikaye formatları nelerdir?',
      'a':
          'Codex iki ana hikaye formatı sunar:\n\n• Normal Hikaye: Geleneksel kitap tarzında bölümler yazma.\n• Sohbet Hikayesi: Mesajlaşma formatında hikaye anlatma (WhatsApp tarzı diyalog).\n\nHer iki formatta da bölüm ekleme, düzenleme ve yayınlama yapabilirsiniz.',
    },
    {
      'q': 'Hikayeme ses notu ekleyebilir miyim?',
      'a':
          'Evet! Yazar olarak bölümlerinize ses notu ekleyebilirsiniz. Okuyucular bölümü okurken yazarın ses notunu dinleyebilirler. Bu özellik okuyucu-yazar bağını güçlendirir.',
    },
    // ── Hikaye Dünyası ──
    {
      'q': 'Hikaye Dünyası nedir?',
      'a':
          'Hikaye Dünyası, bir hikayenin evrenini detaylandırmanızı sağlayan özel bir bölümdür. Üç sekmesi vardır:\n\n• Karakterler: Hikayedeki karakterlerin profilleri, özellikleri ve ilişkileri.\n• Dünya & Sözlük: Hikayeye özgü terimler, mekanlar ve kavramlar.\n• Zaman Çizelgesi: Hikayedeki olayların kronolojik sıralaması.\n\nHikaye detay sayfasındaki "Hikaye Dünyasını Keşfet" butonuyla erişebilirsiniz.',
    },
    // ── Coin & Ekonomi ──
    {
      'q': 'Codex Coin nedir ve nasıl kazanılır?',
      'a':
          'Codex Coin, uygulama içi sanal para birimidir. Aşağıdaki yollarla kazanabilirsiniz:\n\n• Günlük giriş yapma\n• Hikaye okuma\n• Yorum yapma\n• Başarım rozeti kazanma\n• Liderlik tablosunda üst sıralarda yer alma\n\nAyrıca Coin Mağazası\'ndan Google Play üzerinden coin satın alabilirsiniz.',
    },
    {
      'q': 'Kilitli bölümleri nasıl açarım?',
      'a':
          'Original serisi hikayelerinde bazı bölümler kilitli olabilir. Bu bölümleri coin harcayarak açabilirsiniz. Bir kilitli bölüme tıkladığınızda gerekli coin miktarı gösterilir. Yeterli bakiyeniz yoksa Coin Mağazası\'na yönlendirilirsiniz.',
    },
    {
      'q': 'Yazarlar nasıl para kazanır?',
      'a':
          'Yazarlar, kilitli bölümlerinden elde edilen coin gelirlerinin bir kısmını gerçek paraya dönüştürebilirler. Cüzdan ekranınızda brüt kazancınızı, vergi kesintilerini ve net kazancınızı görebilirsiniz. Minimum tutara ulaştığınızda para çekme talebi oluşturabilirsiniz.',
    },
    {
      'q': 'Yazarlara bahşiş verebilir miyim?',
      'a':
          'Evet! Okuma ekranında "Hediye" ikonuna tıklayarak yazara coin bahşiş gönderebilirsiniz. Yazarı desteklemenin harika bir yoludur.',
    },
    // ── Kütüphane & Geçmiş ──
    {
      'q': 'Hikaye nasıl kütüphaneye eklenir?',
      'a':
          'Bir hikayenin detay sayfasında "Kütüphaneye Ekle" butonuna tıklayarak hikayeyi kütüphanenize ekleyebilirsiniz. Kütüphaneniz iki bölümden oluşur: Okuma Listesi (kaydettiğiniz hikayeler) ve İndirilenler (çevrimdışı okuma için indirdiğiniz hikayeler).',
    },
    {
      'q': 'Çevrimdışı okuma nasıl yapılır?',
      'a':
          'Hikaye detay sayfasındaki indirme butonuna tıklayarak hikayeyi cihazınıza kaydedebilirsiniz. İndirilen hikayeler internet bağlantısı olmadan da okunabilir. Kütüphane > İndirilenler sekmesinden indirdiğiniz tüm hikayelere erişebilirsiniz.',
    },
    {
      'q': 'Okuma geçmişimi nereden görebilirim?',
      'a':
          'Sağ üst menüdeki çekmece (drawer) menüsünden "Okuma Geçmişi" seçeneğine tıklayarak okuduğunuz tüm hikayeleri, son kaldığınız bölümü ve okuma zamanınızı görebilirsiniz.',
    },
    // ── Podcast & Sesli İçerik ──
    {
      'q': 'Podcast Stüdyosu nedir?',
      'a':
          'Podcast Stüdyosu, hikayenizi sesli olarak kaydetmenizi sağlayan profesyonel bir araçtır. Ses kaydı yapabilir, duraklatabilir, marker ekleyebilir, hızı ayarlayabilir ve kaydınızı düzenleyebilirsiniz. Kaydedilen sesler hikayenizin bölümlerine sesli anlatım olarak eklenebilir.',
    },
    {
      'q': 'Sesli hikaye (Narration) nasıl dinlenir?',
      'a':
          'Sesli anlatıma sahip bölümlerde, premium bir ses oynatıcı açılır. Karaoke tarzı metin takibi, ekolayzır, yer imi ekleme, hız kontrolü, uyku zamanlayıcı ve indirme gibi özellikler sunar.',
    },
    // ── Match Sistemi ──
    {
      'q': 'Match (Eşleşme) sistemi nedir?',
      'a':
          'Match, benzer okuma zevklerine sahip diğer okuyucularla eşleşmenizi sağlayan sosyal bir özelliktir. Tinder benzeri kaydırma arayüzüyle diğer kullanıcıları beğenebilir veya geçebilirsiniz. Karşılıklı beğeni olursa eşleşirsiniz ve doğrudan sohbet başlatabilirsiniz. Filtre ayarlarıyla tercih ettiğiniz tür ve dil kriterlerini belirleyebilirsiniz.',
    },
    // ── Topluluk ──
    {
      'q': 'Tartışmalar (Discussions) bölümü nedir?',
      'a':
          'Tartışmalar, topluluk üyelerinin hikayeler hakkında veya genel konularda gönderi paylaşabildiği bir forum alanıdır. Gönderi oluşturabilir, yorum yapabilir, beğenebilir ve başkalarının gönderilerine katılabilirsiniz.',
    },
    {
      'q': 'Okuma Listeleri nasıl oluşturulur?',
      'a':
          'Profil sayfanızdan veya Keşfet bölümünden okuma listeleri oluşturabilirsiniz. Tematik listeler hazırlayarak diğer kullanıcılarla paylaşabilirsiniz (örn. "En İyi Fantastik Hikayeler").',
    },
    {
      'q': 'Sohbet/Mesajlaşma nasıl çalışır?',
      'a':
          'Uygulama içi mesajlaşma ile diğer kullanıcılarla birebir sohbet edebilirsiniz. Ayrıca topluluk kanallarına (Channels) katılarak grup sohbetlerine dahil olabilirsiniz. Kanallar belirli konular etrafında organize edilir.',
    },
    // ── Liderlik Tablosu ──
    {
      'q': 'Liderlik Tablosu nasıl çalışır?',
      'a':
          'Liderlik Tablosu, yazarları çeşitli metriklere göre sıralar:\n\n• Kelime sayısı\n• Eser sayısı\n• Okunma sayısı\n• Bölüm sayısı\n• Değerlendirme puanı\n• Yorum sayısı\n• Takipçi sayısı\n\nFarklı metrikleri seçerek filtreleyebilirsiniz. İlk 3 kullanıcı podyumda özel olarak gösterilir.',
    },
    // ── Codex AI ──
    {
      'q': 'Codex AI nedir?',
      'a':
          'Codex AI, hikaye karakterleriyle yapay zeka destekli sohbet etmenizi sağlar. AI modeli doğrudan cihazınızda çalışır (Codex AI), internet gerektirmez ve verileriniz cihazınızdan çıkmaz. Karakter sohbetine hikaye detay sayfasından erişebilirsiniz.',
    },
    // ── Premium ──
    {
      'q': 'Premium üyelik ne avantajlar sunar?',
      'a':
          'Codex Premium aylık abonelik ile şu avantajları sağlar:\n\n• Reklamsız deneyim\n• Her ay 45 Codex Coin\n• Profilinizde ve yorumlarınızda özel premium rozeti\n\nAbonelik Google Play üzerinden yönetilir.',
    },
    // ── Hesap & Ayarlar ──
    {
      'q': 'Profil bilgilerimi nasıl değiştiririm?',
      'a':
          'Profil ekranınızda "Profili Düzenle" butonuna tıklayarak kullanıcı adınızı, biyografinizi, profil ve kapak fotoğrafınızı güncelleyebilirsiniz.',
    },
    {
      'q': 'Uygulama dilini nasıl değiştiririm?',
      'a':
          'Profil > Ayarlar > Dil bölümünden uygulama dilini Türkçe, İngilizce veya diğer desteklenen diller arasında değiştirebilirsiniz.',
    },
    {
      'q': 'Karanlık/Aydınlık modu nasıl değiştirilir?',
      'a':
          'Sağ üst menüdeki çekmece menüsünden tema değiştirme anahtarını kullanarak Gece Modu ve Gündüz Modu arasında geçiş yapabilirsiniz.',
    },
    {
      'q': 'Bildirimler nasıl yönetilir?',
      'a':
          'Üst çubuktaki zil ikonundan bildirimlerinize ulaşabilirsiniz. Yeni takipçi, bölüm beğenisi, yorum ve eşleşme gibi olaylardan bildirim alırsınız.',
    },
    {
      'q': 'Bir kullanıcıyı nasıl engellerim?',
      'a':
          'Engellemek istediğiniz kullanıcının profil sayfasına gidin ve menüden "Engelle" seçeneğini kullanın. Engellediğiniz kullanıcılar Ayarlar > Engellenen Kullanıcılar bölümünden yönetilebilir.',
    },
    {
      'q': 'Hesabımı nasıl silerim?',
      'a':
          'Profil > Ayarlar > Hesap Yönetimi bölümünden hesabınızı kalıcı olarak silebilirsiniz. Silme işlemi için şifre doğrulaması gerekir. Bu işlem geri alınamaz ve tüm hikayeleriniz, yorumlarınız ve verileriniz kalıcı olarak silinir.',
    },
  ];

  static const List<Map<String, String>> _faqEn = [
    // ── Reading ──
    {
      'q': 'How do I read a story?',
      'a':
          'Tap on any story from the Home or Explore page. On the story detail page, tap "Read" to start reading. In the reading screen, you can customize font size, font type, line spacing, and reading theme (Light, Dark, Sepia, Paper).',
    },
    {
      'q': 'How does text-to-speech (TTS) work?',
      'a':
          'In the reading screen, tap the speaker icon in the toolbar to activate Text-to-Speech mode. The app will read the chapter aloud to you. You can adjust reading speed and voice. Your progress is saved automatically.',
    },
    {
      'q': 'How do I comment on a chapter?',
      'a':
          'Tap the comment icon at the bottom of the reading screen to write a comment about the chapter. You can also select a paragraph to leave an inline comment directly on that specific section.',
    },
    {
      'q': 'How do I share a quote?',
      'a':
          'Long-press to select a text passage in the reading screen, then choose "Share Quote". Your quote is beautifully rendered with the story cover and can be shared on social media.',
    },
    // ── Writing ──
    {
      'q': 'How do I write a story?',
      'a':
          'Tap the "Write" button in the bottom menu to create a new story. Add a title, cover image, category, tags, and character info. Then choose between "Normal Story" or "Chat Story" format and start writing your chapters. The advanced rich text editor lets you format your text with various styles.',
    },
    {
      'q': 'What story formats are available?',
      'a':
          'Codex offers two main story formats:\n\n• Normal Story: Write chapters in traditional book-style format.\n• Chat Story: Tell your story in messaging format (WhatsApp-style dialogue).\n\nYou can add, edit, and publish chapters in both formats.',
    },
    {
      'q': 'Can I add voice notes to my story?',
      'a':
          'Yes! As an author, you can add voice notes to your chapters. Readers can listen to the author\'s voice note while reading. This feature strengthens the reader-author connection.',
    },
    // ── Story World ──
    {
      'q': 'What is Story World?',
      'a':
          'Story World is a special section that lets you detail a story\'s universe. It has three tabs:\n\n• Characters: Character profiles, traits, and relationships.\n• World & Glossary: Story-specific terms, locations, and concepts.\n• Timeline: Chronological ordering of events.\n\nAccess it via the "Explore Story World" button on the story detail page.',
    },
    // ── Coins & Economy ──
    {
      'q': 'What are Codex Coins and how do I earn them?',
      'a':
          'Codex Coins are the in-app virtual currency. You can earn them by:\n\n• Daily login\n• Reading stories\n• Leaving comments\n• Earning achievement badges\n• Ranking high on the Leaderboard\n\nYou can also purchase coins from the Coin Store via Google Play.',
    },
    {
      'q': 'How do I unlock locked chapters?',
      'a':
          'Some chapters in Original series stories may be locked. You can unlock them by spending coins. When you tap a locked chapter, the required coin amount is displayed. If you don\'t have enough, you\'ll be directed to the Coin Store.',
    },
    {
      'q': 'How do authors earn money?',
      'a':
          'Authors can convert a share of coin revenue from their locked chapters into real money. In your Wallet screen, you can see your gross earnings, tax deductions, and net earnings. Once you reach the minimum threshold, you can submit a withdrawal request.',
    },
    {
      'q': 'Can I tip an author?',
      'a':
          'Yes! Tap the "Gift" icon in the reading screen to send a coin tip to the author. It\'s a great way to show your appreciation and support.',
    },
    // ── Library & History ──
    {
      'q': 'How do I add a story to my library?',
      'a':
          'On a story\'s detail page, tap the "Add to Library" button to save it. Your library has two sections: Reading List (saved stories) and Downloads (stories saved for offline reading).',
    },
    {
      'q': 'How does offline reading work?',
      'a':
          'Tap the download button on the story detail page to save it to your device. Downloaded stories can be read without an internet connection. Access all your downloads from Library > Downloads tab.',
    },
    {
      'q': 'Where can I see my reading history?',
      'a':
          'Open the drawer menu (top-right) and tap "Reading History" to see all the stories you\'ve read, the last chapter you were on, and when you read them.',
    },
    // ── Podcast & Audio ──
    {
      'q': 'What is the Podcast Studio?',
      'a':
          'The Podcast Studio is a professional tool that lets you record audio narration for your stories. You can record, pause, add markers, adjust speed, and edit your recordings. Saved audio can be attached to your story chapters as narration.',
    },
    {
      'q': 'How do I listen to audio narrations?',
      'a':
          'Chapters with audio narration open a premium audio player featuring karaoke-style text tracking, an equalizer, bookmarking, speed control, sleep timer, and download options.',
    },
    // ── Match System ──
    {
      'q': 'What is the Match system?',
      'a':
          'Match is a social feature that connects you with readers who share similar reading tastes. Using a Tinder-like swipe interface, you can like or skip other users. When both users like each other, it\'s a match and you can start chatting. Use filter settings to set your preferred genre and language criteria.',
    },
    // ── Community ──
    {
      'q': 'What is the Discussions section?',
      'a':
          'Discussions is a community forum where members can post about stories or general topics. You can create posts, comment, like, and engage with others\' content.',
    },
    {
      'q': 'How do Reading Lists work?',
      'a':
          'You can create reading lists from your profile or the Explore section. Build themed collections to share with other users (e.g., "Best Fantasy Stories").',
    },
    {
      'q': 'How does chat/messaging work?',
      'a':
          'You can have one-on-one chats with other users using the in-app messaging feature. You can also join community Channels for group conversations organized around specific topics.',
    },
    // ── Leaderboard ──
    {
      'q': 'How does the Leaderboard work?',
      'a':
          'The Leaderboard ranks authors by various metrics:\n\n• Word count\n• Number of works\n• Read count\n• Chapter count\n• Rating score\n• Comment count\n• Follower count\n\nYou can filter by different metrics. The top 3 users are featured on a special podium.',
    },
    // ── Codex AI ──
    {
      'q': 'What is Codex AI?',
      'a':
          'Codex AI lets you chat with story characters using artificial intelligence. The AI model (Codex AI) runs entirely on your device, requires no internet, and your data never leaves your phone. Access character chat from the story detail page.',
    },
    // ── Premium ──
    {
      'q': 'What benefits does Premium membership offer?',
      'a':
          'Codex Premium monthly subscription provides:\n\n• Ad-free experience\n• 45 Codex Coins every month\n• Exclusive premium badge on your profile and comments\n\nSubscription is managed through Google Play.',
    },
    // ── Account & Settings ──
    {
      'q': 'How do I edit my profile?',
      'a':
          'On your profile screen, tap "Edit Profile" to update your username, bio, profile photo, and cover image.',
    },
    {
      'q': 'How do I change the app language?',
      'a':
          'Go to Profile > Settings > Language to switch between Turkish, English, and other supported languages.',
    },
    {
      'q': 'How do I switch between dark and light mode?',
      'a':
          'Use the theme toggle switch in the drawer menu (top-right) to switch between Dark Mode and Light Mode.',
    },
    {
      'q': 'How do I manage notifications?',
      'a':
          'Tap the bell icon in the top bar to access your notifications. You\'ll receive notifications for new followers, chapter likes, comments, and matches.',
    },
    {
      'q': 'How do I block a user?',
      'a':
          'Go to the user\'s profile and select "Block" from the menu. You can manage blocked users from Settings > Blocked Users.',
    },
    {
      'q': 'How do I delete my account?',
      'a':
          'Go to Profile > Settings > Account Management to permanently delete your account. Password verification is required. This action cannot be undone and will permanently remove all your stories, comments, and data.',
    },
  ];
}

class _FaqTile extends StatefulWidget {
  final String question;
  final String answer;
  final bool isDark;

  const _FaqTile({
    required this.question,
    required this.answer,
    required this.isDark,
  });

  @override
  State<_FaqTile> createState() => _FaqTileState();
}

class _FaqTileState extends State<_FaqTile> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        decoration: BoxDecoration(
          color: widget.isDark
              ? Colors.white.withValues(alpha: _expanded ? 0.08 : 0.04)
              : _expanded
                  ? Colors.white
                  : Colors.grey.shade100,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: _expanded
                ? Colors.orange.withValues(alpha: 0.4)
                : (widget.isDark ? Colors.white10 : Colors.grey.shade200),
          ),
          boxShadow: _expanded && !widget.isDark
              ? [
                  BoxShadow(
                    color: Colors.orange.withValues(alpha: 0.08),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
        ),
        child: InkWell(
          onTap: () => setState(() => _expanded = !_expanded),
          borderRadius: BorderRadius.circular(14),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        widget.question,
                        style: GoogleFonts.outfit(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                          color: widget.isDark ? Colors.white : Colors.black87,
                        ),
                      ),
                    ),
                    AnimatedRotation(
                      turns: _expanded ? 0.5 : 0,
                      duration: const Duration(milliseconds: 250),
                      child: Icon(
                        Icons.expand_more_rounded,
                        color: _expanded
                            ? Colors.orange
                            : (widget.isDark
                                ? Colors.white38
                                : Colors.grey.shade500),
                      ),
                    ),
                  ],
                ),
                AnimatedCrossFade(
                  firstChild: const SizedBox.shrink(),
                  secondChild: Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: Text(
                      widget.answer,
                      style: GoogleFonts.outfit(
                        fontSize: 13,
                        height: 1.6,
                        color: widget.isDark
                            ? Colors.white60
                            : Colors.grey.shade700,
                      ),
                    ),
                  ),
                  crossFadeState: _expanded
                      ? CrossFadeState.showSecond
                      : CrossFadeState.showFirst,
                  duration: const Duration(milliseconds: 250),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
