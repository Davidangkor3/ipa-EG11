import '../screens/unit_games_screens.dart';
import 'vocab_models.dart';

/// Alias for compatibility with unit seed authoring references.
typedef ReadAlongPassage = ReadAlongPassageModel;

/// Self-contained seed bundle for a unit (or pair of lessons such as Unit 2A & 2B),
/// holding unit metadata, vocabulary categories, game definitions, data-driven game specs,
/// read-along passages, and unit tests.
class UnitSeedBundle {
  final List<BookUnitConfig> units;
  final List<VocabCategory> categories;
  final List<UnitGameDefinition> games;
  final Map<String, UnitDataGameSpec> gameSpecsById;
  final List<ReadAlongPassageModel> readAlongPassages;
  final List<UnitTestModel> unitTests;

  const UnitSeedBundle({
    this.units = const [],
    this.categories = const [],
    this.games = const [],
    this.gameSpecsById = const {},
    this.readAlongPassages = const [],
    this.unitTests = const [],
  });
}

/// Alias so callers expecting [DataUnitGameSpec] resolve to [UnitDataGameSpec].
typedef DataUnitGameSpec = UnitDataGameSpec;

/// Base class for all data-driven interactive mini-game specifications (Games 1–4 per lesson;
/// Game 5 uses [ReadAlongPassageGameScreen]).
sealed class UnitDataGameSpec {
  final String title;
  final String subtitle;
  final String? instructions;
  final String? completionTitle;
  final String? completionSubtitle;

  const UnitDataGameSpec({
    required this.title,
    required this.subtitle,
    this.instructions,
    this.completionTitle,
    this.completionSubtitle,
  });

  /// Serializes this game spec with a polymorphic `'type'` discriminator
  /// (`'sorter'`, `'quiz'`, `'sentence'`, or `'scramble'`).
  Map<String, dynamic> toJson();

  /// Deserializes any [UnitDataGameSpec] subtype based on `json['type']`.
  factory UnitDataGameSpec.fromJson(Map<String, dynamic> json) {
    final type = json['type']?.toString().trim().toLowerCase();
    return switch (type) {
      'sorter' => SorterGameSpec.fromJson(json),
      'quiz' => QuizDetectiveGameSpec.fromJson(json),
      'sentence' => SentenceBuilderGameSpec.fromJson(json),
      'scramble' => WordScrambleGameSpec.fromJson(json),
      _ => throw FormatException('Unknown UnitDataGameSpec type: $type'),
    };
  }
}

/// Represents a category column in [SorterGameSpec].
class SorterCategory {
  final String id;
  final String label;
  final String colorHex;
  final String iconName;

  const SorterCategory({
    required this.id,
    required this.label,
    this.colorHex = '#4F46E5',
    this.iconName = 'folder',
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'label': label,
        'colorHex': colorHex,
        'iconName': iconName,
      };

  factory SorterCategory.fromJson(Map<String, dynamic> json) => SorterCategory(
        id: json['id']?.toString() ?? '',
        label: json['label']?.toString() ?? '',
        colorHex: json['colorHex']?.toString() ?? '#4F46E5',
        iconName: json['iconName']?.toString() ?? 'folder',
      );
}

/// Represents a single item to classify in [SorterGameSpec].
class SorterItem {
  final String text;
  final String? spokenText;
  final String? hint;
  final String correctCategoryId;
  final List<String> alternateCategoryIds;

  const SorterItem({
    required this.text,
    this.spokenText,
    this.hint,
    required this.correctCategoryId,
    this.alternateCategoryIds = const [],
  });

  Map<String, dynamic> toJson() => {
        'text': text,
        if (spokenText != null) 'spokenText': spokenText,
        if (hint != null) 'hint': hint,
        'correctCategoryId': correctCategoryId,
        'alternateCategoryIds': alternateCategoryIds,
      };

  factory SorterItem.fromJson(Map<String, dynamic> json) => SorterItem(
        text: json['text']?.toString() ?? '',
        spokenText: json['spokenText'] as String?,
        hint: json['hint'] as String?,
        correctCategoryId: json['correctCategoryId']?.toString() ?? '',
        alternateCategoryIds: (json['alternateCategoryIds'] as List<dynamic>?)
                ?.map((e) => e.toString())
                .toList() ??
            const [],
      );
}

/// Multi-column or category sorting mini-game (supports 2 to 4 columns such as
/// Present / Past, /t/ /d/ /id/, Must / Mustn't / Can / Don't Have To,
/// Ability / Permission / Request, Should / Shouldn't, C / K / B).
class SorterGameSpec extends UnitDataGameSpec {
  final List<SorterCategory> categories;
  final List<SorterItem> items;
  final bool autoSpeakOnShow;
  final bool shuffleItems;

  const SorterGameSpec({
    required super.title,
    required super.subtitle,
    super.instructions,
    super.completionTitle,
    super.completionSubtitle,
    required this.categories,
    required this.items,
    this.autoSpeakOnShow = false,
    this.shuffleItems = true,
  });

  @override
  Map<String, dynamic> toJson() => {
        'type': 'sorter',
        'title': title,
        'subtitle': subtitle,
        if (instructions != null) 'instructions': instructions,
        if (completionTitle != null) 'completionTitle': completionTitle,
        if (completionSubtitle != null)
          'completionSubtitle': completionSubtitle,
        'categories': categories.map((c) => c.toJson()).toList(),
        'items': items.map((i) => i.toJson()).toList(),
        'autoSpeakOnShow': autoSpeakOnShow,
        'shuffleItems': shuffleItems,
      };

  factory SorterGameSpec.fromJson(Map<String, dynamic> json) => SorterGameSpec(
        title: json['title']?.toString() ?? '',
        subtitle: json['subtitle']?.toString() ?? '',
        instructions: json['instructions'] as String?,
        completionTitle: json['completionTitle'] as String?,
        completionSubtitle: json['completionSubtitle'] as String?,
        categories: (json['categories'] as List<dynamic>? ?? const [])
            .whereType<Map>()
            .map((e) => SorterCategory.fromJson(Map<String, dynamic>.from(e)))
            .toList(),
        items: (json['items'] as List<dynamic>? ?? const [])
            .whereType<Map>()
            .map((e) => SorterItem.fromJson(Map<String, dynamic>.from(e)))
            .toList(),
        autoSpeakOnShow: json['autoSpeakOnShow'] as bool? ?? false,
        shuffleItems: json['shuffleItems'] as bool? ?? true,
      );
}

/// A single question card in [QuizDetectiveGameSpec].
class QuizDetectiveItem {
  final String clueText;
  final String? promptImageAsset;
  final String question;
  final List<String> choices;
  final int correctIndex;
  final String explanation;
  final String? spokenText;
  final String? voiceGender;

  const QuizDetectiveItem({
    this.clueText = '',
    this.promptImageAsset,
    required this.question,
    required this.choices,
    required this.correctIndex,
    this.explanation = '',
    this.spokenText,
    this.voiceGender,
  });

  Map<String, dynamic> toJson() => {
        'clueText': clueText,
        if (promptImageAsset != null) 'promptImageAsset': promptImageAsset,
        'question': question,
        'choices': choices,
        'correctIndex': correctIndex,
        'explanation': explanation,
        if (spokenText != null) 'spokenText': spokenText,
        if (voiceGender != null) 'voiceGender': voiceGender,
      };

  factory QuizDetectiveItem.fromJson(Map<String, dynamic> json) =>
      QuizDetectiveItem(
        clueText: json['clueText']?.toString() ?? '',
        promptImageAsset: json['promptImageAsset'] as String?,
        question: json['question']?.toString() ?? '',
        choices: (json['choices'] as List<dynamic>? ?? const [])
            .map((e) => e.toString())
            .toList(),
        correctIndex: (json['correctIndex'] as num?)?.toInt() ?? 0,
        explanation: json['explanation']?.toString() ?? '',
        spokenText: json['spokenText'] as String?,
        voiceGender: json['voiceGender'] as String?,
      );
}

/// Scenario, reading, rule, map, true/false, or cloze multiple-choice challenge.
class QuizDetectiveGameSpec extends UnitDataGameSpec {
  final List<QuizDetectiveItem> items;
  final String? referenceBannerText;
  final String? referenceImageAsset;

  const QuizDetectiveGameSpec({
    required super.title,
    required super.subtitle,
    super.instructions,
    super.completionTitle,
    super.completionSubtitle,
    required this.items,
    this.referenceBannerText,
    this.referenceImageAsset,
  });

  @override
  Map<String, dynamic> toJson() => {
        'type': 'quiz',
        'title': title,
        'subtitle': subtitle,
        if (instructions != null) 'instructions': instructions,
        if (completionTitle != null) 'completionTitle': completionTitle,
        if (completionSubtitle != null)
          'completionSubtitle': completionSubtitle,
        'items': items.map((i) => i.toJson()).toList(),
        if (referenceBannerText != null)
          'referenceBannerText': referenceBannerText,
        if (referenceImageAsset != null)
          'referenceImageAsset': referenceImageAsset,
      };

  factory QuizDetectiveGameSpec.fromJson(Map<String, dynamic> json) =>
      QuizDetectiveGameSpec(
        title: json['title']?.toString() ?? '',
        subtitle: json['subtitle']?.toString() ?? '',
        instructions: json['instructions'] as String?,
        completionTitle: json['completionTitle'] as String?,
        completionSubtitle: json['completionSubtitle'] as String?,
        items: (json['items'] as List<dynamic>? ?? const [])
            .whereType<Map>()
            .map(
                (e) => QuizDetectiveItem.fromJson(Map<String, dynamic>.from(e)))
            .toList(),
        referenceBannerText: json['referenceBannerText'] as String?,
        referenceImageAsset: json['referenceImageAsset'] as String?,
      );
}

/// A single item in [SentenceBuilderGameSpec], supporting either scrambled word-tile
/// ordering or choice-based gap/mistake-fixing mode.
class SentenceBuilderItem {
  final String prompt;
  final List<String> wordTiles;
  final List<String> choiceOptions;
  final int? correctChoiceIndex;
  final String answerSentence;
  final String? audioHint;
  final String? explanation;
  final bool shuffleTiles;

  const SentenceBuilderItem({
    required this.prompt,
    this.wordTiles = const [],
    this.choiceOptions = const [],
    this.correctChoiceIndex,
    required this.answerSentence,
    this.audioHint,
    this.explanation,
    this.shuffleTiles = true,
  });

  bool get isChoiceMode => choiceOptions.isNotEmpty && wordTiles.isEmpty;

  Map<String, dynamic> toJson() => {
        'prompt': prompt,
        'wordTiles': wordTiles,
        'choiceOptions': choiceOptions,
        if (correctChoiceIndex != null)
          'correctChoiceIndex': correctChoiceIndex,
        'answerSentence': answerSentence,
        if (audioHint != null) 'audioHint': audioHint,
        if (explanation != null) 'explanation': explanation,
        'shuffleTiles': shuffleTiles,
      };

  factory SentenceBuilderItem.fromJson(Map<String, dynamic> json) =>
      SentenceBuilderItem(
        prompt: json['prompt']?.toString() ?? '',
        wordTiles: (json['wordTiles'] as List<dynamic>? ?? const [])
            .map((e) => e.toString())
            .toList(),
        choiceOptions: (json['choiceOptions'] as List<dynamic>? ?? const [])
            .map((e) => e.toString())
            .toList(),
        correctChoiceIndex: (json['correctChoiceIndex'] as num?)?.toInt(),
        answerSentence: json['answerSentence']?.toString() ?? '',
        audioHint: json['audioHint'] as String?,
        explanation: json['explanation'] as String?,
        shuffleTiles: json['shuffleTiles'] as bool? ?? true,
      );
}

/// Mixed word-tile ordering or mistake-fixing / gap-fill sentence builder.
class SentenceBuilderGameSpec extends UnitDataGameSpec {
  final List<SentenceBuilderItem> items;

  const SentenceBuilderGameSpec({
    required super.title,
    required super.subtitle,
    super.instructions,
    super.completionTitle,
    super.completionSubtitle,
    required this.items,
  });

  @override
  Map<String, dynamic> toJson() => {
        'type': 'sentence',
        'title': title,
        'subtitle': subtitle,
        if (instructions != null) 'instructions': instructions,
        if (completionTitle != null) 'completionTitle': completionTitle,
        if (completionSubtitle != null)
          'completionSubtitle': completionSubtitle,
        'items': items.map((i) => i.toJson()).toList(),
      };

  factory SentenceBuilderGameSpec.fromJson(Map<String, dynamic> json) =>
      SentenceBuilderGameSpec(
        title: json['title']?.toString() ?? '',
        subtitle: json['subtitle']?.toString() ?? '',
        instructions: json['instructions'] as String?,
        completionTitle: json['completionTitle'] as String?,
        completionSubtitle: json['completionSubtitle'] as String?,
        items: (json['items'] as List<dynamic>? ?? const [])
            .whereType<Map>()
            .map((e) =>
                SentenceBuilderItem.fromJson(Map<String, dynamic>.from(e)))
            .toList(),
      );
}

/// A single vocabulary challenge in [WordScrambleGameSpec].
class WordScrambleItem {
  final String targetWord;
  final String? scrambledLetters;
  final String clue;
  final String? meaning;
  final String? imageAsset;
  final String? iconName;
  final bool showFirstLetterCue;
  final String? hint;

  const WordScrambleItem({
    required this.targetWord,
    this.scrambledLetters,
    required this.clue,
    this.meaning,
    this.imageAsset,
    this.iconName,
    this.showFirstLetterCue = true,
    this.hint,
  });

  Map<String, dynamic> toJson() => {
        'targetWord': targetWord,
        if (scrambledLetters != null) 'scrambledLetters': scrambledLetters,
        'clue': clue,
        if (meaning != null) 'meaning': meaning,
        if (imageAsset != null) 'imageAsset': imageAsset,
        if (iconName != null) 'iconName': iconName,
        'showFirstLetterCue': showFirstLetterCue,
        if (hint != null) 'hint': hint,
      };

  factory WordScrambleItem.fromJson(Map<String, dynamic> json) =>
      WordScrambleItem(
        targetWord: json['targetWord']?.toString() ?? '',
        scrambledLetters: json['scrambledLetters'] as String?,
        clue: json['clue']?.toString() ?? '',
        meaning: json['meaning'] as String?,
        imageAsset: json['imageAsset'] as String?,
        iconName: json['iconName'] as String?,
        showFirstLetterCue: json['showFirstLetterCue'] as bool? ?? true,
        hint: json['hint'] as String?,
      );
}

/// Vocabulary anagram, missing-letters, or picture/clue matching word challenge.
class WordScrambleGameSpec extends UnitDataGameSpec {
  final List<WordScrambleItem> items;

  const WordScrambleGameSpec({
    required super.title,
    required super.subtitle,
    super.instructions,
    super.completionTitle,
    super.completionSubtitle,
    required this.items,
  });

  @override
  Map<String, dynamic> toJson() => {
        'type': 'scramble',
        'title': title,
        'subtitle': subtitle,
        if (instructions != null) 'instructions': instructions,
        if (completionTitle != null) 'completionTitle': completionTitle,
        if (completionSubtitle != null)
          'completionSubtitle': completionSubtitle,
        'items': items.map((i) => i.toJson()).toList(),
      };

  factory WordScrambleGameSpec.fromJson(Map<String, dynamic> json) =>
      WordScrambleGameSpec(
        title: json['title']?.toString() ?? '',
        subtitle: json['subtitle']?.toString() ?? '',
        instructions: json['instructions'] as String?,
        completionTitle: json['completionTitle'] as String?,
        completionSubtitle: json['completionSubtitle'] as String?,
        items: (json['items'] as List<dynamic>? ?? const [])
            .whereType<Map>()
            .map(
                (e) => WordScrambleItem.fromJson(Map<String, dynamic>.from(e)))
            .toList(),
      );
}
