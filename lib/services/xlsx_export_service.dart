import 'dart:convert';
import 'dart:typed_data';
import '../utils/io_compat.dart';
import 'package:archive/archive.dart';
import '../models/vocab_models.dart';

/// Generates a real, multi-worksheet OpenXML (.xlsx) Excel spreadsheet file
/// for the Teacher .exe app with zero external native dependencies.
class XlsxExportService {
  static String _escapeXml(String input) {
    return input
        .replaceAll('&', '&amp;')
        .replaceAll('<', '&lt;')
        .replaceAll('>', '&gt;')
        .replaceAll('"', '&quot;')
        .replaceAll("'", '&apos;');
  }

  static String _colLetter(int colIndexZeroBased) {
    int n = colIndexZeroBased;
    String s = '';
    while (n >= 0) {
      s = String.fromCharCode((n % 26) + 65) + s;
      n = (n ~/ 26) - 1;
    }
    return s;
  }

  static String _buildWorksheetXml(List<List<dynamic>> rows) {
    final sb = StringBuffer();
    sb.write('<?xml version="1.0" encoding="UTF-8" standalone="yes"?>');
    sb.write(
        '<worksheet xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main">');
    sb.write('<sheetPr><pageSetUpPr fitToPage="1"/></sheetPr>');

    // Auto-width columns
    if (rows.isNotEmpty) {
      final maxCols =
          rows.map((r) => r.length).reduce((a, b) => a > b ? a : b);
      sb.write('<cols>');
      for (int c = 0; c < maxCols; c++) {
        int maxLen = 12;
        for (final r in rows) {
          if (c < r.length) {
            final len = r[c]?.toString().length ?? 0;
            if (len > maxLen) maxLen = len;
          }
        }
        final width = (maxLen + 4).clamp(12, 48);
        sb.write(
            '<col min="${c + 1}" max="${c + 1}" width="$width" customWidth="1"/>');
      }
      sb.write('</cols>');
    }

    sb.write('<sheetData>');
    for (int rIdx = 0; rIdx < rows.length; rIdx++) {
      final rowNum = rIdx + 1;
      final row = rows[rIdx];
      final isHeader = rIdx == 0;
      sb.write('<row r="$rowNum"${isHeader ? ' ht="24" customHeight="1"' : ''}>');
      for (int cIdx = 0; cIdx < row.length; cIdx++) {
        final cellRef = '${_colLetter(cIdx)}$rowNum';
        final val = row[cIdx];
        final styleAttr = isHeader ? ' s="1"' : ' s="0"';
        if (val is num) {
          sb.write('<c r="$cellRef"$styleAttr><v>$val</v></c>');
        } else {
          final str = _escapeXml(val?.toString() ?? '');
          sb.write(
              '<c r="$cellRef" t="inlineStr"$styleAttr><is><t>$str</t></is></c>');
        }
      }
      sb.write('</row>');
    }
    sb.write('</sheetData>');
    sb.write(
        '<pageSetup orientation="landscape" fitToWidth="1" fitToHeight="0"/>');
    sb.write('</worksheet>');
    return sb.toString();
  }

  /// Builds a print-ready, 4-worksheet OpenXML `.xlsx` workbook in memory
  /// (used for both local Excel export and 1-click Google Sheets sync):
  /// 1) Student Rankings
  /// 2) Homework Scores (Matrix by Homework Title)
  /// 3) All Scores & Homework (Detailed submissions with Homework Titles)
  /// 4) Completion Tracker (Who Has / Hasn't Done)
  static Uint8List buildScoresWorkbookBytes({
    required List<LeaderboardEntry> leaderboard,
    required List<StudentSubmissionRecord> submissions,
    required List<UnitTestModel> tests,
    required List<HomeworkAssignment> homeworks,
    required List<String> classRoster,
  }) {
    final realHomeworks = homeworks
        .where((h) => h.targetType.toLowerCase() != 'announcement')
        .toList();
    final hwTitleById = <String, String>{
      for (final h in realHomeworks) h.id: h.title,
    };
    final entryByNorm = <String, LeaderboardEntry>{
      for (final e in leaderboard) e.studentName.trim().toLowerCase(): e,
    };

    // Combine all known student names for accurate Who Has / Hasn't Done tracking
    final allStudentsSet = <String>{
      ...classRoster.map((s) => s.trim()).where((s) => s.isNotEmpty),
      ...leaderboard.map((e) => e.studentName.trim()).where((s) => s.isNotEmpty),
      ...submissions.map((s) => s.studentName.trim()).where((s) => s.isNotEmpty),
    };
    final allStudents = allStudentsSet.toList()..sort();

    // Sheet 1: Student Ranking Summary
    final sortedBoard = List<LeaderboardEntry>.from(leaderboard)
      ..sort((a, b) => b.totalPoints.compareTo(a.totalPoints));
    final sheet1Rows = <List<dynamic>>[
      [
        'Rank',
        'Student ID',
        'Student Name',
        'Class',
        'Sex',
        'Total Points',
        'Gold Stars',
        'Diamonds',
        'Lessons Completed',
        'Tests Submitted',
        'Homeworks Submitted',
        'Homework Avg (%)',
        'Last Active',
      ],
    ];
    for (int i = 0; i < sortedBoard.length; i++) {
      final entry = sortedBoard[i];
      final norm = entry.studentName.trim().toLowerCase();
      final studentSubs = submissions
          .where((s) => s.studentName.trim().toLowerCase() == norm)
          .toList();
      final testsCount =
          studentSubs.where((s) => s.itemType == 'test').length;
      final hwSubs = studentSubs
          .where((s) => s.homeworkId.isNotEmpty || s.itemType == 'homework')
          .toList();
      final hwAvgPct = hwSubs.isEmpty
          ? 0
          : (hwSubs
                      .map((s) => s.maxScore > 0
                          ? (s.totalScore / s.maxScore) * 100.0
                          : 100.0)
                      .reduce((a, b) => a + b) /
                  hwSubs.length)
              .round();
      sheet1Rows.add([
        i + 1,
        entry.studentId,
        entry.studentName,
        entry.studentClass,
        entry.gender,
        entry.totalPoints,
        entry.totalStars,
        entry.totalDiamonds,
        entry.lessonsCompleted,
        testsCount,
        hwSubs.length,
        hwSubs.isEmpty ? '-' : hwAvgPct,
        entry.updatedAt.toLocal().toString().split('.').first,
      ]);
    }

    // Sheet 2: Homework Scores Matrix (Every Student x Every Homework Title — print-ready!)
    final sheet2Rows = <List<dynamic>>[
      [
        'No.',
        'Student ID',
        'Student Name',
        'Class',
        ...realHomeworks.map((hw) => 'Unit ${hw.unitId}: ${hw.title}'),
        'Homework Done',
        'Homework Avg (%)',
      ],
    ];
    for (int i = 0; i < allStudents.length; i++) {
      final st = allStudents[i];
      final norm = st.trim().toLowerCase();
      final entry = entryByNorm[norm];
      int doneCount = 0;
      double pctSum = 0;
      final hwCells = <dynamic>[];
      for (final hw in realHomeworks) {
        final matching = submissions
            .where((sub) =>
                (sub.homeworkId == hw.id ||
                    (sub.homeworkId.isEmpty && sub.itemId == hw.targetId)) &&
                sub.studentName.trim().toLowerCase() == norm)
            .toList();
        if (matching.isEmpty) {
          hwCells.add('Not Done');
        } else {
          matching.sort((a, b) => b.totalScore.compareTo(a.totalScore));
          final best = matching.first;
          final pct = best.maxScore > 0
              ? ((best.totalScore / best.maxScore) * 100).round()
              : 100;
          doneCount++;
          pctSum += pct;
          hwCells.add('${best.totalScore}/${best.maxScore} ($pct%)');
        }
      }
      final avgStr = doneCount > 0 ? '${(pctSum / doneCount).round()}%' : '-';
      sheet2Rows.add([
        i + 1,
        entry?.studentId ?? '',
        st,
        entry?.studentClass ?? '',
        ...hwCells,
        '$doneCount/${realHomeworks.length}',
        avgStr,
      ]);
    }

    // Sheet 3: Detailed Test, Game & Homework Submissions (with Homework Titles)
    final sortedSubs = List<StudentSubmissionRecord>.from(submissions)
      ..sort((a, b) => b.submittedAt.compareTo(a.submittedAt));
    final sheet3Rows = <List<dynamic>>[
      [
        'Submitted At',
        'Student Name',
        'Class',
        'Unit',
        'Activity Type',
        'Homework Title',
        'Activity Title',
        'Grammar Score',
        'Grammar Max',
        'Vocabulary Score',
        'Vocabulary Max',
        'Pronunciation Score',
        'Pronunciation Max',
        'Total Score',
        'Max Score',
        'Percentage (%)',
      ],
    ];
    for (final s in sortedSubs) {
      final pct = s.maxScore > 0
          ? ((s.totalScore / s.maxScore) * 100).round()
          : 100;
      final entry = entryByNorm[s.studentName.trim().toLowerCase()];
      final resolvedHwTitle = s.homeworkId.isEmpty
          ? 'Regular Practice'
          : (hwTitleById[s.homeworkId] ?? s.itemTitle);
      sheet3Rows.add([
        s.submittedAt.toLocal().toString().split('.').first,
        s.studentName,
        entry?.studentClass ?? '',
        'Unit ${s.unitId}',
        s.itemType.toUpperCase(),
        resolvedHwTitle,
        s.itemTitle,
        s.grammarScore,
        s.grammarTotal,
        s.vocabScore,
        s.vocabTotal,
        s.pronunciationScore,
        s.pronunciationTotal,
        s.totalScore,
        s.maxScore,
        pct,
      ]);
    }

    // Sheet 4: Who Has / Has Not Done Each Test & Homework
    final sheet4Rows = <List<dynamic>>[
      [
        'Category',
        'Unit',
        'Homework / Test Title',
        'Due / Info',
        'Best Student',
        'Done Count',
        'Students Who HAVE Done It',
        'Not Done Count',
        'Students Who HAVEN\'T Done It Yet',
      ],
    ];

    for (final hw in realHomeworks) {
      final targetRoster = hw.assignedStudents.isNotEmpty
          ? hw.assignedStudents
          : allStudents;
      final doneStudents = <String>[];
      final notDoneStudents = <String>[];
      String bestLabel = '-';
      double bestPct = -1;
      int bestPts = -1;
      for (final st in targetRoster) {
        final norm = st.trim().toLowerCase();
        final matches = submissions
            .where((sub) =>
                (sub.homeworkId == hw.id || sub.itemId == hw.targetId) &&
                sub.studentName.trim().toLowerCase() == norm)
            .toList();
        if (matches.isNotEmpty) {
          doneStudents.add(st);
          matches.sort((a, b) => b.totalScore.compareTo(a.totalScore));
          final top = matches.first;
          final pct =
              top.maxScore > 0 ? (top.totalScore / top.maxScore) * 100.0 : 100.0;
          if (pct > bestPct || (pct == bestPct && top.totalScore > bestPts)) {
            bestPct = pct;
            bestPts = top.totalScore;
            bestLabel = '$st (${top.totalScore}/${top.maxScore}, ${pct.round()}%)';
          }
        } else {
          notDoneStudents.add(st);
        }
      }
      sheet4Rows.add([
        'HOMEWORK (${hw.targetType.toUpperCase()})',
        'Unit ${hw.unitId}',
        hw.title,
        hw.dueDate.isEmpty ? 'Assigned' : 'Due: ${hw.dueDate}',
        bestLabel,
        doneStudents.length,
        doneStudents.isEmpty ? 'None yet' : doneStudents.join(', '),
        notDoneStudents.length,
        notDoneStudents.isEmpty
            ? 'All students completed!'
            : notDoneStudents.join(', '),
      ]);
    }

    for (final t in tests) {
      final doneStudents = <String>[];
      final notDoneStudents = <String>[];
      String bestLabel = '-';
      int bestPts = -1;
      for (final st in allStudents) {
        final matches = submissions
            .where((sub) =>
                sub.itemId == t.id &&
                sub.studentName.trim().toLowerCase() == st.toLowerCase())
            .toList();
        if (matches.isNotEmpty) {
          doneStudents.add(st);
          matches.sort((a, b) => b.totalScore.compareTo(a.totalScore));
          final top = matches.first;
          if (top.totalScore > bestPts) {
            bestPts = top.totalScore;
            bestLabel = '$st (${top.totalScore}/${top.maxScore})';
          }
        } else {
          notDoneStudents.add(st);
        }
      }
      sheet4Rows.add([
        'UNIT TEST',
        'Unit ${t.unitId}',
        t.title,
        '${t.totalPossiblePoints} pts total',
        bestLabel,
        doneStudents.length,
        doneStudents.isEmpty ? 'None yet' : doneStudents.join(', '),
        notDoneStudents.length,
        notDoneStudents.isEmpty
            ? 'All students completed!'
            : notDoneStudents.join(', '),
      ]);
    }

    // Build OpenXML archive files
    final archive = Archive();

    void addXmlFile(String path, String xmlContent) {
      final bytes = utf8.encode(xmlContent);
      archive.addFile(ArchiveFile(path, bytes.length, bytes));
    }

    addXmlFile(
      '[Content_Types].xml',
      '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
      '<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">'
      '<Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/>'
      '<Default Extension="xml" ContentType="application/xml"/>'
      '<Override PartName="/xl/workbook.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.sheet.main+xml"/>'
      '<Override PartName="/xl/styles.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.styles+xml"/>'
      '<Override PartName="/xl/worksheets/sheet1.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.worksheet+xml"/>'
      '<Override PartName="/xl/worksheets/sheet2.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.worksheet+xml"/>'
      '<Override PartName="/xl/worksheets/sheet3.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.worksheet+xml"/>'
      '<Override PartName="/xl/worksheets/sheet4.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.worksheet+xml"/>'
      '</Types>',
    );

    addXmlFile(
      '_rels/.rels',
      '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
      '<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">'
      '<Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/officeDocument" Target="xl/workbook.xml"/>'
      '</Relationships>',
    );

    addXmlFile(
      'xl/workbook.xml',
      '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
      '<workbook xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main" '
      'xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships">'
      '<sheets>'
      '<sheet name="Student Rankings" sheetId="1" r:id="rId1"/>'
      '<sheet name="Homework Scores" sheetId="2" r:id="rId2"/>'
      '<sheet name="All Scores &amp; Homework" sheetId="3" r:id="rId3"/>'
      '<sheet name="Completion Tracker" sheetId="4" r:id="rId4"/>'
      '</sheets>'
      '</workbook>',
    );

    addXmlFile(
      'xl/_rels/workbook.xml.rels',
      '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
      '<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">'
      '<Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/worksheet" Target="worksheets/sheet1.xml"/>'
      '<Relationship Id="rId2" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/worksheet" Target="worksheets/sheet2.xml"/>'
      '<Relationship Id="rId3" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/worksheet" Target="worksheets/sheet3.xml"/>'
      '<Relationship Id="rId4" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/worksheet" Target="worksheets/sheet4.xml"/>'
      '<Relationship Id="rId5" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/styles" Target="styles.xml"/>'
      '</Relationships>',
    );

    addXmlFile(
      'xl/styles.xml',
      '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
      '<styleSheet xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main">'
      '<fonts count="2">'
      '<font><sz val="11"/><name val="Calibri"/></font>'
      '<font><b/><sz val="11"/><color rgb="FFFFFFFF"/><name val="Calibri"/></font>'
      '</fonts>'
      '<fills count="3">'
      '<fill><patternFill patternType="none"/></fill>'
      '<fill><patternFill patternType="gray125"/></fill>'
      '<fill><patternFill patternType="solid"><fgColor rgb="FF1D4ED8"/><bgColor indexed="64"/></patternFill></fill>'
      '</fills>'
      '<borders count="1"><border><left/><right/><top/><bottom/><diagonal/></border></borders>'
      '<cellStyleXfs count="1"><xf numFmtId="0" fontId="0" fillId="0" borderId="0"/></cellStyleXfs>'
      '<cellXfs count="2">'
      '<xf numFmtId="0" fontId="0" fillId="0" borderId="0" xfId="0"/>'
      '<xf numFmtId="0" fontId="1" fillId="2" borderId="0" xfId="0" applyFont="1" applyFill="1"/>'
      '</cellXfs>'
      '</styleSheet>',
    );

    addXmlFile('xl/worksheets/sheet1.xml', _buildWorksheetXml(sheet1Rows));
    addXmlFile('xl/worksheets/sheet2.xml', _buildWorksheetXml(sheet2Rows));
    addXmlFile('xl/worksheets/sheet3.xml', _buildWorksheetXml(sheet3Rows));
    addXmlFile('xl/worksheets/sheet4.xml', _buildWorksheetXml(sheet4Rows));

    final zipBytes = ZipEncoder().encode(archive);
    return Uint8List.fromList(zipBytes ?? const <int>[]);
  }

  /// Exports a 4-sheet Excel `.xlsx` workbook containing:
  /// 1) Student Rankings
  /// 2) Homework Scores (by Homework Title)
  /// 3) All Scores & Homework
  /// 4) Completion Tracker (Tests & Homeworks)
  static Future<String> exportScoresToXlsx({
    required List<LeaderboardEntry> leaderboard,
    required List<StudentSubmissionRecord> submissions,
    required List<UnitTestModel> tests,
    required List<HomeworkAssignment> homeworks,
    required List<String> classRoster,
    String? customDirectoryPath,
  }) async {
    final zipBytes = buildScoresWorkbookBytes(
      leaderboard: leaderboard,
      submissions: submissions,
      tests: tests,
      homeworks: homeworks,
      classRoster: classRoster,
    );
    final targetFolder = customDirectoryPath ?? r'C:\AI\unit1_book_app\exports';
    final dir = Directory(targetFolder);
    if (!await dir.exists()) {
      await dir.create(recursive: true);
    }
    final timestamp = DateTime.now()
        .toIso8601String()
        .replaceAll(':', '-')
        .split('.')
        .first;
    final outPath = '$targetFolder\\Unit1_Student_Scores_$timestamp.xlsx';
    final outFile = File(outPath);
    if (zipBytes.isNotEmpty) {
      await outFile.writeAsBytes(zipBytes, flush: true);
    }
    // Also write a fixed filename copy for quick access
    final latestFile = File('$targetFolder\\Unit1_Student_Scores_Latest.xlsx');
    if (zipBytes.isNotEmpty) {
      await latestFile.writeAsBytes(zipBytes, flush: true);
    }
    return outPath;
  }
}
