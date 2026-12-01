import '../models/vocab_models.dart';

const String kAcademicYearAll = 'ALL';
const String kDefaultAcademicYear = '2026-2027';
const List<String> kDefaultAcademicYears = [
  '2026-2027',
  '2027-2028',
  '2028-2029',
];

/// Normalizes an academic year string (e.g. `'2027'` -> `'2027-2028'`,
/// `'2027 - 2028'` -> `'2027-2028'`, `'ALL'` -> `''`).
String normalizeAcademicYearLabel(String raw) {
  final clean = raw.trim();
  if (clean.isEmpty || clean.toUpperCase() == kAcademicYearAll) return '';
  final rangeMatch =
      RegExp(r'(20\d{2})\s*[-–/]\s*(20\d{2})').firstMatch(clean);
  if (rangeMatch != null) {
    return '${rangeMatch.group(1)}-${rangeMatch.group(2)}';
  }
  final singleYear = RegExp(r'^(20\d{2})$').firstMatch(clean);
  if (singleYear != null) {
    final start = int.parse(singleYear.group(1)!);
    return '$start-${start + 1}';
  }
  return clean;
}

/// Maps a [DateTime] to a school-year range `'YYYY-(YYYY+1)'` (Sep–Aug boundary),
/// treating dates before `2026-09` as [kDefaultAcademicYear].
String academicYearFromDate(DateTime dt) {
  final local = dt.toLocal();
  final startYear = local.month >= 9 ? local.year : local.year - 1;
  if (startYear < 2026) return kDefaultAcademicYear;
  return '$startYear-${startYear + 1}';
}

/// Extracts an academic year string from freeform text such as `'11A (2027-2028)'`,
/// `'Cambodia 11A (2026)'`, or `'2027-10-15 17:00'`.
String? extractAcademicYearFromText(String raw) {
  final clean = raw.trim();
  if (clean.isEmpty) return null;

  final rangeMatch =
      RegExp(r'\b(20\d{2})\s*[-–/]\s*(20\d{2})\b').firstMatch(clean);
  if (rangeMatch != null) {
    return '${rangeMatch.group(1)}-${rangeMatch.group(2)}';
  }

  final isoDateMatch =
      RegExp(r'\b(20\d{2})-(\d{1,2})-(\d{1,2})\b').firstMatch(clean);
  if (isoDateMatch != null) {
    final y = int.tryParse(isoDateMatch.group(1)!);
    final m = int.tryParse(isoDateMatch.group(2)!);
    final d = int.tryParse(isoDateMatch.group(3)!);
    if (y != null && m != null && d != null && m >= 1 && m <= 12) {
      return academicYearFromDate(DateTime(y, m, d.clamp(1, 28)));
    }
  }

  final yearMatch = RegExp(r'\b(20\d{2})\b').firstMatch(clean);
  if (yearMatch != null) {
    final start = int.parse(yearMatch.group(1)!);
    if (start < 2026) return kDefaultAcademicYear;
    return '$start-${start + 1}';
  }
  return null;
}

/// Strips trailing/embedded `(YYYY)` or `(YYYY-YYYY)` tags from a class label
/// (e.g. `'11A (2027-2028)'` -> `'11A'`, `'Cambodia 11A (2026)'` -> `'Cambodia 11A'`).
String extractBaseClassCode(String rawClass) {
  final stripped = rawClass
      .replaceAll(RegExp(r'\(\s*20\d{2}(?:\s*[-–/]\s*20\d{2})?\s*\)'), '')
      .replaceAll(RegExp(r'\s+'), ' ')
      .trim();
  return stripped;
}

/// Resolves a student's Academic Year, treating default/untagged `11A` and
/// legacy students as `'2026-2027'`.
String resolveStudentAcademicYear({
  String explicitAcademicYear = '',
  String studentClass = '',
  DateTime? joinedAt,
}) {
  final explicit = normalizeAcademicYearLabel(explicitAcademicYear);
  if (explicit.isNotEmpty) return explicit;
  final fromClass = extractAcademicYearFromText(studentClass);
  if (fromClass != null) return fromClass;
  if (joinedAt != null) return academicYearFromDate(joinedAt);
  return kDefaultAcademicYear;
}

/// Resolves a [HomeworkAssignment]'s Academic Year from its explicit
/// `academicYear`, `assignedClasses`, `dueDate`, `expiryDate`, or `createdAt`.
String resolveHomeworkAcademicYear(HomeworkAssignment hw) {
  final explicit = normalizeAcademicYearLabel(hw.academicYear);
  if (explicit.isNotEmpty) return explicit;
  for (final cls in hw.assignedClasses) {
    final fromCls = extractAcademicYearFromText(cls);
    if (fromCls != null) return fromCls;
  }
  final fromDue = extractAcademicYearFromText(hw.dueDate);
  if (fromDue != null) return fromDue;
  if (hw.expiryDate != null) {
    return academicYearFromDate(hw.expiryDate!);
  }
  return academicYearFromDate(hw.createdAt);
}

/// Returns true when [hw] is assigned to [studentName]
/// (an empty [HomeworkAssignment.assignedStudents] list means whole class).
bool isHomeworkAssignedToStudent(
  HomeworkAssignment hw,
  String studentName,
) {
  if (hw.assignedStudents.isEmpty) return true;
  final me = studentName.trim().toLowerCase();
  if (me.isEmpty) return false;
  return hw.assignedStudents.any((s) => s.trim().toLowerCase() == me);
}

/// Returns true when [studentName] has at least one matching submission for [hw].
/// Always returns false when [studentName] is empty/whitespace.
bool isHomeworkDoneByStudent(
  HomeworkAssignment hw,
  String studentName,
  List<StudentSubmissionRecord> submissions,
) {
  final me = studentName.trim().toLowerCase();
  if (me.isEmpty) return false;
  final hwId = hw.id.trim().toLowerCase();
  final hwTargetId = hw.targetId.trim().toLowerCase();
  return submissions.any((s) {
    if (s.studentName.trim().toLowerCase() != me) return false;
    final subHwId = s.homeworkId.trim().toLowerCase();
    final subItemId = s.itemId.trim().toLowerCase();
    return (hwId.isNotEmpty && subHwId == hwId) ||
        (hwTargetId.isNotEmpty && subItemId == hwTargetId) ||
        (hwId.isNotEmpty && subItemId == hwId);
  });
}

/// Counts non-announcement homeworks assigned to [studentName] that are still pending.
int countPendingHomeworksForStudent(
  List<HomeworkAssignment> homeworks,
  String studentName,
  List<StudentSubmissionRecord> submissions,
) {
  return homeworks.where((hw) {
    if (hw.targetType == 'announcement') return false;
    if (!isHomeworkAssignedToStudent(hw, studentName)) return false;
    return !isHomeworkDoneByStudent(hw, studentName, submissions);
  }).length;
}

/// Returns the first pending (uncompleted) homework for [unitId] assigned to
/// [studentName], or `null` when none remain pending.
HomeworkAssignment? firstPendingUnitHomeworkForStudent(
  List<HomeworkAssignment> homeworks, {
  required String unitId,
  required String studentName,
  required List<StudentSubmissionRecord> submissions,
}) {
  final targetUnit = unitId.trim().toUpperCase();
  if (targetUnit.isEmpty) return null;
  for (final hw in homeworks) {
    if (hw.targetType == 'announcement') continue;
    if (hw.unitId.trim().toUpperCase() != targetUnit) continue;
    if (!isHomeworkAssignedToStudent(hw, studentName)) continue;
    if (!isHomeworkDoneByStudent(hw, studentName, submissions)) {
      return hw;
    }
  }
  return null;
}

/// Returns only the positive improvement above [previousBest], or 0 when
/// [newScore] does not exceed [previousBest].
int computeIncrementalHighScoreDelta({
  required int newScore,
  required int previousBest,
}) {
  return newScore > previousBest ? newScore - previousBest : 0;
}

/// Computes the 0-5 star rating for a score ratio.
int computeStarsForScore(int pointsEarned, int maxPoints) {
  final ratio = maxPoints > 0 ? pointsEarned / maxPoints : 0.0;
  return ratio >= 0.9
      ? 5
      : ratio >= 0.75
          ? 4
          : ratio >= 0.5
              ? 3
              : ratio >= 0.25
                  ? 2
                  : (pointsEarned > 0 ? 1 : 0);
}

/// Returns only the positive star improvement above [previousBestStars].
int computeIncrementalStarsDelta({
  required int newStars,
  required int previousBestStars,
}) {
  return newStars > previousBestStars ? newStars - previousBestStars : 0;
}

bool _submissionMatchesStudentItem(
  StudentSubmissionRecord s, {
  required String normalizedStudent,
  required String normalizedItemId,
  required String normalizedHomeworkId,
}) {
  if (normalizedStudent.isEmpty) return false;
  if (s.studentName.trim().toLowerCase() != normalizedStudent) return false;
  final subItemId = s.itemId.trim().toLowerCase();
  final subHwId = s.homeworkId.trim().toLowerCase();
  if (normalizedItemId.isNotEmpty && subItemId == normalizedItemId) {
    return true;
  }
  if (normalizedHomeworkId.isNotEmpty &&
      (subHwId == normalizedHomeworkId || subItemId == normalizedHomeworkId)) {
    return true;
  }
  return false;
}

/// Returns true if [studentName] already has at least one recorded submission
/// matching [itemId] or [homeworkId].
bool hasPriorAttemptForStudentItem(
  List<StudentSubmissionRecord> submissions, {
  required String studentName,
  required String itemId,
  String homeworkId = '',
}) {
  final normalizedStudent = studentName.trim().toLowerCase();
  final normalizedItemId = itemId.trim().toLowerCase();
  final normalizedHomeworkId = homeworkId.trim().toLowerCase();
  return submissions.any(
    (s) => _submissionMatchesStudentItem(
      s,
      normalizedStudent: normalizedStudent,
      normalizedItemId: normalizedItemId,
      normalizedHomeworkId: normalizedHomeworkId,
    ),
  );
}

/// Returns the maximum `totalScore` previously earned by [studentName] on [itemId]
/// (or [homeworkId]), or 0 when no prior attempt exists.
int previousBestScoreForStudentItem(
  List<StudentSubmissionRecord> submissions, {
  required String studentName,
  required String itemId,
  String homeworkId = '',
}) {
  final normalizedStudent = studentName.trim().toLowerCase();
  final normalizedItemId = itemId.trim().toLowerCase();
  final normalizedHomeworkId = homeworkId.trim().toLowerCase();
  int best = 0;
  for (final s in submissions) {
    if (_submissionMatchesStudentItem(
      s,
      normalizedStudent: normalizedStudent,
      normalizedItemId: normalizedItemId,
      normalizedHomeworkId: normalizedHomeworkId,
    )) {
      if (s.totalScore > best) {
        best = s.totalScore;
      }
    }
  }
  return best;
}

/// Returns the maximum star count (0-5) previously earned by [studentName] on
/// [itemId] (or [homeworkId]), or 0 when no prior attempt exists.
int previousBestStarsForStudentItem(
  List<StudentSubmissionRecord> submissions, {
  required String studentName,
  required String itemId,
  String homeworkId = '',
}) {
  final normalizedStudent = studentName.trim().toLowerCase();
  final normalizedItemId = itemId.trim().toLowerCase();
  final normalizedHomeworkId = homeworkId.trim().toLowerCase();
  int bestStars = 0;
  for (final s in submissions) {
    if (_submissionMatchesStudentItem(
      s,
      normalizedStudent: normalizedStudent,
      normalizedItemId: normalizedItemId,
      normalizedHomeworkId: normalizedHomeworkId,
    )) {
      final stars = computeStarsForScore(s.totalScore, s.maxScore);
      if (stars > bestStars) {
        bestStars = stars;
      }
    }
  }
  return bestStars;
}

/// Normalizes a linked Google account string, treating `'Not signed in'` as empty.
String normalizeGoogleAccount(String? email) {
  final clean = (email ?? '').trim();
  if (clean.isEmpty || clean.toLowerCase() == 'not signed in') return '';
  return clean;
}

/// Returns a lightly masked email hint (e.g. `so***@gmail.com`) for account lock dialogs.
String maskGoogleEmail(String email) {
  final clean = normalizeGoogleAccount(email);
  if (clean.isEmpty) return '';
  final atIdx = clean.indexOf('@');
  if (atIdx <= 0) return clean;
  final local = clean.substring(0, atIdx);
  final domain = clean.substring(atIdx);
  final visible = local.length <= 2 ? local.substring(0, 1) : local.substring(0, 2);
  return '$visible***$domain';
}

/// Finds an already-linked non-empty Google account email on [leaderboard] for [studentName].
String? findLockedGoogleAccountForStudent(
  List<LeaderboardEntry> leaderboard,
  String studentName,
) {
  final key = studentName.trim().toLowerCase();
  if (key.isEmpty) return null;
  for (final entry in leaderboard) {
    if (entry.studentName.trim().toLowerCase() != key) continue;
    final linked = normalizeGoogleAccount(entry.linkedGoogleAccount);
    if (linked.isNotEmpty) return linked;
  }
  return null;
}

/// Validates linking [studentName] with [attemptedGoogleAccount] against [leaderboard].
/// Returns an explanatory rejection message starting with `"No — "` if locked to a
/// different Google account (or skipped when [requireExistingMatchIfLocked] is true),
/// or `null` when allowed.
String? validateStudentGoogleAccountLink({
  required List<LeaderboardEntry> leaderboard,
  required String studentName,
  required String attemptedGoogleAccount,
  bool requireExistingMatchIfLocked = false,
}) {
  final cleanName = studentName.trim();
  if (cleanName.isEmpty) return null;
  final existingEmail = findLockedGoogleAccountForStudent(leaderboard, cleanName);
  if (existingEmail == null) return null;

  final attemptedClean = normalizeGoogleAccount(attemptedGoogleAccount);
  if (attemptedClean.isNotEmpty &&
      attemptedClean.toLowerCase() != existingEmail.toLowerCase()) {
    return 'No — "$cleanName" is already linked to another Google account (${maskGoogleEmail(existingEmail)}). '
        'You can only sign in with that same Google account.\n\n'
        'If you lost access to that account, ask your teacher to unlink the old Gmail on the Teacher PC App.';
  }
  if (requireExistingMatchIfLocked && attemptedClean.isEmpty) {
    return 'No — "$cleanName" is already linked to Google account ${maskGoogleEmail(existingEmail)}. '
        'Tap "Sign in with Google" using that same Google account to continue.';
  }
  return null;
}

/// Returns true when a student device may sync personal scores/stats from [incomingEntry].
/// Cross-device / reinstalled installs must present the matching linked Google account
/// (or originate from the same local install [localDeviceId] for unlinked profiles).
bool canSyncPersonalLeaderboardEntryFromCloud({
  required bool isStudentOnlyDevice,
  required String currentStudentName,
  required String localGoogleAccount,
  required String localDeviceId,
  required LeaderboardEntry incomingEntry,
}) {
  if (!isStudentOnlyDevice) return true;
  final currentKey = currentStudentName.trim().toLowerCase();
  if (currentKey.isEmpty ||
      incomingEntry.studentName.trim().toLowerCase() != currentKey) {
    return true;
  }

  final localEmail = normalizeGoogleAccount(localGoogleAccount).toLowerCase();
  final incomingEmail =
      normalizeGoogleAccount(incomingEntry.linkedGoogleAccount).toLowerCase();
  if (localEmail.isNotEmpty && incomingEmail.isNotEmpty) {
    return localEmail == incomingEmail;
  }
  if (incomingEmail.isNotEmpty && localEmail.isEmpty) {
    return false;
  }

  // Incoming entry has no linked Google email: only allow sync when it originated
  // from this exact app installation, or when it carries no remote progress/profile.
  final localDev = localDeviceId.trim();
  final incomingDev = incomingEntry.deviceId.trim();
  if (localDev.isNotEmpty && incomingDev.isNotEmpty && localDev == incomingDev) {
    return true;
  }
  final hasRemoteProgress = incomingEntry.totalPoints > 0 ||
      incomingEntry.totalStars > 0 ||
      incomingEntry.lessonsCompleted > 0 ||
      incomingEntry.streakDays > 0 ||
      incomingEntry.unlockedBadges.isNotEmpty ||
      incomingEntry.avatarBase64.trim().isNotEmpty ||
      incomingEntry.avatarUrl.trim().isNotEmpty;
  return !hasRemoteProgress;
}

/// Reconciles an incoming cloud [incomingLeaderboard] on student devices so an
/// unverified/reinstalled device does not inherit another device's scores/info for
/// [currentStudentName] without a matching Google account.
List<LeaderboardEntry> reconcileIncomingLeaderboardForDevice({
  required bool isStudentOnlyDevice,
  required String currentStudentName,
  required String localGoogleAccount,
  required String localDeviceId,
  required List<LeaderboardEntry> localLeaderboard,
  required List<LeaderboardEntry> incomingLeaderboard,
}) {
  if (!isStudentOnlyDevice) return incomingLeaderboard;
  final currentKey = currentStudentName.trim().toLowerCase();
  if (currentKey.isEmpty) return incomingLeaderboard;

  LeaderboardEntry? existingLocal;
  for (final e in localLeaderboard) {
    if (e.studentName.trim().toLowerCase() == currentKey) {
      existingLocal = e;
      break;
    }
  }

  final incomingIdx = incomingLeaderboard.indexWhere(
    (e) => e.studentName.trim().toLowerCase() == currentKey,
  );
  if (incomingIdx < 0) {
    return incomingLeaderboard;
  }

  final incomingEntry = incomingLeaderboard[incomingIdx];
  final authorized = canSyncPersonalLeaderboardEntryFromCloud(
    isStudentOnlyDevice: true,
    currentStudentName: currentStudentName,
    localGoogleAccount: localGoogleAccount,
    localDeviceId: localDeviceId,
    incomingEntry: incomingEntry,
  );

  final result = List<LeaderboardEntry>.from(incomingLeaderboard);
  if (authorized) {
    final normalizedLocalEmail = normalizeGoogleAccount(localGoogleAccount);
    result[incomingIdx] = incomingEntry.copyWith(
      deviceId: localDeviceId.trim().isNotEmpty
          ? localDeviceId.trim()
          : incomingEntry.deviceId,
      linkedGoogleAccount: normalizeGoogleAccount(
        incomingEntry.linkedGoogleAccount,
      ).isNotEmpty
          ? incomingEntry.linkedGoogleAccount
          : normalizedLocalEmail,
    );
  } else {
    // Keep only this device's own local stats (starting at 0 pts on fresh install)
    // rather than inheriting remote stats/avatar/badges by name alone.
    final fallbackLocal = existingLocal ??
        LeaderboardEntry(
          studentName: currentStudentName.trim(),
          studentClass: incomingEntry.studentClass,
          academicYear: incomingEntry.academicYear,
          studentId: incomingEntry.studentId,
          gender: incomingEntry.gender,
          school: incomingEntry.school,
          linkedGoogleAccount: normalizeGoogleAccount(localGoogleAccount),
          deviceId: localDeviceId.trim(),
        );
    result[incomingIdx] = fallbackLocal.copyWith(
      deviceId: localDeviceId.trim().isNotEmpty
          ? localDeviceId.trim()
          : fallbackLocal.deviceId,
    );
  }
  result.sort((a, b) => b.totalPoints.compareTo(a.totalPoints));
  return result;
}

/// Returns whether [unit] should be visible on the current device role.
/// Student-only APKs hide units with [BookUnitConfig.isHidden] == true,
/// while the Windows Teacher app keeps all units visible so the teacher can
/// show or hide any unit anytime.
bool isUnitVisibleForDevice(
  BookUnitConfig unit, {
  required bool isStudentOnlyDevice,
}) =>
    !isStudentOnlyDevice || !unit.isHidden;

/// Returns the units from [units] that are visible for the current device role.
List<BookUnitConfig> visibleUnitsForDevice(
  List<BookUnitConfig> units, {
  required bool isStudentOnlyDevice,
}) {
  if (!isStudentOnlyDevice) return units;
  return units.where((u) => !u.isHidden).toList();
}

/// Returns true when [subUnits] is non-empty and every sub-unit is hidden.
bool areAllSubUnitsHidden(List<BookUnitConfig> subUnits) =>
    subUnits.isNotEmpty && subUnits.every((u) => u.isHidden);

/// Computes diamond reward for a student submission:
/// - 1 diamond if student gets full score on any game on their first attempt
/// - 2 diamonds if student gets full score on any test on their first attempt
/// - 0 diamonds if not first attempt, or score is below full score.
int computeDiamondsForAttempt({
  required String itemType,
  required int score,
  required int maxScore,
  required bool hasPriorAttempt,
}) {
  if (hasPriorAttempt || maxScore <= 0 || score < maxScore) {
    return 0;
  }
  final normalizedType = itemType.trim().toLowerCase();
  if (normalizedType == 'test') {
    return 2;
  }
  return 1;
}

/// Checks whether parent [unitNumber] is unlocked.
/// Units 1, 2, and 3 are unlocked by default for all students.
/// Teachers have full unrestricted access to all units.
/// Units 4..35 require unlocking (via \$1 one-time whole-book payment, 50 stars/unit, or 3 diamonds/unit).
bool isParentUnitUnlocked({
  required int unitNumber,
  bool isTeacher = false,
  List<int> unlockedUnits = const [1, 2, 3],
}) {
  if (unitNumber <= 3) return true;
  if (isTeacher) return true;
  return unlockedUnits.contains(unitNumber);
}

/// Computes the deterministic 8-character mixed-case alphanumeric Activation Key
/// (guaranteed to contain capital letters, small letters, and numbers) for a given Request ID,
/// matching the exact secure deterministic algorithm from the Parental Control App.
String generateActivationCodeForRequest(String requestId) {
  const String upper = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
  const String lower = 'abcdefghijklmnopqrstuvwxyz';
  const String digits = '0123456789';
  final String normalized = requestId.trim().toUpperCase();
  final String secretSalt = String.fromCharCodes(const <int>[
    83, 79, 80, 72, 65, 75, 68, 73, 89, 95, // SOPHAKDIY_
    65, 66, 65, 95,                         // ABA_
    75, 72, 81, 82, 95,                     // KHQR_
    50, 48, 50, 54,                         // 2026
  ]);
  final String input = '$normalized:$secretSalt';

  int state = 5381;
  for (int i = 0; i < input.length; i++) {
    state = ((state * 33) ^ input.codeUnitAt(i)) & 0xFFFFFF;
  }

  final StringBuffer key = StringBuffer();
  for (int i = 0; i < 8; i++) {
    state = (state * 73 + 19 + i * 37) & 0xFFFFFF;
    if (i % 3 == 0) {
      key.write(upper[state % 26]);
    } else if (i % 3 == 1) {
      key.write(digits[state % 10]);
    } else {
      key.write(lower[state % 26]);
    }
  }
  return key.toString();
}

/// Generates the deterministic 8-character unit activation code for a given [unitNumber] and [requestId].
String generateUnitActivationCode({
  required int unitNumber,
  required String requestId,
}) {
  final cleanId = requestId.trim().toUpperCase();
  return generateActivationCodeForRequest('EG11-U$unitNumber-$cleanId');
}

/// Verifies whether [enteredCode] is valid for [unitNumber] and [requestId].
bool verifyUnitActivationCode({
  required int unitNumber,
  required String requestId,
  required String enteredCode,
}) {
  final cleanCode = enteredCode.trim();
  if (cleanCode.isEmpty) return false;
  final expected = generateUnitActivationCode(
    unitNumber: unitNumber,
    requestId: requestId,
  );
  if (cleanCode.toLowerCase() == expected.toLowerCase()) {
    return true;
  }
  return false;
}

/// Generates the device-bound 8-character PRO Tier ($3.00 ABA PayWay) activation code.
/// Money-only unlock: cannot be bypassed with Stars or Diamonds.
String generateProActivationCode({required String requestId}) {
  final cleanId = requestId.trim().toUpperCase();
  return generateActivationCodeForRequest('EG11-PRO3USD-$cleanId');
}

/// Verifies whether [enteredCode] is a valid device-bound PRO Tier activation key.
bool verifyProActivationCode({
  required String requestId,
  required String enteredCode,
}) {
  final cleanCode = enteredCode.trim();
  if (cleanCode.isEmpty) return false;
  final expected = generateProActivationCode(requestId: requestId);
  return cleanCode.toLowerCase() == expected.toLowerCase();
}

/// Computes a tamper-evident integrity signature binding Pro status to a device & student.
String computeProIntegritySignature({
  required String deviceId,
  required String studentName,
}) {
  final seed =
      'EG11-PRO-SIG-${deviceId.trim().toUpperCase()}-${studentName.trim().toUpperCase()}';
  return generateActivationCodeForRequest(seed);
}

/// Simplifies wordy textbook/grammar prompts into clean, elementary-level English
/// across all Tests and Games:
/// - Strips leading numbers, book/PDF page notes, and Look Box prefixes.
/// - For fill-in-the-gap items (containing `___`), returns ONLY the clean gap sentence.
/// - For verbose "Choose the grammatically correct..." prompts, simplifies to
///   "Choose the correct answer:".
String simplifyPromptForStudents(String raw) {
  var text = raw.trim();
  if (text.isEmpty) return text;

  // 1. Strip leading numbering like "1. ", "10) "
  text = text.replaceFirst(RegExp(r'^\d+[\.\)]\s*'), '').trim();

  // 2. Strip textbook / Look Box / TG Answer Key prefixes
  text = text.replaceFirst(
    RegExp(
      r'^(?:Unit\s+\d+[A-Z]?\s+)?(?:Look\s*Box|TG\s+Answer\s+Key|Grammar(?:\s+Check)?|Vocabulary|PDF|Book)\s*(?:\([^)]*\))?\s*[:\-–—]\s*',
      caseSensitive: false,
    ),
    '',
  ).trim();
  text = text.replaceAll(
    RegExp(r'\s*\((?:PDF|Book|Page|p\.?)\s*[^)]+\)', caseSensitive: false),
    '',
  ).trim();

  // 3. If it's a fill-in-the-gap sentence (contains 2+ underscores), show ONLY the clean sentence with the gap!
  final hasBlank = text.contains('__');
  if (hasBlank) {
    final colonIdx = text.indexOf(':');
    if (colonIdx > 0 && colonIdx < text.length - 3) {
      final before = text.substring(0, colonIdx).trim();
      final after = text.substring(colonIdx + 1).trim();
      if (!before.contains('__') && after.contains('__')) {
        text = after;
      }
    }
    text = text.replaceFirst(
      RegExp(
        r'^(?:Fill\s+in\s+(?:the\s+)?(?:blank|gap)s?|Complete\s+(?:the\s+)?(?:sentence|question|dialogue)[^:]*|Choose\s+the\s+(?:correct|right|best)\s+(?:word|verb|form|option|answer)[^:]*)\s*[:\-–—]?\s*',
        caseSensitive: false,
      ),
      '',
    ).trim();
    if (text.length >= 2 &&
        ((text.startsWith('"') && text.endsWith('"')) ||
            (text.startsWith("'") && text.endsWith("'")))) {
      text = text.substring(1, text.length - 1).trim();
    }
    return text;
  }

  // 4. For verbose "Choose the grammatically correct / accurate ..." sentence-choice prompts,
  // simplify cleanly to "Choose the correct answer:" since the choices already show the sentences.
  final isVerboseSentenceChoice = RegExp(
    r'^(?:Indirect\s+question\s*:\s*|Wh-question\s*:\s*)?(?:Choose|Select|Pick|Find)\s+the\s+(?:grammatically\s+)?(?:correct|accurate|right|best|polite)\s+(?:Wh-?question|sentence|question|negative|passive|indirect|form|statement|answer|country|science)',
    caseSensitive: false,
  ).hasMatch(text);
  if (isVerboseSentenceChoice) {
    return 'Choose the correct answer:';
  }

  // 5. Strip verbose prefixes like "Indirect question: " or "Wh-question: " on short prompts
  text = text.replaceFirst(
    RegExp(r'^(?:Indirect\s+question|Wh-?question)\s*:\s*', caseSensitive: false),
    '',
  ).trim();

  return text;
}
