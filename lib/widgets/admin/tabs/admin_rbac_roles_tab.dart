import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';

import '../../../providers/admin_auth_provider.dart';
import '../../../services/support_service.dart';
import '../../../theme/mobile_folio_theme.dart';
import '../../mobile/folio_bento.dart';

class AdminRbacRolesTab extends StatefulWidget {
  const AdminRbacRolesTab({super.key});

  @override
  State<AdminRbacRolesTab> createState() => _AdminRbacRolesTabState();
}

class _AdminRbacRolesTabState extends State<AdminRbacRolesTab> {
  final _searchCtrl = TextEditingController();
  bool _loadingStaff = true;
  bool _searching = false;
  bool _saving = false;
  List<Map<String, dynamic>> _staff = [];
  List<Map<String, dynamic>> _searchResults = [];

  String _editingUid = '';
  String _editingName = '';
  final Set<String> _selectedRoles = {};
  final Set<String> _selectedCats = {};

  @override
  void initState() {
    super.initState();
    _loadStaff();
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  Future<void> _loadStaff() async {
    if (mounted) setState(() => _loadingStaff = true);
    try {
      final snap = await FirebaseFirestore.instance
          .collection('staff_directory')
          .limit(50)
          .get();
      if (mounted) {
        setState(() {
          _staff = snap.docs.map((d) => {'uid': d.id, ...d.data()}).toList();
          _loadingStaff = false;
        });
      }
    } catch (_) {
      if (mounted) setState(() => _loadingStaff = false);
    }
  }

  Future<void> _searchUsers() async {
    final q = _searchCtrl.text.trim();
    if (q.isEmpty || _searching) return;
    setState(() => _searching = true);
    try {
      final res = await FirebaseFunctions.instanceFor(region: 'us-central1')
          .httpsCallable('adminSearchDirectory')
          .call({'target': 'users', 'query': q, 'limit': 15});
      final items = (res.data['items'] as List? ?? [])
          .map((e) => Map<String, dynamic>.from(e as Map))
          .toList();
      if (mounted) {
        setState(() {
          _searchResults = items;
          _searching = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() => _searching = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.toString())),
        );
      }
    }
  }

  void _pickForEdit(Map<String, dynamic> u) {
    final uid = (u['uid'] ?? u['id'] ?? '').toString();
    final name = (u['name'] ?? 'Codex User').toString();
    setState(() {
      _editingUid = uid;
      _editingName = name;
      _selectedRoles
        ..clear()
        ..addAll(((u['adminRoles'] as List?) ?? []).map((e) => e.toString()));
      _selectedCats
        ..clear()
        ..addAll(
            ((u['supportCategories'] as List?) ?? []).map((e) => e.toString()));
    });
  }

  Future<void> _saveRoles() async {
    if (_editingUid.isEmpty || _saving) return;
    final l10n = AppLocalizations.of(context)!;
    setState(() => _saving = true);
    try {
      await FirebaseFunctions.instanceFor(region: 'us-central1')
          .httpsCallable('adminAssignStaffRoles')
          .call({
        'targetUid': _editingUid,
        'adminRoles': _selectedRoles.toList(),
        'supportCategories': _selectedCats.toList(),
      });
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.adminV2RolesSavedMsg),
          backgroundColor: Colors.green,
        ),
      );
      setState(() => _editingUid = '');
      await _loadStaff();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString()),
          backgroundColor: context.folio.statusDanger,
        ),
      );
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;

    return RefreshIndicator(
      color: t.signalCoral,
      onRefresh: _loadStaff,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 48),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: t.surfaceCard,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: t.borderSubtle),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.adminV2AssignRolesTitle,
                  style: FolioTypography.display(
                    fontSize: 16.5,
                    fontWeight: FontWeight.w800,
                    color: t.inkPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  l10n.adminV2AssignRolesSubtitle,
                  style: FolioTypography.body(fontSize: 12, color: t.inkMuted),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _searchCtrl,
                        onSubmitted: (_) => _searchUsers(),
                        decoration: InputDecoration(
                          hintText: 'UID, @username, name...',
                          filled: true,
                          fillColor: t.surfaceElevated,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 10,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: t.borderSubtle),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      onPressed: _searching ? null : _searchUsers,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: t.signalCoral,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 12,
                        ),
                      ),
                      child: _searching
                          ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : Text(l10n.search),
                    ),
                  ],
                ),
                if (_searchResults.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  for (final u in _searchResults)
                    ListTile(
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      title: Text((u['name'] ?? '').toString()),
                      subtitle: Text((u['username'] ?? u['id'] ?? '').toString()),
                      trailing: TextButton(
                        onPressed: () => _pickForEdit(u),
                        child: Text(l10n.edit),
                      ),
                    ),
                ],
              ],
            ),
          ),

          if (_editingUid.isNotEmpty) ...[
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: t.contrastBlock,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: t.signalCoral.withValues(alpha: 0.45)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '$_editingName ($_editingUid)',
                    style: FolioTypography.display(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: t.contrastInk,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: kAdminRoles.map((r) {
                      final active = _selectedRoles.contains(r);
                      return FilterChip(
                        selected: active,
                        selectedColor: t.signalCoral,
                        label: Text(
                          adminRoleDisplayLabel(r, l10n),
                          style: TextStyle(
                            color: active ? Colors.white : t.inkPrimary,
                            fontSize: 12,
                          ),
                        ),
                        onSelected: (v) {
                          setState(() {
                            if (v) {
                              _selectedRoles.add(r);
                            } else {
                              _selectedRoles.remove(r);
                            }
                          });
                        },
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    l10n.liveSupportSelectCategory,
                    style: FolioTypography.mono(
                      fontSize: 10.5,
                      color: t.signalCoral,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: kSupportCategories.map((c) {
                      final active = _selectedCats.contains(c);
                      return FilterChip(
                        selected: active,
                        selectedColor: const Color(0xFF0E4D64),
                        label: Text(
                          supportCategoryLabel(c, l10n),
                          style: TextStyle(
                            color: active ? Colors.white : t.inkPrimary,
                            fontSize: 11.5,
                          ),
                        ),
                        onSelected: (v) {
                          setState(() {
                            if (v) {
                              _selectedCats.add(c);
                            } else {
                              _selectedCats.remove(c);
                            }
                          });
                        },
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _saving ? null : _saveRoles,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: t.signalCoral,
                        foregroundColor: Colors.white,
                      ),
                      child: Text(l10n.adminV2SaveRolesBtn),
                    ),
                  ),
                ],
              ),
            ),
          ],

          const SizedBox(height: 16),
          FolioSectionHeader(
            title: 'ACTIVE STAFF (${_staff.length})',
            padding: EdgeInsets.zero,
          ),
          const SizedBox(height: 8),
          if (_loadingStaff)
            const Center(child: CircularProgressIndicator())
          else
            for (final st in _staff)
              Card(
                color: t.surfaceCard,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                  side: BorderSide(color: t.borderSubtle),
                ),
                child: ListTile(
                  title: Text(
                    (st['name'] ?? 'Staff').toString(),
                    style: FolioTypography.display(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: t.inkPrimary,
                    ),
                  ),
                  subtitle: Text(
                    ((st['adminRoles'] as List?) ?? [])
                        .map((r) => adminRoleDisplayLabel(r.toString(), l10n))
                        .join(' · '),
                    style: FolioTypography.mono(
                      fontSize: 10.5,
                      color: t.signalCoral,
                    ),
                  ),
                  trailing: TextButton(
                    onPressed: () => _pickForEdit(st),
                    child: Text(l10n.edit),
                  ),
                ),
              ),
        ],
      ),
    );
  }
}
