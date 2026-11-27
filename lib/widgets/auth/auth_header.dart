import 'package:flutter/material.dart';

class AuthHeader extends StatelessWidget {
  final bool isLogin;
  final String loginTitle;
  final String signupTitle;

  const AuthHeader({
    super.key,
    required this.isLogin,
    required this.loginTitle,
    required this.signupTitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset(
          'assets/images/logo.png',
          height: 280, // 120'den 280'e çıkarıldı
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) =>
              const Icon(Icons.book, size: 100, color: Colors.orange),
        ),
        const SizedBox(height: 20),
        Text(
          isLogin ? loginTitle : signupTitle,
          style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.black),
        ),
        const SizedBox(height: 10), // 30'dan 10'a düşürüldü
      ],
    );
  }
}
