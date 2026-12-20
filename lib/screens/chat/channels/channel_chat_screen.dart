import 'dart:async';
import 'dart:ui' as ui;
import 'package:any_link_preview/any_link_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:codex_app/services/channel_service.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:codex_app/widgets/chat/channel_member_drawer.dart';
import 'package:codex_app/widgets/chat/channel_drawer.dart';
import 'package:codex_app/screens/chat/channels/channel_info_screen.dart';
import 'package:codex_app/screens/auth_screen.dart';
import 'package:codex_app/screens/public_profile_screen.dart';
import 'package:codex_app/screens/story_detail_screen.dart';
import 'package:codex_app/theme/mobile_folio_theme.dart';
import 'package:codex_app/widgets/common/codex_cached_image.dart';
import 'package:codex_app/widgets/mobile/folio_bento.dart';
import 'package:codex_app/widgets/mobile/folio_buttons.dart';
import 'package:codex_app/widgets/skeleton/skeleton_loaders.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

class ChannelChatScreen extends StatefulWidget {
  final String channelId;
  final String channelName;
  final String channelImage;
  final String ownerId;

  const ChannelChatScreen({
    super.key,
    required this.channelId,
    required this.channelName,
    required this.channelImage,
    required this.ownerId,
  });

  @override
  State<ChannelChatScreen> createState() => _ChannelChatScreenState();
}

class _ChannelChatScreenState extends State<ChannelChatScreen> {
  final ChannelService _channelService = ChannelService();
  final TextEditingController _messageController = TextEditingController();
  final String currentUserId = FirebaseAuth.instance.currentUser?.uid ?? "";
  final ScrollController _scrollController = ScrollController();
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  String? _currentRoomId;
  String _currentRoomName = 'general';
  String _currentRoomType = 'text';

  bool _isMember = false;
  DateTime? _mutedUntil;
  Map<String, dynamic>? _replyingTo;

  // Tracked Firestore subscriptions (CRITICAL billing fix: ALL cancelled in dispose!)
  StreamSubscription<DocumentSnapshot<Map<String, dynamic>>>? _channelSub;
  StreamSubscription<DocumentSnapshot<Map<String, dynamic>>>? _memberSub;
  StreamSubscription<QuerySnapshot<Map<String, dynamic>>>? _pollsSub;
  StreamSubscription<DocumentSnapshot<Map<String, dynamic>>>? _sprintSub;
  Timer? _sprintTickTimer;
  bool _isDisposed = false;

  // Throttled presence + cached current user profile (ZERO per-message reads!)
  static DateTime? _lastPresenceWriteAt;
  static String? _cachedMeUid;
  static Map<String, dynamic>? _cachedMeData;
  static Map<String, dynamic>? _cachedPrivateAccount;

  // Featured Book ("Currently Reading") & Club Metadata (VIP / Mature / Polls / Sprint / Pinned)
  Map<String, dynamic> _channelData = const <String, dynamic>{};
  String? _featuredStoryId;
  String? _featuredStoryTitle;
  String? _featuredStoryCover;
  bool _isVipClub = false;
  int _minCoinCost = 0;
  bool _isMatureClub = false;
  bool _isMinorAccount = false;
  List<QueryDocumentSnapshot<Map<String, dynamic>>> _activePolls = [];
  bool _pollsExpanded = false;
  Map<String, dynamic>? _activeSprint;
  Map<String, dynamic>? _latestPinnedMessage;

  // Cursor-paginated older messages + cached live stream (eliminates 1,800 reads/min rebuild leak!)
  List<QueryDocumentSnapshot<Map<String, dynamic>>> _olderMessages = [];
  bool _loadingOlder = false;
  bool _hasMoreOlder = true;
  Stream<QuerySnapshot>? _cachedMessagesStream;
  String? _cachedMessagesStreamRoomKey;

  Stream<QuerySnapshot> _getMessagesStream() {
    final key = '${widget.channelId}::${_currentRoomId ?? ''}';
    if (_cachedMessagesStream == null || _cachedMessagesStreamRoomKey != key) {
      _cachedMessagesStreamRoomKey = key;
      _cachedMessagesStream = _channelService.streamMessages(
        widget.channelId,
        roomId: _currentRoomId,
        limit: 30,
      );
    }
    return _cachedMessagesStream!;
  }

  // Slow Mode + default 2s flood shield
  int _slowModeCooldown = 0; // seconds
  DateTime? _lastMessageTime;
  Timer? _cooldownTimer;
  String _currentUserRole = 'member';
  String _channelType = 'general';
  // Search
  bool _isSearching = false;
  final TextEditingController _searchController = TextEditingController();
  List<DocumentSnapshot> _searchResults = [];

  void _showPinnedMessages() {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: t.surfaceCard,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
            side: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
          ),
          title: Text(
            l10n.pinnedMessages,
            style: FolioTypography.display(color: t.inkPrimary, fontSize: 18),
          ),
          content: SizedBox(
            width: double.maxFinite,
            child: FutureBuilder<List<QueryDocumentSnapshot<Map<String, dynamic>>>>(
              future: _channelService.fetchPinnedMessages(
                widget.channelId,
                roomId: _currentRoomId,
              ),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const CommentListSkeleton(count: 3);
                }
                final docs = snapshot.data ?? const [];
                if (docs.isEmpty) {
                  return Text(
                    l10n.noPinnedMessages,
                    style: FolioTypography.body(color: t.inkSecondary, fontSize: 14),
                  );
                }
                return ListView.builder(
                  shrinkWrap: true,
                  itemCount: docs.length,
                  itemBuilder: (context, index) {
                    final data = docs[index].data();
                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(Icons.push_pin_rounded, color: t.signalCoral, size: 18),
                      title: Text(
                        (data['content'] ?? '').toString(),
                        style: FolioTypography.body(color: t.inkPrimary, fontSize: 14),
                      ),
                      subtitle: Text(
                        l10n.pinnedBy((data['senderName'] ?? '').toString()),
                        style: FolioTypography.mono(color: t.inkMuted, fontSize: 10.5),
                      ),
                    );
                  },
                );
              },
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                l10n.close,
                style: FolioTypography.body(color: t.signalCoral, fontWeight: FontWeight.w700),
              ),
            ),
          ],
        );
      },
    );
  }

  Future<void> _showFeaturedBookPicker() async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _FeaturedBookPickerSheet(
        channelId: widget.channelId,
        channelService: _channelService,
        featuredStoryId: _featuredStoryId,
      ),
    );
  }

  Future<Map<String, dynamic>> _ensureCachedMe() async {
    if (currentUserId.isEmpty) return const <String, dynamic>{};
    if (_cachedMeUid == currentUserId && _cachedMeData != null) {
      final minor = ChannelService.isMinorFromUserDocs(
          _cachedMeData, _cachedPrivateAccount);
      if (mounted && _isMinorAccount != minor) {
        setState(() => _isMinorAccount = minor);
      }
      return _cachedMeData!;
    }
    final userFuture = FirebaseFirestore.instance
        .collection('users')
        .doc(currentUserId)
        .get();
    final privFuture = FirebaseFirestore.instance
        .collection('users')
        .doc(currentUserId)
        .collection('private')
        .doc('account')
        .get()
        .then<DocumentSnapshot<Map<String, dynamic>>?>((doc) => doc)
        .catchError((_) => null);
    final userSnap = await userFuture;
    final privSnap = await privFuture;
    final data = Map<String, dynamic>.from(userSnap.data() ?? const {});
    final privData = privSnap?.data() != null
        ? Map<String, dynamic>.from(privSnap!.data()!)
        : null;
    _cachedMeUid = currentUserId;
    _cachedMeData = data;
    _cachedPrivateAccount = privData;
    final minor = ChannelService.isMinorFromUserDocs(data, privData);
    if (mounted) {
      setState(() => _isMinorAccount = minor);
    }
    return data;
  }

  bool _isMinorProfile(Map<String, dynamic> data) {
    return ChannelService.isMinorFromUserDocs(data, _cachedPrivateAccount);
  }

  bool get _isOwner =>
      currentUserId.isNotEmpty && widget.ownerId == currentUserId;

  bool get _isClubStaff =>
      _isOwner ||
      _currentUserRole == 'owner' ||
      _currentUserRole == 'admin' ||
      _currentUserRole == 'moderator';

  bool get _canSendMessages {
    if (_currentRoomId == null) return true; // General club room
    if (_currentRoomType != 'broadcast') return true;
    return _isClubStaff;
  }

  @override
  void initState() {
    super.initState();
    _checkMembership();
    _touchPresenceThrottled();
    _ensureCachedMe();
    _subscribeClubPowerFeatures();
    _refreshLatestPinned();
  }

  @override
  void dispose() {
    _isDisposed = true;
    _channelSub?.cancel();
    _memberSub?.cancel();
    _pollsSub?.cancel();
    _sprintSub?.cancel();
    _sprintTickTimer?.cancel();
    _cooldownTimer?.cancel();
    _messageController.dispose();
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _subscribeClubPowerFeatures() {
    _pollsSub?.cancel();
    _pollsSub = _channelService.streamPolls(widget.channelId, limit: 5).listen(
      (snap) {
        if (!mounted) return;
        setState(() => _activePolls = snap.docs);
      },
      onError: (_) {},
    );

    _sprintSub?.cancel();
    _sprintSub = _channelService.streamActiveSprint(widget.channelId).listen(
      (snap) {
        if (!mounted) return;
        final data = snap.exists ? snap.data() : null;
        setState(() => _activeSprint = data);
        _ensureSprintTimer(data);
      },
      onError: (_) {},
    );
  }

  void _ensureSprintTimer(Map<String, dynamic>? sprint) {
    _sprintTickTimer?.cancel();
    if (sprint == null) return;
    final endsAt = sprint['endsAt'];
    if (endsAt is! Timestamp) return;
    if (!endsAt.toDate().isAfter(DateTime.now())) return;
    _sprintTickTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted || _isDisposed) {
        timer.cancel();
        return;
      }
      if (!endsAt.toDate().isAfter(DateTime.now())) {
        timer.cancel();
      }
      setState(() {});
    });
  }

  Future<void> _refreshLatestPinned() async {
    try {
      final docs = await _channelService.fetchPinnedMessages(
        widget.channelId,
        roomId: _currentRoomId,
      );
      if (!mounted) return;
      setState(() {
        _latestPinnedMessage = docs.isNotEmpty ? docs.first.data() : null;
      });
    } catch (_) {}
  }

  /// BILLING-SAFE: Replaces 2-minute heartbeat loop (30 writes/hr -> max 1 write per 10 mins!)
  void _touchPresenceThrottled() {
    if (currentUserId.isEmpty) return;
    final now = DateTime.now();
    if (_lastPresenceWriteAt != null &&
        now.difference(_lastPresenceWriteAt!) < const Duration(minutes: 10)) {
      return;
    }
    _lastPresenceWriteAt = now;
    FirebaseFirestore.instance.collection('users').doc(currentUserId).update({
      'lastSeen': FieldValue.serverTimestamp(),
    }).catchError((_) {});
  }

  void _checkMembership() {
    // 1. Single tracked listener for channel settings & featured book
    _channelSub?.cancel();
    _channelSub = FirebaseFirestore.instance
        .collection('channels')
        .doc(widget.channelId)
        .snapshots()
        .listen((snap) {
      if (snap.exists && mounted) {
        final data = snap.data();
        if (data != null) {
          setState(() {
            _channelData = data;
            final slowFromSettings =
                (data['settings']?['slowMode'] as num?)?.toInt();
            final slowDirect = (data['slowModeSeconds'] as num?)?.toInt();
            _slowModeCooldown = slowFromSettings ?? slowDirect ?? 0;
            _channelType = (data['type'] ?? 'general').toString();
            _featuredStoryId = data['featuredStoryId']?.toString();
            _featuredStoryTitle = data['featuredStoryTitle']?.toString();
            _featuredStoryCover = data['featuredStoryCover']?.toString();
            _isVipClub = ChannelService.isVipChannel(data);
            _minCoinCost = (data['minCoinCost'] as num?)?.toInt() ?? 0;
            _isMatureClub = ChannelService.isMatureChannel(data);
          });
        }
      }
    });

    // 2. Single merged tracked listener for membership + role + mute state (was 2 duplicate streams!)
    _memberSub?.cancel();
    if (currentUserId.isNotEmpty) {
      _memberSub = FirebaseFirestore.instance
          .collection('channels')
          .doc(widget.channelId)
          .collection('members')
          .doc(currentUserId)
          .snapshots()
          .listen((snap) {
        if (!mounted) return;
        final data = snap.data();
        final mutedTs = data?['mutedUntil'];
        setState(() {
          _isMember = snap.exists || widget.ownerId == currentUserId;
          _currentUserRole =
              (data?['role'] ?? (widget.ownerId == currentUserId ? 'admin' : 'member'))
                  .toString();
          _mutedUntil = mutedTs is Timestamp ? mutedTs.toDate() : null;
        });
      });
    }
  }

  Future<void> _sendMessage() async {
    if (_isDisposed || !mounted) return;
    final l10n = AppLocalizations.of(context)!;
    final content = _messageController.text.trim();
    if (content.isEmpty) return;
    if (!_canSendMessages) return;

    if (_mutedUntil != null && _mutedUntil!.isAfter(DateTime.now())) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("You are muted until $_mutedUntil"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Effective cooldown: max(Slow Mode, 2-second default flood shield)
    final effectiveCooldown = _slowModeCooldown > 2 ? _slowModeCooldown : 2;
    if (_lastMessageTime != null) {
      final diff = DateTime.now().difference(_lastMessageTime!).inSeconds;
      if (diff < effectiveCooldown) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              _slowModeCooldown > 2
                  ? l10n.slowModeActive(_slowModeCooldown - diff)
                  : l10n.clubV2FloodCooldown,
            ),
            duration: const Duration(seconds: 2),
          ),
        );
        return;
      }
    }

    final userData = await _ensureCachedMe();
    if (!mounted) return;

    // 13-17 Child Safety shield: block external links/phone numbers in Book Club chats
    if (_isMinorProfile(userData) &&
        ChannelService.containsBlockedMinorContactInfo(content)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.clubV2MinorLinkBlocked),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    try {
      await _channelService.sendMessage(
        channelId: widget.channelId,
        content: content,
        type: 'text',
        senderName: (userData['name'] ?? userData['username'] ?? 'User').toString(),
        senderImage: (userData['profilePic'] ?? userData['photoUrl'] ?? '').toString(),
        roomId: _currentRoomId,
        replyTo: _replyingTo,
        metadata: null,
        skipMembershipPrecheck: true,
      );

      _lastMessageTime = DateTime.now();
      if (_slowModeCooldown > 0) {
        _startCooldownTimer();
      }

      if (!_isDisposed && mounted) {
        _messageController.clear();
        setState(() => _replyingTo = null);
      }
      if (!_isDisposed && _scrollController.hasClients) {
        _scrollController.animateTo(
          0,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.toString()), backgroundColor: Colors.red),
        );
      }
    }
  }

  void _startCooldownTimer() {
    _cooldownTimer?.cancel();
    _cooldownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted || _isDisposed) {
        timer.cancel();
        return;
      }
      setState(() {}); // Refresh UI for cooldown
      final diff = DateTime.now().difference(_lastMessageTime!).inSeconds;
      if (diff >= _slowModeCooldown) {
        timer.cancel();
      }
    });
  }

  Future<void> _joinChannel() async {
    if (currentUserId.isEmpty) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) =>
              AuthScreen(isDarkMode: false, toggleTheme: () {}),
        ),
      );
      return;
    }
    final userData = await _ensureCachedMe();
    if (!mounted) return;
    final isTr = Localizations.localeOf(context).languageCode == 'tr';

    if (_isMatureClub && _isMinorProfile(userData)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            isTr
                ? '13-17 yaş koruması nedeniyle +18 kulüplere katılamazsınız.'
                : 'Child safety (13–17) blocks joining +18 mature book clubs.',
          ),
          backgroundColor: context.folio.statusDanger,
        ),
      );
      return;
    }

    if (_isVipClub) {
      final eligible = await _channelService.checkVipEligibility(
        channelData: _channelData,
        userData: userData,
      );
      if (!mounted) return;
      if (!eligible) {
        _showVipGateDialog();
        return;
      }
    }

    await _channelService.joinChannel(widget.channelId);
  }

  void _showVipGateDialog() {
    final t = context.folio;
    final l10n = AppLocalizations.of(context)!;
    final isTr = Localizations.localeOf(context).languageCode == 'tr';
    showDialog<void>(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        backgroundColor: t.surfaceCard,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
          side: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
        ),
        title: Row(
          children: [
            const Icon(Icons.workspace_premium_rounded,
                color: Color(0xFFF59E0B), size: 22),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                isTr ? 'VIP Kitap Kulübü' : 'VIP Book Club',
                style: FolioTypography.display(color: t.inkPrimary, fontSize: 18),
              ),
            ),
          ],
        ),
        content: Text(
          _minCoinCost > 0
              ? (isTr
                  ? 'Bu VIP kulübe katılmak için Codex Pro üyesi, kulüp kurucusunun abonesi olmanız veya en az $_minCoinCost Coin bakiyenizin bulunması gerekir.'
                  : 'To join this VIP club, you need Codex Pro, an active subscription to the host, or at least $_minCoinCost Coins.')
              : (isTr
                  ? 'Bu kulüp yalnızca Codex Pro üyeleri ve kulüp kurucusunun abonelerine açıktır.'
                  : 'This club is exclusive to Codex Pro members and host subscribers.'),
          style: FolioTypography.body(color: t.inkSecondary, fontSize: 13.5),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogCtx),
            child: Text(l10n.close, style: FolioTypography.body(color: t.inkMuted)),
          ),
          FolioTactileButton(
            label: isTr ? 'Kurucu Profili' : 'View Host',
            height: 36,
            onPressed: () {
              Navigator.pop(dialogCtx);
              if (widget.ownerId.isNotEmpty) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PublicProfileScreen(userId: widget.ownerId),
                  ),
                );
              }
            },
          ),
        ],
      ),
    );
  }

  Future<void> _pickAndSendMedia(ImageSource source,
      {bool isVideo = false}) async {
    final l10n = AppLocalizations.of(context)!;
    final picker = ImagePicker();
    final file = isVideo
        ? await picker.pickVideo(source: source)
        : await picker.pickImage(source: source, imageQuality: 70);

    if (file == null || !mounted) return;
    if (_mutedUntil != null && _mutedUntil!.isAfter(DateTime.now())) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.error('Muted')),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    try {
      // Show loading indicator
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l10n.uploadingMedia)));

      final url = await _channelService.uploadFile(
        channelId: widget.channelId,
        filePath: file.path,
        fileName: "${DateTime.now().millisecondsSinceEpoch}_${file.name}",
        contentType: isVideo ? 'video/mp4' : 'image/jpeg',
      );

      final userData = await _ensureCachedMe();

      await _channelService.sendMessage(
        channelId: widget.channelId,
        content: url,
        type: isVideo ? 'video' : 'image',
        senderName: (userData['name'] ?? userData['username'] ?? 'User').toString(),
        senderImage: (userData['profilePic'] ?? userData['photoUrl'] ?? '').toString(),
        roomId: _currentRoomId,
        metadata: null,
        skipMembershipPrecheck: true,
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(l10n.uploadFailed(e.toString())),
          backgroundColor: Colors.red));
    }
  }

  void _showMediaOptions() {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    showModalBottomSheet(
      context: context,
      backgroundColor: t.surfaceCard,
      shape: RoundedRectangleBorder(
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(FolioMetrics.outerRadius),
        ),
        side: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
      ),
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 10, 12, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 36,
                height: 4,
                margin: const EdgeInsets.only(bottom: 10),
                decoration: BoxDecoration(
                  color: t.borderSubtle,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              ListTile(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                ),
                leading: Icon(Icons.image_outlined, color: t.signalCoral),
                title: Text(
                  l10n.shareImage,
                  style: FolioTypography.body(color: t.inkPrimary, fontSize: 15, fontWeight: FontWeight.w600),
                ),
                onTap: () {
                  Navigator.pop(context);
                  _pickAndSendMedia(ImageSource.gallery);
                },
              ),
              ListTile(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                ),
                leading: Icon(Icons.videocam_outlined, color: t.petrolTeal),
                title: Text(
                  l10n.shareVideo,
                  style: FolioTypography.body(color: t.inkPrimary, fontSize: 15, fontWeight: FontWeight.w600),
                ),
                onTap: () {
                  Navigator.pop(context);
                  _pickAndSendMedia(ImageSource.gallery, isVideo: true);
                },
              ),
              ListTile(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                ),
                leading: Icon(Icons.camera_alt_outlined, color: t.inkPrimary),
                title: Text(
                  l10n.camera,
                  style: FolioTypography.body(color: t.inkPrimary, fontSize: 15, fontWeight: FontWeight.w600),
                ),
                onTap: () {
                  Navigator.pop(context);
                  _pickAndSendMedia(ImageSource.camera);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showModerationSettings() {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    showModalBottomSheet(
      context: context,
      backgroundColor: t.surfaceCard,
      shape: RoundedRectangleBorder(
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(FolioMetrics.outerRadius),
        ),
        side: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
      ),
      builder: (context) {
        return StatefulBuilder(builder: (context, setModalState) {
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 36,
                      height: 4,
                      margin: const EdgeInsets.only(bottom: 14),
                      decoration: BoxDecoration(
                        color: t.borderSubtle,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  Text(
                    l10n.moderationSettings,
                    style: FolioTypography.display(color: t.inkPrimary, fontSize: 19),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        l10n.slowMode,
                        style: FolioTypography.body(
                          color: t.inkPrimary,
                          fontSize: 14.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      FolioMonoBadge(label: "${_slowModeCooldown}s"),
                    ],
                  ),
                  Slider(
                    value: _slowModeCooldown.toDouble(),
                    min: 0,
                    max: 3600,
                    divisions: 60,
                    activeColor: t.signalCoral,
                    inactiveColor: t.surfaceElevated,
                    label: "${_slowModeCooldown}s",
                    onChanged: (val) {
                      setModalState(() => _slowModeCooldown = val.toInt());
                      setState(() {});
                    },
                    onChangeEnd: (val) {
                      _channelService.updateChannelSettings(widget.channelId, {
                        'slowMode': val.toInt(),
                      });
                    },
                  ),
                  Text(
                    l10n.slowModeCooldownDesc(_slowModeCooldown),
                    style: FolioTypography.body(color: t.inkSecondary, fontSize: 12.5),
                  ),
                ],
              ),
            ),
          );
        });
      },
    );
  }

  void _showMuteDurationPicker(String userId) {
    final t = context.folio;
    showModalBottomSheet(
      context: context,
      backgroundColor: t.surfaceCard,
      shape: RoundedRectangleBorder(
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(FolioMetrics.outerRadius),
        ),
        side: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
      ),
      builder: (sheetCtx) {
        final isTr = Localizations.localeOf(sheetCtx).languageCode == 'tr';
        final durations = {
          isTr ? '15 Dakika' : '15 Minutes': const Duration(minutes: 15),
          isTr ? '1 Saat' : '1 Hour': const Duration(hours: 1),
          isTr ? '24 Saat' : '24 Hours': const Duration(days: 1),
          isTr ? '1 Hafta' : '1 Week': const Duration(days: 7),
          isTr ? 'Kalıcı' : 'Permanent': const Duration(days: 36500),
        };
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 14),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 36,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: 10),
                  decoration: BoxDecoration(
                    color: t.borderSubtle,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                ...durations.entries.map((entry) {
                  return ListTile(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                    ),
                    leading: Icon(Icons.timer_outlined, color: t.signalCoral, size: 20),
                    title: Text(
                      entry.key,
                      style: FolioTypography.body(
                        color: t.inkPrimary,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    onTap: () async {
                      Navigator.pop(sheetCtx);
                      await _channelService.muteMember(
                          widget.channelId, userId, entry.value);
                      if (mounted) {
                        final l10n = AppLocalizations.of(context)!;
                        ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(l10n.userMutedFor(entry.key))));
                      }
                    },
                  );
                }),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showUserOptions(Map<String, dynamic> user, String? role) {
    final l10n = AppLocalizations.of(context)!;
    if (!_isMember || user['uid'] == null) return;
    final currentUserId = FirebaseAuth.instance.currentUser?.uid;
    final isOwner = currentUserId == widget.ownerId;
    final t = context.folio;

    showModalBottomSheet(
      context: context,
      backgroundColor: t.surfaceCard,
      shape: RoundedRectangleBorder(
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(FolioMetrics.outerRadius),
        ),
        side: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 18),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 36,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: 14),
                  decoration: BoxDecoration(
                    color: t.borderSubtle,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                CodexAvatar(
                  imageUrl: (user['profilePic'] ?? user['photoUrl'] ?? '').toString(),
                  name: (user['name'] ?? user['username'] ?? '').toString(),
                  radius: 36,
                ),
                const SizedBox(height: 10),
                Text(
                  user['name'] ?? user['username'] ?? AppLocalizations.of(context)!.statusUnknown,
                  style: FolioTypography.display(color: t.inkPrimary, fontSize: 18),
                ),
                const SizedBox(height: 16),
                if (currentUserId == user['uid'])
                  ListTile(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                    ),
                    leading: Icon(Icons.person_outline_rounded, color: t.inkPrimary),
                    title: Text(
                      l10n.myProfile,
                      style: FolioTypography.body(color: t.inkPrimary, fontSize: 15, fontWeight: FontWeight.w600),
                    ),
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => PublicProfileScreen(userId: user['uid']),
                        ),
                      );
                    },
                  )
                else ...[
                  ListTile(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                    ),
                    leading: Icon(Icons.person_outline_rounded, color: t.inkPrimary),
                    title: Text(
                      l10n.viewProfile,
                      style: FolioTypography.body(color: t.inkPrimary, fontSize: 15, fontWeight: FontWeight.w600),
                    ),
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => PublicProfileScreen(userId: user['uid']),
                        ),
                      );
                    },
                  ),
                  if (isOwner) ...[
                    if (role != 'admin')
                      ListTile(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                        ),
                        leading: Icon(Icons.shield_rounded, color: t.statusSuccess),
                        title: Text(
                          l10n.promoteToAdmin,
                          style: FolioTypography.body(color: t.inkPrimary, fontSize: 15, fontWeight: FontWeight.w600),
                        ),
                        onTap: () async {
                          Navigator.pop(context);
                          await _channelService.updateMemberRole(
                              widget.channelId, user['uid'], 'admin');
                        },
                      ),
                    if (role != 'moderator')
                      ListTile(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                        ),
                        leading: Icon(Icons.gavel_rounded, color: t.statusWarning),
                        title: Text(
                          Localizations.localeOf(context).languageCode == 'tr'
                              ? 'Moderatör Yap'
                              : 'Promote to Moderator',
                          style: FolioTypography.body(color: t.inkPrimary, fontSize: 15, fontWeight: FontWeight.w600),
                        ),
                        onTap: () async {
                          Navigator.pop(context);
                          await _channelService.updateMemberRole(
                              widget.channelId, user['uid'], 'moderator');
                        },
                      ),
                    if (role == 'admin' || role == 'moderator')
                      ListTile(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                        ),
                        leading: Icon(Icons.remove_moderator_outlined, color: t.inkSecondary),
                        title: Text(
                          role == 'admin'
                              ? l10n.demoteAdmin
                              : (Localizations.localeOf(context).languageCode == 'tr'
                                  ? 'Moderatörlükten Al'
                                  : 'Demote Moderator'),
                          style: FolioTypography.body(color: t.inkPrimary, fontSize: 15, fontWeight: FontWeight.w600),
                        ),
                        onTap: () async {
                          Navigator.pop(context);
                          await _channelService.updateMemberRole(
                              widget.channelId, user['uid'], 'member');
                        },
                      ),
                  ] else if (_currentUserRole == 'admin' &&
                      user['uid'] != widget.ownerId &&
                      role != 'admin' &&
                      role != 'owner') ...[
                    if (role != 'moderator')
                      ListTile(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                        ),
                        leading: Icon(Icons.gavel_rounded, color: t.statusWarning),
                        title: Text(
                          Localizations.localeOf(context).languageCode == 'tr'
                              ? 'Moderatör Yap'
                              : 'Promote to Moderator',
                          style: FolioTypography.body(color: t.inkPrimary, fontSize: 15, fontWeight: FontWeight.w600),
                        ),
                        onTap: () async {
                          Navigator.pop(context);
                          await _channelService.updateMemberRole(
                              widget.channelId, user['uid'], 'moderator');
                        },
                      )
                    else
                      ListTile(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                        ),
                        leading: Icon(Icons.remove_moderator_outlined, color: t.inkSecondary),
                        title: Text(
                          Localizations.localeOf(context).languageCode == 'tr'
                              ? 'Moderatörlükten Al'
                              : 'Demote Moderator',
                          style: FolioTypography.body(color: t.inkPrimary, fontSize: 15, fontWeight: FontWeight.w600),
                        ),
                        onTap: () async {
                          Navigator.pop(context);
                          await _channelService.updateMemberRole(
                              widget.channelId, user['uid'], 'member');
                        },
                      ),
                  ],
                  if (isOwner ||
                      (_currentUserRole == 'admin' &&
                          role != 'admin' &&
                          role != 'owner')) ...[
                    if (user['_mutedUntil'] is DateTime &&
                        (user['_mutedUntil'] as DateTime).isAfter(DateTime.now()))
                      ListTile(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                        ),
                        leading: Icon(Icons.volume_up_rounded, color: t.statusSuccess),
                        title: Text(
                          Localizations.localeOf(context).languageCode == 'tr'
                              ? 'Susturmayı Kaldır'
                              : 'Unmute User',
                          style: FolioTypography.body(color: t.inkPrimary, fontSize: 15, fontWeight: FontWeight.w600),
                        ),
                        onTap: () async {
                          Navigator.pop(context);
                          await _channelService.unmuteMember(
                              widget.channelId, user['uid']);
                        },
                      ),
                    ListTile(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                      ),
                      leading: Icon(Icons.volume_off_rounded, color: t.statusWarning),
                      title: Text(
                        l10n.muteUser,
                        style: FolioTypography.body(color: t.inkPrimary, fontSize: 15, fontWeight: FontWeight.w600),
                      ),
                      subtitle: Text(
                        l10n.selectDuration,
                        style: FolioTypography.mono(color: t.inkMuted, fontSize: 10.5),
                      ),
                      onTap: () {
                        Navigator.pop(context);
                        _showMuteDurationPicker(user['uid']);
                      },
                    ),
                    ListTile(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                      ),
                      leading: Icon(Icons.person_remove_rounded, color: t.signalCoral),
                      title: Text(
                        l10n.kick,
                        style: FolioTypography.body(color: t.inkPrimary, fontSize: 15, fontWeight: FontWeight.w600),
                      ),
                      onTap: () async {
                        Navigator.pop(context);
                        await _channelService.kickMember(
                            widget.channelId, user['uid']);
                      },
                    ),
                    ListTile(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                      ),
                      leading: Icon(Icons.block_rounded, color: t.statusDanger),
                      title: Text(
                        l10n.ban,
                        style: FolioTypography.body(color: t.statusDanger, fontSize: 15, fontWeight: FontWeight.w600),
                      ),
                      onTap: () async {
                        Navigator.pop(context);
                        await _channelService.banMember(
                            widget.channelId, user['uid']);
                      },
                    ),
                  ],
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  void _handleMessageHeaderTap(Map<String, dynamic> msgData, String? role) {
    final userId = msgData['senderId'];
    FirebaseFirestore.instance
        .collection('users')
        .doc(userId)
        .get()
        .then((doc) {
      if (doc.exists) {
        final userData = doc.data()!;
        userData['uid'] = userId;
        _showUserOptions(userData, role);
      }
    });
  }

  bool _hasUserReactedWith(Map<String, dynamic> msgData, String emoji) {
    if (currentUserId.isEmpty) return false;
    final rMap = msgData['reactionsMap'];
    if (rMap is Map && rMap[currentUserId]?.toString() == emoji) return true;
    final reactions = msgData['reactions'];
    if (reactions is Map && reactions[emoji] is List) {
      return (reactions[emoji] as List).contains(currentUserId);
    }
    return false;
  }

  Future<void> _handleToggleReaction(
    String msgId,
    Map<String, dynamic> msgData,
    String emoji,
  ) async {
    if (!_isMember) return;
    try {
      await _channelService.toggleReaction(
        channelId: widget.channelId,
        messageId: msgId,
        emoji: emoji,
        roomId: _currentRoomId,
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('$e'), backgroundColor: context.folio.statusDanger),
        );
      }
    }
  }

  void _showMessageOptions(Map<String, dynamic> msgData, String msgId) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    showModalBottomSheet(
      context: context,
      backgroundColor: t.surfaceCard,
      shape: RoundedRectangleBorder(
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(FolioMetrics.outerRadius),
        ),
        side: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
      ),
      builder: (sheetCtx) {
        final isMyMessage = msgData['senderId'] == currentUserId;
        final canModerate = _isClubStaff;

        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 14),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 36,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: 10),
                  decoration: BoxDecoration(
                    color: t.borderSubtle,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: ['👍', '❤️', '😂', '😮', '😢', '🔥'].map((emoji) {
                      final active = _hasUserReactedWith(msgData, emoji);
                      return InkWell(
                        borderRadius: BorderRadius.circular(12),
                        onTap: () {
                          Navigator.pop(sheetCtx);
                          _handleToggleReaction(msgId, msgData, emoji);
                        },
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: active
                                ? t.signalCoral.withValues(alpha: 0.18)
                                : t.surfaceElevated,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: active ? t.signalCoral : t.borderSubtle,
                              width: active ? 1.4 : 1,
                            ),
                          ),
                          child: Text(emoji, style: const TextStyle(fontSize: 22)),
                        ),
                      );
                    }).toList(),
                  ),
                ),
                Divider(color: t.borderSubtle),
                ListTile(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                  ),
                  leading: Icon(Icons.reply_rounded, color: t.signalCoral),
                  title: Text(
                    l10n.reply,
                    style: FolioTypography.body(color: t.inkPrimary, fontSize: 15, fontWeight: FontWeight.w600),
                  ),
                  onTap: () {
                    Navigator.pop(sheetCtx);
                    setState(() {
                      _replyingTo = {
                        'messageId': msgId,
                        'content': msgData['content'],
                        'senderName': msgData['senderName'],
                      };
                    });
                  },
                ),
                if (canModerate)
                  ListTile(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                    ),
                    leading: Icon(
                      Icons.push_pin_rounded,
                      color: msgData['isPinned'] == true ? t.signalCoral : t.inkSecondary,
                    ),
                    title: Text(
                      msgData['isPinned'] == true ? l10n.unpinMessage : l10n.pinMessage,
                      style: FolioTypography.body(color: t.inkPrimary, fontSize: 15, fontWeight: FontWeight.w600),
                    ),
                    onTap: () async {
                      Navigator.pop(sheetCtx);
                      try {
                        await _channelService.togglePinMessage(
                          channelId: widget.channelId,
                          messageId: msgId,
                          isPinned: !(msgData['isPinned'] == true),
                          roomId: _currentRoomId,
                        );
                        await _refreshLatestPinned();
                      } catch (e) {
                        if (mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('$e'),
                              backgroundColor: t.statusDanger,
                            ),
                          );
                        }
                      }
                    },
                  ),
                if (isMyMessage || canModerate)
                  ListTile(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                    ),
                    leading: Icon(Icons.delete_outline_rounded, color: t.statusDanger),
                    title: Text(
                      l10n.deleteMessage,
                      style: FolioTypography.body(color: t.statusDanger, fontSize: 15, fontWeight: FontWeight.w600),
                    ),
                    onTap: () async {
                      Navigator.pop(sheetCtx);
                      try {
                        await _channelService.deleteMessage(
                          channelId: widget.channelId,
                          messageId: msgId,
                          roomId: _currentRoomId,
                        );
                        if (msgData['isPinned'] == true) {
                          await _refreshLatestPinned();
                        }
                      } catch (e) {
                        if (mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('$e'),
                              backgroundColor: Colors.red,
                            ),
                          );
                        }
                      }
                    },
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showCreatePollDialog() {
    final t = context.folio;
    final l10n = AppLocalizations.of(context)!;
    final isTr = Localizations.localeOf(context).languageCode == 'tr';
    final questionCtrl = TextEditingController();
    final optCtrls = [
      TextEditingController(),
      TextEditingController(),
      TextEditingController(),
      TextEditingController(),
    ];
    int optionCount = 2;
    int durationHours = 72;
    bool isBookOfMonth = false;
    bool saving = false;

    showDialog<void>(
      context: context,
      builder: (dialogCtx) => StatefulBuilder(
        builder: (dialogCtx, setDialogState) => AlertDialog(
          backgroundColor: t.surfaceCard,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
            side: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
          ),
          title: Row(
            children: [
              Icon(Icons.poll_rounded, color: t.signalCoral, size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  isTr ? 'Kulüp Anketi Oluştur' : 'Create Club Poll',
                  style: FolioTypography.display(color: t.inkPrimary, fontSize: 18),
                ),
              ),
            ],
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextField(
                  controller: questionCtrl,
                  maxLength: 180,
                  style: FolioTypography.body(color: t.inkPrimary, fontSize: 14),
                  decoration: InputDecoration(
                    labelText: isTr ? 'Anket Sorusu' : 'Poll Question',
                    filled: true,
                    fillColor: t.surfaceElevated,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                for (int i = 0; i < optionCount; i++) ...[
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: TextField(
                      controller: optCtrls[i],
                      maxLength: 100,
                      style: FolioTypography.body(color: t.inkPrimary, fontSize: 13.5),
                      decoration: InputDecoration(
                        labelText: l10n.pollOptionNumbered('${i + 1}'),
                        counterText: '',
                        filled: true,
                        fillColor: t.surfaceElevated,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                        ),
                      ),
                    ),
                  ),
                ],
                if (optionCount < 4)
                  TextButton.icon(
                    onPressed: () => setDialogState(() => optionCount++),
                    icon: Icon(Icons.add_rounded, size: 17, color: t.signalCoral),
                    label: Text(
                      isTr ? 'Seçenek Ekle' : 'Add Option',
                      style: FolioTypography.body(
                          color: t.signalCoral, fontSize: 12.5, fontWeight: FontWeight.w700),
                    ),
                  ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 6,
                  children: [24, 72, 168].map((h) {
                    final active = durationHours == h;
                    return ChoiceChip(
                      label: Text(
                        h == 24 ? '24h' : (h == 72 ? '3d' : '7d'),
                        style: FolioTypography.mono(
                          color: active ? Colors.white : t.inkSecondary,
                          fontSize: 11,
                        ),
                      ),
                      selected: active,
                      selectedColor: t.signalCoral,
                      backgroundColor: t.surfaceElevated,
                      onSelected: (_) => setDialogState(() => durationHours = h),
                    );
                  }).toList(),
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  dense: true,
                  activeThumbColor: t.signalCoral,
                  title: Text(
                    isTr ? 'Ayın Kitabı Oylaması' : 'Book of the Month Vote',
                    style: FolioTypography.body(color: t.inkPrimary, fontSize: 13),
                  ),
                  value: isBookOfMonth,
                  onChanged: (v) => setDialogState(() => isBookOfMonth = v),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: saving ? null : () => Navigator.pop(dialogCtx),
              child: Text(l10n.cancel, style: FolioTypography.body(color: t.inkMuted)),
            ),
            FolioTactileButton(
              label: l10n.create,
              height: 38,
              phase: saving ? FolioButtonPhase.loading : FolioButtonPhase.idle,
              onPressed: saving
                  ? null
                  : () async {
                      final q = questionCtrl.text.trim();
                      final opts = optCtrls
                          .take(optionCount)
                          .map((c) => c.text.trim())
                          .where((s) => s.isNotEmpty)
                          .toList();
                      if (q.isEmpty || opts.length < 2) return;
                      setDialogState(() => saving = true);
                      try {
                        await _channelService.createClubPoll(
                          channelId: widget.channelId,
                          question: q,
                          options: opts,
                          durationHours: durationHours,
                          isBookOfMonth: isBookOfMonth,
                        );
                        if (dialogCtx.mounted) Navigator.pop(dialogCtx);
                        if (mounted) {
                          setState(() => _pollsExpanded = true);
                        }
                      } catch (e) {
                        if (dialogCtx.mounted) {
                          setDialogState(() => saving = false);
                        }
                        if (mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(e.toString()),
                              backgroundColor: t.statusDanger,
                            ),
                          );
                        }
                      }
                    },
            ),
          ],
        ),
      ),
    ).whenComplete(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        questionCtrl.dispose();
        for (final c in optCtrls) {
          c.dispose();
        }
      });
    });
  }

  void _showStartSprintDialog() {
    final t = context.folio;
    final l10n = AppLocalizations.of(context)!;
    final isTr = Localizations.localeOf(context).languageCode == 'tr';
    final topicCtrl = TextEditingController();
    int selectedMinutes = 25;
    bool starting = false;

    showDialog<void>(
      context: context,
      builder: (dialogCtx) => StatefulBuilder(
        builder: (dialogCtx, setDialogState) => AlertDialog(
          backgroundColor: t.surfaceCard,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
            side: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
          ),
          title: Row(
            children: [
              Icon(Icons.timer_rounded, color: t.signalCoral, size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  isTr ? 'Okuma Sprinti Başlat' : 'Start Reading Sprint',
                  style: FolioTypography.display(color: t.inkPrimary, fontSize: 18),
                ),
              ),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                controller: topicCtrl,
                maxLength: 120,
                style: FolioTypography.body(color: t.inkPrimary, fontSize: 14),
                decoration: InputDecoration(
                  labelText: isTr ? 'Sprint Hedefi / Konusu' : 'Sprint Topic / Goal',
                  hintText: isTr ? 'Örn: 3. Bölüm Okuma' : 'e.g. Chapter 3 Together',
                  filled: true,
                  fillColor: t.surfaceElevated,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: [15, 25, 45].map((mins) {
                  final active = selectedMinutes == mins;
                  return ChoiceChip(
                    label: Text(
                      '$mins ${isTr ? 'dk' : 'min'}',
                      style: FolioTypography.mono(
                        color: active ? Colors.white : t.inkPrimary,
                        fontSize: 11.5,
                      ),
                    ),
                    selected: active,
                    selectedColor: t.signalCoral,
                    backgroundColor: t.surfaceElevated,
                    onSelected: (_) => setDialogState(() => selectedMinutes = mins),
                  );
                }).toList(),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: starting ? null : () => Navigator.pop(dialogCtx),
              child: Text(l10n.cancel, style: FolioTypography.body(color: t.inkMuted)),
            ),
            FolioTactileButton(
              label: isTr ? 'Başlat' : 'Start',
              height: 38,
              phase: starting ? FolioButtonPhase.loading : FolioButtonPhase.idle,
              onPressed: starting
                  ? null
                  : () async {
                      setDialogState(() => starting = true);
                      try {
                        await _channelService.startReadingSprint(
                          channelId: widget.channelId,
                          durationMinutes: selectedMinutes,
                          goalLabel: topicCtrl.text.trim(),
                        );
                        if (dialogCtx.mounted) Navigator.pop(dialogCtx);
                      } catch (e) {
                        if (dialogCtx.mounted) {
                          setDialogState(() => starting = false);
                        }
                        if (mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(e.toString()),
                              backgroundColor: t.statusDanger,
                            ),
                          );
                        }
                      }
                    },
            ),
          ],
        ),
      ),
    ).whenComplete(() {
      WidgetsBinding.instance.addPostFrameCallback((_) => topicCtrl.dispose());
    });
  }

  void _showSprintCheckInDialog() {
    final t = context.folio;
    final l10n = AppLocalizations.of(context)!;
    final isTr = Localizations.localeOf(context).languageCode == 'tr';
    int pages = 10;
    bool checkingIn = false;

    showDialog<void>(
      context: context,
      builder: (dialogCtx) => StatefulBuilder(
        builder: (dialogCtx, setDialogState) => AlertDialog(
          backgroundColor: t.surfaceCard,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
            side: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
          ),
          title: Text(
            isTr ? 'Sprinte Katıl / Check-In' : 'Join & Check-In Sprint',
            style: FolioTypography.display(color: t.inkPrimary, fontSize: 18),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                isTr
                    ? 'Okuduğunuz sayfa hedefini seçin (+1 Bonus Coin & +25 XP günlük ödül!):'
                    : 'Log your reading progress (+1 Bonus Coin & +25 XP daily reward!):',
                style: FolioTypography.body(color: t.inkSecondary, fontSize: 13),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    isTr ? 'Sayfa / Bölüm Puanı' : 'Pages Read',
                    style: FolioTypography.body(
                        color: t.inkPrimary, fontSize: 13.5, fontWeight: FontWeight.w700),
                  ),
                  FolioMonoBadge(label: '$pages'),
                ],
              ),
              Slider(
                value: pages.toDouble(),
                min: 1,
                max: 100,
                divisions: 99,
                activeColor: t.signalCoral,
                onChanged: (v) => setDialogState(() => pages = v.round()),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: checkingIn ? null : () => Navigator.pop(dialogCtx),
              child: Text(l10n.cancel, style: FolioTypography.body(color: t.inkMuted)),
            ),
            FolioTactileButton(
              label: isTr ? 'Sprinte Katıl' : 'Join Sprint',
              height: 38,
              phase: checkingIn ? FolioButtonPhase.loading : FolioButtonPhase.idle,
              onPressed: checkingIn
                  ? null
                  : () async {
                      setDialogState(() => checkingIn = true);
                      try {
                        final res = await _channelService.checkInReadingSprint(
                          channelId: widget.channelId,
                          pagesRead: pages,
                        );
                        if (dialogCtx.mounted) Navigator.pop(dialogCtx);
                        if (!mounted) return;
                        final bonus = (res['bonusCoinsAwarded'] as num?)?.toInt() ?? 0;
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              bonus > 0
                                  ? (isTr
                                      ? 'Sprinte katıldın! +$bonus Bonus Coin & +25 XP kazandın.'
                                      : 'Joined sprint! Earned +$bonus Bonus Coin & +25 XP.')
                                  : (isTr
                                      ? 'Sprint ilerlemen kaydedildi!'
                                      : 'Sprint progress saved!'),
                            ),
                            backgroundColor: t.statusSuccess,
                          ),
                        );
                      } catch (e) {
                        if (dialogCtx.mounted) {
                          setDialogState(() => checkingIn = false);
                        }
                        if (mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(e.toString()),
                              backgroundColor: t.statusDanger,
                            ),
                          );
                        }
                      }
                    },
            ),
          ],
        ),
      ),
    );
  }

  void _showTipHostDialog() {
    if (widget.ownerId.isEmpty || widget.ownerId == currentUserId) return;
    final t = context.folio;
    final l10n = AppLocalizations.of(context)!;
    final isTr = Localizations.localeOf(context).languageCode == 'tr';
    int selectedAmount = 15;
    bool sending = false;
    final customCtrl = TextEditingController();

    showDialog<void>(
      context: context,
      builder: (dialogCtx) => StatefulBuilder(
        builder: (dialogCtx, setDialogState) => AlertDialog(
          backgroundColor: t.surfaceCard,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
            side: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
          ),
          title: Row(
            children: [
              Icon(Icons.volunteer_activism_rounded, color: t.signalCoral, size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  isTr ? 'Kulüp Kurucusuna Bahşiş' : 'Tip Club Host',
                  style: FolioTypography.display(color: t.inkPrimary, fontSize: 18),
                ),
              ),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [5, 15, 50, 100].map((amt) {
                  final active = selectedAmount == amt && customCtrl.text.isEmpty;
                  return ChoiceChip(
                    label: Text(
                      '$amt Coin',
                      style: FolioTypography.mono(
                        color: active ? Colors.white : t.inkPrimary,
                        fontSize: 11.5,
                      ),
                    ),
                    selected: active,
                    selectedColor: t.signalCoral,
                    backgroundColor: t.surfaceElevated,
                    onSelected: (_) {
                      setDialogState(() {
                        selectedAmount = amt;
                        customCtrl.clear();
                      });
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: customCtrl,
                keyboardType: TextInputType.number,
                style: FolioTypography.body(color: t.inkPrimary, fontSize: 14),
                decoration: InputDecoration(
                  labelText: isTr ? 'Özel Coin Tutarı' : 'Custom Coin Amount',
                  filled: true,
                  fillColor: t.surfaceElevated,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                  ),
                ),
                onChanged: (v) {
                  final parsed = int.tryParse(v.trim());
                  if (parsed != null && parsed > 0) {
                    setDialogState(() => selectedAmount = parsed);
                  }
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: sending ? null : () => Navigator.pop(dialogCtx),
              child: Text(l10n.cancel, style: FolioTypography.body(color: t.inkMuted)),
            ),
            FolioTactileButton(
              label: l10n.sendTip,
              height: 38,
              phase: sending ? FolioButtonPhase.loading : FolioButtonPhase.idle,
              onPressed: sending
                  ? null
                  : () async {
                      final amount =
                          int.tryParse(customCtrl.text.trim()) ?? selectedAmount;
                      if (amount < 1 || amount > 10000) return;
                      setDialogState(() => sending = true);
                      try {
                        final res = await _channelService.sendClubHostTip(
                          hostId: widget.ownerId,
                          amount: amount,
                          clubName: widget.channelName,
                          storyId: _featuredStoryId,
                        );
                        if (dialogCtx.mounted) Navigator.pop(dialogCtx);
                        if (!mounted) return;
                        if (res['success'] == false) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                (res['message'] ??
                                        (isTr ? 'Yetersiz bakiye.' : 'Insufficient coins.'))
                                    .toString(),
                              ),
                              backgroundColor: t.statusDanger,
                            ),
                          );
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                isTr
                                    ? '$amount Coin bahşiş gönderildi!'
                                    : 'Sent $amount Coin tip to host!',
                              ),
                              backgroundColor: t.statusSuccess,
                            ),
                          );
                        }
                      } catch (e) {
                        if (dialogCtx.mounted) {
                          setDialogState(() => sending = false);
                        }
                        if (mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(e.toString()),
                              backgroundColor: t.statusDanger,
                            ),
                          );
                        }
                      }
                    },
            ),
          ],
        ),
      ),
    ).whenComplete(() {
      WidgetsBinding.instance.addPostFrameCallback((_) => customCtrl.dispose());
    });
  }

  void _showVideoPreviewDialog(String videoUrl) {
    final t = context.folio;
    final l10n = AppLocalizations.of(context)!;
    final isTr = Localizations.localeOf(context).languageCode == 'tr';
    final uri = Uri.tryParse(videoUrl);
    final host = uri?.host.isNotEmpty == true ? uri!.host : 'Firebase Storage';

    showDialog<void>(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        backgroundColor: t.surfaceCard,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
          side: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
        ),
        title: Row(
          children: [
            Icon(Icons.play_circle_filled_rounded, color: t.signalCoral, size: 22),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                isTr ? 'Video Önizleme' : 'Video Preview',
                style: FolioTypography.display(color: t.inkPrimary, fontSize: 18),
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 140,
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFF0E1017),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: t.signalCoral.withValues(alpha: 0.4)),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.play_circle_fill_rounded,
                      color: t.signalCoral, size: 48),
                  const SizedBox(height: 8),
                  Text(
                    host,
                    style: FolioTypography.mono(color: Colors.white70, fontSize: 11),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Text(
              isTr
                  ? 'Güvenli video oynatıcı ile harici oynatıcıda açabilir veya bağlantıyı kopyalayabilirsiniz.'
                  : 'Open this video safely in your system player or copy the media link.',
              style: FolioTypography.body(color: t.inkSecondary, fontSize: 12.5),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Clipboard.setData(ClipboardData(text: videoUrl));
              Navigator.pop(dialogCtx);
              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(l10n.baglantiPanoyaKopyalandi)),
                );
              }
            },
            child: Text(
              isTr ? 'Linki Kopyala' : 'Copy Link',
              style: FolioTypography.body(color: t.inkSecondary),
            ),
          ),
          FolioTactileButton(
            label: isTr ? 'Videoyu Oynat' : 'Play Video',
            leadingIcon: Icons.open_in_new_rounded,
            height: 38,
            onPressed: () async {
              Navigator.pop(dialogCtx);
              if (uri != null &&
                  (uri.scheme == 'https' || uri.scheme == 'http')) {
                await launchUrl(uri, mode: LaunchMode.externalApplication);
              }
            },
          ),
        ],
      ),
    );
  }

  void _showImagePreviewDialog(String imageUrl) {
    final t = context.folio;
    showDialog<void>(
      context: context,
      builder: (dialogCtx) => Dialog(
        backgroundColor: Colors.black.withValues(alpha: 0.92),
        insetPadding: const EdgeInsets.all(14),
        child: Stack(
          children: [
            InteractiveViewer(
              child: Center(
                child: CodexCachedImage(
                  imageUrl: imageUrl,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            Positioned(
              top: 10,
              right: 10,
              child: FolioIconButton(
                icon: Icons.close_rounded,
                size: 38,
                backgroundColor: t.surfaceCard.withValues(alpha: 0.85),
                onPressed: () => Navigator.pop(dialogCtx),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final isOwner = _isOwner;
    final isTr = Localizations.localeOf(context).languageCode == 'tr';

    // 13-17 Child Safety Shield: block entry to +18 mature clubs
    if (_isMatureClub && _isMinorAccount) {
      return Scaffold(
        backgroundColor: t.bgCanvas,
        appBar: AppBar(
          backgroundColor: t.bgCanvas,
          elevation: 0,
          leading: IconButton(
            icon: Icon(Icons.arrow_back_rounded, color: t.inkPrimary),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: FolioBentoCard(
              padding: const EdgeInsets.all(26),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.shield_rounded, color: t.statusWarning, size: 48),
                  const SizedBox(height: 14),
                  Text(
                    isTr ? '+18 Yaş Koruması' : '+18 Age Protection',
                    textAlign: TextAlign.center,
                    style: FolioTypography.display(color: t.inkPrimary, fontSize: 20),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    isTr
                        ? '13-17 yaş çocuk güvenliği kuralları kapsamında +18 kitap kulüplerine erişim kapalıdır.'
                        : 'Access to +18 mature book clubs is restricted under 13–17 child safety protection.',
                    textAlign: TextAlign.center,
                    style: FolioTypography.body(color: t.inkSecondary, fontSize: 13.5),
                  ),
                  const SizedBox(height: 18),
                  FolioTactileButton(
                    label: l10n.close,
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: t.bgCanvas,
      drawer: ChannelDrawer(
        channelId: widget.channelId,
        currentRoomId: _currentRoomId,
        isOwner: isOwner,
        onRoomSelected: (roomId, roomName, roomType) {
          setState(() {
            _currentRoomId = roomId;
            _currentRoomName = roomName;
            _currentRoomType = roomType;
            _olderMessages = [];
            _hasMoreOlder = true;
            _latestPinnedMessage = null;
          });
          _refreshLatestPinned();
        },
      ),
      endDrawer: ChannelMemberDrawer(
        channelId: widget.channelId,
        ownerId: widget.ownerId,
        roomId: _currentRoomId,
        onUserTap: (user, role) {
          _showUserOptions(user, role);
        },
      ),
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) {
          return [
            SliverAppBar(
              expandedHeight: 168,
              floating: false,
              pinned: true,
              stretch: true,
              backgroundColor: t.surfaceCard,
              surfaceTintColor: Colors.transparent,
              elevation: 0,
              leading: IconButton(
                icon: const Icon(Icons.menu_rounded, color: Colors.white),
                onPressed: () => _scaffoldKey.currentState?.openDrawer(),
              ),
              actions: [
                if (!isOwner && widget.ownerId.isNotEmpty && currentUserId.isNotEmpty)
                  IconButton(
                    tooltip: l10n.sendTip,
                    icon: const Icon(Icons.volunteer_activism_rounded,
                        color: Color(0xFFF59E0B), size: 21),
                    onPressed: _showTipHostDialog,
                  ),
                IconButton(
                  icon: Icon(
                    _isSearching ? Icons.close_rounded : Icons.search_rounded,
                    color: Colors.white,
                  ),
                  onPressed: () => setState(() {
                    _isSearching = !_isSearching;
                    if (!_isSearching && !_isDisposed) {
                      _searchController.clear();
                      _searchResults = [];
                    }
                  }),
                ),
                IconButton(
                  icon: const Icon(Icons.people_alt_rounded, color: Colors.white),
                  onPressed: () => _scaffoldKey.currentState?.openEndDrawer(),
                ),
                PopupMenuButton<String>(
                  icon: const Icon(Icons.more_vert_rounded, color: Colors.white),
                  color: t.surfaceCard,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                    side: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
                  ),
                  onSelected: (val) {
                    if (val == 'pinned') _showPinnedMessages();
                    if (val == 'book') _showFeaturedBookPicker();
                    if (val == 'poll') _showCreatePollDialog();
                    if (val == 'sprint') _showStartSprintDialog();
                    if (val == 'tip') _showTipHostDialog();
                    if (val == 'settings') _showModerationSettings();
                    if (val == 'info') _navigateToInfo();
                  },
                  itemBuilder: (context) => [
                    PopupMenuItem(
                      value: 'info',
                      child: _buildPopupItem(t, Icons.info_outline_rounded, l10n.channelDesc),
                    ),
                    PopupMenuItem(
                      value: 'pinned',
                      child: _buildPopupItem(t, Icons.push_pin_outlined, l10n.pinnedMessages),
                    ),
                    if (_isMember)
                      PopupMenuItem(
                        value: 'sprint',
                        child: _buildPopupItem(
                          t,
                          Icons.timer_outlined,
                          isTr ? 'Okuma Sprinti' : 'Reading Sprint',
                        ),
                      ),
                    if (_isClubStaff)
                      PopupMenuItem(
                        value: 'poll',
                        child: _buildPopupItem(
                          t,
                          Icons.poll_outlined,
                          isTr ? 'Anket Oluştur' : 'Create Poll',
                        ),
                      ),
                    if (!isOwner && widget.ownerId.isNotEmpty && currentUserId.isNotEmpty)
                      PopupMenuItem(
                        value: 'tip',
                        child: _buildPopupItem(
                          t,
                          Icons.volunteer_activism_outlined,
                          isTr ? 'Kurucuya Bahşiş' : 'Tip Host',
                        ),
                      ),
                    if (isOwner || _currentUserRole == 'admin')
                      PopupMenuItem(
                        value: 'book',
                        child: _buildPopupItem(t, Icons.auto_stories_rounded, l10n.clubV2SetBook),
                      ),
                    if (isOwner || _currentUserRole == 'admin')
                      PopupMenuItem(
                        value: 'settings',
                        child: _buildPopupItem(t, Icons.settings_outlined, l10n.settings),
                      ),
                  ],
                ),
              ],
              flexibleSpace: FlexibleSpaceBar(
                stretchModes: const [StretchMode.zoomBackground, StretchMode.blurBackground],
                titlePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                centerTitle: true,
                title: _isSearching
                    ? TextField(
                        controller: _searchController,
                        autofocus: true,
                        style: FolioTypography.body(color: Colors.white, fontSize: 14),
                        decoration: InputDecoration(
                          hintText: l10n.searchMessagesHint,
                          hintStyle: FolioTypography.body(color: Colors.white60, fontSize: 14),
                          border: InputBorder.none,
                        ),
                        onSubmitted: (val) async {
                          if (val.trim().isEmpty) return;
                          final results = await _channelService.searchMessages(
                              widget.channelId, val.trim(),
                              roomId: _currentRoomId);
                          if (!mounted || _isDisposed) return;
                          setState(() => _searchResults = results);
                        },
                      )
                    : Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Flexible(
                                child: Text(
                                  widget.channelName,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: FolioTypography.display(
                                    color: Colors.white,
                                    fontSize: 17.5,
                                  ),
                                ),
                              ),
                              if (_isVipClub) ...[
                                const SizedBox(width: 6),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 5, vertical: 1.5),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFF59E0B),
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                  child: Text(
                                    'VIP',
                                    style: FolioTypography.mono(
                                      color: const Color(0xFF0E1017),
                                      fontSize: 8.5,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                              ],
                              if (_isMatureClub) ...[
                                const SizedBox(width: 4),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 4, vertical: 1.5),
                                  decoration: BoxDecoration(
                                    color: t.statusDanger,
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                  child: Text(
                                    '+18',
                                    style: FolioTypography.mono(
                                      color: Colors.white,
                                      fontSize: 8.5,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                          const SizedBox(height: 2),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 6,
                                height: 6,
                                decoration: BoxDecoration(
                                  color: t.statusSuccess,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                _currentRoomName.toUpperCase(),
                                style: FolioTypography.mono(
                                  color: Colors.white70,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                background: Stack(
                  fit: StackFit.expand,
                  children: [
                    if (widget.channelImage.isNotEmpty)
                      Image.network(
                        widget.channelImage,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(color: t.contrastBlock),
                      )
                    else
                      Container(color: t.contrastBlock),
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.black.withValues(alpha: 0.45),
                            Colors.black.withValues(alpha: 0.78),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ];
        },
        body: Column(
          children: [
            if (_latestPinnedMessage != null)
              _buildStickyPinnedBanner(t, l10n),
            if (_activeSprint != null)
              _buildReadingSprintBar(t),
            if (_activePolls.isNotEmpty)
              _buildActivePollsPanel(t, l10n),
            if (_featuredStoryId != null &&
                _featuredStoryId!.isNotEmpty &&
                _featuredStoryTitle != null &&
                _featuredStoryTitle!.isNotEmpty)
              _buildFeaturedBookBanner(t, l10n),
            Expanded(
              child: _isSearching &&
                      !_isDisposed &&
                      _searchController.text.isNotEmpty
                  ? _buildSearchResults()
                  : _buildMessageList(),
            ),
            _buildFloatingInputArea(),
          ],
        ),
      ),
    );
  }

  Widget _buildStickyPinnedBanner(FolioTokens t, AppLocalizations l10n) {
    final content = (_latestPinnedMessage?['content'] ?? '')
        .toString()
        .replaceAll(RegExp(r'\|\|[^|]+\|\|'), '[Spoiler]');
    if (content.isEmpty) return const SizedBox.shrink();
    return GestureDetector(
      onTap: _showPinnedMessages,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(
          color: t.surfaceCard,
          border: Border(
            bottom: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
          ),
        ),
        child: Row(
          children: [
            Icon(Icons.push_pin_rounded, size: 14, color: t.signalCoral),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                content,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: FolioTypography.body(
                  color: t.inkPrimary,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Icon(Icons.chevron_right_rounded, size: 16, color: t.inkMuted),
          ],
        ),
      ),
    );
  }

  Widget _buildReadingSprintBar(FolioTokens t) {
    final sprint = _activeSprint;
    if (sprint == null) return const SizedBox.shrink();
    final endsAtRaw = sprint['endsAt'];
    if (endsAtRaw is! Timestamp) return const SizedBox.shrink();
    final remaining = endsAtRaw.toDate().difference(DateTime.now());
    if (remaining.isNegative || remaining.inSeconds <= 0) {
      return const SizedBox.shrink();
    }
    final mins = remaining.inMinutes.toString().padLeft(2, '0');
    final secs = (remaining.inSeconds % 60).toString().padLeft(2, '0');
    final participants =
        sprint['participants'] is List ? (sprint['participants'] as List) : const [];
    final joined = participants.contains(currentUserId);
    final goal = (sprint['goalLabel'] ?? '').toString().trim();
    final isTr = Localizations.localeOf(context).languageCode == 'tr';

    return Container(
      margin: const EdgeInsets.fromLTRB(12, 6, 12, 2),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF0E1017),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: t.signalCoral.withValues(alpha: 0.5), width: 1),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: t.signalCoral.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              '$mins:$secs',
              style: FolioTypography.mono(
                color: t.signalCoral,
                fontSize: 12.5,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  goal.isNotEmpty
                      ? goal
                      : (isTr ? 'Canlı Okuma Sprinti' : 'Live Reading Sprint'),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: FolioTypography.body(
                    color: Colors.white,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  '${participants.length} ${isTr ? 'okur katılıyor' : 'reading now'}',
                  style: FolioTypography.mono(
                    color: Colors.white70,
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),
          if (_isMember)
            GestureDetector(
              onTap: _showSprintCheckInDialog,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: joined ? t.statusSuccess : t.signalCoral,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  joined
                      ? (isTr ? 'Check-In' : 'Check In')
                      : (isTr ? 'Sprinte Katıl' : 'Join Sprint'),
                  style: FolioTypography.body(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildActivePollsPanel(FolioTokens t, AppLocalizations l10n) {
    final livePolls = _activePolls
        .where((d) => (d.data()['status'] ?? 'active') == 'active')
        .toList();
    if (livePolls.isEmpty) return const SizedBox.shrink();
    final isTr = Localizations.localeOf(context).languageCode == 'tr';
    final topPoll = livePolls.first;
    final topData = topPoll.data();
    final question = (topData['question'] ?? '').toString();
    final options = (topData['options'] is List)
        ? List<Map<String, dynamic>>.from(
            (topData['options'] as List)
                .whereType<Map>()
                .map((e) => Map<String, dynamic>.from(e)),
          )
        : <Map<String, dynamic>>[];
    final voters = topData['voters'] is Map
        ? Map<String, dynamic>.from(topData['voters'] as Map)
        : const <String, dynamic>{};
    final myVoteIdx = (voters[currentUserId] as num?)?.toInt();
    final totalVotes = (topData['totalVotes'] as num?)?.toInt() ?? 0;

    return Container(
      margin: const EdgeInsets.fromLTRB(12, 6, 12, 2),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      decoration: BoxDecoration(
        color: t.surfaceCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: t.petrolTeal.withValues(alpha: 0.4),
          width: 0.9,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InkWell(
            onTap: () => setState(() => _pollsExpanded = !_pollsExpanded),
            child: Row(
              children: [
                Icon(Icons.poll_rounded, size: 15, color: t.petrolTeal),
                const SizedBox(width: 7),
                Expanded(
                  child: Text(
                    question,
                    maxLines: _pollsExpanded ? 3 : 1,
                    overflow: TextOverflow.ellipsis,
                    style: FolioTypography.body(
                      color: t.inkPrimary,
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  l10n.pollVoteCount(totalVotes),
                  style: FolioTypography.mono(color: t.inkMuted, fontSize: 10),
                ),
                Icon(
                  _pollsExpanded
                      ? Icons.keyboard_arrow_up_rounded
                      : Icons.keyboard_arrow_down_rounded,
                  size: 18,
                  color: t.inkMuted,
                ),
              ],
            ),
          ),
          if (_pollsExpanded) ...[
            const SizedBox(height: 8),
            ...List.generate(options.length, (idx) {
              final opt = options[idx];
              final label = (opt['label'] ?? opt['text'] ?? '').toString();
              final votes = (opt['votes'] as num?)?.toInt() ?? 0;
              final pct = totalVotes > 0 ? (votes / totalVotes) : 0.0;
              final picked = myVoteIdx == idx;

              return Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: InkWell(
                  borderRadius: BorderRadius.circular(10),
                  onTap: !_isMember
                      ? null
                      : () async {
                          try {
                            await _channelService.voteClubPoll(
                              channelId: widget.channelId,
                              pollId: topPoll.id,
                              optionIndex: idx,
                            );
                          } catch (e) {
                            if (mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('$e'),
                                  backgroundColor: t.statusDanger,
                                ),
                              );
                            }
                          }
                        },
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                    decoration: BoxDecoration(
                      color: picked
                          ? t.signalCoral.withValues(alpha: 0.14)
                          : t.surfaceElevated,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: picked ? t.signalCoral : t.borderSubtle,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                label,
                                style: FolioTypography.body(
                                  color: t.inkPrimary,
                                  fontSize: 12.5,
                                  fontWeight:
                                      picked ? FontWeight.w700 : FontWeight.w500,
                                ),
                              ),
                            ),
                            Text(
                              '${(pct * 100).round()}% ($votes)',
                              style: FolioTypography.mono(
                                color: picked ? t.signalCoral : t.inkMuted,
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: LinearProgressIndicator(
                            value: pct,
                            minHeight: 4,
                            backgroundColor: t.borderSubtle,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              picked ? t.signalCoral : t.petrolTeal,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
            if (_isOwner)
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () async {
                    try {
                      await _channelService.voteClubPoll(
                        channelId: widget.channelId,
                        pollId: topPoll.id,
                        optionIndex: 0,
                        closePoll: true,
                      );
                    } catch (_) {}
                  },
                  child: Text(
                    isTr ? 'Anketi Kapat' : 'Close Poll',
                    style: FolioTypography.mono(
                      color: t.statusDanger,
                      fontSize: 10.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
          ],
        ],
      ),
    );
  }

  Widget _buildPopupItem(FolioTokens t, IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: t.inkSecondary, size: 19),
        const SizedBox(width: 12),
        Text(
          text,
          style: FolioTypography.body(color: t.inkPrimary, fontSize: 14, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }

  void _navigateToInfo() async {
    final navigator = Navigator.of(context);
    final doc = await FirebaseFirestore.instance
        .collection('channels')
        .doc(widget.channelId)
        .get();
    if (!mounted) return;
    final desc = doc.data()?['description'] ?? '';

    navigator.push(
      MaterialPageRoute(
        builder: (_) => ChannelInfoScreen(
          channelId: widget.channelId,
          channelName: widget.channelName,
          channelImage: widget.channelImage,
          ownerId: widget.ownerId,
          description: desc,
        ),
      ),
    );
  }

  Widget _buildFeaturedBookBanner(FolioTokens t, AppLocalizations l10n) {
    return GestureDetector(
      onTap: () {
        if (_featuredStoryId == null || _featuredStoryId!.isEmpty) return;
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => StoryDetailScreen(
              storyId: _featuredStoryId!,
              storyTitle: _featuredStoryTitle ?? '',
              imageUrl: _featuredStoryCover ?? '',
            ),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.fromLTRB(12, 8, 12, 4),
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
        decoration: BoxDecoration(
          color: t.surfaceCard,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: t.signalCoral.withValues(alpha: 0.35),
            width: 0.8,
          ),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: (_featuredStoryCover ?? '').isNotEmpty
                  ? CodexCachedImage(
                      imageUrl: _featuredStoryCover!,
                      width: 28,
                      height: 38,
                      fit: BoxFit.cover,
                    )
                  : Container(
                      width: 28,
                      height: 38,
                      color: t.signalCoral.withValues(alpha: 0.14),
                      child: Icon(Icons.auto_stories_rounded,
                          size: 15, color: t.signalCoral),
                    ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    folioUpper(context, l10n.clubV2CurrentBook),
                    style: FolioTypography.mono(
                      fontSize: 9.5,
                      fontWeight: FontWeight.w700,
                      color: t.signalCoral,
                    ),
                  ),
                  Text(
                    _featuredStoryTitle ?? '',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: FolioTypography.body(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: t.inkPrimary,
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right_rounded, size: 18, color: t.inkMuted),
          ],
        ),
      ),
    );
  }

  Future<void> _loadOlderMessages(DocumentSnapshot cursor) async {
    if (_loadingOlder || !_hasMoreOlder) return;
    setState(() => _loadingOlder = true);
    try {
      final more = await _channelService.fetchOlderMessages(
        widget.channelId,
        roomId: _currentRoomId,
        lastDoc: cursor,
      );
      if (!mounted) return;
      final existingIds = _olderMessages.map((d) => d.id).toSet();
      setState(() {
        _olderMessages = [
          ..._olderMessages,
          ...more.where((d) => !existingIds.contains(d.id)),
        ];
        _hasMoreOlder = more.length >= 25;
        _loadingOlder = false;
      });
    } catch (e) {
      debugPrint('Load older club messages error: $e');
      if (mounted) setState(() => _loadingOlder = false);
    }
  }

  Widget _buildMessageList() {
    final t = context.folio;
    final l10n = AppLocalizations.of(context)!;
    return StreamBuilder<QuerySnapshot>(
      stream: _getMessagesStream(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const NotificationListSkeleton();
        final liveDocs = snapshot.data!.docs;
        final liveIds = liveDocs.map((d) => d.id).toSet();
        final mergedDocs = <QueryDocumentSnapshot>[
          ...liveDocs,
          ..._olderMessages.where((d) => !liveIds.contains(d.id)),
        ];
        if (mergedDocs.isEmpty) {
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
                        border: Border.all(color: t.signalCoral.withValues(alpha: 0.25)),
                      ),
                      child: Icon(Icons.tag_rounded, size: 28, color: t.signalCoral),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      l10n.welcomeToRoom(_currentRoomName),
                      textAlign: TextAlign.center,
                      style: FolioTypography.display(color: t.inkPrimary, fontSize: 18),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      l10n.startConversation,
                      textAlign: TextAlign.center,
                      style: FolioTypography.body(color: t.inkSecondary, fontSize: 13.5),
                    ),
                  ],
                ),
              ),
            ),
          );
        }

        final showLoadMore = _hasMoreOlder && liveDocs.length >= 30;
        return ListView.builder(
          controller: _scrollController,
          reverse: true,
          itemCount: mergedDocs.length + (showLoadMore ? 1 : 0),
          padding: const EdgeInsets.symmetric(vertical: 16),
          itemBuilder: (context, index) {
            if (index >= mergedDocs.length) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Center(
                  child: TextButton(
                    onPressed: _loadingOlder
                        ? null
                        : () => _loadOlderMessages(mergedDocs.last),
                    child: _loadingOlder
                        ? SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: t.signalCoral,
                            ),
                          )
                        : Text(
                            l10n.clubV2LoadOlderMessages,
                            style: FolioTypography.body(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: t.signalCoral,
                            ),
                          ),
                  ),
                ),
              );
            }
            final data = mergedDocs[index].data() as Map<String, dynamic>;
            bool isSameAuthor = false;
            if (index < mergedDocs.length - 1) {
              final prevData = mergedDocs[index + 1].data() as Map<String, dynamic>;
              if (prevData['senderId'] == data['senderId']) {
                isSameAuthor = true;
              }
            }

            return _ClubMessageTile(
              data: data,
              currentUserId: currentUserId,
              ownerId: widget.ownerId,
              isSameAuthor: isSameAuthor,
              onHeaderTap: () => _handleMessageHeaderTap(data, null),
              onLongPress: () => _showMessageOptions(data, mergedDocs[index].id),
              onReactionTap: (emoji) =>
                  _handleToggleReaction(mergedDocs[index].id, data, emoji),
              onVideoTap: (url) => _showVideoPreviewDialog(url),
              onImageTap: (url) => _showImagePreviewDialog(url),
              onStoryTap: (storyId, storyTitle, storyCover) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => StoryDetailScreen(
                      storyId: storyId,
                      storyTitle: storyTitle,
                      imageUrl: storyCover,
                    ),
                  ),
                );
              },
            );
          },
        );
      },
    );
  }

  Widget _buildFloatingInputArea() {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    if (!_isMember) {
      return Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: t.surfaceCard,
          border: Border(
            top: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
          ),
        ),
        child: SafeArea(
          top: false,
          child: FolioTactileButton(
            label: folioUpper(context, l10n.joinChannel),
            expanded: true,
            height: 50,
            onPressed: _joinChannel,
          ),
        ),
      );
    }

    if (!_canSendMessages) {
      return _buildPermanentInfoBar(l10n.onlyAdminsCanPostInRoom);
    }

    if (_channelType == 'announcement' && !_isClubStaff) {
      return _buildPermanentInfoBar(l10n.onlyAdminsCanPost);
    }

    int cooldownRemaining = 0;
    if (_slowModeCooldown > 0 && _lastMessageTime != null) {
      final diff = DateTime.now().difference(_lastMessageTime!).inSeconds;
      if (diff < _slowModeCooldown) {
        cooldownRemaining = _slowModeCooldown - diff;
      }
    }

    return Container(
      padding: const EdgeInsets.fromLTRB(14, 10, 14, 14),
      decoration: BoxDecoration(
        color: t.bgCanvas,
        border: Border(
          top: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (_replyingTo != null) _buildReplyPreview(l10n),
            Container(
              decoration: BoxDecoration(
                color: t.surfaceCard,
                borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                border: Border.all(
                  color: t.borderSubtle,
                  width: FolioMetrics.hairline,
                ),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  IconButton(
                    icon: Icon(Icons.add_circle_outline_rounded, color: t.inkSecondary, size: 22),
                    onPressed: _showMediaOptions,
                  ),
                  Expanded(
                    child: TextField(
                      controller: _messageController,
                      maxLines: 5,
                      minLines: 1,
                      enabled: cooldownRemaining == 0,
                      style: FolioTypography.body(color: t.inkPrimary, fontSize: 14.5),
                      decoration: InputDecoration(
                        hintText: cooldownRemaining > 0
                            ? l10n.slowModeHint(cooldownRemaining)
                            : l10n.messageInRoomHint(_currentRoomName),
                        hintStyle: FolioTypography.body(color: t.inkMuted, fontSize: 14),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 6),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 5, right: 4),
                    child: GestureDetector(
                      onTap: cooldownRemaining > 0 ? null : _sendMessage,
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: cooldownRemaining > 0 ? t.surfaceElevated : t.signalCoral,
                          borderRadius: BorderRadius.circular(11),
                          border: Border.all(
                            color: cooldownRemaining > 0 ? t.borderSubtle : t.contrastBlock,
                          ),
                        ),
                        child: Icon(
                          Icons.arrow_upward_rounded,
                          color: cooldownRemaining > 0 ? t.inkMuted : Colors.white,
                          size: 20,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPermanentInfoBar(String text) {
    final t = context.folio;
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: t.surfaceCard,
        border: Border(
          top: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.lock_outline_rounded, color: t.inkMuted, size: 17),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                text,
                style: FolioTypography.body(color: t.inkSecondary, fontSize: 13.5)
                    .copyWith(fontStyle: FontStyle.italic),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReplyPreview(AppLocalizations l10n) {
    final t = context.folio;
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: t.surfaceCard,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: t.borderSubtle, width: FolioMetrics.hairline),
      ),
      child: Row(
        children: [
          Container(width: 3, height: 22, color: t.signalCoral),
          const SizedBox(width: 8),
          Icon(Icons.reply_rounded, size: 16, color: t.signalCoral),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              l10n.replyingTo(_replyingTo!['senderName']),
              style: FolioTypography.body(color: t.inkSecondary, fontSize: 13),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          IconButton(
            icon: Icon(Icons.close_rounded, size: 16, color: t.inkMuted),
            onPressed: () => setState(() => _replyingTo = null),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchResults() {
    final t = context.folio;
    if (_searchResults.isEmpty) {
      final l10n = AppLocalizations.of(context)!;
      return Center(
        child: Text(
          _searchController.text.isEmpty
              ? l10n.typeToSearch
              : l10n.noResultsFor(_searchController.text),
          style: FolioTypography.body(color: t.inkSecondary, fontSize: 14),
        ),
      );
    }

    return ListView.builder(
      itemCount: _searchResults.length,
      itemBuilder: (context, index) {
        final data = _searchResults[index].data() as Map<String, dynamic>;
        return _ClubMessageTile(
          data: data,
          currentUserId: currentUserId,
          ownerId: widget.ownerId,
          isSameAuthor: false,
          onHeaderTap: () => _handleMessageHeaderTap(data, null),
          onLongPress: () =>
              _showMessageOptions(data, _searchResults[index].id),
          onReactionTap: (emoji) =>
              _handleToggleReaction(_searchResults[index].id, data, emoji),
          onVideoTap: (url) => _showVideoPreviewDialog(url),
          onImageTap: (url) => _showImagePreviewDialog(url),
          onStoryTap: (storyId, storyTitle, storyCover) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => StoryDetailScreen(
                  storyId: storyId,
                  storyTitle: storyTitle,
                  imageUrl: storyCover,
                ),
              ),
            );
          },
        );
      },
    );
  }
}

class _InlineSpoilerChip extends StatefulWidget {
  final String text;
  const _InlineSpoilerChip({required this.text});

  @override
  State<_InlineSpoilerChip> createState() => _InlineSpoilerChipState();
}

class _InlineSpoilerChipState extends State<_InlineSpoilerChip> {
  bool _revealed = false;

  @override
  Widget build(BuildContext context) {
    final t = context.folio;
    return GestureDetector(
      onTap: () {
        HapticFeedback.selectionClick();
        setState(() => _revealed = !_revealed);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
        margin: const EdgeInsets.symmetric(horizontal: 2),
        decoration: BoxDecoration(
          color: _revealed
              ? t.signalCoral.withValues(alpha: 0.12)
              : t.surfaceElevated,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(
            color: _revealed
                ? t.signalCoral.withValues(alpha: 0.35)
                : t.borderSubtle,
            width: 0.8,
          ),
        ),
        child: _revealed
            ? Text(
                widget.text,
                style: FolioTypography.body(
                  color: t.inkPrimary,
                  fontSize: 13.5,
                  height: 1.35,
                ),
              )
            : ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: ImageFiltered(
                  imageFilter: ui.ImageFilter.blur(sigmaX: 5.5, sigmaY: 5.5),
                  child: Text(
                    widget.text,
                    style: FolioTypography.body(
                      color: t.inkPrimary.withValues(alpha: 0.8),
                      fontSize: 13.5,
                      height: 1.35,
                    ),
                  ),
                ),
              ),
      ),
    );
  }
}

class _ClubMessageTile extends StatelessWidget {
  final Map<String, dynamic> data;
  final String currentUserId;
  final String ownerId;
  final bool isSameAuthor;
  final VoidCallback? onLongPress;
  final VoidCallback? onHeaderTap;
  final ValueChanged<String>? onReactionTap;
  final ValueChanged<String>? onVideoTap;
  final ValueChanged<String>? onImageTap;
  final void Function(String storyId, String storyTitle, String storyCover)?
      onStoryTap;

  const _ClubMessageTile({
    required this.data,
    required this.currentUserId,
    required this.ownerId,
    this.isSameAuthor = false,
    this.onLongPress,
    this.onHeaderTap,
    this.onReactionTap,
    this.onVideoTap,
    this.onImageTap,
    this.onStoryTap,
  });

  static final RegExp _spoilerRegex = RegExp(r'\|\|([^|]+)\|\|');

  Widget _buildSpoilerAwareText(FolioTokens t, String text) {
    if (!_spoilerRegex.hasMatch(text)) {
      return Text(
        text,
        style: FolioTypography.body(
          color: t.inkPrimary,
          fontSize: 14,
          height: 1.45,
        ),
      );
    }

    final spans = <InlineSpan>[];
    int lastEnd = 0;
    for (final match in _spoilerRegex.allMatches(text)) {
      if (match.start > lastEnd) {
        spans.add(TextSpan(
          text: text.substring(lastEnd, match.start),
          style: FolioTypography.body(
            color: t.inkPrimary,
            fontSize: 14,
            height: 1.45,
          ),
        ));
      }
      final inner = match.group(1) ?? '';
      if (inner.isNotEmpty) {
        spans.add(WidgetSpan(
          alignment: PlaceholderAlignment.middle,
          child: _InlineSpoilerChip(text: inner),
        ));
      }
      lastEnd = match.end;
    }
    if (lastEnd < text.length) {
      spans.add(TextSpan(
        text: text.substring(lastEnd),
        style: FolioTypography.body(
          color: t.inkPrimary,
          fontSize: 14,
          height: 1.45,
        ),
      ));
    }
    return Text.rich(TextSpan(children: spans));
  }

  @override
  Widget build(BuildContext context) {
    final t = context.folio;
    final rawTs = data['timestamp'];
    final DateTime timestamp = rawTs is Timestamp ? rawTs.toDate() : DateTime.now();
    final timeFormat = DateFormat('HH:mm');
    final senderId = (data['senderId'] ?? '').toString();
    final effectiveRole =
        senderId == ownerId ? 'owner' : data['role']?.toString();
    final roleColor = _getRoleColor(t, effectiveRole);
    final type = (data['type'] ?? 'text').toString();
    final content = (data['content'] ?? '').toString();

    return InkWell(
      onLongPress: onLongPress,
      splashColor: t.signalCoral.withValues(alpha: 0.08),
      highlightColor: Colors.transparent,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (data['replyTo'] is Map)
              _buildReplyIndicator(
                t,
                Map<String, dynamic>.from(data['replyTo'] as Map),
              ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (!isSameAuthor)
                  GestureDetector(
                    onTap: onHeaderTap,
                    child: Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: t.surfaceElevated,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: roleColor.withValues(alpha: 0.45),
                          width: 1.5,
                        ),
                      ),
                      child: ClipOval(
                        child: _userAvatar(
                          t: t,
                          imageUrl: data['senderImage']?.toString(),
                        ),
                      ),
                    ),
                  )
                else
                  const SizedBox(width: 36),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (!isSameAuthor)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 5, left: 2),
                          child: Row(
                            children: [
                              Flexible(
                                child: GestureDetector(
                                  onTap: onHeaderTap,
                                  child: Text(
                                    (data['senderName'] ?? '').toString(),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: FolioTypography.body(
                                      color: roleColor,
                                      fontSize: 13,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                timeFormat.format(timestamp),
                                style: FolioTypography.mono(
                                  color: t.inkMuted,
                                  fontSize: 10.5,
                                ),
                              ),
                              if (data['isPinned'] == true) ...[
                                const SizedBox(width: 6),
                                Icon(
                                  Icons.push_pin_rounded,
                                  size: 11,
                                  color: t.signalCoral,
                                ),
                              ],
                            ],
                          ),
                        ),
                      Container(
                        decoration: BoxDecoration(
                          color: t.surfaceCard,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(isSameAuthor ? 14 : 4),
                            topRight: const Radius.circular(14),
                            bottomLeft: const Radius.circular(14),
                            bottomRight: const Radius.circular(14),
                          ),
                          border: Border.all(
                            color: t.borderSubtle,
                            width: FolioMetrics.hairline,
                          ),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(isSameAuthor ? 14 : 4),
                            topRight: const Radius.circular(14),
                            bottomLeft: const Radius.circular(14),
                            bottomRight: const Radius.circular(14),
                          ),
                          child: IntrinsicHeight(
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Container(width: 3, color: roleColor),
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 13,
                                      vertical: 10,
                                    ),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        if (type == 'story' &&
                                            data['metadata'] is Map)
                                          _buildStoryCard(
                                            t,
                                            Map<String, dynamic>.from(
                                                data['metadata'] as Map),
                                          )
                                        else if (type == 'image')
                                          _buildImageContent(t, content)
                                        else if (type == 'video')
                                          _buildVideoContent(t, content)
                                        else if (type == 'poll')
                                          _buildEmbeddedPoll(t)
                                        else ...[
                                          _buildSpoilerAwareText(t, content),
                                          _buildLinkPreview(t, content),
                                        ],
                                        if ((data['reactionsMap'] is Map &&
                                                (data['reactionsMap'] as Map)
                                                    .isNotEmpty) ||
                                            (data['reactions'] is Map &&
                                                (data['reactions'] as Map)
                                                    .isNotEmpty))
                                          _buildReactions(
                                            t,
                                            data['reactions'] is Map
                                                ? data['reactions'] as Map
                                                : const {},
                                            data['reactionsMap'] is Map
                                                ? data['reactionsMap'] as Map
                                                : const {},
                                          ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStoryCard(FolioTokens t, Map<String, dynamic> meta) {
    final storyId = (meta['storyId'] ?? '').toString();
    final storyTitle = (meta['storyTitle'] ?? '').toString();
    final storyCover = (meta['storyCover'] ?? '').toString();
    return GestureDetector(
      onTap: storyId.isNotEmpty && onStoryTap != null
          ? () => onStoryTap!(storyId, storyTitle, storyCover)
          : null,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: t.surfaceElevated,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: t.borderSubtle),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: storyCover.isNotEmpty
                  ? CodexCachedImage(
                      imageUrl: storyCover,
                      width: 36,
                      height: 48,
                      fit: BoxFit.cover,
                    )
                  : Container(
                      width: 36,
                      height: 48,
                      color: t.signalCoral.withValues(alpha: 0.14),
                      child: Icon(Icons.auto_stories_rounded,
                          size: 18, color: t.signalCoral),
                    ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                storyTitle.isNotEmpty ? storyTitle : (data['content'] ?? '').toString(),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: FolioTypography.body(
                  color: t.inkPrimary,
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            Icon(Icons.chevron_right_rounded, size: 18, color: t.signalCoral),
          ],
        ),
      ),
    );
  }

  Widget _buildEmbeddedPoll(FolioTokens t) {
    final question =
        (data['pollQuestion'] ?? data['content'] ?? 'Poll').toString();
    final rawOpts = data['pollOptions'] is List ? (data['pollOptions'] as List) : const [];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.poll_rounded, size: 15, color: t.petrolTeal),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                question,
                style: FolioTypography.body(
                  color: t.inkPrimary,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ...rawOpts.whereType<Map>().map((opt) {
          final text = (opt['text'] ?? opt['label'] ?? '').toString();
          final votes = (opt['votes'] as num?)?.toInt() ?? 0;
          return Container(
            width: double.infinity,
            margin: const EdgeInsets.only(bottom: 4),
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
            decoration: BoxDecoration(
              color: t.surfaceElevated,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: t.borderSubtle),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    text,
                    style: FolioTypography.body(color: t.inkPrimary, fontSize: 12.5),
                  ),
                ),
                Text(
                  '$votes',
                  style: FolioTypography.mono(color: t.signalCoral, fontSize: 10.5),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }

  Widget _buildImageContent(FolioTokens t, String url) {
    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: GestureDetector(
        onTap: onImageTap != null && url.isNotEmpty ? () => onImageTap!(url) : null,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: CodexCachedImage(
            imageUrl: url,
            fit: BoxFit.cover,
            errorWidget: Container(
              height: 100,
              color: t.surfaceElevated,
              child: Center(
                child: Icon(Icons.broken_image_rounded, color: t.inkMuted),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildVideoContent(FolioTokens t, String url) {
    final uri = Uri.tryParse(url);
    final host = uri?.host.isNotEmpty == true ? uri!.host : 'Video';
    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: GestureDetector(
        onTap: onVideoTap != null && url.isNotEmpty ? () => onVideoTap!(url) : null,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Container(
            height: 154,
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF141824), Color(0xFF0E1017)],
              ),
              border: Border.all(color: t.signalCoral.withValues(alpha: 0.45)),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        color: t.signalCoral.withValues(alpha: 0.92),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.play_arrow_rounded,
                        color: Colors.white,
                        size: 32,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      host,
                      style: FolioTypography.mono(
                        color: Colors.white70,
                        fontSize: 10.5,
                      ),
                    ),
                  ],
                ),
                Positioned(
                  right: 10,
                  bottom: 8,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                    decoration: BoxDecoration(
                      color: Colors.black54,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      'VIDEO',
                      style: FolioTypography.mono(
                        color: Colors.white,
                        fontSize: 9,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildReplyIndicator(FolioTokens t, Map<String, dynamic> replyTo) {
    final preview = (replyTo['content'] ?? '')
        .toString()
        .replaceAll(_spoilerRegex, '[Spoiler]');
    return Padding(
      padding: const EdgeInsets.only(left: 46, bottom: 4),
      child: Row(
        children: [
          Icon(Icons.reply_rounded, size: 13, color: t.inkMuted),
          const SizedBox(width: 6),
          Text(
            "${replyTo['senderName']}: ",
            style: FolioTypography.body(
              color: t.inkSecondary,
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
            ),
          ),
          Expanded(
            child: Text(
              preview,
              style: FolioTypography.body(color: t.inkMuted, fontSize: 11.5),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLinkPreview(FolioTokens t, String text) {
    if (_spoilerRegex.hasMatch(text)) return const SizedBox.shrink();
    final RegExp urlRegex = RegExp(
      r"(https?:\/\/(?:www\.|(?!www))[a-zA-Z0-9][a-zA-Z0-9-]+[a-zA-Z0-9]\.[^\s]{2,}|www\.[a-zA-Z0-9][a-zA-Z0-9-]+[a-zA-Z0-9]\.[^\s]{2,}|https?:\/\/(?:www\.|(?!www))[a-zA-Z0-9]+\.[^\s]{2,}|www\.[a-zA-Z0-9]+\.[^\s]{2,})",
      caseSensitive: false,
    );

    final match = urlRegex.firstMatch(text);
    if (match != null) {
      final String url = match.group(0)!;
      return Padding(
        padding: const EdgeInsets.only(top: 8),
        child: AnyLinkPreview(
          link: url,
          displayDirection: UIDirection.uiDirectionVertical,
          bodyMaxLines: 3,
          borderRadius: 10,
          removeElevation: true,
          boxShadow: const [],
          backgroundColor: t.surfaceElevated,
          titleStyle: FolioTypography.body(
            color: t.inkPrimary,
            fontSize: 13,
            fontWeight: FontWeight.w700,
          ),
          bodyStyle: FolioTypography.body(color: t.inkSecondary, fontSize: 11),
          errorWidget: GestureDetector(
            onTap: () async {
              final uri = Uri.tryParse(url.startsWith('http') ? url : 'https://$url');
              if (uri != null && await canLaunchUrl(uri)) {
                await launchUrl(uri, mode: LaunchMode.externalApplication);
              }
            },
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: t.surfaceElevated,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: t.borderSubtle,
                  width: FolioMetrics.hairline,
                ),
              ),
              child: Row(
                children: [
                  Icon(Icons.link_rounded, color: t.petrolTeal, size: 18),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      url,
                      style: FolioTypography.mono(color: t.inkMuted, fontSize: 10.5),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Icon(Icons.open_in_new_rounded, size: 14, color: t.inkMuted),
                ],
              ),
            ),
          ),
        ),
      );
    }
    return const SizedBox.shrink();
  }

  Widget _buildReactions(
    FolioTokens t,
    Map<dynamic, dynamic> legacyReactions,
    Map<dynamic, dynamic> reactionsMap,
  ) {
    final counts = <String, int>{};
    final myEmojis = <String>{};

    if (legacyReactions.isNotEmpty) {
      legacyReactions.forEach((emoji, users) {
        final e = emoji?.toString() ?? '';
        if (e.isNotEmpty && users is List && users.isNotEmpty) {
          counts[e] = users.length;
          if (currentUserId.isNotEmpty && users.contains(currentUserId)) {
            myEmojis.add(e);
          }
        }
      });
    }
    if (counts.isEmpty && reactionsMap.isNotEmpty) {
      reactionsMap.forEach((uid, emoji) {
        final e = emoji?.toString() ?? '';
        if (e.isNotEmpty) {
          counts[e] = (counts[e] ?? 0) + 1;
          if (uid?.toString() == currentUserId) {
            myEmojis.add(e);
          }
        }
      });
    } else if (currentUserId.isNotEmpty) {
      final mapped = reactionsMap[currentUserId]?.toString();
      if (mapped != null && mapped.isNotEmpty) {
        myEmojis.add(mapped);
      }
    }

    if (counts.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Wrap(
        spacing: 5,
        runSpacing: 5,
        children: counts.entries.map((entry) {
          final isMine = myEmojis.contains(entry.key);
          return GestureDetector(
            onTap: onReactionTap != null
                ? () {
                    HapticFeedback.selectionClick();
                    onReactionTap!(entry.key);
                  }
                : null,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 7.5, vertical: 3),
              decoration: BoxDecoration(
                color: isMine
                    ? t.signalCoral.withValues(alpha: 0.2)
                    : t.surfaceElevated,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: isMine ? t.signalCoral : t.borderSubtle,
                  width: isMine ? 1.2 : FolioMetrics.hairline,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(entry.key, style: const TextStyle(fontSize: 12)),
                  const SizedBox(width: 4),
                  Text(
                    '${entry.value}',
                    style: FolioTypography.mono(
                      color: isMine ? t.signalCoral : t.inkPrimary,
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Color _getRoleColor(FolioTokens t, String? role) {
    switch (role) {
      case 'owner':
        return t.signalCoral;
      case 'admin':
        return t.petrolTeal;
      case 'moderator':
        return t.statusWarning;
      default:
        return t.inkMuted;
    }
  }

  Widget _userAvatar({required FolioTokens t, String? imageUrl}) {
    if (imageUrl != null && imageUrl.isNotEmpty) {
      return Image.network(
        imageUrl,
        width: 36,
        height: 36,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) =>
            Icon(Icons.person_rounded, color: t.inkMuted, size: 20),
      );
    }
    return Icon(Icons.person_rounded, color: t.inkMuted, size: 20);
  }
}

class _FeaturedBookPickerSheet extends StatefulWidget {
  final String channelId;
  final ChannelService channelService;
  final String? featuredStoryId;

  const _FeaturedBookPickerSheet({
    required this.channelId,
    required this.channelService,
    required this.featuredStoryId,
  });

  @override
  State<_FeaturedBookPickerSheet> createState() =>
      _FeaturedBookPickerSheetState();
}

class _FeaturedBookPickerSheetState extends State<_FeaturedBookPickerSheet> {
  final TextEditingController _searchCtrl = TextEditingController();
  List<QueryDocumentSnapshot<Map<String, dynamic>>> _stories = [];
  bool _loading = true;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _loadStories();
  }

  Future<void> _loadStories() async {
    try {
      final snap = await FirebaseFirestore.instance
          .collection('stories')
          .where('isPublished', isEqualTo: true)
          .orderBy('createdAt', descending: true)
          .limit(30)
          .get();
      if (!mounted) return;
      setState(() {
        _stories = snap.docs
            .where((d) => d.data()['moderationHidden'] != true)
            .toList();
        _loading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _loading = false);
    }
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    final media = MediaQuery.of(context);
    final bottomInset = media.viewInsets.bottom;
    final maxSheetHeight =
        (media.size.height - bottomInset - media.padding.top - 32)
            .clamp(220.0, media.size.height * 0.72);

    final q = _searchCtrl.text.trim().toLowerCase();
    final filtered = _stories.where((d) {
      if (q.isEmpty) return true;
      final title = (d.data()['title'] ?? '').toString().toLowerCase();
      return title.contains(q);
    }).toList();

    return AnimatedPadding(
      duration: const Duration(milliseconds: 160),
      curve: Curves.easeOut,
      padding: EdgeInsets.only(bottom: bottomInset),
      child: Container(
        height: maxSheetHeight,
        padding: EdgeInsets.fromLTRB(
          16,
          12,
          16,
          media.padding.bottom + 14,
        ),
        decoration: BoxDecoration(
          color: t.surfaceCard,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
          border: Border.all(color: t.borderSubtle, width: 0.8),
        ),
        child: Column(
          children: [
            Container(
              width: 34,
              height: 3.5,
              decoration: BoxDecoration(
                color: t.borderSubtle,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Icon(Icons.auto_stories_rounded,
                    size: 18, color: t.signalCoral),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l10n.clubV2SetBook,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: FolioTypography.display(
                        color: t.inkPrimary, fontSize: 16),
                  ),
                ),
                if (widget.featuredStoryId != null &&
                    widget.featuredStoryId!.isNotEmpty)
                  TextButton(
                    onPressed: _saving
                        ? null
                        : () async {
                            setState(() => _saving = true);
                            try {
                              await widget.channelService.setFeaturedStory(
                                channelId: widget.channelId,
                                storyId: null,
                                storyTitle: null,
                                storyCover: null,
                              );
                              if (context.mounted) Navigator.pop(context);
                            } finally {
                              if (mounted) setState(() => _saving = false);
                            }
                          },
                    child: Text(
                      l10n.clubV2ClearBook,
                      style: FolioTypography.body(
                        fontSize: 12,
                        color: t.statusDanger,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _searchCtrl,
              onChanged: (_) => setState(() {}),
              style: FolioTypography.body(color: t.inkPrimary, fontSize: 13.5),
              decoration: InputDecoration(
                hintText: l10n.clubV2BookPlaceholder,
                hintStyle:
                    FolioTypography.body(color: t.inkMuted, fontSize: 13),
                prefixIcon:
                    Icon(Icons.search_rounded, size: 18, color: t.signalCoral),
                filled: true,
                fillColor: t.surfaceElevated,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: t.borderSubtle, width: 0.8),
                ),
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: _loading
                  ? Center(
                      child: SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.2,
                          color: t.signalCoral,
                        ),
                      ),
                    )
                  : filtered.isEmpty
                      ? Center(
                          child: Text(
                            l10n.noResultsFound,
                            style: FolioTypography.body(color: t.inkMuted),
                          ),
                        )
                      : ListView.separated(
                          itemCount: filtered.length,
                          separatorBuilder: (_, __) => Divider(
                            height: 0.6,
                            color: t.borderSubtle,
                          ),
                          itemBuilder: (_, idx) {
                            final d = filtered[idx];
                            final s = d.data();
                            final title = (s['title'] ?? '').toString();
                            final cover = (s['coverUrl'] ?? '').toString();
                            return ListTile(
                              dense: true,
                              contentPadding:
                                  const EdgeInsets.symmetric(vertical: 2),
                              leading: ClipRRect(
                                borderRadius: BorderRadius.circular(6),
                                child: cover.isNotEmpty
                                    ? CodexCachedImage(
                                        imageUrl: cover,
                                        width: 34,
                                        height: 46,
                                        fit: BoxFit.cover,
                                      )
                                    : Container(
                                        width: 34,
                                        height: 46,
                                        color: t.surfaceElevated,
                                        child: Icon(Icons.menu_book_rounded,
                                            size: 16, color: t.signalCoral),
                                      ),
                              ),
                              title: Text(
                                title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: FolioTypography.body(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w600,
                                  color: t.inkPrimary,
                                ),
                              ),
                              subtitle: Text(
                                (s['authorName'] ?? '').toString(),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: FolioTypography.body(
                                  fontSize: 11.5,
                                  color: t.inkMuted,
                                ),
                              ),
                              trailing: Icon(Icons.push_pin_outlined,
                                  size: 16, color: t.signalCoral),
                              onTap: _saving
                                  ? null
                                  : () async {
                                      setState(() => _saving = true);
                                      try {
                                        await widget.channelService
                                            .setFeaturedStory(
                                          channelId: widget.channelId,
                                          storyId: d.id,
                                          storyTitle: title,
                                          storyCover: cover,
                                        );
                                        if (context.mounted) {
                                          Navigator.pop(context);
                                        }
                                      } finally {
                                        if (mounted) {
                                          setState(() => _saving = false);
                                        }
                                      }
                                    },
                            );
                          },
                        ),
            ),
          ],
        ),
      ),
    );
  }
}
