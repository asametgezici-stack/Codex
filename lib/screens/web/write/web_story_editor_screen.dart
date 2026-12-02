import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:appflowy_editor/appflowy_editor.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../../../services/chapter_version_service.dart';
import '../../../services/chapter_summary_service.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/skeleton/skeleton_loaders.dart';
import '../../../widgets/story/version_history_sheet.dart';
import 'package:flutter/services.dart';

class WebStoryEditorScreen extends StatefulWidget {
  final Map<String, dynamic> storyData;
  final Map<String, dynamic> chapterData;
  final bool isEditing;
  final String? storyId;
  final String? chapterId;

  const WebStoryEditorScreen({
    super.key,
    required this.storyData,
    required this.chapterData,
    this.isEditing = false,
    this.storyId,
    this.chapterId,
  });

  @override
  State<WebStoryEditorScreen> createState() => _WebStoryEditorScreenState();
}

class _WebStoryEditorScreenState extends State<WebStoryEditorScreen> {
  EditorState? _editorState;
  final FocusNode _focusNode = FocusNode();
  late TextEditingController _titleController;
  int _wordCount = 0;
  Timer? _wordCountTimer;
  bool _isSaving = false;
  StreamSubscription? _editorSubscription;
  bool _restoredFromVersion = false;

  String? get currentUserId => FirebaseAuth.instance.currentUser?.uid;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.chapterData["title"] ?? "");
    _initEditor();
  }

  static EditorState createEditorStateFromContent(String? rawContent) {
    if (rawContent == null || rawContent.trim().isEmpty) {
      return EditorState.blank();
    }

    final trimmed = rawContent.trim();

    // 1. Try decoding AppFlowy JSON document
    if (trimmed.startsWith('{') && (trimmed.contains('"document"') || trimmed.contains('"type"'))) {
      try {
        final decoded = jsonDecode(trimmed);
        if (decoded is Map<String, dynamic> && decoded.containsKey('document')) {
          final doc = decoded['document'];
          if (doc is Map<String, dynamic> && doc['children'] is List) {
            final List<dynamic> oldChildren = doc['children'];
            final List<Map<String, dynamic>> normalizedChildren = [];

            for (final child in oldChildren) {
              if (child is Map<String, dynamic> && child['type'] == 'paragraph') {
                final delta = child['data']?['delta'];
                if (delta is List && delta.isNotEmpty) {
                  final fullText = delta.map((d) => d is Map ? (d['insert']?.toString() ?? '') : '').join();
                  if (fullText.contains('\n')) {
                    final lines = fullText.split(RegExp(r'\r?\n'));
                    for (final line in lines) {
                      normalizedChildren.add({
                        "type": "paragraph",
                        "data": {
                          "delta": [
                            {"insert": line}
                          ]
                        }
                      });
                    }
                    continue;
                  }
                }
              }
              if (child is Map<String, dynamic>) {
                normalizedChildren.add(child);
              }
            }

            doc['children'] = normalizedChildren.isNotEmpty
                ? normalizedChildren
                : [
                    {
                      "type": "paragraph",
                      "data": {
                        "delta": [{"insert": ""}]
                      }
                    }
                  ];
            return EditorState(document: Document.fromJson(decoded));
          }
        }
        return EditorState(document: Document.fromJson(decoded));
      } catch (e) {
        debugPrint("Error parsing document JSON: $e");
      }
    }

    // 2. Plain text / legacy fallback: Split into clean individual paragraph nodes without raw newlines
    final lines = rawContent.split(RegExp(r'\r?\n'));
    final List<Map<String, dynamic>> children = [];
    for (final line in lines) {
      children.add({
        "type": "paragraph",
        "data": {
          "delta": [
            {"insert": line}
          ]
        }
      });
    }

    final docMap = {
      "document": {
        "type": "page",
        "children": children.isNotEmpty
            ? children
            : [
                {
                  "type": "paragraph",
                  "data": {
                    "delta": [{"insert": ""}]
                  }
                }
              ]
      }
    };

    try {
      return EditorState(document: Document.fromJson(docMap));
    } catch (e) {
      debugPrint("Error creating document from plain text: $e");
      return EditorState.blank();
    }
  }

  void _initEditor() {
    String? contentJson = widget.chapterData["content"];
    _editorState = createEditorStateFromContent(contentJson);

    _editorSubscription?.cancel();
    _editorSubscription =
        _editorState?.transactionStream.listen((event) => _updateWordCount());
    WidgetsBinding.instance.addPostFrameCallback((_) => _updateWordCount());
  }

  void _updateWordCount() {
    _wordCountTimer?.cancel();
    _wordCountTimer = Timer(const Duration(milliseconds: 500), () {
      if (_editorState == null || !mounted) return;
      final text = _editorState!.document.root.children
          .map((node) => node.delta?.toPlainText() ?? '')
          .join(' ');
      final words = text.trim().split(RegExp(r'\s+')).where((s) => s.isNotEmpty).toList();
      if (mounted) setState(() => _wordCount = words.length);
    });
  }

  @override
  void dispose() {
    _wordCountTimer?.cancel();
    _editorSubscription?.cancel();
    _titleController.dispose();
    _editorState?.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _focusEditorAtEnd() {
    if (_editorState == null) return;
    try {
      if (_editorState!.document.root.children.isEmpty) {
        final transaction = _editorState!.transaction;
        transaction.insertNode([0], paragraphNode());
        _editorState!.apply(transaction);
      }

      final lastSelectable = _editorState!.getLastSelectable();
      if (lastSelectable != null) {
        final position = lastSelectable.$2.end(lastSelectable.$1);
        _editorState!.updateSelectionWithReason(
          Selection.collapsed(position),
          reason: SelectionUpdateReason.uiEvent,
          extraInfo: {
            selectionExtraInfoDoNotAttachTextService: false,
          },
        );
      } else if (_editorState!.document.root.children.isNotEmpty) {
        final lastNode = _editorState!.document.root.children.last;
        final length = lastNode.delta?.length ?? 0;
        _editorState!.updateSelectionWithReason(
          Selection.single(
            path: lastNode.path,
            startOffset: length,
          ),
          reason: SelectionUpdateReason.uiEvent,
          extraInfo: {
            selectionExtraInfoDoNotAttachTextService: false,
          },
        );
      }
      _focusNode.requestFocus();
      _editorState!.service.keyboardService?.enable();
    } catch (e) {
      debugPrint("Focus editor error: $e");
    }
  }

  Future<void> _openVersionHistory() async {
    if (widget.storyId == null ||
        widget.chapterId == null ||
        _editorState == null) {
      return;
    }
    final picked = await ChapterVersionHistorySheet.show(
      context,
      storyId: widget.storyId!,
      chapterId: widget.chapterId!,
      currentContent: jsonEncode(_editorState!.document.toJson()),
    );
    if (picked != null && mounted) _applyRestoredVersion(picked);
  }

  void _applyRestoredVersion(ChapterVersion version) {
    final newState = createEditorStateFromContent(version.content);
    _editorSubscription?.cancel();
    _editorSubscription =
        newState.transactionStream.listen((event) => _updateWordCount());

    setState(() {
      _editorState = newState;
      _titleController.text = version.title;
      _restoredFromVersion = true;
    });
    _updateWordCount();

    final l10n = AppLocalizations.of(context)!;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(l10n.versionRestoredSnackbar),
    ));
  }

  void _showChapterSummaryModal() {
    if (_editorState == null) return;
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final content = jsonEncode(_editorState!.document.toJson());

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: isDark ? const Color(0xFF1E1E24) : Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            const Icon(Icons.auto_awesome, color: Colors.purpleAccent),
            const SizedBox(width: 8),
            Text(l10n.chapterSummaryTitle, style: GoogleFonts.outfit(fontWeight: FontWeight.bold)),
          ],
        ),
        content: SizedBox(
          width: 500,
          child: FutureBuilder<ChapterSummaryResult>(
            future: ChapterSummaryService.instance.summarizeChapter(
              storyId: widget.storyId ?? 'temp',
              chapterId: widget.chapterId ?? 'temp',
              content: content,
            ),
            builder: (context, snap) {
              if (snap.connectionState != ConnectionState.done) {
                return Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const CircularProgressIndicator(color: Colors.purpleAccent),
                      const SizedBox(height: 16),
                      Text(l10n.summarizingChapter),
                    ],
                  ),
                );
              }

              final summary = snap.data?.summary ?? l10n.summaryFailed;
              return Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: isDark ? Colors.white10 : Colors.black.withValues(alpha: 0.04),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: SelectableText(
                      summary,
                      style: GoogleFonts.merriweather(fontSize: 14, height: 1.6),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () => Navigator.pop(ctx),
                        child: Text(l10n.close),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton.icon(
                        onPressed: () {
                          Clipboard.setData(ClipboardData(text: summary));
                          Navigator.pop(ctx);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(l10n.summaryCopied)),
                          );
                        },
                        icon: const Icon(Icons.copy, size: 16),
                        label: Text(l10n.copySummary),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.purpleAccent,
                          foregroundColor: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  void _saveAndExit(String status) async {
    if (!mounted || _editorState == null) return;
    setState(() => _isSaving = true);
    
    // Simulate network delay for better UX
    await Future.delayed(const Duration(milliseconds: 500));

    final l10n = AppLocalizations.of(context)!;
    String contentJsonString = jsonEncode(_editorState!.document.toJson());
    
    final result = {
      "action": "save",
      "title": _titleController.text.isEmpty ? l10n.untitledChapter : _titleController.text,
      "content": contentJsonString,
      // Used by the dashboard to seed/label version history.
      "originalContent": widget.chapterData["content"],
      "originalTitle": widget.chapterData["title"],
      "versionSource": _restoredFromVersion ? 'restore' : 'save',
      "status": status,
      "publishAt": null, // Can add scheduling later
    };
    
    if (mounted) {
      setState(() => _isSaving = false);
      Navigator.pop(context, result);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final tokens = CodexTokens.of(context);

    if (_editorState == null) {
      return Scaffold(
        backgroundColor: tokens.bgCanvas,
        body: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800),
            child: const SingleChildScrollView(
              padding: EdgeInsets.all(24),
              child: StoryDetailSkeleton(),
            ),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: tokens.bgCanvas,
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1440),
          child: Container(
            decoration: BoxDecoration(
              color: tokens.surfaceCard,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.05),
                  blurRadius: 100,
                  offset: const Offset(0, 30),
                ),
              ],
            ),
            child: Column(
              children: [
                // 1. Header
                LayoutBuilder(
                  builder: (context, constraints) {
                    final bool isCompact = constraints.maxWidth < 860;
                    final titleField = TextField(
                      controller: _titleController,
                      style: GoogleFonts.merriweather(
                        fontSize: isCompact ? 22 : 28,
                        fontWeight: FontWeight.w900,
                        letterSpacing: -0.5,
                        color: tokens.textPrimary,
                      ),
                      decoration: InputDecoration(
                        hintText: l10n.bolumBasligiYazin,
                        border: InputBorder.none,
                        hintStyle: TextStyle(color: tokens.textMuted),
                      ),
                    );
                    final actions = <Widget>[
                      if (_isSaving)
                        const SizedBox(width: 24, height: 24, child: CircularProgressIndicator(strokeWidth: 2))
                      else ...[
                        if (widget.isEditing && widget.chapterId != null)
                          _headerActionBtn(tokens, Icons.history_rounded, l10n.versionHistory, _openVersionHistory, false),
                        _headerActionBtn(tokens, Icons.auto_awesome_rounded, l10n.summarizeAction, _showChapterSummaryModal, false),
                        _headerActionBtn(tokens, Icons.save_outlined, l10n.draft, () => _saveAndExit("draft"), false),
                        _headerActionBtn(tokens, Icons.rocket_launch_rounded, widget.isEditing ? l10n.update : l10n.publish, () => _saveAndExit("published"), true),
                      ],
                    ];

                    return Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: isCompact ? 20 : 40,
                        vertical: isCompact ? 16 : 24,
                      ),
                      decoration: BoxDecoration(
                        color: tokens.surfaceCard,
                        border: Border(bottom: BorderSide(color: tokens.borderSubtle)),
                      ),
                      child: isCompact
                          ? Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                titleField,
                                const SizedBox(height: 12),
                                Wrap(spacing: 10, runSpacing: 10, children: actions),
                              ],
                            )
                          : Row(
                              children: [
                                Expanded(child: titleField),
                                const SizedBox(width: 32),
                                Wrap(spacing: 12, runSpacing: 10, children: actions),
                              ],
                            ),
                    );
                  },
                ),

                // 2. Toolbar
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                  decoration: BoxDecoration(
                    color: tokens.surfaceElevated,
                    border: Border(bottom: BorderSide(color: tokens.borderSubtle)),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: MobileToolbar(
                            editorState: _editorState!,
                            toolbarItems: [
                              textDecorationMobileToolbarItem,
                              listMobileToolbarItem,
                              linkMobileToolbarItem,
                              quoteMobileToolbarItem,
                              codeMobileToolbarItem,
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 24),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                        decoration: BoxDecoration(
                          color: tokens.surfaceCard,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: tokens.borderSubtle),
                        ),
                        child: Text(
                          l10n.wordCountKelime(_wordCount),
                          style: GoogleFonts.robotoMono(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: tokens.accentText,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // 3. Editor
                Expanded(
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: _focusEditorAtEnd,
                    child: Container(
                      color: tokens.bgCanvas,
                      alignment: Alignment.topCenter,
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 800),
                        child: AppFlowyEditor(
                          editorState: _editorState!,
                          focusNode: _focusNode,
                          footer: GestureDetector(
                            behavior: HitTestBehavior.opaque,
                            onTap: _focusEditorAtEnd,
                            child: SizedBox(
                              height: MediaQuery.of(context).size.height * 0.65,
                              width: double.infinity,
                            ),
                          ),
                          editorStyle: EditorStyle.desktop(
                            padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 40),
                            cursorColor: tokens.accentPrimary,
                            selectionColor: tokens.accentPrimary.withValues(alpha: 0.2),
                            textStyleConfiguration: TextStyleConfiguration(
                              text: GoogleFonts.merriweather(
                                fontSize: 20,
                                height: 1.4,
                                color: tokens.textPrimary,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _headerActionBtn(CodexTokens tokens, IconData icon, String label, VoidCallback onTap, bool isPrimary) {
    return ElevatedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 18),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: isPrimary ? tokens.accentPrimary : tokens.surfaceElevated,
        foregroundColor: isPrimary ? Colors.white : tokens.textPrimary,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        textStyle: GoogleFonts.outfit(fontWeight: FontWeight.bold),
      ),
    );
  }
}
