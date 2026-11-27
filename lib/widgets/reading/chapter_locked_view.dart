import 'package:flutter/material.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

class ChapterLockedView extends StatelessWidget {
  final String chapterTitle;
  final VoidCallback onUnlock;
  final bool isLoading;
  final int coinCost;

  const ChapterLockedView({
    super.key,
    required this.chapterTitle,
    required this.onUnlock,
    this.isLoading = false,
    this.coinCost = 5,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final bool isTurkish = Localizations.localeOf(context).languageCode == 'tr';
    final String buttonLabel = isTurkish ? '$coinCost Coin ile Kilidi Aç' : 'Unlock with $coinCost Coins';
    
    return Scaffold(
      appBar: AppBar(title: Text(chapterTitle)),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.lock, size: 80, color: Colors.grey),
              const SizedBox(height: 20),
              Text(l10n.chapterLockedTitle,
                  style: const TextStyle(
                      fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              Text(l10n.chapterLockedDesc,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.grey)),
              const SizedBox(height: 30),
              if (isLoading)
                const CircularProgressIndicator()
              else
                ElevatedButton.icon(
                  onPressed: onUnlock,
                  icon: const Icon(Icons.lock_open),
                  label: Text(buttonLabel),
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 30, vertical: 15)),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
