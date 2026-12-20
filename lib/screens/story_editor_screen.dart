import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:appflowy_editor/appflowy_editor.dart';
import 'dart:convert';
import 'dart:async';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:codex_app/services/voice_note_service.dart';
import 'package:codex_app/services/content_moderation_service.dart';
import 'package:permission_handler/permission_handler.dart';
import '../theme/mobile_folio_theme.dart';
import '../widgets/common/codex_cached_image.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';
import '../widgets/skeleton/skeleton_loaders.dart';
import '../services/hive_cache_service.dart';
import '../utils/co_author_helper.dart';
import '../services/chapter_version_service.dart';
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
  int _recordingSeconds = 0;
  Timer? _recordingTimer;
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

    if (trimmed.startsWith('{') &&
        (trimmed.contains('"document"') || trimmed.contains('"type"'))) {
      try {
        final decoded = jsonDecode(trimmed);
        if (decoded is Map<String, dynamic> &&
            decoded.containsKey('document')) {
          final doc = decoded['document'];
          if (doc is Map<String, dynamic> && doc['children'] is List) {
            final List<dynamic> oldChildren = doc['children'];
            final List<Map<String, dynamic>> normalizedChildren = [];

            for (final child in oldChildren) {
              if (child is Map<String, dynamic> &&
                  child['type'] == 'paragraph') {
                final delta = child['data']?['delta'];
                if (delta is List && delta.isNotEmpty) {
                  final fullText = delta
                      .map((d) =>
                          d is Map ? (d['insert']?.toString() ?? '') : '')
                      .join();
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
                        "delta": [
                          {"insert": ""}
                        ]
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
                    "delta": [
                      {"insert": ""}
                    ]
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

    // Automatically apply author's deterministic color on co-authored stories
    if (CoAuthorHelper.isCoAuthored(widget.storyData) &&
        _editorState != null &&
        currentUserId != null) {
      final assignedHex =
          CoAuthorHelper.getAuthorColorHex(currentUserId!, widget.storyData);
      _editorState!
          .updateToggledStyle(AppFlowyRichTextKeys.textColor, assignedHex);
    }

    _editorSubscription?.cancel();
    _editorSubscription = _editorState?.transactionStream.listen((event) {
      _updateWordCount();
      // Billing shield: only push 1.5s real-time Firestore sync on co-authored stories!
      // Solo stories save cleanly via local draft + explicit Save button (cuts ~95% write bill).
      if (!_isApplyingRemoteChange &&
          widget.isEditing &&
          widget.chapterId != null &&
          CoAuthorHelper.isCoAuthored(widget.storyData)) {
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
      final prevWords = (widget.chapterData['wordCount'] as num?)?.toInt() ?? 0;
      final wordDelta = widget.isEditing ? (_wordCount - prevWords) : _wordCount;
      if (wordDelta == 0) return;
      final now = DateTime.now();
      final dateKey =
          '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
      await FirebaseFunctions.instanceFor(region: 'us-central1')
          .httpsCallable('recordWritingProgress')
          .call({
        'storyId': widget.storyId ?? '',
        'chapterId': widget.chapterId ?? '',
        'wordDelta': wordDelta,
        'dateKey': dateKey,
      });
    } catch (e) {
      debugPrint("Writing progress sync warn: $e");
    }
  }

  @override
  void dispose() {
    _saveDraft(); // Save on exit
    _editorFocusNode.dispose();
    _editorSubscription?.cancel();
    _autoSaveTimer?.cancel();
    _wordCountTimer?.cancel();
    _recordingTimer?.cancel();
    _syncTimer?.cancel();
    _docSubscription?.cancel();
    _voiceNoteService.dispose();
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
      _editorSubscription?.cancel();
      _editorState?.dispose();
      _editorState = EditorState(document: doc);

      _editorSubscription = _editorState!.transactionStream.listen((event) {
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
      final prevContent = _lastSavedContent ?? '';
      _lastSavedContent = currentContent;

      final chapterRef = FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId)
          .collection('chapters')
          .doc(widget.chapterId);
      final bool isProtectedPaid =
          widget.chapterData['hasPrivateContent'] == true ||
              widget.chapterData['isPaidLocked'] == true;

      final prevAuthors = widget.chapterData['paragraphAuthors'] is List
          ? List<String>.from((widget.chapterData['paragraphAuthors'] as List)
              .map((e) => e.toString()))
          : <String>[];
      final computedAuthors = CoAuthorHelper.computeParagraphAuthors(
        prevParagraphs: CoAuthorHelper.extractParagraphTexts(prevContent),
        prevAuthors: prevAuthors,
        nextParagraphs: CoAuthorHelper.extractParagraphTexts(currentContent),
        editorUid: currentUserId ?? '',
        fallbackAuthorUid: (widget.chapterData['authorId'] ??
                widget.storyData['authorId'] ??
                '')
            .toString(),
      );
      widget.chapterData['paragraphAuthors'] = computedAuthors;

      if (isProtectedPaid) {
        await chapterRef.collection('private').doc('content').set({
          'content': currentContent,
          'paragraphAuthors': computedAuthors,
          'updatedAt': FieldValue.serverTimestamp(),
          'lastEditedBy': currentUserId,
        }, SetOptions(merge: true));
      } else {
        await chapterRef.update({
          'content': currentContent,
          'paragraphAuthors': computedAuthors,
          'updatedAt': FieldValue.serverTimestamp(),
          'lastEditedBy': currentUserId,
        });
      }
    } catch (e) {
      debugPrint("Sync error: $e");
    }
  }
  // ------------------------------------

  String _formatRecordingDuration(int seconds) {
    final m = (seconds ~/ 60).toString().padLeft(2, '0');
    final s = (seconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  Future<void> _toggleRecording() async {
    final l10n = AppLocalizations.of(context)!;
    if (_isRecording) {
      _recordingTimer?.cancel();
      _recordingTimer = null;
      final durationLabel = _formatRecordingDuration(_recordingSeconds);
      final path = await _voiceNoteService.stopRecording();
      if (!mounted) return;
      setState(() {
        _isRecording = false;
        if (path != null && path.isNotEmpty) {
          _authorVoiceNotePath = path;
        }
      });
      if (path != null && path.isNotEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${l10n.voiceNote} ($durationLabel)'),
            duration: const Duration(seconds: 2),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.voiceNoteUploadError),
            backgroundColor: Colors.redAccent,
          ),
        );
      }
    } else {
      await _voiceNoteService.stopPlayback();
      final success = await _voiceNoteService.startRecording();
      if (!mounted) return;
      if (success) {
        setState(() {
          _isRecording = true;
          _recordingSeconds = 0;
        });
        _recordingTimer?.cancel();
        _recordingTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
          if (!mounted || !_isRecording) {
            timer.cancel();
            return;
          }
          setState(() => _recordingSeconds++);
          if (_recordingSeconds >= 180) {
            _toggleRecording();
          }
        });
      } else {
        final permanentlyDenied = _voiceNoteService.permissionPermanentlyDenied;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              permanentlyDenied
                  ? l10n.webMicPermissionDenied
                  : l10n.micPermissionRequired,
            ),
            backgroundColor: Colors.redAccent,
            action: permanentlyDenied
                ? SnackBarAction(
                    label: l10n.webSettings,
                    textColor: Colors.white,
                    onPressed: () => openAppSettings(),
                  )
                : null,
          ),
        );
      }
    }
  }

  void _deleteVoiceNote() {
    _voiceNoteService.stopPlayback();
    setState(() {
      _authorVoiceNotePath = null;
      _existingVoiceNoteUrl = null;
    });
  }

  void _saveAndExit(String status,
      [DateTime? publishAt, bool isPublishing = false]) async {
    if (!mounted || _editorState == null) return;
    if (_isRecording) {
      _recordingTimer?.cancel();
      _recordingTimer = null;
      final recordedPath = await _voiceNoteService.stopRecording();
      if (mounted) {
        setState(() {
          _isRecording = false;
          if (recordedPath != null && recordedPath.isNotEmpty) {
            _authorVoiceNotePath = recordedPath;
          }
        });
      }
    }
    await _voiceNoteService.stopPlayback();
    if (!mounted) return;

    final l10n = AppLocalizations.of(context)!;
    final contentJsonString = jsonEncode(_editorState!.document.toJson());
    var resolvedStatus = status;
    var resolvedIsPublishing = isPublishing;
    if (isPublishing &&
        !ContentModerationService.isMatureStory(widget.storyData) &&
        ContentModerationService.containsAdultLanguage([
          _titleController.text,
          ContentModerationService.richTextToPlainText(contentJsonString),
        ])) {
      final saveAsDraft = await showDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: Text(l10n.adultContentWarning),
          content: Text(l10n.storyContentNeedsReview),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: Text(l10n.cancel),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: Text(l10n.save),
            ),
          ],
        ),
      );
      if (!mounted || saveAsDraft != true) return;
      resolvedStatus = l10n.draft;
      resolvedIsPublishing = false;
    }

    setState(() => _isSaving = true);

    await _updateWriterBadgeStats();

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
      "status": resolvedStatus,
      "isPublishing": resolvedIsPublishing,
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
      builder: (ctx) {
        final t = ctx.folio;
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(ctx).viewInsets.bottom,
          ),
          child: Container(
            decoration: BoxDecoration(
              color: t.surfaceCard,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(FolioMetrics.outerRadius),
              ),
              border: Border.all(
                color: t.borderSubtle,
                width: FolioMetrics.hairline,
              ),
            ),
            padding: EdgeInsets.fromLTRB(
                22, 14, 22, MediaQuery.of(context).padding.bottom + 24),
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
                        color: t.inkMuted.withValues(alpha: 0.35),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  FolioMonoBadge(
                    label: folioUpper(context, l10n.publishingOptions),
                    backgroundColor: t.signalCoral.withValues(alpha: 0.12),
                    textColor: t.signalCoral,
                    borderColor: t.signalCoral.withValues(alpha: 0.3),
                    fontSize: 12.5,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 5,
                    ),
                  ),
                  const SizedBox(height: 18),
                  if (widget.isEditing) ...[
                    _buildOptionTile(
                      icon: Icons.check_circle_rounded,
                      color: t.statusSuccess,
                      title: l10n.update,
                      subtitle: l10n.updateChapterAndPollDesc,
                      onTap: () {
                        final currentStatus =
                            (widget.chapterData['status'] ?? l10n.published)
                                .toString();
                        final isCurrentlyPublished =
                            currentStatus.toLowerCase() ==
                                    l10n.published.toLowerCase() ||
                                currentStatus.toLowerCase() == 'published';
                        Navigator.pop(ctx);
                        if (mounted) {
                          _saveAndExit(
                              currentStatus, null, isCurrentlyPublished);
                        }
                      },
                    ),
                    const SizedBox(height: 12),
                  ],
                  _buildOptionTile(
                    icon: Icons.rocket_launch_rounded,
                    color: t.signalCoral,
                    title: l10n.publishNow,
                    subtitle: l10n.publishNowDesc,
                    onTap: () {
                      Navigator.pop(ctx);
                      if (mounted) _saveAndExit(l10n.published, null, true);
                    },
                  ),
                  const SizedBox(height: 12),
                  _buildOptionTile(
                    icon: Icons.calendar_today_rounded,
                    color: t.petrolTeal,
                    title: l10n.schedulePublish,
                    subtitle: l10n.schedulePublishDesc,
                    onTap: () {
                      Navigator.pop(ctx);
                      _showScrollableDatePicker();
                    },
                  ),
                  if (_isUserSubscribedAuthor) ...[
                    const SizedBox(height: 14),
                    StatefulBuilder(builder: (context, setModalState) {
                      return FolioBentoCard(
                        borderRadius: FolioMetrics.midRadius,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 4),
                        child: SwitchListTile(
                          contentPadding: EdgeInsets.zero,
                          title: Text(
                            l10n.sadeceAbonelerIcin,
                            style: FolioTypography.body(
                              fontWeight: FontWeight.w700,
                              color: t.inkPrimary,
                            ),
                          ),
                          subtitle: Text(
                            l10n.buBolumuSadeceAbonelerinize,
                            style: FolioTypography.body(
                              fontSize: 12,
                              color: t.inkMuted,
                            ),
                          ),
                          value: _isPremiumOnly,
                          activeThumbColor: Colors.white,
                          activeTrackColor: t.signalCoral,
                          onChanged: (val) {
                            setState(() => _isPremiumOnly = val);
                            setModalState(() => _isPremiumOnly = val);
                          },
                        ),
                      );
                    }),
                  ],
                  const SizedBox(height: 14),
                  StatefulBuilder(builder: (context, setModalState) {
                    return FolioBentoCard(
                      borderRadius: FolioMetrics.midRadius,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 6),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SwitchListTile(
                            contentPadding: EdgeInsets.zero,
                            title: Text(
                              l10n.kararAnketiEkle,
                              style: FolioTypography.body(
                                fontWeight: FontWeight.w700,
                                color: t.inkPrimary,
                              ),
                            ),
                            subtitle: Text(
                              l10n.bolumSonunaOkuyucularinOy,
                              style: FolioTypography.body(
                                fontSize: 12,
                                color: t.inkMuted,
                              ),
                            ),
                            value: _hasPoll,
                            activeThumbColor: Colors.white,
                            activeTrackColor: t.signalCoral,
                            onChanged: (val) {
                              setState(() => _hasPoll = val);
                              setModalState(() => _hasPoll = val);
                            },
                          ),
                          if (_hasPoll) ...[
                            Divider(color: t.borderSubtle, height: 1),
                            const SizedBox(height: 12),
                            TextField(
                              controller: _pollQuestionController,
                              style: FolioTypography.body(color: t.inkPrimary),
                              decoration: InputDecoration(
                                labelText: l10n.kararSorusu,
                                labelStyle:
                                    FolioTypography.mono(color: t.signalCoral),
                                hintText: l10n.kararSorusuOrnek,
                                hintStyle:
                                    FolioTypography.body(color: t.inkMuted),
                                focusedBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(color: t.signalCoral),
                                ),
                              ),
                            ),
                            const SizedBox(height: 14),
                            Text(
                              folioUpper(context, l10n.options),
                              style: FolioTypography.mono(
                                fontSize: 11,
                                color: t.inkMuted,
                              ),
                            ),
                            const SizedBox(height: 6),
                            ...List.generate(_pollOptionControllers.length,
                                (idx) {
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 8.0),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: TextField(
                                        controller: _pollOptionControllers[idx],
                                        style: FolioTypography.body(
                                            color: t.inkPrimary),
                                        decoration: InputDecoration(
                                          labelText:
                                              '${idx + 1}. ${l10n.options}',
                                          labelStyle: FolioTypography.body(
                                              color: t.inkSecondary),
                                          focusedBorder: UnderlineInputBorder(
                                            borderSide: BorderSide(
                                                color: t.signalCoral),
                                          ),
                                        ),
                                      ),
                                    ),
                                    if (_pollOptionControllers.length > 2)
                                      IconButton(
                                        icon: Icon(Icons.remove_circle_outline,
                                            color: t.statusDanger),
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
                                icon: Icon(Icons.add_rounded,
                                    color: t.signalCoral),
                                label: Text(
                                  l10n.addOption,
                                  style: FolioTypography.body(
                                    color: t.signalCoral,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                onPressed: () {
                                  _pollOptionControllers
                                      .add(TextEditingController());
                                  setModalState(() {});
                                },
                              ),
                          ],
                        ],
                      ),
                    );
                  }),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void _showPollSettingsModal() {
    final l10n = AppLocalizations.of(context)!;
    FocusScope.of(context).unfocus();
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (ctx) {
        final t = ctx.folio;
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(ctx).viewInsets.bottom,
          ),
          child: Container(
            decoration: BoxDecoration(
              color: t.surfaceCard,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(FolioMetrics.outerRadius),
              ),
              border: Border.all(
                color: t.borderSubtle,
                width: FolioMetrics.hairline,
              ),
            ),
            padding: EdgeInsets.fromLTRB(
                22, 14, 22, MediaQuery.of(context).padding.bottom + 24),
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
                          color: t.inkMuted.withValues(alpha: 0.35),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: t.petrolTeal.withValues(alpha: 0.14),
                            borderRadius:
                                BorderRadius.circular(FolioMetrics.midRadius),
                          ),
                          child: Icon(Icons.how_to_vote_rounded,
                              color: t.petrolTeal, size: 20),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            l10n.endOfChapterPollTitle,
                            style: FolioTypography.display(
                              fontSize: 19,
                              color: t.inkPrimary,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(
                        l10n.addEndOfChapterPoll,
                        style: FolioTypography.body(
                          fontWeight: FontWeight.w700,
                          color: t.inkPrimary,
                        ),
                      ),
                      subtitle: Text(
                        l10n.endOfChapterPollDesc,
                        style: FolioTypography.body(
                          fontSize: 12,
                          color: t.inkMuted,
                        ),
                      ),
                      value: _hasPoll,
                      activeThumbColor: Colors.white,
                      activeTrackColor: t.petrolTeal,
                      onChanged: (val) {
                        setState(() => _hasPoll = val);
                        setModalState(() => _hasPoll = val);
                      },
                    ),
                    if (_hasPoll) ...[
                      const SizedBox(height: 12),
                      TextField(
                        controller: _pollQuestionController,
                        style: FolioTypography.body(color: t.inkPrimary),
                        decoration: InputDecoration(
                          labelText: l10n.kararSorusu,
                          labelStyle: FolioTypography.mono(color: t.petrolTeal),
                          hintText: l10n.kararSorusuOrnek,
                          hintStyle: FolioTypography.body(color: t.inkMuted),
                          focusedBorder: UnderlineInputBorder(
                            borderSide: BorderSide(color: t.petrolTeal),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        folioUpper(context, l10n.options),
                        style: FolioTypography.mono(
                          fontSize: 11,
                          color: t.inkMuted,
                        ),
                      ),
                      const SizedBox(height: 8),
                      ...List.generate(_pollOptionControllers.length, (idx) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 8.0),
                          child: Row(
                            children: [
                              Container(
                                width: 26,
                                height: 26,
                                decoration: BoxDecoration(
                                  color: t.contrastBlock,
                                  borderRadius: BorderRadius.circular(
                                      FolioMetrics.innerRadius),
                                ),
                                child: Center(
                                  child: Text(
                                    idx == 0
                                        ? 'A'
                                        : idx == 1
                                            ? 'B'
                                            : idx == 2
                                                ? 'C'
                                                : 'D',
                                    style: FolioTypography.mono(
                                      fontSize: 11.5,
                                      color: t.contrastInk,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: TextField(
                                  controller: _pollOptionControllers[idx],
                                  style:
                                      FolioTypography.body(color: t.inkPrimary),
                                  decoration: InputDecoration(
                                    hintText: '${idx + 1}. ${l10n.options}',
                                    hintStyle:
                                        FolioTypography.body(color: t.inkMuted),
                                    focusedBorder: UnderlineInputBorder(
                                      borderSide:
                                          BorderSide(color: t.petrolTeal),
                                    ),
                                  ),
                                ),
                              ),
                              if (_pollOptionControllers.length > 2)
                                IconButton(
                                  icon: Icon(Icons.remove_circle_outline,
                                      color: t.statusDanger),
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
                          icon: Icon(Icons.add_rounded, color: t.petrolTeal),
                          label: Text(
                            l10n.addOption,
                            style: FolioTypography.body(
                              color: t.petrolTeal,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          onPressed: () {
                            _pollOptionControllers.add(TextEditingController());
                            setModalState(() {});
                          },
                        ),
                    ],
                    const SizedBox(height: 18),
                    FolioTactileButton(
                      label: l10n.ok,
                      variant: FolioButtonVariant.primaryCoral,
                      expanded: true,
                      onPressed: () => Navigator.pop(ctx),
                    ),
                  ],
                ),
              );
            }),
          ),
        );
      },
    );
  }

  Widget _buildOptionTile(
      {required IconData icon,
      required Color color,
      required String title,
      required String subtitle,
      required VoidCallback onTap}) {
    final t = context.folio;
    return FolioBentoCard(
      onTap: onTap,
      borderRadius: FolioMetrics.midRadius,
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(FolioMetrics.midRadius - 2),
              border: Border.all(
                color: color.withValues(alpha: 0.25),
                width: FolioMetrics.hairline,
              ),
            ),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: FolioTypography.display(
                    fontSize: 16,
                    color: t.inkPrimary,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  style: FolioTypography.body(
                    fontSize: 12.5,
                    color: t.inkSecondary,
                  ),
                ),
              ],
            ),
          ),
          Icon(Icons.arrow_forward_ios_rounded, size: 15, color: t.inkMuted),
        ],
      ),
    );
  }

  void _showScrollableDatePicker() {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;
    DateTime selectedDate = DateTime.now();
    showCupertinoModalPopup(
      context: context,
      builder: (_) => Container(
        height: 350,
        decoration: BoxDecoration(
          color: t.surfaceCard,
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(FolioMetrics.outerRadius),
          ),
          border: Border.all(
            color: t.borderSubtle,
            width: FolioMetrics.hairline,
          ),
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    child: Text(l10n.cancel,
                        style: FolioTypography.body(color: t.inkMuted)),
                    onPressed: () => Navigator.pop(context),
                  ),
                  Text(
                    l10n.selectDate,
                    style: FolioTypography.display(
                      fontSize: 16,
                      color: t.inkPrimary,
                    ),
                  ),
                  TextButton(
                    child: Text(
                      l10n.ok,
                      style: FolioTypography.body(
                        color: t.signalCoral,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                      if (mounted) {
                        _saveAndExit(l10n.published, selectedDate, true);
                      }
                    },
                  ),
                ],
              ),
            ),
            Divider(height: 1, color: t.borderSubtle),
            Expanded(
              child: CupertinoDatePicker(
                mode: CupertinoDatePickerMode.dateAndTime,
                initialDateTime: DateTime.now(),
                onDateTimeChanged: (val) => selectedDate = val,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final t = context.folio;

    if (_editorState == null) {
      return Scaffold(
        backgroundColor: t.bgCanvas,
        body: const SafeArea(
          child: Padding(
            padding: EdgeInsets.all(20),
            child: CommentListSkeleton(count: 5),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: t.bgCanvas,
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                // 1. Editorial Studio Header (hidden in Zen Mode)
                if (!_isZenMode)
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 14),
                    decoration: BoxDecoration(
                      color: t.surfaceCard,
                      border: Border(
                        bottom: BorderSide(
                          color: t.borderSubtle,
                          width: FolioMetrics.hairline,
                        ),
                      ),
                    ),
                    child: Row(
                      children: [
                        FolioIconButton(
                          icon: Icons.arrow_back_rounded,
                          size: 40,
                          onPressed: () => Navigator.pop(context),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              TextField(
                                controller: _titleController,
                                style: GoogleFonts.merriweather(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w900,
                                  color: t.inkPrimary,
                                ),
                                decoration: InputDecoration(
                                  hintText: l10n.chapterTitleLabel,
                                  isDense: true,
                                  contentPadding: EdgeInsets.zero,
                                  border: InputBorder.none,
                                  hintStyle: TextStyle(color: t.inkMuted),
                                ),
                              ),
                              const SizedBox(height: 5),
                              Row(
                                children: [
                                  FolioMonoBadge(
                                    label:
                                        '$_wordCount ${folioUpper(context, l10n.words)}',
                                    backgroundColor:
                                        t.signalCoral.withValues(alpha: 0.12),
                                    textColor: t.signalCoral,
                                    borderColor:
                                        t.signalCoral.withValues(alpha: 0.3),
                                    fontSize: 9.5,
                                  ),
                                  const SizedBox(width: 8),
                                  Icon(
                                    Icons.cloud_done_rounded,
                                    size: 13,
                                    color: t.statusSuccess,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    l10n.saved,
                                    style: FolioTypography.mono(
                                      fontSize: 10.5,
                                      color: t.inkMuted,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        if (_isSaving)
                          SizedBox(
                            width: 24,
                            height: 24,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: t.signalCoral,
                            ),
                          )
                        else ...[
                          _headerActionBtn(Icons.how_to_vote_rounded, "",
                              _showPollSettingsModal, _hasPoll),
                          const SizedBox(width: 6),
                          _headerActionBtn(Icons.save_outlined, "",
                              () => _saveAndExit(l10n.draft), false),
                          const SizedBox(width: 6),
                          _headerActionBtn(
                            Icons.rocket_launch_rounded,
                            widget.isEditing
                                ? l10n.update
                                : l10n.publishNow.replaceAll('Hemen ', ''),
                            _showPublishOptions,
                            true,
                          ),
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
                        const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                    decoration: BoxDecoration(
                      color: t.petrolTeal.withValues(alpha: 0.12),
                      border: Border(
                        bottom: BorderSide(
                          color: t.petrolTeal.withValues(alpha: 0.3),
                          width: FolioMetrics.hairline,
                        ),
                      ),
                    ),
                    child: Row(
                      children: [
                        CodexAvatar(
                          imageUrl: (_lastEditedUserCache!['profilePic'] ?? '')
                              .toString(),
                          name:
                              (_lastEditedUserCache!['name'] ?? '').toString(),
                          radius: 10,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            l10n.currentlyEditing(
                              _lastEditedUserCache!['name'] ??
                                  l10n.unnamedCoAuthor,
                            ),
                            style: FolioTypography.mono(
                              fontSize: 11.5,
                              color: t.petrolTeal,
                            ),
                          ),
                        ),
                        if (_isApplyingRemoteChange)
                          SizedBox(
                            width: 12,
                            height: 12,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: t.petrolTeal,
                            ),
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
                          maxWidth: (kIsWeb ||
                                  MediaQuery.of(context).size.width >= 900)
                              ? 960
                              : double.infinity,
                        ),
                        child: Container(
                          margin: (kIsWeb ||
                                  MediaQuery.of(context).size.width >= 900)
                              ? const EdgeInsets.symmetric(
                                  horizontal: 24, vertical: 16)
                              : EdgeInsets.zero,
                          decoration: (kIsWeb ||
                                  MediaQuery.of(context).size.width >= 900)
                              ? BoxDecoration(
                                  color: t.surfaceCard,
                                  borderRadius: BorderRadius.circular(
                                      FolioMetrics.outerRadius),
                                  border: Border.all(
                                    color: t.borderSubtle,
                                    width: FolioMetrics.hairline,
                                  ),
                                )
                              : null,
                          child: AppFlowyEditor(
                            editorState: _editorState!,
                            focusNode: _editorFocusNode,
                            footer: GestureDetector(
                              behavior: HitTestBehavior.opaque,
                              onTap: _focusEditorAtEnd,
                              child: SizedBox(
                                height:
                                    MediaQuery.of(context).size.height * 0.65,
                                width: double.infinity,
                              ),
                            ),
                            editorStyle: EditorStyle.mobile(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 24, vertical: 28),
                              cursorColor: t.signalCoral,
                              selectionColor:
                                  t.signalCoral.withValues(alpha: 0.2),
                              textStyleConfiguration: TextStyleConfiguration(
                                text: GoogleFonts.merriweather(
                                  fontSize: 18,
                                  height: 1.8,
                                  color: t.inkPrimary,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                // 3. Toolbar & Info (hidden in Zen Mode)
                if (!_isZenMode)
                  Container(
                    decoration: BoxDecoration(
                      color: t.surfaceCard,
                      border: Border(
                        top: BorderSide(
                          color: t.borderSubtle,
                          width: FolioMetrics.hairline,
                        ),
                      ),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (_isRecording)
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 8),
                            color: t.statusDanger.withValues(alpha: 0.12),
                            child: Row(
                              children: [
                                Icon(Icons.fiber_manual_record_rounded,
                                    color: t.statusDanger, size: 14),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    '${l10n.studioRecording} · ${_formatRecordingDuration(_recordingSeconds)}',
                                    style: FolioTypography.body(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w700,
                                      color: t.statusDanger,
                                    ),
                                  ),
                                ),
                                TextButton.icon(
                                  onPressed: _toggleRecording,
                                  style: TextButton.styleFrom(
                                    foregroundColor: t.statusDanger,
                                    visualDensity: VisualDensity.compact,
                                  ),
                                  icon: const Icon(Icons.stop_circle_rounded,
                                      size: 18),
                                  label: Text(l10n.studioStop),
                                ),
                              ],
                            ),
                          ),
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
                          padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  _voiceNoteIcon(),
                                  const SizedBox(width: 10),
                                  _pollIcon(),
                                  if (widget.isEditing &&
                                      widget.chapterId != null) ...[
                                    const SizedBox(width: 10),
                                    _extraActionIcon(Icons.history_rounded,
                                        _openVersionHistory),
                                  ],
                                  const SizedBox(width: 10),
                                  _extraActionIcon(
                                    Icons.fullscreen_rounded,
                                    () => setState(
                                        () => _isZenMode = !_isZenMode),
                                  ),
                                ],
                              ),
                              FolioMonoBadge(
                                label: folioUpper(context, l10n.wordCount(_wordCount)),
                                backgroundColor:
                                    t.signalCoral.withValues(alpha: 0.12),
                                textColor: t.signalCoral,
                                borderColor:
                                    t.signalCoral.withValues(alpha: 0.3),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
            if (_isZenMode)
              Positioned(
                right: 16,
                bottom: 16,
                child: FolioTactileButton(
                  label: l10n.storyEditorExitZen,
                  leadingIcon: Icons.fullscreen_exit_rounded,
                  variant: FolioButtonVariant.contrastSolid,
                  height: 42,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  onPressed: () => setState(() => _isZenMode = false),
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

  Widget _voiceNoteIcon() {
    final t = context.folio;
    return _extraActionIcon(
      _isRecording
          ? Icons.stop_circle_rounded
          : (_authorVoiceNotePath != null || _existingVoiceNoteUrl != null
              ? Icons.mic_rounded
              : Icons.mic_none_rounded),
      () => _handleVoiceNotePress(),
      color: _isRecording
          ? t.statusDanger
          : (_authorVoiceNotePath != null || _existingVoiceNoteUrl != null
              ? t.signalCoral
              : null),
    );
  }

  void _handleVoiceNotePress() {
    final l10n = AppLocalizations.of(context)!;
    if (_isRecording) {
      _toggleRecording();
      return;
    }
    final activeAudio = _authorVoiceNotePath ?? _existingVoiceNoteUrl;
    if (activeAudio != null && activeAudio.isNotEmpty) {
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(FolioMetrics.outerRadius),
          ),
          title: Text(l10n.authorVoiceNote),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.voiceNoteManagementDesc),
              const SizedBox(height: 14),
              ValueListenableBuilder<bool>(
                valueListenable: _voiceNoteService.isPlayingNotifier,
                builder: (_, isPlaying, __) => OutlinedButton.icon(
                  onPressed: () {
                    _voiceNoteService.playVoiceNote(
                      'editor_author_note_preview',
                      activeAudio,
                    );
                  },
                  icon: Icon(isPlaying
                      ? Icons.stop_rounded
                      : Icons.play_arrow_rounded),
                  label: Text(
                    isPlaying ? l10n.studioStop : l10n.reviewRecording,
                  ),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                _deleteVoiceNote();
                Navigator.pop(ctx);
                _toggleRecording();
              },
              child: Text(l10n.rerecord),
            ),
            TextButton(
              onPressed: () {
                _deleteVoiceNote();
                Navigator.pop(ctx);
              },
              child:
                  Text(l10n.delete, style: const TextStyle(color: Colors.red)),
            ),
            TextButton(
              onPressed: () {
                _voiceNoteService.stopPlayback();
                Navigator.pop(ctx);
              },
              child: Text(l10n.close),
            ),
          ],
        ),
      ).then((_) => _voiceNoteService.stopPlayback());
    } else {
      _toggleRecording();
    }
  }

  Widget _pollIcon() {
    final t = context.folio;
    return InkWell(
      onTap: _showPollSettingsModal,
      borderRadius: BorderRadius.circular(FolioMetrics.innerRadius + 2),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: _hasPoll
              ? t.petrolTeal.withValues(alpha: 0.14)
              : t.surfaceElevated,
          borderRadius: BorderRadius.circular(FolioMetrics.innerRadius + 2),
          border: Border.all(
            color:
                _hasPoll ? t.petrolTeal.withValues(alpha: 0.4) : t.borderSubtle,
            width: FolioMetrics.hairline,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.how_to_vote_rounded,
              size: 19,
              color: _hasPoll ? t.petrolTeal : t.inkMuted,
            ),
            if (_hasPoll) ...[
              const SizedBox(width: 4),
              Container(
                width: 6,
                height: 6,
                decoration: BoxDecoration(
                  color: t.signalCoral,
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
    final t = context.folio;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(FolioMetrics.innerRadius + 2),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color:
              color != null ? color.withValues(alpha: 0.12) : t.surfaceElevated,
          borderRadius: BorderRadius.circular(FolioMetrics.innerRadius + 2),
          border: Border.all(
            color:
                color != null ? color.withValues(alpha: 0.3) : t.borderSubtle,
            width: FolioMetrics.hairline,
          ),
        ),
        child: Icon(icon, size: 19, color: color ?? t.inkSecondary),
      ),
    );
  }

  Widget _headerActionBtn(
      IconData icon, String label, VoidCallback onTap, bool isPrimary) {
    final t = context.folio;
    if (label.isEmpty) {
      return FolioIconButton(
        icon: icon,
        size: 40,
        iconColor: isPrimary ? t.signalCoral : t.inkPrimary,
        backgroundColor: isPrimary
            ? t.signalCoral.withValues(alpha: 0.12)
            : t.surfaceElevated,
        borderColor:
            isPrimary ? t.signalCoral.withValues(alpha: 0.35) : t.borderSubtle,
        onPressed: onTap,
      );
    }
    return FolioTactileButton(
      label: label,
      leadingIcon: icon,
      variant: isPrimary
          ? FolioButtonVariant.primaryCoral
          : FolioButtonVariant.tonalSurface,
      height: 40,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      onPressed: onTap,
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
