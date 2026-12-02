import 'package:flutter/material.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

class RegisterForm extends StatelessWidget {
  final TextEditingController emailController;
  final TextEditingController usernameController;
  final TextEditingController passwordController;
  final TextEditingController confirmPasswordController;
  final String? selectedGender;
  final DateTime? selectedBirthDate;
  final Function(String?) onGenderChanged;
  final VoidCallback onSelectDate;

  const RegisterForm({
    super.key,
    required this.emailController,
    required this.usernameController,
    required this.passwordController,
    required this.confirmPasswordController,
    required this.selectedGender,
    required this.selectedBirthDate,
    required this.onGenderChanged,
    required this.onSelectDate,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      children: [
        TextFormField(
          controller: emailController,
          style: const TextStyle(color: Colors.black),
          decoration: InputDecoration(
            labelText: l10n.email,
            prefixIcon: const Icon(Icons.email_outlined),
            border: const OutlineInputBorder(),
          ),
          keyboardType: TextInputType.emailAddress,
          validator: (value) => (value == null || !value.contains('@'))
              ? l10n.invalidEmail
              : null,
        ),
        const SizedBox(height: 16),
        TextFormField(
          controller: usernameController,
          style: const TextStyle(color: Colors.black),
          decoration: InputDecoration(
            labelText: l10n.username,
            hintText: l10n.usernameHint,
            prefixText: "@ ",
            prefixIcon: const Icon(Icons.alternate_email),
            border: const OutlineInputBorder(),
          ),
          validator: (value) {
            if (value == null || value.length < 4) {
                final l10n = AppLocalizations.of(context)!;
              return l10n.usernameLengthError;
            }
            if (value.contains(' ')) return l10n.usernameSpaceError;
            return null;
          },
        ),
        const SizedBox(height: 16),
        TextFormField(
          controller: passwordController,
          style: const TextStyle(color: Colors.black),
          decoration: InputDecoration(
            labelText: l10n.password,
            prefixIcon: const Icon(Icons.lock_outline),
            border: const OutlineInputBorder(),
          ),
          obscureText: true,
          validator: (value) => (value == null || value.length < 6)
              ? l10n.passwordLengthError
              : null,
        ),
        const SizedBox(height: 16),
        TextFormField(
          controller: confirmPasswordController,
          style: const TextStyle(color: Colors.black),
          decoration: InputDecoration(
            labelText: l10n.confirmPassword,
            prefixIcon: const Icon(Icons.lock_reset),
            border: const OutlineInputBorder(),
          ),
          obscureText: true,
          validator: (value) => (value != passwordController.text)
              ? l10n.passwordsDoNotMatch
              : null,
        ),
        const SizedBox(height: 16),
        DropdownButtonFormField<String>(
          initialValue: selectedGender,
          dropdownColor: Colors.white,
          style: const TextStyle(color: Colors.black),
          decoration: InputDecoration(
            labelText: l10n.gender,
            border: const OutlineInputBorder(),
          ),
          items: [
            DropdownMenuItem(value: 'Kadın', child: Text(l10n.female)),
            DropdownMenuItem(value: 'Erkek', child: Text(l10n.male)),
            DropdownMenuItem(
                value: l10n.belirtmekIstemiyorum,
                child: Text(l10n.preferNotToSay)),
          ],
          onChanged: onGenderChanged,
        ),
        const SizedBox(height: 16),
        InkWell(
          onTap: onSelectDate,
          child: InputDecorator(
            decoration: InputDecoration(
              labelText: l10n.birthDate,
              border: const OutlineInputBorder(),
            ),
            child: Text(
              selectedBirthDate == null
                  ? l10n.select
                  : "${selectedBirthDate!.day}/${selectedBirthDate!.month}/${selectedBirthDate!.year}",
              style: const TextStyle(color: Colors.black),
            ),
          ),
        ),
      ],
    );
  }
}
