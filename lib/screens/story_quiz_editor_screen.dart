import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:codex_app/gen_l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/mobile_folio_theme.dart';
import '../widgets/mobile/folio_bento.dart';
import '../widgets/mobile/folio_buttons.dart';
import '../widgets/skeleton/skeleton_loaders.dart';

/// Author-facing Kinetic Folio builder for a story's "Hangi Karaktersin?"
/// personality quiz, stored under `stories/{storyId}.characterQuiz`.
class StoryQuizEditorScreen extends StatefulWidget {
  final String storyId;
  final String storyTitle;
  final List<String> initialMainCharacters;

  const StoryQuizEditorScreen({
    super.key,
    required this.storyId,
    required this.storyTitle,
    this.initialMainCharacters = const [],
  });

  @override
  State<StoryQuizEditorScreen> createState() => _StoryQuizEditorScreenState();
}

class _StoryQuizEditorScreenState extends State<StoryQuizEditorScreen> {
  bool _isLoading = true;
  bool _isSaving = false;
  bool _enabled = false;

  final List<_EditableQuizChar> _characters = [];
  final List<_EditableQuestion> _questions = [];

  @override
  void initState() {
    super.initState();
    _loadInitialData();
  }

  @override
  void dispose() {
    for (final c in _characters) {
      c.dispose();
    }
    for (final q in _questions) {
      q.dispose();
    }
    super.dispose();
  }

  Future<void> _loadInitialData() async {
    try {
      final storySnap = await FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId)
          .get();
      final charSubSnap = await FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId)
          .collection('characters')
          .limit(20)
          .get();

      final storyData = storySnap.data() ?? <String, dynamic>{};
      final rawQuiz = storyData['characterQuiz'] is Map
          ? Map<String, dynamic>.from(storyData['characterQuiz'] as Map)
          : null;

      _enabled = rawQuiz?['enabled'] == true;

      // Load saved quiz characters first, then merge any Story World / mainCharacters
      final seenKeys = <String>{};
      final rawQuizChars = rawQuiz?['characters'] as List?;
      if (rawQuizChars != null) {
        for (var i = 0; i < rawQuizChars.length; i++) {
          final item = rawQuizChars[i];
          if (item is Map) {
            final map = Map<String, dynamic>.from(item);
            final id = (map['id'] ?? 'char_$i').toString();
            final name = (map['name'] ?? '').toString().trim();
            if (name.isEmpty) continue;
            seenKeys.add(name.toLowerCase());
            _characters.add(_EditableQuizChar(
              id: id,
              name: name,
              role: (map['role'] ?? '').toString(),
              description: (map['description'] ?? '').toString(),
              imageUrl: (map['imageUrl'] ?? '').toString(),
            ));
          }
        }
      }

      for (final doc in charSubSnap.docs) {
        final d = doc.data();
        final name = (d['name'] ?? '').toString().trim();
        if (name.isEmpty || seenKeys.contains(name.toLowerCase())) continue;
        seenKeys.add(name.toLowerCase());
        _characters.add(_EditableQuizChar(
          id: doc.id,
          name: name,
          role: (d['role'] ?? '').toString(),
          description: (d['bio'] ?? d['description'] ?? '').toString(),
          imageUrl: (d['imageUrl'] ?? '').toString(),
        ));
      }

      final mainCharsRaw =
          (storyData['mainCharacters'] as List?) ?? widget.initialMainCharacters;
      for (var i = 0; i < mainCharsRaw.length; i++) {
        final name = mainCharsRaw[i].toString().trim();
        if (name.isEmpty || seenKeys.contains(name.toLowerCase())) continue;
        seenKeys.add(name.toLowerCase());
        _characters.add(_EditableQuizChar(
          id: 'main_${DateTime.now().millisecondsSinceEpoch}_$i',
          name: name,
        ));
      }

      final rawQuestions = rawQuiz?['questions'] as List?;
      if (rawQuestions != null && rawQuestions.isNotEmpty) {
        for (final qItem in rawQuestions) {
          if (qItem is! Map) continue;
          final qMap = Map<String, dynamic>.from(qItem);
          final optsRaw = (qMap['options'] as List?) ?? const [];
          final parsedOpts = <_EditableOption>[];
          for (final oItem in optsRaw) {
            if (oItem is! Map) continue;
            final oMap = Map<String, dynamic>.from(oItem);
            parsedOpts.add(_EditableOption(
              text: (oMap['text'] ?? '').toString(),
              characterId: oMap['characterId']?.toString(),
              characterName: oMap['characterName']?.toString(),
            ));
          }
          while (parsedOpts.length < 2) {
            parsedOpts.add(_EditableOption(
              characterId: _characters.isNotEmpty
                  ? _characters[parsedOpts.length % _characters.length].id
                  : null,
              characterName: _characters.isNotEmpty
                  ? _characters[parsedOpts.length % _characters.length]
                      .nameController
                      .text
                  : null,
            ));
          }
          _questions.add(_EditableQuestion(
            questionText: (qMap['question'] ?? '').toString(),
            options: parsedOpts,
          ));
        }
      } else {
        // Start with 1 empty template question ready for author customization
        _questions.add(_newQuestionTemplate());
      }
    } catch (e) {
      debugPrint('Quiz editor load error: $e');
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  _EditableQuestion _newQuestionTemplate() {
    final c0 = _characters.isNotEmpty ? _characters[0] : null;
    final c1 = _characters.length > 1 ? _characters[1] : c0;
    return _EditableQuestion(
      options: [
        _EditableOption(
          characterId: c0?.id,
          characterName: c0?.nameController.text,
        ),
        _EditableOption(
          characterId: c1?.id,
          characterName: c1?.nameController.text,
        ),
      ],
    );
  }

  void _addCharacterDialog(bool isTr) {
    final nameCtrl = TextEditingController();
    final roleCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    final t = context.folio;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom),
        child: Container(
          decoration: BoxDecoration(
            color: t.surfaceCard,
            borderRadius: const BorderRadius.vertical(
                top: Radius.circular(FolioMetrics.outerRadius)),
            border: Border.all(color: t.borderSubtle),
          ),
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 38,
                  height: 4,
                  decoration: BoxDecoration(
                    color: t.borderSubtle,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              FolioMonoBadge(
                label: folioUpper(
                    context, isTr ? 'Yeni Test Karakteri' : 'New Quiz Character'),
                backgroundColor: t.signalCoral.withValues(alpha: 0.12),
                textColor: t.signalCoral,
                borderColor: t.signalCoral.withValues(alpha: 0.34),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: nameCtrl,
                decoration: InputDecoration(
                  hintText: isTr ? 'Karakter Adı' : 'Character Name',
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: roleCtrl,
                decoration: InputDecoration(
                  hintText: isTr
                      ? 'Rol / Arketip (Örn: Korkusuz Lider)'
                      : 'Role / Archetype (e.g. Fearless Leader)',
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: descCtrl,
                maxLines: 3,
                maxLength: 240,
                decoration: InputDecoration(
                  hintText: isTr
                      ? 'Test sonucunda okura gösterilecek kısa kişilik açıklaması...'
                      : 'Short personality result shown to readers...',
                ),
              ),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                child: FolioTactileButton(
                  label: isTr ? 'Karakteri Ekle' : 'Add Character',
                  variant: FolioButtonVariant.primaryCoral,
                  onPressed: () {
                    final name = nameCtrl.text.trim();
                    if (name.isEmpty) return;
                    setState(() {
                      _characters.add(_EditableQuizChar(
                        id: 'qchar_${DateTime.now().millisecondsSinceEpoch}',
                        name: name,
                        role: roleCtrl.text.trim(),
                        description: descCtrl.text.trim(),
                      ));
                    });
                    Navigator.pop(ctx);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _saveQuiz(bool isTr) async {
    HapticFeedback.mediumImpact();

    final validChars = _characters
        .where((c) => c.nameController.text.trim().isNotEmpty)
        .map((c) => c.toMap())
        .toList();

    final validQuestions = <Map<String, dynamic>>[];
    for (var qi = 0; qi < _questions.length; qi++) {
      final q = _questions[qi];
      final stem = q.questionController.text.trim();
      final opts = <Map<String, dynamic>>[];
      for (final opt in q.options) {
        final text = opt.textController.text.trim();
        if (text.isEmpty) continue;
        // Resolve current character name in case author edited character's name
        final matchedChar = _characters.cast<_EditableQuizChar?>().firstWhere(
              (c) => c?.id == opt.characterId,
              orElse: () => null,
            );
        final resolvedChar = matchedChar ??
            (_characters.isNotEmpty ? _characters.first : null);
        if (resolvedChar != null) {
          opts.add({
            'text': text,
            'characterId': resolvedChar.id,
            'characterName': resolvedChar.nameController.text.trim(),
          });
        }
      }
      if (stem.isNotEmpty || opts.isNotEmpty) {
        validQuestions.add({
          'question': stem,
          'options': opts,
          '_idx': qi,
        });
      }
    }

    if (_enabled) {
      if (validChars.length < 2) {
        _showError(isTr
            ? 'Testi okurlara açmak için en az 2 karakter ekleyin.'
            : 'Add at least 2 characters before opening the quiz to readers.');
        return;
      }
      if (validQuestions.isEmpty) {
        _showError(isTr
            ? 'Testi okurlara açmak için en az 1 soru ekleyin.'
            : 'Add at least 1 question before opening the quiz to readers.');
        return;
      }
      for (final q in validQuestions) {
        final stem = (q['question'] as String).trim();
        final opts = q['options'] as List;
        if (stem.isEmpty || opts.length < 2) {
          _showError(isTr
              ? 'Her soruda soru metni ve en az 2 dolu seçenek bulunmalıdır.'
              : 'Every question needs text and at least 2 filled options.');
          return;
        }
      }
    }

    // Strip internal validation key
    final cleanQuestions = validQuestions
        .map((q) => {
              'question': q['question'],
              'options': q['options'],
            })
        .toList();

    setState(() => _isSaving = true);
    try {
      await FirebaseFirestore.instance
          .collection('stories')
          .doc(widget.storyId)
          .update({
        'characterQuiz': {
          'enabled': _enabled,
          'characters': validChars,
          'questions': cleanQuestions,
          'updatedAt': FieldValue.serverTimestamp(),
        },
      });
      if (!mounted) return;
      final t = context.folio;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          backgroundColor: t.statusSuccess,
          content: Text(
            _enabled
                ? (isTr
                    ? 'Karakter testi kaydedildi ve okurlara açıldı!'
                    : 'Character quiz saved and opened to readers!')
                : (isTr
                    ? 'Karakter testi taslak olarak kaydedildi.'
                    : 'Character quiz saved as draft.'),
          ),
        ),
      );
      Navigator.pop(context, true);
    } catch (e) {
      _showError('${isTr ? 'Kayıt hatası' : 'Save error'}: $e');
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  void _showError(String msg) {
    if (!mounted) return;
    final t = context.folio;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: t.statusDanger,
        content: Text(msg),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = context.folio;
    final l10n = AppLocalizations.of(context)!;
    final isTr = Localizations.localeOf(context).languageCode == 'tr';

    if (_isLoading) {
      return Scaffold(
        backgroundColor: t.bgCanvas,
        body: const SafeArea(child: SearchResultSkeleton(count: 4)),
      );
    }

    return Scaffold(
      backgroundColor: t.bgCanvas,
      appBar: AppBar(
        backgroundColor: t.bgCanvas,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        leadingWidth: 64,
        leading: Padding(
          padding: const EdgeInsets.only(left: 12),
          child: Center(
            child: FolioIconButton(
              icon: Icons.arrow_back_rounded,
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.quizTitle,
              style: FolioTypography.display(fontSize: 18, color: t.inkPrimary),
            ),
            Text(
              widget.storyTitle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: FolioTypography.body(fontSize: 12, color: t.inkMuted),
            ),
          ],
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: FolioMetrics.hairline, color: t.borderSubtle),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 110),
        children: [
          // Visibility switch card
          FolioBentoCard(
            padding: const EdgeInsets.all(16),
            borderColor: _enabled
                ? t.statusSuccess.withValues(alpha: 0.45)
                : t.borderSubtle,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    FolioMonoBadge(
                      label: folioUpper(
                        context,
                        _enabled
                            ? (isTr ? 'Okurlara Açık' : 'Open to Readers')
                            : (isTr ? 'Okurlara Kapalı' : 'Hidden from Readers'),
                      ),
                      icon: _enabled
                          ? Icons.visibility_rounded
                          : Icons.visibility_off_rounded,
                      backgroundColor: (_enabled ? t.statusSuccess : t.inkMuted)
                          .withValues(alpha: 0.14),
                      textColor: _enabled ? t.statusSuccess : t.inkSecondary,
                      borderColor: (_enabled ? t.statusSuccess : t.inkMuted)
                          .withValues(alpha: 0.35),
                    ),
                    const Spacer(),
                    Switch(
                      value: _enabled,
                      activeThumbColor: t.statusSuccess,
                      onChanged: (val) => setState(() => _enabled = val),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  isTr
                      ? 'Testi yalnızca siz oluşturup bu anahtarı açtığınızda hikaye detayında okurlara görünür.'
                      : 'The quiz stays hidden on the story page until you create questions and enable this switch.',
                  style: FolioTypography.body(fontSize: 13, color: t.inkSecondary),
                ),
              ],
            ),
          ),

          const SizedBox(height: 22),

          // Section 1: Quiz Character Outcomes
          FolioSectionHeader(
            title: isTr ? 'Test Karakterleri' : 'Quiz Characters',
            actionLabel: isTr ? '+ Ekle' : '+ Add',
            onActionTap: () => _addCharacterDialog(isTr),
            padding: EdgeInsets.zero,
            accentColor: t.petrolTeal,
          ),
          const SizedBox(height: 10),
          if (_characters.isEmpty)
            FolioBentoCard(
              padding: const EdgeInsets.all(16),
              onTap: () => _addCharacterDialog(isTr),
              child: Row(
                children: [
                  Icon(Icons.person_add_alt_1_rounded, color: t.petrolTeal),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      isTr
                          ? 'Soruların puan vereceği karakterleri ekleyin.'
                          : 'Add at least 2 characters for quiz outcomes.',
                      style: FolioTypography.body(
                          fontSize: 13.5, color: t.inkSecondary),
                    ),
                  ),
                ],
              ),
            )
          else
            ..._characters.asMap().entries.map((entry) {
              final idx = entry.key;
              final ch = entry.value;
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: FolioBentoCard(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          FolioMonoBadge(
                            label: folioUpper(
                              context,
                              '${isTr ? 'Karakter' : 'Character'} ${idx + 1}',
                            ),
                            backgroundColor:
                                t.petrolTeal.withValues(alpha: 0.12),
                            textColor: t.petrolTeal,
                            borderColor: t.petrolTeal.withValues(alpha: 0.3),
                            fontSize: 10,
                          ),
                          const Spacer(),
                          if (_characters.length > 2)
                            IconButton(
                              onPressed: () =>
                                  setState(() => _characters.removeAt(idx)),
                              icon: Icon(Icons.delete_outline_rounded,
                                  color: t.statusDanger, size: 20),
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints(),
                              style: IconButton.styleFrom(
                                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                minimumSize: const Size(28, 28),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: ch.nameController,
                        onChanged: (_) => setState(() {}),
                        decoration: InputDecoration(
                          hintText: isTr ? 'Karakter adı' : 'Character name',
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: ch.descController,
                        maxLines: 2,
                        maxLength: 240,
                        decoration: InputDecoration(
                          hintText: isTr
                              ? 'Sonuç açıklaması (Örn: Soğukkanlı stratejist...)'
                              : 'Result bio shown to matching readers...',
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),

          const SizedBox(height: 22),

          // Section 2: Questions
          FolioSectionHeader(
            title: isTr ? 'Test Soruları' : 'Quiz Questions',
            actionLabel: isTr ? '+ Soru Ekle' : '+ Add Question',
            onActionTap: () {
              setState(() => _questions.add(_newQuestionTemplate()));
            },
            padding: EdgeInsets.zero,
            accentColor: t.signalCoral,
          ),
          const SizedBox(height: 10),

          ..._questions.asMap().entries.map((qEntry) {
            final qi = qEntry.key;
            final q = qEntry.value;
            return Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: FolioBentoCard(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        FolioMonoBadge(
                          label: folioUpper(
                            context,
                            '${isTr ? 'Soru' : 'Question'} ${qi + 1}',
                          ),
                          backgroundColor:
                              t.signalCoral.withValues(alpha: 0.12),
                          textColor: t.signalCoral,
                          borderColor: t.signalCoral.withValues(alpha: 0.34),
                        ),
                        const Spacer(),
                        if (_questions.length > 1)
                          IconButton(
                            onPressed: () =>
                                setState(() => _questions.removeAt(qi)),
                            icon: Icon(Icons.delete_outline_rounded,
                                color: t.statusDanger, size: 20),
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(),
                            style: IconButton.styleFrom(
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              minimumSize: const Size(28, 28),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: q.questionController,
                      maxLines: 2,
                      decoration: InputDecoration(
                        hintText: isTr
                            ? 'Okura sorulacak soruyu yazın...'
                            : 'Write the question for your readers...',
                      ),
                    ),
                    const SizedBox(height: 12),
                    ...q.options.asMap().entries.map((oEntry) {
                      final oi = oEntry.key;
                      final opt = oEntry.value;
                      final letter = String.fromCharCode(65 + oi);
                      final validIds = _characters.map((c) => c.id).toSet();
                      final dropdownValue =
                          (opt.characterId != null && validIds.contains(opt.characterId))
                              ? opt.characterId
                              : (_characters.isNotEmpty
                                  ? _characters.first.id
                                  : null);
                      if (dropdownValue != null && opt.characterId != dropdownValue) {
                        opt.characterId = dropdownValue;
                      }
                      return Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: t.surfaceElevated,
                          borderRadius:
                              BorderRadius.circular(FolioMetrics.midRadius),
                          border: Border.all(
                            color: t.borderSubtle,
                            width: FolioMetrics.hairline,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                FolioMonoBadge(
                                  label: '${isTr ? 'SEÇENEK' : 'OPTION'} $letter',
                                  backgroundColor: t.contrastBlock,
                                  textColor: t.contrastInk,
                                  fontSize: 9.5,
                                ),
                                const Spacer(),
                                if (q.options.length > 2)
                                  GestureDetector(
                                    onTap: () => setState(
                                        () => q.options.removeAt(oi)),
                                    child: Icon(Icons.close_rounded,
                                        size: 18, color: t.inkMuted),
                                  ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            TextField(
                              controller: opt.textController,
                              decoration: InputDecoration(
                                filled: true,
                                fillColor: t.surfaceCard,
                                hintText: isTr
                                    ? 'Cevap metni...'
                                    : 'Answer option...',
                              ),
                            ),
                            if (_characters.isNotEmpty) ...[
                              const SizedBox(height: 8),
                              DropdownButtonFormField<String>(
                                initialValue: dropdownValue,
                                isExpanded: true,
                                decoration: InputDecoration(
                                  filled: true,
                                  fillColor: t.surfaceCard,
                                  contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 10),
                                  prefixIcon: Icon(
                                    Icons.person_pin_circle_outlined,
                                    size: 18,
                                    color: t.petrolTeal,
                                  ),
                                ),
                                items: _characters.map((ch) {
                                  final cName = ch.nameController.text.trim();
                                  return DropdownMenuItem<String>(
                                    value: ch.id,
                                    child: Text(
                                      cName.isEmpty
                                          ? (isTr ? 'İsimsiz' : 'Unnamed')
                                          : '${isTr ? 'Puan:' : 'Match:'} $cName',
                                      overflow: TextOverflow.ellipsis,
                                      style: FolioTypography.body(
                                          fontSize: 13, color: t.inkPrimary),
                                    ),
                                  );
                                }).toList(),
                                onChanged: (val) {
                                  if (val == null) return;
                                  final ch = _characters.firstWhere(
                                      (c) => c.id == val,
                                      orElse: () => _characters.first);
                                  setState(() {
                                    opt.characterId = ch.id;
                                    opt.characterName =
                                        ch.nameController.text.trim();
                                  });
                                },
                              ),
                            ],
                          ],
                        ),
                      );
                    }),
                    if (q.options.length < 4)
                      Align(
                        alignment: Alignment.centerLeft,
                        child: TextButton.icon(
                          onPressed: () {
                            final c = _characters.isNotEmpty
                                ? _characters[
                                    q.options.length % _characters.length]
                                : null;
                            setState(() {
                              q.options.add(_EditableOption(
                                characterId: c?.id,
                                characterName: c?.nameController.text,
                              ));
                            });
                          },
                          icon: Icon(Icons.add_rounded,
                              size: 18, color: t.petrolTeal),
                          label: Text(
                            isTr ? 'Seçenek Ekle' : 'Add Option',
                            style: FolioTypography.body(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: t.petrolTeal,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
          decoration: BoxDecoration(
            color: t.surfaceCard,
            border: Border(
              top: BorderSide(color: t.borderSubtle, width: FolioMetrics.hairline),
            ),
          ),
          child: FolioTactileButton(
            label: _isSaving
                ? (isTr ? 'Kaydediliyor...' : 'Saving...')
                : (isTr ? 'Testi Kaydet' : 'Save Quiz'),
            leadingIcon: Icons.check_circle_outline_rounded,
            variant: FolioButtonVariant.primaryCoral,
            onPressed: _isSaving ? null : () => _saveQuiz(isTr),
          ),
        ),
      ),
    );
  }
}

class _EditableQuizChar {
  final String id;
  final TextEditingController nameController;
  final TextEditingController roleController;
  final TextEditingController descController;
  final String imageUrl;

  _EditableQuizChar({
    required this.id,
    String name = '',
    String role = '',
    String description = '',
    this.imageUrl = '',
  })  : nameController = TextEditingController(text: name),
        roleController = TextEditingController(text: role),
        descController = TextEditingController(text: description);

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': nameController.text.trim(),
        'role': roleController.text.trim(),
        'description': descController.text.trim(),
        if (imageUrl.isNotEmpty) 'imageUrl': imageUrl,
      };

  void dispose() {
    nameController.dispose();
    roleController.dispose();
    descController.dispose();
  }
}

class _EditableQuestion {
  final TextEditingController questionController;
  final List<_EditableOption> options;

  _EditableQuestion({
    String questionText = '',
    required this.options,
  }) : questionController = TextEditingController(text: questionText);

  void dispose() {
    questionController.dispose();
    for (final o in options) {
      o.dispose();
    }
  }
}

class _EditableOption {
  final TextEditingController textController;
  String? characterId;
  String? characterName;

  _EditableOption({
    String text = '',
    this.characterId,
    this.characterName,
  }) : textController = TextEditingController(text: text);

  void dispose() {
    textController.dispose();
  }
}
