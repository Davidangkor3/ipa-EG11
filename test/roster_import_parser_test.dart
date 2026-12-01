import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:vocab_teacher_app/utils/roster_import_parser.dart';

Uint8List _buildMinimalPdf(
  String contentStream, {
  bool compressFlate = false,
}) {
  final rawStreamBytes = utf8.encode(contentStream);
  final payload =
      compressFlate ? zlib.encode(rawStreamBytes) : rawStreamBytes;
  final filterClause = compressFlate ? ' /Filter /FlateDecode' : '';

  final builder = BytesBuilder();
  builder.add(ascii.encode('%PDF-1.4\n1 0 obj\n<< /Length ${payload.length}$filterClause >>\nstream\n'));
  builder.add(payload);
  builder.add(ascii.encode('\nendstream\nendobj\n%%EOF'));
  return builder.toBytes();
}

String _encodeUtf16BeHexWithBom(String text) {
  final sb = StringBuffer('FEFF');
  for (final unit in text.codeUnits) {
    sb.write(unit.toRadixString(16).padLeft(4, '0').toUpperCase());
  }
  return sb.toString();
}

void main() {
  group('ParsedRosterStudent model', () {
    test('supports defaults, gender helpers, copyWith, toJson, and equality', () {
      const a = ParsedRosterStudent(
        studentId: '112026',
        name: 'កាន សុវ៉ាន់រ៉ា',
        gender: 'ប',
        className: '11A',
        academicYear: '2026-2027',
      );
      const b = ParsedRosterStudent(
        studentId: '112026',
        name: 'កាន សុវ៉ាន់រ៉ា',
        gender: 'ប',
      );
      expect(a, equals(b));
      expect(a.hashCode, equals(b.hashCode));
      expect(a.isMale, isTrue);
      expect(a.isFemale, isFalse);

      final femaleCopy = a.copyWith(gender: 'ស', className: '11B');
      expect(femaleCopy.isFemale, isTrue);
      expect(femaleCopy.isMale, isFalse);
      expect(femaleCopy.className, '11B');
      expect(femaleCopy.toJson(), {
        'studentId': '112026',
        'name': 'កាន សុវ៉ាន់រ៉ា',
        'gender': 'ស',
        'className': '11B',
        'academicYear': '2026-2027',
      });
    });
  });

  group('parseBatchRosterText - CSV and TSV', () {
    test('parses headered CSV (id,name,gender,class,year) with quotes and BOM', () {
      const raw = '\uFEFF'
          'id,name,gender,class,year\n'
          '112026,"កាន សុវ៉ាន់រ៉ា",ប,11A,2026-2027\n'
          '112027,"Sok, Dara",M,11B,2027-2028\n'
          ',Sokha Chan,Female,,\n';

      final students = parseBatchRosterText(
        raw,
        defaultClass: '11C',
        defaultYear: '2028-2029',
      );

      expect(students, hasLength(3));
      expect(
        students[0],
        const ParsedRosterStudent(
          studentId: '112026',
          name: 'កាន សុវ៉ាន់រ៉ា',
          gender: 'ប',
          className: '11A',
          academicYear: '2026-2027',
        ),
      );
      expect(
        students[1],
        const ParsedRosterStudent(
          studentId: '112027',
          name: 'Sok, Dara',
          gender: 'ប',
          className: '11B',
          academicYear: '2027-2028',
        ),
      );
      expect(
        students[2],
        const ParsedRosterStudent(
          studentId: '',
          name: 'Sokha Chan',
          gender: 'ស',
          className: '11C',
          academicYear: '2028-2029',
        ),
      );
    });

    test('parses Khmer-headered CSV', () {
      const raw = 'ល.រ,អត្តលេខ,ឈ្មោះ,ភេទ,ថ្នាក់,ឆ្នាំសិក្សា\n'
          '1,112029,ខុម វ៉ាឌី,ស,11D,2027-2028\n';

      final students = parseBatchRosterText(raw);
      expect(students, [
        const ParsedRosterStudent(
          studentId: '112029',
          name: 'ខុម វ៉ាឌី',
          gender: 'ស',
          className: '11D',
          academicYear: '2027-2028',
        ),
      ]);
    });

    test('parses headerless CSV variants: name,class and id,name,gender,class,year', () {
      const raw = 'Sophea,11B\n'
          'Dara Sok,Morning-English\n'
          '112030,គា ឧស្សាហ៍,ប,11E,2027-2028\n'
          '112031,ឃាង គឹមលៀង,F,11F,2028-2029\n';

      final students = parseBatchRosterText(
        raw,
        defaultClass: '11A',
        defaultYear: '2026-2027',
      );

      expect(students, [
        const ParsedRosterStudent(
          studentId: '',
          name: 'Sophea',
          gender: '',
          className: '11B',
          academicYear: '2026-2027',
        ),
        const ParsedRosterStudent(
          studentId: '',
          name: 'Dara Sok',
          gender: '',
          className: 'Morning-English',
          academicYear: '2026-2027',
        ),
        const ParsedRosterStudent(
          studentId: '112030',
          name: 'គា ឧស្សាហ៍',
          gender: 'ប',
          className: '11E',
          academicYear: '2027-2028',
        ),
        const ParsedRosterStudent(
          studentId: '112031',
          name: 'ឃាង គឹមលៀង',
          gender: 'ស',
          className: '11F',
          academicYear: '2028-2029',
        ),
      ]);
    });

    test('parses order,id,name,gender,school CSV and TSV rows without leaking school into class/year', () {
      const raw = 'order,id,name,gender,school\n'
          '1,112026,កាន សុវ៉ាន់រ៉ា,ប,វ.បាកាន\n'
          '2,112027,ក្រេត រក្សា,ប,វិទ្យាល័យបាកាន\n';

      final fromCsv = parseBatchRosterText(
        raw,
        defaultClass: '11G',
        defaultYear: '2027-2028',
      );
      expect(fromCsv, [
        const ParsedRosterStudent(
          studentId: '112026',
          name: 'កាន សុវ៉ាន់រ៉ា',
          gender: 'ប',
          className: '11G',
          academicYear: '2027-2028',
        ),
        const ParsedRosterStudent(
          studentId: '112027',
          name: 'ក្រេត រក្សា',
          gender: 'ប',
          className: '11G',
          academicYear: '2027-2028',
        ),
      ]);

      // Headerless order,id,name,gender,school in TSV (single & 2-column)
      const tsv = '1\t112026\tកាន សុវ៉ាន់រ៉ា\tប\tវ.បាកាន\n'
          '2\t112027\tក្រេត រក្សា\tប\tវ.បាកាន\t36\t112057\tរិន បញ្ញា\tប\tវ.បាកាន\n';

      final fromTsv = parseBatchRosterText(
        tsv,
        defaultClass: '11B',
        defaultYear: '2027-2028',
      );
      expect(fromTsv, [
        const ParsedRosterStudent(
          studentId: '112026',
          name: 'កាន សុវ៉ាន់រ៉ា',
          gender: 'ប',
          className: '11B',
          academicYear: '2027-2028',
        ),
        const ParsedRosterStudent(
          studentId: '112027',
          name: 'ក្រេត រក្សា',
          gender: 'ប',
          className: '11B',
          academicYear: '2027-2028',
        ),
        const ParsedRosterStudent(
          studentId: '112057',
          name: 'រិន បញ្ញា',
          gender: 'ប',
          className: '11B',
          academicYear: '2027-2028',
        ),
      ]);
    });
  });

  group('parseBatchRosterText - Khmer / Cambodian school PDF rows', () {
    test('parses 2-column Khmer PDF rows and OCR school variants', () {
      const raw = '''
1 112026 កាន សុវ៉ាន់រ៉ា ប វ.បាកាន 36 112057 រិន បញ្ញា ប វ.បាកាន
1 112026 កាន សុវ៉ាន់រ៉ា ប វ.ិបាកាន
''';
      final students = parseBatchRosterText(raw);

      expect(students, [
        const ParsedRosterStudent(
          studentId: '112026',
          name: 'កាន សុវ៉ាន់រ៉ា',
          gender: 'ប',
          className: '11A',
          academicYear: '2026-2027',
        ),
        const ParsedRosterStudent(
          studentId: '112057',
          name: 'រិន បញ្ញា',
          gender: 'ប',
          className: '11A',
          academicYear: '2026-2027',
        ),
      ]);
    });

    test('parses full PDF paste with Khmer headers, surname ប្រុស, glued tokens, and Khmer digits', () {
      const raw = '''
ព្រះរាជាណាចក្រកម្ពុជា
ជាតិ សាសនា ព្រះមហាក្សត្រ
វិទ្យាល័យបាកាន
បញ្ជីឈ្មោះសិស្សថ្នាក់ទី 11A
ល.រ អត្តលេខ គោត្តនាម និងនាម ភេទ សាលារៀន ល.រ អត្តលេខ គោត្តនាម និងនាម ភេទ សាលារៀន
27 112050 ប្រុស ធីតា ស វ.បាកាន36 112057 រិន បញ្ញា ប វ.ិបាកាន
២៨ ១១២០៥១ ប្រុស ស្រីអូន ស វិទ្យាល័យបាកាន
សរុប ៣ នាក់
''';

      final students = parseBatchRosterText(
        raw,
        defaultClass: '11C',
        defaultYear: '២០២៧-២០២៨',
      );

      expect(students, [
        const ParsedRosterStudent(
          studentId: '112050',
          name: 'ប្រុស ធីតា',
          gender: 'ស',
          className: '11C',
          academicYear: '2027-2028',
        ),
        const ParsedRosterStudent(
          studentId: '112057',
          name: 'រិន បញ្ញា',
          gender: 'ប',
          className: '11C',
          academicYear: '2027-2028',
        ),
        const ParsedRosterStudent(
          studentId: '112051',
          name: 'ប្រុស ស្រីអូន',
          gender: 'ស',
          className: '11C',
          academicYear: '2027-2028',
        ),
      ]);
    });

    test('parses single-column PDF row with explicit class and year override', () {
      const raw = '4 112029 ខុម វ៉ាឌី ស 11E 2028-2029';
      final students = parseBatchRosterText(
        raw,
        defaultClass: '11A',
        defaultYear: '2026-2027',
      );

      expect(students, [
        const ParsedRosterStudent(
          studentId: '112029',
          name: 'ខុម វ៉ាឌី',
          gender: 'ស',
          className: '11E',
          academicYear: '2028-2029',
        ),
      ]);
    });
  });

  group('parseBatchRosterText - Plain name lists and deduplication', () {
    test('parses mixed Khmer & English lines, strips bullets, deduplicates preserving order', () {
      const raw = '''
  Sophea  
- កាន សុវ៉ាន់រ៉ា
* dara   sok
1. Channy
SOPHEA
កាន   សុវ៉ាន់រ៉ា
2) Dara Sok
Vanna Touch
''';

      final students = parseBatchRosterText(
        raw,
        defaultClass: '11B',
        defaultYear: '2027-2028',
      );

      expect(
        students.map((s) => s.name).toList(),
        ['Sophea', 'កាន សុវ៉ាន់រ៉ា', 'dara sok', 'Channy', 'Vanna Touch'],
      );
      for (final s in students) {
        expect(s.className, '11B');
        expect(s.academicYear, '2027-2028');
        expect(s.studentId, isEmpty);
        expect(s.gender, isEmpty);
      }
    });

    test('keeps same-name students when student IDs or cohorts differ', () {
      const raw = '''
id,name,gender,class,year
112001,Dara Sok,M,11A,2026-2027
112002,Dara Sok,M,11A,2026-2027
112001,Dara Sok,M,11B,2027-2028
''';
      final students = parseBatchRosterText(raw);
      expect(students, hasLength(3));
      expect(students[0].studentId, '112001');
      expect(students[1].studentId, '112002');
      expect(students[2].className, '11B');
    });

    test('returns empty list for blank or boilerplate-only input', () {
      expect(parseBatchRosterText('   \n\n  ---  \n'), isEmpty);
    });
  });

  group('File & PDF text extraction', () {
    test('extracts uncompressed PDF literal strings, TJ arrays, Tm rows, and escaped parens', () {
      const stream = '''
BT
/F1 11 Tf
72 720 Td
(1 112026 Kan Sovannra M \\(11A\\)) Tj
0 -14 Td
[(2) -300 (112027) -300 (Kret Raksa) -300 (M)] TJ
ET
BT
1 0 0 1 72 690 Tm
(3) Tj
1 0 0 1 110 690 Tm
(112028) Tj
1 0 0 1 170 690 Tm
(Khon Lyhour M) Tj
ET
''';
      final pdfBytes = _buildMinimalPdf(stream);
      final extracted = extractTextFromRosterFileBytes(
        pdfBytes,
        extension: '.pdf',
      );
      final parsed = parseBatchRosterText(
        extracted,
        defaultClass: '11D',
        defaultYear: '2027-2028',
      );

      expect(parsed, [
        const ParsedRosterStudent(
          studentId: '112026',
          name: 'Kan Sovannra',
          gender: 'ប',
          className: '11D',
          academicYear: '2027-2028',
        ),
        const ParsedRosterStudent(
          studentId: '112027',
          name: 'Kret Raksa',
          gender: 'ប',
          className: '11D',
          academicYear: '2027-2028',
        ),
        const ParsedRosterStudent(
          studentId: '112028',
          name: 'Khon Lyhour',
          gender: 'ប',
          className: '11D',
          academicYear: '2027-2028',
        ),
      ]);
    });

    test('extracts FlateDecode compressed PDF with UTF-16BE Khmer text', () {
      final hexLine1 = _encodeUtf16BeHexWithBom('1 112026 កាន សុវ៉ាន់រ៉ា ប វ.បាកាន');
      final hexLine2 = _encodeUtf16BeHexWithBom('36 112057 រិន បញ្ញា ប វ.បាកាន');
      final stream = 'BT <$hexLine1> Tj T* <$hexLine2> Tj ET';
      final pdfBytes = _buildMinimalPdf(stream, compressFlate: true);

      final extracted = extractPdfLiteralText(pdfBytes);
      final parsed = parseBatchRosterText(extracted);

      expect(parsed, [
        const ParsedRosterStudent(
          studentId: '112026',
          name: 'កាន សុវ៉ាន់រ៉ា',
          gender: 'ប',
          className: '11A',
          academicYear: '2026-2027',
        ),
        const ParsedRosterStudent(
          studentId: '112057',
          name: 'រិន បញ្ញា',
          gender: 'ប',
          className: '11A',
          academicYear: '2026-2027',
        ),
      ]);
    });

    test('decodes UTF-16LE BOM TSV file bytes (Excel Unicode Text format)', () {
      const tsv = 'id\tname\tgender\tclass\tyear\n112026\tកាន សុវ៉ាន់រ៉ា\tប\t11B\t2027-2028\n';
      final bytes = <int>[0xFF, 0xFE];
      for (final unit in tsv.codeUnits) {
        bytes.add(unit & 0xFF);
        bytes.add((unit >> 8) & 0xFF);
      }

      final text = extractTextFromRosterFileBytes(
        Uint8List.fromList(bytes),
        extension: '.tsv',
      );
      final parsed = parseBatchRosterText(text);

      expect(parsed, [
        const ParsedRosterStudent(
          studentId: '112026',
          name: 'កាន សុវ៉ាន់រ៉ា',
          gender: 'ប',
          className: '11B',
          academicYear: '2027-2028',
        ),
      ]);
    });

    test('parses pipe-delimited and 2-column numbered rows without student IDs', () {
      const raw = '''
1 | 112026 | កាន សុវ៉ាន់រ៉ា | ប | វ.បាកាន
1. Dara Sok 2. Sokha Chan
''';
      final students = parseBatchRosterText(
        raw,
        defaultClass: '11E',
        defaultYear: '2027-2028',
      );
      expect(students, [
        const ParsedRosterStudent(
          studentId: '112026',
          name: 'កាន សុវ៉ាន់រ៉ា',
          gender: 'ប',
          className: '11E',
          academicYear: '2027-2028',
        ),
        const ParsedRosterStudent(
          studentId: '',
          name: 'Dara Sok',
          gender: '',
          className: '11E',
          academicYear: '2027-2028',
        ),
        const ParsedRosterStudent(
          studentId: '',
          name: 'Sokha Chan',
          gender: '',
          className: '11E',
          academicYear: '2027-2028',
        ),
      ]);
    });

    test('handles empty or image-only PDF safely without crashing', () {
      final imageOnlyPdf = utf8.encode('%PDF-1.4\n1 0 obj << /Subtype /Image >> endobj\n%%EOF');
      expect(
        extractTextFromRosterFileBytes(
          Uint8List.fromList(imageOnlyPdf),
          extension: '.pdf',
        ),
        isEmpty,
      );
      expect(extractPdfLiteralText(Uint8List(0)), isEmpty);
    });

    test('exposes pickAndReadRosterFileTextOnWindows with expected signature', () {
      const Future<String?> Function() pickerFn =
          pickAndReadRosterFileTextOnWindows;
      expect(pickerFn, isNotNull);
    });
  });
}
