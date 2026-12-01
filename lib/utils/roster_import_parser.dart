import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

/// Represents a student record parsed from CSV, TSV, Cambodian school PDF text,
/// or a plain one-name-per-line roster list.
class ParsedRosterStudent {
  final String studentId;
  final String name;
  final String gender;
  final String className;
  final String academicYear;

  const ParsedRosterStudent({
    this.studentId = '',
    required this.name,
    this.gender = '',
    this.className = '11A',
    this.academicYear = '2026-2027',
  });

  bool get isFemale => gender == 'ស';
  bool get isMale => gender == 'ប';

  ParsedRosterStudent copyWith({
    String? studentId,
    String? name,
    String? gender,
    String? className,
    String? academicYear,
  }) {
    return ParsedRosterStudent(
      studentId: studentId ?? this.studentId,
      name: name ?? this.name,
      gender: gender ?? this.gender,
      className: className ?? this.className,
      academicYear: academicYear ?? this.academicYear,
    );
  }

  Map<String, dynamic> toJson() => {
        'studentId': studentId,
        'name': name,
        'gender': gender,
        'className': className,
        'academicYear': academicYear,
      };

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ParsedRosterStudent &&
        other.studentId == studentId &&
        other.name == name &&
        other.gender == gender &&
        other.className == className &&
        other.academicYear == academicYear;
  }

  @override
  int get hashCode =>
      Object.hash(studentId, name, gender, className, academicYear);

  @override
  String toString() =>
      'ParsedRosterStudent(studentId: $studentId, name: $name, '
      'gender: $gender, className: $className, academicYear: $academicYear)';
}

/// Parses batch roster text from CSV, TSV, pasted Khmer/Cambodian school PDF
/// rows (single-column or 2-column), or plain one-student-name-per-line lists.
///
/// Deduplicates students cleanly while preserving their first-seen order.
List<ParsedRosterStudent> parseBatchRosterText(
  String rawText, {
  String defaultClass = '11A',
  String defaultYear = '2026-2027',
}) {
  final normalizedText = _preprocessInputText(rawText);
  if (normalizedText.isEmpty) return const [];

  final effectiveClass = defaultClass.trim();
  final effectiveYear = _normalizeYearText(defaultYear.trim());
  final lines = normalizedText.split('\n');

  _CsvColumnMapping? activeHeader;
  String? activeDelimiter;
  final parsed = <ParsedRosterStudent>[];

  for (final rawLine in lines) {
    final line = rawLine.trim();
    if (line.isEmpty) continue;

    // Check whether this line establishes a CSV/TSV/pipe header mapping.
    final detectedHeader = _tryParseHeaderLine(line);
    if (detectedHeader != null) {
      activeHeader = detectedHeader.mapping;
      activeDelimiter = detectedHeader.delimiter;
      continue;
    }

    if (_isBoilerplateOrMetadataLine(line)) continue;

    // 1. Header-mapped delimited row (supports single or paired 2-col tables).
    if (activeHeader != null &&
        activeDelimiter != null &&
        line.contains(activeDelimiter)) {
      final cells = _splitDelimitedLine(line, activeDelimiter);
      if (cells.length >= 2) {
        parsed.addAll(
          _parseHeaderMappedCells(
            cells,
            activeHeader,
            defaultClass: effectiveClass,
            defaultYear: effectiveYear,
          ),
        );
        continue;
      }
    }

    // 2. Multi-column or single-column Khmer/Cambodian school PDF row
    //    (spaces or tabs). Checked before TSV when 2+ anchor columns exist.
    final pdfCandidates = _tryParsePdfRowLine(
      line,
      defaultClass: effectiveClass,
      defaultYear: effectiveYear,
    );
    if (pdfCandidates != null) {
      parsed.addAll(pdfCandidates);
      continue;
    }

    // 3. Headerless CSV / TSV / pipe-delimited row.
    final delimiter = _detectLineDelimiter(line);
    if (delimiter != null) {
      final cells = _splitDelimitedLine(line, delimiter);
      if (cells.length >= 2) {
        final rowStudents = _parseHeaderlessDelimitedCells(
          cells,
          defaultClass: effectiveClass,
          defaultYear: effectiveYear,
        );
        if (rowStudents.isNotEmpty) {
          parsed.addAll(rowStudents);
          continue;
        }
      } else if (cells.length == 1) {
        final single = _parsePlainNameLine(
          cells.first,
          defaultClass: effectiveClass,
          defaultYear: effectiveYear,
        );
        if (single != null) parsed.add(single);
        continue;
      }
    }

    // 4. Plain single-student-name line (Khmer or English).
    final plainStudent = _parsePlainNameLine(
      line,
      defaultClass: effectiveClass,
      defaultYear: effectiveYear,
    );
    if (plainStudent != null) {
      parsed.add(plainStudent);
    }
  }

  return _deduplicateStudents(parsed);
}

/// Opens a native Windows file picker for `.csv`, `.tsv`, `.txt`, and `.pdf`
/// roster files and extracts the text content.
///
/// Returns `null` on non-Windows platforms or when the user cancels the dialog.
/// Returns extracted text (or `''` for image-only/empty files) when a file is
/// selected.
Future<String?> pickAndReadRosterFileTextOnWindows() async {
  if (!Platform.isWindows) return null;

  // Use a TopMost invisible owner form so OpenFileDialog surfaces in front
  // of the Flutter window, and Base64-encode UTF-8 path for Khmer folder safety.
  const psScript = r'''
$ProgressPreference = 'SilentlyContinue'
Add-Type -AssemblyName System.Windows.Forms
$dlg = New-Object System.Windows.Forms.OpenFileDialog
$dlg.Title = 'Import Student Roster (.csv, .tsv, .txt, .pdf)'
$dlg.Filter = 'Roster Files (*.csv;*.tsv;*.txt;*.pdf)|*.csv;*.tsv;*.txt;*.pdf|CSV Files (*.csv)|*.csv|TSV Files (*.tsv)|*.tsv|Text Files (*.txt)|*.txt|PDF Files (*.pdf)|*.pdf|All Files (*.*)|*.*'
$dlg.Multiselect = $false
$owner = New-Object System.Windows.Forms.Form -Property @{ TopMost = $true; ShowInTaskbar = $false }
try {
  if ($dlg.ShowDialog($owner) -eq [System.Windows.Forms.DialogResult]::OK -and $dlg.FileName) {
    $bytes = [System.Text.Encoding]::UTF8.GetBytes($dlg.FileName)
    [Convert]::ToBase64String($bytes)
  }
} finally {
  $owner.Dispose()
  $dlg.Dispose()
}
''';

  try {
    final encodedCmd = _encodePowerShellCommand(psScript);
    final result = await Process.run(
      'powershell',
      [
        '-NoProfile',
        '-STA',
        '-WindowStyle',
        'Hidden',
        '-EncodedCommand',
        encodedCmd,
      ],
      runInShell: false,
      stdoutEncoding: utf8,
      stderrEncoding: utf8,
    );
    if (result.exitCode != 0) return null;

    final b64Path = result.stdout.toString().trim();
    if (b64Path.isEmpty) return null;

    final filePath = utf8.decode(base64Decode(b64Path), allowMalformed: true);
    if (filePath.trim().isEmpty) return null;

    final file = File(filePath);
    if (!await file.exists()) return null;

    final bytes = await file.readAsBytes();
    final dotIdx = filePath.lastIndexOf('.');
    final ext = dotIdx >= 0 ? filePath.substring(dotIdx).toLowerCase() : '';
    return extractTextFromRosterFileBytes(bytes, extension: ext);
  } catch (_) {
    return null;
  }
}

/// Extracts readable text from raw `.txt`, `.csv`, `.tsv`, or text-`.pdf` bytes.
String extractTextFromRosterFileBytes(
  Uint8List bytes, {
  String extension = '',
}) {
  if (bytes.isEmpty) return '';
  final lowerExt = extension.trim().toLowerCase();
  final looksLikePdf = lowerExt == '.pdf' ||
      (bytes.length >= 4 &&
          bytes[0] == 0x25 &&
          bytes[1] == 0x50 &&
          bytes[2] == 0x44 &&
          bytes[3] == 0x46); // "%PDF"

  if (looksLikePdf) {
    return extractPdfLiteralText(bytes);
  }
  return _decodePlainTextBytes(bytes);
}

/// Extracts literal text strings (and UTF-16BE BOM hex/literal strings) from a
/// text-based PDF, supporting both uncompressed and `/FlateDecode` streams.
String extractPdfLiteralText(Uint8List pdfBytes) {
  if (pdfBytes.isEmpty) return '';

  final rawLatin1 = latin1.decode(pdfBytes, allowInvalid: true);
  final extractedBuffers = <String>[];

  final streamChunks = _extractPdfStreams(pdfBytes, rawLatin1);
  if (streamChunks.isNotEmpty) {
    for (final chunk in streamChunks) {
      final chunkText = _extractTextOperatorsFromContentStream(chunk);
      if (chunkText.trim().isNotEmpty) {
        extractedBuffers.add(chunkText);
      }
    }
  }

  // Fallback for synthetic/minimal PDFs with text operators outside stream blocks.
  if (extractedBuffers.isEmpty) {
    final directText = _extractTextOperatorsFromContentStream(pdfBytes);
    if (directText.trim().isNotEmpty) {
      extractedBuffers.add(directText);
    }
  }

  return extractedBuffers
      .join('\n')
      .replaceAll('\r\n', '\n')
      .replaceAll('\r', '\n')
      .split('\n')
      .map((l) => l.trimRight())
      .where((l) => l.trim().isNotEmpty)
      .join('\n');
}

// ---------------------------------------------------------------------------
// Input normalization & boilerplate filtering
// ---------------------------------------------------------------------------

String _preprocessInputText(String raw) {
  return raw
      .replaceAll('\uFEFF', '')
      .replaceAll('\r\n', '\n')
      .replaceAll('\r', '\n')
      .replaceAll(RegExp(r'[\u00A0\u2000-\u200A\u202F\u205F\u3000]'), ' ')
      .trim();
}

String _normalizeKhmerDigits(String input) {
  const khmerZero = 0x17E0;
  final sb = StringBuffer();
  for (final rune in input.runes) {
    if (rune >= khmerZero && rune <= khmerZero + 9) {
      sb.writeCharCode(0x30 + (rune - khmerZero));
    } else {
      sb.writeCharCode(rune);
    }
  }
  return sb.toString();
}

String _collapseSpaces(String input) =>
    input.trim().replaceAll(RegExp(r'\s+'), ' ');

String _normalizeYearText(String input) {
  return _normalizeKhmerDigits(input)
      .replaceAll(RegExp(r'[–—]'), '-')
      .replaceAll(RegExp(r'\s*-\s*'), '-')
      .trim();
}

String _normalizeGender(String raw, {bool allowCustom = false}) {
  final cleaned = raw
      .trim()
      .replaceAll(RegExp(r'^[(\[{.,:;]+|[)\]}.,:;]+$'), '')
      .trim();
  if (cleaned.isEmpty) return '';

  final lower = cleaned.toLowerCase();
  if (cleaned == 'ប' ||
      cleaned == 'ប្រុស' ||
      lower == 'm' ||
      lower == 'male' ||
      lower == 'boy') {
    return 'ប';
  }
  if (cleaned == 'ស' ||
      cleaned == 'ស្រី' ||
      lower == 'f' ||
      lower == 'female' ||
      lower == 'girl') {
    return 'ស';
  }
  if (!allowCustom || lower == '-' || lower == 'n/a' || lower == 'none') {
    return '';
  }
  return cleaned;
}

bool _isStrictGenderToken(String token) =>
    _normalizeGender(token).isNotEmpty &&
    token.trim().replaceAll(RegExp(r'^[(\[{.,:;]+|[)\]}.,:;]+$'), '') !=
        'ប្រុស' &&
    token.trim().replaceAll(RegExp(r'^[(\[{.,:;]+|[)\]}.,:;]+$'), '') !=
        'ស្រី';

bool _isAnyGenderToken(String token) => _normalizeGender(token).isNotEmpty;

bool _looksLikeOrderNumber(String raw) {
  final norm = _normalizeKhmerDigits(raw.trim())
      .replaceAll(RegExp(r'[.)]+$'), '');
  return RegExp(r'^\d{1,3}$').hasMatch(norm);
}

bool _looksLikeStudentId(String raw) {
  final norm = _normalizeKhmerDigits(raw.trim());
  if (norm.isEmpty) return false;
  if (_looksLikeAcademicYear(norm)) return false;
  // Numeric IDs of 4-12 digits (e.g. 112026) or alphanumeric IDs like S101, 11A-01.
  if (RegExp(r'^\d{4,12}$').hasMatch(norm)) return true;
  if (RegExp(r'^[A-Za-z]{1,4}[-_]?\d{2,10}$').hasMatch(norm)) return true;
  if (RegExp(r'^\d{1,3}[A-Za-z]?[-_]\d{2,6}$').hasMatch(norm)) return true;
  return false;
}

bool _looksLikeAcademicYear(String raw) {
  final norm = _normalizeYearText(raw);
  if (RegExp(r'^(19|20)\d{2}-(19|20)\d{2}$').hasMatch(norm)) return true;
  if (RegExp(r'^(19|20)\d{2}/(19|20)\d{2}$').hasMatch(norm)) return true;
  if (RegExp(r'^20\d{2}$').hasMatch(norm)) return true;
  return false;
}

bool _looksLikeSchool(String raw) {
  final t = raw.trim();
  if (t.isEmpty) return false;
  final lower = t.toLowerCase();
  if (t.startsWith('វ.') ||
      t.startsWith('វ.ិ') ||
      t.startsWith('វិ.') ||
      t.contains('វិទ្យាល័យ') ||
      t.contains('អនុវិទ្យាល័យ') ||
      t.startsWith('អនុ.') ||
      t.contains('បឋមសិក្សា') ||
      t.startsWith('បឋម.') ||
      t.startsWith('សាលា')) {
    return true;
  }
  return lower.contains('high school') ||
      lower.contains('secondary school') ||
      lower.endsWith(' school');
}

bool _looksLikeClassName(String raw) {
  final norm = _normalizeKhmerDigits(raw.trim());
  if (norm.isEmpty) return false;
  if (_looksLikeSchool(norm) || _isAnyGenderToken(norm)) return false;
  if (_looksLikeAcademicYear(norm)) return false;
  if (RegExp(r'^\d{1,2}\s*[A-Za-z]$').hasMatch(norm)) return true;
  if (RegExp(r'^\d{1,2}[A-Za-z]\s*\(\d{4}\)$').hasMatch(norm)) return true;
  final lower = norm.toLowerCase();
  return lower.startsWith('class ') ||
      lower.startsWith('grade ') ||
      lower.startsWith('cambodia ') ||
      norm.startsWith('ថ្នាក់');
}

bool _isBoilerplateOrMetadataLine(String line) {
  final norm = _normalizeKhmerDigits(line).trim();
  if (norm.isEmpty) return true;
  if (RegExp(r'^[\s\-=_*•·|.,:;()]+$').hasMatch(norm)) return true;
  if (RegExp(r'^\d+$').hasMatch(norm)) return true;
  if (_isAnyGenderToken(norm)) return true;
  if (_looksLikeAcademicYear(norm)) return true;
  if (_looksLikeClassName(norm)) return true;
  if (!norm.contains(',') &&
      !norm.contains('\t') &&
      !norm.contains('|') &&
      !RegExp(r'^[0-9០-៩]').hasMatch(norm) &&
      !_pdfRecordAnchorPattern.hasMatch(norm) &&
      _looksLikeSchool(norm)) {
    return true;
  }

  final lower = norm.toLowerCase();
  const boilerplatePrefixes = [
    'ព្រះរាជាណាចក្រកម្ពុជា',
    'ជាតិ សាសនា ព្រះមហាក្សត្រ',
    'ក្រសួងអប់រំ',
    'មន្ទីរអប់រំ',
    'ការិយាល័យអប់រំ',
    'បញ្ជីឈ្មោះ',
    'បញ្ជីរាយនាម',
    'ឆ្នាំសិក្សា',
    'សរុប',
    'ទំព័រ',
    'នាយកសាលា',
    'គ្រូបន្ទុកថ្នាក់',
    'ថ្ងៃទី',
    'total:',
    'total ',
    'academic year',
  ];
  for (final p in boilerplatePrefixes) {
    if (lower.startsWith(p)) return true;
  }
  if (RegExp(r'^page\s+\d+(\s+of\s+\d+)?$', caseSensitive: false)
      .hasMatch(norm)) {
    return true;
  }

  // Space-separated table column header lines (e.g. "ល.រ អត្តលេខ គោត្តនាម...").
  final hasKhmerHeaderCombo =
      (norm.contains('អត្តលេខ') || norm.contains('ល.រ')) &&
          (norm.contains('ឈ្មោះ') ||
              norm.contains('គោត្តនាម') ||
              norm.contains('ភេទ'));
  if (hasKhmerHeaderCombo) return true;

  final hasEngHeaderCombo =
      (lower.contains('student id') || RegExp(r'\bno\.?\b').hasMatch(lower)) &&
          lower.contains('name') &&
          (lower.contains('gender') || lower.contains('sex'));
  if (hasEngHeaderCombo) return true;

  return false;
}

// ---------------------------------------------------------------------------
// CSV / TSV / Pipe-delimited parsing
// ---------------------------------------------------------------------------

enum _HeaderField { order, studentId, name, gender, className, academicYear, school }

class _CsvColumnMapping {
  final Map<int, _HeaderField> columns;
  final int? secondGroupStart;

  const _CsvColumnMapping(this.columns, {this.secondGroupStart});
}

class _DetectedHeader {
  final String delimiter;
  final _CsvColumnMapping mapping;

  const _DetectedHeader(this.delimiter, this.mapping);
}

String? _detectLineDelimiter(String line) {
  if (line.contains('\t')) return '\t';
  if (line.contains(',')) return ',';
  if (line.contains('|')) return '|';
  if (line.contains(';')) return ';';
  return null;
}

List<String> _splitDelimitedLine(String line, String delimiter) {
  if (delimiter != ',' && delimiter != ';') {
    return line.split(delimiter).map((c) => _stripOuterQuotes(c.trim())).toList();
  }

  final cells = <String>[];
  final sb = StringBuffer();
  bool inQuotes = false;

  for (int i = 0; i < line.length; i++) {
    final ch = line[i];
    if (ch == '"') {
      if (inQuotes && i + 1 < line.length && line[i + 1] == '"') {
        sb.write('"');
        i++;
      } else {
        inQuotes = !inQuotes;
      }
    } else if (!inQuotes && ch == delimiter) {
      cells.add(sb.toString().trim());
      sb.clear();
    } else {
      sb.write(ch);
    }
  }
  cells.add(sb.toString().trim());
  return cells;
}

String _stripOuterQuotes(String value) {
  if (value.length >= 2 &&
      ((value.startsWith('"') && value.endsWith('"')) ||
          (value.startsWith("'") && value.endsWith("'")))) {
    return value.substring(1, value.length - 1).trim();
  }
  return value;
}

_HeaderField? _classifyHeaderCell(String rawCell) {
  final norm = _collapseSpaces(rawCell)
      .toLowerCase()
      .replaceAll('_', ' ')
      .replaceAll('-', ' ');
  switch (norm) {
    case 'order':
    case 'no':
    case 'no.':
    case 'num':
    case 'number':
    case '#':
    case 'ល.រ':
    case 'លេខរៀង':
      return _HeaderField.order;
    case 'id':
    case 'studentid':
    case 'student id':
    case 'code':
    case 'អត្តលេខ':
    case 'អត្តលេខសិស្ស':
    case 'លេខសម្គាល់':
      return _HeaderField.studentId;
    case 'name':
    case 'studentname':
    case 'student name':
    case 'fullname':
    case 'full name':
    case 'student':
    case 'ឈ្មោះ':
    case 'ឈ្មោះសិស្ស':
    case 'គោត្តនាម':
    case 'គោត្តនាម និងនាម':
    case 'គោត្តនាម នាម':
      return _HeaderField.name;
    case 'gender':
    case 'sex':
    case 'ភេទ':
      return _HeaderField.gender;
    case 'class':
    case 'classname':
    case 'class name':
    case 'studentclass':
    case 'student class':
    case 'grade':
    case 'cohort':
    case 'ថ្នាក់':
    case 'ថ្នាក់ទី':
      return _HeaderField.className;
    case 'year':
    case 'academicyear':
    case 'academic year':
    case 'schoolyear':
    case 'school year':
    case 'ឆ្នាំសិក្សា':
    case 'ឆ្នាំ':
      return _HeaderField.academicYear;
    case 'school':
    case 'សាលា':
    case 'វិទ្យាល័យ':
    case 'គ្រឹះស្ថានសិក្សា':
      return _HeaderField.school;
    default:
      return null;
  }
}

_DetectedHeader? _tryParseHeaderLine(String line) {
  final delimiter = _detectLineDelimiter(line);
  if (delimiter == null) return null;

  final cells = _splitDelimitedLine(line, delimiter);
  if (cells.length < 2) return null;

  final map = <int, _HeaderField>{};
  int? secondGroupStart;
  bool seenName = false;
  bool seenIdOrOrder = false;

  for (int i = 0; i < cells.length; i++) {
    final field = _classifyHeaderCell(cells[i]);
    if (field == null) continue;
    if (secondGroupStart == null &&
        ((field == _HeaderField.name && seenName) ||
            ((field == _HeaderField.order || field == _HeaderField.studentId) &&
                seenName &&
                seenIdOrOrder))) {
      secondGroupStart = i;
    }
    if (field == _HeaderField.name) seenName = true;
    if (field == _HeaderField.order || field == _HeaderField.studentId) {
      seenIdOrOrder = true;
    }
    map[i] = field;
  }

  // Must recognize at least 2 known header columns including name.
  if (map.length >= 2 && map.values.contains(_HeaderField.name)) {
    return _DetectedHeader(
      delimiter,
      _CsvColumnMapping(map, secondGroupStart: secondGroupStart),
    );
  }
  return null;
}

List<ParsedRosterStudent> _parseHeaderMappedCells(
  List<String> cells,
  _CsvColumnMapping mapping, {
  required String defaultClass,
  required String defaultYear,
}) {
  final splitAt = mapping.secondGroupStart;
  if (splitAt == null || cells.length <= splitAt) {
    final s = _extractStudentFromMappedSlice(
      cells,
      mapping.columns,
      offset: 0,
      defaultClass: defaultClass,
      defaultYear: defaultYear,
    );
    return s != null ? [s] : const [];
  }

  final leftMap = <int, _HeaderField>{};
  final rightMap = <int, _HeaderField>{};
  mapping.columns.forEach((idx, field) {
    if (idx < splitAt) {
      leftMap[idx] = field;
    } else {
      rightMap[idx - splitAt] = field;
    }
  });

  final results = <ParsedRosterStudent>[];
  final left = _extractStudentFromMappedSlice(
    cells.sublist(0, splitAt),
    leftMap,
    offset: 0,
    defaultClass: defaultClass,
    defaultYear: defaultYear,
  );
  if (left != null) results.add(left);

  final right = _extractStudentFromMappedSlice(
    cells.sublist(splitAt),
    rightMap,
    offset: 0,
    defaultClass: defaultClass,
    defaultYear: defaultYear,
  );
  if (right != null) results.add(right);
  return results;
}

ParsedRosterStudent? _extractStudentFromMappedSlice(
  List<String> cells,
  Map<int, _HeaderField> map, {
  required int offset,
  required String defaultClass,
  required String defaultYear,
}) {
  String id = '';
  String name = '';
  String gender = '';
  String className = defaultClass;
  String academicYear = defaultYear;

  map.forEach((colIdx, field) {
    final idx = colIdx - offset;
    if (idx < 0 || idx >= cells.length) return;
    final val = cells[idx].trim();
    if (val.isEmpty) return;

    switch (field) {
      case _HeaderField.studentId:
        id = _normalizeKhmerDigits(val);
        break;
      case _HeaderField.name:
        name = _collapseSpaces(val);
        break;
      case _HeaderField.gender:
        gender = _normalizeGender(val, allowCustom: true);
        break;
      case _HeaderField.className:
        className = _collapseSpaces(val);
        break;
      case _HeaderField.academicYear:
        academicYear = _normalizeYearText(val);
        break;
      case _HeaderField.order:
      case _HeaderField.school:
        break;
    }
  });

  if (name.isEmpty || _isBoilerplateOrMetadataLine(name)) return null;

  return ParsedRosterStudent(
    studentId: id,
    name: name,
    gender: gender,
    className: className.isEmpty ? defaultClass : className,
    academicYear: academicYear.isEmpty ? defaultYear : academicYear,
  );
}

List<ParsedRosterStudent> _parseHeaderlessDelimitedCells(
  List<String> rawCells, {
  required String defaultClass,
  required String defaultYear,
}) {
  final cells = List<String>.from(rawCells);
  while (cells.isNotEmpty && cells.last.isEmpty) {
    cells.removeLast();
  }
  if (cells.isEmpty) return const [];

  // Support 2-column side-by-side TSV/CSV rows (e.g. 10 columns: 5 + 5).
  if (cells.length >= 8) {
    for (int mid = 3; mid <= cells.length - 3; mid++) {
      if (_looksLikeOrderNumber(cells[0]) &&
          _looksLikeStudentId(cells[1]) &&
          _looksLikeOrderNumber(cells[mid]) &&
          _looksLikeStudentId(cells[mid + 1])) {
        final left = _parseHeaderlessSingleRow(
          cells.sublist(0, mid),
          defaultClass: defaultClass,
          defaultYear: defaultYear,
        );
        final right = _parseHeaderlessSingleRow(
          cells.sublist(mid),
          defaultClass: defaultClass,
          defaultYear: defaultYear,
        );
        return [
          if (left != null) left,
          if (right != null) right,
        ];
      }
    }
  }

  final single = _parseHeaderlessSingleRow(
    cells,
    defaultClass: defaultClass,
    defaultYear: defaultYear,
  );
  return single != null ? [single] : const [];
}

ParsedRosterStudent? _parseHeaderlessSingleRow(
  List<String> cells, {
  required String defaultClass,
  required String defaultYear,
}) {
  if (cells.length == 1) {
    return _parsePlainNameLine(
      cells.first,
      defaultClass: defaultClass,
      defaultYear: defaultYear,
    );
  }

  String studentId = '';
  String name = '';
  String gender = '';
  String className = defaultClass;
  String academicYear = defaultYear;

  int idx = 0;

  // Case A: Leading empty ID column (e.g. ",Dara Sok,M,11B,2027-2028").
  if (cells[0].isEmpty && cells.length >= 2) {
    idx = 1;
  } else if (cells.length >= 3 &&
      _looksLikeOrderNumber(cells[0]) &&
      _looksLikeStudentId(cells[1])) {
    // order, id, name, ...
    studentId = _normalizeKhmerDigits(cells[1]);
    idx = 2;
  } else if (cells.length >= 2 && _looksLikeStudentId(cells[0])) {
    // id, name, ...
    studentId = _normalizeKhmerDigits(cells[0]);
    idx = 1;
  } else if (cells.length >= 2 &&
      _looksLikeOrderNumber(cells[0]) &&
      !_looksLikeClassName(cells[1]) &&
      !_isAnyGenderToken(cells[1])) {
    // order, name, ... (order is not a student ID)
    idx = 1;
  }

  if (idx >= cells.length) return null;
  name = _collapseSpaces(cells[idx]);
  if (name.isEmpty || _isBoilerplateOrMetadataLine(name)) return null;

  // Classify remaining trailing columns cleanly by content type.
  final trailing = cells.sublist(idx + 1);
  for (final rawCol in trailing) {
    final col = rawCol.trim();
    if (col.isEmpty) continue;

    if (gender.isEmpty && _isAnyGenderToken(col)) {
      gender = _normalizeGender(col);
    } else if (_looksLikeAcademicYear(col)) {
      academicYear = _normalizeYearText(col);
    } else if (_looksLikeSchool(col)) {
      // School metadata is recognized and intentionally not mapped to class/year.
      continue;
    } else if (_looksLikeClassName(col)) {
      className = _collapseSpaces(col);
    } else if (className == defaultClass &&
        ((cells.length == 2 && idx == 0) || trailing.length >= 2)) {
      // Plain 2-column "name,class" or trailing class column (including custom class labels).
      className = _collapseSpaces(col);
    }
  }

  return ParsedRosterStudent(
    studentId: studentId,
    name: name,
    gender: gender,
    className: className.isEmpty ? defaultClass : className,
    academicYear: academicYear.isEmpty ? defaultYear : academicYear,
  );
}

// ---------------------------------------------------------------------------
// Cambodian / Khmer school PDF row parsing (single & 2-column lines)
// ---------------------------------------------------------------------------

final RegExp _gluedOrderIdPattern = RegExp(
  r'([\u1780-\u17FFA-Za-z.])([0-9០-៩]{1,3}\s+[0-9០-៩]{4,12}(?!\s*[-–—]\s*[0-9០-៩]{4})(?=\s|$))',
);

final RegExp _pdfRecordAnchorPattern = RegExp(
  r'(?:^|\s)(?:([0-9០-៩]{1,3})[.)]?\s+([0-9០-៩]{4,12})(?!\s*[-–—]\s*[0-9០-៩]{4})|([0-9០-៩]{5,12}))(?=\s|$)',
);

final RegExp _numberedTwoColPattern = RegExp(
  r'(?:^|\s)([0-9០-៩]{1,3})[.)]\s+(?=[^\d\s])',
);

List<ParsedRosterStudent>? _tryParsePdfRowLine(
  String line, {
  required String defaultClass,
  required String defaultYear,
}) {
  // Don't intercept delimited CSV/pipe/semicolon rows here.
  if (line.contains(',') || line.contains('|') || line.contains(';')) {
    return null;
  }

  // Separate glued boundary like "វ.បាកាន36 112057" -> "វ.បាកាន 36 112057".
  final spacedLine = line
      .replaceAll('\t', ' ')
      .replaceAllMapped(_gluedOrderIdPattern, (m) => '${m[1]} ${m[2]}');

  final anchorMatches = _pdfRecordAnchorPattern.allMatches(spacedLine).toList();
  if (anchorMatches.isNotEmpty) {
    // If single anchor on a purely tab-delimited line without 2+ records,
    // let headerless TSV handle it unless it contains school/PDF tokens.
    if (anchorMatches.length == 1 && line.contains('\t')) {
      final hasPdfSchoolOrSpaceName = _looksLikeSchool(spacedLine) ||
          spacedLine.split('\t').length <= 2;
      if (!hasPdfSchoolOrSpaceName) return null;
    }

    final students = <ParsedRosterStudent>[];
    for (int i = 0; i < anchorMatches.length; i++) {
      final m = anchorMatches[i];
      final start = m.end;
      final end = (i + 1 < anchorMatches.length)
          ? anchorMatches[i + 1].start
          : spacedLine.length;
      if (start >= end) continue;

      final studentId = _normalizeKhmerDigits(m.group(2) ?? m.group(3) ?? '');
      final body = spacedLine.substring(start, end).trim();
      final parsed = _parsePdfSegmentBody(
        body,
        studentId: studentId,
        defaultClass: defaultClass,
        defaultYear: defaultYear,
      );
      if (parsed != null) students.add(parsed);
    }
    if (students.isNotEmpty) return students;
  }

  // Handle 2-column numbered rows without student IDs (e.g. "1. Dara 2. Sokha").
  final numberedMatches =
      _numberedTwoColPattern.allMatches(spacedLine).toList();
  if (numberedMatches.length >= 2) {
    final students = <ParsedRosterStudent>[];
    for (int i = 0; i < numberedMatches.length; i++) {
      final start = numberedMatches[i].end;
      final end = (i + 1 < numberedMatches.length)
          ? numberedMatches[i + 1].start
          : spacedLine.length;
      if (start >= end) continue;
      final body = spacedLine.substring(start, end).trim();
      final parsed = _parsePdfSegmentBody(
        body,
        studentId: '',
        defaultClass: defaultClass,
        defaultYear: defaultYear,
      );
      if (parsed != null) students.add(parsed);
    }
    if (students.isNotEmpty) return students;
  }

  // Single-column numbered PDF row with gender/school (e.g. "1 កាន សុវ៉ាន់រ៉ា ប វ.បាកាន").
  if (!line.contains('\t')) {
    final singleOrderMatch = RegExp(
      r'^([0-9០-៩]{1,3})[.)]?\s+(.+)$',
    ).firstMatch(spacedLine);
    if (singleOrderMatch != null) {
      final body = singleOrderMatch.group(2)!.trim();
      final tokens = body.split(RegExp(r'\s+'));
      final hasTrailingMarker =
          _findGenderTokenIndex(tokens) >= 1 || _looksLikeSchool(body);
      if (hasTrailingMarker) {
        final parsed = _parsePdfSegmentBody(
          body,
          studentId: '',
          defaultClass: defaultClass,
          defaultYear: defaultYear,
        );
        if (parsed != null) return [parsed];
      }
    }
  }

  return null;
}

ParsedRosterStudent? _parsePdfSegmentBody(
  String body, {
  required String studentId,
  required String defaultClass,
  required String defaultYear,
}) {
  if (body.isEmpty) return null;

  // Separate glued gender+school like "បវ.បាកាន" -> "ប វ.បាកាន".
  final normalizedBody = body.replaceAllMapped(
    RegExp(r'(^|\s)([បស])(?=(?:វ|វិ|អនុ|បឋម)\.)'),
    (m) => '${m[1]}${m[2]} ',
  );
  final tokens = normalizedBody
      .split(RegExp(r'\s+'))
      .where((t) => t.isNotEmpty)
      .toList();
  if (tokens.isEmpty) return null;

  final genderIdx = _findGenderTokenIndex(tokens);

  List<String> nameTokens;
  List<String> trailingTokens;
  String gender = '';

  if (genderIdx >= 1) {
    nameTokens = tokens.sublist(0, genderIdx);
    gender = _normalizeGender(tokens[genderIdx]);
    trailingTokens = tokens.sublist(genderIdx + 1);
  } else {
    // No explicit gender token: strip trailing school, class, or year tokens.
    int cut = tokens.length;
    while (cut > 1 &&
        (_looksLikeSchool(tokens[cut - 1]) ||
            _looksLikeClassName(tokens[cut - 1]) ||
            _looksLikeAcademicYear(tokens[cut - 1]))) {
      cut--;
    }
    nameTokens = tokens.sublist(0, cut);
    trailingTokens = tokens.sublist(cut);
  }

  final name = _collapseSpaces(nameTokens.join(' '));
  if (name.isEmpty || _isBoilerplateOrMetadataLine(name)) return null;

  String className = defaultClass;
  String academicYear = defaultYear;

  for (final tok in trailingTokens) {
    if (_looksLikeAcademicYear(tok)) {
      academicYear = _normalizeYearText(tok);
    } else if (_looksLikeClassName(tok)) {
      className = _collapseSpaces(_normalizeKhmerDigits(tok));
    }
  }

  return ParsedRosterStudent(
    studentId: studentId,
    name: name,
    gender: gender,
    className: className.isEmpty ? defaultClass : className,
    academicYear: academicYear.isEmpty ? defaultYear : academicYear,
  );
}

int _findGenderTokenIndex(List<String> tokens) {
  if (tokens.length < 2) return -1;

  // Find earliest trailing school/class/year boundary so we only inspect tokens
  // at or before trailing metadata.
  int searchEnd = tokens.length;
  for (int i = 1; i < tokens.length; i++) {
    if (_looksLikeSchool(tokens[i])) {
      searchEnd = i;
      break;
    }
  }

  // Pass 1: Prefer unambiguous single-letter / English gender markers ('ប','ស','M','F', etc.)
  // scanning from index 1..searchEnd so surnames like 'ប្រុស' are never mistaken for gender.
  for (int i = 1; i < searchEnd; i++) {
    if (_isStrictGenderToken(tokens[i])) {
      return i;
    }
  }

  // Pass 2: Full Khmer gender words ('ប្រុស','ស្រី'), scanning right-to-left
  // in case a surname is 'ប្រុស' or 'ស្រី'.
  for (int i = searchEnd - 1; i >= 1; i--) {
    if (_isAnyGenderToken(tokens[i])) {
      return i;
    }
  }

  return -1;
}

// ---------------------------------------------------------------------------
// Plain one-student-name-per-line parsing & deduplication
// ---------------------------------------------------------------------------

ParsedRosterStudent? _parsePlainNameLine(
  String rawLine, {
  required String defaultClass,
  required String defaultYear,
}) {
  var cleaned = _stripOuterQuotes(rawLine.trim());
  // Strip common bullet or numbered list prefixes: "- ", "* ", "• ", "1. ", "2) ".
  cleaned = cleaned
      .replaceFirst(RegExp(r'^[-*•·]+\s+'), '')
      .replaceFirst(RegExp(r'^[0-9០-៩]{1,3}[.)]\s+'), '')
      .replaceFirst(RegExp(r'^[0-9០-៩]{1,3}\s+(?=[^\d\s])'), '')
      .trim();
  cleaned = _collapseSpaces(cleaned);

  if (cleaned.isEmpty || _isBoilerplateOrMetadataLine(cleaned)) return null;

  return ParsedRosterStudent(
    studentId: '',
    name: cleaned,
    gender: '',
    className: defaultClass,
    academicYear: defaultYear,
  );
}

List<ParsedRosterStudent> _deduplicateStudents(
  List<ParsedRosterStudent> input,
) {
  final result = <ParsedRosterStudent>[];
  // Maps normalized name+class+year -> list of indices in `result`
  final nameBuckets = <String, List<int>>{};
  final seenById = <String, int>{};

  for (final s in input) {
    final normName = _collapseSpaces(s.name).toLowerCase();
    final normClass = s.className.trim().toLowerCase();
    final normYear = s.academicYear.trim().toLowerCase();
    final normId = s.studentId.trim().toLowerCase();

    if (normId.isNotEmpty) {
      final idKey = '$normId|$normClass|$normYear';
      if (seenById.containsKey(idKey)) continue;
    }

    final nameKey = '$normName|$normClass|$normYear';
    final existingIndices = nameBuckets[nameKey];
    bool isDuplicate = false;

    if (existingIndices != null) {
      for (final existingIdx in existingIndices) {
        final existing = result[existingIdx];
        final existingId = existing.studentId.trim().toLowerCase();
        // Treat as duplicate if IDs match or either side has no ID; keep separate
        // only when two distinct non-empty student IDs share the same name.
        if (existingId.isEmpty || normId.isEmpty || existingId == normId) {
          isDuplicate = true;
          // Enrich first entry if a duplicate carries missing ID/gender metadata.
          if ((existing.studentId.isEmpty && s.studentId.isNotEmpty) ||
              (existing.gender.isEmpty && s.gender.isNotEmpty)) {
            result[existingIdx] = existing.copyWith(
              studentId:
                  existing.studentId.isEmpty ? s.studentId : existing.studentId,
              gender: existing.gender.isEmpty ? s.gender : existing.gender,
            );
          }
          break;
        }
      }
    }

    if (isDuplicate) continue;

    final newIdx = result.length;
    result.add(s);
    nameBuckets.putIfAbsent(nameKey, () => <int>[]).add(newIdx);
    if (normId.isNotEmpty) {
      seenById['$normId|$normClass|$normYear'] = newIdx;
    }
  }

  return result;
}

// ---------------------------------------------------------------------------
// File decoding & Windows PowerShell command encoding
// ---------------------------------------------------------------------------

String _encodePowerShellCommand(String script) {
  // PowerShell -EncodedCommand expects UTF-16LE bytes encoded in Base64.
  final utf16Le = Uint8List(script.length * 2);
  for (int i = 0; i < script.length; i++) {
    final unit = script.codeUnitAt(i);
    utf16Le[i * 2] = unit & 0xFF;
    utf16Le[i * 2 + 1] = (unit >> 8) & 0xFF;
  }
  return base64Encode(utf16Le);
}

String _decodePlainTextBytes(Uint8List bytes) {
  // UTF-8 BOM
  if (bytes.length >= 3 &&
      bytes[0] == 0xEF &&
      bytes[1] == 0xBB &&
      bytes[2] == 0xBF) {
    return utf8.decode(bytes.sublist(3), allowMalformed: true);
  }
  // UTF-16LE BOM (common in Excel "Unicode Text" exports on Windows)
  if (bytes.length >= 2 && bytes[0] == 0xFF && bytes[1] == 0xFE) {
    return _decodeUtf16(bytes.sublist(2), littleEndian: true);
  }
  // UTF-16BE BOM
  if (bytes.length >= 2 && bytes[0] == 0xFE && bytes[1] == 0xFF) {
    return _decodeUtf16(bytes.sublist(2), littleEndian: false);
  }
  return utf8.decode(bytes, allowMalformed: true);
}

String _decodeUtf16(Uint8List bytes, {required bool littleEndian}) {
  final units = <int>[];
  for (int i = 0; i + 1 < bytes.length; i += 2) {
    final unit = littleEndian
        ? (bytes[i] | (bytes[i + 1] << 8))
        : ((bytes[i] << 8) | bytes[i + 1]);
    units.add(unit);
  }
  return String.fromCharCodes(units);
}

// ---------------------------------------------------------------------------
// PDF stream & literal text extraction
// ---------------------------------------------------------------------------

List<Uint8List> _extractPdfStreams(Uint8List pdfBytes, String latin1Text) {
  final streams = <Uint8List>[];
  final streamReg = RegExp(r'stream[ \t]*\r?\n');
  int searchPos = 0;

  while (searchPos < latin1Text.length) {
    final startMatch = streamReg.firstMatch(latin1Text.substring(searchPos));
    if (startMatch == null) break;

    final contentStart = searchPos + startMatch.end;
    final endIdx = latin1Text.indexOf('endstream', contentStart);
    if (endIdx < 0) break;

    int contentEnd = endIdx;
    if (contentEnd > contentStart && pdfBytes[contentEnd - 1] == 0x0A) {
      contentEnd--;
      if (contentEnd > contentStart && pdfBytes[contentEnd - 1] == 0x0D) {
        contentEnd--;
      }
    }

    final dictStart =
        (searchPos + startMatch.start - 512).clamp(0, latin1Text.length);
    final dictHeader =
        latin1Text.substring(dictStart, searchPos + startMatch.start);
    final isFlate = dictHeader.contains('/FlateDecode') ||
        dictHeader.contains('/Fl ');

    final rawSlice = pdfBytes.sublist(contentStart, contentEnd);
    if (isFlate) {
      final decoded = _tryZlibDecompress(rawSlice);
      if (decoded != null) streams.add(decoded);
    } else {
      // Some PDFs omit clear dict text nearby or compress without obvious marker.
      final maybeInflated = _looksLikeZlibHeader(rawSlice)
          ? _tryZlibDecompress(rawSlice)
          : null;
      streams.add(maybeInflated ?? rawSlice);
    }

    searchPos = endIdx + 'endstream'.length;
  }

  return streams;
}

bool _looksLikeZlibHeader(Uint8List bytes) {
  if (bytes.length < 2) return false;
  final cmf = bytes[0];
  final flg = bytes[1];
  if ((cmf & 0x0F) != 8) return false;
  return ((cmf << 8) | flg) % 31 == 0;
}

Uint8List? _tryZlibDecompress(Uint8List compressed) {
  if (compressed.isEmpty) return null;
  try {
    return Uint8List.fromList(zlib.decode(compressed));
  } catch (_) {
    try {
      return Uint8List.fromList(ZLibCodec(raw: true).decode(compressed));
    } catch (_) {
      return null;
    }
  }
}

String _extractTextOperatorsFromContentStream(Uint8List streamBytes) {
  final sb = StringBuffer();
  final currentLine = StringBuffer();

  void flushLine() {
    final text = currentLine.toString().trimRight();
    if (text.isNotEmpty) {
      sb.writeln(text);
    }
    currentLine.clear();
  }

  void appendInline(String text) {
    if (text.isEmpty) return;
    currentLine.write(text);
  }

  void ensureWordSpace() {
    if (currentLine.isEmpty) return;
    final current = currentLine.toString();
    if (!current.endsWith(' ') && !current.endsWith('\t')) {
      currentLine.write(' ');
    }
  }

  final numericStack = <double>[];
  double? lastTmX;
  double? lastTmY;
  String? pendingString;
  final pendingArrayParts = <String>[];
  bool inArray = false;

  int i = 0;
  final len = streamBytes.length;

  while (i < len) {
    final b = streamBytes[i];

    // Skip PDF whitespace.
    if (_isPdfWhitespace(b)) {
      i++;
      continue;
    }

    // Skip PDF comments (% ... newline).
    if (b == 0x25) {
      while (i < len && streamBytes[i] != 0x0A && streamBytes[i] != 0x0D) {
        i++;
      }
      continue;
    }

    // Literal string: (...)
    if (b == 0x28) {
      final res = _readPdfLiteralString(streamBytes, i);
      i = res.nextIndex;
      if (inArray) {
        pendingArrayParts.add(res.text);
      } else {
        pendingString = res.text;
      }
      continue;
    }

    // Hex string <...> (ignore dictionary markers << ... >>).
    if (b == 0x3C) {
      if (i + 1 < len && streamBytes[i + 1] == 0x3C) {
        i += 2;
        continue;
      }
      final res = _readPdfHexString(streamBytes, i);
      i = res.nextIndex;
      if (res.text.isNotEmpty) {
        if (inArray) {
          pendingArrayParts.add(res.text);
        } else {
          pendingString = res.text;
        }
      }
      continue;
    }

    if (b == 0x3E) {
      i += (i + 1 < len && streamBytes[i + 1] == 0x3E) ? 2 : 1;
      continue;
    }

    // Array start / end for TJ operator: [...]
    if (b == 0x5B) {
      inArray = true;
      pendingArrayParts.clear();
      i++;
      continue;
    }
    if (b == 0x5D) {
      inArray = false;
      i++;
      continue;
    }

    // PDF name (/FontName)
    if (b == 0x2F) {
      i++;
      while (i < len && !_isPdfDelimiterOrSpace(streamBytes[i])) {
        i++;
      }
      continue;
    }

    // Read token (number or operator).
    final start = i;
    while (i < len && !_isPdfDelimiterOrSpace(streamBytes[i])) {
      i++;
    }
    if (i == start) {
      i++;
      continue;
    }

    final token = latin1.decode(streamBytes.sublist(start, i), allowInvalid: true);
    final numVal = double.tryParse(token);
    if (numVal != null) {
      if (inArray) {
        // Large negative kerning inside [...] TJ represents a word/column space.
        if (numVal <= -120 && pendingArrayParts.isNotEmpty) {
          final last = pendingArrayParts.last;
          if (!last.endsWith(' ')) {
            pendingArrayParts.add(' ');
          }
        }
      } else {
        numericStack.add(numVal);
        if (numericStack.length > 12) {
          numericStack.removeAt(0);
        }
      }
      continue;
    }

    // Handle PDF text operators.
    switch (token) {
      case 'BT':
        lastTmX = null;
        lastTmY = null;
        numericStack.clear();
        break;
      case 'ET':
        flushLine();
        lastTmX = null;
        lastTmY = null;
        numericStack.clear();
        break;
      case 'Tj':
        if (pendingString != null) {
          appendInline(pendingString);
          pendingString = null;
        }
        numericStack.clear();
        break;
      case 'TJ':
        if (pendingArrayParts.isNotEmpty) {
          appendInline(pendingArrayParts.join());
          pendingArrayParts.clear();
        }
        numericStack.clear();
        break;
      case "'":
      case '"':
        flushLine();
        if (pendingString != null) {
          appendInline(pendingString);
          pendingString = null;
        }
        numericStack.clear();
        break;
      case 'T*':
        flushLine();
        numericStack.clear();
        break;
      case 'Td':
      case 'TD':
        if (numericStack.length >= 2) {
          final dy = numericStack.last;
          final dx = numericStack[numericStack.length - 2];
          if (dy.abs() > 1.0) {
            flushLine();
          } else if (dx.abs() > 1.0) {
            ensureWordSpace();
          }
        }
        numericStack.clear();
        break;
      case 'Tm':
        if (numericStack.length >= 6) {
          final x = numericStack[numericStack.length - 2];
          final y = numericStack.last;
          if (lastTmY != null && (y - lastTmY).abs() > 1.0) {
            flushLine();
          } else if (lastTmX != null && (x - lastTmX).abs() > 1.0) {
            ensureWordSpace();
          }
          lastTmX = x;
          lastTmY = y;
        }
        numericStack.clear();
        break;
      default:
        numericStack.clear();
        pendingString = null;
        break;
    }
  }

  flushLine();
  return sb.toString();
}

class _PdfStringResult {
  final String text;
  final int nextIndex;

  const _PdfStringResult(this.text, this.nextIndex);
}

_PdfStringResult _readPdfLiteralString(Uint8List bytes, int openParenIndex) {
  final rawOut = <int>[];
  int depth = 1;
  int i = openParenIndex + 1;
  final len = bytes.length;

  while (i < len && depth > 0) {
    final b = bytes[i];
    if (b == 0x5C) {
      // Backslash escape inside literal string.
      i++;
      if (i >= len) break;
      final esc = bytes[i];
      if (esc == 0x6E) {
        rawOut.add(0x0A); // \n
        i++;
      } else if (esc == 0x72) {
        rawOut.add(0x0D); // \r
        i++;
      } else if (esc == 0x74) {
        rawOut.add(0x09); // \t
        i++;
      } else if (esc == 0x62) {
        rawOut.add(0x08); // \b
        i++;
      } else if (esc == 0x66) {
        rawOut.add(0x0C); // \f
        i++;
      } else if (esc == 0x0D) {
        // Line continuation \<CR>[<LF>]
        i++;
        if (i < len && bytes[i] == 0x0A) i++;
      } else if (esc == 0x0A) {
        i++;
      } else if (esc >= 0x30 && esc <= 0x37) {
        // Octal escape \ddd (1 to 3 octal digits)
        int oct = esc - 0x30;
        i++;
        for (int k = 0; k < 2 && i < len; k++) {
          final next = bytes[i];
          if (next >= 0x30 && next <= 0x37) {
            oct = (oct << 3) | (next - 0x30);
            i++;
          } else {
            break;
          }
        }
        rawOut.add(oct & 0xFF);
      } else {
        rawOut.add(esc);
        i++;
      }
    } else if (b == 0x28) {
      depth++;
      rawOut.add(b);
      i++;
    } else if (b == 0x29) {
      depth--;
      if (depth > 0) rawOut.add(b);
      i++;
    } else {
      rawOut.add(b);
      i++;
    }
  }

  final rawBytes = Uint8List.fromList(rawOut);
  if (rawBytes.length >= 2 && rawBytes[0] == 0xFE && rawBytes[1] == 0xFF) {
    return _PdfStringResult(
      _decodeUtf16(rawBytes.sublist(2), littleEndian: false),
      i,
    );
  }

  String decoded;
  try {
    decoded = utf8.decode(rawBytes);
  } catch (_) {
    decoded = latin1.decode(rawBytes, allowInvalid: true);
  }
  return _PdfStringResult(decoded, i);
}

_PdfStringResult _readPdfHexString(Uint8List bytes, int openAngleIndex) {
  int i = openAngleIndex + 1;
  final hexChars = StringBuffer();
  while (i < bytes.length && bytes[i] != 0x3E) {
    final b = bytes[i];
    if (!_isPdfWhitespace(b)) {
      hexChars.writeCharCode(b);
    }
    i++;
  }
  if (i < bytes.length && bytes[i] == 0x3E) i++;

  var hex = hexChars.toString();
  if (hex.isEmpty) return _PdfStringResult('', i);
  if (hex.length.isOdd) hex = '${hex}0';

  final decodedBytes = <int>[];
  for (int j = 0; j + 1 < hex.length; j += 2) {
    final parsed = int.tryParse(hex.substring(j, j + 2), radix: 16);
    if (parsed == null) return _PdfStringResult('', i);
    decodedBytes.add(parsed);
  }

  // Decode UTF-16BE BOM hex strings cleanly (e.g. <FEFF...>).
  if (decodedBytes.length >= 2 &&
      decodedBytes[0] == 0xFE &&
      decodedBytes[1] == 0xFF) {
    return _PdfStringResult(
      _decodeUtf16(
        Uint8List.fromList(decodedBytes.sublist(2)),
        littleEndian: false,
      ),
      i,
    );
  }

  // Printable ASCII hex strings.
  final isPrintableAscii =
      decodedBytes.every((b) => b == 0x09 || (b >= 0x20 && b <= 0x7E));
  if (isPrintableAscii) {
    return _PdfStringResult(String.fromCharCodes(decodedBytes), i);
  }

  return _PdfStringResult('', i);
}

bool _isPdfWhitespace(int b) =>
    b == 0x00 ||
    b == 0x09 ||
    b == 0x0A ||
    b == 0x0C ||
    b == 0x0D ||
    b == 0x20;

bool _isPdfDelimiterOrSpace(int b) =>
    _isPdfWhitespace(b) ||
    b == 0x28 || // (
    b == 0x29 || // )
    b == 0x3C || // <
    b == 0x3E || // >
    b == 0x5B || // [
    b == 0x5D || // ]
    b == 0x7B || // {
    b == 0x7D || // }
    b == 0x2F || // /
    b == 0x25; // %
