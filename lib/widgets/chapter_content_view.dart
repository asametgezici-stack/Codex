import 'dart:async';
import 'dart:convert';
import 'package:appflowy_editor/appflowy_editor.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_tts/flutter_tts.dart';
import '../services/edge_tts_service.dart';

// Note: This is a refactored widget from ReadingScreen.
// It contains the core UI for displaying chapter content and handling user interactions.
// Navigation, chapter locking, and ad logic have been removed.

class ChapterContentView extends ConsumerStatefulWidget {
  final String storyId;
  final String chapterId;
  final dynamic chapterContent;
  final String authorId;
  final String storyTitle;
  final String authorName;

  const ChapterContentView({
    super.key,
    required this.storyId,
    required this.chapterId,
    required this.chapterContent,
    required this.authorId,
    required this.storyTitle,
    required this.authorName,
  });

  @override
  ConsumerState<ChapterContentView> createState() => _ChapterContentViewState();
}

class _ChapterContentViewState extends ConsumerState<ChapterContentView> {
  late EditorState _editorState;
  final FocusNode _focusNode = FocusNode();

  double _fontSize = 18.0;
  Color _bgColor = const Color(0xFFFDFBF7);
  Color _textColor = Colors.black87;
  String _fontFamily = 'Roboto';

  final List<String> _fontOptions = [
    'Roboto',
    'Cormorant Garamond',
    'Lora',
    'Lato',
    'Montserrat',
    'Merriweather',
  ];

  final EdgeTtsService _flutterTts = EdgeTtsService();
  bool _isSpeaking = false;
  bool _isPaused = false;
  double _speechRate = 1.0;
  List<dynamic> _ttsVoices = [];
  String? _selectedVoice;

  bool _isLiked = false;
  final TextEditingController _commentController = TextEditingController();
  String get currentUserId => FirebaseAuth.instance.currentUser?.uid ?? "";

  @override
  void initState() {
    super.initState();
    _initAppFlowyController();
    _initTts();
    _checkIfLiked();
  }

  @override
  void dispose() {
    _flutterTts.dispose();
    _commentController.dispose();
    _editorState.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _initAppFlowyController() {
    try {
      String contentStr = widget.chapterContent.toString();
      if (contentStr.trim().startsWith('{')) {
        Map<String, dynamic> jsonContent = jsonDecode(contentStr);
        _editorState = EditorState(document: Document.fromJson(jsonContent));
      } else {
        _editorState = EditorState.blank();
        final transaction = _editorState.transaction;
        transaction.insertText(_editorState.document.root.children.first, 0, contentStr);
        _editorState.apply(transaction);
      }
    } catch (e) {
      _editorState = EditorState.blank();
    }
    if (mounted) setState(() {});
  }

  void _initTts() {
    _flutterTts.setSpeechRate(_speechRate);

    _ttsVoices = _flutterTts.voices;
    _selectedVoice = _flutterTts.selectedVoice;

    _flutterTts.setHandlers(
      onSpeaking: (isSpeaking) {
        if (mounted) setState(() => _isSpeaking = isSpeaking);
      },
      onPaused: (isPaused) {
        if (mounted) setState(() => _isPaused = isPaused);
      },
      onProgress: (progress) {
        // Here we could update UI progress
      }
    );
  }

  Future<void> _speak() async {
    if (_isPaused) {
      await _flutterTts.resume();
    } else {
      String textToSpeak = _editorState.document.root.children
          .map((node) => node.delta?.toPlainText() ?? '')
          .join('\n');
      if (textToSpeak.isEmpty) return;
      await _flutterTts.speak(textToSpeak);
    }
  }

  Future<void> _pause() async {
    await _flutterTts.pause();
  }

  Future<void> _stop() async {
    await _flutterTts.stop();
  }

  void _checkIfLiked() async {
    if (currentUserId.isEmpty) return;
    final doc = await FirebaseFirestore.instance
        .collection('stories')
        .doc(widget.storyId)
        .collection('chapters')
        .doc(widget.chapterId)
        .collection('chapter_likes')
        .doc(currentUserId)
        .get();
    if (mounted) setState(() => _isLiked = doc.exists);
  }

  void _toggleLike() async {
    if (currentUserId.isEmpty) return;
    if (!mounted) return;
    
    setState(() => _isLiked = !_isLiked);

    final storyRef = FirebaseFirestore.instance.collection('stories').doc(widget.storyId);
    final chapterRef = storyRef.collection('chapters').doc(widget.chapterId);
    final likeRef = chapterRef.collection('chapter_likes').doc(currentUserId);

    final batch = FirebaseFirestore.instance.batch();

    if (_isLiked) {
      batch.set(likeRef, {'timestamp': FieldValue.serverTimestamp()});
      batch.update(chapterRef, {'likes': FieldValue.increment(1)});
      batch.update(storyRef, {'stats.likes': FieldValue.increment(1)});
    } else {
      batch.delete(likeRef);
      batch.update(chapterRef, {'likes': FieldValue.increment(-1)});
      batch.update(storyRef, {'stats.likes': FieldValue.increment(-1)});
    }
    await batch.commit();
  }
  
  void _showCommentsSheet() {
     // This functionality will be implemented later
  }

  void _showAppearanceSettings() {
    final l10n = AppLocalizations.of(context)!;
    showModalBottomSheet(
      context: context,
      backgroundColor: _bgColor,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (context, setModalState) => ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.8,
          ),
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.appearanceSettings, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20, color: _textColor)),
                  const SizedBox(height: 24),

                  // Theme
                  Text(l10n.theme, style: TextStyle(color: _textColor.withOpacity(0.7))),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildThemeCircle(const Color(0xFFFDFBF7), Colors.black87, l10n.dayTheme, setModalState),
                      _buildThemeCircle(const Color(0xFFF4ECD8), const Color(0xFF5B4636), l10n.sepiaTheme, setModalState),
                      _buildThemeCircle(const Color(0xFF121212), Colors.grey[300]!, l10n.nightTheme, setModalState),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Font Size
                  Text(l10n.fontSize, style: TextStyle(color: _textColor.withOpacity(0.7))),
                  Slider(
                    value: _fontSize,
                    min: 12,
                    max: 30,
                    divisions: 18,
                    label: _fontSize.round().toString(),
                    activeColor: Colors.orange,
                    inactiveColor: Colors.orange.withOpacity(0.3),
                    onChanged: (val) {
                      setModalState(() => _fontSize = val);
                      setState(() {});
                    },
                  ),
                  const SizedBox(height: 16),

                  // Font Family
                  Text(l10n.fontType, style: TextStyle(color: _textColor.withOpacity(0.7))),
                  const SizedBox(height: 10),
                  DropdownButtonFormField<String>(
                    initialValue: _fontFamily,
                    dropdownColor: _bgColor,
                    style: TextStyle(color: _textColor),
                    decoration: InputDecoration(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: _textColor.withOpacity(0.3))),
                      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: _textColor.withOpacity(0.3))),
                    ),
                    items: _fontOptions.map((String value) => DropdownMenuItem<String>(value: value, child: Text(value, style: TextStyle(fontFamily: value)))).toList(),
                    onChanged: (newValue) {
                      if (newValue != null) {
                        setModalState(() => _fontFamily = newValue);
                        setState(() {});
                      }
                    },
                  ),
                  const SizedBox(height: 24),
                  const Divider(),
                  const SizedBox(height: 16),
                  
                  // TTS Settings
                  Text(l10n.tutorialReadingTtsTitle, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: _textColor)),
                  const SizedBox(height: 16),
                  
                  if (_ttsVoices.isNotEmpty) ...[
                     Text("Ses", style: TextStyle(color: _textColor.withOpacity(0.7))),
                    DropdownButtonFormField<String>(
                      initialValue: _selectedVoice,
                      dropdownColor: _bgColor,
                      style: TextStyle(color: _textColor),
                      decoration: InputDecoration(
                         contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                         border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: _textColor.withOpacity(0.3))),
                         enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: _textColor.withOpacity(0.3))),
                      ),
                      items: _ttsVoices.map((voice) {
                        final voiceName = voice['name'] as String;
                        final displayName = voice['label'] as String;
                        return DropdownMenuItem<String>(value: voiceName, child: Text(displayName));
                      }).toList(),
                      onChanged: (newValue) {
                        if (newValue != null) {
                          setModalState(() => _selectedVoice = newValue);
                          _flutterTts.setVoice(_selectedVoice!);
                          setState(() {});
                        }
                      },
                    ),
                    const SizedBox(height: 20),
                  ],

                  Text(l10n.okumaHizi, style: TextStyle(color: _textColor.withOpacity(0.7))),
                  Slider(
                    value: _speechRate,
                    min: 0.1,
                    max: 1.0,
                    divisions: 9,
                    label: _speechRate.toStringAsFixed(1),
                    activeColor: Colors.orange,
                    inactiveColor: Colors.orange.withOpacity(0.3),
                    onChanged: (val) {
                      setModalState(() => _speechRate = val);
                      _flutterTts.setSpeechRate(val);
                      setState(() {});
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

   Widget _buildThemeCircle(Color bg, Color text, String label, StateSetter setModalState) {
    bool isSelected = _bgColor == bg;
    return GestureDetector(
      onTap: () {
        setModalState(() { _bgColor = bg; _textColor = text; });
        setState((){});
      },
      child: Column(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: bg,
              shape: BoxShape.circle,
              border: Border.all(color: isSelected ? Colors.orange : Colors.grey.withOpacity(0.5), width: isSelected ? 3 : 1.5),
            ),
            child: Center(child: Text("Aa", style: TextStyle(color: text, fontSize: 18, fontWeight: FontWeight.bold))),
          ),
          const SizedBox(height: 8),
          Text(label, style: TextStyle(fontSize: 12, color: _textColor.withOpacity(0.8))),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgColor,
      appBar: AppBar(
        backgroundColor: _bgColor,
        elevation: 0,
        title: Text(widget.storyTitle, style: TextStyle(color: _textColor, fontSize: 16)),
        actions: [
          if (_isSpeaking || _isPaused) IconButton(icon: Icon(Icons.stop, color: _textColor), onPressed: _stop),
          IconButton(
            icon: Icon(_isSpeaking ? Icons.pause_circle_filled : (_isPaused ? Icons.play_circle_filled : Icons.volume_up), color: _textColor),
            onPressed: () => _isSpeaking ? _pause() : _speak(),
          ),
          IconButton(icon: Icon(Icons.settings, color: _textColor), onPressed: _showAppearanceSettings),
        ],
      ),
      body: AppFlowyEditor(
        editorState: _editorState,
        editable: false,
        editorStyle: EditorStyle.mobile(
          textStyleConfiguration: TextStyleConfiguration(
            text: TextStyle(fontSize: _fontSize, fontFamily: _fontFamily, color: _textColor, height: 1.6),
          ),
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 100),
          selectionColor: Colors.orangeAccent.withOpacity(0.3),
          cursorColor: Colors.orange,
        ),
      ),
      bottomNavigationBar: _buildBottomBar(),
    );
  }

  Widget _buildBottomBar() {
    return StreamBuilder<DocumentSnapshot>(
      stream: FirebaseFirestore.instance.collection('stories').doc(widget.storyId).collection('chapters').doc(widget.chapterId).snapshots(),
      builder: (context, snapshot) {
        int likesCount = 0;
        int commentsCount = 0;
        if (snapshot.hasData && snapshot.data!.exists) {
          final data = snapshot.data!.data() as Map<String, dynamic>;
          likesCount = data['likes'] ?? 0;
          commentsCount = data['comments'] ?? 0;
        }
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          decoration: BoxDecoration(
            color: _bgColor,
            border: Border(top: BorderSide(color: _textColor.withOpacity(0.1))),
          ),
          child: SafeArea(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                InkWell(
                  onTap: _toggleLike,
                  child: Row(
                    children: [
                      Icon(_isLiked ? Icons.favorite : Icons.favorite_border, color: _isLiked ? Colors.red : _textColor, size: 24),
                      const SizedBox(width: 8),
                      Text("$likesCount", style: TextStyle(color: _textColor, fontSize: 14)),
                    ],
                  ),
                ),
                InkWell(
                  onTap: _showCommentsSheet,
                  child: Row(
                    children: [
                      Icon(Icons.chat_bubble_outline, color: _textColor, size: 24),
                      const SizedBox(width: 8),
                      Text("$commentsCount", style: TextStyle(color: _textColor, fontSize: 14)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
