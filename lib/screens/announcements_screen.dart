import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../services/platform_announcement_service.dart';
import '../services/popup_announcement_service.dart';
import '../theme/mobile_folio_theme.dart';
import '../widgets/common/codex_cached_image.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';
import '../widgets/skeleton/skeleton_loaders.dart';

/// Editorial Kinetic Folio ("MonoFolio") platform updates, release notes, and
/// official announcements feed with automatic 60-language localization.
class AnnouncementsScreen extends StatefulWidget {
  final String? initialAnnouncementId;

  const AnnouncementsScreen({
    super.key,
    this.initialAnnouncementId,
  });

  @override
  State<AnnouncementsScreen> createState() => _AnnouncementsScreenState();
}

class _AnnouncementsScreenState extends State<AnnouncementsScreen> {
  final PlatformAnnouncementService _service =
      PlatformAnnouncementService.instance;

  List<PlatformAnnouncement> _items = const [];
  bool _isLoading = true;
  String _selectedCategory = 'all';
  int _sessionBaselineSeenMs = 0;
  bool _openedInitialDetail = false;

  /// Runtime resolved translations keyed by announcement ID for the active locale.
  final Map<String, ({String title, String body, String? actionLabel, bool autoTranslated})>
      _resolvedCache = {};

  @override
  void initState() {
    super.initState();
    _sessionBaselineSeenMs = _service.getLastSeenMs();
    _loadAnnouncements();
  }

  Future<void> _loadAnnouncements({bool forceRefresh = false}) async {
    if (forceRefresh && mounted) {
      setState(() => _isLoading = true);
    }
    final items = await _service.getPublishedAnnouncements(
      forceRefresh: forceRefresh,
    );
    if (!mounted) return;

    setState(() {
      _items = items;
      _isLoading = false;
    });

    // Immediately clear unread drawer counter while preserving `_sessionBaselineSeenMs`
    // so newly arrived items still display their "NEW" indicator during this visit.
    await _service.markAllAsRead(items);

    // Pre-translate any item missing the current device/app language in background.
    _hydrateMissingTranslations(items);

    if (!_openedInitialDetail &&
        widget.initialAnnouncementId != null &&
        widget.initialAnnouncementId!.isNotEmpty) {
      final target = items.where((e) => e.id == widget.initialAnnouncementId);
      if (target.isNotEmpty) {
        _openedInitialDetail = true;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) _openDetailSheet(target.first);
        });
      }
    }
  }

  Future<void> _hydrateMissingTranslations(
    List<PlatformAnnouncement> items,
  ) async {
    if (!mounted || items.isEmpty) return;
    final lang = PopupAnnouncementService.getDeviceOrBrowserLanguage(context);
    final preferred = PopupAnnouncementService.getPreferredLanguages(context);

    for (final item in items) {
      if (!mounted) return;
      if (item.hasDirectTranslation(lang) || item.sourceLang == lang) continue;
      if (_resolvedCache.containsKey('${item.id}:$lang')) continue;
      final resolved =
          await _service.resolveLocalizedContent(item, lang, preferred);
      if (!mounted) return;
      setState(() {
        _resolvedCache['${item.id}:$lang'] = resolved;
      });
    }
  }

  ({String title, String body, String? actionLabel, bool autoTranslated})
      _getDisplayContent(
    PlatformAnnouncement item,
    String lang,
    List<String> preferred,
  ) {
    final cached = _resolvedCache['${item.id}:$lang'];
    if (cached != null) return cached;
    return (
      title: item.resolveTitle(lang, preferred),
      body: item.resolveBody(lang, preferred),
      actionLabel: item.resolveActionLabel(lang, preferred),
      autoTranslated: lang != item.sourceLang && item.hasDirectTranslation(lang),
    );
  }

  Color _categoryAccent(String category, FolioTokens t) {
    switch (category) {
      case 'update':
        return t.signalCoral;
      case 'feature':
        return t.petrolTeal;
      case 'news':
        return t.statusWarning;
      case 'maintenance':
        return t.inkSecondary;
      default:
        return t.signalCoral;
    }
  }

  IconData _categoryIcon(String category) {
    switch (category) {
      case 'update':
        return Icons.rocket_launch_rounded;
      case 'feature':
        return Icons.auto_awesome_rounded;
      case 'news':
        return Icons.newspaper_rounded;
      case 'maintenance':
        return Icons.campaign_rounded;
      default:
        return Icons.campaign_rounded;
    }
  }

  String _categoryLabel(String category, AppLocalizations l10n) {
    switch (category) {
      case 'update':
        return l10n.updatesCategoryUpdate;
      case 'feature':
        return l10n.updatesCategoryFeature;
      case 'news':
        return l10n.updatesCategoryNews;
      case 'maintenance':
        return l10n.updatesCategoryMaintenance;
      default:
        return l10n.updatesFilterAll;
    }
  }

  String _formatDate(DateTime dt, String localeCode) {
    try {
      return DateFormat.yMMMd(localeCode).format(dt);
    } catch (_) {
      return DateFormat('yyyy-MM-dd').format(dt);
    }
  }

  Future<void> _launchActionUrl(String url) async {
    final uri = Uri.tryParse(url.trim());
    if (uri == null) return;
    try {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (e) {
      debugPrint('Announcement URL launch error: $e');
    }
  }

  void _openDetailSheet(PlatformAnnouncement item) {
    HapticFeedback.selectionClick();
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final lang = PopupAnnouncementService.getDeviceOrBrowserLanguage(context);
    final preferred = PopupAnnouncementService.getPreferredLanguages(context);
    final display = _getDisplayContent(item, lang, preferred);
    final accent = _categoryAccent(item.category, t);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetCtx) {
        return DraggableScrollableSheet(
          initialChildSize: 0.78,
          minChildSize: 0.5,
          maxChildSize: 0.94,
          expand: false,
          builder: (_, scrollController) {
            return Container(
              decoration: BoxDecoration(
                color: t.bgCanvas,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(FolioMetrics.outerRadius + 4),
                ),
                border: Border(
                  top: BorderSide(color: t.borderSubtle, width: 1),
                ),
              ),
              child: Column(
                children: [
                  const SizedBox(height: 10),
                  Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: t.borderSubtle,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(18, 14, 14, 10),
                    child: Row(
                      children: [
                        FolioMonoBadge(
                          label: folioUpper(
                            context,
                            _categoryLabel(item.category, l10n),
                          ),
                          backgroundColor: accent.withValues(alpha: 0.14),
                          textColor: accent,
                          borderColor: accent.withValues(alpha: 0.35),
                        ),
                        if (item.versionTag != null) ...[
                          const SizedBox(width: 8),
                          FolioMonoBadge(
                            label: item.versionTag!,
                            backgroundColor: t.surfaceElevated,
                            textColor: t.inkPrimary,
                            borderColor: t.borderSubtle,
                          ),
                        ],
                        const Spacer(),
                        FolioIconButton(
                          icon: Icons.share_rounded,
                          size: 36,
                          onPressed: () {
                            SharePlus.instance.share(
                              ShareParams(
                                text:
                                    '${display.title}\n\n${display.body}\n\nhttps://codexstories.com',
                              ),
                            );
                          },
                        ),
                        const SizedBox(width: 8),
                        FolioIconButton(
                          icon: Icons.close_rounded,
                          size: 36,
                          onPressed: () => Navigator.pop(sheetCtx),
                        ),
                      ],
                    ),
                  ),
                  Divider(height: 1, color: t.borderSubtle),
                  Expanded(
                    child: ListView(
                      controller: scrollController,
                      padding: const EdgeInsets.fromLTRB(20, 18, 20, 32),
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.schedule_rounded,
                              size: 13,
                              color: t.inkMuted,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              _formatDate(item.createdAt, lang),
                              style: FolioTypography.mono(
                                color: t.inkMuted,
                                fontSize: 11,
                              ),
                            ),
                            if (display.autoTranslated) ...[
                              const SizedBox(width: 10),
                              Icon(
                                Icons.translate_rounded,
                                size: 13,
                                color: t.petrolTeal,
                              ),
                              const SizedBox(width: 4),
                              Flexible(
                                child: Text(
                                  l10n.updatesAutoTranslatedHint,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: FolioTypography.mono(
                                    color: t.petrolTeal,
                                    fontSize: 10,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          display.title,
                          style: FolioTypography.display(
                            color: t.inkPrimary,
                            fontSize: 23,
                            height: 1.2,
                            letterSpacing: -0.6,
                          ),
                        ),
                        if (item.imageUrl != null &&
                            item.imageUrl!.startsWith('http')) ...[
                          const SizedBox(height: 16),
                          ClipRRect(
                            borderRadius:
                                BorderRadius.circular(FolioMetrics.midRadius),
                            child: AspectRatio(
                              aspectRatio: 16 / 9,
                              child: CodexCachedImage(
                                imageUrl: item.imageUrl!,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                        ],
                        const SizedBox(height: 18),
                        FolioBentoCard(
                          padding: const EdgeInsets.all(18),
                          borderRadius: FolioMetrics.midRadius,
                          child: SelectableText(
                            display.body,
                            style: FolioTypography.body(
                              color: t.inkPrimary,
                              fontSize: 15,
                              height: 1.65,
                            ),
                          ),
                        ),
                        if (item.actionUrl != null &&
                            item.actionUrl!.isNotEmpty) ...[
                          const SizedBox(height: 18),
                          FolioTactileButton(
                            label: display.actionLabel ?? l10n.popupInspectNow,
                            leadingIcon: Icons.open_in_new_rounded,
                            onPressed: () => _launchActionUrl(item.actionUrl!),
                          ),
                        ],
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
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final lang = PopupAnnouncementService.getDeviceOrBrowserLanguage(context);
    final preferred = PopupAnnouncementService.getPreferredLanguages(context);

    final filtered = _selectedCategory == 'all'
        ? _items
        : _items.where((e) => e.category == _selectedCategory).toList();

    final unreadInSessionCount = _items
        .where(
          (e) => _service.isUnread(e, baselineMs: _sessionBaselineSeenMs),
        )
        .length;

    return Scaffold(
      backgroundColor: t.bgCanvas,
      appBar: AppBar(
        backgroundColor: t.bgCanvas,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        toolbarHeight: 62,
        leadingWidth: 64,
        leading: Padding(
          padding: const EdgeInsets.only(left: 12),
          child: Center(
            child: FolioIconButton(
              icon: Icons.arrow_back_rounded,
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ),
        title: Row(
          children: [
            Flexible(
              child: FolioMonoBadge(
                label: folioUpper(context, l10n.updatesAndNews),
                fontSize: 12,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 5,
                ),
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Center(
              child: FolioIconButton(
                icon: Icons.refresh_rounded,
                onPressed: () => _loadAnnouncements(forceRefresh: true),
              ),
            ),
          ),
        ],
      ),
      body: RefreshIndicator(
        color: t.signalCoral,
        backgroundColor: t.surfaceCard,
        onRefresh: () => _loadAnnouncements(forceRefresh: true),
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(
            parent: BouncingScrollPhysics(),
          ),
          slivers: [
            // Editorial Masthead Banner (Kinetic Folio)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 6, 16, 14),
                child: FolioBentoCard(
                  backgroundColor: t.contrastBlock,
                  borderColor: t.contrastBlock,
                  borderRadius: FolioMetrics.outerRadius,
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 9,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: t.signalCoral,
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              folioUpper(context, l10n.updatesTitle),
                              style: FolioTypography.mono(
                                color: Colors.white,
                                fontSize: 9.5,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 1.0,
                              ),
                            ),
                          ),
                          const Spacer(),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.translate_rounded,
                                  size: 12,
                                  color: t.contrastInk.withValues(alpha: 0.9),
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  lang.toUpperCase(),
                                  style: FolioTypography.mono(
                                    color: t.contrastInk,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        l10n.updatesAndNews,
                        style: FolioTypography.display(
                          color: t.contrastInk,
                          fontSize: 22,
                          letterSpacing: -0.5,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        l10n.updatesAndNewsSubtitle,
                        style: FolioTypography.body(
                          color: t.contrastInk.withValues(alpha: 0.78),
                          fontSize: 12.5,
                          height: 1.4,
                        ),
                      ),
                      if (unreadInSessionCount > 0) ...[
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: t.signalCoral.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(999),
                            border: Border.all(
                              color: t.signalCoral.withValues(alpha: 0.5),
                              width: FolioMetrics.hairline,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 7,
                                height: 7,
                                decoration: BoxDecoration(
                                  color: t.signalCoral,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                '$unreadInSessionCount ${folioUpper(context, l10n.updatesNewBadge)}',
                                style: FolioTypography.mono(
                                  color: t.contrastInk,
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),

            // Category Filter Strip
            SliverToBoxAdapter(
              child: SizedBox(
                height: 42,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  children: [
                    for (final cat in const [
                      'all',
                      'update',
                      'feature',
                      'news',
                      'maintenance',
                    ])
                      Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: _buildFilterChip(cat, l10n, t),
                      ),
                  ],
                ),
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 12)),

            // Content Feed
            if (_isLoading)
              const SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: SearchResultSkeleton(count: 4),
                ),
              )
            else if (filtered.isEmpty)
              SliverFillRemaining(
                hasScrollBody: false,
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: FolioBentoCard(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 30,
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 54,
                            height: 54,
                            decoration: BoxDecoration(
                              color: t.signalCoral.withValues(alpha: 0.12),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Icon(
                              Icons.campaign_rounded,
                              color: t.signalCoral,
                              size: 28,
                            ),
                          ),
                          const SizedBox(height: 14),
                          Text(
                            l10n.updatesEmptyTitle,
                            textAlign: TextAlign.center,
                            style: FolioTypography.display(
                              color: t.inkPrimary,
                              fontSize: 17,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            l10n.updatesEmptySubtitle,
                            textAlign: TextAlign.center,
                            style: FolioTypography.body(
                              color: t.inkSecondary,
                              fontSize: 13,
                              height: 1.45,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 36),
                sliver: SliverList.separated(
                  itemCount: filtered.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final item = filtered[index];
                    final display = _getDisplayContent(item, lang, preferred);
                    final accent = _categoryAccent(item.category, t);
                    final isNew = _service.isUnread(
                      item,
                      baselineMs: _sessionBaselineSeenMs,
                    );

                    return FolioBentoCard(
                      onTap: () => _openDetailSheet(item),
                      padding: const EdgeInsets.all(16),
                      borderRadius: FolioMetrics.outerRadius,
                      borderColor: isNew
                          ? t.signalCoral.withValues(alpha: 0.55)
                          : t.borderSubtle,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Meta Strip (overflow-proof Wrap across all 60 locales)
                          Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              Container(
                                width: 28,
                                height: 28,
                                decoration: BoxDecoration(
                                  color: accent.withValues(alpha: 0.14),
                                  borderRadius: BorderRadius.circular(
                                    FolioMetrics.innerRadius,
                                  ),
                                ),
                                child: Icon(
                                  _categoryIcon(item.category),
                                  color: accent,
                                  size: 15,
                                ),
                              ),
                              FolioMonoBadge(
                                label: folioUpper(
                                  context,
                                  _categoryLabel(item.category, l10n),
                                ),
                                backgroundColor: accent.withValues(alpha: 0.12),
                                textColor: accent,
                                borderColor: accent.withValues(alpha: 0.3),
                                fontSize: 9.5,
                              ),
                              if (item.versionTag != null)
                                FolioMonoBadge(
                                  label: item.versionTag!,
                                  backgroundColor: t.surfaceElevated,
                                  textColor: t.inkPrimary,
                                  borderColor: t.borderSubtle,
                                  fontSize: 9.5,
                                ),
                              if (item.isPinned)
                                Icon(
                                  Icons.push_pin_rounded,
                                  size: 13,
                                  color: t.statusWarning,
                                ),
                              if (isNew)
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 7,
                                    vertical: 2.5,
                                  ),
                                  decoration: BoxDecoration(
                                    color: t.signalCoral,
                                    borderRadius: BorderRadius.circular(999),
                                  ),
                                  child: Text(
                                    folioUpper(context, l10n.updatesNewBadge),
                                    style: FolioTypography.mono(
                                      color: Colors.white,
                                      fontSize: 9,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                              Text(
                                _formatDate(item.createdAt, lang),
                                style: FolioTypography.mono(
                                  color: t.inkMuted,
                                  fontSize: 10,
                                ),
                              ),
                            ],
                          ),

                          if (item.imageUrl != null &&
                              item.imageUrl!.startsWith('http')) ...[
                            const SizedBox(height: 12),
                            ClipRRect(
                              borderRadius:
                                  BorderRadius.circular(FolioMetrics.midRadius),
                              child: AspectRatio(
                                aspectRatio: 16 / 8.5,
                                child: CodexCachedImage(
                                  imageUrl: item.imageUrl!,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ],

                          const SizedBox(height: 12),
                          Text(
                            display.title,
                            style: FolioTypography.display(
                              color: t.inkPrimary,
                              fontSize: 17,
                              height: 1.25,
                              letterSpacing: -0.35,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            display.body,
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                            style: FolioTypography.body(
                              color: t.inkSecondary,
                              fontSize: 13.5,
                              height: 1.5,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              if (display.autoTranslated)
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.translate_rounded,
                                      size: 12,
                                      color: t.petrolTeal,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      lang.toUpperCase(),
                                      style: FolioTypography.mono(
                                        color: t.petrolTeal,
                                        fontSize: 10,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ],
                                ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  display.actionLabel ?? l10n.popupInspectNow,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  textAlign: TextAlign.end,
                                  style: FolioTypography.mono(
                                    color: t.signalCoral,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 4),
                              Icon(
                                Icons.arrow_forward_rounded,
                                size: 14,
                                color: t.signalCoral,
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterChip(
    String category,
    AppLocalizations l10n,
    FolioTokens t,
  ) {
    final bool selected = _selectedCategory == category;
    final label = _categoryLabel(category, l10n);
    return GestureDetector(
      onTap: () {
        HapticFeedback.selectionClick();
        setState(() => _selectedCategory = category);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? t.contrastBlock : t.surfaceCard,
          borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
          border: Border.all(
            color: selected ? t.contrastBlock : t.borderSubtle,
            width: FolioMetrics.hairline,
          ),
        ),
        child: Center(
          child: Text(
            label,
            style: FolioTypography.display(
              color: selected ? t.contrastInk : t.inkPrimary,
              fontSize: 12.5,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
