import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../services/podcast_service.dart';

/// Karaoke-style script view with synchronized text highlighting
class KaraokeScriptView extends StatefulWidget {
  final String content;
  final Duration currentPosition;
  final Duration totalDuration;
  final List<ScriptTimestamp> timestamps;
  final Function(String word)? onWordTap;
  final ScrollController? scrollController;

  const KaraokeScriptView({
    super.key,
    required this.content,
    required this.currentPosition,
    required this.totalDuration,
    required this.timestamps,
    this.onWordTap,
    this.scrollController,
  });

  @override
  State<KaraokeScriptView> createState() => _KaraokeScriptViewState();
}

class _KaraokeScriptViewState extends State<KaraokeScriptView> {
  late ScrollController _scrollController;
  double _fontSize = 20.0;
  
  // Theme options
  ScriptTheme _theme = ScriptTheme.dark;
  
  // Current active paragraph index
  int _activeParagraphIndex = -1;

  @override
  void initState() {
    super.initState();
    _scrollController = widget.scrollController ?? ScrollController();
  }

  @override
  void didUpdateWidget(covariant KaraokeScriptView oldWidget) {
    super.didUpdateWidget(oldWidget);
    _updateActiveParagraph();
  }

  @override
  void dispose() {
    if (widget.scrollController == null) {
      _scrollController.dispose();
    }
    super.dispose();
  }

  void _updateActiveParagraph() {
    if (widget.timestamps.isEmpty) return;
    
    int newIndex = -1;
    for (int i = widget.timestamps.length - 1; i >= 0; i--) {
      if (widget.currentPosition >= widget.timestamps[i].startTime) {
        newIndex = widget.timestamps[i].paragraphIndex;
        break;
      }
    }
    
    if (newIndex != _activeParagraphIndex) {
      setState(() => _activeParagraphIndex = newIndex);
      _scrollToActiveParagraph();
    }
  }

  void _scrollToActiveParagraph() {
    if (_activeParagraphIndex < 0) return;
    
    // Calculate approximate scroll position based on paragraph index
    final paragraphs = _getParagraphs();
    if (_activeParagraphIndex >= paragraphs.length) return;
    
    // Estimate scroll position (rough calculation)
    const estimatedParagraphHeight = 150.0;
    final targetOffset = _activeParagraphIndex * estimatedParagraphHeight;
    
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        targetOffset.clamp(0, _scrollController.position.maxScrollExtent),
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeOutCubic,
      );
    }
  }

  List<String> _getParagraphs() {
    return widget.content.split('\n\n').where((p) => p.trim().isNotEmpty).toList();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final paragraphs = _getParagraphs();

    return Container(
      decoration: BoxDecoration(
        color: _theme.backgroundColor,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          // Settings bar
          _buildSettingsBar(l10n),
          
          // Content
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(24),
              itemCount: paragraphs.length,
              itemBuilder: (context, index) {
                final isActive = index == _activeParagraphIndex;
                final isPast = _isParagraphPast(index);
                
                return _buildParagraph(paragraphs[index], index, isActive, isPast);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsBar(AppLocalizations l10n) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.white.withValues(alpha: 0.05))),
      ),
      child: Row(
        children: [
          // Theme toggle
          _buildThemeButton(ScriptTheme.dark, Icons.dark_mode, l10n.themeDark),
          const SizedBox(width: 8),
          _buildThemeButton(ScriptTheme.sepia, Icons.wb_sunny, l10n.sepiaTheme),
          const SizedBox(width: 8),
          _buildThemeButton(ScriptTheme.light, Icons.light_mode, l10n.themeLight),
          
          const Spacer(),
          
          // Font size
          IconButton(
            icon: const Icon(Icons.text_decrease),
            iconSize: 20,
            color: _theme.textColor.withValues(alpha: 0.5),
            onPressed: () => setState(() => _fontSize = (_fontSize - 2).clamp(14, 30)),
          ),
          Text(
            '${_fontSize.toInt()}',
            style: TextStyle(color: _theme.textColor.withValues(alpha: 0.5), fontSize: 12),
          ),
          IconButton(
            icon: const Icon(Icons.text_increase),
            iconSize: 20,
            color: _theme.textColor.withValues(alpha: 0.5),
            onPressed: () => setState(() => _fontSize = (_fontSize + 2).clamp(14, 30)),
          ),
        ],
      ),
    );
  }

  Widget _buildThemeButton(ScriptTheme theme, IconData icon, String label) {
    final isSelected = _theme == theme;
    return GestureDetector(
      onTap: () => setState(() => _theme = theme),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? theme.accentColor.withValues(alpha: 0.2) : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
          border: isSelected ? Border.all(color: theme.accentColor) : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: isSelected ? theme.accentColor : Colors.white38),
            const SizedBox(width: 4),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? theme.accentColor : Colors.white38,
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildParagraph(String text, int index, bool isActive, bool isPast) {
    final l10n = AppLocalizations.of(context)!;
    // Get timestamp for this paragraph
    final timestamp = widget.timestamps.where((t) => t.paragraphIndex == index).firstOrNull;
    
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.only(bottom: 24),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isActive 
            ? _theme.accentColor.withValues(alpha: 0.1)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(16),
        border: isActive 
            ? Border.all(color: _theme.accentColor.withValues(alpha: 0.3), width: 2)
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Timestamp indicator
          if (timestamp != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                children: [
                  Icon(
                    isActive ? Icons.play_circle_filled : Icons.timer_outlined,
                    color: isActive ? _theme.accentColor : _theme.textColor.withValues(alpha: 0.3),
                    size: 14,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    _formatDuration(timestamp.startTime),
                    style: GoogleFonts.robotoMono(
                      color: isActive ? _theme.accentColor : _theme.textColor.withValues(alpha: 0.3),
                      fontSize: 11,
                    ),
                  ),
                  if (isActive) ...[
                    const SizedBox(width: 8),
                    Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: _theme.accentColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(l10n.liveLabel, style: GoogleFonts.poppins(
                        color: _theme.accentColor,
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          
          // Text content with word tap support
          _buildTappableText(text, isActive, isPast),
        ],
      ),
    );
  }

  Widget _buildTappableText(String text, bool isActive, bool isPast) {
    if (widget.onWordTap == null) {
      return Text(
        text,
        style: GoogleFonts.lora(
          color: isActive 
              ? _theme.textColor 
              : isPast 
                  ? _theme.textColor.withValues(alpha: 0.5) 
                  : _theme.textColor.withValues(alpha: 0.8),
          fontSize: _fontSize,
          height: 1.8,
          fontWeight: isActive ? FontWeight.w500 : FontWeight.normal,
        ),
      );
    }

    // Split into words for tap handling
    final words = text.split(RegExp(r'(\s+)'));
    
    return Wrap(
      children: words.map((word) {
        if (word.trim().isEmpty) {
          return Text(word, style: TextStyle(fontSize: _fontSize));
        }
        
        return GestureDetector(
          onTap: () {
            HapticFeedback.selectionClick();
            widget.onWordTap?.call(word.replaceAll(RegExp(r'[^\w\s]'), ''));
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 2),
            child: Text(
              word,
              style: GoogleFonts.lora(
                color: isActive 
                    ? _theme.textColor 
                    : isPast 
                        ? _theme.textColor.withValues(alpha: 0.5) 
                        : _theme.textColor.withValues(alpha: 0.8),
                fontSize: _fontSize,
                height: 1.8,
                fontWeight: isActive ? FontWeight.w500 : FontWeight.normal,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  bool _isParagraphPast(int index) {
    if (widget.timestamps.isEmpty) return false;
    
    // Find the latest timestamp that comes before current position
    for (int i = widget.timestamps.length - 1; i >= 0; i--) {
      if (widget.currentPosition >= widget.timestamps[i].startTime) {
        return index < widget.timestamps[i].paragraphIndex;
      }
    }
    return false;
  }

  String _formatDuration(Duration duration) {
    final m = duration.inMinutes.toString().padLeft(2, '0');
    final s = (duration.inSeconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }
}

/// Script theme options
class ScriptTheme {
  final Color backgroundColor;
  final Color textColor;
  final Color accentColor;

  const ScriptTheme({
    required this.backgroundColor,
    required this.textColor,
    required this.accentColor,
  });

  static const dark = ScriptTheme(
    backgroundColor: Color(0xFF12121A),
    textColor: Colors.white,
    accentColor: Colors.deepPurpleAccent,
  );

  static const sepia = ScriptTheme(
    backgroundColor: Color(0xFFF5F0E1),
    textColor: Color(0xFF5C4B3A),
    accentColor: Color(0xFFB8860B),
  );

  static const light = ScriptTheme(
    backgroundColor: Colors.white,
    textColor: Color(0xFF1A1A1A),
    accentColor: Color(0xFF6200EE),
  );
}
