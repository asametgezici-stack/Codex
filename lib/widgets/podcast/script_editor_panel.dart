import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../services/podcast_service.dart';

/// Script Editor Panel with dual tabs: Reading and Writing
class ScriptEditorPanel extends StatefulWidget {
  final String initialContent;
  final bool isRecording;
  final int recordingSeconds;
  final Function(String) onTextChanged;
  final Function(int paragraphIndex, Duration timestamp) onTimestampAdded;
  final ScrollController? scrollController;
  final bool autoScroll;

  const ScriptEditorPanel({
    super.key,
    required this.initialContent,
    required this.isRecording,
    required this.recordingSeconds,
    required this.onTextChanged,
    required this.onTimestampAdded,
    this.scrollController,
    this.autoScroll = false,
  });

  @override
  State<ScriptEditorPanel> createState() => ScriptEditorPanelState();
}

class ScriptEditorPanelState extends State<ScriptEditorPanel> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late TextEditingController _textController;
  late ScrollController _readScrollController;
  double _fontSize = 18.0;
  bool _darkMode = true;
  
  // Timestamps for each paragraph
  final List<ScriptTimestamp> _timestamps = [];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _textController = TextEditingController(text: widget.initialContent);
    _readScrollController = widget.scrollController ?? ScrollController();
  }

  @override
  void dispose() {
    _tabController.dispose();
    _textController.dispose();
    if (widget.scrollController == null) {
      _readScrollController.dispose();
    }
    super.dispose();
  }

  List<String> get _paragraphs {
    return _textController.text.split('\n\n').where((p) => p.trim().isNotEmpty).toList();
  }

  void _addTimestamp(int paragraphIndex) {
    final timestamp = ScriptTimestamp(
      paragraphIndex: paragraphIndex,
      startTime: Duration(seconds: widget.recordingSeconds),
      text: _paragraphs[paragraphIndex],
    );
    
    setState(() {
      // Remove existing timestamp for this paragraph
      _timestamps.removeWhere((t) => t.paragraphIndex == paragraphIndex);
      _timestamps.add(timestamp);
      _timestamps.sort((a, b) => a.paragraphIndex.compareTo(b.paragraphIndex));
    });
    
    widget.onTimestampAdded(paragraphIndex, timestamp.startTime);
    HapticFeedback.mediumImpact();
  }

  String _formatTime(Duration duration) {
    final m = duration.inMinutes.toString().padLeft(2, '0');
    final s = (duration.inSeconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Container(
      decoration: BoxDecoration(
        color: _darkMode ? Colors.white.withOpacity(0.02) : Colors.black.withOpacity(0.02),
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: Colors.white.withOpacity(0.08)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          // Elegant Header for Script Panel
          _buildPanelHeader(l10n),
          
          const Divider(color: Colors.white10, height: 1),
          
          // Tab Content
          Expanded(
            child: TabBarView(
              controller: _tabController,
              physics: widget.isRecording ? const NeverScrollableScrollPhysics() : null,
              children: [
                // Reading Tab (Teleprompter)
                _buildReadingTab(),
                
                // Writing Tab
                _buildWritingTab(l10n),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPanelHeader(AppLocalizations l10n) {
      final l10n = AppLocalizations.of(context)!;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.03),
      ),
      child: Row(
        children: [
          // Modern Tab Switcher
          Container(
            height: 32,
            width: 160,
            decoration: BoxDecoration(
              color: Colors.black26,
              borderRadius: BorderRadius.circular(16),
            ),
            child: TabBar(
              controller: _tabController,
              indicator: BoxDecoration(
                color: Colors.deepPurpleAccent,
                borderRadius: BorderRadius.circular(16),
              ),
              labelColor: Colors.white,
              unselectedLabelColor: Colors.white38,
              labelStyle: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.w600),
              unselectedLabelStyle: GoogleFonts.poppins(fontSize: 11),
              dividerHeight: 0,
              indicatorSize: TabBarIndicatorSize.tab,
              tabs: [
                Tab(text: l10n.scriptReading ?? 'Okuma'),
                Tab(text: l10n.scriptWriting ?? 'Yazma'),
              ],
            ),
          ),
          const Spacer(),
          
          // Controls group
          _buildActionIcon(Icons.text_decrease, () {
            setState(() => _fontSize = (_fontSize - 2).clamp(12.0, 36.0));
          }),
          const SizedBox(width: 8),
          _buildActionIcon(Icons.text_increase, () {
            setState(() => _fontSize = (_fontSize + 2).clamp(12.0, 36.0));
          }),
          const SizedBox(width: 8),
          _buildActionIcon(
            _darkMode ? Icons.light_mode : Icons.dark_mode,
            () => setState(() => _darkMode = !_darkMode),
          ),
        ],
      ),
    );
  }

  Widget _buildActionIcon(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: Colors.white60, size: 16),
      ),
    );
  }

  Widget _buildIconButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: Colors.white54, size: 18),
      ),
    );
  }

  Widget _buildReadingTab() {
    final displayFontSize = widget.isRecording ? _fontSize * 1.5 : _fontSize;
    
    return ShaderMask(
      shaderCallback: (Rect bounds) {
        return LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.transparent,
            Colors.black,
            Colors.black,
            Colors.transparent,
          ],
          stops: [0.0, 0.15, 0.85, 1.0],
        ).createShader(bounds);
      },
      blendMode: BlendMode.dstIn,
      child: ListView.builder(
        controller: _readScrollController,
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 120),
        physics: const BouncingScrollPhysics(),
        itemCount: _paragraphs.length,
        itemBuilder: (context, index) {
          final paragraph = _paragraphs[index];
          final timestamp = _timestamps.where((t) => t.paragraphIndex == index).firstOrNull;
          
          return AnimatedOpacity(
            duration: const Duration(milliseconds: 500),
            opacity: 1.0,
            child: Container(
              margin: const EdgeInsets.only(bottom: 40),
              child: Text(
                paragraph,
                style: GoogleFonts.lora(
                  color: _darkMode ? Colors.white.withOpacity(0.95) : Colors.black87,
                  fontSize: displayFontSize,
                  height: 1.6,
                  fontWeight: widget.isRecording ? FontWeight.w500 : FontWeight.normal,
                  letterSpacing: -0.5,
                ),
                textAlign: widget.isRecording ? TextAlign.center : TextAlign.start,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildWritingTab(AppLocalizations l10n) {
      final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Info text
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.amber.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.amber.withOpacity(0.3)),
            ),
            child: Row(
              children: [
                const Icon(Icons.info_outline, color: Colors.amber, size: 20),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    l10n.scriptWritingHint ?? 'Dinleyicilerin takip edeceği metin. Paragraflar arasında boş satır bırakın.',
                    style: GoogleFonts.poppins(color: Colors.amber, fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          
          // Text input
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.black12,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: Colors.white.withOpacity(0.03)),
              ),
              child: TextField(
                controller: _textController,
                maxLines: null,
                expands: true,
                textAlignVertical: TextAlignVertical.top,
                style: GoogleFonts.lora(
                  color: _darkMode ? Colors.white.withOpacity(0.9) : Colors.black87,
                  fontSize: _fontSize,
                  height: 1.7,
                ),
                decoration: InputDecoration(
                  contentPadding: const EdgeInsets.all(24),
                  border: InputBorder.none,
                  hintText: l10n.enterScriptHint ?? 'Hikaye metnini buraya yazın...',
                  hintStyle: const TextStyle(color: Colors.white12),
                ),
                onChanged: widget.onTextChanged,
              ),
            ),
          ),
          
          const SizedBox(height: 12),
          
          // Word count
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                '${_textController.text.split(RegExp(r'\s+')).where((w) => w.isNotEmpty).length} kelime',
                style: GoogleFonts.poppins(color: Colors.white38, fontSize: 12),
              ),
              const SizedBox(width: 16),
              Text(
                '${_paragraphs.length} paragraf',
                style: GoogleFonts.poppins(color: Colors.white38, fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// Switch to the reading tab programmatically
  void switchToReadingTab() {
    if (_tabController.index != 0) {
      _tabController.animateTo(0);
    }
  }

  /// Get all timestamps for saving
  List<ScriptTimestamp> getTimestamps() => _timestamps;
  
  /// Get the edited text
  String getText() => _textController.text;
}
