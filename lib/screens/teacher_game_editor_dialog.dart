import 'package:flutter/material.dart';
import '../models/unit_seed_bundle.dart';
import '../models/vocab_models.dart';

/// Teacher .exe dialog for editing any data-driven mini-game specification
/// ([SorterGameSpec], [QuizDetectiveGameSpec], [SentenceBuilderGameSpec],
/// or [WordScrambleGameSpec]).
class TeacherGameEditorDialog extends StatefulWidget {
  final String gameId;
  final UnitDataGameSpec initialSpec;
  final UnitDataGameSpec? defaultSpec;
  final ValueChanged<UnitDataGameSpec> onSaved;
  final VoidCallback? onResetToDefault;

  const TeacherGameEditorDialog({
    super.key,
    required this.gameId,
    required this.initialSpec,
    this.defaultSpec,
    required this.onSaved,
    this.onResetToDefault,
  });

  @override
  State<TeacherGameEditorDialog> createState() =>
      _TeacherGameEditorDialogState();
}

class _TeacherGameEditorDialogState extends State<TeacherGameEditorDialog>
    with SingleTickerProviderStateMixin {
  late TextEditingController _titleCtrl;
  late TextEditingController _subtitleCtrl;
  late TextEditingController _instructionsCtrl;

  // Working copies of spec-specific items
  late List<SorterCategory> _sorterCategories;
  late List<SorterItem> _sorterItems;
  bool _sorterAutoSpeak = false;
  bool _sorterShuffle = true;

  late List<QuizDetectiveItem> _quizItems;
  String? _quizBannerText;
  String? _quizRefImage;

  late List<SentenceBuilderItem> _sentenceItems;
  late List<WordScrambleItem> _scrambleItems;

  TabController? _sorterTabController;
  bool _resetToDefaultRequested = false;

  @override
  void initState() {
    super.initState();
    _titleCtrl = TextEditingController();
    _subtitleCtrl = TextEditingController();
    _instructionsCtrl = TextEditingController();
    _loadFromSpec(widget.initialSpec);
    if (widget.initialSpec is SorterGameSpec) {
      _sorterTabController = TabController(length: 2, vsync: this);
    }
  }

  void _loadFromSpec(UnitDataGameSpec spec) {
    _titleCtrl.text = spec.title;
    _subtitleCtrl.text = spec.subtitle;
    _instructionsCtrl.text = spec.instructions ?? '';

    _sorterCategories = [];
    _sorterItems = [];
    _quizItems = [];
    _sentenceItems = [];
    _scrambleItems = [];

    switch (spec) {
      case SorterGameSpec():
        _sorterCategories = List<SorterCategory>.from(spec.categories);
        _sorterItems = List<SorterItem>.from(spec.items);
        _sorterAutoSpeak = spec.autoSpeakOnShow;
        _sorterShuffle = spec.shuffleItems;
      case QuizDetectiveGameSpec():
        _quizItems = List<QuizDetectiveItem>.from(spec.items);
        _quizBannerText = spec.referenceBannerText;
        _quizRefImage = spec.referenceImageAsset;
      case SentenceBuilderGameSpec():
        _sentenceItems = List<SentenceBuilderItem>.from(spec.items);
      case WordScrambleGameSpec():
        _scrambleItems = List<WordScrambleItem>.from(spec.items);
    }
  }

  @override
  void dispose() {
    _sorterTabController?.dispose();
    _titleCtrl.dispose();
    _subtitleCtrl.dispose();
    _instructionsCtrl.dispose();
    super.dispose();
  }

  String _specTypeLabel(UnitDataGameSpec spec) {
    return switch (spec) {
      SorterGameSpec() => 'Category Sorter',
      QuizDetectiveGameSpec() => 'Quiz Detective',
      SentenceBuilderGameSpec() => 'Sentence Builder',
      WordScrambleGameSpec() => 'Word Scramble',
    };
  }

  UnitDataGameSpec _buildUpdatedSpec() {
    final title = _titleCtrl.text.trim().isEmpty
        ? widget.initialSpec.title
        : _titleCtrl.text.trim();
    final subtitle = _subtitleCtrl.text.trim();
    final rawInstructions = _instructionsCtrl.text.trim();
    final instructions = rawInstructions.isEmpty ? null : rawInstructions;

    final base = widget.initialSpec;
    return switch (base) {
      SorterGameSpec() => SorterGameSpec(
          title: title,
          subtitle: subtitle,
          instructions: instructions,
          completionTitle: base.completionTitle,
          completionSubtitle: base.completionSubtitle,
          categories: List<SorterCategory>.unmodifiable(_sorterCategories),
          items: List<SorterItem>.unmodifiable(_sorterItems),
          autoSpeakOnShow: _sorterAutoSpeak,
          shuffleItems: _sorterShuffle,
        ),
      QuizDetectiveGameSpec() => QuizDetectiveGameSpec(
          title: title,
          subtitle: subtitle,
          instructions: instructions,
          completionTitle: base.completionTitle,
          completionSubtitle: base.completionSubtitle,
          items: List<QuizDetectiveItem>.unmodifiable(_quizItems),
          referenceBannerText: _quizBannerText,
          referenceImageAsset: _quizRefImage,
        ),
      SentenceBuilderGameSpec() => SentenceBuilderGameSpec(
          title: title,
          subtitle: subtitle,
          instructions: instructions,
          completionTitle: base.completionTitle,
          completionSubtitle: base.completionSubtitle,
          items: List<SentenceBuilderItem>.unmodifiable(_sentenceItems),
        ),
      WordScrambleGameSpec() => WordScrambleGameSpec(
          title: title,
          subtitle: subtitle,
          instructions: instructions,
          completionTitle: base.completionTitle,
          completionSubtitle: base.completionSubtitle,
          items: List<WordScrambleItem>.unmodifiable(_scrambleItems),
        ),
    };
  }

  void _handleResetToDefault() {
    final source = widget.defaultSpec ?? widget.initialSpec;
    setState(() {
      _loadFromSpec(source);
      _resetToDefaultRequested = true;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Restored default game content. Click Save to apply.'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _handleSave() {
    if (_resetToDefaultRequested && widget.onResetToDefault != null) {
      widget.onResetToDefault!();
    } else {
      widget.onSaved(_buildUpdatedSpec());
    }
    Navigator.pop(context);
  }

  // --------------------------------------------------------------------------
  // SORTER EDITORS
  // --------------------------------------------------------------------------
  void _showSorterCategoryDialog({int? editIndex}) {
    final existing = editIndex != null ? _sorterCategories[editIndex] : null;
    final idCtrl = TextEditingController(
      text: existing?.id ?? 'cat_${_sorterCategories.length + 1}',
    );
    final labelCtrl = TextEditingController(text: existing?.label ?? '');
    final colorCtrl =
        TextEditingController(text: existing?.colorHex ?? '#4F46E5');

    showDialog(
      context: context,
      builder: (ctx) {
        final screenSize = MediaQuery.sizeOf(ctx);
        final isNarrow = screenSize.width < 420;
        final isShort = screenSize.height < 480;
        return AlertDialog(
          insetPadding: EdgeInsets.symmetric(
            horizontal: isNarrow ? 12 : 24,
            vertical: isShort ? 10 : 24,
          ),
          title: Text(existing == null ? 'Add Category' : 'Edit Category'),
          content: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: SizedBox(
              width: double.maxFinite,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: labelCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Category Label',
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: idCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Category ID (e.g. cat_a)',
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: colorCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Color Hex (e.g. #4F46E5)',
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                final label = labelCtrl.text.trim();
                final id = idCtrl.text.trim();
                if (label.isEmpty || id.isEmpty) return;
                final hex = colorCtrl.text.trim().isEmpty
                    ? '#4F46E5'
                    : colorCtrl.text.trim();
                final updated = SorterCategory(
                  id: id,
                  label: label,
                  colorHex: hex,
                  iconName: existing?.iconName ?? 'folder',
                );
                setState(() {
                  _resetToDefaultRequested = false;
                  if (editIndex != null) {
                    final oldId = existing!.id;
                    _sorterCategories[editIndex] = updated;
                    if (oldId != id) {
                      _sorterItems = _sorterItems
                          .map(
                            (item) => SorterItem(
                              text: item.text,
                              spokenText: item.spokenText,
                              hint: item.hint,
                              correctCategoryId:
                                  item.correctCategoryId == oldId
                                      ? id
                                      : item.correctCategoryId,
                              alternateCategoryIds: item.alternateCategoryIds
                                  .map((alt) => alt == oldId ? id : alt)
                                  .toList(),
                            ),
                          )
                          .toList();
                    }
                  } else {
                    _sorterCategories.add(updated);
                  }
                });
                Navigator.pop(ctx);
              },
              child: const Text('Save Category'),
            ),
          ],
        );
      },
    );
  }

  void _showSorterItemDialog({int? editIndex}) {
    if (_sorterCategories.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Add at least one category before adding items.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }
    final existing = editIndex != null ? _sorterItems[editIndex] : null;
    final textCtrl = TextEditingController(text: existing?.text ?? '');
    final spokenCtrl = TextEditingController(text: existing?.spokenText ?? '');
    final hintCtrl = TextEditingController(text: existing?.hint ?? '');
    String selectedCategoryId = existing != null &&
            _sorterCategories.any((c) => c.id == existing.correctCategoryId)
        ? existing.correctCategoryId
        : _sorterCategories.first.id;

    showDialog(
      context: context,
      builder: (ctx) {
        final screenSize = MediaQuery.sizeOf(ctx);
        final isNarrow = screenSize.width < 420;
        final isShort = screenSize.height < 480;
        return StatefulBuilder(
          builder: (ctx, setDialogState) => AlertDialog(
            insetPadding: EdgeInsets.symmetric(
              horizontal: isNarrow ? 12 : 24,
              vertical: isShort ? 10 : 24,
            ),
            title: Text(existing == null ? 'Add Sorter Item' : 'Edit Sorter Item'),
            content: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: SizedBox(
                width: double.maxFinite,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextField(
                        controller: textCtrl,
                        decoration: const InputDecoration(
                          labelText: 'Item Text',
                        ),
                      ),
                      const SizedBox(height: 10),
                      DropdownButtonFormField<String>(
                        initialValue: selectedCategoryId,
                        isExpanded: true,
                        decoration: const InputDecoration(
                          labelText: 'Correct Category',
                        ),
                        items: _sorterCategories
                            .map(
                              (c) => DropdownMenuItem<String>(
                                value: c.id,
                                child: Text(
                                  c.label,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            )
                            .toList(),
                        onChanged: (v) {
                          if (v != null) {
                            setDialogState(() => selectedCategoryId = v);
                          }
                        },
                      ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: hintCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Hint (Optional)',
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: spokenCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Spoken Text Override (Optional)',
                    ),
                  ),
                ],
              ),
            ),
          ),
            ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                final text = textCtrl.text.trim();
                if (text.isEmpty) return;
                final spoken = spokenCtrl.text.trim();
                final hint = hintCtrl.text.trim();
                final updated = SorterItem(
                  text: text,
                  spokenText: spoken.isEmpty ? null : spoken,
                  hint: hint.isEmpty ? null : hint,
                  correctCategoryId: selectedCategoryId,
                  alternateCategoryIds: existing?.alternateCategoryIds ?? const [],
                );
                setState(() {
                  _resetToDefaultRequested = false;
                  if (editIndex != null) {
                    _sorterItems[editIndex] = updated;
                  } else {
                    _sorterItems.add(updated);
                  }
                });
                Navigator.pop(ctx);
              },
              child: const Text('Save Item'),
            ),
          ],
        ),
        );
      },
    );
  }

  // --------------------------------------------------------------------------
  // QUIZ DETECTIVE EDITOR
  // --------------------------------------------------------------------------
  void _showQuizItemDialog({int? editIndex}) {
    final existing = editIndex != null ? _quizItems[editIndex] : null;
    final questionCtrl = TextEditingController(text: existing?.question ?? '');
    final clueCtrl = TextEditingController(text: existing?.clueText ?? '');
    final expCtrl = TextEditingController(text: existing?.explanation ?? '');
    final choiceCount = existing != null && existing.choices.length > 4
        ? existing.choices.length
        : 4;
    final choiceCtrls = List.generate(
      choiceCount,
      (i) => TextEditingController(
        text: existing != null && i < existing.choices.length
            ? existing.choices[i]
            : '',
      ),
    );
    int correctIdx = existing?.correctIndex ?? 0;

    showDialog(
      context: context,
      builder: (ctx) {
        final screenSize = MediaQuery.sizeOf(ctx);
        final isNarrow = screenSize.width < 420;
        final isShort = screenSize.height < 480;
        return StatefulBuilder(
          builder: (ctx, setDialogState) => AlertDialog(
            insetPadding: EdgeInsets.symmetric(
              horizontal: isNarrow ? 12 : 24,
              vertical: isShort ? 10 : 24,
            ),
            title: Text(existing == null ? 'Add Quiz Question' : 'Edit Quiz Question'),
            content: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: SizedBox(
                width: double.maxFinite,
                child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: questionCtrl,
                    maxLines: 2,
                    decoration: const InputDecoration(
                      labelText: 'Question Prompt',
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: clueCtrl,
                    maxLines: 2,
                    decoration: const InputDecoration(
                      labelText: 'Clue / Context Text (Optional)',
                    ),
                  ),
                  const SizedBox(height: 12),
                  for (int i = 0; i < choiceCtrls.length; i++) ...[
                    Row(
                      children: [
                        Radio<int>(
                          value: i,
                          groupValue: correctIdx,
                          onChanged: (v) {
                            if (v != null) {
                              setDialogState(() => correctIdx = v);
                            }
                          },
                        ),
                        Expanded(
                          child: TextField(
                            controller: choiceCtrls[i],
                            decoration: InputDecoration(
                              labelText:
                                  'Option ${String.fromCharCode(65 + i)}${correctIdx == i ? ' (Correct Answer)' : ''}',
                              isDense: true,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                  ],
                  TextField(
                    controller: expCtrl,
                    maxLines: 2,
                    decoration: const InputDecoration(
                      labelText: 'Explanation (Optional)',
                    ),
                  ),
                ],
              ),
            ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                final question = questionCtrl.text.trim();
                if (question.isEmpty) return;
                final choices = choiceCtrls
                    .map((c) => c.text.trim())
                    .where((s) => s.isNotEmpty)
                    .toList();
                if (choices.length < 2) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Please enter at least 2 answer options.'),
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                  return;
                }
                final safeCorrect =
                    correctIdx.clamp(0, choices.length - 1);
                final updated = QuizDetectiveItem(
                  clueText: clueCtrl.text.trim(),
                  promptImageAsset: existing?.promptImageAsset,
                  question: question,
                  choices: choices,
                  correctIndex: safeCorrect,
                  explanation: expCtrl.text.trim(),
                  spokenText: existing?.spokenText,
                  voiceGender: existing?.voiceGender,
                );
                setState(() {
                  _resetToDefaultRequested = false;
                  if (editIndex != null) {
                    _quizItems[editIndex] = updated;
                  } else {
                    _quizItems.add(updated);
                  }
                });
                Navigator.pop(ctx);
              },
              child: const Text('Save Question'),
            ),
          ],
        ),
        );
      },
    );
  }

  // --------------------------------------------------------------------------
  // SENTENCE BUILDER EDITOR
  // --------------------------------------------------------------------------
  void _showSentenceItemDialog({int? editIndex}) {
    final existing = editIndex != null ? _sentenceItems[editIndex] : null;
    final promptCtrl = TextEditingController(text: existing?.prompt ?? '');
    final answerCtrl =
        TextEditingController(text: existing?.answerSentence ?? '');
    final tilesCtrl = TextEditingController(
      text: existing != null && existing.wordTiles.isNotEmpty
          ? existing.wordTiles.join(', ')
          : '',
    );
    final choicesCtrl = TextEditingController(
      text: existing != null && existing.choiceOptions.isNotEmpty
          ? existing.choiceOptions.join('\n')
          : '',
    );
    final expCtrl = TextEditingController(text: existing?.explanation ?? '');
    bool isChoiceMode = existing?.isChoiceMode ?? false;
    int correctChoiceIdx = existing?.correctChoiceIndex ?? 0;

    showDialog(
      context: context,
      builder: (ctx) {
        final screenSize = MediaQuery.sizeOf(ctx);
        final isNarrow = screenSize.width < 420;
        final isShort = screenSize.height < 480;
        return StatefulBuilder(
          builder: (ctx, setDialogState) => AlertDialog(
            insetPadding: EdgeInsets.symmetric(
              horizontal: isNarrow ? 12 : 24,
              vertical: isShort ? 10 : 24,
            ),
            title: Text(
              existing == null ? 'Add Sentence Item' : 'Edit Sentence Item',
            ),
            content: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: SizedBox(
                width: double.maxFinite,
                child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextField(
                    controller: promptCtrl,
                    maxLines: 2,
                    decoration: const InputDecoration(
                      labelText: 'Prompt / Question',
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: answerCtrl,
                    maxLines: 2,
                    decoration: const InputDecoration(
                      labelText: 'Target Answer Sentence',
                    ),
                  ),
                  const SizedBox(height: 10),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Multiple-Choice Mode (instead of Word Tiles)'),
                    value: isChoiceMode,
                    onChanged: (val) =>
                        setDialogState(() => isChoiceMode = val),
                  ),
                  if (!isChoiceMode) ...[
                    TextField(
                      controller: tilesCtrl,
                      maxLines: 2,
                      decoration: const InputDecoration(
                        labelText: 'Word Tiles (comma-separated)',
                        hintText: 'e.g. I, usually, wake up, at 6 AM.',
                      ),
                    ),
                    const SizedBox(height: 6),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton.icon(
                        icon: const Icon(Icons.auto_fix_high, size: 16),
                        label: const Text('Split Answer into Tiles'),
                        onPressed: () {
                          final words = answerCtrl.text
                              .trim()
                              .split(RegExp(r'\s+'))
                              .where((w) => w.isNotEmpty)
                              .toList();
                          tilesCtrl.text = words.join(', ');
                        },
                      ),
                    ),
                  ] else ...[
                    TextField(
                      controller: choicesCtrl,
                      maxLines: 4,
                      decoration: const InputDecoration(
                        labelText: 'Choice Options (one per line)',
                      ),
                    ),
                    const SizedBox(height: 8),
                    DropdownButtonFormField<int>(
                      initialValue: correctChoiceIdx,
                      isExpanded: true,
                      decoration: const InputDecoration(
                        labelText: 'Correct Choice Index (0-based)',
                      ),
                      items: List.generate(
                        4,
                        (i) => DropdownMenuItem(
                          value: i,
                          child: Text('Choice ${i + 1}'),
                        ),
                      ),
                      onChanged: (v) {
                        if (v != null) {
                          setDialogState(() => correctChoiceIdx = v);
                        }
                      },
                    ),
                  ],
                  const SizedBox(height: 10),
                  TextField(
                    controller: expCtrl,
                    maxLines: 2,
                    decoration: const InputDecoration(
                      labelText: 'Explanation (Optional)',
                    ),
                  ),
                ],
              ),
            ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                final prompt = promptCtrl.text.trim();
                final answer = answerCtrl.text.trim();
                if (prompt.isEmpty || answer.isEmpty) return;

                List<String> tiles = const [];
                List<String> choices = const [];
                int? choiceIndex;

                if (isChoiceMode) {
                  choices = choicesCtrl.text
                      .split('\n')
                      .map((e) => e.trim())
                      .where((e) => e.isNotEmpty)
                      .toList();
                  if (choices.isEmpty) {
                    choices = [answer];
                  }
                  choiceIndex = correctChoiceIdx.clamp(0, choices.length - 1);
                } else {
                  tiles = tilesCtrl.text
                      .split(',')
                      .map((e) => e.trim())
                      .where((e) => e.isNotEmpty)
                      .toList();
                  if (tiles.isEmpty) {
                    tiles = answer
                        .split(RegExp(r'\s+'))
                        .where((w) => w.isNotEmpty)
                        .toList();
                  }
                }

                final exp = expCtrl.text.trim();
                final updated = SentenceBuilderItem(
                  prompt: prompt,
                  wordTiles: tiles,
                  choiceOptions: choices,
                  correctChoiceIndex: choiceIndex,
                  answerSentence: answer,
                  audioHint: existing?.audioHint,
                  explanation: exp.isEmpty ? null : exp,
                  shuffleTiles: existing?.shuffleTiles ?? true,
                );
                setState(() {
                  _resetToDefaultRequested = false;
                  if (editIndex != null) {
                    _sentenceItems[editIndex] = updated;
                  } else {
                    _sentenceItems.add(updated);
                  }
                });
                Navigator.pop(ctx);
              },
              child: const Text('Save Sentence'),
            ),
          ],
        ),
        );
      },
    );
  }

  // --------------------------------------------------------------------------
  // WORD SCRAMBLE EDITOR
  // --------------------------------------------------------------------------
  void _showScrambleItemDialog({int? editIndex}) {
    final existing = editIndex != null ? _scrambleItems[editIndex] : null;
    final wordCtrl = TextEditingController(text: existing?.targetWord ?? '');
    final clueCtrl = TextEditingController(text: existing?.clue ?? '');
    final hintCtrl = TextEditingController(text: existing?.hint ?? '');
    final meaningCtrl = TextEditingController(text: existing?.meaning ?? '');
    final scrambledCtrl =
        TextEditingController(text: existing?.scrambledLetters ?? '');
    bool showFirstLetter = existing?.showFirstLetterCue ?? true;

    showDialog(
      context: context,
      builder: (ctx) {
        final screenSize = MediaQuery.sizeOf(ctx);
        final isNarrow = screenSize.width < 420;
        final isShort = screenSize.height < 480;
        return StatefulBuilder(
          builder: (ctx, setDialogState) => AlertDialog(
            insetPadding: EdgeInsets.symmetric(
              horizontal: isNarrow ? 12 : 24,
              vertical: isShort ? 10 : 24,
            ),
            title: Text(existing == null ? 'Add Scramble Word' : 'Edit Scramble Word'),
            content: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: SizedBox(
                width: double.maxFinite,
                child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: wordCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Target Word',
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: clueCtrl,
                    maxLines: 2,
                    decoration: const InputDecoration(
                      labelText: 'Clue / Definition',
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: hintCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Hint (Optional)',
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: meaningCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Category / Meaning Note (Optional)',
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: scrambledCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Custom Scrambled Letters (Optional)',
                    ),
                  ),
                  const SizedBox(height: 6),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Show First Letter Cue'),
                    value: showFirstLetter,
                    onChanged: (v) =>
                        setDialogState(() => showFirstLetter = v),
                  ),
                ],
              ),
            ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                final word = wordCtrl.text.trim();
                final clue = clueCtrl.text.trim();
                if (word.isEmpty) return;
                final hint = hintCtrl.text.trim();
                final meaning = meaningCtrl.text.trim();
                final scrambled = scrambledCtrl.text.trim();
                final updated = WordScrambleItem(
                  targetWord: word,
                  scrambledLetters: scrambled.isEmpty ? null : scrambled,
                  clue: clue.isEmpty ? word : clue,
                  meaning: meaning.isEmpty ? null : meaning,
                  imageAsset: existing?.imageAsset,
                  iconName: existing?.iconName,
                  showFirstLetterCue: showFirstLetter,
                  hint: hint.isEmpty ? null : hint,
                );
                setState(() {
                  _resetToDefaultRequested = false;
                  if (editIndex != null) {
                    _scrambleItems[editIndex] = updated;
                  } else {
                    _scrambleItems.add(updated);
                  }
                });
                Navigator.pop(ctx);
              },
              child: const Text('Save Word'),
            ),
          ],
        ),
        );
      },
    );
  }

  // --------------------------------------------------------------------------
  // BODY BUILDERS
  // --------------------------------------------------------------------------
  Widget _buildTypeSpecificBody() {
    return switch (widget.initialSpec) {
      SorterGameSpec() => _buildSorterEditorBody(),
      QuizDetectiveGameSpec() => _buildQuizEditorBody(),
      SentenceBuilderGameSpec() => _buildSentenceEditorBody(),
      WordScrambleGameSpec() => _buildScrambleEditorBody(),
    };
  }

  Widget _buildSorterEditorBody() {
    return Column(
      children: [
        TabBar(
          controller: _sorterTabController,
          labelColor: Colors.indigo,
          tabs: [
            Tab(text: 'Items (${_sorterItems.length})'),
            Tab(text: 'Categories (${_sorterCategories.length})'),
          ],
        ),
        Expanded(
          child: TabBarView(
            controller: _sorterTabController,
            children: [
              // Items tab
              Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: FilledButton.tonalIcon(
                        icon: const Icon(Icons.add),
                        label: const Text('Add Sorter Item'),
                        onPressed: () => _showSorterItemDialog(),
                      ),
                    ),
                  ),
                  Expanded(
                    child: _sorterItems.isEmpty
                        ? const Center(child: Text('No items yet.'))
                        : ListView.separated(
                            itemCount: _sorterItems.length,
                            separatorBuilder: (_, __) =>
                                const SizedBox(height: 6),
                            itemBuilder: (ctx, i) {
                              final item = _sorterItems[i];
                              final catLabel = _sorterCategories
                                      .cast<SorterCategory?>()
                                      .firstWhere(
                                        (c) => c?.id == item.correctCategoryId,
                                        orElse: () => null,
                                      )
                                      ?.label ??
                                  item.correctCategoryId;
                              return Card(
                                child: ListTile(
                                  title: Text(
                                    item.text,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.w600),
                                  ),
                                  subtitle: Text(
                                    'Category: $catLabel${item.hint != null ? ' • Hint: ${item.hint}' : ''}',
                                  ),
                                  trailing: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      IconButton(
                                        tooltip: 'Edit Item',
                                        icon: const Icon(Icons.edit),
                                        onPressed: () =>
                                            _showSorterItemDialog(editIndex: i),
                                      ),
                                      IconButton(
                                        tooltip: 'Delete Item',
                                        icon: const Icon(Icons.delete_outline,
                                            color: Colors.red),
                                        onPressed: () {
                                          setState(() {
                                            _resetToDefaultRequested = false;
                                            _sorterItems.removeAt(i);
                                          });
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                  ),
                ],
              ),
              // Categories tab
              Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Align(
                      alignment: Alignment.centerRight,
                      child: FilledButton.tonalIcon(
                        icon: const Icon(Icons.add),
                        label: const Text('Add Category'),
                        onPressed: () => _showSorterCategoryDialog(),
                      ),
                    ),
                  ),
                  Expanded(
                    child: _sorterCategories.isEmpty
                        ? const Center(child: Text('No categories yet.'))
                        : ListView.separated(
                            itemCount: _sorterCategories.length,
                            separatorBuilder: (_, __) =>
                                const SizedBox(height: 6),
                            itemBuilder: (ctx, i) {
                              final cat = _sorterCategories[i];
                              return Card(
                                child: ListTile(
                                  title: Text(
                                    cat.label,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.w600),
                                  ),
                                  subtitle:
                                      Text('ID: ${cat.id} • Color: ${cat.colorHex}'),
                                  trailing: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      IconButton(
                                        tooltip: 'Edit Category',
                                        icon: const Icon(Icons.edit),
                                        onPressed: () =>
                                            _showSorterCategoryDialog(
                                                editIndex: i),
                                      ),
                                      IconButton(
                                        tooltip: 'Delete Category',
                                        icon: const Icon(Icons.delete_outline,
                                            color: Colors.red),
                                        onPressed: _sorterCategories.length <= 1
                                            ? null
                                            : () {
                                                setState(() {
                                                  _resetToDefaultRequested =
                                                      false;
                                                  final removedId = cat.id;
                                                  _sorterCategories.removeAt(i);
                                                  final fallbackId =
                                                      _sorterCategories.first.id;
                                                  _sorterItems = _sorterItems
                                                      .map(
                                                        (it) => it.correctCategoryId ==
                                                                removedId
                                                            ? SorterItem(
                                                                text: it.text,
                                                                spokenText:
                                                                    it.spokenText,
                                                                hint: it.hint,
                                                                correctCategoryId:
                                                                    fallbackId,
                                                                alternateCategoryIds: it
                                                                    .alternateCategoryIds,
                                                              )
                                                            : it,
                                                      )
                                                      .toList();
                                                });
                                              },
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSectionActionHeader({
    required String title,
    required String buttonLabel,
    required VoidCallback onPressed,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: SizedBox(
        width: double.infinity,
        child: Wrap(
          spacing: 8,
          runSpacing: 6,
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            FilledButton.tonalIcon(
              icon: const Icon(Icons.add),
              label: Text(buttonLabel),
              onPressed: onPressed,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuizEditorBody() {
    return Column(
      children: [
        _buildSectionActionHeader(
          title: 'Questions (${_quizItems.length})',
          buttonLabel: 'Add Question',
          onPressed: () => _showQuizItemDialog(),
        ),
        Expanded(
          child: _quizItems.isEmpty
              ? const Center(child: Text('No questions yet.'))
              : ListView.separated(
                  itemCount: _quizItems.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 6),
                  itemBuilder: (ctx, i) {
                    final q = _quizItems[i];
                    final answerText = q.correctIndex >= 0 &&
                            q.correctIndex < q.choices.length
                        ? q.choices[q.correctIndex]
                        : '';
                    return Card(
                      child: ListTile(
                        title: Text(
                          '${i + 1}. ${q.question}',
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        subtitle: Text('Answer: $answerText'),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              tooltip: 'Edit Question',
                              icon: const Icon(Icons.edit),
                              onPressed: () => _showQuizItemDialog(editIndex: i),
                            ),
                            IconButton(
                              tooltip: 'Delete Question',
                              icon: const Icon(Icons.delete_outline,
                                  color: Colors.red),
                              onPressed: () {
                                setState(() {
                                  _resetToDefaultRequested = false;
                                  _quizItems.removeAt(i);
                                });
                              },
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildSentenceEditorBody() {
    return Column(
      children: [
        _buildSectionActionHeader(
          title: 'Sentences (${_sentenceItems.length})',
          buttonLabel: 'Add Sentence',
          onPressed: () => _showSentenceItemDialog(),
        ),
        Expanded(
          child: _sentenceItems.isEmpty
              ? const Center(child: Text('No sentence items yet.'))
              : ListView.separated(
                  itemCount: _sentenceItems.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 6),
                  itemBuilder: (ctx, i) {
                    final item = _sentenceItems[i];
                    return Card(
                      child: ListTile(
                        title: Text(
                          '${i + 1}. ${item.prompt}',
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        subtitle: Text(
                          'Answer: ${item.answerSentence} (${item.isChoiceMode ? '${item.choiceOptions.length} choices' : '${item.wordTiles.length} tiles'})',
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              tooltip: 'Edit Sentence',
                              icon: const Icon(Icons.edit),
                              onPressed: () =>
                                  _showSentenceItemDialog(editIndex: i),
                            ),
                            IconButton(
                              tooltip: 'Delete Sentence',
                              icon: const Icon(Icons.delete_outline,
                                  color: Colors.red),
                              onPressed: () {
                                setState(() {
                                  _resetToDefaultRequested = false;
                                  _sentenceItems.removeAt(i);
                                });
                              },
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildScrambleEditorBody() {
    return Column(
      children: [
        _buildSectionActionHeader(
          title: 'Words (${_scrambleItems.length})',
          buttonLabel: 'Add Word',
          onPressed: () => _showScrambleItemDialog(),
        ),
        Expanded(
          child: _scrambleItems.isEmpty
              ? const Center(child: Text('No scramble words yet.'))
              : ListView.separated(
                  itemCount: _scrambleItems.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 6),
                  itemBuilder: (ctx, i) {
                    final item = _scrambleItems[i];
                    return Card(
                      child: ListTile(
                        title: Text(
                          '${i + 1}. ${item.targetWord}',
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        subtitle: Text(
                          'Clue: ${item.clue}${item.hint != null ? ' • Hint: ${item.hint}' : ''}',
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              tooltip: 'Edit Word',
                              icon: const Icon(Icons.edit),
                              onPressed: () =>
                                  _showScrambleItemDialog(editIndex: i),
                            ),
                            IconButton(
                              tooltip: 'Delete Word',
                              icon: const Icon(Icons.delete_outline,
                                  color: Colors.red),
                              onPressed: () {
                                setState(() {
                                  _resetToDefaultRequested = false;
                                  _scrambleItems.removeAt(i);
                                });
                              },
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final typeLabel = _specTypeLabel(widget.initialSpec);
    final screenSize = MediaQuery.sizeOf(context);
    final isNarrow = screenSize.width < 520;
    final isShort = screenSize.height < 640;
    final useScrollableBody = isNarrow ||
        isShort ||
        MediaQuery.textScalerOf(context).scale(14) > 16;

    final titleField = TextField(
      controller: _titleCtrl,
      onChanged: (_) => _resetToDefaultRequested = false,
      decoration: const InputDecoration(
        labelText: 'Game Title',
        isDense: true,
      ),
    );
    final subtitleField = TextField(
      controller: _subtitleCtrl,
      onChanged: (_) => _resetToDefaultRequested = false,
      decoration: const InputDecoration(
        labelText: 'Subtitle',
        isDense: true,
      ),
    );
    final instructionsField = TextField(
      controller: _instructionsCtrl,
      onChanged: (_) => _resetToDefaultRequested = false,
      decoration: const InputDecoration(
        labelText: 'Instructions (Optional)',
        isDense: true,
      ),
    );

    final fieldsBlock = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (isNarrow) ...[
          titleField,
          const SizedBox(height: 8),
          subtitleField,
        ] else
          Row(
            children: [
              Expanded(flex: 2, child: titleField),
              const SizedBox(width: 10),
              Expanded(flex: 2, child: subtitleField),
            ],
          ),
        const SizedBox(height: 8),
        instructionsField,
      ],
    );

    final compactBtnStyle = ButtonStyle(
      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      visualDensity: isNarrow ? VisualDensity.compact : VisualDensity.standard,
    );

    final bottomBar = SizedBox(
      width: double.infinity,
      child: Wrap(
        spacing: 8,
        runSpacing: 6,
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          TextButton.icon(
            style: compactBtnStyle,
            icon: const Icon(Icons.restart_alt),
            label: const Text('Reset to Default'),
            onPressed: _handleResetToDefault,
          ),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              TextButton(
                style: compactBtnStyle,
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancel'),
              ),
              FilledButton.icon(
                style: compactBtnStyle,
                icon: const Icon(Icons.save),
                label: const Text('Save & Sync Game'),
                onPressed: _handleSave,
              ),
            ],
          ),
        ],
      ),
    );

    return Dialog(
      insetPadding: EdgeInsets.all(isNarrow || isShort ? 10 : 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: 820,
          maxHeight: screenSize.height * 0.92 < 720
              ? screenSize.height * 0.92
              : 720,
        ),
        child: Padding(
          padding: EdgeInsets.all(isNarrow || isShort ? 12 : 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.edit_note_rounded,
                      size: 28, color: Colors.indigo),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Edit Game Content — $typeLabel',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: isNarrow ? 15.5 : 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Game ID: ${widget.gameId}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 12,
                            color: Color(0xFF64748B),
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              SizedBox(height: isShort ? 8 : 12),
              if (useScrollableBody)
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        fieldsBlock,
                        const SizedBox(height: 10),
                        SizedBox(
                          height: isShort ? 240 : 300,
                          child: _buildTypeSpecificBody(),
                        ),
                      ],
                    ),
                  ),
                )
              else ...[
                fieldsBlock,
                const SizedBox(height: 10),
                Expanded(child: _buildTypeSpecificBody()),
              ],
              const Divider(height: 12),
              bottomBar,
            ],
          ),
        ),
      ),
    );
  }
}

/// Quick selector & inline editor dialog for a unit's Read-Along passages (Game 5).
class TeacherReadAlongPassageEditorDialog extends StatefulWidget {
  final String unitId;
  final List<ReadAlongPassageModel> passages;
  final ValueChanged<ReadAlongPassageModel> onPassageSaved;
  final VoidCallback? onOpenFullScreen;

  const TeacherReadAlongPassageEditorDialog({
    super.key,
    required this.unitId,
    required this.passages,
    required this.onPassageSaved,
    this.onOpenFullScreen,
  });

  @override
  State<TeacherReadAlongPassageEditorDialog> createState() =>
      _TeacherReadAlongPassageEditorDialogState();
}

class _TeacherReadAlongPassageEditorDialogState
    extends State<TeacherReadAlongPassageEditorDialog> {
  int _selectedIdx = 0;
  late TextEditingController _titleCtrl;
  late TextEditingController _characterCtrl;
  late TextEditingController _textCtrl;

  @override
  void initState() {
    super.initState();
    _titleCtrl = TextEditingController();
    _characterCtrl = TextEditingController();
    _textCtrl = TextEditingController();
    if (widget.passages.isNotEmpty) {
      _loadPassage(0);
    }
  }

  void _loadPassage(int idx) {
    _selectedIdx = idx;
    final p = widget.passages[idx];
    _titleCtrl.text = p.title;
    _characterCtrl.text = p.characterName;
    _textCtrl.text = p.passageText;
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _characterCtrl.dispose();
    _textCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final hasPassages = widget.passages.isNotEmpty;
    final screenSize = MediaQuery.sizeOf(context);
    final isNarrow = screenSize.width < 520;
    final isShort = screenSize.height < 600;
    final useScrollableBody = isNarrow ||
        isShort ||
        MediaQuery.textScalerOf(context).scale(14) > 16;

    final titleField = TextField(
      controller: _titleCtrl,
      decoration: const InputDecoration(
        labelText: 'Passage Title',
        isDense: true,
      ),
    );
    final characterField = TextField(
      controller: _characterCtrl,
      decoration: const InputDecoration(
        labelText: 'Speaker / Character',
        isDense: true,
      ),
    );

    final bottomBar = SizedBox(
      width: double.infinity,
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          if (widget.onOpenFullScreen != null)
            TextButton.icon(
              icon: const Icon(Icons.open_in_new),
              label: const Text('Open Read-Along Screen'),
              onPressed: () {
                Navigator.pop(context);
                widget.onOpenFullScreen!();
              },
            )
          else
            const SizedBox.shrink(),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancel'),
              ),
              if (hasPassages)
                FilledButton.icon(
                  icon: const Icon(Icons.save),
                  label: const Text('Save & Sync Passage'),
                  onPressed: () {
                    final p = widget.passages[_selectedIdx];
                    p.title = _titleCtrl.text.trim();
                    p.characterName = _characterCtrl.text.trim();
                    p.passageText = _textCtrl.text.trim();
                    widget.onPassageSaved(p);
                    Navigator.pop(context);
                  },
                ),
            ],
          ),
        ],
      ),
    );

    return Dialog(
      insetPadding: EdgeInsets.all(isNarrow || isShort ? 10 : 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: 700,
          maxHeight: screenSize.height * 0.90 < 620
              ? screenSize.height * 0.90
              : 620,
        ),
        child: Padding(
          padding: EdgeInsets.all(isNarrow || isShort ? 12 : 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.record_voice_over_rounded,
                      size: 26, color: Colors.indigo),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Edit Read-Along Passages — Unit ${widget.unitId}',
                      style: TextStyle(
                        fontSize: isNarrow ? 15.5 : 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              if (!hasPassages)
                const Expanded(
                  child: Center(
                    child: Text('No Read-Along passages found for this unit.'),
                  ),
                )
              else if (useScrollableBody)
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (widget.passages.length > 1) ...[
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: List.generate(widget.passages.length, (i) {
                              final p = widget.passages[i];
                              return ChoiceChip(
                                label: Text(
                                  p.characterName.isNotEmpty
                                      ? p.characterName
                                      : p.title,
                                ),
                                selected: _selectedIdx == i,
                                onSelected: (_) =>
                                    setState(() => _loadPassage(i)),
                              );
                            }),
                          ),
                          const SizedBox(height: 10),
                        ],
                        if (isNarrow) ...[
                          titleField,
                          const SizedBox(height: 8),
                          characterField,
                        ] else
                          Row(
                            children: [
                              Expanded(flex: 2, child: titleField),
                              const SizedBox(width: 10),
                              Expanded(child: characterField),
                            ],
                          ),
                        const SizedBox(height: 10),
                        TextField(
                          controller: _textCtrl,
                          maxLines: 6,
                          decoration: const InputDecoration(
                            labelText: 'Reading Passage Text',
                            alignLabelWithHint: true,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              else ...[
                if (widget.passages.length > 1) ...[
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: List.generate(widget.passages.length, (i) {
                      final p = widget.passages[i];
                      return ChoiceChip(
                        label: Text(
                          p.characterName.isNotEmpty
                              ? p.characterName
                              : p.title,
                        ),
                        selected: _selectedIdx == i,
                        onSelected: (_) => setState(() => _loadPassage(i)),
                      );
                    }),
                  ),
                  const SizedBox(height: 12),
                ],
                if (isNarrow) ...[
                  titleField,
                  const SizedBox(height: 8),
                  characterField,
                ] else
                  Row(
                    children: [
                      Expanded(flex: 2, child: titleField),
                      const SizedBox(width: 10),
                      Expanded(child: characterField),
                    ],
                  ),
                const SizedBox(height: 10),
                Expanded(
                  child: TextField(
                    controller: _textCtrl,
                    maxLines: null,
                    expands: true,
                    textAlignVertical: TextAlignVertical.top,
                    decoration: const InputDecoration(
                      labelText: 'Reading Passage Text',
                      alignLabelWithHint: true,
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 12),
              bottomBar,
            ],
          ),
        ),
      ),
    );
  }
}
