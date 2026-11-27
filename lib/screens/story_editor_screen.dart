import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:appflowy_editor/appflowy_editor.dart';
import 'dart:convert';
import 'dart:async';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:codex_app/services/voice_note_service.dart';
import '../services/hive_cache_service.dart';
import '../services/chapter_version_service.dart';
import '../services/chapter_summary_service.dart';
import '../widgets/story/version_history_sheet.dart';

class StoryEditorScreen extends StatefulWidget {
  final Map<String, dynamic> storyData;
  final Map<String, dynamic> chapterData;
  final bool isEditing;
  final String? storyId;

  const StoryEditorScreen({
    super.key,
    required this.storyData,
    required this.chapterData,
    this.isEditing = false,
    this.storyId,
    this.chapterId, // Add chapterId parameter
  });

  final String? chapterId;

  @override
  State<StoryEditorScreen> createState() => _StoryEditorScreenState();
}

class _StoryEditorScreenState extends State<StoryEditorScreen> {
  EditorState? _editorState;
  final FocusNode _editorFocusNode = FocusNode();
  StreamSubscription? _editorSubscription;
  late TextEditingController _titleController;
  bool _isZenMode = false;
  bool _isSaving = false;

  final VoiceNoteService _voiceNoteService = VoiceNoteService();
  String? _authorVoiceNotePath;
  String? _existingVoiceNoteUrl;
  bool _isRecording = false;
  bool _isPremiumOnly = false;
  bool _hasPoll = false;
  late TextEditingController _pollQuestionController;
  final List<TextEditingController> _pollOptionControllers = [];

  int _wordCount = 0;
  Timer? _wordCountTimer;
  Timer? _autoSaveTimer;
  String? get currentUserId => FirebaseAuth.instance.currentUser?.uid;

  // Real-time Collaboration variables
  StreamSubscription<DocumentSnapshot>? _docSubscription;
  Timer? _syncTimer;
  bool _isDraftDeleted = false;
  bool _isApplyingRemoteChange = false;
  String? _lastSavedContent;
  String? _lastEditedByUserId;
  Map<String, dynamic>? _lastEditedUserCache;
  bool _isCoAuthorRole = false;
  bool _isUserSubscribedAuthor = false;

  // Set when the text was replaced by a version from the history sheet, so the
  // next saved version is labelled as a restore.
  bool _restoredFromVersion = false;

  @override
  void initState() {
    super.initState();
    _titleController =
        TextEditingController(text: widget.chapterData["title"] ?? "");

    _isPremiumOnly = widget.chapterData["isPremiumOnly"] == true;

    // Load decision poll configuration
    _hasPoll = widget.chapterData["hasPoll"] == true;
    _pollQuestionController =
        TextEditingController(text: widget.chapterData["pollQuestion"] ?? "");
    final List<dynamic>? options = widget.chapterData["pollOptions"];
    if (options != null && options.isNotEmpty) {
      for (var opt in options) {
        _pollOptionControllers.add(TextEditingController(text: opt.toString()));
      }
    } else {
      // Default to 2 empty option controllers
      _pollOptionControllers.addAll([
        TextEditingController(),
        TextEditingController(),
      ]);
    }

    if (widget.chapterData['authorNoteAudioUrl'] != null) {
      _existingVoiceNoteUrl = widget.chapterData['authorNoteAudioUrl'];
    }

    _lastSavedContent = widget.chapterData["content"];

    // Check if user is a co-author to color their text
    final authorId = widget.storyData['authorId'];
    if (authorId != null &&
        currentUserId != null &&
        authorId != currentUserId) {
      _isCoAuthorRole = true;
    }

    _initEditor();
    if (widget.isEditing && widget.chapterId != null) {
      _initRealtimeSync();
    }

    // Auto-save & Draft Check
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkForDraft();
      _startAutoSave();
    });

    _checkAuthorSubscriptionStatus();
  }

  Future<void> _checkAuthorSubscriptionStatus() async {
    if (currentUserId == null) return;
    try {
      final doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(currentUserId)
          .get();
      if (doc.exists && doc.data()?['isSubscribedAuthor'] == true) {
        if (mounted) {
          setState(() {
            _isUserSubscribedAuthor = true;
          });
        }
      }
    } catch (_) {}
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
      _editorFocusNode.requestFocus();
      _editorState!.service.keyboardService?.enable();
    } catch (e) {
      debugPrint("Focus editor error: $e");
    }
  }

  static EditorState createEditorStateFromContent(String? rawContent) {
    if (rawContent == null || rawContent.trim().isEmpty) {
      return EditorState.blank();
    }

    final trimmed = rawContent.trim();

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

    // Automatically apply co-author color if needed
    if (_isCoAuthorRole && _editorState != null) {
      _editorState!.updateToggledStyle(
          AppFlowyRichTextKeys.textColor, "#2196F3"); // Blue color
    }

    _editorSubscription?.cancel();
    _editorSubscription = _editorState?.transactionStream.listen((event) {
      _updateWordCount();
      if (!_isApplyingRemoteChange &&
          widget.isEditing &&
          widget.chapterId != null) {
        _scheduleSync();
      }
    });
    WidgetsBinding.instance.addPostFrameCallback((_) => _updateWordCount());
  }

  void _updateWordCount() {
    _wordCountTimer?.cancel();
    _wordCountTimer = Timer(const Duration(milliseconds: 500), () {
      if (_editorState == null || !mounted) return;
      final text = _editorState!.document.root.children
          .map((node) => node.delta?.toPlainText() ?? '')
          .join(' ');
      final words =
          text.trim().split(RegExp(r'\s+')).where((s) => s.isNotEmpty).toList();
      if (mounted) setState(() => _wordCount = words.length);
    });
  }

  Future<void> _updateWriterBadgeStats() async {
    if (_wordCount <= 0 || currentUserId == null) return;
    try {
      final userRef =
          FirebaseFirestore.instance.collection('users').doc(currentUserId);
      await userRef.set({
        'stats': {
          'written_words': FieldValue.increment(_wordCount),
          'last_active_date': FieldValue.serverTimestamp()
        }
      }, SetOptions(merge: true));
    } catch (e) {
      debugPrint("Yazarlık rozet hatası: $e");
    }
  }

  @override
  void dispose() {
    _saveDraft(); // Save on exit
    _editorFocusNode.dispose();
    _editorSubscription?.cancel();
    _autoSaveTimer?.cancel();
    _wordCountTimer?.cancel();
    _syncTimer?.cancel();
    _docSubscription?.cancel();
    _titleController.dispose();
    _editorState?.dispose();
    _pollQuestionController.dispose();
    for (var ctrl in _pollOptionControllers) {
      ctrl.dispose();
    }
    super.dispose();
  }

  // --- Real-Time Collaboration Logic ---

  void _initRealtimeSync() {
    if (widget.storyId == null || widget.chapterId == null) return;

    _docSubscription = FirebaseFirestore.instance
        .collection('stories')
        .doc(widget.storyId)
        .collection('chapters')
        .doc(widget.chapterId)
        .snapshots()
        .listen((snapshot) {
      if (!snapshot.exists || _editorState == null) return;

      final data = snapshot.data() as Map<String, dynamic>;
      final remoteContent = data['content'] as String?;
      final lastEditedBy = data['lastEditedBy'] as String?;

      if (mounted) {
        setState(() {
          _lastEditedByUserId = lastEditedBy;
        });

        // Fetch user basic info for UI if we don't have it
        if (lastEditedBy != null &&
            lastEditedBy != currentUserId &&
            _lastEditedUserCache?['uid'] != lastEditedBy) {
          _fetchLastEditedUser(lastEditedBy);
        }
      }

      // Ignore if the change was made by us
      if (lastEditedBy == currentUserId) return;

      if (remoteContent == null || remoteContent == _lastSavedContent) return;

      _applyRemoteContent(remoteContent);
    });
  }

  void _applyRemoteContent(String remoteContent) {
    if (_editorState == null || !mounted) return;

    final currentLocalContent = jsonEncode(_editorState!.document.toJson());
    if (currentLocalContent == remoteContent) return;

    try {
      _isApplyingRemoteChange = true;
      _lastSavedContent = remoteContent;

      final doc = Document.fromJson(jsonDecode(remoteContent));
      _editorState = EditorState(document: doc);

      _editorState!.transactionStream.listen((event) {
        _updateWordCount();
        if (!_isApplyingRemoteChange &&
            widget.isEditing &&
            widget.chapterId != null) {
          _scheduleSync();
        }
      });

      setState(() {});
      debugPrint("📝 Applied remote change from co-author");
    } catch (e) {
      debugPrint("Error applying remote change: $e");
    } finally {
      Future.delayed(const Duration(milliseconds: 300), () {
        if (mounted) _isApplyingRemoteChange = false;
      });
    }
  }

  Future<void> _fetchLastEditedUser(String uid) async {
    try {
      final doc =
          await FirebaseFirestore.instance.collection('users').doc(uid).get();
      if (doc.exists && mounted) {
        setState(() {
          _lastEditedUserCache = doc.data();
          _lastEditedUserCache?['uid'] = doc.id;
        });
      }
    } catch (e) {
      debugPrint("User fetch error: $e");
    }
  }

  void _scheduleSync() {
    if (widget.storyId == null || widget.chapterId == null) return;

    _syncTimer?.cancel();
    _syncTimer = Timer(const Duration(milliseconds: 1500), () {
      _pushLocalChanges();
    });
  }

  Future<void> _pushLocalChanges() async {
    if (_editorState == null || !mounted) return;

    final currentContent = jsonEncode(_editorState!.document.toJson());
    if (currentContent == _lastSavedContent) return;

    try {
      _lastSavedContent = currentContent;

      await FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId)
          .collection('chapters')
          .doc(widget.chapterId)
          .update({
        'content': currentContent,
        'updatedAt': FieldValue.serverTimestamp(),
        'lastEditedBy': currentUserId,
      });
    } catch (e) {
      debugPrint("Sync error: $e");
    }
  }
  // ------------------------------------

  Future<void> _toggleRecording() async {
    if (_isRecording) {
      final path = await _voiceNoteService.stopRecording();
      if (mounted) {
        setState(() {
          _isRecording = false;
          _authorVoiceNotePath = path;
        });
      }
    } else {
      final success = await _voiceNoteService.startRecording();
      if (success) {
        if (mounted) setState(() => _isRecording = true);
      }
    }
  }

  void _deleteVoiceNote() {
    setState(() {
      _authorVoiceNotePath = null;
      _existingVoiceNoteUrl = null;
    });
  }

  void _saveAndExit(String status, [DateTime? publishAt]) async {
    if (!mounted || _editorState == null) return;
    setState(() => _isSaving = true);

    final l10n = AppLocalizations.of(context)!;
    await _updateWriterBadgeStats();

    String contentJsonString = jsonEncode(_editorState!.document.toJson());
    final result = {
      "action": "save",
      "title": _titleController.text.isEmpty
          ? l10n.untitledChapter
          : _titleController.text,
      "content": contentJsonString,
      // Used by the dashboard to seed/label version history.
      "originalContent": widget.chapterData["content"],
      "originalTitle": widget.chapterData["title"],
      "versionSource": _restoredFromVersion ? 'restore' : 'save',
      "status": status,
      "publishAt": publishAt,
      "authorVoiceNotePath": _authorVoiceNotePath,
      "deleteVoiceNote": _existingVoiceNoteUrl == null &&
          widget.chapterData['authorNoteAudioUrl'] != null,
      "isPremiumOnly": _isPremiumOnly,
      "hasPoll": _hasPoll,
      "pollQuestion": _pollQuestionController.text,
      "pollOptions": _pollOptionControllers
          .map((c) => c.text.trim())
          .where((t) => t.isNotEmpty)
          .toList(),
    };

    if (mounted) {
      setState(() => _isSaving = false);
      // Delete draft on successful save
      await HiveCacheService.deleteChapterDraft(
          widget.storyId!, widget.chapterId);
      _isDraftDeleted = true;
      if (mounted) {
        Navigator.pop(context, result);
      }
    }
  }

  void _showPublishOptions() {
      final l10n = AppLocalizations.of(context)!;
    FocusScope.of(context).unfocus();
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(ctx).viewInsets.bottom,
        ),
        child: Container(
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
          ),
          padding: EdgeInsets.fromLTRB(
              32, 32, 32, MediaQuery.of(context).padding.bottom + 32),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                    child: Container(
                        width: 40,
                        height: 4,
                        decoration: BoxDecoration(
                            color: Colors.grey.withValues(alpha: 0.3),
                            borderRadius: BorderRadius.circular(2)))),
                const SizedBox(height: 24),
                Text(l10n.publishingOptions,
                    style: GoogleFonts.outfit(
                        fontSize: 22, fontWeight: FontWeight.bold)),
                const SizedBox(height: 24),
                if (widget.isEditing) ...[
                  _buildOptionTile(
                    icon: Icons.check_circle_rounded,
                    color: Colors.green,
                    title: l10n.update,
                    subtitle: l10n.updateChapterAndPollDesc,
                    onTap: () {
                      Navigator.pop(ctx);
                      if (mounted) _saveAndExit(widget.chapterData['status'] ?? l10n.published);
                    },
                  ),
                  const SizedBox(height: 16),
                ],
                _buildOptionTile(
                  icon: Icons.rocket_launch_rounded,
                  color: Colors.orange,
                  title: l10n.publishNow,
                  subtitle: l10n.publishNowDesc,
                  onTap: () {
                    Navigator.pop(ctx);
                    if (mounted) _saveAndExit(l10n.published);
                  },
                ),
                const SizedBox(height: 16),
                _buildOptionTile(
                  icon: Icons.calendar_today_rounded,
                  color: Colors.blue,
                  title: l10n.schedulePublish,
                  subtitle: l10n.schedulePublishDesc,
                  onTap: () {
                    Navigator.pop(ctx);
                    _showScrollableDatePicker();
                  },
                ),
                if (_isUserSubscribedAuthor) ...[
                  const SizedBox(height: 16),
                  StatefulBuilder(builder: (context, setModalState) {
                    return SwitchListTile(
                      title: Text(
                          l10n.localeName == 'tr'
                              ? 'Sadece Aboneler İçin'
                              : 'Premium Only',
                          style: GoogleFonts.outfit(fontWeight: FontWeight.bold)),
                      subtitle: Text(
                          l10n.localeName == 'tr'
                              ? 'Bu bölümü sadece abonelerinize özel yapın.'
                              : 'Make this chapter exclusive to your subscribers.',
                          style:
                              GoogleFonts.outfit(fontSize: 12, color: Colors.grey)),
                      value: _isPremiumOnly,
                      activeThumbColor: Colors.amber,
                      onChanged: (val) {
                        setState(() => _isPremiumOnly = val);
                        setModalState(() => _isPremiumOnly = val);
                      },
                    );
                  }),
                ],
                const SizedBox(height: 16),
                StatefulBuilder(builder: (context, setModalState) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SwitchListTile(
                        title: Text(l10n.kararAnketiEkle,
                            style: GoogleFonts.outfit(fontWeight: FontWeight.bold)),
                        subtitle: Text(l10n.bolumSonunaOkuyucularinOy,
                            style: GoogleFonts.outfit(fontSize: 12, color: Colors.grey)),
                        value: _hasPoll,
                        activeThumbColor: Colors.orange,
                        onChanged: (val) {
                          setState(() => _hasPoll = val);
                          setModalState(() => _hasPoll = val);
                        },
                      ),
                      if (_hasPoll) ...[
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 12),
                              TextField(
                                controller: _pollQuestionController,
                                style: GoogleFonts.outfit(),
                                decoration: InputDecoration(
                                  labelText: l10n.kararSorusu,
                                  labelStyle: GoogleFonts.outfit(),
                                  hintText: l10n.kararSorusuOrnek,
                                  hintStyle: GoogleFonts.outfit(color: Colors.grey),
                                  focusedBorder: const UnderlineInputBorder(
                                    borderSide: BorderSide(color: Colors.orange),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 16),
                              Text(
                                l10n.options,
                                style: GoogleFonts.outfit(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                  color: Colors.grey,
                                ),
                              ),
                              ...List.generate(_pollOptionControllers.length, (idx) {
                                return Padding(
                                  padding: const EdgeInsets.only(bottom: 8.0),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: TextField(
                                          controller: _pollOptionControllers[idx],
                                          style: GoogleFonts.outfit(),
                                          decoration: InputDecoration(
                                            labelText: '${idx + 1}. ${l10n.options}',
                                            labelStyle: GoogleFonts.outfit(),
                                            focusedBorder: const UnderlineInputBorder(
                                              borderSide: BorderSide(color: Colors.orange),
                                            ),
                                          ),
                                        ),
                                      ),
                                      if (_pollOptionControllers.length > 2)
                                        IconButton(
                                          icon: const Icon(Icons.remove_circle_outline, color: Colors.red),
                                          onPressed: () {
                                            _pollOptionControllers[idx].dispose();
                                            _pollOptionControllers.removeAt(idx);
                                            setModalState(() {});
                                          },
                                        ),
                                    ],
                                  ),
                                );
                              }),
                              if (_pollOptionControllers.length < 4)
                                TextButton.icon(
                                  icon: const Icon(Icons.add, color: Colors.orange),
                                  label: Text(
                                    l10n.addOption,
                                    style: GoogleFonts.outfit(color: Colors.orange, fontWeight: FontWeight.bold),
                                  ),
                                  onPressed: () {
                                    _pollOptionControllers.add(TextEditingController());
                                    setModalState(() {});
                                  },
                                ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  );
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showPollSettingsModal() {
    final l10n = AppLocalizations.of(context)!;
    FocusScope.of(context).unfocus();
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(ctx).viewInsets.bottom,
        ),
        child: Container(
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
          ),
          padding: EdgeInsets.fromLTRB(
              28, 24, 28, MediaQuery.of(context).padding.bottom + 24),
          child: StatefulBuilder(builder: (context, setModalState) {
            return SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.grey.withValues(alpha: 0.3),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: const Color(0xFF7C4DFF).withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(Icons.how_to_vote_rounded,
                            color: Color(0xFF7C4DFF), size: 20),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          l10n.endOfChapterPollTitle,
                          style: GoogleFonts.outfit(
                              fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(
                      l10n.addEndOfChapterPoll,
                      style: GoogleFonts.outfit(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      l10n.endOfChapterPollDesc,
                      style: GoogleFonts.outfit(fontSize: 12, color: Colors.grey),
                    ),
                    value: _hasPoll,
                    activeThumbColor: const Color(0xFF7C4DFF),
                    onChanged: (val) {
                      setState(() => _hasPoll = val);
                      setModalState(() => _hasPoll = val);
                    },
                  ),
                  if (_hasPoll) ...[
                    const SizedBox(height: 12),
                    TextField(
                      controller: _pollQuestionController,
                      style: GoogleFonts.outfit(),
                      decoration: InputDecoration(
                        labelText: l10n.kararSorusu,
                        labelStyle: GoogleFonts.outfit(color: const Color(0xFF7C4DFF)),
                        hintText: l10n.kararSorusuOrnek,
                        hintStyle: GoogleFonts.outfit(color: Colors.grey),
                        focusedBorder: const UnderlineInputBorder(
                          borderSide: BorderSide(color: Color(0xFF7C4DFF)),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      l10n.options,
                      style: GoogleFonts.outfit(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: Colors.grey,
                      ),
                    ),
                    const SizedBox(height: 8),
                    ...List.generate(_pollOptionControllers.length, (idx) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 8.0),
                        child: Row(
                          children: [
                            Container(
                              width: 24,
                              height: 24,
                              decoration: BoxDecoration(
                                color: const Color(0xFF7C4DFF).withValues(alpha: 0.15),
                                shape: BoxShape.circle,
                              ),
                              child: Center(
                                child: Text(
                                  idx == 0 ? 'A' : idx == 1 ? 'B' : idx == 2 ? 'C' : 'D',
                                  style: GoogleFonts.outfit(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                    color: const Color(0xFF7C4DFF),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: TextField(
                                controller: _pollOptionControllers[idx],
                                style: GoogleFonts.outfit(),
                                decoration: InputDecoration(
                                  hintText: '${idx + 1}. ${l10n.options}',
                                  hintStyle: GoogleFonts.outfit(color: Colors.grey),
                                  focusedBorder: const UnderlineInputBorder(
                                    borderSide: BorderSide(color: Color(0xFF7C4DFF)),
                                  ),
                                ),
                              ),
                            ),
                            if (_pollOptionControllers.length > 2)
                              IconButton(
                                icon: const Icon(Icons.remove_circle_outline, color: Colors.red),
                                onPressed: () {
                                  _pollOptionControllers[idx].dispose();
                                  _pollOptionControllers.removeAt(idx);
                                  setModalState(() {});
                                },
                              ),
                          ],
                        ),
                      );
                    }),
                    if (_pollOptionControllers.length < 4)
                      TextButton.icon(
                        icon: const Icon(Icons.add, color: Color(0xFF7C4DFF)),
                        label: Text(
                          l10n.addOption,
                          style: GoogleFonts.outfit(
                              color: const Color(0xFF7C4DFF), fontWeight: FontWeight.bold),
                        ),
                        onPressed: () {
                          _pollOptionControllers.add(TextEditingController());
                          setModalState(() {});
                        },
                      ),
                  ],
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => Navigator.pop(ctx),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF7C4DFF),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16)),
                      ),
                      child: Text(
                        l10n.ok,
                        style: GoogleFonts.outfit(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
        ),
      ),
    );
  }

  Widget _buildOptionTile(
      {required IconData icon,
      required Color color,
      required String title,
      required String subtitle,
      required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: color.withValues(alpha: 0.1)),
        ),
        child: Row(
          children: [
            Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.1), shape: BoxShape.circle),
                child: Icon(icon, color: color, size: 24)),
            const SizedBox(width: 20),
            Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                  Text(title,
                      style: GoogleFonts.outfit(
                          fontWeight: FontWeight.bold, fontSize: 17)),
                  const SizedBox(height: 4),
                  Text(subtitle,
                      style:
                          GoogleFonts.outfit(fontSize: 13, color: Colors.grey)),
                ])),
            const Icon(Icons.arrow_forward_ios_rounded,
                size: 16, color: Colors.grey),
          ],
        ),
      ),
    );
  }

  void _showScrollableDatePicker() {
      final l10n = AppLocalizations.of(context)!;
    DateTime selectedDate = DateTime.now();
    showCupertinoModalPopup(
      context: context,
      builder: (_) => Container(
        height: 350,
        decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            borderRadius:
                const BorderRadius.vertical(top: Radius.circular(32))),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                      child: Text(l10n.cancel,
                          style: const TextStyle(color: Colors.grey)),
                      onPressed: () => Navigator.pop(context)),
                  Text(l10n.selectDate,
                      style: GoogleFonts.outfit(
                          fontWeight: FontWeight.bold, fontSize: 16)),
                  TextButton(
                      child: Text(l10n.ok,
                          style: const TextStyle(
                              color: Colors.orangeAccent,
                              fontWeight: FontWeight.bold)),
                      onPressed: () {
                        Navigator.pop(context);
                        if (mounted) _saveAndExit(l10n.published, selectedDate);
                      }),
                ],
              ),
            ),
            const Divider(height: 1),
            Expanded(
                child: CupertinoDatePicker(
                    mode: CupertinoDatePickerMode.dateAndTime,
                    initialDateTime: DateTime.now(),
                    onDateTimeChanged: (val) => selectedDate = val)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
      final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    if (_editorState == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      backgroundColor:
          isDark ? const Color(0xFF0F0F0F) : const Color(0xFFF8F9FD),
      body: SafeArea(
        child: Column(
          children: [
            // 1. Modern Header
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF1A1A1A) : Colors.white,
                border: Border(
                    bottom: BorderSide(
                        color: isDark
                            ? Colors.white10
                            : Colors.black.withValues(alpha: 0.05))),
              ),
              child: Row(
                children: [
                  IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back_ios_new_rounded,
                          size: 20)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        TextField(
                          controller: _titleController,
                          style: GoogleFonts.merriweather(
                              fontSize: 18,
                              fontWeight: FontWeight.w900,
                              color: isDark ? Colors.white : Colors.black87),
                          decoration: InputDecoration(
                              hintText: l10n.chapterTitleLabel,
                              isDense: true,
                              contentPadding: EdgeInsets.zero,
                              border: InputBorder.none,
                              hintStyle: TextStyle(
                                  color: Colors.grey.withValues(alpha: 0.4))),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: Colors.orange.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                '$_wordCount ${l10n.localeName == "tr" ? "kelime" : "words"}',
                                style: GoogleFonts.outfit(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.orange,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Icon(Icons.cloud_done_rounded,
                                size: 13,
                                color: Colors.greenAccent.shade400
                                    .withValues(alpha: 0.8)),
                            const SizedBox(width: 4),
                            Text(
                              l10n.localeName == "tr" ? "Kaydedildi" : "Saved",
                              style: GoogleFonts.outfit(
                                fontSize: 11,
                                color: isDark ? Colors.white38 : Colors.black38,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  if (_isSaving)
                    const SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(strokeWidth: 2))
                  else ...[
                    _headerActionBtn(Icons.how_to_vote_rounded, "",
                        _showPollSettingsModal, isDark, _hasPoll),
                    const SizedBox(width: 8),
                    _headerActionBtn(Icons.save_outlined, "",
                        () => _saveAndExit(l10n.draft), isDark, false),
                    const SizedBox(width: 8),
                    _headerActionBtn(
                        Icons.rocket_launch_rounded,
                        widget.isEditing
                            ? l10n.update
                            : l10n.publishNow.replaceAll('Hemen ', ''),
                        _showPublishOptions,
                        isDark,
                        true),
                  ],
                ],
              ),
            ),

            // Real-time Collaboration Feedback Bar
            if (widget.isEditing &&
                widget.chapterId != null &&
                _lastEditedUserCache != null &&
                _lastEditedByUserId != currentUserId)
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                color: Colors.blue.withValues(alpha: 0.1),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 10,
                      backgroundImage: _lastEditedUserCache!['profilePic'] !=
                              null
                          ? NetworkImage(_lastEditedUserCache!['profilePic'])
                          : null,
                      child: _lastEditedUserCache!['profilePic'] == null
                          ? const Icon(Icons.person, size: 12)
                          : null,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        l10n.currentlyEditing(_lastEditedUserCache!['name'] ??
                            l10n.unnamedCoAuthor),
                        style: GoogleFonts.outfit(
                            fontSize: 12,
                            color: Colors.blue,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                    if (_isApplyingRemoteChange)
                      const SizedBox(
                        width: 12,
                        height: 12,
                        child: CircularProgressIndicator(
                            strokeWidth: 2, color: Colors.blue),
                      ),
                  ],
                ),
              ),

            // 2. Editor Body
            Expanded(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: _focusEditorAtEnd,
                child: Align(
                  alignment: Alignment.topCenter,
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      maxWidth: (kIsWeb || MediaQuery.of(context).size.width >= 900) ? 960 : double.infinity,
                    ),
                    child: Container(
                      margin: (kIsWeb || MediaQuery.of(context).size.width >= 900)
                          ? const EdgeInsets.symmetric(horizontal: 24, vertical: 16)
                          : EdgeInsets.zero,
                      decoration: (kIsWeb || MediaQuery.of(context).size.width >= 900)
                          ? BoxDecoration(
                              color: isDark ? const Color(0xFF14141E) : Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.08),
                                  blurRadius: 16,
                                  spreadRadius: 2,
                                ),
                              ],
                            )
                          : null,
                      child: AppFlowyEditor(
                        editorState: _editorState!,
                        focusNode: _editorFocusNode,
                        footer: GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: _focusEditorAtEnd,
                          child: SizedBox(
                            height: MediaQuery.of(context).size.height * 0.65,
                            width: double.infinity,
                          ),
                        ),
                        editorStyle: EditorStyle.mobile(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 24, vertical: 32),
                          cursorColor: Colors.orangeAccent,
                          selectionColor: Colors.orangeAccent.withValues(alpha: 0.2),
                          textStyleConfiguration: TextStyleConfiguration(
                            text: GoogleFonts.merriweather(
                                fontSize: 18,
                                height: 1.8,
                                color: isDark
                                    ? Colors.white.withValues(alpha: 0.9)
                                    : Colors.black87),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // 3. Toolbar & Info (Frosted Glass Floating Dock)
            ClipRRect(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
                child: Container(
                  decoration: BoxDecoration(
                    color: isDark
                        ? const Color(0xFF13141F).withValues(alpha: 0.85)
                        : Colors.white.withValues(alpha: 0.88),
                    border: Border(
                        top: BorderSide(
                            color: isDark
                                ? Colors.white.withValues(alpha: 0.12)
                                : Colors.black.withValues(alpha: 0.06),
                            width: 1.0)),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: isDark ? 0.35 : 0.08),
                        blurRadius: 16,
                        offset: const Offset(0, -4),
                      ),
                    ],
                  ),
                  child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  MobileToolbar(
                    editorState: _editorState!,
                    toolbarItems: [
                      textDecorationMobileToolbarItem,
                      listMobileToolbarItem,
                      linkMobileToolbarItem,
                      quoteMobileToolbarItem,
                      codeMobileToolbarItem,
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            _voiceNoteIcon(),
                            const SizedBox(width: 12),
                            _pollIcon(),
                            if (widget.isEditing && widget.chapterId != null) ...[
                              const SizedBox(width: 12),
                              _extraActionIcon(
                                  Icons.history_rounded, _openVersionHistory),
                            ],
                            const SizedBox(width: 12),
                            _extraActionIcon(
                              Icons.auto_awesome_rounded,
                              _showChapterSummaryModal,
                              color: Colors.purpleAccent,
                            ),
                            const SizedBox(width: 12),
                            _extraActionIcon(Icons.fullscreen_rounded,
                                () => setState(() => _isZenMode = !_isZenMode)),
                          ],
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                              color: Colors.orangeAccent.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(8)),
                          child: Text(l10n.wordCount(_wordCount),
                              style: GoogleFonts.robotoMono(
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.orangeAccent)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
          ],
        ),
      ),
    );
  }

  // --- Version history ---
  Future<void> _openVersionHistory() async {
    if (widget.storyId == null ||
        widget.chapterId == null ||
        _editorState == null) {
      return;
    }
    FocusScope.of(context).unfocus();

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
    if (_isCoAuthorRole) {
      newState.updateToggledStyle(AppFlowyRichTextKeys.textColor, "#2196F3");
    }

    _editorSubscription?.cancel();
    _editorSubscription = newState.transactionStream.listen((event) {
      _updateWordCount();
      if (!_isApplyingRemoteChange &&
          widget.isEditing &&
          widget.chapterId != null) {
        _scheduleSync();
      }
    });

    setState(() {
      _editorState = newState;
      _titleController.text = version.title;
      _restoredFromVersion = true;
    });
    _updateWordCount();
    _saveDraft();

    final l10n = AppLocalizations.of(context)!;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(l10n.versionRestoredSnackbar),
    ));
  }

  // --- Chapter AI/Smart Summarizer ---
  void _showChapterSummaryModal() {
    if (_editorState == null) return;
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final content = jsonEncode(_editorState!.document.toJson());

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1E1E24) : Colors.white,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: FutureBuilder<ChapterSummaryResult>(
          future: ChapterSummaryService.instance.summarizeChapter(
            storyId: widget.storyId ?? 'temp',
            chapterId: widget.chapterId ?? 'temp',
            content: content,
          ),
          builder: (context, snap) {
            if (snap.connectionState != ConnectionState.done) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(height: 16),
                  const CircularProgressIndicator(color: Colors.purpleAccent),
                  const SizedBox(height: 20),
                  Text(
                    l10n.summarizingChapter,
                    style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.localAiAnalyzing,
                    style: GoogleFonts.outfit(fontSize: 12, color: Colors.grey),
                  ),
                  const SizedBox(height: 24),
                ],
              );
            }

            final res = snap.data;
            final isAi = res?.isAiGenerated == true;
            final summary = res?.summary.isNotEmpty == true ? res!.summary : l10n.summaryFailed;

            return Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      isAi ? Icons.auto_awesome : Icons.menu_book_rounded,
                      color: isAi ? Colors.purpleAccent : Colors.orange,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      isAi ? l10n.chapterSummaryAiTitle : l10n.chapterSummaryTitle,
                      style: GoogleFonts.outfit(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Spacer(),
                    IconButton(
                      icon: const Icon(Icons.close_rounded),
                      onPressed: () => Navigator.pop(ctx),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.black.withValues(alpha: 0.03),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: isAi
                          ? Colors.purpleAccent.withValues(alpha: 0.3)
                          : Colors.grey.withValues(alpha: 0.2),
                    ),
                  ),
                  child: SelectableText(
                    summary,
                    style: GoogleFonts.merriweather(
                      fontSize: 14,
                      height: 1.6,
                      color: isDark ? Colors.white70 : Colors.black87,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Clipboard.setData(ClipboardData(text: summary));
                      Navigator.pop(ctx);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(l10n.summaryCopied)),
                      );
                    },
                    icon: const Icon(Icons.copy_rounded, size: 16),
                    label: Text(l10n.copySummary),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.purpleAccent,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _voiceNoteIcon() {
    return _extraActionIcon(
      _isRecording
          ? Icons.stop_circle_rounded
          : (_authorVoiceNotePath != null || _existingVoiceNoteUrl != null
              ? Icons.mic_rounded
              : Icons.mic_none_rounded),
      () => _handleVoiceNotePress(),
      color: _isRecording
          ? Colors.red
          : (_authorVoiceNotePath != null || _existingVoiceNoteUrl != null
              ? Colors.orange
              : null),
    );
  }

  void _handleVoiceNotePress() {
      final l10n = AppLocalizations.of(context)!;
    if (_authorVoiceNotePath != null || _existingVoiceNoteUrl != null) {
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Text(l10n.voiceNote),
          content: Text(l10n.voiceNoteManagementDesc),
          actions: [
            TextButton(
                onPressed: () {
                  _deleteVoiceNote();
                  Navigator.pop(ctx);
                },
                child: Text(l10n.delete,
                    style: const TextStyle(color: Colors.red))),
            TextButton(
                onPressed: () => Navigator.pop(ctx), child: Text(l10n.close)),
          ],
        ),
      );
    } else {
      _toggleRecording();
    }
  }

  Widget _pollIcon() {
    return InkWell(
      onTap: _showPollSettingsModal,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: _hasPoll
              ? const Color(0xFF7C4DFF).withValues(alpha: 0.18)
              : Colors.grey.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(8),
          border: _hasPoll
              ? Border.all(color: const Color(0xFF7C4DFF).withValues(alpha: 0.4))
              : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.how_to_vote_rounded,
              size: 20,
              color: _hasPoll ? const Color(0xFF7C4DFF) : Colors.grey,
            ),
            if (_hasPoll) ...[
              const SizedBox(width: 4),
              Container(
                width: 6,
                height: 6,
                decoration: const BoxDecoration(
                  color: Color(0xFF7C4DFF),
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _extraActionIcon(IconData icon, VoidCallback onTap, {Color? color}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
            color: (color ?? Colors.grey).withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(8)),
        child: Icon(icon, size: 20, color: color ?? Colors.grey),
      ),
    );
  }

  Widget _headerActionBtn(IconData icon, String label, VoidCallback onTap,
      bool isDark, bool isPrimary) {
    return ElevatedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 16),
      label: label.isEmpty ? const SizedBox.shrink() : Text(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: isPrimary
            ? Colors.orange
            : (isDark
                ? Colors.white.withValues(alpha: 0.05)
                : Colors.black.withValues(alpha: 0.03)),
        foregroundColor: isPrimary
            ? Colors.white
            : (isDark ? Colors.white70 : Colors.black87),
        elevation: 0,
        minimumSize: label.isEmpty ? const Size(44, 44) : const Size(44, 44),
        padding: EdgeInsets.symmetric(horizontal: label.isEmpty ? 0 : 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        textStyle:
            GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 13),
      ),
    );
  }

  // --- Auto-Save & Draft Logic ---
  void _startAutoSave() {
    _autoSaveTimer?.cancel();
    _autoSaveTimer = Timer.periodic(const Duration(seconds: 30), (timer) {
      if (mounted && _editorState != null) {
        _saveDraft();
      }
    });
  }

  Future<void> _saveDraft() async {
    if (widget.storyId == null || _editorState == null || _isDraftDeleted) {
      return;
    }
    try {
      final content = jsonEncode(_editorState!.document.toJson());
      final data = {
        'title': _titleController.text,
        'content': content,
        'updatedAt': DateTime.now().millisecondsSinceEpoch,
      };
      await HiveCacheService.saveChapterDraft(
          widget.storyId!, widget.chapterId, data);
    } catch (e) {
      debugPrint("Auto-save error: $e");
    }
  }

  Future<void> _checkForDraft() async {
      final l10n = AppLocalizations.of(context)!;
    if (widget.storyId == null) return;

    final draft = await HiveCacheService.getChapterDraft(
        widget.storyId!, widget.chapterId);
    if (draft == null || !mounted) return;

    // If new chapter (empty), load draft automatically
    if (!widget.isEditing && _titleController.text.isEmpty) {
      _loadDraft(draft);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text(l10n.draftAutoLoaded),
          duration: const Duration(seconds: 2)));
      return;
    }

    // Otherwise show non-intrusive SnackBar
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(l10n.draftFound),
        duration: const Duration(seconds: 5),
        action: SnackBarAction(
          label: l10n.yesLoad,
          onPressed: () => _loadDraft(draft),
        ),
      ),
    );
  }

  void _loadDraft(Map<String, dynamic> draft) {
    if (!mounted) return;
    setState(() {
      _titleController.text = draft['title'] ?? "";
      final content = draft['content'];
      if (content != null) {
        try {
          final doc = Document.fromJson(jsonDecode(content));
          _editorState = EditorState(document: doc);
        } catch (e) {
          debugPrint("Draft load error: $e");
        }
      }
    });
  }
}
