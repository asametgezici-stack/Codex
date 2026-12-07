import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import '../theme/mobile_folio_theme.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';

class InteractiveNodeEditorScreen extends StatefulWidget {
  final String storyId;
  final DocumentSnapshot? nodeDoc;

  const InteractiveNodeEditorScreen({
    super.key,
    required this.storyId,
    this.nodeDoc,
  });

  @override
  State<InteractiveNodeEditorScreen> createState() =>
      _InteractiveNodeEditorScreenState();
}

class _InteractiveNodeEditorScreenState
    extends State<InteractiveNodeEditorScreen> {
  AppLocalizations get l10n => AppLocalizations.of(context)!;

  final _titleController = TextEditingController();
  final _contentController = TextEditingController();

  bool _isEndNode = false;
  List<Map<String, dynamic>> _options = [];
  bool _isSaving = false;

  // Tüm düğümleri tutacak liste (hedef düğüm seçimi için)
  List<QueryDocumentSnapshot> _allNodes = [];

  @override
  void initState() {
    super.initState();
    _loadAllNodes();

    if (widget.nodeDoc != null) {
      final data = widget.nodeDoc!.data() as Map<String, dynamic>;
      _titleController.text = data['title'] ?? '';
      _contentController.text = data['content'] ?? '';
      _isEndNode = data['isEndNode'] == true;

      if (data['options'] != null) {
        _options = List<Map<String, dynamic>>.from(data['options']);
      }
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  Future<void> _loadAllNodes() async {
    final qs = await FirebaseFirestore.instance
        .collection('stories')
        .doc(widget.storyId)
        .collection('chapters')
        .get();

    setState(() {
      _allNodes = qs.docs;
    });
  }

  Future<void> _saveNode() async {
      final l10n = AppLocalizations.of(context)!;
    if (_titleController.text.isEmpty || _contentController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.baslikVeIcerikBos)));
      return;
    }

    setState(() => _isSaving = true);

    try {
      final data = {
        'title': _titleController.text,
        'content': _contentController.text,
        'isEndNode': _isEndNode,
        'options':
            _isEndNode ? [] : _options, // Eger son dugumse secenekleri temizle
        'updatedAt': FieldValue.serverTimestamp(),
      };

      if (widget.nodeDoc == null) {
        data['createdAt'] = FieldValue.serverTimestamp();
        // Ilk dugum mu kontrol et
        data['isRoot'] = _allNodes.isEmpty;

        await FirebaseFirestore.instance
            .collection('stories')
            .doc(widget.storyId)
            .collection('chapters')
            .add(data);
      } else {
        await widget.nodeDoc!.reference.update(data);
      }

      if (mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.dugumKaydedildi), backgroundColor: Colors.green));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(l10n.error(e.toString())), backgroundColor: Colors.red));
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  void _addOption() {
    if (_options.length >= 2) return;
    setState(() {
      _options.add({
        'id': DateTime.now().millisecondsSinceEpoch.toString(),
        'text': '',
        'targetNodeId': null,
      });
    });
  }

  Future<void> _quickCreateAndLinkNode(int optionIndex) async {
    final l10n = AppLocalizations.of(context)!;
    final optionText = _options[optionIndex]['text']?.toString() ?? '';
    final placeholderTitle = optionText.isEmpty
        ? l10n.newChapter
        : '${l10n.chapter}: $optionText';

    setState(() => _isSaving = true);

    try {
      final data = {
        'title': placeholderTitle,
        'content': l10n.noContentYet,
        'isEndNode': false,
        'options': [],
        'isRoot': false,
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      };

      final newDoc = await FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId)
          .collection('chapters')
          .add(data);

      setState(() {
        _options[optionIndex]['targetNodeId'] = newDoc.id;
      });

      // Listeyi güncelle ki picker'da vs gözüksün
      await _loadAllNodes();

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text('${l10n.yeniBolumOlusturulduVe}: $placeholderTitle'),
          backgroundColor: Colors.green,
        ));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(l10n.error(e.toString())), backgroundColor: Colors.red));
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  void _removeOption(int index) {
    setState(() {
      _options.removeAt(index);
    });
  }

  void _showTargetNodePicker(int optionIndex) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        final t = ctx.folio;
        return Container(
          height: 440,
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
          decoration: BoxDecoration(
            color: t.surfaceCard,
            borderRadius: const BorderRadius.vertical(
                top: Radius.circular(FolioMetrics.outerRadius)),
            border: Border.all(
                color: t.borderSubtle, width: FolioMetrics.hairline),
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
                AppLocalizations.of(context)!.selectTargetNode,
                style:
                    FolioTypography.display(fontSize: 18, color: t.inkPrimary),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: ListView.builder(
                  itemCount: _allNodes.length,
                  itemBuilder: (ctx, idx) {
                    final node = _allNodes[idx];
                    final nodeData = node.data() as Map<String, dynamic>;

                    if (widget.nodeDoc != null &&
                        node.id == widget.nodeDoc!.id) {
                      return const SizedBox.shrink();
                    }

                    final rawContent = (nodeData['content'] ?? '')
                        .toString()
                        .replaceAll('\n', ' ');
                    final previewContent = rawContent.length > 36
                        ? '${rawContent.substring(0, 36)}...'
                        : rawContent;
                    final bool isRoot = nodeData['isRoot'] == true;
                    return ListTile(
                      leading: Icon(
                        isRoot ? Icons.flag_rounded : Icons.article_outlined,
                        color: isRoot ? t.signalCoral : t.inkSecondary,
                      ),
                      title: Row(
                        children: [
                          Expanded(
                            child: Text(
                              nodeData['title'] ??
                                  AppLocalizations.of(context)!.notSet,
                              style: FolioTypography.body(
                                  fontWeight: FontWeight.w700,
                                  color: t.inkPrimary),
                            ),
                          ),
                          if (isRoot)
                            FolioMonoBadge(
                              label: AppLocalizations.of(context)!
                                  .interactiveRootLabel,
                              backgroundColor:
                                  t.signalCoral.withValues(alpha: 0.14),
                              textColor: t.signalCoral,
                            ),
                        ],
                      ),
                      subtitle: Text(
                        previewContent,
                        style: FolioTypography.body(
                            fontSize: 12, color: t.inkSecondary),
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
              Divider(color: t.borderSubtle, thickness: FolioMetrics.hairline),
              ListTile(
                leading:
                    Icon(Icons.add_task_rounded, color: t.statusSuccess),
                title: Text(
                  l10n.yeniBolumOlusturVe,
                  style: FolioTypography.body(
                      fontWeight: FontWeight.w700, color: t.statusSuccess),
                ),
                subtitle: Text(
                  l10n.otomatikTaslakOlusturur,
                  style: FolioTypography.body(
                      fontSize: 12, color: t.inkSecondary),
                ),
                onTap: () {
                  Navigator.pop(ctx);
                  _quickCreateAndLinkNode(optionIndex);
                },
              ),
              ListTile(
                leading: Icon(Icons.link_off_rounded, color: t.inkMuted),
                title: Text(
                  AppLocalizations.of(context)!.unlinked,
                  style: FolioTypography.body(
                      fontWeight: FontWeight.w700, color: t.inkMuted),
                ),
                onTap: () {
                  setState(() {
                    _options[optionIndex]['targetNodeId'] = null;
                  });
                  Navigator.pop(ctx);
                },
              )
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = context.folio;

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
        title: Text(
          widget.nodeDoc == null
              ? AppLocalizations.of(context)!.addNode
              : AppLocalizations.of(context)!.editNode,
          style: FolioTypography.display(fontSize: 18, color: t.inkPrimary),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: FolioIconButton(
              icon: _isSaving ? Icons.hourglass_top_rounded : Icons.check_rounded,
              tooltip: AppLocalizations.of(context)!.save,
              onPressed: _isSaving ? null : _saveNode,
              size: 38,
              backgroundColor: t.signalCoral,
              iconColor: Colors.white,
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: FolioMetrics.hairline, color: t.borderSubtle),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _titleController,
              style: FolioTypography.display(fontSize: 19, color: t.inkPrimary),
              decoration: InputDecoration(
                labelText: AppLocalizations.of(context)!.nodeTitle,
                hintText: AppLocalizations.of(context)!.nodeTitleHint,
                filled: true,
                fillColor: t.surfaceCard,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                  borderSide: BorderSide(
                      color: t.borderSubtle, width: FolioMetrics.hairline),
                ),
              ),
            ),
            const SizedBox(height: 16),

            TextField(
              controller: _contentController,
              maxLines: 8,
              style: FolioTypography.body(color: t.inkPrimary),
              decoration: InputDecoration(
                labelText: AppLocalizations.of(context)!.nodeContent,
                alignLabelWithHint: true,
                filled: true,
                fillColor: t.surfaceCard,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(FolioMetrics.midRadius),
                  borderSide: BorderSide(
                      color: t.borderSubtle, width: FolioMetrics.hairline),
                ),
                hintText: AppLocalizations.of(context)!.nodeContentHint,
              ),
            ),
            const SizedBox(height: 20),

            FolioBentoCard(
              borderRadius: FolioMetrics.midRadius,
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
              backgroundColor: _isEndNode
                  ? t.statusDanger.withValues(alpha: 0.08)
                  : t.surfaceCard,
              borderColor: _isEndNode ? t.statusDanger : t.borderSubtle,
              child: CheckboxListTile(
                title: Text(
                  AppLocalizations.of(context)!.nodeIsEnd,
                  style: FolioTypography.body(
                      fontWeight: FontWeight.w700, color: t.inkPrimary),
                ),
                subtitle: Text(
                  AppLocalizations.of(context)!.nodeIsEndDesc,
                  style: FolioTypography.body(
                      fontSize: 12.5, color: t.inkSecondary),
                ),
                value: _isEndNode,
                activeColor: t.statusDanger,
                onChanged: (val) {
                  setState(() => _isEndNode = val ?? false);
                },
              ),
            ),
            const SizedBox(height: 24),

            if (!_isEndNode) ...[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: FolioSectionHeader(
                      title: AppLocalizations.of(context)!.options,
                      padding: EdgeInsets.zero,
                    ),
                  ),
                  if (_options.length < 2)
                    FolioTactileButton(
                      label: AppLocalizations.of(context)!.addOption,
                      leadingIcon: Icons.add_rounded,
                      variant: FolioButtonVariant.outlineHairline,
                      height: 38,
                      onPressed: _addOption,
                    )
                  else
                    FolioMonoBadge(
                      label: l10n.enFazla2Secenek,
                      backgroundColor: t.surfaceElevated,
                      textColor: t.inkMuted,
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
                  child: Center(
                    child: Text(
                      l10n.henuzOkurKarariEklemediniznen,
                      textAlign: TextAlign.center,
                      style: FolioTypography.body(color: t.inkMuted),
                    ),
                  ),
                )
              else
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _options.length,
                  itemBuilder: (ctx, i) {
                    final option = _options[i];
                    final optionL10n = AppLocalizations.of(ctx)!;
                    String targetName = optionL10n.targetNodeNotSet;
                    if (option['targetNodeId'] != null) {
                      final targetDoc = _allNodes
                          .where((doc) => doc.id == option['targetNodeId'])
                          .toList();
                      if (targetDoc.isNotEmpty) {
                        targetName = (targetDoc.first.data()
                                as Map<String, dynamic>)['title'] ??
                            optionL10n.unnamed;
                      } else {
                        targetName = optionL10n.targetNodeNotFound;
                      }
                    }

                    final bool isLinked = option['targetNodeId'] != null;
                    final bool isSelfLoop = isLinked &&
                        widget.nodeDoc != null &&
                        option['targetNodeId'] == widget.nodeDoc!.id;
                    return Container(
                      margin: const EdgeInsets.only(bottom: 14),
                      decoration: BoxDecoration(
                        color: t.surfaceCard,
                        borderRadius:
                            BorderRadius.circular(FolioMetrics.midRadius),
                        border: Border.all(
                          color: !isLinked
                              ? t.signalCoral.withValues(alpha: 0.65)
                              : (isSelfLoop ? t.statusWarning : t.statusSuccess),
                          width: 1.2,
                        ),
                      ),
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(12),
                            child: Row(
                              children: [
                                Container(
                                  width: 28,
                                  height: 28,
                                  decoration: BoxDecoration(
                                    color: t.contrastBlock,
                                    borderRadius: BorderRadius.circular(
                                        FolioMetrics.innerRadius),
                                  ),
                                  child: Center(
                                    child: Text(
                                      "${i + 1}",
                                      style: FolioTypography.mono(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                        color: t.contrastInk,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: TextFormField(
                                    initialValue: option['text'],
                                    style: FolioTypography.body(
                                      fontWeight: FontWeight.w600,
                                      color: t.inkPrimary,
                                    ),
                                    decoration: InputDecoration(
                                      hintText: l10n.secenekI1Orn,
                                      hintStyle: FolioTypography.body(
                                          color: t.inkMuted),
                                      isDense: true,
                                      border: InputBorder.none,
                                    ),
                                    onChanged: (v) => option['text'] = v,
                                  ),
                                ),
                                IconButton(
                                  icon: Icon(Icons.delete_outline_rounded,
                                      color: t.statusDanger, size: 20),
                                  onPressed: () => _removeOption(i),
                                )
                              ],
                            ),
                          ),
                          InkWell(
                            onTap: () => _showTargetNodePicker(i),
                            borderRadius: const BorderRadius.vertical(
                                bottom: Radius.circular(FolioMetrics.midRadius)),
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 14, vertical: 11),
                              decoration: BoxDecoration(
                                color: t.bgCanvas,
                                borderRadius: const BorderRadius.vertical(
                                    bottom:
                                        Radius.circular(FolioMetrics.midRadius)),
                                border: Border(
                                  top: BorderSide(
                                      color: t.borderSubtle,
                                      width: FolioMetrics.hairline),
                                ),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    !isLinked
                                        ? Icons.link_off_rounded
                                        : Icons.link_rounded,
                                    size: 16,
                                    color: !isLinked
                                        ? t.signalCoral
                                        : t.statusSuccess,
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      !isLinked
                                          ? AppLocalizations.of(ctx)!
                                              .targetNodeNotSet
                                          : AppLocalizations.of(ctx)!
                                              .targetNodeSet(targetName),
                                      style: FolioTypography.mono(
                                        fontSize: 11,
                                        color: !isLinked
                                            ? t.signalCoral
                                            : t.statusSuccess,
                                      ),
                                    ),
                                  ),
                                  Icon(Icons.keyboard_arrow_down_rounded,
                                      size: 18, color: t.inkMuted),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
            ]
          ],
        ),
      ),
    );
  }
}
