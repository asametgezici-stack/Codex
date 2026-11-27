import 'package:flutter/material.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

class LoginForm extends StatelessWidget {
  final TextEditingController emailController;
  final TextEditingController passwordController;

  const LoginForm({
    super.key,
    required this.emailController,
    required this.passwordController,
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
      ],
    );
  }
}
