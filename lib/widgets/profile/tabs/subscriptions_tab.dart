import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

import '../../../screens/public_profile_screen.dart';
import '../../../theme/mobile_folio_theme.dart';
import '../../common/codex_cached_image.dart';
import '../../mobile/folio_bento.dart';
import '../../skeleton/skeleton_loaders.dart';

/// Publicly visible "Abonelikleri" (Subscriptions) profile tab.
/// Lists every writer that `userId` currently holds an active, unexpired subscription to.
class SubscriptionsTab extends StatefulWidget {
  final String userId;
  final bool isOwnProfile;

  const SubscriptionsTab({
    super.key,
    required this.userId,
    this.isOwnProfile = false,
  });

  @override
  State<SubscriptionsTab> createState() => _SubscriptionsTabState();
}

class _SubscriptionsTabState extends State<SubscriptionsTab> {
  Stream<QuerySnapshot>? _subsStream;

  @override
  void initState() {
    super.initState();
    _initStream();
  }

  @override
  void didUpdateWidget(covariant SubscriptionsTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.userId != widget.userId) {
      _initStream();
    }
  }

  void _initStream() {
    if (widget.userId.isEmpty) {
      _subsStream = null;
      return;
    }
    _subsStream = FirebaseFirestore.instance
        .collection('users')
        .doc(widget.userId)
        .collection('activeSubscriptions')
        .orderBy('subscribedAt', descending: true)
        .limit(50)
        .snapshots();
  }

  String get userId => widget.userId;
  bool get isOwnProfile => widget.isOwnProfile;

  String _formatDate(Timestamp? timestamp) {
    if (timestamp == null) return '';
    final d = timestamp.toDate();
    return '${d.day.toString().padLeft(2, '0')}.${d.month.toString().padLeft(2, '0')}.${d.year}';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;

    if (userId.isEmpty || _subsStream == null) {
      return const SizedBox.shrink();
    }

    return StreamBuilder<QuerySnapshot>(
      stream: _subsStream,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const SingleChildScrollView(
            padding: EdgeInsets.all(14),
            child: SearchResultSkeleton(count: 4),
          );
        }

        if (snapshot.hasError) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Text(
                l10n.subLoadError,
                style: FolioTypography.body(color: t.inkSecondary, fontSize: 13.5),
                textAlign: TextAlign.center,
              ),
            ),
          );
        }

        final now = DateTime.now();
        final activeDocs = (snapshot.data?.docs ?? []).where((doc) {
          final data = doc.data() as Map<String, dynamic>? ?? {};
          final rawExp = data['expiryDate'];
          DateTime? exp;
          if (rawExp is Timestamp) {
            exp = rawExp.toDate();
          } else if (rawExp is String) {
            exp = DateTime.tryParse(rawExp);
          }
          return exp != null && exp.isAfter(now);
        }).toList();

        if (activeDocs.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: FolioBentoCard(
                padding: const EdgeInsets.all(26),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        color: t.signalCoral.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: t.signalCoral.withValues(alpha: 0.25),
                        ),
                      ),
                      child: Icon(
                        Icons.volunteer_activism_outlined,
                        size: 28,
                        color: t.signalCoral,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      isOwnProfile
                          ? l10n.henuzHicbirYazaraAboneDegilsiniz
                          : l10n.subEmptyOtherTitle,
                      style: FolioTypography.display(
                        color: t.inkPrimary,
                        fontSize: 16.5,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      isOwnProfile
                          ? l10n.sevdiginizYazarlariDesteklemekIcin
                          : l10n.subEmptyOtherDesc,
                      style: FolioTypography.body(
                        color: t.inkSecondary,
                        fontSize: 13,
                        height: 1.45,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.fromLTRB(14, 14, 14, 96),
          itemCount: activeDocs.length + 1,
          itemBuilder: (context, index) {
            if (index == 0) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  children: [
                    FolioMonoBadge(
                      label: l10n.subActiveHeaderCount(activeDocs.length),
                      backgroundColor: t.signalCoral.withValues(alpha: 0.12),
                      textColor: t.signalCoral,
                      borderColor: t.signalCoral.withValues(alpha: 0.28),
                    ),
                  ],
                ),
              );
            }

            final doc = activeDocs[index - 1];
            final data = doc.data() as Map<String, dynamic>? ?? {};
            final String writerId =
                (data['writerId'] ?? doc.id).toString().trim();
            final String writerName =
                (data['writerName'] ?? l10n.author).toString().trim();
            final String? writerPic = data['writerPic']?.toString();
            final Timestamp? firstSubAt =
                (data['firstSubscribedAt'] ?? data['subscribedAt'])
                    as Timestamp?;
            final Timestamp? expiryTs = data['expiryDate'] as Timestamp?;
            final int daysLeft = expiryTs != null
                ? expiryTs.toDate().difference(now).inDays.clamp(0, 365)
                : 0;

            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: FolioBentoCard(
                padding: const EdgeInsets.all(14),
                borderRadius: FolioMetrics.midRadius,
                onTap: () {
                  if (writerId.isEmpty) return;
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => PublicProfileScreen(userId: writerId),
                    ),
                  );
                },
                child: Row(
                  children: [
                    CodexAvatar(
                      imageUrl: writerPic,
                      name: writerName,
                      radius: 23,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            writerName.isEmpty ? l10n.author : writerName,
                            style: FolioTypography.body(
                              color: t.inkPrimary,
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 3),
                          Row(
                            children: [
                              Icon(
                                Icons.stars_rounded,
                                size: 12.5,
                                color: t.signalCoral,
                              ),
                              const SizedBox(width: 4),
                              Expanded(
                                child: Text(
                                  firstSubAt != null
                                      ? l10n.subSinceDate(_formatDate(firstSubAt))
                                      : l10n.subActiveWriterLabel,
                                  style: FolioTypography.mono(
                                    color: t.inkMuted,
                                    fontSize: 11,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    if (isOwnProfile && daysLeft <= 3)
                      FolioMonoBadge(
                        label: l10n.subDaysLeftShort(daysLeft),
                        backgroundColor: Colors.amber.withValues(alpha: 0.16),
                        textColor: Colors.amber.shade800,
                        borderColor: Colors.amber.withValues(alpha: 0.4),
                      )
                    else
                      FolioMonoBadge(
                        label: l10n.subBadgeUpper,
                        backgroundColor:
                            const Color(0xFF10B981).withValues(alpha: 0.12),
                        textColor: const Color(0xFF059669),
                        borderColor:
                            const Color(0xFF10B981).withValues(alpha: 0.35),
                      ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
