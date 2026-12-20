import 'package:flutter/material.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../services/podcast_service.dart';
import '../../theme/mobile_folio_theme.dart';

/// Theme-aware Script & Teleprompter Panel (Reading & Writing tabs).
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

class ScriptEditorPanelState extends State<ScriptEditorPanel>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late TextEditingController _textController;
  late ScrollController _readScrollController;
  double _fontSize = 18.0;

  final List<ScriptTimestamp> _timestamps = [];

  String get currentText => _textController.text;
  List<ScriptTimestamp> getTimestamps() => List.unmodifiable(_timestamps);

  void switchToReadingTab() {
    if (_tabController.index != 0) {
      _tabController.animateTo(0);
    }
  }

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
    return _textController.text
        .split(RegExp(r'\n\s*\n'))
        .where((p) => p.trim().isNotEmpty)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;

    return Container(
      decoration: BoxDecoration(
        color: t.surfaceCard,
        borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
        border: Border.all(color: t.borderSubtle, width: FolioMetrics.hairline),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          _buildPanelHeader(l10n, t),
          Divider(color: t.borderSubtle, height: 1),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              physics: widget.isRecording
                  ? const NeverScrollableScrollPhysics()
                  : null,
              children: [
                _buildReadingTab(l10n, t),
                _buildWritingTab(l10n, t),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPanelHeader(AppLocalizations l10n, FolioTokens t) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      color: t.surfaceElevated.withValues(alpha: 0.55),
      child: Row(
        children: [
          Container(
            height: 34,
            width: 176,
            padding: const EdgeInsets.all(2.5),
            decoration: BoxDecoration(
              color: t.bgCanvas,
              borderRadius: BorderRadius.circular(11),
              border: Border.all(color: t.borderSubtle),
            ),
            child: TabBar(
              controller: _tabController,
              indicator: BoxDecoration(
                color: t.signalCoral,
                borderRadius: BorderRadius.circular(8.5),
              ),
              labelColor: Colors.white,
              unselectedLabelColor: t.inkSecondary,
              labelStyle: FolioTypography.mono(
                color: Colors.white,
                fontSize: 10.5,
                fontWeight: FontWeight.w700,
              ),
              unselectedLabelStyle: FolioTypography.mono(
                color: t.inkSecondary,
                fontSize: 10.5,
                fontWeight: FontWeight.w600,
              ),
              dividerHeight: 0,
              indicatorSize: TabBarIndicatorSize.tab,
              tabs: [
                Tab(text: l10n.scriptReading),
                Tab(text: l10n.scriptWriting),
              ],
            ),
          ),
          const Spacer(),
          _buildActionIcon(t, Icons.text_decrease_rounded, () {
            setState(() => _fontSize = (_fontSize - 2).clamp(13.0, 34.0));
          }),
          const SizedBox(width: 6),
          _buildActionIcon(t, Icons.text_increase_rounded, () {
            setState(() => _fontSize = (_fontSize + 2).clamp(13.0, 34.0));
          }),
        ],
      ),
    );
  }

  Widget _buildActionIcon(FolioTokens t, IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(7),
        decoration: BoxDecoration(
          color: t.bgCanvas,
          borderRadius: BorderRadius.circular(9),
          border: Border.all(color: t.borderSubtle),
        ),
        child: Icon(icon, color: t.inkSecondary, size: 16),
      ),
    );
  }

  Widget _buildReadingTab(AppLocalizations l10n, FolioTokens t) {
    final displayFontSize = widget.isRecording ? _fontSize * 1.28 : _fontSize;
    final paras = _paragraphs;

    if (paras.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.menu_book_outlined,
                  size: 36, color: t.signalCoral.withValues(alpha: 0.7)),
              const SizedBox(height: 12),
              Text(
                l10n.scriptWritingHint,
                textAlign: TextAlign.center,
                style: FolioTypography.body(
                  color: t.inkSecondary,
                  fontSize: 13.5,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 12),
              TextButton.icon(
                onPressed: () => _tabController.animateTo(1),
                icon: Icon(Icons.edit_outlined, size: 16, color: t.signalCoral),
                label: Text(
                  l10n.scriptWriting,
                  style: FolioTypography.body(
                    color: t.signalCoral,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    return ShaderMask(
      shaderCallback: (Rect bounds) {
        return const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.transparent,
            Colors.black,
            Colors.black,
            Colors.transparent,
          ],
          stops: [0.0, 0.12, 0.88, 1.0],
        ).createShader(bounds);
      },
      blendMode: BlendMode.dstIn,
      child: ListView.builder(
        controller: _readScrollController,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 72),
        physics: const BouncingScrollPhysics(),
        itemCount: paras.length,
        itemBuilder: (context, index) {
          final paragraph = paras[index];
          return GestureDetector(
            onTap: () {
              if (widget.isRecording) {
                final ts = Duration(seconds: widget.recordingSeconds);
                _timestamps.add(ScriptTimestamp(
                  paragraphIndex: index,
                  startTime: ts,
                  text: paragraph,
                ));
                widget.onTimestampAdded(index, ts);
              }
            },
            child: Padding(
              padding: const EdgeInsets.only(bottom: 28),
              child: Text(
                paragraph,
                style: FolioTypography.display(
                  color: t.inkPrimary,
                  fontSize: displayFontSize,
                  height: 1.65,
                ).copyWith(
                  fontWeight:
                      widget.isRecording ? FontWeight.w500 : FontWeight.w400,
                ),
                textAlign:
                    widget.isRecording ? TextAlign.center : TextAlign.start,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildWritingTab(AppLocalizations l10n, FolioTokens t) {
    return Padding(
      padding: const EdgeInsets.all(14),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
            decoration: BoxDecoration(
              color: t.signalCoral.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: t.signalCoral.withValues(alpha: 0.28)),
            ),
            child: Row(
              children: [
                Icon(Icons.info_outline_rounded,
                    color: t.signalCoral, size: 17),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    l10n.scriptWritingHint,
                    style: FolioTypography.body(
                      color: t.inkPrimary,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: t.bgCanvas,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: t.borderSubtle),
              ),
              child: TextField(
                controller: _textController,
                maxLines: null,
                expands: true,
                onChanged: (val) {
                  setState(() {});
                  widget.onTextChanged(val);
                },
                style: FolioTypography.body(
                  color: t.inkPrimary,
                  fontSize: _fontSize - 2,
                  height: 1.6,
                ),
                decoration: InputDecoration(
                  hintText: l10n.scriptWritingHint,
                  hintStyle: FolioTypography.body(
                    color: t.inkMuted,
                    fontSize: _fontSize - 2,
                  ),
                  border: InputBorder.none,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
