import 'package:codex_app/gen_l10n/app_localizations.dart';

const List<String> kAdminRoles = [
  'super_admin',
  'support_agent',
  'moderation_admin',
  'finance_admin',
  'editorial_admin',
  'community_admin',
];

const Map<String, List<String>> _kRoleImplicitSupportCats = {
  'finance_admin': ['billing_payout'],
  'moderation_admin': ['moderation_copyright'],
  'community_admin': ['community_clubs'],
};

const List<String> _kAllSupportCats = [
  'account',
  'billing_payout',
  'moderation_copyright',
  'technical_audio',
  'community_clubs',
  'general',
];

class StaffAccess {
  final bool isSuperAdmin;
  final List<String> adminRoles;
  final List<String> supportCategories;
  final List<String> effectiveSupportCategories;

  const StaffAccess({
    required this.isSuperAdmin,
    required this.adminRoles,
    required this.supportCategories,
    required this.effectiveSupportCategories,
  });

  bool get isStaff => isSuperAdmin || adminRoles.isNotEmpty;

  bool hasRole(String role) => isSuperAdmin || adminRoles.contains(role);

  bool hasAnyRole(List<String> roles) =>
      isSuperAdmin || roles.any((r) => adminRoles.contains(r));

  bool get canAccessLiveSupport =>
      isSuperAdmin || effectiveSupportCategories.isNotEmpty;

  static StaffAccess fromUserData(
    Map<String, dynamic>? data, {
    Map<String, dynamic>? claims,
  }) {
    final mergedRoles = <String>{};
    final mergedCats = <String>{};

    void addList(dynamic raw, Set<String> target, List<String> allowed) {
      if (raw is List) {
        for (final item in raw) {
          final s = item.toString().trim();
          if (allowed.contains(s)) target.add(s);
        }
      }
    }

    addList(data?['adminRoles'], mergedRoles, kAdminRoles);
    addList(claims?['adminRoles'], mergedRoles, kAdminRoles);
    addList(data?['supportCategories'], mergedCats, _kAllSupportCats);
    addList(claims?['supportCategories'], mergedCats, _kAllSupportCats);

    final legacyAdmin = data?['role'] == 'admin' ||
        data?['isAdmin'] == true ||
        claims?['admin'] == true ||
        claims?['role'] == 'admin';

    final isSuper = claims?['isSuperAdmin'] == true ||
        mergedRoles.contains('super_admin') ||
        (legacyAdmin && mergedRoles.isEmpty);

    if (isSuper) mergedRoles.add('super_admin');

    final effectiveCats = <String>{
      if (isSuper) ..._kAllSupportCats else ...mergedCats,
    };
    if (!isSuper) {
      for (final r in mergedRoles) {
        for (final cat in _kRoleImplicitSupportCats[r] ?? const <String>[]) {
          effectiveCats.add(cat);
        }
      }
    }

    return StaffAccess(
      isSuperAdmin: isSuper,
      adminRoles: mergedRoles.toList(),
      supportCategories: mergedCats.toList(),
      effectiveSupportCategories: effectiveCats.toList(),
    );
  }
}

String adminRoleDisplayLabel(String role, AppLocalizations l10n) {
  switch (role) {
    case 'super_admin':
      return l10n.adminV2RoleSuperAdmin;
    case 'support_agent':
      return l10n.adminV2RoleSupport;
    case 'moderation_admin':
      return l10n.adminV2RoleModeration;
    case 'finance_admin':
      return l10n.adminV2RoleFinance;
    case 'editorial_admin':
      return l10n.adminV2RoleEditorial;
    case 'community_admin':
      return l10n.adminV2RoleCommunity;
    default:
      return role;
  }
}
