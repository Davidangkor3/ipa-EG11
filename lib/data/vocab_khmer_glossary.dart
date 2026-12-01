/// Shared flashcard metadata (Khmer meaning + English definition + optional
/// grammar example) covering vocabulary across Units 1–35.
library vocab_khmer_glossary;

import 'vocab_khmer_part1.dart';
import 'vocab_khmer_part2.dart';
import 'vocab_khmer_part3.dart';
import 'vocab_khmer_part4.dart';

class VocabFlashcardEntry {
  final String khmer;
  final String definition;
  final String grammarTarget;
  final String grammarExample;
  final bool isGrammar;

  const VocabFlashcardEntry({
    required this.khmer,
    this.definition = '',
    this.grammarTarget = '',
    this.grammarExample = '',
    this.isGrammar = false,
  });
}

/// Combined lookup keyed by lowercase word (`word.trim().toLowerCase()`).
final Map<String, VocabFlashcardEntry> kAllVocabFlashcardGlossary =
    Map<String, VocabFlashcardEntry>.unmodifiable({
  ...kVocabKhmerPart1,
  ...kVocabKhmerPart2,
  ...kVocabKhmerPart3,
  ...kVocabKhmerPart4,
});
