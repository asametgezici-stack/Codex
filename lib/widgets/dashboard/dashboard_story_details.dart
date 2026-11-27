import 'package:flutter/material.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../services/app_config_service.dart';

class DashboardStoryDetails extends StatelessWidget {
  final Map<String, dynamic> storyData;
  final VoidCallback onExploreWorld;

  const DashboardStoryDetails({
    super.key,
    required this.storyData,
    required this.onExploreWorld,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
              color: Colors.grey.shade200,
              blurRadius: 5,
              offset: const Offset(0, 2))
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.summary.toUpperCase(),
              style: TextStyle(
                  color: AppConfig.primaryColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                  letterSpacing: 0.5)),
          const SizedBox(height: 7),
          Text(
            storyData["summary"] ?? "",
            style: const TextStyle(
                fontSize: 13, height: 1.5, color: Colors.black87),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: onExploreWorld,
              icon: const Icon(Icons.map_outlined),
              label: Text(l10n.exploreStoryWorld),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.blue,
                side: const BorderSide(color: Colors.blue),
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
