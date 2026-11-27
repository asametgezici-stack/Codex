import 'package:flutter/material.dart';

class DiscordTheme {
  // Brand Colors
  static const Color blurple = Color(0xFF5865F2);
  static const Color green = Color(0xFF57F287);
  static const Color yellow = Color(0xFFFEE75C);
  static const Color orange = Color(0xFFFAA61A);
  static const Color fuchsia = Color(0xFFEB459E);
  static const Color red = Color(0xFFED4245);

  // Background Colors (Dark Mode)
  static const Color background = Color(0xFF36393f);        // Main chat area
  static const Color sidebar = Color(0xFF2f3136);           // Member list / Sidebar
  static const Color serverList = Color(0xFF202225);        // Far left list (if we had one)
  static const Color channelList = Color(0xFF2f3136);       // Channel list
  static const Color chatInput = Color(0xFF40444b);         // Chat input box
  static const Color header = Color(0xFF36393f);            // App bar

  // Text Colors
  static const Color textNormal = Color(0xFFdcddde);
  static const Color textMuted = Color(0xFF72767d);
  static const Color headerPrimary = Color(0xFFffffff);
  static const Color headerSecondary = Color(0xFFb9bbbe);
  static const Color interactiveNormal = Color(0xFFb9bbbe);
  static const Color interactiveHover = Color(0xFFdcddde);
  static const Color interactiveActive = Color(0xFFffffff);
  static const Color backgroundModifierAccent = Color(0x33ffffff); // Added for slider inactive


  // Styles
  static const TextStyle channelNameStyle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: textMuted,
  );
  
  static const TextStyle channelNameSelectedStyle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: headerPrimary,
  );

  static const TextStyle messageAuthorStyle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: headerPrimary,
  );

  static const TextStyle messageContentStyle = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w400,
    color: textNormal,
    height: 1.3,
  );

  static const TextStyle messageTimestampStyle = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: textMuted,
  );
}
