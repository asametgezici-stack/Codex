import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';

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
            SnackBar(content: Text(l10n.hataE), backgroundColor: Colors.red));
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
    final placeholderTitle =
        optionText.isEmpty ? "Yeni Bölüm" : "Bölüm: $optionText";

    setState(() => _isSaving = true);

    try {
      final data = {
        'title': placeholderTitle,
        'content': 'Hikayenin bu kısmını henüz yazmadınız...',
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
          content: Text(l10n.yeniBolumOlusturulduVe),
          backgroundColor: Colors.green,
        ));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(l10n.hataE), backgroundColor: Colors.red));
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
        shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
        builder: (ctx) {
          return Container(
            height: 400,
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(AppLocalizations.of(context)!.selectTargetNode,
                    style: GoogleFonts.montserrat(
                        fontWeight: FontWeight.bold, fontSize: 18)),
                const SizedBox(height: 16),
                Expanded(
                  child: ListView.builder(
                    itemCount: _allNodes.length,
                    itemBuilder: (ctx, idx) {
                      final node = _allNodes[idx];
                      final nodeData = node.data() as Map<String, dynamic>;

                      // Kendisini secmesini engellemek isterseniz:
                      if (widget.nodeDoc != null &&
                          node.id == widget.nodeDoc!.id) {
                        return const SizedBox.shrink();
                      }

                      return ListTile(
                        title: Text(nodeData['title'] ??
                            AppLocalizations.of(context)!.notSet),
                        subtitle: Text((nodeData['content'] ?? '')
                            .toString()
                            .replaceAll('\n', ' ')
                            .substring(
                                0,
                                (nodeData['content']?.length ?? 0) > 30
                                    ? 30
                                    : (nodeData['content']?.length ?? 0))),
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
                const Divider(),
                ListTile(
                  leading:
                      const Icon(Icons.add_task_rounded, color: Colors.green),
                  title: Text(l10n.yeniBolumOlusturVe, style: TextStyle(
                          color: Colors.green, fontWeight: FontWeight.bold)),
                  subtitle: Text(l10n.otomatikTaslakOlusturur),
                  onTap: () {
                    Navigator.pop(ctx);
                    _quickCreateAndLinkNode(optionIndex);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.link_off_rounded, color: Colors.grey),
                  title: Text(AppLocalizations.of(context)!.unlinked,
                      style: const TextStyle(
                          color: Colors.grey, fontWeight: FontWeight.bold)),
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
        });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.nodeDoc == null
            ? AppLocalizations.of(context)!.addNode
            : AppLocalizations.of(context)!.editNode),
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
        actions: [
          IconButton(
            icon: _isSaving
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2))
                : const Icon(Icons.check),
            onPressed: _isSaving ? null : _saveNode,
            tooltip: AppLocalizations.of(context)!.save,
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Düğüm Başlığı - DÜZELTİLDİ: Decoration eklendi
            TextField(
              controller: _titleController,
              style: GoogleFonts.montserrat(
                  fontSize: 20, fontWeight: FontWeight.bold),
              decoration: InputDecoration(
                labelText: AppLocalizations.of(context)!.nodeTitle,
                hintText: AppLocalizations.of(context)!.nodeTitleHint,
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            // Düğüm İçeriği
            TextField(
              controller: _contentController,
              maxLines: 8,
              decoration: InputDecoration(
                labelText: AppLocalizations.of(context)!.nodeContent,
                alignLabelWithHint: true,
                border: const OutlineInputBorder(),
                hintText: AppLocalizations.of(context)!.nodeContentHint,
              ),
            ),
            const SizedBox(height: 24),

            // Hikaye Sonu mu?
            Container(
              decoration: BoxDecoration(
                color: _isEndNode
                    ? Colors.red.withValues(alpha: 0.1)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                    color: _isEndNode
                        ? Colors.red.withValues(alpha: 0.5)
                        : Colors.grey.withValues(alpha: 0.3)),
              ),
              child: CheckboxListTile(
                title: Text(AppLocalizations.of(context)!.nodeIsEnd,
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text(AppLocalizations.of(context)!.nodeIsEndDesc),
                value: _isEndNode,
                activeColor: Colors.red,
                onChanged: (val) {
                  setState(() => _isEndNode = val ?? false);
                },
              ),
            ),
            const SizedBox(height: 24),

            // Sadece endNode DEGILSE secenekleri goster
            if (!_isEndNode) ...[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(AppLocalizations.of(context)!.options,
                      style: GoogleFonts.montserrat(
                          fontSize: 18, fontWeight: FontWeight.bold)),
                  if (_options.length < 2)
                    TextButton.icon(
                      onPressed: _addOption,
                      icon: const Icon(Icons.add),
                      label: Text(AppLocalizations.of(context)!.addOption),
                      style: TextButton.styleFrom(foregroundColor: Colors.orange),
                    )
                  else
                    Text(l10n.enFazla2Secenek, style: TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.bold)),
                ],
              ),
              const SizedBox(height: 8),
              if (_options.isEmpty)
                Container(
                  padding: const EdgeInsets.all(16),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colors.grey.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey.withValues(alpha: 0.3)),
                  ),
                  child: Text(l10n.henuzOkurKarariEklemediniznen, textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey)),
                )
              else
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: _options.length,
                  itemBuilder: (ctx, i) {
                    final option = _options[i];
                    String targetName = "Bağlanmadı!";
                    if (option['targetNodeId'] != null) {
                      // Hizlica node ismini allNodes icinde bulalim
                      final targetDoc = _allNodes
                          .where((doc) => doc.id == option['targetNodeId'])
                          .toList();
                      if (targetDoc.isNotEmpty) {
                        targetName = (targetDoc.first.data()
                                as Map<String, dynamic>)['title'] ??
                            'İsimsiz';
                      } else {
                        targetName = "Geçersiz Düğüm!";
                      }
                    }

                    return Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      decoration: BoxDecoration(
                        color: isDark ? Colors.white.withValues(alpha: 0.03) : Colors.grey[50],
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: option['targetNodeId'] == null
                              ? Colors.orange.withValues(alpha: 0.3)
                              : Colors.orange.withValues(alpha: 0.2),
                          width: 1.5,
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
                                    color: Colors.orange.withValues(alpha: 0.1),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Center(
                                    child: Text("${i + 1}",
                                        style: const TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.orange)),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                  Expanded(
                                    child: TextFormField(
                                      initialValue: option['text'],
                                      style: const TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600),
                                      decoration: InputDecoration(
                                        hintText: l10n.secenekI1Orn,
                                        isDense: true,
                                        border: InputBorder.none,
                                      ),
                                      onChanged: (v) => option['text'] = v,
                                    ),
                                  ),
                                IconButton(
                                  icon: const Icon(Icons.delete_outline,
                                      color: Colors.red, size: 20),
                                  onPressed: () => _removeOption(i),
                                )
                              ],
                            ),
                          ),
                          InkWell(
                            onTap: () => _showTargetNodePicker(i),
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 12),
                              decoration: BoxDecoration(
                                color: option['targetNodeId'] == null
                                    ? Colors.orange.withValues(alpha: 0.1)
                                    : Colors.orange.withValues(alpha: 0.05),
                                borderRadius: const BorderRadius.vertical(
                                    bottom: Radius.circular(14)),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    option['targetNodeId'] == null
                                        ? Icons.link_off_rounded
                                        : Icons.link_rounded,
                                    size: 16,
                                    color: option['targetNodeId'] == null
                                        ? Colors.orange
                                        : Colors.orange,
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      option['targetNodeId'] == null
                                          ? "BİR YERE BAĞLANMADI (Seçmek için dokun)"
                                          : "Hedef: $targetName",
                                      style: TextStyle(
                                          fontSize: 12,
                                          color: option['targetNodeId'] == null
                                              ? Colors.orange
                                              : Colors.orange,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                  const Icon(Icons.keyboard_arrow_down_rounded,
                                      size: 18, color: Colors.grey),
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
