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
  bool _obscureCurrent = true;
  bool _obscureNew = true;
  bool _obscureConfirm = true;
  String? _errorMessage;

  bool get _isPasswordAccount {
    final user = FirebaseAuth.instance.currentUser;
    return user?.providerData.any((p) => p.providerId == 'password') ?? false;
  }

  @override
  void dispose() {
    _currentPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _submitPassword() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    final user = FirebaseAuth.instance.currentUser;
    if (user == null || user.email == null || user.email!.isEmpty) {
      if (mounted) Navigator.pop(context);
      return;
    }

    final bool wasPasswordAccount = _isPasswordAccount;

    try {
      if (wasPasswordAccount) {
        final cred = EmailAuthProvider.credential(
          email: user.email!,
          password: _currentPasswordController.text,
        );
        await user.reauthenticateWithCredential(cred);
        await user.updatePassword(_newPasswordController.text);
      } else {
        final cred = EmailAuthProvider.credential(
          email: user.email!,
          password: _newPasswordController.text,
        );
        await user.linkWithCredential(cred);
      }

      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              wasPasswordAccount
                  ? l10n.settingsV2PasswordUpdated
                  : l10n.settingsAddPasswordSuccess,
            ),
            backgroundColor: Colors.green,
          ),
        );
      }
    } on FirebaseAuthException catch (e) {
      if (mounted) {
        final l10n = AppLocalizations.of(context)!;
        setState(() {
          if (e.code == 'wrong-password' ||
              e.code == 'invalid-credential' ||
              e.code == 'INVALID_LOGIN_CREDENTIALS') {
            _errorMessage = l10n.wrongPassword;
          } else {
            _errorMessage = e.message ?? l10n.error(e.code);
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
    final t = context.folio;
    final bool hasPassword = _isPasswordAccount;

    return AlertDialog(
      backgroundColor: t.surfaceCard,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
        side: BorderSide(color: t.borderSubtle),
      ),
      title: Align(
        alignment: Alignment.centerLeft,
        child: FolioMonoBadge(
          label: folioUpper(
            context,
            hasPassword ? l10n.changePassword : l10n.settingsAddPasswordTitle,
          ),
          backgroundColor: t.signalCoral.withValues(alpha: 0.14),
          textColor: t.signalCoral,
          fontSize: 12,
          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
        ),
      ),
      content: SizedBox(
        width: 400,
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (!hasPassword) ...[
                  Text(
                    l10n.settingsAddPasswordDesc,
                    style: FolioTypography.body(
                      color: t.inkSecondary,
                      fontSize: 12.5,
                      height: 1.45,
                    ),
                  ),
                  const SizedBox(height: 14),
                ],
                if (_errorMessage != null)
                  Container(
                    padding: const EdgeInsets.all(10),
                    margin: const EdgeInsets.only(bottom: 14),
                    decoration: BoxDecoration(
                      color: t.statusDanger.withValues(alpha: 0.10),
                      borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                      border: Border.all(
                        color: t.statusDanger.withValues(alpha: 0.35),
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.error_outline_rounded,
                          color: t.statusDanger,
                          size: 18,
                        ),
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
                if (hasPassword) ...[
                  _buildFolioField(
                    t: t,
                    controller: _currentPasswordController,
                    label: l10n.currentPassword,
                    icon: Icons.lock_outline_rounded,
                    obscure: _obscureCurrent,
                    onToggleObscure: () =>
                        setState(() => _obscureCurrent = !_obscureCurrent),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return l10n.fillAllFields;
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                ],
                _buildFolioField(
                  t: t,
                  controller: _newPasswordController,
                  label: l10n.newPassword,
                  icon: Icons.vpn_key_rounded,
                  obscure: _obscureNew,
                  onToggleObscure: () =>
                      setState(() => _obscureNew = !_obscureNew),
                  validator: (value) {
                    if (value == null || value.length < 6) {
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
                  obscure: _obscureConfirm,
                  onToggleObscure: () =>
                      setState(() => _obscureConfirm = !_obscureConfirm),
                  validator: (value) {
                    if (value != _newPasswordController.text) {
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
          phase: _isLoading ? FolioButtonPhase.loading : FolioButtonPhase.idle,
          height: 40,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          onPressed: _isLoading ? null : _submitPassword,
        ),
      ],
    );
  }

  Widget _buildFolioField({
    required FolioTokens t,
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required bool obscure,
    required VoidCallback onToggleObscure,
    required String? Function(String?) validator,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: obscure,
      style: FolioTypography.body(color: t.inkPrimary, fontSize: 14),
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: FolioTypography.body(color: t.inkSecondary, fontSize: 13),
        prefixIcon: Icon(icon, color: t.inkSecondary, size: 20),
        suffixIcon: IconButton(
          icon: Icon(
            obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined,
            color: t.inkMuted,
            size: 19,
          ),
          onPressed: onToggleObscure,
        ),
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
