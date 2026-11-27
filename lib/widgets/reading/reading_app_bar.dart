import 'package:flutter/material.dart';

class ReadingAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final Color bgColor;
  final Color textColor;
  final bool isSpeaking;
  final bool isPaused;
  final VoidCallback onBack;
  final VoidCallback onStopTts;
  final VoidCallback onToggleTts;
  final VoidCallback onShowSettings;

  const ReadingAppBar({
    super.key,
    required this.title,
    required this.bgColor,
    required this.textColor,
    required this.isSpeaking,
    required this.isPaused,
    required this.onBack,
    required this.onStopTts,
    required this.onToggleTts,
    required this.onShowSettings,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: bgColor,
      elevation: 0,

      leading: IconButton(
        icon: Icon(Icons.arrow_back, color: textColor),
        onPressed: onBack,
      ),
      title: Text(title, style: TextStyle(color: textColor, fontSize: 16)),
      actions: [
        if (isSpeaking || isPaused)
          IconButton(
            icon: Icon(Icons.stop, color: textColor),
            onPressed: onStopTts,
          ),
        IconButton(
          icon: Icon(
              isSpeaking
                  ? Icons.pause_circle_filled
                  : (isPaused ? Icons.play_circle_filled : Icons.volume_up),
              color: textColor),
          onPressed: onToggleTts,
        ),
        IconButton(
          icon: Icon(Icons.settings, color: textColor),
          onPressed: onShowSettings,
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
