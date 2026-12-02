import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import '../../../services/challenge_service.dart';
import '../../../services/currency_service.dart';
import '../../../services/discussion_service.dart';
import '../../../services/streak_service.dart';
import '../../../services/wallet_service.dart';
import '../../../services/wrapped_service.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/common/codex_cached_image.dart';
import '../../../widgets/skeleton/skeleton_loaders.dart';
import '../story_detail/web_story_detail_screen.dart';
import '../widgets/web_app_shell.dart';
import 'web_public_profile_screen.dart';

class _WebSettingsSubpageScaffold extends StatelessWidget {
  final String title;
  final String? subtitle;
  final IconData icon;
  final Color accent;
  final String returnPath;
  final Widget? trailing;
  final Widget body;

  const _WebSettingsSubpageScaffold({
    required this.title,
    this.subtitle,
    required this.icon,
    this.accent = Colors.orange,
    required this.returnPath,
    this.trailing,
    required this.body,
  });

  @override
  Widget build(BuildContext context) {
    final tokens = CodexTokens.of(context);
    final isWide = MediaQuery.sizeOf(context).width >= 760;

    return WebAppShell(
      selectedTabIndex: 6,
      returnPath: returnPath,
      returnTitle: '$title - Codex',
      constrainContent: false,
      child: SingleChildScrollView(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1080),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: isWide ? 36 : 16, vertical: 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    padding: EdgeInsets.all(isWide ? 24 : 18),
                    decoration: BoxDecoration(
                      color: tokens.surfaceCard,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: tokens.borderSubtle),
                    ),
                    child: Wrap(
                      spacing: 14,
                      runSpacing: 12,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      alignment: WrapAlignment.spaceBetween,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              onPressed: () => Navigator.maybePop(context),
                              icon: Icon(Icons.arrow_back_rounded, color: tokens.textPrimary),
                            ),
                            const SizedBox(width: 6),
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: accent.withValues(alpha: 0.14),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(icon, color: accent, size: 22),
                            ),
                            const SizedBox(width: 14),
                            Flexible(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    title,
                                    style: GoogleFonts.outfit(
                                      fontSize: isWide ? 22 : 18,
                                      fontWeight: FontWeight.w800,
                                      color: tokens.textPrimary,
                                    ),
                                  ),
                                  if (subtitle != null && subtitle!.isNotEmpty) ...[
                                    const SizedBox(height: 2),
                                    Text(
                                      subtitle!,
                                      style: GoogleFonts.outfit(
                                        fontSize: 13,
                                        color: tokens.textSecondary,
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          ],
                        ),
                        if (trailing != null) trailing!,
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  body,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _WebEmptyCard extends StatelessWidget {
  final IconData icon;
  final String message;
  final String? subtitle;
  final Color accent;

  const _WebEmptyCard({
    required this.icon,
    required this.message,
    this.subtitle,
    this.accent = Colors.orange,
  });

  @override
  Widget build(BuildContext context) {
    final tokens = CodexTokens.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 48),
      decoration: BoxDecoration(
        color: tokens.surfaceCard,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: tokens.borderSubtle),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: accent.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 42, color: accent),
          ),
          const SizedBox(height: 16),
          Text(
            message,
            textAlign: TextAlign.center,
            style: GoogleFonts.outfit(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: tokens.textPrimary,
            ),
          ),
          if (subtitle != null && subtitle!.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              subtitle!,
              textAlign: TextAlign.center,
              style: GoogleFonts.outfit(fontSize: 13, color: tokens.textSecondary),
            ),
          ],
        ],
      ),
    );
  }
}

// ─── 1. BLOCKED USERS ────────────────────────────────────────────────────────
class WebBlockedUsersPage extends StatefulWidget {
  const WebBlockedUsersPage({super.key});

  @override
  State<WebBlockedUsersPage> createState() => _WebBlockedUsersPageState();
}

class _WebBlockedUsersPageState extends State<WebBlockedUsersPage> {
  final DiscussionService _service = DiscussionService();
  late Future<List<Map<String, dynamic>>> _future;

  @override
  void initState() {
    super.initState();
    _future = _service.getBlockedUsers();
  }

  void _reload() {
    setState(() => _future = _service.getBlockedUsers());
  }

  Future<void> _unblock(String userId) async {
    await _service.unblockUser(userId);
    if (mounted) _reload();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final tokens = CodexTokens.of(context);

    return _WebSettingsSubpageScaffold(
      title: l10n.blockUser,
      icon: Icons.block_flipped,
      returnPath: '/blocked-users',
      body: FutureBuilder<List<Map<String, dynamic>>>(
        future: _future,
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.waiting) {
            return const NotificationListSkeleton(count: 5);
          }
          if (snap.hasError) {
            return _WebEmptyCard(
              icon: Icons.error_outline_rounded,
              message: l10n.error(snap.error.toString()),
              accent: Colors.redAccent,
            );
          }
          final users = snap.data ?? const [];
          if (users.isEmpty) {
            return _WebEmptyCard(
              icon: Icons.block_rounded,
              message: l10n.noBlockedUsers,
            );
          }

          return Container(
            decoration: BoxDecoration(
              color: tokens.surfaceCard,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: tokens.borderSubtle),
            ),
            child: ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.all(12),
              itemCount: users.length,
              separatorBuilder: (_, __) => Divider(height: 1, color: tokens.borderSubtle),
              itemBuilder: (context, i) {
                final u = users[i];
                final id = (u['userId'] ?? u['id'] ?? '').toString();
                final name = (u['userName'] ?? u['name'] ?? l10n.anonymous).toString();
                final pic = (u['profilePic'] ?? u['photoURL'] ?? '').toString();
                return ListTile(
                  leading: CodexAvatar(imageUrl: pic, name: name, radius: 22),
                  title: Text(
                    name,
                    style: GoogleFonts.outfit(fontWeight: FontWeight.w700, color: tokens.textPrimary),
                  ),
                  trailing: OutlinedButton(
                    onPressed: id.isEmpty ? null : () => _unblock(id),
                    child: Text(l10n.unblock),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

// ─── 2. SUBSCRIPTIONS & SUBSCRIBERS ──────────────────────────────────────────
class WebSubscriptionsPage extends StatefulWidget {
  final String currentUserId;
  final int initialTabIndex;

  const WebSubscriptionsPage({
    super.key,
    required this.currentUserId,
    this.initialTabIndex = 0,
  });

  @override
  State<WebSubscriptionsPage> createState() => _WebSubscriptionsPageState();
}

class _WebSubscriptionsPageState extends State<WebSubscriptionsPage> {
  late int _tabIndex;

  @override
  void initState() {
    super.initState();
    _tabIndex = widget.initialTabIndex.clamp(0, 1);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final tokens = CodexTokens.of(context);
    final isSubscriberTab = _tabIndex == 1;
    final collectionName = isSubscriberTab ? 'subscribers' : 'activeSubscriptions';

    return _WebSettingsSubpageScaffold(
      title: isSubscriberTab ? l10n.mySubscribers : l10n.mySubscriptionsTitle,
      icon: Icons.subscriptions_rounded,
      accent: Colors.amber,
      returnPath: isSubscriberTab ? '/subscribers' : '/subscriptions',
      trailing: SegmentedButton<int>(
        segments: [
          ButtonSegment(value: 0, label: Text(l10n.mySubscriptionsTitle)),
          ButtonSegment(value: 1, label: Text(l10n.mySubscribers)),
        ],
        selected: {_tabIndex},
        onSelectionChanged: (s) => setState(() => _tabIndex = s.first),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: widget.currentUserId.isEmpty
            ? null
            : FirebaseFirestore.instance
                .collection('users')
                .doc(widget.currentUserId)
                .collection(collectionName)
                .orderBy('subscribedAt', descending: true)
                .limit(100)
                .snapshots(),
        builder: (context, snap) {
          if (widget.currentUserId.isEmpty) {
            return _WebEmptyCard(icon: Icons.lock_outline_rounded, message: l10n.loginRequired);
          }
          if (snap.connectionState == ConnectionState.waiting) {
            return const NotificationListSkeleton(count: 5);
          }
          if (snap.hasError) {
            return _WebEmptyCard(
              icon: Icons.error_outline_rounded,
              message: l10n.error(snap.error.toString()),
              accent: Colors.redAccent,
            );
          }
          final docs = snap.data?.docs ?? const [];
          if (docs.isEmpty) {
            return _WebEmptyCard(
              icon: isSubscriberTab ? Icons.people_outline : Icons.person_add_disabled,
              message: isSubscriberTab
                  ? l10n.henuzAbonenizBulunmuyor
                  : l10n.henuzHicbirYazaraAboneDegilsiniz,
              accent: Colors.amber,
            );
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: tokens.surfaceCard,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: tokens.borderSubtle),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.stars_rounded, color: Colors.amber, size: 28),
                    const SizedBox(width: 12),
                    Text(
                      '${isSubscriberTab ? l10n.toplamAbone : l10n.toplamAbonelik}: ${docs.length}',
                      style: GoogleFonts.outfit(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: tokens.textPrimary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Container(
                decoration: BoxDecoration(
                  color: tokens.surfaceCard,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: tokens.borderSubtle),
                ),
                child: ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: const EdgeInsets.all(12),
                  itemCount: docs.length,
                  separatorBuilder: (_, __) => Divider(height: 1, color: tokens.borderSubtle),
                  itemBuilder: (context, i) {
                    final doc = docs[i];
                    final data = doc.data() as Map<String, dynamic>;
                    final targetId = (isSubscriberTab
                            ? (data['readerId'] ?? doc.id)
                            : (data['writerId'] ?? doc.id))
                        .toString();
                    final targetName = (isSubscriberTab
                            ? data['readerName']
                            : data['writerName'])
                        ?.toString() ??
                        l10n.anonymous;
                    final targetPic = (isSubscriberTab
                            ? data['readerPic']
                            : data['writerPic'])
                        ?.toString();
                    final ts = data['subscribedAt'] as Timestamp?;
                    final dateText = ts != null ? DateFormat.yMMMd().format(ts.toDate()) : '';

                    return ListTile(
                      leading: CodexAvatar(imageUrl: targetPic, name: targetName, radius: 22),
                      title: Text(
                        targetName,
                        style: GoogleFonts.outfit(fontWeight: FontWeight.w700, color: tokens.textPrimary),
                      ),
                      subtitle: dateText.isNotEmpty
                          ? Text(dateText, style: GoogleFonts.outfit(fontSize: 12, color: tokens.textSecondary))
                          : null,
                      trailing: const Icon(Icons.chevron_right_rounded),
                      onTap: targetId.isEmpty
                          ? null
                          : () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => WebPublicProfileScreen(userId: targetId),
                                ),
                              );
                            },
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

// ─── 3. STORY PRICING SETTINGS ───────────────────────────────────────────────
class WebStoryPricingPage extends StatelessWidget {
  const WebStoryPricingPage({super.key});

  Future<void> _editPricing(
    BuildContext context,
    String storyId,
    String title,
    int initialPrice,
    int initialDiscount,
  ) async {
    final l10n = AppLocalizations.of(context)!;
    final tokens = CodexTokens.of(context);
    int price = initialPrice;
    int discount = initialDiscount;

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => AlertDialog(
          backgroundColor: tokens.surfaceCard,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Text(title, style: GoogleFonts.outfit(fontWeight: FontWeight.bold)),
          content: SizedBox(
            width: 420,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${l10n.localeName == 'tr' ? 'Bölüm Ücreti' : 'Chapter Price'}: $price Coin',
                  style: GoogleFonts.outfit(fontWeight: FontWeight.w600),
                ),
                Slider(
                  value: price.toDouble().clamp(1, 50),
                  min: 1,
                  max: 50,
                  divisions: 49,
                  activeColor: Colors.orange,
                  onChanged: (v) => setModalState(() => price = v.round()),
                ),
                const SizedBox(height: 12),
                Text(
                  '${l10n.localeName == 'tr' ? 'Toplu Alım İndirimi' : 'Bulk Discount'}: %$discount',
                  style: GoogleFonts.outfit(fontWeight: FontWeight.w600),
                ),
                Slider(
                  value: discount.toDouble().clamp(0, 70),
                  min: 0,
                  max: 70,
                  divisions: 14,
                  activeColor: Colors.teal,
                  onChanged: (v) => setModalState(() => discount = v.round()),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l10n.cancel)),
            ElevatedButton(
              onPressed: () async {
                final messenger = ScaffoldMessenger.of(context);
                Navigator.pop(ctx);
                await FirebaseFirestore.instance.collection('stories').doc(storyId).update({
                  'customChapterPrice': price,
                  'buyAllDiscount': discount,
                });
                messenger.showSnackBar(
                  SnackBar(
                    content: Text(l10n.fiyatlandirmaGuncellendi),
                    backgroundColor: Colors.teal,
                  ),
                );
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.orange, foregroundColor: Colors.white),
              child: Text(l10n.save),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final tokens = CodexTokens.of(context);
    final uid = FirebaseAuth.instance.currentUser?.uid ?? '';
    final isTr = l10n.localeName == 'tr';

    return _WebSettingsSubpageScaffold(
      title: isTr ? 'Eser Ücretlendirme Ayarları' : 'Story Pricing Settings',
      subtitle: isTr
          ? 'Codex Originals eserleriniz için bölüm ücreti ve toplu alım indirimini belirleyin.'
          : 'Configure chapter pricing and bulk unlock discounts for your original stories.',
      icon: Icons.price_change_rounded,
      accent: Colors.teal,
      returnPath: '/pricing-settings',
      body: uid.isEmpty
          ? _WebEmptyCard(icon: Icons.lock_outline_rounded, message: l10n.loginRequired)
          : StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance
                  .collection('stories')
                  .where('authorId', isEqualTo: uid)
                  .where('isOriginal', isEqualTo: true)
                  .snapshots(),
              builder: (context, snap) {
                if (snap.connectionState == ConnectionState.waiting) {
                  return const SearchResultSkeleton(count: 4);
                }
                if (snap.hasError) {
                  return _WebEmptyCard(
                    icon: Icons.error_outline_rounded,
                    message: l10n.error(snap.error.toString()),
                    accent: Colors.redAccent,
                  );
                }
                final docs = snap.data?.docs ?? const [];
                if (docs.isEmpty) {
                  return _WebEmptyCard(
                    icon: Icons.auto_stories_outlined,
                    message: l10n.noStoriesYet,
                    accent: Colors.teal,
                  );
                }

                return Container(
                  decoration: BoxDecoration(
                    color: tokens.surfaceCard,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: tokens.borderSubtle),
                  ),
                  child: ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: const EdgeInsets.all(14),
                    itemCount: docs.length,
                    separatorBuilder: (_, __) => Divider(height: 1, color: tokens.borderSubtle),
                    itemBuilder: (context, i) {
                      final doc = docs[i];
                      final data = doc.data() as Map<String, dynamic>;
                      final title = (data['title'] ?? l10n.untitled).toString();
                      final coverUrl = (data['coverUrl'] ?? '').toString();
                      final price = (data['customChapterPrice'] as num?)?.toInt() ?? 5;
                      final discount = (data['buyAllDiscount'] as num?)?.toInt() ?? 20;

                      return ListTile(
                        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: coverUrl.isNotEmpty
                              ? CodexCachedImage(
                                  imageUrl: coverUrl,
                                  width: 44,
                                  height: 60,
                                  fit: BoxFit.cover,
                                  memCacheWidth: 120,
                                )
                              : Container(
                                  width: 44,
                                  height: 60,
                                  color: tokens.surfaceElevated,
                                  child: const Icon(Icons.menu_book_rounded),
                                ),
                        ),
                        title: Text(
                          title,
                          style: GoogleFonts.outfit(fontWeight: FontWeight.w700, color: tokens.textPrimary),
                        ),
                        subtitle: Text(
                          '$price Coin / ${l10n.chapter} • %$discount ${isTr ? 'indirim' : 'discount'}',
                          style: GoogleFonts.outfit(fontSize: 13, color: tokens.textSecondary),
                        ),
                        trailing: ElevatedButton.icon(
                          onPressed: () => _editPricing(context, doc.id, title, price, discount),
                          icon: const Icon(Icons.tune_rounded, size: 16),
                          label: Text(l10n.edit),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.teal,
                            foregroundColor: Colors.white,
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}

// ─── 4. WRITER WALLET ────────────────────────────────────────────────────────
class WebWalletPage extends StatefulWidget {
  const WebWalletPage({super.key});

  @override
  State<WebWalletPage> createState() => _WebWalletPageState();
}

class _WebWalletPageState extends State<WebWalletPage> {
  static const double _coinToTLRate = 3.0;
  static const double _coinToUSDRate = 0.20;
  static const double _giftTax = 0.20;
  static const double _subTax = 0.30;
  static const double _minWithdrawTL = 200.0;
  static const double _minWithdrawUSD = 25.0;

  double _usdRate = 34.0;

  @override
  void initState() {
    super.initState();
    _loadUsdRate();
  }

  Future<void> _loadUsdRate() async {
    final rate = await CurrencyService.getUsdRate();
    if (mounted) setState(() => _usdRate = rate);
  }

  Future<void> _showWithdrawalDialog(
    BuildContext context, {
    required String uid,
    required bool isLocal,
    required double maxAmount,
    required double minLimit,
    required String currencySym,
  }) async {
    final l10n = AppLocalizations.of(context)!;
    final tokens = CodexTokens.of(context);
    final nameCtrl = TextEditingController();
    final ibanCtrl = TextEditingController();
    final amountCtrl = TextEditingController(text: maxAmount.toStringAsFixed(0));
    bool isLoading = false;

    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => AlertDialog(
          backgroundColor: tokens.surfaceCard,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Text(l10n.writerWallet, style: GoogleFonts.outfit(fontWeight: FontWeight.bold)),
          content: SizedBox(
            width: 440,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameCtrl,
                  decoration: InputDecoration(
                    labelText: l10n.fullName,
                    border: const OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: ibanCtrl,
                  decoration: InputDecoration(
                    labelText: isLocal ? 'IBAN' : 'IBAN / PayPal',
                    border: const OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: amountCtrl,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  decoration: InputDecoration(
                    labelText: '${l10n.amount} ($currencySym)',
                    border: const OutlineInputBorder(),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: isLoading ? null : () => Navigator.pop(ctx),
              child: Text(l10n.cancel),
            ),
            ElevatedButton(
              onPressed: isLoading
                  ? null
                  : () async {
                      final fullName = nameCtrl.text.trim();
                      final paymentInfo = ibanCtrl.text.trim();
                      final amount = double.tryParse(amountCtrl.text.trim()) ?? 0;
                      final messenger = ScaffoldMessenger.of(context);

                      if (fullName.isEmpty || paymentInfo.isEmpty) {
                        messenger.showSnackBar(SnackBar(content: Text(l10n.fillAllFields)));
                        return;
                      }
                      if (amount < minLimit) {
                        messenger.showSnackBar(
                          SnackBar(content: Text('${l10n.minWithdrawLimit} $minLimit $currencySym')),
                        );
                        return;
                      }
                      if (amount > maxAmount) {
                        messenger.showSnackBar(SnackBar(content: Text(l10n.insufficientBalance)));
                        return;
                      }

                      setModalState(() => isLoading = true);
                      try {
                        await FirebaseFirestore.instance.collection('withdrawal_requests').add({
                          'userId': uid,
                          'fullName': fullName,
                          'paymentInfo': paymentInfo,
                          'iban': paymentInfo,
                          'amount': amount,
                          'currency': currencySym,
                          'status': 'pending',
                          'requestedAt': FieldValue.serverTimestamp(),
                        });
                        if (ctx.mounted) Navigator.pop(ctx);
                        if (mounted) {
                          messenger.showSnackBar(
                            SnackBar(content: Text(l10n.requestReceived), backgroundColor: Colors.green),
                          );
                        }
                      } catch (e) {
                        if (ctx.mounted) setModalState(() => isLoading = false);
                        if (mounted) {
                          messenger.showSnackBar(
                            SnackBar(content: Text(l10n.error(e.toString())), backgroundColor: Colors.redAccent),
                          );
                        }
                      }
                    },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.orange, foregroundColor: Colors.white),
              child: Text(l10n.send),
            ),
          ],
        ),
      ),
    ).whenComplete(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        nameCtrl.dispose();
        ibanCtrl.dispose();
        amountCtrl.dispose();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final tokens = CodexTokens.of(context);
    final user = FirebaseAuth.instance.currentUser;
    final locale = Localizations.localeOf(context);
    final isLocal = locale.countryCode == 'TR' || locale.languageCode == 'tr';
    final currencySym = isLocal ? '₺' : '\$';

    return _WebSettingsSubpageScaffold(
      title: l10n.writerWallet,
      icon: Icons.account_balance_wallet_rounded,
      returnPath: '/wallet',
      body: user == null
          ? _WebEmptyCard(icon: Icons.lock_outline_rounded, message: l10n.loginRequired)
          : StreamBuilder<DocumentSnapshot>(
              stream: FirebaseFirestore.instance.collection('users').doc(user.uid).snapshots(),
              builder: (context, snap) {
                if (!snap.hasData) return const WalletSkeleton();
                final data = snap.data!.data() as Map<String, dynamic>?;
                if (data == null) {
                  return Center(
                    child: ElevatedButton(
                      onPressed: () => WalletService.createWallet(user.uid, user.email ?? '', user.displayName),
                      child: Text(l10n.activateWallet),
                    ),
                  );
                }

                final stats = (data['stats'] as Map<String, dynamic>?) ?? {};
                final earnedCoins = (stats['earnedCoins'] as num?)?.toInt() ?? 0;
                final subNetTL = (stats['subscriptionRevenue'] as num?)?.toDouble() ?? 0.0;

                final coinGross = isLocal ? earnedCoins * _coinToTLRate : earnedCoins * _coinToUSDRate;
                final coinNet = coinGross * (1 - _giftTax);
                final subNet = isLocal ? subNetTL : (subNetTL / _usdRate);
                final totalNet = coinNet + subNet;
                final minLimit = isLocal ? _minWithdrawTL : _minWithdrawUSD;
                final canWithdraw = totalNet >= minLimit;

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(28),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF1E1B4B), Color(0xFF312E81)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Wrap(
                        spacing: 20,
                        runSpacing: 16,
                        alignment: WrapAlignment.spaceBetween,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n.writerWallet,
                                style: GoogleFonts.outfit(color: Colors.white70, fontSize: 13),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                '${totalNet.toStringAsFixed(2)} $currencySym',
                                style: GoogleFonts.outfit(
                                  color: Colors.white,
                                  fontSize: 36,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ],
                          ),
                          ElevatedButton.icon(
                            onPressed: canWithdraw
                                ? () => _showWithdrawalDialog(
                                      context,
                                      uid: user.uid,
                                      isLocal: isLocal,
                                      maxAmount: totalNet,
                                      minLimit: minLimit,
                                      currencySym: currencySym,
                                    )
                                : null,
                            icon: const Icon(Icons.payments_rounded),
                            label: Text(l10n.localeName == 'tr' ? 'Para Çek' : 'Withdraw'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.orange,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(
                          child: _walletMetricCard(
                            tokens: tokens,
                            title: l10n.giftAndSales,
                            value: '${coinNet.toStringAsFixed(2)} $currencySym',
                            sub: '$earnedCoins Coins (-${(_giftTax * 100).toInt()}%)',
                            icon: Icons.card_giftcard_rounded,
                            color: Colors.orange,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _walletMetricCard(
                            tokens: tokens,
                            title: l10n.subscriptionRevenue,
                            value: '${subNet.toStringAsFixed(2)} $currencySym',
                            sub: '-${(_subTax * 100).toInt()}%',
                            icon: Icons.auto_awesome_rounded,
                            color: const Color(0xFF6C5CE7),
                          ),
                        ),
                      ],
                    ),
                  ],
                );
              },
            ),
    );
  }

  Widget _walletMetricCard({
    required CodexTokens tokens,
    required String title,
    required String value,
    required String sub,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: tokens.surfaceCard,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: tokens.borderSubtle),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color),
          const SizedBox(height: 12),
          Text(title, style: GoogleFonts.outfit(fontSize: 13, color: tokens.textSecondary)),
          const SizedBox(height: 4),
          Text(
            value,
            style: GoogleFonts.outfit(fontSize: 22, fontWeight: FontWeight.w800, color: tokens.textPrimary),
          ),
          const SizedBox(height: 2),
          Text(sub, style: GoogleFonts.outfit(fontSize: 12, color: tokens.textMuted)),
        ],
      ),
    );
  }
}

// ─── 5. BOOK CLUB ────────────────────────────────────────────────────────────
class WebBookClubPage extends StatefulWidget {
  const WebBookClubPage({super.key});

  @override
  State<WebBookClubPage> createState() => _WebBookClubPageState();
}

class _WebBookClubPageState extends State<WebBookClubPage> {
  final String _uid = FirebaseAuth.instance.currentUser?.uid ?? '';

  Future<void> _showCreateClubDialog() async {
    final l10n = AppLocalizations.of(context)!;
    final tokens = CodexTokens.of(context);
    final nameCtrl = TextEditingController();
    final descCtrl = TextEditingController();

    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: tokens.surfaceCard,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(l10n.bookClubCreate, style: GoogleFonts.outfit(fontWeight: FontWeight.bold)),
        content: SizedBox(
          width: 420,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameCtrl,
                decoration: InputDecoration(
                  labelText: l10n.bookClubDefaultName,
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: descCtrl,
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: l10n.descriptionIntroLabel,
                  border: const OutlineInputBorder(),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l10n.cancel)),
          ElevatedButton(
            onPressed: () async {
              final name = nameCtrl.text.trim();
              final desc = descCtrl.text.trim();
              if (name.isEmpty || _uid.isEmpty) return;
              await FirebaseFirestore.instance.collection('book_clubs').add({
                'name': name,
                'description': desc,
                'creatorId': _uid,
                'members': [_uid],
                'createdAt': FieldValue.serverTimestamp(),
              });
              if (ctx.mounted) Navigator.pop(ctx);
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.orange, foregroundColor: Colors.white),
            child: Text(l10n.create),
          ),
        ],
      ),
    ).whenComplete(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        nameCtrl.dispose();
        descCtrl.dispose();
      });
    });
  }

  Future<void> _toggleJoin(String clubId, bool isMember) async {
    if (_uid.isEmpty) return;
    await FirebaseFirestore.instance.collection('book_clubs').doc(clubId).update({
      'members': isMember ? FieldValue.arrayRemove([_uid]) : FieldValue.arrayUnion([_uid]),
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final tokens = CodexTokens.of(context);
    final isTr = l10n.localeName == 'tr';

    return _WebSettingsSubpageScaffold(
      title: isTr ? 'Kitap Kulübü' : 'Book Club',
      icon: Icons.auto_stories_rounded,
      accent: Colors.indigoAccent,
      returnPath: '/book-club',
      trailing: _uid.isEmpty
          ? null
          : ElevatedButton.icon(
              onPressed: _showCreateClubDialog,
              icon: const Icon(Icons.add_rounded),
              label: Text(l10n.bookClubCreate),
              style: ElevatedButton.styleFrom(
                backgroundColor: tokens.accentPrimary,
                foregroundColor: Colors.white,
              ),
            ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('book_clubs')
            .orderBy('createdAt', descending: true)
            .limit(30)
            .snapshots(),
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.waiting) {
            return const SearchResultSkeleton(count: 4);
          }
          final docs = snap.data?.docs ?? const [];
          if (docs.isEmpty) {
            return _WebEmptyCard(
              icon: Icons.auto_stories_outlined,
              message: l10n.bookClubNoClubs,
              accent: Colors.indigoAccent,
            );
          }

          return LayoutBuilder(
            builder: (context, constraints) {
              final cols = constraints.maxWidth > 760 ? 2 : 1;
              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: cols,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 2.2,
                ),
                itemCount: docs.length,
                itemBuilder: (context, i) {
                  final doc = docs[i];
                  final data = doc.data() as Map<String, dynamic>;
                  final name = (data['name'] ?? l10n.bookClubDefaultName).toString();
                  final desc = (data['description'] ?? '').toString();
                  final storyId = (data['storyId'] ?? '').toString();
                  final storyTitle = (data['storyTitle'] ?? '').toString();
                  final coverUrl = (data['storyCoverUrl'] ?? '').toString();
                  final members = (data['members'] as List?) ?? const [];
                  final isMember = _uid.isNotEmpty && members.contains(_uid);

                  return Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: tokens.surfaceCard,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: tokens.borderSubtle),
                    ),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: coverUrl.isNotEmpty
                              ? CodexCachedImage(
                                  imageUrl: coverUrl,
                                  width: 64,
                                  height: 92,
                                  fit: BoxFit.cover,
                                  memCacheWidth: 160,
                                )
                              : Container(
                                  width: 64,
                                  height: 92,
                                  color: Colors.indigoAccent.withValues(alpha: 0.14),
                                  child: const Icon(Icons.menu_book_rounded, color: Colors.indigoAccent),
                                ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: GoogleFonts.outfit(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: tokens.textPrimary,
                                ),
                              ),
                              if (storyTitle.isNotEmpty)
                                InkWell(
                                  onTap: storyId.isEmpty
                                      ? null
                                      : () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (_) => WebStoryDetailScreen(
                                                storyId: storyId,
                                                storyTitle: storyTitle,
                                                imageUrl: coverUrl,
                                              ),
                                            ),
                                          );
                                        },
                                  child: Text(
                                    storyTitle,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: GoogleFonts.outfit(fontSize: 13, color: Colors.orange),
                                  ),
                                ),
                              if (desc.isNotEmpty) ...[
                                const SizedBox(height: 4),
                                Text(
                                  desc,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: GoogleFonts.outfit(fontSize: 12, color: tokens.textSecondary),
                                ),
                              ],
                              const Spacer(),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    '${members.length} ${isTr ? 'üye' : 'members'}',
                                    style: GoogleFonts.outfit(fontSize: 12, color: tokens.textMuted),
                                  ),
                                  OutlinedButton(
                                    onPressed: _uid.isEmpty ? null : () => _toggleJoin(doc.id, isMember),
                                    child: Text(
                                      isMember ? (isTr ? 'Ayrıl' : 'Leave') : (isTr ? 'Katıl' : 'Join'),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}

// ─── 6. WRITING MARATHON ─────────────────────────────────────────────────────
class WebWritingMarathonPage extends StatelessWidget {
  const WebWritingMarathonPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final tokens = CodexTokens.of(context);
    final uid = FirebaseAuth.instance.currentUser?.uid ?? '';
    final isTr = l10n.localeName == 'tr';

    return _WebSettingsSubpageScaffold(
      title: isTr ? 'Yazma Maratonu' : 'Writing Marathon',
      icon: Icons.speed_rounded,
      accent: Colors.deepOrange,
      returnPath: '/writing-marathon',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.marathonActiveEvents,
            style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold, color: tokens.textPrimary),
          ),
          const SizedBox(height: 12),
          StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance
                .collection('events')
                .where('status', isEqualTo: 'active')
                .orderBy('startDate', descending: true)
                .snapshots(),
            builder: (context, snap) {
              if (!snap.hasData) return const SearchResultSkeleton(count: 2);
              final docs = snap.data!.docs;
              if (docs.isEmpty) {
                return _WebEmptyCard(
                  icon: Icons.event_note_rounded,
                  message: l10n.marathonNoEvents,
                  subtitle: l10n.marathonComingSoon,
                  accent: Colors.deepOrange,
                );
              }
              return Column(
                children: docs.map((doc) {
                  final d = doc.data() as Map<String, dynamic>;
                  final title = (d['title'] ?? 'Maraton').toString();
                  final desc = (d['description'] ?? '').toString();
                  final target = (d['target'] as num?)?.toInt() ?? 50000;
                  final participants = (d['participants'] as List?) ?? const [];
                  final isJoined = uid.isNotEmpty && participants.contains(uid);
                  return Container(
                    margin: const EdgeInsets.only(bottom: 14),
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      color: tokens.surfaceCard,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: tokens.borderSubtle),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                title,
                                style: GoogleFonts.outfit(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: tokens.textPrimary,
                                ),
                              ),
                              if (desc.isNotEmpty) ...[
                                const SizedBox(height: 4),
                                Text(desc, style: GoogleFonts.outfit(fontSize: 13, color: tokens.textSecondary)),
                              ],
                              const SizedBox(height: 6),
                              Text(
                                '${NumberFormat.decimalPattern().format(target)} ${isTr ? 'kelime hedefi' : 'word goal'} • ${participants.length} ${isTr ? 'katılımcı' : 'participants'}',
                                style: GoogleFonts.outfit(fontSize: 12, color: Colors.orange),
                              ),
                            ],
                          ),
                        ),
                        ElevatedButton(
                          onPressed: uid.isEmpty || isJoined
                              ? null
                              : () async {
                                  await FirebaseFirestore.instance.collection('events').doc(doc.id).update({
                                    'participants': FieldValue.arrayUnion([uid]),
                                  });
                                },
                          style: ElevatedButton.styleFrom(backgroundColor: Colors.deepOrange, foregroundColor: Colors.white),
                          child: Text(isJoined ? (isTr ? 'Katıldın' : 'Joined') : (isTr ? 'Katıl' : 'Join')),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              );
            },
          ),
          const SizedBox(height: 28),
          Text(
            l10n.marathonLeaderboard,
            style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold, color: tokens.textPrimary),
          ),
          const SizedBox(height: 12),
          StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance
                .collection('users')
                .orderBy('stats.written_words', descending: true)
                .limit(20)
                .snapshots(),
            builder: (context, snap) {
              if (!snap.hasData) return const NotificationListSkeleton(count: 5);
              final docs = snap.data!.docs;
              return Container(
                decoration: BoxDecoration(
                  color: tokens.surfaceCard,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: tokens.borderSubtle),
                ),
                child: ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: const EdgeInsets.all(10),
                  itemCount: docs.length,
                  separatorBuilder: (_, __) => Divider(height: 1, color: tokens.borderSubtle),
                  itemBuilder: (context, i) {
                    final doc = docs[i];
                    final u = doc.data() as Map<String, dynamic>;
                    final stats = (u['stats'] as Map<String, dynamic>?) ?? {};
                    final words = (stats['written_words'] as num?)?.toInt() ?? 0;
                    final name = (u['name'] ?? u['displayName'] ?? u['username'] ?? l10n.author).toString();
                    final pic = (u['profilePic'] ?? u['photoURL'] ?? u['profileImageUrl'] ?? '').toString();
                    return ListTile(
                      leading: CodexAvatar(imageUrl: pic, name: name, radius: 18),
                      title: Text('${i + 1}. $name', style: GoogleFonts.outfit(fontWeight: FontWeight.w700)),
                      trailing: Text(
                        '${NumberFormat.decimalPattern().format(words)} ${l10n.kelimeSuffix}',
                        style: GoogleFonts.outfit(fontWeight: FontWeight.bold, color: Colors.orange),
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => WebPublicProfileScreen(userId: doc.id)),
                        );
                      },
                    );
                  },
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

// ─── 7. WRITING STREAK ───────────────────────────────────────────────────────
class WebWritingStreakPage extends StatefulWidget {
  const WebWritingStreakPage({super.key});

  @override
  State<WebWritingStreakPage> createState() => _WebWritingStreakPageState();
}

class _WebWritingStreakPageState extends State<WebWritingStreakPage> {
  final StreakService _service = StreakService();
  bool _loading = true;
  StreakInfo _info = StreakInfo.empty;
  Map<String, int> _days = {};
  bool _canRescue = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final results = await Future.wait([
      _service.getStreakInfo(),
      _service.getWritingDays(days: 60),
      _service.isStreakAtRisk(),
    ]);
    if (!mounted) return;
    setState(() {
      _info = results[0] as StreakInfo;
      _days = results[1] as Map<String, int>;
      _canRescue = results[2] as bool;
      _loading = false;
    });
  }

  Future<void> _rescue() async {
    final ok = await _service.rescueStreak();
    if (!mounted) return;
    final l10n = AppLocalizations.of(context)!;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          ok
              ? (l10n.localeName == 'tr' ? 'Seri kurtarıldı!' : 'Streak rescued!')
              : l10n.insufficientCoins,
        ),
      ),
    );
    if (ok) _load();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final tokens = CodexTokens.of(context);
    final isTr = l10n.localeName == 'tr';

    return _WebSettingsSubpageScaffold(
      title: l10n.writingStreak,
      subtitle: l10n.writingStreakDesc,
      icon: Icons.local_fire_department_rounded,
      accent: Colors.orangeAccent,
      returnPath: '/writing-streak',
      body: _loading
          ? const NotificationListSkeleton(count: 3)
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: tokens.surfaceCard,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: tokens.borderSubtle),
                  ),
                  child: Wrap(
                    spacing: 24,
                    runSpacing: 16,
                    alignment: WrapAlignment.spaceBetween,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      _statBox(tokens, isTr ? 'Mevcut Seri' : 'Current Streak', '${_info.currentStreak} ${isTr ? 'gün' : 'days'}', Colors.orange),
                      _statBox(tokens, isTr ? 'En Uzun Seri' : 'Best Streak', '${_info.maxStreak} ${isTr ? 'gün' : 'days'}', Colors.amber),
                      _statBox(tokens, isTr ? 'Toplam Kelime' : 'Written Words', NumberFormat.decimalPattern().format(_info.totalWrittenWords), Colors.teal),
                      if (_canRescue)
                        ElevatedButton.icon(
                          onPressed: _rescue,
                          icon: const Icon(Icons.shield_rounded),
                          label: Text(isTr ? 'Seriyi Kurtar (10 Coin)' : 'Rescue Streak (10 Coins)'),
                          style: ElevatedButton.styleFrom(backgroundColor: Colors.orange, foregroundColor: Colors.white),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: tokens.surfaceCard,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: tokens.borderSubtle),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isTr ? 'Son 60 Gün Aktivitesi' : 'Last 60 Days Activity',
                        style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.bold, color: tokens.textPrimary),
                      ),
                      const SizedBox(height: 14),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: List.generate(60, (idx) {
                          final day = DateTime.now().subtract(Duration(days: 59 - idx));
                          final key = '${day.year}-${day.month.toString().padLeft(2, '0')}-${day.day.toString().padLeft(2, '0')}';
                          final words = _days[key] ?? 0;
                          return Tooltip(
                            message: '$key: $words',
                            child: Container(
                              width: 18,
                              height: 18,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(4),
                                color: words > 0
                                    ? Colors.orange.withValues(alpha: words >= 500 ? 0.95 : 0.45)
                                    : tokens.surfaceElevated,
                              ),
                            ),
                          );
                        }),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }

  Widget _statBox(CodexTokens tokens, String label, String value, Color accent) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: GoogleFonts.outfit(fontSize: 13, color: tokens.textSecondary)),
        const SizedBox(height: 4),
        Text(value, style: GoogleFonts.outfit(fontSize: 24, fontWeight: FontWeight.w900, color: accent)),
      ],
    );
  }
}

// ─── 8. READING CHALLENGES ───────────────────────────────────────────────────
class WebReadingChallengesPage extends StatefulWidget {
  const WebReadingChallengesPage({super.key});

  @override
  State<WebReadingChallengesPage> createState() => _WebReadingChallengesPageState();
}

class _WebReadingChallengesPageState extends State<WebReadingChallengesPage> {
  final ChallengeService _service = ChallengeService();
  List<ReadingChallenge> _active = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
  }

  Future<void> _load() async {
    final l10n = AppLocalizations.of(context)!;
    final list = await _service.getActiveChallenges(l10n);
    if (!mounted) return;
    setState(() {
      _active = list;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final tokens = CodexTokens.of(context);
    final isTr = l10n.localeName == 'tr';
    final templates = _service.getTemplates(l10n);

    return _WebSettingsSubpageScaffold(
      title: isTr ? 'Okuma Hedefleri' : 'Reading Challenges',
      icon: Icons.flag_rounded,
      accent: Colors.green,
      returnPath: '/reading-challenges',
      body: _loading
          ? const NotificationListSkeleton(count: 4)
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (_active.isNotEmpty) ...[
                  Text(
                    isTr ? 'Aktif Hedeflerin' : 'Your Active Challenges',
                    style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold, color: tokens.textPrimary),
                  ),
                  const SizedBox(height: 12),
                  ..._active.map((c) => Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: tokens.surfaceCard,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(color: tokens.borderSubtle),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('${c.icon} ${c.title}', style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.bold)),
                                Text('${c.current} / ${c.target}', style: GoogleFonts.outfit(fontWeight: FontWeight.bold, color: Colors.green)),
                              ],
                            ),
                            const SizedBox(height: 10),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(6),
                              child: LinearProgressIndicator(value: c.progress, minHeight: 8, color: Colors.green),
                            ),
                          ],
                        ),
                      )),
                  const SizedBox(height: 24),
                ],
                Text(
                  isTr ? 'Hedef Seç & Başla' : 'Choose a Challenge',
                  style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold, color: tokens.textPrimary),
                ),
                const SizedBox(height: 12),
                ...templates.map((t) => Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: tokens.surfaceCard,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: tokens.borderSubtle),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('${t.icon} ${t.title}', style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 4),
                          Text(t.description, style: GoogleFonts.outfit(fontSize: 13, color: tokens.textSecondary)),
                          const SizedBox(height: 12),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: t.suggestedTargets.map((target) {
                              return ActionChip(
                                label: Text('$target'),
                                onPressed: () async {
                                  await _service.joinChallenge(challengeType: t.type, target: target);
                                  if (mounted) _load();
                                },
                              );
                            }).toList(),
                          ),
                        ],
                      ),
                    )),
              ],
            ),
    );
  }
}

// ─── 9. CODEX WRAPPED ────────────────────────────────────────────────────────
class WebCodexWrappedPage extends StatefulWidget {
  const WebCodexWrappedPage({super.key});

  @override
  State<WebCodexWrappedPage> createState() => _WebCodexWrappedPageState();
}

class _WebCodexWrappedPageState extends State<WebCodexWrappedPage> {
  final WrappedService _service = WrappedService();
  WrappedData? _data;
  bool _loading = true;
  int _index = 0;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final data = await _service.generateWrapped();
    if (!mounted) return;
    setState(() {
      _data = data;
      _loading = false;
    });
  }

  Color _parseHex(String hex) {
    final cleaned = hex.replaceAll('#', '');
    final value = int.tryParse(cleaned.length == 6 ? 'FF$cleaned' : cleaned, radix: 16);
    return value != null ? Color(value) : const Color(0xFF6C5CE7);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final cards = _data?.toCards(l10n) ?? const <WrappedCard>[];

    return _WebSettingsSubpageScaffold(
      title: l10n.codexWrapped1,
      icon: Icons.auto_graph_rounded,
      accent: Colors.pinkAccent,
      returnPath: '/wrapped',
      body: _loading
          ? const NotificationListSkeleton(count: 3)
          : cards.isEmpty
              ? _WebEmptyCard(icon: Icons.auto_graph_rounded, message: l10n.noDataFound, accent: Colors.pinkAccent)
              : Column(
                  children: [
                    Container(
                      constraints: const BoxConstraints(maxWidth: 620, minHeight: 340),
                      width: double.infinity,
                      padding: const EdgeInsets.all(36),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: cards[_index].gradient.map(_parseHex).toList(),
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(28),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(cards[_index].emoji, style: const TextStyle(fontSize: 48)),
                          const SizedBox(height: 16),
                          Text(
                            cards[_index].title,
                            textAlign: TextAlign.center,
                            style: GoogleFonts.outfit(color: Colors.white70, fontSize: 16, fontWeight: FontWeight.w600),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            cards[_index].value,
                            textAlign: TextAlign.center,
                            style: GoogleFonts.outfit(color: Colors.white, fontSize: 48, fontWeight: FontWeight.w900),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            cards[_index].subtitle,
                            textAlign: TextAlign.center,
                            style: GoogleFonts.outfit(color: Colors.white, fontSize: 15),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconButton.filledTonal(
                          onPressed: _index > 0 ? () => setState(() => _index--) : null,
                          icon: const Icon(Icons.arrow_back_rounded),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Text('${_index + 1} / ${cards.length}', style: GoogleFonts.outfit(fontWeight: FontWeight.bold)),
                        ),
                        IconButton.filledTonal(
                          onPressed: _index + 1 < cards.length ? () => setState(() => _index++) : null,
                          icon: const Icon(Icons.arrow_forward_rounded),
                        ),
                      ],
                    ),
                  ],
                ),
    );
  }
}
