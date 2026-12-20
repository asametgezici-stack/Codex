import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../theme/mobile_folio_theme.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';

class InteractiveNodeEditorScreen extends StatefulWidget {
  final String storyId;
  final DocumentSnapshot? nodeDoc;
  final bool? initialIsRoot;

  const InteractiveNodeEditorScreen({
    super.key,
    required this.storyId,
    this.nodeDoc,
    this.initialIsRoot,
  });

  @override
  State<InteractiveNodeEditorScreen> createState() =>
      _InteractiveNodeEditorScreenState();
}

class _InteractiveNodeEditorScreenState
    extends State<InteractiveNodeEditorScreen> {
  static const List<String> _choiceLetters = ['A', 'B', 'C', 'D'];

  AppLocalizations get l10n => AppLocalizations.of(context)!;

  final _titleController = TextEditingController();
  final _contentController = TextEditingController();

  bool _isRoot = false;
  bool _isEndNode = false;
  String _endingType = 'neutral'; // good | bad | secret | neutral
  List<Map<String, dynamic>> _options = [];
  bool _isSaving = false;
  int _wordCount = 0;

  List<QueryDocumentSnapshot> _allNodes = [];

  @override
  void initState() {
    super.initState();
    _contentController.addListener(_recountWords);
    _loadAllNodes();

    if (widget.nodeDoc != null) {
      final data = widget.nodeDoc!.data() as Map<String, dynamic>? ?? {};
      _titleController.text = (data['title'] ?? '').toString();
      _contentController.text = (data['content'] ?? '').toString();
      _isRoot = data['isRoot'] == true;
      _isEndNode = data['isEndNode'] == true;
      final rawTone = (data['endingType'] ?? 'neutral').toString();
      _endingType =
          ['good', 'bad', 'secret', 'neutral'].contains(rawTone)
              ? rawTone
              : 'neutral';

      if (data['options'] is List) {
        _options = (data['options'] as List)
            .whereType<Map>()
            .map((m) => Map<String, dynamic>.from(m))
            .take(4)
            .toList();
      }
      _recountWords();
    } else if (widget.initialIsRoot == true) {
      _isRoot = true;
    }
  }

  void _recountWords() {
    final text = _contentController.text.trim();
    final count = text.isEmpty ? 0 : text.split(RegExp(r'\s+')).length;
    if (count != _wordCount && mounted) {
      setState(() => _wordCount = count);
    }
  }

  @override
  void dispose() {
    _contentController.removeListener(_recountWords);
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  Future<void> _loadAllNodes() async {
    final qs = await FirebaseFirestore.instance
        .collection('stories')
        .doc(widget.storyId)
        .collection('chapters')
        .orderBy('createdAt', descending: false)
        .get();

    if (!mounted) return;
    setState(() {
      _allNodes = qs.docs;
      if (widget.nodeDoc == null &&
          widget.initialIsRoot == null &&
          _allNodes.isEmpty) {
        _isRoot = true;
      }
    });
  }

  Future<String?> _persistNode({bool closeOnSuccess = true}) async {
    final l10n = AppLocalizations.of(context)!;
    final cleanTitle = _titleController.text.trim();
    final cleanContent = _contentController.text.trim();

    if (cleanTitle.isEmpty || (closeOnSuccess && cleanContent.isEmpty)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.baslikVeIcerikBos)),
      );
      return null;
    }

    setState(() => _isSaving = true);
    try {
      final uid = FirebaseAuth.instance.currentUser?.uid ?? '';
      final words =
          cleanContent.isEmpty ? 0 : cleanContent.split(RegExp(r'\s+')).length;
      final cleanOptions = _isEndNode
          ? <Map<String, dynamic>>[]
          : _options
              .where((o) =>
                  (o['text'] ?? '').toString().trim().isNotEmpty ||
                  (o['targetNodeId'] ?? '').toString().trim().isNotEmpty)
              .map((o) => {
                    'id': (o['id'] ??
                            DateTime.now().millisecondsSinceEpoch.toString())
                        .toString(),
                    'text': (o['text'] ?? '').toString().trim(),
                    'targetNodeId':
                        (o['targetNodeId'] ?? '').toString().trim().isEmpty
                            ? null
                            : o['targetNodeId'].toString().trim(),
                  })
              .toList();

      final colRef = FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId)
          .collection('chapters');

      final effectiveIsRoot = _isEndNode ? false : _isRoot;
      final data = <String, dynamic>{
        'title': cleanTitle,
        'content': _contentController.text,
        'wordCount': words,
        'status': 'published',
        'isPublished': true,
        'isRoot': effectiveIsRoot,
        'isEndNode': _isEndNode,
        'endingType': _isEndNode ? _endingType : 'neutral',
        'options': cleanOptions,
        'updatedAt': FieldValue.serverTimestamp(),
      };

      String savedId;
      if (widget.nodeDoc == null) {
        data['index'] = _allNodes.length;
        data['authorId'] = uid;
        data['hasPrivateContent'] = false;
        data['isPaidLocked'] = false;
        data['views'] = 0;
        data['likes'] = 0;
        data['comments'] = 0;
        data['createdAt'] = FieldValue.serverTimestamp();
        data['publishedDate'] = FieldValue.serverTimestamp();
        final added = await colRef.add(data);
        savedId = added.id;

        await FirebaseFirestore.instance
            .collection('stories')
            .doc(widget.storyId)
            .update({
          'stats.chapters': FieldValue.increment(1),
          'updatedAt': FieldValue.serverTimestamp(),
        }).catchError((_) {});
      } else {
        savedId = widget.nodeDoc!.id;
        await widget.nodeDoc!.reference.update(data);
      }

      // Ensure only one scene is marked as Start (isRoot)
      if (effectiveIsRoot) {
        for (final n in _allNodes) {
          final nd = n.data() as Map<String, dynamic>? ?? {};
          if (n.id != savedId && nd['isRoot'] == true) {
            await n.reference.update({'isRoot': false}).catchError((_) {});
          }
        }
      }

      if (mounted && closeOnSuccess) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.dugumKaydedildi),
            backgroundColor: Colors.green,
          ),
        );
      }
      return savedId;
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.error(e.toString())),
            backgroundColor: Colors.red,
          ),
        );
      }
      return null;
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  void _addOption() {
    if (_options.length >= 4) return;
    setState(() {
      _options.add({
        'id': 'opt_${DateTime.now().millisecondsSinceEpoch}_${_options.length}',
        'text': '',
        'targetNodeId': null,
      });
    });
  }

  Future<void> _quickCreateAndLinkNode(
    int optionIndex, {
    bool openImmediately = false,
  }) async {
    final l10n = AppLocalizations.of(context)!;
    final optionText = (_options[optionIndex]['text'] ?? '').toString().trim();
    final placeholderTitle = optionText.isEmpty
        ? '${l10n.interactiveV2RoleScene} ${_allNodes.length + 1}'
        : optionText;

    setState(() => _isSaving = true);
    try {
      final uid = FirebaseAuth.instance.currentUser?.uid ?? '';
      final colRef = FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId)
          .collection('chapters');

      final newRef = await colRef.add({
        'title': placeholderTitle,
        'content': '',
        'wordCount': 0,
        'index': _allNodes.length,
        'status': 'published',
        'isPublished': true,
        'isEndNode': false,
        'endingType': 'neutral',
        'options': [],
        'isRoot': false,
        'hasPrivateContent': false,
        'isPaidLocked': false,
        'views': 0,
        'likes': 0,
        'comments': 0,
        'authorId': uid,
        'createdAt': FieldValue.serverTimestamp(),
        'publishedDate': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });

      await FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId)
          .update({
        'stats.chapters': FieldValue.increment(1),
        'updatedAt': FieldValue.serverTimestamp(),
      }).catchError((_) {});

      setState(() {
        _options[optionIndex]['targetNodeId'] = newRef.id;
      });

      // Persist the link on current scene if it already exists in Firestore
      if (widget.nodeDoc != null) {
        await widget.nodeDoc!.reference.update({
          'options': _options,
          'updatedAt': FieldValue.serverTimestamp(),
        }).catchError((_) {});
      }

      await _loadAllNodes();
      if (!mounted) return;

      if (openImmediately) {
        final newSnap = await newRef.get();
        if (!mounted) return;
        await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => InteractiveNodeEditorScreen(
              storyId: widget.storyId,
              nodeDoc: newSnap,
            ),
          ),
        );
        await _loadAllNodes();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${l10n.yeniBolumOlusturulduVe}: $placeholderTitle'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.error(e.toString())),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  Future<void> _openLinkedNode(String targetNodeId) async {
    final match = _allNodes.where((d) => d.id == targetNodeId).toList();
    if (match.isEmpty) return;
    if (widget.nodeDoc != null) {
      await _persistNode(closeOnSuccess: false);
    }
    if (!mounted) return;
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => InteractiveNodeEditorScreen(
          storyId: widget.storyId,
          nodeDoc: match.first,
        ),
      ),
    );
    await _loadAllNodes();
  }

  void _removeOption(int index) {
    setState(() => _options.removeAt(index));
  }

  void _showTargetNodePicker(int optionIndex) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        final t = ctx.folio;
        final sheetL10n = AppLocalizations.of(ctx)!;
        final candidates = _allNodes
            .where((n) => widget.nodeDoc == null || n.id != widget.nodeDoc!.id)
            .toList();
        return Container(
          height: MediaQuery.of(ctx).size.height * 0.62,
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 38,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: 14),
                  decoration: BoxDecoration(
                    color: t.borderSubtle,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              Text(
                sheetL10n.selectTargetNode,
                style: FolioTypography.display(
                  fontSize: 18,
                  color: t.inkPrimary,
                ),
              ),
              const SizedBox(height: 10),
              ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 6),
                leading: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: t.signalCoral.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(Icons.add_rounded, color: t.signalCoral),
                ),
                title: Text(
                  sheetL10n.interactiveV2CreateAndWriteNext,
                  style: FolioTypography.body(
                    fontWeight: FontWeight.w700,
                    color: t.signalCoral,
                  ),
                ),
                subtitle: Text(
                  sheetL10n.otomatikTaslakOlusturur,
                  style: FolioTypography.body(
                    fontSize: 12,
                    color: t.inkSecondary,
                  ),
                ),
                onTap: () {
                  Navigator.pop(ctx);
                  _quickCreateAndLinkNode(optionIndex, openImmediately: true);
                },
              ),
              Divider(color: t.borderSubtle, thickness: FolioMetrics.hairline),
              Expanded(
                child: candidates.isEmpty
                    ? Center(
                        child: Text(
                          sheetL10n.noDataFound,
                          style: FolioTypography.body(color: t.inkMuted),
                        ),
                      )
                    : ListView.builder(
                        itemCount: candidates.length,
                        itemBuilder: (ctx, idx) {
                          final node = candidates[idx];
                          final nodeData =
                              node.data() as Map<String, dynamic>? ?? {};
                          final rawContent = (nodeData['content'] ?? '')
                              .toString()
                              .replaceAll('\n', ' ')
                              .trim();
                          final previewContent = rawContent.length > 42
                              ? '${rawContent.substring(0, 42)}...'
                              : rawContent;
                          final bool isRoot = nodeData['isRoot'] == true;
                          final bool isEnd = nodeData['isEndNode'] == true;
                          return ListTile(
                            leading: Icon(
                              isRoot
                                  ? Icons.rocket_launch_rounded
                                  : (isEnd
                                      ? Icons.flag_rounded
                                      : Icons.article_outlined),
                              color: isRoot
                                  ? t.signalCoral
                                  : (isEnd ? t.petrolTeal : t.inkSecondary),
                            ),
                            title: Text(
                              (nodeData['title'] ?? sheetL10n.notSet)
                                  .toString(),
                              style: FolioTypography.body(
                                fontWeight: FontWeight.w700,
                                color: t.inkPrimary,
                              ),
                            ),
                            subtitle: previewContent.isEmpty
                                ? null
                                : Text(
                                    previewContent,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: FolioTypography.body(
                                      fontSize: 12,
                                      color: t.inkSecondary,
                                    ),
                                  ),
                            onTap: () {
                              setState(() {
                                _options[optionIndex]['targetNodeId'] = node.id;
                              });
                              Navigator.pop(ctx);
                            },
                          );
                        },
                      ),
              ),
              if (_options[optionIndex]['targetNodeId'] != null) ...[
                Divider(
                  color: t.borderSubtle,
                  thickness: FolioMetrics.hairline,
                ),
                ListTile(
                  leading: Icon(Icons.link_off_rounded, color: t.inkMuted),
                  title: Text(
                    sheetL10n.unlinked,
                    style: FolioTypography.body(
                      fontWeight: FontWeight.w700,
                      color: t.inkMuted,
                    ),
                  ),
                  onTap: () {
                    setState(() {
                      _options[optionIndex]['targetNodeId'] = null;
                    });
                    Navigator.pop(ctx);
                  },
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = context.folio;
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: t.bgCanvas,
      appBar: AppBar(
        backgroundColor: t.bgCanvas,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        leadingWidth: 58,
        leading: Center(
          child: Padding(
            padding: const EdgeInsets.only(left: 10),
            child: FolioIconButton(
              icon: Icons.arrow_back_rounded,
              onPressed: () => Navigator.pop(context),
              size: 38,
              backgroundColor: t.surfaceCard,
              iconColor: t.inkPrimary,
            ),
          ),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.nodeDoc == null
                  ? l10n.interactiveV2AddSceneBtn
                  : l10n.editNode,
              style: FolioTypography.display(fontSize: 17, color: t.inkPrimary),
            ),
            Text(
              '$_wordCount ${l10n.words.toLowerCase()}',
              style: FolioTypography.mono(fontSize: 10, color: t.inkMuted),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Center(
              child: FolioTactileButton(
                label: l10n.save,
                leadingIcon: _isSaving
                    ? Icons.hourglass_top_rounded
                    : Icons.check_rounded,
                variant: FolioButtonVariant.primaryCoral,
                height: 36,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                onPressed: _isSaving ? null : () => _persistNode(),
              ),
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            height: FolioMetrics.hairline,
            color: t.borderSubtle,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // STEP 1: 3-Way Intuitive Scene Role Selector
            FolioBentoCard(
              borderRadius: FolioMetrics.midRadius,
              padding: const EdgeInsets.all(14),
              backgroundColor: t.surfaceCard,
              borderColor: t.borderSubtle,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    folioUpper(context, l10n.interactiveV2SceneTypeLabel),
                    style: FolioTypography.mono(
                      fontSize: 10.5,
                      color: t.inkMuted,
                      letterSpacing: 1.0,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      _roleChip(
                        t: t,
                        emoji: '🚀',
                        label: l10n.interactiveV2RoleStart,
                        selected: _isRoot && !_isEndNode,
                        onTap: () => setState(() {
                          _isRoot = true;
                          _isEndNode = false;
                        }),
                      ),
                      const SizedBox(width: 8),
                      _roleChip(
                        t: t,
                        emoji: '📖',
                        label: l10n.interactiveV2RoleScene,
                        selected: !_isRoot && !_isEndNode,
                        onTap: () => setState(() {
                          _isRoot = false;
                          _isEndNode = false;
                        }),
                      ),
                      const SizedBox(width: 8),
                      _roleChip(
                        t: t,
                        emoji: '🏁',
                        label: l10n.interactiveV2RoleEnding,
                        selected: _isEndNode,
                        onTap: () => setState(() {
                          _isRoot = false;
                          _isEndNode = true;
                        }),
                      ),
                    ],
                  ),
                  if (_isEndNode) ...[
                    const SizedBox(height: 14),
                    Text(
                      folioUpper(context, l10n.interactiveV2EndingToneLabel),
                      style: FolioTypography.mono(
                        fontSize: 10,
                        color: t.inkMuted,
                        letterSpacing: 1.0,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        _endingToneChip(t, 'good', '✨', l10n.interactiveV2EndingGood),
                        _endingToneChip(t, 'bad', '💀', l10n.interactiveV2EndingBad),
                        _endingToneChip(t, 'secret', '🔮', l10n.interactiveV2EndingSecret),
                        _endingToneChip(t, 'neutral', '🏁', l10n.interactiveV2EndingNeutral),
                      ],
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 16),

            // STEP 2: Scene Title & Story Content
            TextField(
              controller: _titleController,
              style: FolioTypography.display(fontSize: 19, color: t.inkPrimary),
              decoration: InputDecoration(
                labelText: l10n.nodeTitle,
                hintText: l10n.nodeTitleHint,
                filled: true,
                fillColor: t.surfaceCard,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                  borderSide: BorderSide(
                    color: t.borderSubtle,
                    width: FolioMetrics.hairline,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _contentController,
              maxLines: 9,
              minLines: 6,
              style: FolioTypography.body(
                color: t.inkPrimary,
                fontSize: 15,
                height: 1.65,
              ),
              decoration: InputDecoration(
                labelText: l10n.nodeContent,
                alignLabelWithHint: true,
                filled: true,
                fillColor: t.surfaceCard,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                  borderSide: BorderSide(
                    color: t.borderSubtle,
                    width: FolioMetrics.hairline,
                  ),
                ),
                hintText: l10n.nodeContentHint,
              ),
            ),
            const SizedBox(height: 22),

            // STEP 3: Reader Choices (up to 4: A, B, C, D)
            if (!_isEndNode) ...[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        FolioSectionHeader(
                          title: '${l10n.options} (${_options.length}/4)',
                          padding: EdgeInsets.zero,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          l10n.interactiveV2MaxFourChoices,
                          style: FolioTypography.body(
                            fontSize: 11.5,
                            color: t.inkMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (_options.length < 4)
                    FolioTactileButton(
                      label: l10n.addOption,
                      leadingIcon: Icons.add_rounded,
                      variant: FolioButtonVariant.primaryCoral,
                      height: 36,
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      onPressed: _addOption,
                    ),
                ],
              ),
              const SizedBox(height: 12),
              if (_options.isEmpty)
                FolioBentoCard(
                  borderRadius: FolioMetrics.midRadius,
                  padding: const EdgeInsets.all(20),
                  backgroundColor: t.surfaceCard,
                  borderColor: t.borderSubtle,
                  child: Column(
                    children: [
                      Text(
                        l10n.henuzOkurKarariEklemediniznen,
                        textAlign: TextAlign.center,
                        style: FolioTypography.body(color: t.inkMuted),
                      ),
                      const SizedBox(height: 12),
                      FolioTactileButton(
                        label: l10n.addOption,
                        leadingIcon: Icons.add_rounded,
                        variant: FolioButtonVariant.outlineHairline,
                        height: 38,
                        onPressed: _addOption,
                      ),
                    ],
                  ),
                )
              else
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _options.length,
                  itemBuilder: (ctx, i) => _buildChoiceCard(ctx, t, i),
                ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _roleChip({
    required FolioTokens t,
    required String emoji,
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
          decoration: BoxDecoration(
            color: selected ? t.signalCoral : t.bgCanvas,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: selected ? t.signalCoral : t.borderSubtle,
              width: selected ? 1.5 : FolioMetrics.hairline,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(emoji, style: const TextStyle(fontSize: 13)),
              const SizedBox(width: 5),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: FolioTypography.body(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: selected ? Colors.white : t.inkPrimary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _endingToneChip(
    FolioTokens t,
    String id,
    String emoji,
    String label,
  ) {
    final selected = _endingType == id;
    return GestureDetector(
      onTap: () => setState(() => _endingType = id),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
        decoration: BoxDecoration(
          color: selected
              ? t.petrolTeal.withValues(alpha: 0.16)
              : t.bgCanvas,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: selected ? t.petrolTeal : t.borderSubtle,
            width: selected ? 1.4 : FolioMetrics.hairline,
          ),
        ),
        child: Text(
          '$emoji $label',
          style: FolioTypography.body(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: selected ? t.petrolTeal : t.inkSecondary,
          ),
        ),
      ),
    );
  }

  Widget _buildChoiceCard(BuildContext ctx, FolioTokens t, int i) {
    final option = _options[i];
    final optL10n = AppLocalizations.of(ctx)!;
    final targetId = (option['targetNodeId'] ?? '').toString().trim();
    final targetDocs = targetId.isEmpty
        ? const <QueryDocumentSnapshot>[]
        : _allNodes.where((doc) => doc.id == targetId).toList();
    final bool isLinked = targetDocs.isNotEmpty;
    final String targetName = isLinked
        ? ((targetDocs.first.data() as Map<String, dynamic>?)?['title'] ??
                optL10n.unnamed)
            .toString()
        : optL10n.targetNodeNotSet;
    final letter = i < _choiceLetters.length ? _choiceLetters[i] : '${i + 1}';

    return Container(
      key: ValueKey(option['id'] ?? i),
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: t.surfaceCard,
        borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
        border: Border.all(
          color: isLinked
              ? t.statusSuccess.withValues(alpha: 0.7)
              : t.signalCoral.withValues(alpha: 0.55),
          width: 1.2,
        ),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 8, 10),
            child: Row(
              children: [
                Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    color: t.contrastBlock,
                    borderRadius:
                        BorderRadius.circular(FolioMetrics.innerRadius),
                  ),
                  child: Center(
                    child: Text(
                      letter,
                      style: FolioTypography.mono(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w800,
                        color: t.contrastInk,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextFormField(
                    initialValue: (option['text'] ?? '').toString(),
                    style: FolioTypography.body(
                      fontWeight: FontWeight.w600,
                      color: t.inkPrimary,
                    ),
                    decoration: InputDecoration(
                      hintText: optL10n.secenekI1Orn,
                      hintStyle: FolioTypography.body(color: t.inkMuted),
                      isDense: true,
                      border: InputBorder.none,
                    ),
                    onChanged: (v) => option['text'] = v,
                  ),
                ),
                IconButton(
                  icon: Icon(
                    Icons.delete_outline_rounded,
                    color: t.statusDanger,
                    size: 20,
                  ),
                  onPressed: () => _removeOption(i),
                ),
              ],
            ),
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: t.bgCanvas,
              borderRadius: const BorderRadius.vertical(
                bottom: Radius.circular(FolioMetrics.midRadius),
              ),
              border: Border(
                top: BorderSide(
                  color: t.borderSubtle,
                  width: FolioMetrics.hairline,
                ),
              ),
            ),
            child: isLinked
                ? Row(
                    children: [
                      Icon(Icons.link_rounded, size: 16, color: t.statusSuccess),
                      const SizedBox(width: 8),
                      Expanded(
                        child: GestureDetector(
                          onTap: () => _showTargetNodePicker(i),
                          child: Text(
                            '→ $targetName',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: FolioTypography.mono(
                              fontSize: 11.5,
                              color: t.statusSuccess,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      TextButton(
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          minimumSize: Size.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        onPressed: () => _openLinkedNode(targetId),
                        child: Text(
                          '${optL10n.interactiveV2OpenLinkedScene} →',
                          style: FolioTypography.mono(
                            fontSize: 11,
                            color: t.signalCoral,
                          ),
                        ),
                      ),
                    ],
                  )
                : Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      GestureDetector(
                        onTap: _isSaving
                            ? null
                            : () => _quickCreateAndLinkNode(
                                  i,
                                  openImmediately: true,
                                ),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: t.signalCoral.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: t.signalCoral.withValues(alpha: 0.45),
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.add_rounded,
                                  size: 14, color: t.signalCoral),
                              const SizedBox(width: 4),
                              Text(
                                optL10n.interactiveV2CreateAndWriteNext,
                                style: FolioTypography.mono(
                                  fontSize: 10.5,
                                  color: t.signalCoral,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () => _showTargetNodePicker(i),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: t.surfaceCard,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: t.borderSubtle),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.link_rounded,
                                  size: 14, color: t.inkSecondary),
                              const SizedBox(width: 4),
                              Text(
                                optL10n.interactiveV2LinkExistingScene,
                                style: FolioTypography.mono(
                                  fontSize: 10.5,
                                  color: t.inkSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}
