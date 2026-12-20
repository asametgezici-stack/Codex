import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';

class FoundingAuthorQuota {
  final int maxSlots;
  final int approvedCount;
  final int remainingSlots;
  final bool isOpen;

  const FoundingAuthorQuota({
    this.maxSlots = 100,
    this.approvedCount = 0,
    this.remainingSlots = 100,
    this.isOpen = true,
  });

  factory FoundingAuthorQuota.fromMap(Map<String, dynamic>? raw) {
    final m = raw ?? const <String, dynamic>{};
    final maxSlots = ((m['maxSlots'] as num?)?.toInt() ?? 100).clamp(1, 10000);
    final approvedCount =
        ((m['approvedCount'] as num?)?.toInt() ?? 0).clamp(0, maxSlots);
    final remaining = m['remainingSlots'] is num
        ? ((m['remainingSlots'] as num).toInt()).clamp(0, maxSlots)
        : (maxSlots - approvedCount).clamp(0, maxSlots);
    final isOpen = m['isOpen'] != false && remaining > 0;
    return FoundingAuthorQuota(
      maxSlots: maxSlots,
      approvedCount: approvedCount,
      remainingSlots: remaining,
      isOpen: isOpen,
    );
  }
}

class FoundingAuthorApplication {
  final String uid;
  final String userId;
  final String userName;
  final String userUsername;
  final String userEmail;
  final String userPic;
  final String previousBooks;
  final List<String> socialLinks;
  final List<String> publishedPlatforms;
  final String printBookSalesUrl;
  final String authorNote;
  final String appliedFrom;
  final String status;
  final int? foundingNumber;
  final String rejectionReason;
  final String? reviewedBy;
  final int? createdAtMs;
  final int? reviewedAtMs;

  const FoundingAuthorApplication({
    this.uid = '',
    this.userId = '',
    this.userName = '',
    this.userUsername = '',
    this.userEmail = '',
    this.userPic = '',
    this.previousBooks = '',
    this.socialLinks = const [],
    this.publishedPlatforms = const [],
    this.printBookSalesUrl = '',
    this.authorNote = '',
    this.appliedFrom = 'drawer',
    this.status = 'pending',
    this.foundingNumber,
    this.rejectionReason = '',
    this.reviewedBy,
    this.createdAtMs,
    this.reviewedAtMs,
  });

  factory FoundingAuthorApplication.fromMap(Map<String, dynamic> raw) {
    List<String> parseList(dynamic v) {
      if (v is List) {
        return v
            .map((e) => e?.toString().trim() ?? '')
            .where((s) => s.isNotEmpty)
            .toList();
      }
      return const [];
    }

    int? parseOptInt(dynamic v) {
      if (v is int) return v;
      if (v is num) return v.toInt();
      if (v is String) return int.tryParse(v);
      return null;
    }

    final uid = (raw['uid'] ?? raw['userId'] ?? '').toString().trim();
    return FoundingAuthorApplication(
      uid: uid,
      userId: (raw['userId'] ?? uid).toString().trim(),
      userName: (raw['userName'] ?? '').toString().trim(),
      userUsername: (raw['userUsername'] ?? '').toString().trim(),
      userEmail: (raw['userEmail'] ?? '').toString().trim(),
      userPic: (raw['userPic'] ?? '').toString().trim(),
      previousBooks: (raw['previousBooks'] ?? '').toString().trim(),
      socialLinks: parseList(raw['socialLinks']),
      publishedPlatforms: parseList(raw['publishedPlatforms']),
      printBookSalesUrl: (raw['printBookSalesUrl'] ?? '').toString().trim(),
      authorNote: (raw['authorNote'] ?? '').toString().trim(),
      appliedFrom: (raw['appliedFrom'] ?? 'drawer').toString().trim(),
      status: (raw['status'] ?? 'pending').toString().trim(),
      foundingNumber: parseOptInt(raw['foundingNumber']),
      rejectionReason: (raw['rejectionReason'] ?? '').toString().trim(),
      reviewedBy: raw['reviewedBy']?.toString(),
      createdAtMs: parseOptInt(raw['createdAtMs']),
      reviewedAtMs: parseOptInt(raw['reviewedAtMs']),
    );
  }
}

class FoundingAuthorStatus {
  final int maxSlots;
  final int approvedCount;
  final int remainingSlots;
  final bool isOpen;
  final bool isFoundingAuthor;
  final int? foundingAuthorNumber;
  final String foundingAuthorStatus;
  final FoundingAuthorApplication? application;

  const FoundingAuthorStatus({
    this.maxSlots = 100,
    this.approvedCount = 0,
    this.remainingSlots = 100,
    this.isOpen = true,
    this.isFoundingAuthor = false,
    this.foundingAuthorNumber,
    this.foundingAuthorStatus = 'none',
    this.application,
  });

  factory FoundingAuthorStatus.fromMap(Map<String, dynamic> raw) {
    final quota = FoundingAuthorQuota.fromMap(raw);
    final rawApp = raw['application'];
    final appMap = rawApp is Map
        ? Map<String, dynamic>.from(rawApp)
        : null;
    final rawNum = raw['foundingAuthorNumber'];
    int? numVal;
    if (rawNum is int) {
      numVal = rawNum;
    } else if (rawNum is num) {
      numVal = rawNum.toInt();
    } else if (rawNum is String) {
      numVal = int.tryParse(rawNum);
    }
    return FoundingAuthorStatus(
      maxSlots: quota.maxSlots,
      approvedCount: quota.approvedCount,
      remainingSlots: quota.remainingSlots,
      isOpen: quota.isOpen,
      isFoundingAuthor: raw['isFoundingAuthor'] == true,
      foundingAuthorNumber: numVal,
      foundingAuthorStatus:
          (raw['foundingAuthorStatus'] ?? appMap?['status'] ?? 'none')
              .toString()
              .trim(),
      application:
          appMap != null ? FoundingAuthorApplication.fromMap(appMap) : null,
    );
  }
}

class FoundingAuthorSubmitResult {
  final bool success;
  final String? status;
  final bool alreadyApproved;
  final int? foundingNumber;
  final String? error;
  final int? remainingSlots;

  const FoundingAuthorSubmitResult({
    required this.success,
    this.status,
    this.alreadyApproved = false,
    this.foundingNumber,
    this.error,
    this.remainingSlots,
  });

  factory FoundingAuthorSubmitResult.fromMap(Map<String, dynamic> raw) {
    return FoundingAuthorSubmitResult(
      success: raw['success'] == true,
      status: raw['status']?.toString(),
      alreadyApproved: raw['alreadyApproved'] == true,
      foundingNumber: (raw['foundingNumber'] as num?)?.toInt(),
      error: raw['error']?.toString(),
      remainingSlots: (raw['remainingSlots'] as num?)?.toInt(),
    );
  }
}

class FoundingAuthorAdminListResult {
  final FoundingAuthorQuota quota;
  final List<FoundingAuthorApplication> items;

  const FoundingAuthorAdminListResult({
    required this.quota,
    required this.items,
  });
}

class FoundingAuthorReviewResult {
  final bool success;
  final String action;
  final int? foundingNumber;
  final int approvedCount;
  final int remainingSlots;

  const FoundingAuthorReviewResult({
    required this.success,
    required this.action,
    this.foundingNumber,
    required this.approvedCount,
    required this.remainingSlots,
  });

  factory FoundingAuthorReviewResult.fromMap(Map<String, dynamic> raw) {
    return FoundingAuthorReviewResult(
      success: raw['success'] == true,
      action: (raw['action'] ?? '').toString(),
      foundingNumber: (raw['foundingNumber'] as num?)?.toInt(),
      approvedCount: (raw['approvedCount'] as num?)?.toInt() ?? 0,
      remainingSlots: (raw['remainingSlots'] as num?)?.toInt() ?? 0,
    );
  }
}

/// Client service for the Codex Founding Author Program (First 100 Verified Authors).
class FoundingAuthorService {
  FoundingAuthorService._();
  static final FoundingAuthorService instance = FoundingAuthorService._();

  static const List<String> publishingPlatformChoices = [
    'Wattpad',
    'Amazon KDP',
    'Inkitt',
    'Royal Road',
    'Kitapyurdu / Yayınevi',
    'Webnovel',
    'Substack',
  ];

  static FirebaseFunctions get _functions =>
      FirebaseFunctions.instanceFor(region: 'us-central1');

  /// Parses multiline or comma-separated social accounts / links into a clean deduplicated list.
  static List<String> parseSocialLinks(String raw) {
    final parts = raw
        .split(RegExp(r'[\r\n,]+'))
        .map((e) => e.trim())
        .where((e) => e.length >= 2);
    final seen = <String>{};
    final out = <String>[];
    for (final p in parts) {
      final key = p.toLowerCase();
      if (seen.add(key)) {
        out.add(p);
        if (out.length >= 8) break;
      }
    }
    return out;
  }

  /// Validates that an optional sales URL uses http:// or https:// with a valid host.
  static bool isValidHttpUrl(String raw) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) return true;
    final uri = Uri.tryParse(trimmed);
    if (uri == null) return false;
    final scheme = uri.scheme.toLowerCase();
    return (scheme == 'http' || scheme == 'https') && uri.host.isNotEmpty;
  }

  /// Lightweight non-blocking quota read directly from `app_config/founding_authors`
  /// with automatic fallback to `getFoundingAuthorStatus`.
  Future<FoundingAuthorQuota> fetchQuotaFast() async {
    try {
      final snap = await FirebaseFirestore.instance
          .collection('app_config')
          .doc('founding_authors')
          .get()
          .timeout(const Duration(seconds: 4));
      if (snap.exists && snap.data() != null) {
        return FoundingAuthorQuota.fromMap(snap.data());
      }
    } catch (_) {}
    try {
      final status = await getStatus().timeout(const Duration(seconds: 5));
      return FoundingAuthorQuota(
        maxSlots: status.maxSlots,
        approvedCount: status.approvedCount,
        remainingSlots: status.remainingSlots,
        isOpen: status.isOpen,
      );
    } catch (_) {
      return const FoundingAuthorQuota();
    }
  }

  Future<FoundingAuthorStatus> getStatus() async {
    final res = await _functions
        .httpsCallable('getFoundingAuthorStatus')
        .call<dynamic>();
    final map = res.data is Map
        ? Map<String, dynamic>.from(res.data as Map)
        : <String, dynamic>{};
    return FoundingAuthorStatus.fromMap(map);
  }

  Future<FoundingAuthorSubmitResult> submitApplication({
    required String previousBooks,
    required List<String> socialLinks,
    required List<String> publishedPlatforms,
    String? printBookSalesUrl,
    String? authorNote,
    required String appliedFrom,
  }) async {
    final res = await _functions
        .httpsCallable('submitFoundingAuthorApplication')
        .call<dynamic>({
      'previousBooks': previousBooks.trim(),
      'socialLinks': socialLinks,
      'publishedPlatforms': publishedPlatforms,
      'printBookSalesUrl': (printBookSalesUrl ?? '').trim(),
      'authorNote': (authorNote ?? '').trim(),
      'appliedFrom': appliedFrom,
    });
    final map = res.data is Map
        ? Map<String, dynamic>.from(res.data as Map)
        : <String, dynamic>{};
    return FoundingAuthorSubmitResult.fromMap(map);
  }

  Future<FoundingAuthorAdminListResult> adminListApplications({
    String status = 'pending',
    int limit = 60,
  }) async {
    final res = await _functions
        .httpsCallable('adminListFoundingAuthorApplications')
        .call<dynamic>({
      'status': status,
      'limit': limit,
    });
    final map = res.data is Map
        ? Map<String, dynamic>.from(res.data as Map)
        : <String, dynamic>{};
    final quotaMap = map['quota'] is Map
        ? Map<String, dynamic>.from(map['quota'] as Map)
        : null;
    final rawItems = map['items'] is List ? (map['items'] as List) : const [];
    final items = rawItems
        .whereType<Map>()
        .map((e) => FoundingAuthorApplication.fromMap(
              Map<String, dynamic>.from(e),
            ))
        .toList();
    return FoundingAuthorAdminListResult(
      quota: FoundingAuthorQuota.fromMap(quotaMap),
      items: items,
    );
  }

  Future<FoundingAuthorReviewResult> adminReviewApplication({
    required String targetUid,
    required String action,
    String? rejectionReason,
  }) async {
    final res = await _functions
        .httpsCallable('adminReviewFoundingAuthorApplication')
        .call<dynamic>({
      'targetUid': targetUid.trim(),
      'action': action.trim().toLowerCase(),
      if (rejectionReason != null && rejectionReason.trim().isNotEmpty)
        'rejectionReason': rejectionReason.trim(),
    });
    final map = res.data is Map
        ? Map<String, dynamic>.from(res.data as Map)
        : <String, dynamic>{};
    return FoundingAuthorReviewResult.fromMap(map);
  }
}
