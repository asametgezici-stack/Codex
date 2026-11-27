import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../services/discussion_service.dart';

class BlockedUsersScreen extends StatefulWidget {
  const BlockedUsersScreen({super.key});

  @override
  State<BlockedUsersScreen> createState() => _BlockedUsersScreenState();
}

class _BlockedUsersScreenState extends State<BlockedUsersScreen> {
  final DiscussionService _service = DiscussionService();
  List<Map<String, dynamic>>? _blockedUsers;
  bool _isLoading = true;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _loadBlockedUsers();
  }

  Future<void> _loadBlockedUsers() async {
    try {
      final users = await _service.getBlockedUsers();
      if (mounted) {
        setState(() {
          _blockedUsers = users;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _errorMessage = e.toString();
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0D0C13) : const Color(0xFFF8F8FA),
      appBar: AppBar(
        title: Text(
          l10n.blockUser,
          style: GoogleFonts.outfit(
            fontWeight: FontWeight.w800,
            fontSize: 20,
            letterSpacing: -0.3,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: _buildBody(l10n, isDark),
    );
  }

  Widget _buildBody(AppLocalizations l10n, bool isDark) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator(color: Colors.orange));
    }

    if (_errorMessage != null) {
      return Center(
        child: Text(
          l10n.error(_errorMessage!),
          style: GoogleFonts.outfit(color: Colors.redAccent, fontSize: 14),
        ),
      );
    }

    if (_blockedUsers == null || _blockedUsers!.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.orange.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.block_rounded, size: 48, color: Colors.orange),
            ),
            const SizedBox(height: 16),
            Text(
              l10n.noBlockedUsers,
              style: GoogleFonts.outfit(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: isDark ? Colors.white70 : Colors.black54,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      itemCount: _blockedUsers!.length,
      itemBuilder: (context, index) {
        final user = _blockedUsers![index];
        final String? profilePic = user['profilePic'];

        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(
            color: isDark
                ? const Color(0xFF161522).withValues(alpha: 0.85)
                : Colors.white.withValues(alpha: 0.95),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: isDark
                  ? Colors.white.withValues(alpha: 0.07)
                  : Colors.black.withValues(alpha: 0.05),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.03),
                blurRadius: 10,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            leading: CircleAvatar(
              backgroundColor: isDark ? Colors.white12 : Colors.grey.shade200,
              backgroundImage: (profilePic != null && profilePic.isNotEmpty)
                  ? NetworkImage(profilePic)
                  : null,
              onBackgroundImageError: (_, __) {},
              child: (profilePic == null || profilePic.isEmpty)
                  ? const Icon(Icons.person_rounded, color: Colors.grey)
                  : null,
            ),
            title: Text(
              user['name'] ?? "",
              style: GoogleFonts.outfit(fontWeight: FontWeight.w700, fontSize: 15),
            ),
            subtitle: Text(
              user['username'] != null ? "@${user['username']}" : "",
              style: GoogleFonts.outfit(fontSize: 13, color: Colors.grey),
            ),
            trailing: ElevatedButton(
              onPressed: () async {
                final scaffoldMessenger = ScaffoldMessenger.of(context);
                final successMessage = l10n.unblockSuccess;
                final bottomPadding = MediaQuery.of(context).padding.bottom;

                final deletedUser = user;
                setState(() {
                  _blockedUsers!.removeAt(index);
                });

                try {
                  await _service.unblockUser(user['uid']);
                  if (mounted) {
                    scaffoldMessenger.showSnackBar(
                      SnackBar(
                        content: Text(successMessage, style: GoogleFonts.outfit()),
                        backgroundColor: Colors.green,
                        behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        margin: EdgeInsets.only(
                          bottom: 90 + bottomPadding,
                          left: 16,
                          right: 16,
                        ),
                      ),
                    );
                  }
                } catch (e) {
                  if (mounted) {
                    setState(() {
                      _blockedUsers!.insert(index, deletedUser);
                    });
                    scaffoldMessenger.showSnackBar(
                      SnackBar(content: Text('Error: ${e.toString()}')),
                    );
                  }
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent.withValues(alpha: 0.12),
                foregroundColor: Colors.redAccent,
                elevation: 0,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              ),
              child: Text(
                l10n.unblockUser,
                style: GoogleFonts.outfit(fontWeight: FontWeight.w700, fontSize: 12),
              ),
            ),
          ),
        );
      },
    );
  }
}
