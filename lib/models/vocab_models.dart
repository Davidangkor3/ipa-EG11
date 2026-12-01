class VocabWord {
  final String id;
  String word;
  String phoneticHint; // e.g. '/s/', '/z/', '/iz/' or category hint
  List<String> imagePaths; // Supports one or multiple pictures per word

  VocabWord({
    required this.id,
    required this.word,
    this.phoneticHint = '',
    required this.imagePaths,
  });

  String get primaryImage => imagePaths.isNotEmpty ? imagePaths.first : '';

  Map<String, dynamic> toJson() => {
        'id': id,
        'word': word,
        'phoneticHint': phoneticHint,
        'imagePaths': imagePaths,
      };

  factory VocabWord.fromJson(Map<String, dynamic> json) {
    final List<String> paths = [];
    if (json['imagePaths'] is List) {
      paths.addAll((json['imagePaths'] as List).map((e) => e.toString()));
    } else if (json['imagePath'] is String &&
        (json['imagePath'] as String).isNotEmpty) {
      paths.add(json['imagePath'] as String);
    }
    return VocabWord(
      id: json['id'] as String? ?? 'w-${DateTime.now().millisecondsSinceEpoch}',
      word: json['word'] as String? ?? '',
      phoneticHint: json['phoneticHint'] as String? ?? '',
      imagePaths: paths,
    );
  }
}

class VocabCategory {
  final String id;
  String name;
  String bookName; // e.g. 'Unit 1A' or 'Unit 1B'
  String description;
  String coverImagePath;
  String accessCode; // Teacher-generated/changeable unlock code
  List<String> unlockedForStudents;
  List<VocabWord> words;
  DateTime updatedAt;

  VocabCategory({
    required this.id,
    required this.name,
    this.bookName = 'Unit 1A',
    this.description = '',
    this.coverImagePath = '',
    this.accessCode = '1234',
    List<String>? unlockedForStudents,
    required this.words,
    DateTime? updatedAt,
  })  : unlockedForStudents = unlockedForStudents ?? [],
        updatedAt = updatedAt ?? DateTime.now();

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'bookName': bookName,
        'description': description,
        'coverImagePath': coverImagePath,
        'accessCode': accessCode,
        'unlockedForStudents': unlockedForStudents,
        'words': words.map((w) => w.toJson()).toList(),
        'updatedAt': updatedAt.toIso8601String(),
      };

  factory VocabCategory.fromJson(Map<String, dynamic> json) => VocabCategory(
        id: json['id'] as String,
        name: json['name'] as String,
        bookName: (json['bookName'] as String?)?.trim().isNotEmpty == true
            ? (json['bookName'] as String).trim()
            : 'Unit 1A',
        description: json['description'] as String? ?? '',
        coverImagePath: json['coverImagePath'] as String? ?? '',
        accessCode: json['accessCode'] as String? ?? '1234',
        unlockedForStudents: (json['unlockedForStudents'] as List<dynamic>?)
                ?.map((e) => e.toString())
                .toList() ??
            [],
        words: (json['words'] as List<dynamic>? ?? [])
            .map((w) => VocabWord.fromJson(w as Map<String, dynamic>))
            .toList(),
        updatedAt: DateTime.tryParse(json['updatedAt'] as String? ?? '') ??
            DateTime.now(),
      );
}

class LeaderboardEntry {
  final String studentName;
  String studentClass;
  String academicYear;
  String studentId;
  String gender;
  String school;
  String dateOfBirth;
  String linkedGoogleAccount;
  int totalPoints;
  int totalStars;
  int totalDiamonds;
  List<int> unlockedUnits;
  int lessonsCompleted;
  String avatarUrl;
  String avatarBase64;
  String profilePassword;
  bool passwordEnabled;
  DateTime? passwordUpdatedAt;
  int streakDays;
  String lastStudyDate;
  List<String> unlockedBadges;
  String avatarEmoji;
  String lastDailyClaimDate;
  int dailyCheckInDay;
  DateTime? joinedAt;
  DateTime updatedAt;
  String deviceId;
  bool isPro;
  String proSignature;
  int consecutivePerfectFirstAttempt;
  int bestPerfectFirstAttemptStreak;
  int readAloudScore;
  int gameScore;
  int testScore;
  int monthlyScore;
  String monthlyScoreKey;

  LeaderboardEntry({
    required this.studentName,
    this.studentClass = '',
    this.academicYear = '',
    this.studentId = '',
    this.gender = '',
    this.school = '',
    this.dateOfBirth = '',
    this.linkedGoogleAccount = '',
    this.totalPoints = 0,
    this.totalStars = 0,
    this.totalDiamonds = 0,
    List<int>? unlockedUnits,
    this.lessonsCompleted = 0,
    this.avatarUrl = '',
    this.avatarBase64 = '',
    this.profilePassword = '',
    this.passwordEnabled = false,
    this.passwordUpdatedAt,
    this.streakDays = 0,
    this.lastStudyDate = '',
    List<String>? unlockedBadges,
    this.avatarEmoji = '',
    this.lastDailyClaimDate = '',
    this.dailyCheckInDay = 0,
    this.joinedAt,
    DateTime? updatedAt,
    this.deviceId = '',
    this.isPro = false,
    this.proSignature = '',
    this.consecutivePerfectFirstAttempt = 0,
    this.bestPerfectFirstAttemptStreak = 0,
    this.readAloudScore = 0,
    this.gameScore = 0,
    this.testScore = 0,
    this.monthlyScore = 0,
    this.monthlyScoreKey = '',
  })  : unlockedUnits = List<int>.from(unlockedUnits ?? const [1, 2, 3]),
        unlockedBadges = List<String>.from(unlockedBadges ?? const []),
        updatedAt = updatedAt ?? DateTime.now();

  LeaderboardEntry copyWith({
    String? studentName,
    String? studentClass,
    String? academicYear,
    String? studentId,
    String? gender,
    String? school,
    String? dateOfBirth,
    String? linkedGoogleAccount,
    int? totalPoints,
    int? totalStars,
    int? totalDiamonds,
    List<int>? unlockedUnits,
    int? lessonsCompleted,
    String? avatarUrl,
    String? avatarBase64,
    String? profilePassword,
    bool? passwordEnabled,
    DateTime? passwordUpdatedAt,
    int? streakDays,
    String? lastStudyDate,
    List<String>? unlockedBadges,
    String? avatarEmoji,
    String? lastDailyClaimDate,
    int? dailyCheckInDay,
    DateTime? joinedAt,
    DateTime? updatedAt,
    String? deviceId,
    bool? isPro,
    String? proSignature,
    int? consecutivePerfectFirstAttempt,
    int? bestPerfectFirstAttemptStreak,
    int? readAloudScore,
    int? gameScore,
    int? testScore,
    int? monthlyScore,
    String? monthlyScoreKey,
  }) =>
      LeaderboardEntry(
        studentName: studentName ?? this.studentName,
        studentClass: studentClass ?? this.studentClass,
        academicYear: academicYear ?? this.academicYear,
        studentId: studentId ?? this.studentId,
        gender: gender ?? this.gender,
        school: school ?? this.school,
        dateOfBirth: dateOfBirth ?? this.dateOfBirth,
        linkedGoogleAccount: linkedGoogleAccount ?? this.linkedGoogleAccount,
        totalPoints: totalPoints ?? this.totalPoints,
        totalStars: totalStars ?? this.totalStars,
        totalDiamonds: totalDiamonds ?? this.totalDiamonds,
        unlockedUnits: unlockedUnits ?? List<int>.from(this.unlockedUnits),
        lessonsCompleted: lessonsCompleted ?? this.lessonsCompleted,
        avatarUrl: avatarUrl ?? this.avatarUrl,
        avatarBase64: avatarBase64 ?? this.avatarBase64,
        profilePassword: profilePassword ?? this.profilePassword,
        passwordEnabled: passwordEnabled ?? this.passwordEnabled,
        passwordUpdatedAt: passwordUpdatedAt ?? this.passwordUpdatedAt,
        streakDays: streakDays ?? this.streakDays,
        lastStudyDate: lastStudyDate ?? this.lastStudyDate,
        unlockedBadges: unlockedBadges ?? List<String>.from(this.unlockedBadges),
        avatarEmoji: avatarEmoji ?? this.avatarEmoji,
        lastDailyClaimDate: lastDailyClaimDate ?? this.lastDailyClaimDate,
        dailyCheckInDay: dailyCheckInDay ?? this.dailyCheckInDay,
        joinedAt: joinedAt ?? this.joinedAt,
        updatedAt: updatedAt ?? this.updatedAt,
        deviceId: deviceId ?? this.deviceId,
        isPro: isPro ?? this.isPro,
        proSignature: proSignature ?? this.proSignature,
        consecutivePerfectFirstAttempt: consecutivePerfectFirstAttempt ??
            this.consecutivePerfectFirstAttempt,
        bestPerfectFirstAttemptStreak: bestPerfectFirstAttemptStreak ??
            this.bestPerfectFirstAttemptStreak,
        readAloudScore: readAloudScore ?? this.readAloudScore,
        gameScore: gameScore ?? this.gameScore,
        testScore: testScore ?? this.testScore,
        monthlyScore: monthlyScore ?? this.monthlyScore,
        monthlyScoreKey: monthlyScoreKey ?? this.monthlyScoreKey,
      );

  Map<String, dynamic> toJson() => {
        'studentName': studentName,
        'studentClass': studentClass,
        'academicYear': academicYear,
        'studentId': studentId,
        'gender': gender,
        'school': school,
        'dateOfBirth': dateOfBirth,
        'linkedGoogleAccount': linkedGoogleAccount,
        'totalPoints': totalPoints,
        'totalStars': totalStars,
        'totalDiamonds': totalDiamonds,
        'unlockedUnits': unlockedUnits,
        'lessonsCompleted': lessonsCompleted,
        'avatarUrl': avatarUrl,
        'avatarBase64': avatarBase64,
        'profilePassword': profilePassword,
        'passwordEnabled': passwordEnabled,
        'passwordUpdatedAt': passwordUpdatedAt?.toIso8601String(),
        'streakDays': streakDays,
        'lastStudyDate': lastStudyDate,
        'unlockedBadges': unlockedBadges,
        'avatarEmoji': avatarEmoji,
        'lastDailyClaimDate': lastDailyClaimDate,
        'dailyCheckInDay': dailyCheckInDay,
        'joinedAt': joinedAt?.toIso8601String(),
        'updatedAt': updatedAt.toIso8601String(),
        'deviceId': deviceId,
        'isPro': isPro,
        'proSignature': proSignature,
        'consecutivePerfectFirstAttempt': consecutivePerfectFirstAttempt,
        'bestPerfectFirstAttemptStreak': bestPerfectFirstAttemptStreak,
        'readAloudScore': readAloudScore,
        'gameScore': gameScore,
        'testScore': testScore,
        'monthlyScore': monthlyScore,
        'monthlyScoreKey': monthlyScoreKey,
      };

  factory LeaderboardEntry.fromJson(Map<String, dynamic> json) =>
      LeaderboardEntry(
        studentName: json['studentName'] as String? ?? 'Student',
        studentClass: json['studentClass'] as String? ?? '',
        academicYear: json['academicYear'] as String? ?? '',
        studentId: json['studentId'] as String? ?? '',
        gender: json['gender'] as String? ?? '',
        school: json['school'] as String? ?? '',
        dateOfBirth: json['dateOfBirth'] as String? ?? '',
        linkedGoogleAccount: json['linkedGoogleAccount'] as String? ?? '',
        totalPoints: json['totalPoints'] as int? ?? 0,
        totalStars: json['totalStars'] as int? ?? 0,
        totalDiamonds: json['totalDiamonds'] as int? ?? 0,
        unlockedUnits: (json['unlockedUnits'] as List<dynamic>?)
                ?.map((e) => (e as num).toInt())
                .toList() ??
            const [1, 2, 3],
        lessonsCompleted: json['lessonsCompleted'] as int? ?? 0,
        avatarUrl: json['avatarUrl'] as String? ?? '',
        avatarBase64: json['avatarBase64'] as String? ?? '',
        profilePassword: json['profilePassword'] as String? ?? '',
        passwordEnabled: json['passwordEnabled'] as bool? ?? false,
        passwordUpdatedAt: json['passwordUpdatedAt'] is String
            ? DateTime.tryParse(json['passwordUpdatedAt'] as String)
            : null,
        streakDays: (json['streakDays'] as num?)?.toInt() ?? 0,
        lastStudyDate: json['lastStudyDate'] as String? ?? '',
        unlockedBadges: (json['unlockedBadges'] as List<dynamic>?)
                ?.map((e) => e.toString())
                .where((s) => s.isNotEmpty)
                .toList() ??
            const [],
        avatarEmoji: json['avatarEmoji'] as String? ?? '',
        lastDailyClaimDate: json['lastDailyClaimDate'] as String? ?? '',
        dailyCheckInDay: (json['dailyCheckInDay'] as num?)?.toInt() ?? 0,
        joinedAt: json['joinedAt'] is String
            ? DateTime.tryParse(json['joinedAt'] as String)
            : null,
        updatedAt: DateTime.tryParse(json['updatedAt'] as String? ?? '') ??
            DateTime.now(),
        deviceId: json['deviceId'] as String? ?? '',
        isPro: json['isPro'] as bool? ?? false,
        proSignature: json['proSignature'] as String? ?? '',
        consecutivePerfectFirstAttempt:
            (json['consecutivePerfectFirstAttempt'] as num?)?.toInt() ?? 0,
        bestPerfectFirstAttemptStreak:
            (json['bestPerfectFirstAttemptStreak'] as num?)?.toInt() ?? 0,
        readAloudScore: (json['readAloudScore'] as num?)?.toInt() ?? 0,
        gameScore: (json['gameScore'] as num?)?.toInt() ?? 0,
        testScore: (json['testScore'] as num?)?.toInt() ?? 0,
        monthlyScore: (json['monthlyScore'] as num?)?.toInt() ?? 0,
        monthlyScoreKey: json['monthlyScoreKey'] as String? ?? '',
      );
}

/// Represents a Unit header from the PDF book (Unit 1A: Pages 1-3, Unit 1B: Pages 4-6).
/// Its `title` is displayed in BOLD and is editable in the Teacher .exe app!
class BookUnitConfig {
  final String unitId; // '1A' or '1B'
  String title; // Editable bold unit title
  String subtitle;
  String pdfPageRange; // 'PDF Pages 1–3' or 'PDF Pages 4–6'
  List<String> aims;
  String coverImagePath; // Editable unit cover image path
  bool isHidden; // Hidden from Student APK until shown by Teacher

  BookUnitConfig({
    required this.unitId,
    required this.title,
    required this.subtitle,
    required this.pdfPageRange,
    required this.aims,
    this.coverImagePath = 'assets/logo.png',
    this.isHidden = false,
  });

  Map<String, dynamic> toJson() => {
        'unitId': unitId,
        'title': title,
        'subtitle': subtitle,
        'pdfPageRange': pdfPageRange,
        'aims': aims,
        'coverImagePath': coverImagePath,
        'isHidden': isHidden,
      };

  factory BookUnitConfig.fromJson(Map<String, dynamic> json) => BookUnitConfig(
        unitId: json['unitId'] as String? ?? '1A',
        title: json['title'] as String? ?? 'UNIT 1A — MEETING NEW FRIENDS',
        subtitle: json['subtitle'] as String? ?? '',
        pdfPageRange: json['pdfPageRange'] as String? ?? 'PDF Pages 1–3',
        aims: (json['aims'] as List<dynamic>?)
                ?.map((e) => e.toString())
                .toList() ??
            [],
        coverImagePath:
            (json['coverImagePath'] as String?)?.trim().isNotEmpty == true
                ? (json['coverImagePath'] as String).trim()
                : 'assets/logo.png',
        isHidden: json['isHidden'] as bool? ?? false,
      );
}

/// A multiple-choice or fill-in question used inside the Grammar or Vocabulary section of a Unit Test.
class TestQuestionItem {
  final String id;
  String prompt;
  List<String> options;
  String correctAnswer;
  String explanation;

  TestQuestionItem({
    required this.id,
    required this.prompt,
    required this.options,
    this.correctAnswer = '',
    int? correctIndex,
    this.explanation = '',
  }) {
    if (correctAnswer.isEmpty &&
        correctIndex != null &&
        correctIndex >= 0 &&
        correctIndex < options.length) {
      correctAnswer = options[correctIndex];
    }
  }

  int get correctIndex {
    final idx = options.indexOf(correctAnswer);
    return idx >= 0 ? idx : 0;
  }

  set correctIndex(int idx) {
    if (idx >= 0 && idx < options.length) {
      correctAnswer = options[idx];
    }
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'prompt': prompt,
        'options': options,
        'correctAnswer': correctAnswer,
        'explanation': explanation,
      };

  factory TestQuestionItem.fromJson(Map<String, dynamic> json) =>
      TestQuestionItem(
        id: json['id'] as String? ?? 'q-${DateTime.now().millisecondsSinceEpoch}',
        prompt: json['prompt'] as String? ?? '',
        options: (json['options'] as List<dynamic>? ?? [])
            .map((e) => e.toString())
            .toList(),
        correctAnswer: json['correctAnswer'] as String? ?? '',
        explanation: json['explanation'] as String? ?? '',
      );
}

/// Represents one of the 2 Tests per Unit (each having 3 sections: Grammar, Vocabulary, Pronunciation).
class UnitTestModel {
  final String id;
  String unitId; // '1A' or '1B'
  String title;
  String description;
  String accessCode;
  int durationMinutes;
  List<String> unlockedForStudents;
  List<TestQuestionItem> grammarQuestions;
  List<TestQuestionItem> vocabularyQuestions;
  List<VocabWord> pronunciationWords;

  UnitTestModel({
    required this.id,
    required this.unitId,
    required this.title,
    required this.description,
    this.accessCode = '1234',
    this.durationMinutes = 15,
    List<String>? unlockedForStudents,
    required this.grammarQuestions,
    required this.vocabularyQuestions,
    required this.pronunciationWords,
  }) : unlockedForStudents = unlockedForStudents ?? [];

  int get totalPossiblePoints =>
      grammarQuestions.length +
      vocabularyQuestions.length +
      pronunciationWords.length;

  Map<String, dynamic> toJson() => {
        'id': id,
        'unitId': unitId,
        'title': title,
        'description': description,
        'accessCode': accessCode,
        'durationMinutes': durationMinutes,
        'unlockedForStudents': unlockedForStudents,
        'grammarQuestions': grammarQuestions.map((q) => q.toJson()).toList(),
        'vocabularyQuestions':
            vocabularyQuestions.map((q) => q.toJson()).toList(),
        'pronunciationWords':
            pronunciationWords.map((w) => w.toJson()).toList(),
      };

  factory UnitTestModel.fromJson(Map<String, dynamic> json) => UnitTestModel(
        id: json['id'] as String? ?? 'test-1',
        unitId: json['unitId'] as String? ?? '1A',
        title: json['title'] as String? ?? 'Unit Test',
        description: json['description'] as String? ?? '',
        accessCode: json['accessCode'] as String? ?? '1234',
        durationMinutes: () {
          final raw = (json['durationMinutes'] as num?)?.toInt();
          if (raw == null || raw == 20) return 15;
          return raw.clamp(5, 29);
        }(),
        unlockedForStudents: (json['unlockedForStudents'] as List<dynamic>?)
                ?.map((e) => e.toString())
                .toList() ??
            [],
        grammarQuestions: (json['grammarQuestions'] as List<dynamic>? ?? [])
            .map((e) => TestQuestionItem.fromJson(e as Map<String, dynamic>))
            .toList(),
        vocabularyQuestions:
            (json['vocabularyQuestions'] as List<dynamic>? ?? [])
                .map((e) => TestQuestionItem.fromJson(e as Map<String, dynamic>))
                .toList(),
        pronunciationWords: (json['pronunciationWords'] as List<dynamic>? ?? [])
            .map((e) => VocabWord.fromJson(e as Map<String, dynamic>))
            .toList(),
      );
}

/// Represents a Homework assignment created by the Teacher in the .exe app.
class HomeworkAssignment {
  final String id;
  String unitId; // '1A' or '1B' or '2'..'35' or 'ALL'
  String title;
  String
      targetType; // 'google_doc', 'voice_reading', 'test', 'game', 'exercise', 'task', 'announcement'
  String targetId; // e.g., 'test_1a_1', 'game_1a_1', 'ex_1a_profiles', etc.
  String instructions;
  String dueDate;
  List<String> assignedStudents; // empty = assigned to entire target class(es)
  List<String> assignedClasses; // empty = all classes, or e.g. ['11A', '11B']
  String academicYear; // e.g. '2026-2027', '2027-2028', '2028-2029', or ''
  double maxScore; // customizable max score, default 100.0
  DateTime? expiryDate; // optional cutoff/expiry date-time
  String
      readingPassageText; // passage text for 'voice_reading' read-aloud homework
  String
      googleDocTemplateUrl; // optional starter/template link for 'google_doc' homework
  String
      gradingRubricOrKey; // optional rubric/keywords/answer key for auto-grading
  DateTime createdAt;

  HomeworkAssignment({
    required this.id,
    required this.unitId,
    required this.title,
    required this.targetType,
    required this.targetId,
    this.instructions = '',
    this.dueDate = '',
    List<String>? assignedStudents,
    List<String>? assignedClasses,
    this.academicYear = '',
    this.maxScore = 100.0,
    this.expiryDate,
    this.readingPassageText = '',
    this.googleDocTemplateUrl = '',
    this.gradingRubricOrKey = '',
    DateTime? createdAt,
  })  : assignedStudents = List<String>.from(assignedStudents ?? const []),
        assignedClasses = List<String>.from(assignedClasses ?? const []),
        createdAt = createdAt ?? DateTime.now();

  /// Returns true when [expiryDate] is set and the current time is past [expiryDate].
  bool get isExpired =>
      expiryDate != null && DateTime.now().isAfter(expiryDate!);

  /// Deterministic helper for checking expiry against a specific [referenceTime].
  bool isExpiredAt(DateTime referenceTime) =>
      expiryDate != null && referenceTime.isAfter(expiryDate!);

  HomeworkAssignment copyWith({
    String? id,
    String? unitId,
    String? title,
    String? targetType,
    String? targetId,
    String? instructions,
    String? dueDate,
    List<String>? assignedStudents,
    List<String>? assignedClasses,
    String? academicYear,
    double? maxScore,
    DateTime? expiryDate,
    bool clearExpiryDate = false,
    String? readingPassageText,
    String? googleDocTemplateUrl,
    String? gradingRubricOrKey,
    DateTime? createdAt,
  }) {
    return HomeworkAssignment(
      id: id ?? this.id,
      unitId: unitId ?? this.unitId,
      title: title ?? this.title,
      targetType: targetType ?? this.targetType,
      targetId: targetId ?? this.targetId,
      instructions: instructions ?? this.instructions,
      dueDate: dueDate ?? this.dueDate,
      assignedStudents:
          assignedStudents ?? List<String>.from(this.assignedStudents),
      assignedClasses:
          assignedClasses ?? List<String>.from(this.assignedClasses),
      academicYear: academicYear ?? this.academicYear,
      maxScore: maxScore ?? this.maxScore,
      expiryDate: clearExpiryDate ? null : (expiryDate ?? this.expiryDate),
      readingPassageText: readingPassageText ?? this.readingPassageText,
      googleDocTemplateUrl: googleDocTemplateUrl ?? this.googleDocTemplateUrl,
      gradingRubricOrKey: gradingRubricOrKey ?? this.gradingRubricOrKey,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'unitId': unitId,
        'title': title,
        'targetType': targetType,
        'targetId': targetId,
        'instructions': instructions,
        'dueDate': dueDate,
        'assignedStudents': assignedStudents,
        'assignedClasses': assignedClasses,
        'academicYear': academicYear,
        'maxScore': maxScore,
        'expiryDate': expiryDate?.toIso8601String(),
        'readingPassageText': readingPassageText,
        'googleDocTemplateUrl': googleDocTemplateUrl,
        'gradingRubricOrKey': gradingRubricOrKey,
        'createdAt': createdAt.toIso8601String(),
      };

  factory HomeworkAssignment.fromJson(Map<String, dynamic> json) {
    final rawMax = (json['maxScore'] as num?)?.toDouble();
    return HomeworkAssignment(
      id: json['id'] as String? ??
          'hw-${DateTime.now().millisecondsSinceEpoch}',
      unitId: json['unitId'] as String? ?? '1A',
      title: json['title'] as String? ?? 'Homework Assignment',
      targetType: json['targetType'] as String? ?? 'test',
      targetId: json['targetId'] as String? ?? '',
      instructions: json['instructions'] as String? ?? '',
      dueDate: json['dueDate'] as String? ?? '',
      assignedStudents: (json['assignedStudents'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
      assignedClasses: (json['assignedClasses'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .where((s) => s.trim().isNotEmpty)
              .toList() ??
          const [],
      academicYear: json['academicYear'] as String? ?? '',
      maxScore: (rawMax != null && rawMax > 0) ? rawMax : 100.0,
      expiryDate: json['expiryDate'] is String
          ? DateTime.tryParse(json['expiryDate'] as String)
          : null,
      readingPassageText: json['readingPassageText'] as String? ?? '',
      googleDocTemplateUrl: json['googleDocTemplateUrl'] as String? ?? '',
      gradingRubricOrKey: json['gradingRubricOrKey'] as String? ?? '',
      createdAt: DateTime.tryParse(json['createdAt'] as String? ?? '') ??
          DateTime.now(),
    );
  }
}

/// Records a student's submission of a Test, Homework, Game, or Exercise so the Teacher .exe
/// knows who has or hasn't done each test/homework, gets real-time notifications, and can export to .xlsx!
class StudentSubmissionRecord {
  final String id;
  final String studentName;
  String studentClass; // e.g. '11A'
  final String unitId; // '1A' or '1B'
  final String
      itemType; // 'test', 'game', 'exercise', 'homework', 'google_doc', 'voice_reading'
  final String itemId; // e.g., 'test_1a_1', 'game_1a_1'
  final String itemTitle;
  final String homeworkId; // non-empty if submitted for an assigned homework
  final int grammarScore;
  final int grammarTotal;
  final int vocabScore;
  final int vocabTotal;
  final int pronunciationScore;
  final int pronunciationTotal;
  int totalScore;
  int maxScore;
  final DateTime submittedAt;
  bool seenByTeacher;
  String googleDocUrl;
  String submittedText;
  String voiceRecordingPath;
  int voiceDurationSeconds;
  double? aiSuggestedScore;
  bool gradedByTeacher;
  String teacherFeedback;
  bool isLate;

  StudentSubmissionRecord({
    required this.id,
    required this.studentName,
    this.studentClass = '',
    required this.unitId,
    required this.itemType,
    required this.itemId,
    required this.itemTitle,
    this.homeworkId = '',
    this.grammarScore = 0,
    this.grammarTotal = 0,
    this.vocabScore = 0,
    this.vocabTotal = 0,
    this.pronunciationScore = 0,
    this.pronunciationTotal = 0,
    required this.totalScore,
    required this.maxScore,
    DateTime? submittedAt,
    this.seenByTeacher = false,
    this.googleDocUrl = '',
    this.submittedText = '',
    this.voiceRecordingPath = '',
    this.voiceDurationSeconds = 0,
    this.aiSuggestedScore,
    this.gradedByTeacher = false,
    this.teacherFeedback = '',
    this.isLate = false,
  }) : submittedAt = submittedAt ?? DateTime.now();

  StudentSubmissionRecord copyWith({
    String? id,
    String? studentName,
    String? studentClass,
    String? unitId,
    String? itemType,
    String? itemId,
    String? itemTitle,
    String? homeworkId,
    int? grammarScore,
    int? grammarTotal,
    int? vocabScore,
    int? vocabTotal,
    int? pronunciationScore,
    int? pronunciationTotal,
    int? totalScore,
    int? maxScore,
    DateTime? submittedAt,
    bool? seenByTeacher,
    String? googleDocUrl,
    String? submittedText,
    String? voiceRecordingPath,
    int? voiceDurationSeconds,
    double? aiSuggestedScore,
    bool? gradedByTeacher,
    String? teacherFeedback,
    bool? isLate,
  }) {
    return StudentSubmissionRecord(
      id: id ?? this.id,
      studentName: studentName ?? this.studentName,
      studentClass: studentClass ?? this.studentClass,
      unitId: unitId ?? this.unitId,
      itemType: itemType ?? this.itemType,
      itemId: itemId ?? this.itemId,
      itemTitle: itemTitle ?? this.itemTitle,
      homeworkId: homeworkId ?? this.homeworkId,
      grammarScore: grammarScore ?? this.grammarScore,
      grammarTotal: grammarTotal ?? this.grammarTotal,
      vocabScore: vocabScore ?? this.vocabScore,
      vocabTotal: vocabTotal ?? this.vocabTotal,
      pronunciationScore: pronunciationScore ?? this.pronunciationScore,
      pronunciationTotal: pronunciationTotal ?? this.pronunciationTotal,
      totalScore: totalScore ?? this.totalScore,
      maxScore: maxScore ?? this.maxScore,
      submittedAt: submittedAt ?? this.submittedAt,
      seenByTeacher: seenByTeacher ?? this.seenByTeacher,
      googleDocUrl: googleDocUrl ?? this.googleDocUrl,
      submittedText: submittedText ?? this.submittedText,
      voiceRecordingPath: voiceRecordingPath ?? this.voiceRecordingPath,
      voiceDurationSeconds: voiceDurationSeconds ?? this.voiceDurationSeconds,
      aiSuggestedScore: aiSuggestedScore ?? this.aiSuggestedScore,
      gradedByTeacher: gradedByTeacher ?? this.gradedByTeacher,
      teacherFeedback: teacherFeedback ?? this.teacherFeedback,
      isLate: isLate ?? this.isLate,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'studentName': studentName,
        'studentClass': studentClass,
        'unitId': unitId,
        'itemType': itemType,
        'itemId': itemId,
        'itemTitle': itemTitle,
        'homeworkId': homeworkId,
        'grammarScore': grammarScore,
        'grammarTotal': grammarTotal,
        'vocabScore': vocabScore,
        'vocabTotal': vocabTotal,
        'pronunciationScore': pronunciationScore,
        'pronunciationTotal': pronunciationTotal,
        'totalScore': totalScore,
        'maxScore': maxScore,
        'submittedAt': submittedAt.toIso8601String(),
        'seenByTeacher': seenByTeacher,
        'googleDocUrl': googleDocUrl,
        'submittedText': submittedText,
        'voiceRecordingPath': voiceRecordingPath,
        'voiceDurationSeconds': voiceDurationSeconds,
        'aiSuggestedScore': aiSuggestedScore,
        'gradedByTeacher': gradedByTeacher,
        'teacherFeedback': teacherFeedback,
        'isLate': isLate,
      };

  factory StudentSubmissionRecord.fromJson(Map<String, dynamic> json) =>
      StudentSubmissionRecord(
        id: json['id'] as String? ??
            'sub-${DateTime.now().millisecondsSinceEpoch}',
        studentName: json['studentName'] as String? ?? 'Student',
        studentClass: json['studentClass'] as String? ?? '',
        unitId: json['unitId'] as String? ?? '1A',
        itemType: json['itemType'] as String? ?? 'test',
        itemId: json['itemId'] as String? ?? '',
        itemTitle: json['itemTitle'] as String? ?? '',
        homeworkId: json['homeworkId'] as String? ?? '',
        grammarScore: (json['grammarScore'] as num?)?.toInt() ?? 0,
        grammarTotal: (json['grammarTotal'] as num?)?.toInt() ?? 0,
        vocabScore: (json['vocabScore'] as num?)?.toInt() ?? 0,
        vocabTotal: (json['vocabTotal'] as num?)?.toInt() ?? 0,
        pronunciationScore: (json['pronunciationScore'] as num?)?.toInt() ?? 0,
        pronunciationTotal: (json['pronunciationTotal'] as num?)?.toInt() ?? 0,
        totalScore: (json['totalScore'] as num?)?.toInt() ?? 0,
        maxScore: (json['maxScore'] as num?)?.toInt() ?? 0,
        submittedAt: DateTime.tryParse(json['submittedAt'] as String? ?? '') ??
            DateTime.now(),
        seenByTeacher: json['seenByTeacher'] as bool? ?? false,
        googleDocUrl: json['googleDocUrl'] as String? ?? '',
        submittedText: json['submittedText'] as String? ?? '',
        voiceRecordingPath: json['voiceRecordingPath'] as String? ?? '',
        voiceDurationSeconds:
            (json['voiceDurationSeconds'] as num?)?.toInt() ?? 0,
        aiSuggestedScore: (json['aiSuggestedScore'] as num?)?.toDouble(),
        gradedByTeacher: json['gradedByTeacher'] as bool? ?? false,
        teacherFeedback: json['teacherFeedback'] as String? ?? '',
        isLate: json['isLate'] as bool? ?? false,
      );
}

/// Represents a Read-Along Reading Passage Task (e.g. Kosal & Lynn in Unit 1A; Rajesh, Anna & Lina in Unit 1B)
/// where students read the text aloud and voice recognition verifies their word accuracy (%) and points!
class ReadAlongPassageModel {
  final String id;
  String unitId; // '1A' or '1B'
  String title; // e.g. 'Reading 1A: Kosal' or 'Reading 1A: Lynn'
  String characterName;
  String passageText;
  int maxPoints;

  ReadAlongPassageModel({
    required this.id,
    required this.unitId,
    required this.title,
    required this.characterName,
    required this.passageText,
    this.maxPoints = 20,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'unitId': unitId,
        'title': title,
        'characterName': characterName,
        'passageText': passageText,
        'maxPoints': maxPoints,
      };

  factory ReadAlongPassageModel.fromJson(Map<String, dynamic> json) =>
      ReadAlongPassageModel(
        id: json['id'] as String? ?? 'ra-${DateTime.now().millisecondsSinceEpoch}',
        unitId: json['unitId'] as String? ?? '1A',
        title: json['title'] as String? ?? 'Reading Passage',
        characterName: json['characterName'] as String? ?? '',
        passageText: json['passageText'] as String? ?? '',
        maxPoints: json['maxPoints'] as int? ?? 20,
      );
}

/// Represents a custom task added manually to a lesson (unit) by the teacher.
/// Tasks can be:
/// - 'quiz': Interactive multiple-choice / fill-in questions
/// - 'reading': Read-along passage for voice reading accuracy
/// - 'assignment': Custom practice / study task with instructions and completion
class CustomLessonTask {
  final String id;
  String unitId; // '1A', '1B', '2', ..., '35'
  String title;
  String description;
  String taskType; // 'quiz', 'reading', 'assignment'
  List<TestQuestionItem> questions;
  String passageText;
  String characterName;
  int maxPoints;
  String instructions;
  DateTime createdAt;
  DateTime updatedAt;

  CustomLessonTask({
    required this.id,
    required this.unitId,
    required this.title,
    this.description = '',
    this.taskType = 'quiz',
    List<TestQuestionItem>? questions,
    this.passageText = '',
    this.characterName = '',
    this.maxPoints = 20,
    this.instructions = '',
    DateTime? createdAt,
    DateTime? updatedAt,
  })  : questions = questions ?? [],
        createdAt = createdAt ?? DateTime.now(),
        updatedAt = updatedAt ?? DateTime.now();

  CustomLessonTask copyWith({
    String? id,
    String? unitId,
    String? title,
    String? description,
    String? taskType,
    List<TestQuestionItem>? questions,
    String? passageText,
    String? characterName,
    int? maxPoints,
    String? instructions,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return CustomLessonTask(
      id: id ?? this.id,
      unitId: unitId ?? this.unitId,
      title: title ?? this.title,
      description: description ?? this.description,
      taskType: taskType ?? this.taskType,
      questions: questions ?? List<TestQuestionItem>.from(this.questions),
      passageText: passageText ?? this.passageText,
      characterName: characterName ?? this.characterName,
      maxPoints: maxPoints ?? this.maxPoints,
      instructions: instructions ?? this.instructions,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'unitId': unitId,
        'title': title,
        'description': description,
        'taskType': taskType,
        'questions': questions.map((q) => q.toJson()).toList(),
        'passageText': passageText,
        'characterName': characterName,
        'maxPoints': maxPoints,
        'instructions': instructions,
        'createdAt': createdAt.toIso8601String(),
        'updatedAt': updatedAt.toIso8601String(),
      };

  factory CustomLessonTask.fromJson(Map<String, dynamic> json) =>
      CustomLessonTask(
        id: json['id'] as String? ??
            'task-${DateTime.now().millisecondsSinceEpoch}',
        unitId: json['unitId'] as String? ?? '1A',
        title: json['title'] as String? ?? 'Lesson Task',
        description: json['description'] as String? ?? '',
        taskType: json['taskType'] as String? ?? 'quiz',
        questions: (json['questions'] as List<dynamic>? ?? [])
            .map((q) => TestQuestionItem.fromJson(q as Map<String, dynamic>))
            .toList(),
        passageText: json['passageText'] as String? ?? '',
        characterName: json['characterName'] as String? ?? '',
        maxPoints: (json['maxPoints'] as num?)?.toInt() ?? 20,
        instructions: json['instructions'] as String? ?? '',
        createdAt: DateTime.tryParse(json['createdAt'] as String? ?? '') ??
            DateTime.now(),
        updatedAt: DateTime.tryParse(json['updatedAt'] as String? ?? '') ??
            DateTime.now(),
      );
}


