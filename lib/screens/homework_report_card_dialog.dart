import 'dart:convert';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';

import '../models/vocab_models.dart';
import '../utils/io_compat.dart';

enum _ReportCardMode { homeworkWinner, weekChampion, monthChampion, scoresSheet }

class _RankedStudentResult {
  final String studentName;
  final String studentClass;
  final String studentId;
  final LeaderboardEntry? profile;
  final String metricLabel;
  final String subMetricLabel;
  final double sortPrimary;
  final int sortSecondary;

  const _RankedStudentResult({
    required this.studentName,
    required this.studentClass,
    required this.studentId,
    required this.profile,
    required this.metricLabel,
    required this.subMetricLabel,
    required this.sortPrimary,
    required this.sortSecondary,
  });
}

/// Windows Teacher EXE-only dialog for generating screenshot-ready (PNG for Telegram)
/// Congratulation Cards (Best in Homework, Top Student of the Week, Top Student of the Month)
/// and printable Homework Scores Cards, with student profile photos/avatars.
class HomeworkReportCardDialog extends StatefulWidget {
  final List<HomeworkAssignment> homeworks;
  final List<StudentSubmissionRecord> submissions;
  final List<LeaderboardEntry> leaderboard;
  final List<String> classRoster;
  final Future<void> Function(HomeworkAssignment announcement)?
      onBroadcastAnnouncement;
  final Future<void> Function()? onSyncToGoogleSheets;

  const HomeworkReportCardDialog({
    super.key,
    required this.homeworks,
    required this.submissions,
    required this.leaderboard,
    required this.classRoster,
    this.onBroadcastAnnouncement,
    this.onSyncToGoogleSheets,
  });

  @override
  State<HomeworkReportCardDialog> createState() =>
      _HomeworkReportCardDialogState();
}

class _HomeworkReportCardDialogState extends State<HomeworkReportCardDialog> {
  static const Color _kBlue = Color(0xFF1D4ED8);
  static const Color _kRed = Color(0xFFDC2626);
  static const Color _kBlack = Color(0xFF111827);
  static const Color _kDarkYellow = Color(0xFFB45309);
  static const Color _kGold = Color(0xFFF59E0B);

  final GlobalKey _captureKey = GlobalKey();
  _ReportCardMode _mode = _ReportCardMode.homeworkWinner;
  String? _selectedHomeworkId;
  String _selectedClass = 'ALL';
  int _selectedRankIndex = 0; // 0 = 1st place ... 9 = 10th place (1 student spotlight!)
  int _selectedBgStyle = 0;
  String _customBgImagePath = '';
  bool _isCapturing = false;
  bool _isBroadcasting = false;
  String? _statusMessage;

  static const List<({String name, List<Color> colors})> _kCardBgStyles = [
    (name: 'Royal Blue', colors: [_kBlue, Color(0xFF1E3A8A), _kBlack]),
    (name: 'Dark Gold', colors: [_kDarkYellow, Color(0xFF92400E), _kBlack]),
    (name: 'Crimson Red', colors: [_kRed, Color(0xFF991B1B), _kBlack]),
    (name: 'Emerald Navy', colors: [Color(0xFF047857), Color(0xFF0F172A), _kBlack]),
    (name: 'Royal Purple', colors: [Color(0xFF6D28D9), Color(0xFF312E81), _kBlack]),
  ];

  static String _ordinalRankLabel(int rank1Based) {
    return switch (rank1Based) {
      1 => '1ST PLACE • CHAMPION',
      2 => '2ND PLACE',
      3 => '3RD PLACE',
      _ => '${rank1Based}TH PLACE',
    };
  }

  List<HomeworkAssignment> get _realHomeworks => widget.homeworks
      .where((h) => h.targetType.toLowerCase() != 'announcement')
      .toList();

  HomeworkAssignment? get _activeHomework {
    final list = _realHomeworks;
    if (list.isEmpty) return null;
    if (_selectedHomeworkId != null) {
      for (final h in list) {
        if (h.id == _selectedHomeworkId) return h;
      }
    }
    return list.first;
  }

  List<String> get _availableClasses {
    final set = <String>{};
    for (final e in widget.leaderboard) {
      final cls = e.studentClass.trim();
      if (cls.isNotEmpty) set.add(cls);
    }
    final list = set.toList()..sort();
    return ['ALL', ...list];
  }

  Map<String, LeaderboardEntry> get _profileByNorm => {
        for (final e in widget.leaderboard)
          e.studentName.trim().toLowerCase(): e,
      };

  @override
  void initState() {
    super.initState();
    if (_realHomeworks.isNotEmpty) {
      _selectedHomeworkId = _realHomeworks.first.id;
    }
  }

  bool _matchesClassFilter(String studentName) {
    if (_selectedClass == 'ALL') return true;
    final entry = _profileByNorm[studentName.trim().toLowerCase()];
    return (entry?.studentClass.trim() ?? '') == _selectedClass;
  }

  List<_RankedStudentResult> _computeHomeworkWinners(HomeworkAssignment hw) {
    final bestByStudent = <String, StudentSubmissionRecord>{};
    for (final sub in widget.submissions) {
      final matchesHw = sub.homeworkId == hw.id ||
          (sub.homeworkId.isEmpty && sub.itemId == hw.targetId);
      if (!matchesHw) continue;
      if (!_matchesClassFilter(sub.studentName)) continue;
      final norm = sub.studentName.trim().toLowerCase();
      final prev = bestByStudent[norm];
      if (prev == null || sub.totalScore > prev.totalScore) {
        bestByStudent[norm] = sub;
      }
    }
    final out = <_RankedStudentResult>[];
    for (final entry in bestByStudent.entries) {
      final sub = entry.value;
      final prof = _profileByNorm[entry.key];
      final pct =
          sub.maxScore > 0 ? (sub.totalScore / sub.maxScore) * 100.0 : 100.0;
      out.add(
        _RankedStudentResult(
          studentName: prof?.studentName ?? sub.studentName,
          studentClass: prof?.studentClass ?? '',
          studentId: prof?.studentId ?? '',
          profile: prof,
          metricLabel: '${sub.totalScore}/${sub.maxScore} (${pct.round()}%)',
          subMetricLabel: '⭐ ${prof?.totalStars ?? 0} Stars',
          sortPrimary: pct,
          sortSecondary: sub.totalScore,
        ),
      );
    }
    out.sort((a, b) {
      final c = b.sortPrimary.compareTo(a.sortPrimary);
      if (c != 0) return c;
      return b.sortSecondary.compareTo(a.sortSecondary);
    });
    return out;
  }

  List<_RankedStudentResult> _computePeriodChampions({required int days}) {
    final cutoff = DateTime.now().subtract(Duration(days: days));
    final pointsByNorm = <String, int>{};
    final countByNorm = <String, int>{};
    final pctSumByNorm = <String, double>{};
    final displayByNorm = <String, String>{};

    for (final sub in widget.submissions) {
      if (sub.submittedAt.isBefore(cutoff)) continue;
      if (!_matchesClassFilter(sub.studentName)) continue;
      final norm = sub.studentName.trim().toLowerCase();
      displayByNorm[norm] = sub.studentName;
      pointsByNorm[norm] = (pointsByNorm[norm] ?? 0) + sub.totalScore;
      countByNorm[norm] = (countByNorm[norm] ?? 0) + 1;
      final pct =
          sub.maxScore > 0 ? (sub.totalScore / sub.maxScore) * 100.0 : 100.0;
      pctSumByNorm[norm] = (pctSumByNorm[norm] ?? 0) + pct;
    }

    // Fallback to overall leaderboard if no timestamped submissions exist in window
    if (pointsByNorm.isEmpty) {
      final filteredBoard = widget.leaderboard
          .where((e) => _matchesClassFilter(e.studentName))
          .toList()
        ..sort((a, b) => b.totalPoints.compareTo(a.totalPoints));
      return filteredBoard.take(5).map((e) {
        return _RankedStudentResult(
          studentName: e.studentName,
          studentClass: e.studentClass,
          studentId: e.studentId,
          profile: e,
          metricLabel: '${e.totalPoints} pts',
          subMetricLabel:
              '⭐ ${e.totalStars} • 💎 ${e.totalDiamonds}',
          sortPrimary: e.totalPoints.toDouble(),
          sortSecondary: e.totalStars,
        );
      }).toList();
    }

    final out = <_RankedStudentResult>[];
    for (final norm in pointsByNorm.keys) {
      final prof = _profileByNorm[norm];
      final pts = pointsByNorm[norm] ?? 0;
      final cnt = countByNorm[norm] ?? 1;
      final avgPct = ((pctSumByNorm[norm] ?? 0) / cnt).round();
      out.add(
        _RankedStudentResult(
          studentName: prof?.studentName ?? displayByNorm[norm] ?? norm,
          studentClass: prof?.studentClass ?? '',
          studentId: prof?.studentId ?? '',
          profile: prof,
          metricLabel: '$pts pts • $avgPct% Avg',
          subMetricLabel:
              '$cnt tasks • 💎 ${prof?.totalDiamonds ?? 0}',
          sortPrimary: pts.toDouble(),
          sortSecondary: avgPct,
        ),
      );
    }
    out.sort((a, b) {
      final c = b.sortPrimary.compareTo(a.sortPrimary);
      if (c != 0) return c;
      return b.sortSecondary.compareTo(a.sortSecondary);
    });
    return out;
  }

  Widget _buildStudentAvatar(
    LeaderboardEntry? profile,
    String studentName, {
    required double radius,
    Color fallbackBg = _kBlue,
  }) {
    final b64 = profile?.avatarBase64.trim() ?? '';
    if (b64.isNotEmpty) {
      try {
        return CircleAvatar(
          radius: radius,
          backgroundImage: MemoryImage(base64Decode(b64)),
        );
      } catch (_) {}
    }
    final avatarUrl = profile?.avatarUrl.trim() ?? '';
    if (avatarUrl.startsWith('http')) {
      return CircleAvatar(
        radius: radius,
        backgroundImage: NetworkImage(avatarUrl),
      );
    }
    final emoji = profile?.avatarEmoji.trim() ?? '';
    if (emoji.isNotEmpty) {
      return CircleAvatar(
        radius: radius,
        backgroundColor: fallbackBg.withValues(alpha: 0.25),
        child: Text(emoji, style: TextStyle(fontSize: radius * 0.95)),
      );
    }
    final parts = studentName.trim().split(RegExp(r'\s+'));
    final initials = parts.length >= 2
        ? '${parts.first[0]}${parts.last[0]}'.toUpperCase()
        : (studentName.trim().isNotEmpty
            ? studentName.trim().substring(0, 1).toUpperCase()
            : '?');
    return CircleAvatar(
      radius: radius,
      backgroundColor: fallbackBg,
      child: Text(
        initials,
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w900,
          fontSize: radius * 0.72,
        ),
      ),
    );
  }

  Future<void> _sendCardToTelegram(
    List<_RankedStudentResult> winners,
    String heading,
  ) async {
    if (_isCapturing) return;
    setState(() {
      _isCapturing = true;
      _statusMessage = null;
    });
    try {
      final boundary = _captureKey.currentContext?.findRenderObject()
          as RenderRepaintBoundary?;
      String? savedPngPath;
      if (boundary != null) {
        final image = await boundary.toImage(pixelRatio: 2.5);
        final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
        if (byteData != null) {
          final bytes = byteData.buffer.asUint8List();
          final exportDir = Directory(r'C:\AI\unit1_book_app\exports');
          if (!await exportDir.exists()) {
            await exportDir.create(recursive: true);
          }
          final ts = DateTime.now()
              .toIso8601String()
              .replaceAll(':', '-')
              .split('.')
              .first;
          savedPngPath = '${exportDir.path}\\Winner_Card_$ts.png';
          await File(savedPngPath).writeAsBytes(bytes, flush: true);

          if (Platform.isWindows) {
            // Copy PNG image directly to Windows Clipboard so Ctrl+V pastes the Winner Card into Telegram!
            final safePath = savedPngPath.replaceAll("'", "''");
            try {
              await Process.run(
                'powershell',
                [
                  '-NoProfile',
                  '-NonInteractive',
                  '-WindowStyle',
                  'Hidden',
                  '-Command',
                  "Add-Type -AssemblyName System.Windows.Forms; Add-Type -AssemblyName System.Drawing; [System.Windows.Forms.Clipboard]::SetImage([System.Drawing.Image]::FromFile('$safePath'))",
                ],
                runInShell: false,
              );
            } catch (_) {}
          }
        }
      }

      if (Platform.isWindows) {
        final summary = _buildTelegramSummaryText(winners, heading);
        final shareUrl = Uri.https('t.me', '/share/url', {
          'url': 'https://t.me',
          'text': summary,
        }).toString();
        final safeUrl = shareUrl.replaceAll("'", "''");
        await Process.start(
          'powershell',
          [
            '-NoProfile',
            '-NonInteractive',
            '-WindowStyle',
            'Hidden',
            '-Command',
            "Start-Process -FilePath '$safeUrl'",
          ],
          runInShell: false,
        );
      }

      if (mounted) {
        setState(() {
          _statusMessage = savedPngPath != null
              ? '✈️ Opened Telegram & copied Winner Card PNG to clipboard! Just press Ctrl+V in your student group.'
              : '✈️ Opened Telegram share window!';
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() => _statusMessage = 'Telegram share error: $e');
      }
    } finally {
      if (mounted) setState(() => _isCapturing = false);
    }
  }

  Future<void> _savePngForTelegram() async {
    if (_isCapturing) return;
    setState(() {
      _isCapturing = true;
      _statusMessage = null;
    });
    try {
      final boundary = _captureKey.currentContext?.findRenderObject()
          as RenderRepaintBoundary?;
      if (boundary == null) {
        setState(() => _statusMessage = 'Could not capture card preview.');
        return;
      }
      final image = await boundary.toImage(pixelRatio: 2.5);
      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      if (byteData == null) {
        setState(() => _statusMessage = 'Failed to encode PNG image.');
        return;
      }
      final bytes = byteData.buffer.asUint8List();
      final exportDir = Directory(r'C:\AI\unit1_book_app\exports');
      if (!await exportDir.exists()) {
        await exportDir.create(recursive: true);
      }
      final ts = DateTime.now()
          .toIso8601String()
          .replaceAll(':', '-')
          .split('.')
          .first;
      final prefix = switch (_mode) {
        _ReportCardMode.homeworkWinner => 'Homework_Winner',
        _ReportCardMode.weekChampion => 'Top_Student_Week',
        _ReportCardMode.monthChampion => 'Top_Student_Month',
        _ReportCardMode.scoresSheet => 'Homework_Scores',
      };
      final outPath = '${exportDir.path}\\${prefix}_$ts.png';
      await File(outPath).writeAsBytes(bytes, flush: true);
      if (Platform.isWindows) {
        try {
          await Process.start('explorer.exe', ['/select,', outPath]);
        } catch (_) {}
      }
      if (mounted) {
        setState(() {
          _statusMessage =
              'Saved PNG for Telegram: $outPath (opened in Explorer)';
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() => _statusMessage = 'Capture error: $e');
      }
    } finally {
      if (mounted) setState(() => _isCapturing = false);
    }
  }

  String _buildTelegramSummaryText(
    List<_RankedStudentResult> winners,
    String heading,
  ) {
    final sb = StringBuffer();
    sb.writeln('🏆 $heading');
    sb.writeln(
        'Class: ${_selectedClass == 'ALL' ? 'All Classes' : _selectedClass}');
    if (winners.isEmpty) {
      sb.writeln('No student submissions yet.');
    } else {
      for (int i = 0; i < winners.length && i < 3; i++) {
        final w = winners[i];
        final medal = i == 0 ? '👑 #1' : (i == 1 ? '🥈 #2' : '🥉 #3');
        sb.writeln(
            '$medal ${w.studentName}${w.studentClass.isNotEmpty ? ' (${w.studentClass})' : ''} — ${w.metricLabel}');
      }
    }
    sb.writeln('🎓 Bakan High School • English Grade 11');
    return sb.toString().trim();
  }

  Future<void> _broadcastWinnerAnnouncement(
    List<_RankedStudentResult> winners,
    String heading,
  ) async {
    if (widget.onBroadcastAnnouncement == null || _isBroadcasting) return;
    if (winners.isEmpty) {
      setState(() => _statusMessage = 'No winner found yet to announce.');
      return;
    }
    setState(() {
      _isBroadcasting = true;
      _statusMessage = null;
    });
    try {
      final top = winners.first;
      final summary = _buildTelegramSummaryText(winners, heading);
      final hw = _activeHomework;
      final announcement = HomeworkAssignment(
        id: 'announce_winner_${DateTime.now().millisecondsSinceEpoch}',
        title: '🏆 Congratulations ${top.studentName}! ($heading)',
        unitId: hw?.unitId ?? '1A',
        targetType: 'announcement',
        targetId: 'winner_announcement',
        instructions: summary,
        dueDate: '',
        createdAt: DateTime.now(),
      );
      await widget.onBroadcastAnnouncement!(announcement);
      if (mounted) {
        setState(() {
          _statusMessage =
              'Broadcasted winner announcement to all student apps!';
        });
      }
    } finally {
      if (mounted) setState(() => _isBroadcasting = false);
    }
  }

  Widget _buildScoresSheetCard(HomeworkAssignment? hw) {
    if (hw == null) {
      return const Padding(
        padding: EdgeInsets.all(24),
        child: Center(
          child: Text('Assign a homework first to view its scores sheet.'),
        ),
      );
    }
    final allNames = <String>{
      ...widget.classRoster.map((e) => e.trim()).where((e) => e.isNotEmpty),
      ...widget.leaderboard
          .map((e) => e.studentName.trim())
          .where((e) => e.isNotEmpty),
      ...widget.submissions
          .map((e) => e.studentName.trim())
          .where((e) => e.isNotEmpty),
    }.where(_matchesClassFilter).toList()
      ..sort();

    int doneCount = 0;
    final rows = <Map<String, String>>[];
    for (final name in allNames) {
      final norm = name.toLowerCase();
      final prof = _profileByNorm[norm];
      final matches = widget.submissions
          .where((sub) =>
              (sub.homeworkId == hw.id ||
                  (sub.homeworkId.isEmpty && sub.itemId == hw.targetId)) &&
              sub.studentName.trim().toLowerCase() == norm)
          .toList()
        ..sort((a, b) => b.totalScore.compareTo(a.totalScore));
      if (matches.isNotEmpty) {
        doneCount++;
        final best = matches.first;
        final pct = best.maxScore > 0
            ? ((best.totalScore / best.maxScore) * 100).round()
            : 100;
        rows.add({
          'name': name,
          'cls': prof?.studentClass ?? '',
          'score': '${best.totalScore}/${best.maxScore}',
          'pct': '$pct%',
          'status': 'Done',
        });
      } else {
        rows.add({
          'name': name,
          'cls': prof?.studentClass ?? '',
          'score': '-',
          'pct': '-',
          'status': 'Missing',
        });
      }
    }

    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'BAKAN HIGH SCHOOL • ENGLISH GRADE 11',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w900,
                        color: _kBlue,
                        letterSpacing: 0.6,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      hw.title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                        color: _kBlack,
                      ),
                    ),
                    Text(
                      'Unit ${hw.unitId} • ${_selectedClass == 'ALL' ? 'All Classes' : 'Class $_selectedClass'}${hw.dueDate.isNotEmpty ? ' • Due: ${hw.dueDate}' : ''}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF475569),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFFDCFCE7),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  '✅ Done: $doneCount',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF166534),
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFFFEE2E2),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  '❌ Missing: ${allNames.length - doneCount}',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF991B1B),
                  ),
                ),
              ),
            ],
          ),
          const Divider(height: 20, thickness: 2, color: _kBlack),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: const BoxDecoration(
              color: _kBlue,
              borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
            ),
            child: const Row(
              children: [
                SizedBox(
                  width: 30,
                  child: Text('#',
                      style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: 12)),
                ),
                Expanded(
                  flex: 4,
                  child: Text('Student Name',
                      style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: 12)),
                ),
                SizedBox(
                  width: 52,
                  child: Text('Class',
                      style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: 12)),
                ),
                SizedBox(
                  width: 66,
                  child: Text('Score',
                      style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: 12)),
                ),
                SizedBox(
                  width: 64,
                  child: Text('Status',
                      style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: 12)),
                ),
              ],
            ),
          ),
          ...rows.take(25).toList().asMap().entries.map((entry) {
            final idx = entry.key;
            final r = entry.value;
            final isDone = r['status'] == 'Done';
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
              decoration: BoxDecoration(
                color: idx.isEven ? const Color(0xFFF8FAFC) : Colors.white,
                border: const Border(
                  bottom: BorderSide(color: Color(0xFFE2E8F0)),
                ),
              ),
              child: Row(
                children: [
                  SizedBox(
                    width: 30,
                    child: Text('${idx + 1}',
                        style: const TextStyle(
                            fontWeight: FontWeight.w700, fontSize: 12)),
                  ),
                  Expanded(
                    flex: 4,
                    child: Text(
                      r['name'] ?? '',
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 12.5,
                        color: _kBlack,
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 52,
                    child: Text(r['cls'] ?? '',
                        style: const TextStyle(fontSize: 12)),
                  ),
                  SizedBox(
                    width: 66,
                    child: Text(
                      r['score'] ?? '-',
                      style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 12,
                        color: _kBlue,
                      ),
                    ),
                  ),
                  SizedBox(
                    width: 64,
                    child: Text(
                      isDone ? '✅ Done' : '❌ Miss',
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 11.5,
                        color: isDone
                            ? const Color(0xFF15803D)
                            : const Color(0xFFDC2626),
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
          if (rows.length > 25)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(
                '...and ${rows.length - 25} more students (Sync to Google Sheets for full printable roster).',
                style: const TextStyle(
                  fontSize: 11.5,
                  color: Color(0xFF64748B),
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildCongratsCard(
    List<_RankedStudentResult> winners,
    String kicker,
    String title,
    String subtitle,
    List<Color> gradientColors,
  ) {
    // Single-student spotlight for the teacher-selected rank (1st through 10th)!
    final safeIdx = winners.isEmpty
        ? 0
        : _selectedRankIndex.clamp(0, winners.length - 1);
    final spotlight = winners.isNotEmpty ? winners[safeIdx] : null;
    final rankNum = safeIdx + 1;
    final rankBadgeText = rankNum == 1
        ? '#1 👑'
        : (rankNum == 2 ? '#2 🥈' : (rankNum == 3 ? '#3 🥉' : '#$rankNum ⭐'));

    return Container(
      decoration: _customBgImagePath.isNotEmpty &&
              File(_customBgImagePath).existsSync()
          ? BoxDecoration(
              image: DecorationImage(
                image: localFileImageProvider(_customBgImagePath),
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(
                  Colors.black.withValues(alpha: 0.48),
                  BlendMode.darken,
                ),
              ),
            )
          : BoxDecoration(
              gradient: LinearGradient(
                colors: gradientColors,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
              decoration: BoxDecoration(
                color: _kGold,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                '🏆 $kicker',
                style: const TextStyle(
                  color: _kBlack,
                  fontWeight: FontWeight.w900,
                  fontSize: 11.5,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              fontSize: 20,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.85),
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          if (spotlight == null)
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Text(
                'No submissions yet for this selection.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
            )
          else
            // Single-Student Spotlight with Student Profile Photo & Details
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: _kGold.withValues(alpha: 0.9),
                  width: 1.8,
                ),
              ),
              child: Row(
                children: [
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(3),
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            colors: [_kGold, Color(0xFFFDE047), _kRed],
                          ),
                        ),
                        child: _buildStudentAvatar(
                          spotlight.profile,
                          spotlight.studentName,
                          radius: 42,
                          fallbackBg: _kBlue,
                        ),
                      ),
                      Positioned(
                        top: -6,
                        right: -6,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: _kGold,
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            rankBadgeText,
                            style: const TextStyle(
                              color: _kBlack,
                              fontWeight: FontWeight.w900,
                              fontSize: 11.5,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '👑 ${_ordinalRankLabel(rankNum)}',
                          style: const TextStyle(
                            color: Color(0xFFFDE047),
                            fontSize: 11.5,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          spotlight.studentName,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        if (spotlight.studentClass.isNotEmpty ||
                            spotlight.studentId.isNotEmpty)
                          Text(
                            [
                              if (spotlight.studentClass.isNotEmpty)
                                'Class ${spotlight.studentClass}',
                              if (spotlight.studentId.isNotEmpty)
                                'ID: ${spotlight.studentId}',
                            ].join(' • '),
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.88),
                              fontSize: 12.5,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 6,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: _kGold,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                '🎯 ${spotlight.metricLabel}',
                                style: const TextStyle(
                                  color: _kBlack,
                                  fontWeight: FontWeight.w900,
                                  fontSize: 12.5,
                                ),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.18),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                spotlight.subMetricLabel,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w800,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 14),
          Divider(color: Colors.white.withValues(alpha: 0.20), height: 1),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '🎓 Bakan High School • English Grade 11',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.8),
                  fontSize: 11.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                'Keep up the great work! 👏',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.8),
                  fontSize: 11.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final hw = _activeHomework;
    final winners = switch (_mode) {
      _ReportCardMode.homeworkWinner =>
        hw != null ? _computeHomeworkWinners(hw) : <_RankedStudentResult>[],
      _ReportCardMode.weekChampion => _computePeriodChampions(days: 7),
      _ReportCardMode.monthChampion => _computePeriodChampions(days: 30),
      _ReportCardMode.scoresSheet =>
        hw != null ? _computeHomeworkWinners(hw) : <_RankedStudentResult>[],
    };

    final heading = switch (_mode) {
      _ReportCardMode.homeworkWinner =>
        hw != null ? 'Best in Homework: ${hw.title}' : 'Best in Homework',
      _ReportCardMode.weekChampion => 'Top Student of the Week',
      _ReportCardMode.monthChampion => 'Top Student of the Month',
      _ReportCardMode.scoresSheet =>
        hw != null ? 'Homework Scores: ${hw.title}' : 'Homework Scores',
    };

    return AlertDialog(
      title: Row(
        children: [
          const Icon(Icons.emoji_events_rounded, color: _kDarkYellow),
          const SizedBox(width: 8),
          const Expanded(
            child: Text(
              'Winner Cards & Telegram Screenshot',
              style: TextStyle(fontWeight: FontWeight.w900, fontSize: 17),
            ),
          ),
          IconButton(
            tooltip: 'Close',
            icon: const Icon(Icons.close_rounded),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 680),
        child: SizedBox(
          width: double.maxFinite,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Mode Switcher
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    ChoiceChip(
                      key: const Key('report_mode_homework'),
                      label: const Text('🏆 Best in Homework'),
                      selected: _mode == _ReportCardMode.homeworkWinner,
                      onSelected: (_) =>
                          setState(() => _mode = _ReportCardMode.homeworkWinner),
                    ),
                    ChoiceChip(
                      key: const Key('report_mode_week'),
                      label: const Text('🌟 Top of the Week'),
                      selected: _mode == _ReportCardMode.weekChampion,
                      onSelected: (_) =>
                          setState(() => _mode = _ReportCardMode.weekChampion),
                    ),
                    ChoiceChip(
                      key: const Key('report_mode_month'),
                      label: const Text('👑 Top of the Month'),
                      selected: _mode == _ReportCardMode.monthChampion,
                      onSelected: (_) =>
                          setState(() => _mode = _ReportCardMode.monthChampion),
                    ),
                    ChoiceChip(
                      key: const Key('report_mode_sheet'),
                      label: const Text('📋 Homework Scores'),
                      selected: _mode == _ReportCardMode.scoresSheet,
                      onSelected: (_) =>
                          setState(() => _mode = _ReportCardMode.scoresSheet),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                // Filters row
                Wrap(
                  spacing: 10,
                  runSpacing: 8,
                  children: [
                    if ((_mode == _ReportCardMode.homeworkWinner ||
                            _mode == _ReportCardMode.scoresSheet) &&
                        _realHomeworks.isNotEmpty)
                      SizedBox(
                        width: 310,
                        child: DropdownButtonFormField<String>(
                          key: const Key('report_hw_dropdown'),
                          initialValue: _activeHomework?.id,
                          isDense: true,
                          decoration: const InputDecoration(
                            labelText: 'Select Homework Title',
                          ),
                          items: _realHomeworks
                              .map(
                                (h) => DropdownMenuItem(
                                  value: h.id,
                                  child: Text(
                                    'Unit ${h.unitId}: ${h.title}',
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              )
                              .toList(),
                          onChanged: (val) =>
                              setState(() => _selectedHomeworkId = val),
                        ),
                      ),
                    SizedBox(
                      width: 170,
                      child: DropdownButtonFormField<String>(
                        key: const Key('report_class_dropdown'),
                        initialValue: _selectedClass,
                        isDense: true,
                        decoration: const InputDecoration(
                          labelText: 'Class Filter',
                        ),
                        items: _availableClasses
                            .map(
                              (c) => DropdownMenuItem(
                                value: c,
                                child: Text(c == 'ALL' ? 'All Classes' : 'Class $c'),
                              ),
                            )
                            .toList(),
                        onChanged: (val) => setState(() {
                          _selectedClass = val ?? 'ALL';
                          _selectedRankIndex = 0;
                        }),
                      ),
                    ),
                    if (_mode != _ReportCardMode.scoresSheet) ...[
                      SizedBox(
                        width: 155,
                        child: DropdownButtonFormField<int>(
                          key: const Key('report_rank_dropdown'),
                          initialValue: _selectedRankIndex,
                          isDense: true,
                          decoration: const InputDecoration(
                            labelText: 'Spotlight Rank',
                          ),
                          items: List.generate(
                            10,
                            (i) => DropdownMenuItem(
                              value: i,
                              child: Text('#${i + 1} (${i == 0 ? "1st" : i == 1 ? "2nd" : i == 2 ? "3rd" : "${i + 1}th"})'),
                            ),
                          ),
                          onChanged: (v) =>
                              setState(() => _selectedRankIndex = v ?? 0),
                        ),
                      ),
                      SizedBox(
                        width: 150,
                        child: DropdownButtonFormField<int>(
                          key: const Key('report_bg_style_dropdown'),
                          initialValue: _selectedBgStyle,
                          isDense: true,
                          decoration: const InputDecoration(
                            labelText: 'Card Theme',
                          ),
                          items: _kCardBgStyles
                              .asMap()
                              .entries
                              .map((e) => DropdownMenuItem(
                                    value: e.key,
                                    child: Text(e.value.name),
                                  ))
                              .toList(),
                          onChanged: (v) => setState(() {
                            _selectedBgStyle = v ?? 0;
                            _customBgImagePath = '';
                          }),
                        ),
                      ),
                      OutlinedButton.icon(
                        icon: const Icon(Icons.wallpaper_rounded, size: 16),
                        label: Text(
                          _customBgImagePath.isNotEmpty
                              ? 'Change BG'
                              : 'Custom BG',
                        ),
                        onPressed: () async {
                          final picked = await ImagePicker()
                              .pickImage(source: ImageSource.gallery);
                          if (picked != null && mounted) {
                            setState(() => _customBgImagePath = picked.path);
                          }
                        },
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 12),
                // Screenshot-ready Card wrapped in RepaintBoundary
                RepaintBoundary(
                  key: _captureKey,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: _kBlack, width: 2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const SizedBox(
                            height: 6,
                            child: Row(
                              children: [
                                Expanded(child: ColoredBox(color: _kBlue)),
                                Expanded(child: ColoredBox(color: _kRed)),
                                Expanded(child: ColoredBox(color: _kBlack)),
                                Expanded(child: ColoredBox(color: _kDarkYellow)),
                              ],
                            ),
                          ),
                          if (_mode == _ReportCardMode.scoresSheet)
                            _buildScoresSheetCard(hw)
                          else if (_mode == _ReportCardMode.homeworkWinner)
                            _buildCongratsCard(
                              winners,
                              'CONGRATULATIONS • BEST IN HOMEWORK',
                              hw?.title ?? 'No Homework Selected',
                              '${_selectedClass == 'ALL' ? 'All Classes' : 'Class $_selectedClass'} • ${winners.length} Students Scored',
                              _kCardBgStyles[_selectedBgStyle].colors,
                            )
                          else if (_mode == _ReportCardMode.weekChampion)
                            _buildCongratsCard(
                              winners,
                              'CONGRATULATIONS • TOP STUDENT OF THE WEEK',
                              'Weekly Champion (Last 7 Days)',
                              '${_selectedClass == 'ALL' ? 'All Classes' : 'Class $_selectedClass'} • Highest Weekly Score',
                              _kCardBgStyles[_selectedBgStyle].colors,
                            )
                          else
                            _buildCongratsCard(
                              winners,
                              'CONGRATULATIONS • TOP STUDENT OF THE MONTH',
                              'Monthly Champion (Last 30 Days)',
                              '${_selectedClass == 'ALL' ? 'All Classes' : 'Class $_selectedClass'} • Top Monthly Performance',
                              _kCardBgStyles[_selectedBgStyle].colors,
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
                if (_statusMessage != null) ...[
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0xFFECFDF5),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: const Color(0xFF86EFAC)),
                    ),
                    child: Text(
                      _statusMessage!,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF166534),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
      actions: [
        OutlinedButton.icon(
          key: const Key('report_copy_text_btn'),
          icon: const Icon(Icons.copy_rounded, size: 17),
          label: const Text('Copy Telegram Text'),
          onPressed: () async {
            final txt = _buildTelegramSummaryText(winners, heading);
            await Clipboard.setData(ClipboardData(text: txt));
            if (mounted) {
              setState(() => _statusMessage = 'Copied Telegram summary text!');
            }
          },
        ),
        if (widget.onBroadcastAnnouncement != null)
          OutlinedButton.icon(
            key: const Key('report_announce_btn'),
            icon: const Icon(Icons.campaign_rounded, size: 18),
            label: Text(_isBroadcasting ? 'Sending...' : 'Announce to Students'),
            onPressed: _isBroadcasting
                ? null
                : () => _broadcastWinnerAnnouncement(winners, heading),
          ),
        FilledButton.icon(
          key: const Key('report_send_telegram_btn'),
          style: FilledButton.styleFrom(backgroundColor: const Color(0xFF0284C7)),
          icon: const Icon(Icons.send_rounded, size: 17),
          label: const Text('Send to Telegram'),
          onPressed: _isCapturing
              ? null
              : () => _sendCardToTelegram(winners, heading),
        ),
        FilledButton.icon(
          key: const Key('report_save_png_btn'),
          style: FilledButton.styleFrom(backgroundColor: _kBlue),
          icon: _isCapturing
              ? const SizedBox(
                  width: 14,
                  height: 14,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
              : const Icon(Icons.camera_alt_rounded, size: 18),
          label: const Text('Save PNG for Telegram'),
          onPressed: _isCapturing ? null : _savePngForTelegram,
        ),
      ],
    );
  }
}
