import 'dart:convert';

import 'package:http/http.dart' as http;

import 'vocab_models.dart';

/// Official Cambodian academic-year Monthly & Semester exam periods
/// (December through August excluding April, plus Semester 1 & Semester 2).
const List<String> kAcademicMonthlyTestMonths = [
  'December',
  'January',
  'February',
  'March',
  'Semester 1',
  'May',
  'June',
  'July',
  'August',
  'Semester 2',
];

const Map<String, String> kKhmerExamPeriodLabels = {
  'December': 'ប្រឡងប្រចាំខែធ្នូ',
  'January': 'ប្រឡងប្រចាំខែមករា',
  'February': 'ប្រឡងប្រចាំខែកុម្ភៈ',
  'March': 'ប្រឡងប្រចាំខែមិនា',
  'Semester 1': 'ប្រឡងឆមាសទី ១',
  'May': 'ប្រឡងប្រចាំខែឧសភា',
  'June': 'ប្រឡងប្រចាំខែមិថុនា',
  'July': 'ប្រឡងប្រចាំខែកក្កដា',
  'August': 'ប្រឡងប្រចាំខែសីហា',
  'Semester 2': 'ប្រឡងឆមាសទី ២',
};

String toKhmerDigits(int number) {
  const digits = ['០', '១', '២', '៣', '៤', '៥', '៦', '៧', '៨', '៩'];
  return number.toString().split('').map((ch) {
    final code = ch.codeUnitAt(0) - 48;
    return (code >= 0 && code <= 9) ? digits[code] : ch;
  }).join();
}

/// A single editable question inside a 50-minute Monthly Test.
class MonthlyTestQuestion {
  final String id;
  String section; // 'vocabulary' | 'grammar' | 'reading' | 'writing'
  String prompt;
  List<String> options; // empty for open-ended / writing questions
  String correctAnswer;
  int points;
  String imagePath; // optional picture attached to this question (online/Google Forms style)

  MonthlyTestQuestion({
    required this.id,
    required this.section,
    required this.prompt,
    List<String>? options,
    this.correctAnswer = '',
    this.points = 2,
    this.imagePath = '',
  }) : options = options ?? <String>[];

  MonthlyTestQuestion copyWith({
    String? id,
    String? section,
    String? prompt,
    List<String>? options,
    String? correctAnswer,
    int? points,
    String? imagePath,
  }) {
    return MonthlyTestQuestion(
      id: id ?? this.id,
      section: section ?? this.section,
      prompt: prompt ?? this.prompt,
      options: options ?? List<String>.from(this.options),
      correctAnswer: correctAnswer ?? this.correctAnswer,
      points: points ?? this.points,
      imagePath: imagePath ?? this.imagePath,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'section': section,
        'prompt': prompt,
        'options': options,
        'correctAnswer': correctAnswer,
        'points': points,
        'imagePath': imagePath,
      };

  factory MonthlyTestQuestion.fromJson(Map<String, dynamic> json) =>
      MonthlyTestQuestion(
        id: json['id']?.toString() ??
            'mq_${DateTime.now().microsecondsSinceEpoch}',
        section: json['section']?.toString() ?? 'vocabulary',
        prompt: json['prompt']?.toString() ?? '',
        options: (json['options'] as List<dynamic>? ?? const [])
            .map((e) => e.toString())
            .toList(),
        correctAnswer: json['correctAnswer']?.toString() ?? '',
        points: (json['points'] as num?)?.toInt() ?? 2,
        imagePath: json['imagePath']?.toString() ?? '',
      );
}

/// Editable, printable 50-minute Monthly Test that is completely hidden
/// from students by default (`isVisibleToStudents = false`) unless explicitly
/// toggled visible by the teacher in the Windows EXE.
class MonthlyTestModel {
  final String id;
  String title;
  String monthLabel;
  String schoolName;
  String academicYear;
  List<String> coveredUnits;
  int durationMinutes;
  String readingPassageTitle;
  String readingPassageText;
  String headerImagePath; // optional Google Forms–style banner image for online tests
  List<MonthlyTestQuestion> questions;
  bool isVisibleToStudents;
  DateTime createdAt;

  MonthlyTestModel({
    required this.id,
    required this.title,
    this.monthLabel = '',
    this.schoolName = 'Bakan High School (វិទ្យាល័យបាកាន)',
    this.academicYear = '2026-2027',
    List<String>? coveredUnits,
    this.durationMinutes = 50,
    this.readingPassageTitle = '',
    this.readingPassageText = '',
    this.headerImagePath = '',
    List<MonthlyTestQuestion>? questions,
    this.isVisibleToStudents = false,
    DateTime? createdAt,
  })  : coveredUnits = coveredUnits ?? <String>[],
        questions = questions ?? <MonthlyTestQuestion>[],
        createdAt = createdAt ?? DateTime.now();

  int get totalPoints =>
      questions.fold<int>(0, (sum, q) => sum + (q.points > 0 ? q.points : 0));

  MonthlyTestModel copyWith({
    String? id,
    String? title,
    String? monthLabel,
    String? schoolName,
    String? academicYear,
    List<String>? coveredUnits,
    int? durationMinutes,
    String? readingPassageTitle,
    String? readingPassageText,
    String? headerImagePath,
    List<MonthlyTestQuestion>? questions,
    bool? isVisibleToStudents,
    DateTime? createdAt,
  }) {
    return MonthlyTestModel(
      id: id ?? this.id,
      title: title ?? this.title,
      monthLabel: monthLabel ?? this.monthLabel,
      schoolName: schoolName ?? this.schoolName,
      academicYear: academicYear ?? this.academicYear,
      coveredUnits: coveredUnits ?? List<String>.from(this.coveredUnits),
      durationMinutes: durationMinutes ?? this.durationMinutes,
      readingPassageTitle: readingPassageTitle ?? this.readingPassageTitle,
      readingPassageText: readingPassageText ?? this.readingPassageText,
      headerImagePath: headerImagePath ?? this.headerImagePath,
      questions:
          questions ?? this.questions.map((q) => q.copyWith()).toList(),
      isVisibleToStudents: isVisibleToStudents ?? this.isVisibleToStudents,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'monthLabel': monthLabel,
        'schoolName': schoolName,
        'academicYear': academicYear,
        'coveredUnits': coveredUnits,
        'durationMinutes': durationMinutes,
        'readingPassageTitle': readingPassageTitle,
        'readingPassageText': readingPassageText,
        'headerImagePath': headerImagePath,
        'questions': questions.map((q) => q.toJson()).toList(),
        'isVisibleToStudents': isVisibleToStudents,
        'createdAt': createdAt.toIso8601String(),
      };

  factory MonthlyTestModel.fromJson(Map<String, dynamic> json) =>
      MonthlyTestModel(
        id: json['id']?.toString() ??
            'mt_${DateTime.now().millisecondsSinceEpoch}',
        title: json['title']?.toString() ?? 'Monthly Test',
        monthLabel: json['monthLabel']?.toString() ?? '',
        schoolName: json['schoolName']?.toString() ??
            'Bakan High School (វិទ្យាល័យបាកាន)',
        academicYear: json['academicYear']?.toString() ?? '2026-2027',
        coveredUnits: (json['coveredUnits'] as List<dynamic>? ?? const [])
            .map((e) => e.toString())
            .toList(),
        durationMinutes: (json['durationMinutes'] as num?)?.toInt() ?? 50,
        readingPassageTitle: json['readingPassageTitle']?.toString() ?? '',
        readingPassageText: json['readingPassageText']?.toString() ?? '',
        headerImagePath: json['headerImagePath']?.toString() ?? '',
        questions: (json['questions'] as List<dynamic>? ?? const [])
            .whereType<Map>()
            .map((e) => MonthlyTestQuestion.fromJson(
                  e.map((k, v) => MapEntry(k.toString(), v)),
                ))
            .toList(),
        isVisibleToStudents: json['isVisibleToStudents'] == true,
        createdAt: DateTime.tryParse(json['createdAt']?.toString() ?? '') ??
            DateTime.now(),
      );

  /// Auto-designs a balanced 50-minute, 50-point Monthly Test directly from the
  /// selected units' real vocabulary, grammar tests, and reading passages:
  /// - Part I: Reading (True/False statements or Comprehension)
  /// - Part II: Grammar
  /// - Part III: Vocabulary
  /// - Part IV: Writing (optional — can be deleted in 1 click)
  /// Always starts HIDDEN from students (`isVisibleToStudents: false`).
  static MonthlyTestModel generateFromUnits({
    required String title,
    required String monthLabel,
    required List<String> unitIds,
    required List<VocabCategory> categories,
    required List<UnitTestModel> unitTests,
    required List<ReadAlongPassageModel> passages,
    bool useTrueFalseReading = true,
    bool includeWritingSection = true,
  }) {
    final normalizedUnits = unitIds
        .map((u) => u.trim().toUpperCase())
        .where((u) => u.isNotEmpty)
        .toSet();
    final questions = <MonthlyTestQuestion>[];
    int qCounter = 1;

    // 1. Part I: Reading (15 pts — True/False statements or Comprehension)
    ReadAlongPassageModel? pickedPassage;
    for (final p in passages) {
      if (normalizedUnits.isEmpty ||
          normalizedUnits.contains(p.unitId.trim().toUpperCase())) {
        pickedPassage = p;
        break;
      }
    }
    pickedPassage ??= passages.isNotEmpty ? passages.first : null;
    final passageTitle = pickedPassage?.title ??
        'Reading Passage (Units ${unitIds.isEmpty ? "1A–1B" : unitIds.join(", ")})';
    final rawPassage = pickedPassage?.passageText.trim() ?? '';
    final passageSentences = rawPassage.isNotEmpty
        ? rawPassage
            .split(RegExp(r'(?<=[.!?])\s+'))
            .map((s) => s.trim())
            .where((s) => s.length >= 12)
            .toList()
        : <String>[];
    final passageText = rawPassage.isNotEmpty
        ? rawPassage
        : 'Read the passage from your Student Book carefully and decide whether the statements below are True or False.';

    if (useTrueFalseReading) {
      for (int i = 0; i < 5; i++) {
        final statement = i < passageSentences.length
            ? passageSentences[i]
            : 'Statement ${i + 1} matches the main information in "$passageTitle".';
        questions.add(
          MonthlyTestQuestion(
            id: 'mq_r_${qCounter++}',
            section: 'reading',
            prompt: statement,
            options: const ['True', 'False'],
            correctAnswer: 'True',
            points: 3,
          ),
        );
      }
    } else {
      questions.add(
        MonthlyTestQuestion(
          id: 'mq_r_${qCounter++}',
          section: 'reading',
          prompt:
              'What is the main idea of "$passageTitle"? Answer in 1–2 complete sentences.',
          options: const [],
          correctAnswer: 'Teacher-graded open response based on the passage.',
          points: 5,
        ),
      );
      questions.add(
        MonthlyTestQuestion(
          id: 'mq_r_${qCounter++}',
          section: 'reading',
          prompt:
              'Mention two key details or examples from the reading passage above.',
          options: const [],
          correctAnswer: 'Any two accurate details from the passage.',
          points: 5,
        ),
      );
    }

    // 2. Part II: Grammar (5 questions x 3 pts = 15 pts)
    final grammarPool = <TestQuestionItem>[];
    for (final t in unitTests) {
      if (normalizedUnits.isEmpty ||
          normalizedUnits.contains(t.unitId.trim().toUpperCase())) {
        grammarPool.addAll(t.grammarQuestions);
        grammarPool.addAll(t.vocabularyQuestions);
      }
    }
    if (grammarPool.isEmpty) {
      for (final t in unitTests) {
        grammarPool.addAll(t.grammarQuestions);
        if (grammarPool.length >= 5) break;
      }
    }
    int addedGrammar = 0;
    for (final g in grammarPool) {
      if (addedGrammar >= 5) break;
      final correct = (g.correctIndex >= 0 && g.correctIndex < g.options.length)
          ? g.options[g.correctIndex]
          : (g.options.isNotEmpty ? g.options.first : '');
      questions.add(
        MonthlyTestQuestion(
          id: 'mq_g_${qCounter++}',
          section: 'grammar',
          prompt: g.prompt,
          options: List<String>.from(g.options),
          correctAnswer: correct,
          points: 3,
        ),
      );
      addedGrammar++;
    }

    // 3. Part III: Vocabulary (5 questions x 2 pts = 10 pts)
    final unitWords = <VocabWord>[];
    for (final cat in categories) {
      final bookUpper = cat.bookName.trim().toUpperCase();
      final matchesUnit = normalizedUnits.isEmpty ||
          normalizedUnits.any((u) =>
              bookUpper == u ||
              bookUpper == 'UNIT $u' ||
              bookUpper.endsWith(' $u'));
      if (matchesUnit) {
        unitWords.addAll(cat.words);
      }
    }
    if (unitWords.isEmpty) {
      for (final cat in categories) {
        unitWords.addAll(cat.words);
        if (unitWords.length >= 16) break;
      }
    }
    final poolWords =
        unitWords.where((w) => w.word.trim().isNotEmpty).toList();
    int addedVocab = 0;
    for (int i = 0; i < poolWords.length && addedVocab < 5; i++) {
      final target = poolWords[i];
      final distractors = <String>[];
      for (int j = 0; j < poolWords.length && distractors.length < 3; j++) {
        if (j == i) continue;
        final w = poolWords[j].word.trim();
        if (w.toLowerCase() != target.word.trim().toLowerCase() &&
            !distractors.contains(w)) {
          distractors.add(w);
        }
      }
      final options = <String>[target.word.trim(), ...distractors];
      options.sort();
      final hint = target.phoneticHint.trim().isNotEmpty
          ? 'Which vocabulary word from this unit has the hint/pronunciation "${target.phoneticHint.trim()}"?'
          : 'Choose the correct vocabulary word learned in Unit(s) ${unitIds.isEmpty ? "1A–1B" : unitIds.join(", ")}:';
      questions.add(
        MonthlyTestQuestion(
          id: 'mq_v_${qCounter++}',
          section: 'vocabulary',
          prompt: hint,
          options: options,
          correctAnswer: target.word.trim(),
          points: 2,
        ),
      );
      addedVocab++;
    }

    // 4. Part IV: Writing (10 pts — optional, can be deleted by teacher)
    if (includeWritingSection) {
      final unitsText = unitIds.isEmpty ? '1A–1B' : unitIds.join(', ');
      questions.add(
        MonthlyTestQuestion(
          id: 'mq_w_${qCounter++}',
          section: 'writing',
          prompt:
              'Write a short paragraph (5–7 sentences) using vocabulary and grammar from Unit(s) $unitsText.',
          options: const [],
          correctAnswer:
              'Content & relevance (4 pts), Grammar accuracy (3 pts), Vocabulary & spelling (3 pts).',
          points: 10,
        ),
      );
    }

    return MonthlyTestModel(
      id: 'mt_${DateTime.now().millisecondsSinceEpoch}',
      title: title.trim().isEmpty ? 'Monthly Test' : title.trim(),
      monthLabel: monthLabel.trim(),
      coveredUnits: List<String>.from(unitIds),
      durationMinutes: 50,
      readingPassageTitle: passageTitle,
      readingPassageText: passageText,
      questions: questions,
      isVisibleToStudents: false, // STRICTLY hidden until teacher enables it!
    );
  }

  /// Uses Gemini AI (`gemini-2.5-flash`) with the teacher's API key to generate
  /// fresh, brand-new 50-minute Monthly Test questions strictly aligned to the
  /// selected units' grammar points, vocabulary words, and reading passages.
  /// Falls back to [generateFromUnits] if the API key is blank or request fails.
  static Future<MonthlyTestModel> generateWithGemini({
    required String apiKey,
    required String title,
    required String monthLabel,
    required List<String> unitIds,
    required List<VocabCategory> categories,
    required List<UnitTestModel> unitTests,
    required List<ReadAlongPassageModel> passages,
    bool useTrueFalseReading = true,
    bool includeWritingSection = true,
    String customTeacherPrompt = '',
  }) async {
    final fallback = generateFromUnits(
      title: title,
      monthLabel: monthLabel,
      unitIds: unitIds,
      categories: categories,
      unitTests: unitTests,
      passages: passages,
      useTrueFalseReading: useTrueFalseReading,
      includeWritingSection: includeWritingSection,
    );
    final cleanKey = apiKey.trim();
    if (cleanKey.isEmpty) return fallback;

    final normalizedUnits = unitIds
        .map((u) => u.trim().toUpperCase())
        .where((u) => u.isNotEmpty)
        .toSet();
    final vocabSample = <String>[];
    for (final cat in categories) {
      final bookUpper = cat.bookName.trim().toUpperCase();
      if (normalizedUnits.isEmpty ||
          normalizedUnits.any((u) =>
              bookUpper == u ||
              bookUpper == 'UNIT $u' ||
              bookUpper.endsWith(' $u'))) {
        vocabSample.addAll(cat.words.map((w) => w.word.trim()));
      }
    }
    final grammarSample = <String>[];
    for (final t in unitTests) {
      if (normalizedUnits.isEmpty ||
          normalizedUnits.contains(t.unitId.trim().toUpperCase())) {
        grammarSample.addAll(t.grammarQuestions.map((g) => g.prompt));
      }
    }

    final prompt = '''
Create a fresh, unique 50-minute English Grade 11 Monthly Test (50 points total) for Units: ${unitIds.join(', ')}.
Use brand-new sentences (not copied verbatim) testing ONLY the grammar points and vocabulary learned in these units:
- Target Vocabulary: ${vocabSample.take(30).join(', ')}
- Target Grammar Examples: ${grammarSample.take(12).join(' | ')}
- Base Reading Theme: ${fallback.readingPassageTitle}
${customTeacherPrompt.trim().isNotEmpty ? '- Special Teacher Instructions: ${customTeacherPrompt.trim()}' : ''}

Return STRICT JSON ONLY (no markdown fences) matching this exact schema:
{
  "readingPassageTitle": "string",
  "readingPassageText": "short 5-6 sentence passage fitting on 1 A4 page",
  "questions": [
    {
      "section": "reading" | "grammar" | "vocabulary" | "writing",
      "prompt": "string",
      "options": ["..."],
      "correctAnswer": "string",
      "points": 3
    }
  ]
}
Requirements:
- Part I (section="reading"): ${useTrueFalseReading ? '5 True/False statements with options ["True","False"] (3 pts each = 15 pts)' : '2 short-answer comprehension questions with empty options [] (5 pts each = 10 pts)'}
- Part II (section="grammar"): 5 multiple-choice questions with 4 options (3 pts each = 15 pts)
- Part III (section="vocabulary"): 5 multiple-choice questions with 4 options (2 pts each = 10 pts)
- Part IV (section="writing"): ${includeWritingSection ? '1 writing prompt with empty options [] (10 pts)' : 'OMIT writing section completely'}
''';

    try {
      final uri = Uri.parse(
        'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent?key=$cleanKey',
      );
      final resp = await http
          .post(
            uri,
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({
              'contents': [
                {
                  'parts': [
                    {'text': prompt}
                  ]
                }
              ],
              'generationConfig': {
                'responseMimeType': 'application/json',
              },
            }),
          )
          .timeout(const Duration(seconds: 25));
      if (resp.statusCode < 200 || resp.statusCode >= 300) return fallback;
      final body = jsonDecode(resp.body) as Map<String, dynamic>;
      final candidates = body['candidates'] as List<dynamic>? ?? const [];
      if (candidates.isEmpty) return fallback;
      final text = candidates.first['content']?['parts']?[0]?['text']
              ?.toString() ??
          '';
      if (text.trim().isEmpty) return fallback;
      final cleaned = text
          .trim()
          .replaceAll(RegExp(r'^```json\s*'), '')
          .replaceAll(RegExp(r'\s*```$'), '');
      final parsed = jsonDecode(cleaned) as Map<String, dynamic>;
      final rawQs = parsed['questions'] as List<dynamic>? ?? const [];
      final aiQuestions = <MonthlyTestQuestion>[];
      int idx = 1;
      for (final item in rawQs) {
        if (item is Map) {
          final m = item.map((k, v) => MapEntry(k.toString(), v));
          aiQuestions.add(
            MonthlyTestQuestion(
              id: 'mq_ai_${idx++}',
              section: m['section']?.toString() ?? 'grammar',
              prompt: m['prompt']?.toString() ?? '',
              options: (m['options'] as List<dynamic>? ?? const [])
                  .map((e) => e.toString())
                  .toList(),
              correctAnswer: m['correctAnswer']?.toString() ?? '',
              points: (m['points'] as num?)?.toInt() ?? 2,
            ),
          );
        }
      }
      if (aiQuestions.isEmpty) return fallback;
      return fallback.copyWith(
        readingPassageTitle:
            parsed['readingPassageTitle']?.toString().trim().isNotEmpty == true
                ? parsed['readingPassageTitle'].toString().trim()
                : fallback.readingPassageTitle,
        readingPassageText:
            parsed['readingPassageText']?.toString().trim().isNotEmpty == true
                ? parsed['readingPassageText'].toString().trim()
                : fallback.readingPassageText,
        questions: aiQuestions,
        isVisibleToStudents: false,
      );
    } catch (_) {
      return fallback;
    }
  }

  static String _esc(String s) => s
      .replaceAll('&', '&amp;')
      .replaceAll('<', '&lt;')
      .replaceAll('>', '&gt;')
      .replaceAll('"', '&quot;');

  /// Generates a single-page A4 print-ready HTML exam sheet matching the exact
  /// official MoEYS Khmer header (`ក្រសួងអប់រំ យុវជន និងកីឡា`) and 4-part layout
  /// (Part 1 Reading, Part 2 Grammar, Part 3 Vocabulary, optional Part 4 Writing).
  String buildPrintableHtml({bool includeAnswerKey = false}) {
    final vocabQs =
        questions.where((q) => q.section == 'vocabulary').toList();
    final grammarQs =
        questions.where((q) => q.section == 'grammar').toList();
    final readingQs =
        questions.where((q) => q.section == 'reading').toList();
    final writingQs =
        questions.where((q) => q.section == 'writing').toList();

    final khmerExamPeriod = kKhmerExamPeriodLabels[monthLabel.trim()] ??
        (monthLabel.trim().isEmpty
            ? 'ប្រឡងប្រចាំខែមិនា'
            : 'ប្រឡងប្រចាំខែ${monthLabel.trim()}');
    final khmerDuration = toKhmerDigits(durationMinutes);
    final khmerTotalPts = toKhmerDigits(totalPoints);

    final sb = StringBuffer();

    // Part 1: Reading
    if (readingQs.isNotEmpty || readingPassageText.trim().isNotEmpty) {
      final readPts = readingQs.fold<int>(0, (s, q) => s + q.points);
      final isTrueFalse = readingQs.isNotEmpty &&
          readingQs.every((q) =>
              q.options.length == 2 &&
              q.options.any((o) => o.toLowerCase() == 'true'));
      sb.writeln('<div class="section">');
      sb.writeln(
          '<div class="sec-title"><strong>Part 1. Reading : ($readPts points)</strong> ${isTrueFalse ? "Read the text and write True (T) or False (F) for each statement." : "Read the text and answer / fill in the gaps."}</div>');
      if (readingPassageText.trim().isNotEmpty) {
        if (!isTrueFalse && readingQs.isNotEmpty) {
          // Optional word bank box (sample style) if answers are single words
          final bankWords = readingQs
              .map((q) => q.correctAnswer.trim())
              .where((a) => a.isNotEmpty && a.split(' ').length <= 2)
              .toList();
          if (bankWords.length >= 3) {
            sb.writeln('<div class="word-bank">');
            for (final w in bankWords) {
              sb.writeln('<span>( &nbsp;&nbsp;&nbsp; ) ${_esc(w)}</span>');
            }
            sb.writeln('</div>');
          }
        }
        sb.writeln('<div class="passage">${_esc(readingPassageText)}</div>');
      }
      if (readingQs.isNotEmpty) {
        int rNum = 1;
        for (final q in readingQs) {
          sb.writeln('<div class="question">');
          if (isTrueFalse) {
            final keyMark = includeAnswerKey
                ? ' <span class="ans-key">[${_esc(q.correctAnswer)}]</span>'
                : ' <span class="tf-box">( T / F )</span>';
            sb.writeln(
                '<div class="q-text">${rNum++}. ${_esc(q.prompt)} $keyMark</div>');
          } else {
            sb.writeln('<div class="q-text">${rNum++}. ${_esc(q.prompt)}</div>');
            sb.writeln('<div class="write-line"></div>');
            if (includeAnswerKey && q.correctAnswer.trim().isNotEmpty) {
              sb.writeln(
                  '<div class="ans-key">Answer: ${_esc(q.correctAnswer)}</div>');
            }
          }
          sb.writeln('</div>');
        }
      }
      sb.writeln('</div>');
    }

    // Part 2: Grammar (inline a) b) c) d) matching teacher sample)
    if (grammarQs.isNotEmpty) {
      final gramPts = grammarQs.fold<int>(0, (s, q) => s + q.points);
      sb.writeln('<div class="section">');
      sb.writeln(
          '<div class="sec-title"><strong>Part 2. Grammar ($gramPts points)</strong> Choose the correct answer.</div>');
      int gNum = 1;
      const letters = ['a', 'b', 'c', 'd', 'e'];
      for (final q in grammarQs) {
        sb.writeln('<div class="question">');
        sb.writeln('<div class="q-text">${gNum++}. ${_esc(q.prompt)}</div>');
        if (q.options.isNotEmpty) {
          sb.writeln('<div class="inline-opts">');
          for (int i = 0; i < q.options.length; i++) {
            final l = i < letters.length ? letters[i] : '${i + 1}';
            final isCorrect = includeAnswerKey &&
                q.options[i].trim().toLowerCase() ==
                    q.correctAnswer.trim().toLowerCase();
            sb.writeln(
                '<span class="${isCorrect ? "correct" : ""}">$l) ${_esc(q.options[i])}${isCorrect ? " ✓" : ""}</span>');
          }
          sb.writeln('</div>');
        }
        sb.writeln('</div>');
      }
      sb.writeln('</div>');
    }

    // Part 3: Vocabulary (inline a. b. c. d. matching teacher sample)
    if (vocabQs.isNotEmpty) {
      final vocPts = vocabQs.fold<int>(0, (s, q) => s + q.points);
      sb.writeln('<div class="section">');
      sb.writeln(
          '<div class="sec-title"><strong>Part 3. Vocabulary ($vocPts points)</strong> Choose a word from the alternatives given to fill the gaps in the sentences below.</div>');
      int vNum = 1;
      const letters = ['a', 'b', 'c', 'd', 'e'];
      for (final q in vocabQs) {
        sb.writeln('<div class="question">');
        sb.writeln('<div class="q-text">${vNum++}. ${_esc(q.prompt)}</div>');
        if (q.options.isNotEmpty) {
          sb.writeln('<div class="inline-opts">');
          for (int i = 0; i < q.options.length; i++) {
            final l = i < letters.length ? letters[i] : '${i + 1}';
            final isCorrect = includeAnswerKey &&
                q.options[i].trim().toLowerCase() ==
                    q.correctAnswer.trim().toLowerCase();
            sb.writeln(
                '<span class="${isCorrect ? "correct" : ""}">$l. ${_esc(q.options[i])}${isCorrect ? " ✓" : ""}</span>');
          }
          sb.writeln('</div>');
        }
        sb.writeln('</div>');
      }
      sb.writeln('</div>');
    }

    // Part 4: Writing (optional — omitted completely if teacher deleted it)
    if (writingQs.isNotEmpty) {
      final wrPts = writingQs.fold<int>(0, (s, q) => s + q.points);
      sb.writeln('<div class="section">');
      sb.writeln(
          '<div class="sec-title"><strong>Part 4. Writing ($wrPts points)</strong></div>');
      for (final q in writingQs) {
        sb.writeln('<div class="question">');
        sb.writeln('<div class="q-text">${_esc(q.prompt)}</div>');
        for (int l = 0; l < 4; l++) {
          sb.writeln('<div class="write-line"></div>');
        }
        if (includeAnswerKey && q.correctAnswer.trim().isNotEmpty) {
          sb.writeln(
              '<div class="ans-key">Rubric: ${_esc(q.correctAnswer)}</div>');
        }
        sb.writeln('</div>');
      }
      sb.writeln('</div>');
    }

    final keyBadge = includeAnswerKey
        ? '<span class="key-badge">TEACHER ANSWER KEY</span>'
        : '';

    return '''<!DOCTYPE html>
<html lang="km">
<head>
<meta charset="UTF-8" />
<title>${_esc(title)}${includeAnswerKey ? ' (Answer Key)' : ''}</title>
<style>
  @page { size: A4 portrait; margin: 7mm 9mm; }
  body { font-family: "Khmer OS Siemreap", "Khmer OS Battambang", "Segoe UI", Arial, sans-serif; color: #000; margin: 0; padding: 10px; background: #f1f5f9; font-size: 10.5px; line-height: 1.32; }
  .toolbar { max-width: 790px; margin: 0 auto 8px auto; display: flex; justify-content: flex-end; gap: 8px; }
  .print-btn { background: #1d4ed8; color: #fff; border: none; border-radius: 6px; padding: 7px 14px; font-weight: 700; cursor: pointer; font-size: 12.5px; }
  .sheet { max-width: 790px; margin: 0 auto; background: #fff; padding: 10px 14px; border: 1px solid #cbd5e1; }
  .moeys-box { width: 100%; border: 1.8px solid #000; padding: 6px 10px 8px 10px; box-sizing: border-box; margin-bottom: 8px; }
  .moeys-grid { width: 100%; border-collapse: collapse; font-size: 10.6px; line-height: 1.55; }
  .moeys-grid td { vertical-align: top; padding: 1px 4px; }
  .kh-muol { font-family: "Khmer OS Muol Light", "Khmer OS Muol", "Khmer OS Siemreap", serif; font-weight: 700; }
  .proctor-title { font-style: italic; font-weight: 700; }
  .header-bottom { display: flex; align-items: center; justify-content: space-between; margin-bottom: 8px; padding-bottom: 4px; }
  .score-oval { width: 128px; height: 54px; border: 1.3px solid #000; border-radius: 50%; display: flex; flex-direction: column; align-items: center; justify-content: center; flex-shrink: 0; }
  .score-oval-label { font-weight: 800; font-size: 12px; text-decoration: underline; }
  .subject-center { flex: 1; text-align: center; padding-right: 128px; line-height: 1.45; }
  .subject-main { font-size: 13.5px; font-weight: 800; }
  .subject-sub { font-size: 11.5px; font-weight: 700; }
  .key-badge { display: inline-block; margin-left: 6px; background: #dc2626; color: #fff; padding: 1px 6px; border-radius: 3px; font-size: 9.5px; }
  .section { margin-bottom: 6px; }
  .sec-title { font-size: 11px; margin-bottom: 3px; }
  .word-bank { border: 1px solid #000; padding: 4px 8px; margin-bottom: 4px; display: flex; flex-wrap: wrap; gap: 4px 14px; font-size: 10.2px; }
  .passage { text-align: justify; margin-bottom: 4px; font-size: 10.4px; line-height: 1.38; }
  .question { margin-bottom: 3.5px; page-break-inside: avoid; }
  .q-text { font-size: 10.4px; }
  .inline-opts { display: flex; flex-wrap: wrap; gap: 2px 22px; padding-left: 14px; margin-top: 1px; font-size: 10.2px; }
  .correct { color: #15803d; font-weight: 800; text-decoration: underline; }
  .tf-box { font-weight: 700; float: right; }
  .ans-key { color: #15803d; font-weight: 800; font-size: 10px; }
  .write-line { border-bottom: 1px dotted #334155; height: 15px; margin-left: 10px; }
  @media print {
    body { background: #fff; padding: 0; }
    .toolbar { display: none; }
    .sheet { border: none; padding: 0; max-width: none; }
  }
</style>
</head>
<body>
  <div class="toolbar">
    <button class="print-btn" onclick="window.print()">🖨️ Print Single-Page A4 Exam</button>
  </div>
  <div class="sheet">
    <div class="moeys-box">
      <table class="moeys-grid">
        <tr>
          <td colspan="3" class="kh-muol" style="font-size:11.5px;">ក្រសួងអប់រំ យុវជន និងកីឡា</td>
        </tr>
        <tr>
          <td style="width:27%;" class="kh-muol">${_esc(khmerExamPeriod)}</td>
          <td style="width:47%;"><strong class="kh-muol">សម័យប្រឡងៈ</strong> ..................................</td>
          <td style="width:26%;">លេខបន្ទប់ៈ ..................</td>
        </tr>
        <tr>
          <td class="proctor-title">ហត្ថលេខាអនុរក្សៈ</td>
          <td>នាមត្រកូល និងនាមខ្លួនៈ ............................................</td>
          <td>លេខតុៈ .......................</td>
        </tr>
        <tr>
          <td>១. ....................................</td>
          <td>ថ្ងៃខែឆ្នាំកំណើតៈ .......................................................</td>
          <td>ថ្នាក់ទី ១១ ‘........’</td>
        </tr>
        <tr>
          <td>២. ....................................</td>
          <td>ហត្ថលេខាៈ ..............................................................</td>
          <td></td>
        </tr>
      </table>
    </div>
    <div class="header-bottom">
      <div class="score-oval">
        <span class="score-oval-label">ពិន្ទុ</span>
      </div>
      <div class="subject-center">
        <div class="subject-main kh-muol">តេស្តមុខវិជ្ជាៈ ភាសាអង់គ្លេស $keyBadge</div>
        <div class="subject-sub">វិញ្ញាសា : អង់គ្លេស ថ្នាក់ទីៈ ១១</div>
        <div class="subject-sub">រយៈពេលៈ $khmerDuration នាទី &nbsp;&nbsp;&nbsp;&nbsp; ពិន្ទុៈ $khmerTotalPts</div>
      </div>
    </div>
    ${sb.toString()}
  </div>
</body>
</html>''';
  }

  /// Generates a 1-page-per-student A4 printable / Save-as-PDF HTML bundle of
  /// auto-corrected student Monthly Test papers (ready to print or send as PDF to Telegram).
  String buildGradedStudentsPrintHtml(
    List<StudentSubmissionRecord> gradedSubmissions,
  ) {
    final pages = StringBuffer();
    for (int sIdx = 0; sIdx < gradedSubmissions.length; sIdx++) {
      final sub = gradedSubmissions[sIdx];
      final ansMap = <String, String>{};
      for (final line in sub.submittedText.split('\n')) {
        final sep = line.indexOf(':');
        if (sep > 0) {
          ansMap[line.substring(0, sep).trim()] =
              line.substring(sep + 1).trim();
        }
      }
      final qBuf = StringBuffer();
      int qNum = 1;
      for (final q in questions) {
        final studentAns = ansMap[q.id] ?? '';
        final isObj = q.options.isNotEmpty;
        final isCorrect = isObj &&
            studentAns.trim().toLowerCase() ==
                q.correctAnswer.trim().toLowerCase();
        final markHtml = isObj
            ? (isCorrect
                ? '<span class="ok">✓ Correct (+${q.points} pts)</span>'
                : '<span class="bad">✗ Wrong (0 pts) — Correct: ${_esc(q.correctAnswer)}</span>')
            : '<span class="note">Written response (Reviewed / ${q.points} pts max)</span>';
        qBuf.writeln('<div class="q">');
        qBuf.writeln(
            '<div><strong>${qNum++}.</strong> ${_esc(q.prompt)}</div>');
        qBuf.writeln(
            '<div class="ans">Student Answer: <strong>${_esc(studentAns.isEmpty ? "(No answer)" : studentAns)}</strong> • $markHtml</div>');
        qBuf.writeln('</div>');
      }
      final pct = sub.maxScore > 0
          ? ((sub.totalScore / sub.maxScore) * 100).round()
          : 0;
      pages.writeln('''
  <div class="sheet${sIdx < gradedSubmissions.length - 1 ? ' page-break' : ''}">
    <div class="header">
      <div class="school">${_esc(schoolName)}</div>
      <div class="exam-title">${_esc(title)} — CORRECTED PAPER</div>
      <div class="meta">Subject: English Grade 11 • Time: $durationMinutes Minutes</div>
    </div>
    <div class="student-box">
      <div>Name: <strong>${_esc(sub.studentName)}</strong></div>
      <div>Class: <strong>${_esc(sub.studentClass)}</strong></div>
      <div>Date: ${_esc(sub.submittedAt.toLocal().toString().split(' ').first)}</div>
      <div class="score-pill">Score: ${sub.totalScore} / ${sub.maxScore} ($pct%)</div>
    </div>
    ${qBuf.toString()}
  </div>''');
    }
    if (gradedSubmissions.isEmpty) {
      pages.writeln(
          '<div class="sheet"><p>No student submissions yet for ${_esc(title)}.</p></div>');
    }
    return '''<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<title>${_esc(title)} — Graded Student Papers (PDF)</title>
<style>
  @page { size: A4 portrait; margin: 10mm; }
  body { font-family: "Segoe UI", Arial, sans-serif; color: #111827; margin: 0; padding: 12px; background: #f1f5f9; font-size: 11.5px; }
  .toolbar { max-width: 790px; margin: 0 auto 10px auto; display: flex; justify-content: space-between; align-items: center; }
  .btn { background: #1d4ed8; color: #fff; border: none; border-radius: 6px; padding: 8px 14px; font-weight: 700; cursor: pointer; }
  .sheet { max-width: 790px; margin: 0 auto 16px auto; background: #fff; padding: 16px 20px; border: 1px solid #cbd5e1; border-radius: 6px; }
  .page-break { page-break-after: always; }
  .header { text-align: center; border-bottom: 1.5px solid #111827; padding-bottom: 6px; margin-bottom: 8px; }
  .school { font-size: 13px; font-weight: 800; }
  .exam-title { font-size: 16px; font-weight: 900; margin: 2px 0; }
  .meta { font-size: 11px; color: #475569; }
  .student-box { display: grid; grid-template-columns: 2fr 1fr 1fr 1.2fr; gap: 8px; border: 1.5px solid #111827; padding: 6px 10px; border-radius: 5px; margin-bottom: 10px; font-size: 11.5px; }
  .score-pill { color: #dc2626; font-weight: 900; }
  .q { margin-bottom: 7px; padding-bottom: 5px; border-bottom: 1px solid #e2e8f0; }
  .ans { margin-top: 2px; font-size: 11px; color: #334155; }
  .ok { color: #15803d; font-weight: 800; }
  .bad { color: #dc2626; font-weight: 800; }
  .note { color: #1d4ed8; font-weight: 700; }
  @media print {
    body { background: #fff; padding: 0; }
    .toolbar { display: none; }
    .sheet { border: none; margin: 0; padding: 0; max-width: none; }
  }
</style>
</head>
<body>
  <div class="toolbar">
    <strong>Tip: Click Print → "Save as PDF" to send straight to your Telegram group!</strong>
    <button class="btn" onclick="window.print()">🖨️ Print / Save as PDF (${gradedSubmissions.length} Student${gradedSubmissions.length == 1 ? '' : 's'})</button>
  </div>
  ${pages.toString()}
</body>
</html>''';
  }
}
