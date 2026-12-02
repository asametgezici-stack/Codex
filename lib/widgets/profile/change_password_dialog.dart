import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../theme/mobile_folio_theme.dart';
import '../mobile/folio_bento.dart';
import '../mobile/folio_buttons.dart';

class ChangePasswordDialog extends StatefulWidget {
  const ChangePasswordDialog({super.key});

  @override
  State<ChangePasswordDialog> createState() => _ChangePasswordDialogState();
}

class _ChangePasswordDialogState extends State<ChangePasswordDialog> {
  final _formKey = GlobalKey<FormState>();
  final _currentPasswordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _isLoading = false;
  String? _errorMessage;

  @override
  void dispose() {
    _currentPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _changePassword() async {
    if (!_formKey.currentState!.validate()) return;
    
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    final user = FirebaseAuth.instance.currentUser;

    if (user == null || user.email == null) {
      if (mounted) Navigator.pop(context);
      return;
    }

    try {
      // 1. Re-authenticate user
      final cred = EmailAuthProvider.credential(
        email: user.email!,
        password: _currentPasswordController.text,
      );
      
      await user.reauthenticateWithCredential(cred);

      // 2. Update password
      await user.updatePassword(_newPasswordController.text);

      if (mounted) {
          final l10n = AppLocalizations.of(context)!;
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.profileUpdated),
            backgroundColor: Colors.green,
          ),
        );
      }
    } on FirebaseAuthException catch (e) {
      if (mounted) {
          final l10n = AppLocalizations.of(context)!;
        setState(() {
          if (e.code == 'wrong-password') {
            _errorMessage = l10n.wrongPassword; // Ensure this key exists or use fallback
          } else {
            _errorMessage = e.message ?? l10n.error("Hata oluştu");
          }
        });
      }
    } catch (e) {
      if (mounted) {
          final l10n = AppLocalizations.of(context)!;
        setState(() {
          _errorMessage = l10n.error(e.toString());
        });
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    if (!kIsWeb) {
      final t = context.folio;
      return AlertDialog(
        backgroundColor: t.surfaceCard,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
          side: BorderSide(color: t.borderSubtle),
        ),
        title: Align(
          alignment: Alignment.centerLeft,
          child: FolioMonoBadge(
            label: folioUpper(context, l10n.changePassword),
            backgroundColor: t.signalCoral.withValues(alpha: 0.14),
            textColor: t.signalCoral,
            fontSize: 12,
            padding: const EdgeInsets.symmetric(
              horizontal: 11,
              vertical: 5,
            ),
          ),
        ),
        content: SizedBox(
          width: 400,
          child: Form(
            key: _formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (_errorMessage != null)
                    Container(
                      padding: const EdgeInsets.all(10),
                      margin: const EdgeInsets.only(bottom: 14),
                      decoration: BoxDecoration(
                        color: t.statusDanger.withValues(alpha: 0.10),
                        borderRadius:
                            BorderRadius.circular(FolioMetrics.midRadius),
                        border: Border.all(
                          color: t.statusDanger.withValues(alpha: 0.35),
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.error_outline_rounded,
                              color: t.statusDanger, size: 18),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              _errorMessage!,
                              style: FolioTypography.body(
                                color: t.statusDanger,
                                fontSize: 12.5,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  _buildFolioField(
                    t: t,
                    controller: _currentPasswordController,
                    label: l10n.currentPassword,
                    icon: Icons.lock_outline_rounded,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        final l10n = AppLocalizations.of(context)!;
                        return l10n.fillAllFields;
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  _buildFolioField(
                    t: t,
                    controller: _newPasswordController,
                    label: l10n.newPassword,
                    icon: Icons.vpn_key_rounded,
                    validator: (value) {
                      if (value == null || value.length < 6) {
                        final l10n = AppLocalizations.of(context)!;
                        return l10n.passwordLengthError;
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  _buildFolioField(
                    t: t,
                    controller: _confirmPasswordController,
                    label: l10n.confirmPassword,
                    icon: Icons.vpn_key_rounded,
                    validator: (value) {
                      if (value != _newPasswordController.text) {
                        final l10n = AppLocalizations.of(context)!;
                        return l10n.passwordsDoNotMatch;
                      }
                      return null;
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
        actions: [
          FolioTactileButton(
            label: l10n.cancel,
            variant: FolioButtonVariant.outlineHairline,
            height: 40,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            onPressed: _isLoading ? null : () => Navigator.pop(context),
          ),
          FolioTactileButton(
            label: l10n.save,
            variant: FolioButtonVariant.primaryCoral,
            phase: _isLoading
                ? FolioButtonPhase.loading
                : FolioButtonPhase.idle,
            height: 40,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            onPressed: _isLoading ? null : _changePassword,
          ),
        ],
      );
    }

    return AlertDialog(
      title: Text(l10n.changePassword), // Ensure key exists
      content: SizedBox(
        width: 400,
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (_errorMessage != null)
                Container(
                  padding: const EdgeInsets.all(8),
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: Colors.red.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.red.withValues(alpha: 0.3)),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.error_outline, color: Colors.red, size: 20),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          _errorMessage!,
                          style: const TextStyle(color: Colors.red, fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                ),
              TextFormField(
                controller: _currentPasswordController,
                decoration: InputDecoration(
                  labelText: l10n.currentPassword, // Ensure key exists
                  prefixIcon: const Icon(Icons.lock_outline),
                  border: const OutlineInputBorder(),
                ),
                obscureText: true,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                      final l10n = AppLocalizations.of(context)!;
                    return l10n.fillAllFields;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _newPasswordController,
                decoration: InputDecoration(
                  labelText: l10n.newPassword, // Ensure key exists
                  prefixIcon: const Icon(Icons.vpn_key),
                  border: const OutlineInputBorder(),
                ),
                obscureText: true,
                validator: (value) {
                  if (value == null || value.length < 6) {
                      final l10n = AppLocalizations.of(context)!;
                    return l10n.passwordLengthError;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _confirmPasswordController,
                decoration: InputDecoration(
                  labelText: l10n.confirmPassword, // Ensure key exists
                  prefixIcon: const Icon(Icons.vpn_key),
                  border: const OutlineInputBorder(),
                ),
                obscureText: true,
                validator: (value) {
                  if (value != _newPasswordController.text) {
                      final l10n = AppLocalizations.of(context)!;
                    return l10n.passwordsDoNotMatch; 
                  }
                  return null;
                },
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _isLoading ? null : () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
        ElevatedButton(
          onPressed: _isLoading ? null : _changePassword,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.orange,
            foregroundColor: Colors.white,
          ),
          child: _isLoading
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                )
              : Text(l10n.save),
        ),
      ],
    );
  }

  Widget _buildFolioField({
    required FolioTokens t,
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required String? Function(String?) validator,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: true,
      style: FolioTypography.body(color: t.inkPrimary, fontSize: 14),
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: FolioTypography.body(color: t.inkSecondary, fontSize: 13),
        prefixIcon: Icon(icon, color: t.inkSecondary, size: 20),
        filled: true,
        fillColor: t.surfaceElevated,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
          borderSide: BorderSide(color: t.borderSubtle),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
          borderSide: BorderSide(color: t.signalCoral),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
          borderSide: BorderSide(color: t.statusDanger),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
          borderSide: BorderSide(color: t.statusDanger),
        ),
      ),
    );
  }
}
