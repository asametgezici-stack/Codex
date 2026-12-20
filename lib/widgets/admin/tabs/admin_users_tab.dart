import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

import '../../../providers/admin_auth_provider.dart';
import '../../../screens/public_profile_screen.dart';
import '../../../services/admin_service.dart';
import '../../../services/user_repair_service.dart';
import '../../../widgets/author_avatar.dart';
import '../../../widgets/user_badge_widget.dart';
import '../../skeleton/skeleton_loaders.dart';

class AdminUsersTab extends StatefulWidget {
  final Function(String userId, String userName)? onShowNotification;
  final StaffAccess? staffAccess;

  const AdminUsersTab({
    super.key,
    this.onShowNotification,
    this.staffAccess,
  });

  @override
  State<AdminUsersTab> createState() => _AdminUsersTabState();
}

class _AdminUsersTabState extends State<AdminUsersTab> {
  static const int _pageSize = 30;

  AppLocalizations get l10n => AppLocalizations.of(context)!;
  final AdminService _adminService = AdminService();
  final TextEditingController _searchController = TextEditingController();
  Timer? _searchDebounce;

  final List<Map<String, dynamic>> _users = [];
  DocumentSnapshot<Map<String, dynamic>>? _lastDoc;
  int? _platformTotalUsers;

  bool _loadingList = true;
  bool _loadingMore = false;
  bool _searchingServer = false;
  bool _hasMore = true;
  bool _isBusyAction = false;
  String? _loadError;

  String _selectedFilter = 'all'; // all, pioneers, regular, admins, pinned
  String _searchQuery = '';

  bool get _isSuperAdmin => widget.staffAccess?.isSuperAdmin ?? true;

  @override
  void initState() {
    super.initState();
    _loadTotalCount();
    _loadUsersPage(reset: true);
  }

  @override
  void dispose() {
    _searchDebounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  bool _isProtectedStaff(String uid, Map<String, dynamic> data) {
    final currentUid = FirebaseAuth.instance.currentUser?.uid;
    if (currentUid != null && uid == currentUid) return true;
    if (data['isAdmin'] == true) return true;
    final role = (data['role'] ?? '').toString().toLowerCase();
    if (role == 'admin') return true;
    final roles = data['adminRoles'];
    if (roles is List && roles.isNotEmpty) return true;
    return false;
  }

  Future<void> _loadTotalCount() async {
    try {
      final snap = await FirebaseFirestore.instance
          .collection('app_config')
          .doc('admin_stats')
          .get();
      final counts = snap.data()?['counts'] as Map?;
      final total = (counts?['users'] as num?)?.toInt();
      if (mounted && total != null) {
        setState(() => _platformTotalUsers = total);
      }
    } catch (_) {}
  }

  Future<void> _refreshCurrentView() async {
    await _loadTotalCount();
    if (_searchQuery.trim().isNotEmpty) {
      await _searchDirectory(_searchQuery.trim());
    } else {
      await _loadUsersPage(reset: true);
    }
  }

  Future<void> _loadUsersPage({bool reset = false}) async {
    if (!reset && (_loadingMore || !_hasMore)) return;
    if (mounted) {
      setState(() {
        if (reset) {
          _loadingList = true;
          _loadError = null;
          _users.clear();
          _lastDoc = null;
          _hasMore = true;
        } else {
          _loadingMore = true;
        }
      });
    }
    try {
      Query<Map<String, dynamic>> q = FirebaseFirestore.instance
          .collection('users')
          .orderBy('createdAt', descending: true);
      if (!reset && _lastDoc != null) {
        q = q.startAfterDocument(_lastDoc!);
      }
      QuerySnapshot<Map<String, dynamic>> snap;
      try {
        snap = await q.limit(_pageSize).get();
      } catch (_) {
        Query<Map<String, dynamic>> fallback =
            FirebaseFirestore.instance.collection('users');
        if (!reset && _lastDoc != null) {
          fallback = fallback.startAfterDocument(_lastDoc!);
        }
        snap = await fallback.limit(_pageSize).get();
      }
      if (!mounted) return;
      final pageItems = snap.docs
          .map((d) => <String, dynamic>{'id': d.id, ...d.data()})
          .toList();
      setState(() {
        if (reset) _users.clear();
        _users.addAll(pageItems);
        _lastDoc = snap.docs.isNotEmpty ? snap.docs.last : _lastDoc;
        _hasMore = snap.docs.length == _pageSize;
        _loadingList = false;
        _loadingMore = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _loadError = e.toString();
        _loadingList = false;
        _loadingMore = false;
      });
    }
  }

  Future<void> _searchDirectory(String query) async {
    final trimmed = query.trim();
    if (trimmed.isEmpty) {
      await _loadUsersPage(reset: true);
      return;
    }
    if (mounted) {
      setState(() {
        _searchingServer = true;
        _loadError = null;
      });
    }
    try {
      final res = await FirebaseFunctions.instanceFor(region: 'us-central1')
          .httpsCallable('adminSearchDirectory')
          .call({'target': 'users', 'query': trimmed, 'limit': _pageSize});
      final rawItems = (res.data as Map?)?['items'] as List? ?? const [];
      final items = rawItems
          .whereType<Map>()
          .map((e) => Map<String, dynamic>.from(e))
          .toList();
      if (!mounted) return;
      setState(() {
        _users
          ..clear()
          ..addAll(items);
        _hasMore = false;
        _loadingList = false;
        _searchingServer = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _searchingServer = false;
        _loadingList = false;
        _loadError = e.toString();
      });
    }
  }

  void _onSearchChanged(String val) {
    final trimmed = val.trim();
    setState(() => _searchQuery = trimmed);
    _searchDebounce?.cancel();
    _searchDebounce = Timer(const Duration(milliseconds: 380), () {
      if (!mounted) return;
      if (trimmed.isEmpty) {
        _loadUsersPage(reset: true);
      } else {
        _searchDirectory(trimmed);
      }
    });
  }

  void _navigateToUserProfile(String userId) {
    if (userId.isEmpty) return;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PublicProfileScreen(userId: userId),
      ),
    );
  }

  Future<void> _editUserRank(String uid, Map<String, dynamic> data) async {
    final currentJoinIndex = data['joinIndex'];
    final bool isPinned = data['joinIndexPinned'] == true;
    final userName = (data['name'] ?? data['username'] ?? l10n.user).toString();

    final rankController = TextEditingController(
      text: currentJoinIndex != null ? currentJoinIndex.toString() : '',
    );
    bool shouldPin = isPinned;

    await showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.amber.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.stars_rounded,
                    color: Colors.amber, size: 24),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.adminUsersEditPioneerTitle,
                      style: GoogleFonts.outfit(
                          fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                    Text(
                      userName,
                      style:
                          TextStyle(fontSize: 12, color: Colors.grey.shade600),
                    ),
                  ],
                ),
              ),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.adminUsersJoinIndexColon,
                style: GoogleFonts.outfit(
                    fontWeight: FontWeight.w600, fontSize: 13),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: rankController,
                keyboardType: TextInputType.number,
                autofocus: true,
                decoration: InputDecoration(
                  hintText: l10n.adminUsersRankExample,
                  prefixIcon:
                      const Icon(Icons.numbers_rounded, color: Colors.orange),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                  helperText: l10n.adminUsersPioneerBadgeHelper,
                ),
              ),
              const SizedBox(height: 16),
              CheckboxListTile(
                value: shouldPin,
                title: Text(
                  l10n.adminUsersPinRankTitle,
                  style: const TextStyle(
                      fontSize: 13, fontWeight: FontWeight.bold),
                ),
                subtitle: Text(
                  l10n.adminUsersPinRankDesc,
                  style: const TextStyle(fontSize: 11, color: Colors.grey),
                ),
                controlAffinity: ListTileControlAffinity.leading,
                contentPadding: EdgeInsets.zero,
                activeColor: Colors.orange,
                onChanged: (val) {
                  setDialogState(() => shouldPin = val ?? true);
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(l10n.cancel),
            ),
            ElevatedButton(
              onPressed: () async {
                final int? newRank = int.tryParse(rankController.text.trim());
                if (newRank == null || newRank < 1) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(l10n.adminUsersEnterValidPositive)),
                  );
                  return;
                }
                Navigator.pop(ctx);
                setState(() => _isBusyAction = true);
                final messenger = ScaffoldMessenger.of(context);
                try {
                  await _adminService.updateUserJoinIndex(
                    uid,
                    newRank,
                    isPinned: shouldPin,
                  );
                  await _refreshCurrentView();
                  if (mounted) {
                    messenger.showSnackBar(
                      SnackBar(
                        content: Text(l10n.adminUsersRankUpdatedMsg(
                            userName, newRank.toString())),
                        backgroundColor: Colors.green,
                      ),
                    );
                  }
                } catch (e) {
                  if (mounted) {
                    messenger.showSnackBar(
                      SnackBar(
                        content: Text(l10n.hataE1(e)),
                        backgroundColor: Colors.red,
                      ),
                    );
                  }
                } finally {
                  if (mounted) setState(() => _isBusyAction = false);
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
              child: Text(l10n.adminUsersSaveApplyBtn),
            ),
          ],
        ),
      ),
    ).whenComplete(() {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        rankController.dispose();
      });
    });
  }

  Future<void> _runSmartChronologicalRanking() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Row(
          children: [
            const Icon(Icons.auto_awesome, color: Colors.amber),
            const SizedBox(width: 8),
            Expanded(child: Text(l10n.adminUsersSmartChronoTitle)),
          ],
        ),
        content: Text(l10n.adminUsersSmartChronoDesc),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancel),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange, foregroundColor: Colors.white),
            child: Text(l10n.adminUsersStartRankingBtn),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    setState(() => _isBusyAction = true);
    try {
      final totalRanked = await _adminService.createJoinIndexes();
      await _refreshCurrentView();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.adminUsersRankedSuccess(totalRanked.toString())),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.adminUsersRankingError(e.toString())),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isBusyAction = false);
    }
  }

  Future<void> _runFullProfileRepair() async {
    setState(() => _isBusyAction = true);
    try {
      final repairedCount =
          await UserRepairService.instance.repairAllUserProfiles(
        onProgress: (cur, tot) {
          debugPrint('Profile repair progress: $cur / $tot');
        },
      );
      await _refreshCurrentView();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content:
                Text(l10n.adminUsersRepairedSuccess(repairedCount.toString())),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.adminUsersRepairError(e.toString())),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isBusyAction = false);
    }
  }

  Future<void> _deleteSingleUser(String uid, Map<String, dynamic> data) async {
    final name = (data['name'] as String?)?.trim() ?? l10n.user;
    if (_isProtectedStaff(uid, data)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            uid == FirebaseAuth.instance.currentUser?.uid
                ? l10n.adminCannotDeleteOwnAccount
                : l10n.adminUsersCannotDeleteAdmin,
          ),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.adminUsersDeleteUserTitle),
        content: Text(l10n.adminUsersDeleteUserConfirm(name)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancel),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent,
              foregroundColor: Colors.white,
            ),
            child: Text(l10n.yesDelete),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    setState(() => _isBusyAction = true);
    try {
      await _adminService.deleteUser(uid);
      if (mounted) {
        setState(() => _users.removeWhere((u) => (u['id'] ?? '') == uid));
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.adminUsersDeletedSuccess(name)),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.adminUsersDeleteError(e.toString())),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isBusyAction = false);
    }
  }

  String _formatDate(dynamic rawDate) {
    if (rawDate is Timestamp) {
      return DateFormat('dd.MM.yyyy HH:mm').format(rawDate.toDate());
    }
    if (rawDate is Map && rawDate['_seconds'] is num) {
      final ms = (rawDate['_seconds'] as num).toInt() * 1000;
      return DateFormat('dd.MM.yyyy HH:mm')
          .format(DateTime.fromMillisecondsSinceEpoch(ms));
    }
    if (rawDate is int) {
      return DateFormat('dd.MM.yyyy HH:mm').format(
        DateTime.fromMillisecondsSinceEpoch(
            rawDate > 1000000000000 ? rawDate : rawDate * 1000),
      );
    }
    if (rawDate is String) {
      final parsed = DateTime.tryParse(rawDate);
      if (parsed != null) {
        return DateFormat('dd.MM.yyyy HH:mm').format(parsed);
      }
    }
    return '-';
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    int pioneersCount = 0;
    int pinnedCount = 0;
    int adminsCount = 0;

    for (final data in _users) {
      final jIndex = (data['joinIndex'] as num?)?.toInt();
      if (jIndex != null && jIndex > 0 && jIndex <= 1000) pioneersCount++;
      if (data['joinIndexPinned'] == true) pinnedCount++;
      if (_isProtectedStaff((data['id'] ?? '').toString(), data)) adminsCount++;
    }

    final filteredUsers = _users.where((data) {
      final uid = (data['id'] ?? '').toString();
      final isPinned = data['joinIndexPinned'] == true;
      final isStaff = _isProtectedStaff(uid, data);
      final rawJ = data['joinIndex'];
      final int? jIndexNum =
          rawJ is num ? rawJ.toInt() : int.tryParse(rawJ?.toString() ?? '');

      if (_selectedFilter == 'pioneers' &&
          (jIndexNum == null || jIndexNum < 1 || jIndexNum > 1000)) {
        return false;
      }
      if (_selectedFilter == 'regular' &&
          (jIndexNum != null && jIndexNum <= 1000)) {
        return false;
      }
      if (_selectedFilter == 'admins' && !isStaff) {
        return false;
      }
      if (_selectedFilter == 'pinned' && !isPinned) {
        return false;
      }
      return true;
    }).toList();

    return Stack(
      children: [
        Column(
          children: [
            _buildHeader(
              isDark,
              _platformTotalUsers ?? _users.length,
              pioneersCount,
              pinnedCount,
              adminsCount,
            ),
            _buildSearchAndFilters(isDark),
            Expanded(
              child: _loadingList
                  ? const NotificationListSkeleton()
                  : _loadError != null
                      ? Center(
                          child: Padding(
                            padding: const EdgeInsets.all(20),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(_loadError!, textAlign: TextAlign.center),
                                const SizedBox(height: 12),
                                OutlinedButton.icon(
                                  onPressed: _refreshCurrentView,
                                  icon: const Icon(Icons.refresh_rounded),
                                  label: Text(l10n.webAdminRefreshDataBtn),
                                ),
                              ],
                            ),
                          ),
                        )
                      : RefreshIndicator(
                          onRefresh: _refreshCurrentView,
                          child: filteredUsers.isEmpty
                              ? ListView(
                                  physics:
                                      const AlwaysScrollableScrollPhysics(),
                                  children: [
                                    const SizedBox(height: 80),
                                    Center(
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(
                                            Icons.person_search_rounded,
                                            size: 64,
                                            color: isDark
                                                ? Colors.white24
                                                : Colors.black26,
                                          ),
                                          const SizedBox(height: 12),
                                          Text(
                                            l10n.adminUsersNoSearchMatch,
                                            style: GoogleFonts.outfit(
                                              color: isDark
                                                  ? Colors.white54
                                                  : Colors.black54,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                )
                              : ListView.separated(
                                  physics:
                                      const AlwaysScrollableScrollPhysics(),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 20, vertical: 12),
                                  itemCount: filteredUsers.length +
                                      (_hasMore && _searchQuery.isEmpty
                                          ? 1
                                          : 0),
                                  separatorBuilder: (_, __) =>
                                      const SizedBox(height: 8),
                                  itemBuilder: (context, index) {
                                    if (index >= filteredUsers.length) {
                                      return Padding(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 10),
                                        child: Center(
                                          child: OutlinedButton.icon(
                                            onPressed: _loadingMore
                                                ? null
                                                : () => _loadUsersPage(),
                                            icon: _loadingMore
                                                ? const SizedBox(
                                                    width: 14,
                                                    height: 14,
                                                    child:
                                                        CircularProgressIndicator(
                                                            strokeWidth: 2),
                                                  )
                                                : const Icon(
                                                    Icons.expand_more_rounded),
                                            label: Text(l10n.loadMore),
                                          ),
                                        ),
                                      );
                                    }
                                    return _buildUserTile(
                                        filteredUsers[index], isDark);
                                  },
                                ),
                        ),
            ),
          ],
        ),
        if (_isBusyAction)
          Container(
            color: Colors.black.withValues(alpha: 0.5),
            child: Center(
              child: Card(
                color: const Color(0xFF1B1B26),
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const CircularProgressIndicator(color: Colors.orange),
                      const SizedBox(height: 16),
                      Text(
                        l10n.adminUsersCalculatingRanks,
                        style: const TextStyle(
                            color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildHeader(
      bool isDark, int total, int pioneers, int pinned, int admins) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF13141F) : Colors.white,
        border: Border(
          bottom: BorderSide(color: isDark ? Colors.white10 : Colors.black12),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.people_alt_rounded,
                  color: Colors.orange, size: 22),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  l10n.adminUsersHeaderUpper,
                  style: GoogleFonts.outfit(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.8,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            l10n.adminUsersHeaderDesc,
            style: TextStyle(
              fontSize: 12,
              color: isDark ? Colors.white54 : Colors.black54,
            ),
          ),
          if (_isSuperAdmin) ...[
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                ElevatedButton.icon(
                  onPressed:
                      _isBusyAction ? null : _runSmartChronologicalRanking,
                  icon: const Icon(Icons.auto_awesome, size: 16),
                  label: Text(l10n.adminUsersSmartChronoTitle),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.amber.shade700,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 10),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                    textStyle: GoogleFonts.outfit(
                        fontSize: 12, fontWeight: FontWeight.bold),
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: _isBusyAction ? null : _runFullProfileRepair,
                  icon: const Icon(Icons.build_rounded, size: 16),
                  label: Text(l10n.adminUsersRepairAllBtn),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurpleAccent,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 10),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                    textStyle: GoogleFonts.outfit(
                        fontSize: 12, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ],
          const SizedBox(height: 14),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildMiniKpi(l10n.adminUsersKpiTotalUpper, '$total',
                    Icons.groups_rounded, Colors.blue, isDark),
                const SizedBox(width: 8),
                _buildMiniKpi(l10n.adminUsersKpiPioneerUpper, '$pioneers',
                    Icons.stars_rounded, Colors.amber, isDark),
                const SizedBox(width: 8),
                _buildMiniKpi(l10n.adminUsersKpiPinnedUpper, '$pinned',
                    Icons.push_pin_rounded, Colors.purpleAccent, isDark),
                const SizedBox(width: 8),
                _buildMiniKpi(
                  l10n.adminUsersKpiAdminUpper,
                  '$admins',
                  Icons.admin_panel_settings_rounded,
                  Colors.redAccent,
                  isDark,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMiniKpi(
      String label, String value, IconData icon, Color color, bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1B1B26) : Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isDark ? Colors.white10 : Colors.black12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white54 : Colors.black54,
                ),
              ),
              Text(
                value,
                style: GoogleFonts.outfit(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: color,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSearchAndFilters(bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      color: isDark ? const Color(0xFF0F1018) : const Color(0xFFF0F2F7),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _searchController,
                  onChanged: _onSearchChanged,
                  onSubmitted: (v) {
                    _searchDebounce?.cancel();
                    _searchDirectory(v);
                  },
                  decoration: InputDecoration(
                    hintText: l10n.adminUsersSearchHint,
                    prefixIcon: const Icon(Icons.search_rounded),
                    suffixIcon: _searchingServer
                        ? const Padding(
                            padding: EdgeInsets.all(12),
                            child: SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            ),
                          )
                        : (_searchQuery.isNotEmpty
                            ? IconButton(
                                icon: const Icon(Icons.clear_rounded),
                                onPressed: () {
                                  _searchController.clear();
                                  _onSearchChanged('');
                                },
                              )
                            : null),
                    filled: true,
                    fillColor: isDark ? const Color(0xFF171824) : Colors.white,
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 10),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                          color: isDark ? Colors.white10 : Colors.black12),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                          color: isDark ? Colors.white10 : Colors.black12),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                onPressed: _searchingServer
                    ? null
                    : () {
                        _searchDebounce?.cancel();
                        _searchDirectory(_searchController.text);
                      },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                child: Text(l10n.search),
              ),
            ],
          ),
          const SizedBox(height: 10),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildFilterChip(l10n.all, 'all', isDark),
                const SizedBox(width: 6),
                _buildFilterChip(
                    l10n.adminUsersFilterPioneers, 'pioneers', isDark),
                const SizedBox(width: 6),
                _buildFilterChip(
                    l10n.adminUsersFilterRegular, 'regular', isDark),
                const SizedBox(width: 6),
                _buildFilterChip(l10n.adminUsersFilterAdmins, 'admins', isDark),
                const SizedBox(width: 6),
                _buildFilterChip(l10n.adminUsersFilterPinned, 'pinned', isDark),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, String value, bool isDark) {
    final isSelected = _selectedFilter == value;
    return ChoiceChip(
      label: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      selected: isSelected,
      selectedColor: Colors.orange.withValues(alpha: 0.2),
      side: BorderSide(
        color: isSelected
            ? Colors.orange
            : (isDark ? Colors.white12 : Colors.black12),
      ),
      onSelected: (selected) {
        if (selected) setState(() => _selectedFilter = value);
      },
    );
  }

  Widget _buildUserTile(Map<String, dynamic> data, bool isDark) {
    final uid = (data['id'] ?? '').toString();
    final name = (data['name'] as String?)?.trim() ?? l10n.okur;
    final username = (data['username'] as String?)?.trim() ?? '';
    final email = (data['email'] as String?)?.trim() ?? '';
    final profilePic = (data['profilePic'] as String?)?.trim() ?? '';
    final isPinned = data['joinIndexPinned'] == true;
    final isProtected = _isProtectedStaff(uid, data);

    final dynamic rawJoinIndex = data['joinIndex'];
    int? joinIndex;
    if (rawJoinIndex is int) {
      joinIndex = rawJoinIndex;
    } else if (rawJoinIndex is num) {
      joinIndex = rawJoinIndex.toInt();
    } else if (rawJoinIndex is String) {
      joinIndex = int.tryParse(rawJoinIndex);
    }

    final bool isPioneer =
        joinIndex != null && joinIndex > 0 && joinIndex <= 1000;
    final String dateStr = _formatDate(data['createdAt'] ?? data['joinedAt']);

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF141522) : Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isPinned
              ? Colors.purpleAccent.withValues(alpha: 0.4)
              : (isDark
                  ? Colors.white.withValues(alpha: 0.06)
                  : Colors.black.withValues(alpha: 0.06)),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 64,
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
                decoration: BoxDecoration(
                  color: isPioneer
                      ? Colors.amber.withValues(alpha: 0.15)
                      : (isDark ? Colors.white10 : Colors.black12),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: isPioneer
                        ? Colors.amber.withValues(alpha: 0.5)
                        : Colors.transparent,
                  ),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (isPioneer)
                          const Icon(Icons.stars_rounded,
                              color: Colors.amber, size: 13),
                        const SizedBox(width: 2),
                        Text(
                          joinIndex != null ? '#$joinIndex' : '-',
                          style: GoogleFonts.outfit(
                            fontWeight: FontWeight.w800,
                            fontSize: 12.5,
                            color: isPioneer
                                ? Colors.amber.shade700
                                : (isDark ? Colors.white70 : Colors.black87),
                          ),
                        ),
                      ],
                    ),
                    Text(
                      isPioneer
                          ? l10n.pioneerBadge
                          : (joinIndex != null
                              ? l10n.adminUsersRankRegular
                              : l10n.adminUsersUnranked),
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                        color: isPioneer
                            ? Colors.amber.shade700
                            : (isDark ? Colors.white38 : Colors.black45),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              AuthorAvatar(
                name: name,
                imageUrl: profilePic,
                radius: 18,
                showName: false,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.outfit(
                                fontWeight: FontWeight.bold, fontSize: 13.5),
                          ),
                        ),
                        const SizedBox(width: 4),
                        UserBadgeWidget(userData: data, iconSize: 14),
                        if (data['isBanned'] == true) ...[
                          const SizedBox(width: 4),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 5, vertical: 2),
                            decoration: BoxDecoration(
                              color: Colors.red.withValues(alpha: 0.18),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              l10n.webAdminBannedUpper,
                              style: const TextStyle(
                                fontSize: 8.5,
                                fontWeight: FontWeight.w900,
                                color: Colors.red,
                              ),
                            ),
                          ),
                        ],
                        if (isProtected) ...[
                          const SizedBox(width: 4),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 5, vertical: 2),
                            decoration: BoxDecoration(
                              color: Colors.redAccent.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              l10n.adminUsersKpiAdminUpper,
                              style: const TextStyle(
                                fontSize: 8.5,
                                fontWeight: FontWeight.w900,
                                color: Colors.redAccent,
                              ),
                            ),
                          ),
                        ],
                        if (isPinned) ...[
                          const SizedBox(width: 4),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 5, vertical: 2),
                            decoration: BoxDecoration(
                              color:
                                  Colors.purpleAccent.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.push_pin_rounded,
                                    size: 9, color: Colors.purpleAccent),
                                const SizedBox(width: 2),
                                Text(
                                  l10n.adminUsersPinnedBadgeUpper,
                                  style: const TextStyle(
                                    fontSize: 8.5,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.purpleAccent,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 2),
                    Row(
                      children: [
                        if (username.isNotEmpty) ...[
                          Text(
                            username.startsWith('@') ? username : '@$username',
                            style: TextStyle(
                              fontSize: 11.5,
                              color: isDark ? Colors.white70 : Colors.black87,
                            ),
                          ),
                          Text(
                            ' • ',
                            style: TextStyle(
                              fontSize: 11.5,
                              color: isDark ? Colors.white38 : Colors.black38,
                            ),
                          ),
                        ],
                        Expanded(
                          child: Text(
                            email.isNotEmpty
                                ? email
                                : l10n.adminUsersNoEmailId(
                                    uid.length > 8
                                        ? '${uid.substring(0, 8)}...'
                                        : uid,
                                  ),
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 11,
                              color: isDark ? Colors.white38 : Colors.black45,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Divider(
            height: 1,
            color: isDark
                ? Colors.white.withValues(alpha: 0.06)
                : Colors.black.withValues(alpha: 0.06),
          ),
          const SizedBox(height: 6),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.calendar_today_rounded,
                    size: 12,
                    color: isDark ? Colors.white38 : Colors.black38,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    dateStr,
                    style: GoogleFonts.outfit(
                      fontSize: 11,
                      color: isDark ? Colors.white60 : Colors.black54,
                    ),
                  ),
                ],
              ),
              Wrap(
                spacing: 4,
                runSpacing: 4,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  OutlinedButton.icon(
                    onPressed: () => _showUserGovernanceSheet(uid, data),
                    icon: const Icon(Icons.shield_rounded, size: 12),
                    label: Text(l10n.adminManageUserBtn),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.redAccent,
                      side: const BorderSide(color: Colors.redAccent),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      visualDensity: VisualDensity.compact,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8)),
                      textStyle: const TextStyle(
                          fontSize: 11, fontWeight: FontWeight.bold),
                    ),
                  ),
                  if (_isSuperAdmin)
                    OutlinedButton.icon(
                      onPressed: () => _editUserRank(uid, data),
                      icon: const Icon(Icons.edit_rounded, size: 12),
                      label: Text(l10n.adminUsersEditRankBtn),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.orange,
                        side: const BorderSide(color: Colors.orange),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        visualDensity: VisualDensity.compact,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8)),
                        textStyle: const TextStyle(
                            fontSize: 11, fontWeight: FontWeight.bold),
                      ),
                    ),
                  IconButton(
                    icon: const Icon(Icons.open_in_new_rounded, size: 16),
                    visualDensity: VisualDensity.compact,
                    constraints:
                        const BoxConstraints(minWidth: 32, minHeight: 32),
                    padding: EdgeInsets.zero,
                    tooltip: l10n.profiliGoruntule,
                    onPressed: () => _navigateToUserProfile(uid),
                  ),
                  if (widget.onShowNotification != null)
                    IconButton(
                      icon: const Icon(Icons.send_rounded, size: 16),
                      visualDensity: VisualDensity.compact,
                      constraints:
                          const BoxConstraints(minWidth: 32, minHeight: 32),
                      padding: EdgeInsets.zero,
                      tooltip: l10n.adminUsersSendPrivateNotifTooltip,
                      onPressed: () => widget.onShowNotification!(uid, name),
                    ),
                  if (!isProtected && !isPinned && _isSuperAdmin)
                    IconButton(
                      icon: const Icon(Icons.delete_outline_rounded,
                          size: 16, color: Colors.redAccent),
                      visualDensity: VisualDensity.compact,
                      constraints:
                          const BoxConstraints(minWidth: 32, minHeight: 32),
                      padding: EdgeInsets.zero,
                      tooltip: l10n.adminUsersDeleteUserTitle,
                      onPressed: () => _deleteSingleUser(uid, data),
                    ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _showUserGovernanceSheet(
      String uid, Map<String, dynamic> data) async {
    final name = (data['name'] ?? data['username'] ?? uid).toString();
    final isBanned = data['isBanned'] == true;
    final isMinor = data['isMinor'] == true || data['hideFollowLists'] == true;
    final currentCoins = (data['codexCoins'] as num?)?.toInt() ?? 0;
    final isProtected = _isProtectedStaff(uid, data);
    final functions = FirebaseFunctions.instanceFor(region: 'us-central1');

    final reasonCtrl = TextEditingController(
      text: (data['bannedReason'] ?? '').toString(),
    );
    final coinCtrl = TextEditingController(text: '100');
    String selectedBadge = 'pioneer';
    bool busy = false;

    try {
      await showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        builder: (sheetCtx) {
          return StatefulBuilder(
            builder: (ctx, setSheetState) {
              Future<void> runAction(
                Future<void> Function() task,
                String okMsg,
              ) async {
                if (busy) return;
                setSheetState(() => busy = true);
                try {
                  await task();
                  if (!sheetCtx.mounted || !mounted) return;
                  Navigator.of(sheetCtx).pop();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                        content: Text(okMsg), backgroundColor: Colors.green),
                  );
                  await _refreshCurrentView();
                } catch (e) {
                  if (!mounted) return;
                  setSheetState(() => busy = false);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                        content: Text(e.toString()),
                        backgroundColor: Colors.red),
                  );
                }
              }

              return Padding(
                padding: EdgeInsets.only(
                  left: 16,
                  right: 16,
                  top: 16,
                  bottom: MediaQuery.of(ctx).viewInsets.bottom + 20,
                ),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.shield_rounded,
                              color: Colors.redAccent),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              '${l10n.adminUserGovernanceTitle} • $name',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: GoogleFonts.outfit(
                                  fontWeight: FontWeight.bold, fontSize: 16),
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.close_rounded),
                            onPressed: () => Navigator.of(sheetCtx).pop(),
                          ),
                        ],
                      ),
                      Text(
                        'UID: $uid • Coins: $currentCoins • ${isBanned ? l10n.webAdminBannedUpper : l10n.adminActiveUpper} • ${isMinor ? "13-17" : "18+"}',
                        style:
                            const TextStyle(fontSize: 11, color: Colors.grey),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: reasonCtrl,
                        decoration: InputDecoration(
                          labelText: l10n.reason,
                          border: const OutlineInputBorder(),
                          isDense: true,
                        ),
                      ),
                      const SizedBox(height: 8),
                      if (isProtected)
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.amber.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                                color: Colors.amber.withValues(alpha: 0.4)),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.verified_user_rounded,
                                  size: 16, color: Colors.amber),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  l10n.adminUsersCannotDeleteAdmin,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        )
                      else
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: [
                            ElevatedButton.icon(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.red,
                                foregroundColor: Colors.white,
                              ),
                              onPressed: busy
                                  ? null
                                  : () => runAction(
                                        () => functions
                                            .httpsCallable(
                                                'adminSetUserBanStatus')
                                            .call({
                                          'targetUid': uid,
                                          'isBanned': true,
                                          'suspendDays': 0,
                                          'reason': reasonCtrl.text.trim(),
                                        }),
                                        l10n.webAdminUserSuspendedMsg,
                                      ),
                              icon: const Icon(Icons.block_rounded, size: 15),
                              label: Text(l10n.ban),
                            ),
                            for (final days in [3, 7, 30])
                              OutlinedButton(
                                onPressed: busy
                                    ? null
                                    : () => runAction(
                                          () => functions
                                              .httpsCallable(
                                                  'adminSetUserBanStatus')
                                              .call({
                                            'targetUid': uid,
                                            'isBanned': true,
                                            'suspendDays': days,
                                            'reason': reasonCtrl.text.trim(),
                                          }),
                                          '${l10n.webAdminUserSuspendedMsg} (${days}d)',
                                        ),
                                child: Text('${days}d'),
                              ),
                            if (isBanned)
                              ElevatedButton.icon(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.green,
                                  foregroundColor: Colors.white,
                                ),
                                onPressed: busy
                                    ? null
                                    : () => runAction(
                                          () => functions
                                              .httpsCallable(
                                                  'adminSetUserBanStatus')
                                              .call({
                                            'targetUid': uid,
                                            'isBanned': false,
                                            'suspendDays': 0,
                                            'reason': '',
                                          }),
                                          l10n.webAdminUserUnbannedMsg,
                                        ),
                                icon: const Icon(Icons.check_circle_outline,
                                    size: 15),
                                label: Text(l10n.webAdminUnbanUserTitle),
                              ),
                          ],
                        ),
                      const Divider(height: 24),
                      Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: coinCtrl,
                              keyboardType:
                                  const TextInputType.numberWithOptions(
                                      signed: true),
                              decoration: InputDecoration(
                                labelText: l10n.webAdminAddRemoveCoinsTitle,
                                border: const OutlineInputBorder(),
                                isDense: true,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          ElevatedButton(
                            onPressed: busy
                                ? null
                                : () {
                                    final delta =
                                        int.tryParse(coinCtrl.text.trim()) ?? 0;
                                    if (delta == 0) return;
                                    runAction(
                                      () => functions
                                          .httpsCallable(
                                              'adminManageUserGovernance')
                                          .call({
                                        'targetUid': uid,
                                        'action': 'adjust_coins',
                                        'delta': delta,
                                        'reason': reasonCtrl.text.trim(),
                                      }),
                                      '${l10n.webAdminCoinActionLabel}: ${delta > 0 ? '+$delta' : '$delta'}',
                                    );
                                  },
                            child: Text(l10n.save),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: [
                          OutlinedButton.icon(
                            onPressed: busy
                                ? null
                                : () => runAction(
                                      () => functions
                                          .httpsCallable(
                                              'adminManageUserGovernance')
                                          .call({
                                        'targetUid': uid,
                                        'action': 'set_premium',
                                        'isPremium': true,
                                        'days': 30,
                                      }),
                                      l10n.success,
                                    ),
                            icon: const Icon(Icons.workspace_premium_rounded,
                                size: 15),
                            label: const Text('Premium +30d'),
                          ),
                          OutlinedButton(
                            onPressed: busy
                                ? null
                                : () => runAction(
                                      () => functions
                                          .httpsCallable(
                                              'adminManageUserGovernance')
                                          .call({
                                        'targetUid': uid,
                                        'action': 'set_premium',
                                        'isPremium': false,
                                      }),
                                      l10n.success,
                                    ),
                            child: Text('${l10n.remove} Premium'),
                          ),
                          OutlinedButton.icon(
                            onPressed: busy
                                ? null
                                : () => runAction(
                                      () => functions
                                          .httpsCallable(
                                              'adminManageUserGovernance')
                                          .call({
                                        'targetUid': uid,
                                        'action': 'set_age_safety',
                                        'isMinor': !isMinor,
                                      }),
                                      l10n.success,
                                    ),
                            icon:
                                const Icon(Icons.child_care_rounded, size: 15),
                            label: Text(isMinor ? '18+' : '13-17'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: DropdownButtonFormField<String>(
                              initialValue: selectedBadge,
                              isDense: true,
                              decoration: InputDecoration(
                                labelText: l10n.webAdminBadgeRequestsUpper,
                                border: const OutlineInputBorder(),
                              ),
                              items: const [
                                DropdownMenuItem(
                                    value: 'pioneer', child: Text('pioneer')),
                                DropdownMenuItem(
                                    value: 'verified_author',
                                    child: Text('verified_author')),
                                DropdownMenuItem(
                                    value: 'top_writer',
                                    child: Text('top_writer')),
                                DropdownMenuItem(
                                    value: 'editor_choice',
                                    child: Text('editor_choice')),
                                DropdownMenuItem(
                                    value: 'vip', child: Text('vip')),
                              ],
                              onChanged: (v) {
                                if (v != null) {
                                  setSheetState(() => selectedBadge = v);
                                }
                              },
                            ),
                          ),
                          const SizedBox(width: 6),
                          OutlinedButton(
                            onPressed: busy
                                ? null
                                : () => runAction(
                                      () => functions
                                          .httpsCallable(
                                              'adminManageUserGovernance')
                                          .call({
                                        'targetUid': uid,
                                        'action': 'toggle_badge',
                                        'badgeId': selectedBadge,
                                        'grant': true,
                                      }),
                                      '${l10n.success} (+$selectedBadge)',
                                    ),
                            child: const Text('+'),
                          ),
                          const SizedBox(width: 4),
                          OutlinedButton(
                            onPressed: busy
                                ? null
                                : () => runAction(
                                      () => functions
                                          .httpsCallable(
                                              'adminManageUserGovernance')
                                          .call({
                                        'targetUid': uid,
                                        'action': 'toggle_badge',
                                        'badgeId': selectedBadge,
                                        'grant': false,
                                      }),
                                      '${l10n.success} (-$selectedBadge)',
                                    ),
                            child: const Text('-'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      );
    } finally {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        reasonCtrl.dispose();
        coinCtrl.dispose();
      });
    }
  }
}
