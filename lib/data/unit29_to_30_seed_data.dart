import 'package:flutter/material.dart';
import '../models/unit_seed_bundle.dart';
import '../models/vocab_models.dart';
import '../screens/unit_games_screens.dart';

/// Complete seed bundle for:
/// - Unit 29A (Book Pages 157–159): "INVENTIONS"
/// - Unit 29B (Book Pages 160–162): "INVENTIONS"
/// - Unit 30A (Book Pages 163–165): "DISCOVERIES"
/// - Unit 30B (Book Pages 166–168): "DISCOVERIES" (Famous Scientists / Ada Lovelace)
final UnitSeedBundle kUnit29To30SeedBundle = UnitSeedBundle(
  units: [
    BookUnitConfig(
      unitId: '29A',
      title: 'Unit 29A — Inventions',
      subtitle:
          'Lesson A (Book Pages 157–159): Famous inventions (car, mobile phone, glasses, camera, plane, vaccine, computer, light bulb), present & past simple passive, and word building with suffixes -er, -or, and -ion.',
      pdfPageRange: 'Book Pages 157–159',
      coverImagePath: 'assets/starter_images/unit29a_cover.jpg',
      aims: [
        'Describe how and when different inventions were made using present and past simple passive.',
        'Match famous inventions (car, mobile phone, glasses, camera, plane, vaccine, computer, light bulb) to their inventors and uses.',
        'Build new noun words (people and ideas) from verbs by adding the suffixes -er, -or, and -ion.',
      ],
    ),
    BookUnitConfig(
      unitId: '29B',
      title: 'Unit 29B — Inventions',
      subtitle:
          'Lesson B (Book Pages 160–162): Talking about the Internet (Tim\'s writing homework), identifying relative clauses (who, which, that, where, when), and defining words with relative clauses.',
      pdfPageRange: 'Book Pages 160–162',
      coverImagePath: 'assets/starter_images/unit29b_cover.jpg',
      aims: [
        'Talk about important inventions (such as the Internet) and give reasons why they are useful.',
        'Identify relative clauses starting with who, which, that, where, and when and the nouns they describe.',
        'Make complete sentences with relative clauses to define people, things, places, and times.',
      ],
    ),
    BookUnitConfig(
      unitId: '30A',
      title: 'Unit 30A — Discoveries',
      subtitle:
          'Lesson A (Book Pages 163–165): Discoveries made by chance (potato chips 1853, corn flakes 1894, play-doh 1955), past continuous for two simultaneous actions with "while", and interrupted actions.',
      pdfPageRange: 'Book Pages 163–165',
      coverImagePath: 'assets/starter_images/unit30a_cover.jpg',
      aims: [
        'Talk about everyday items that were invented by chance (potato chips, corn flakes, and play-doh).',
        'Use the past continuous with "while" to talk about two simultaneous actions happening at the same time in the past.',
        'Differentiate between past continuous for interrupted actions and for two simultaneous actions in the past.',
      ],
    ),
    BookUnitConfig(
      unitId: '30B',
      title: 'Unit 30B — Discoveries',
      subtitle:
          'Lesson B (Book Pages 166–168): Famous scientists, Ada Lovelace ("The First Computer Programmer"), Ada\'s February 1827 diary, past continuous at specific past times, wh-questions, and error correction.',
      pdfPageRange: 'Book Pages 166–168',
      coverImagePath: 'assets/starter_images/unit30b_cover.jpg',
      aims: [
        'Talk about famous scientists and their contributions, especially Ada Lovelace and Charles Babbage.',
        'Use the past continuous to talk or write about events happening at specific times in the past and form wh-questions.',
        'Spot and fix verb and tense agreement mistakes in past continuous sentences and questions.',
      ],
    ),
  ],
  categories: [
    // =========================================================================
    // UNIT 29A VOCABULARY CATEGORIES
    // =========================================================================
    VocabCategory(
      id: 'cat-29a-inventions',
      name: '29A: Everyday Inventions',
      bookName: 'Unit 29A',
      description:
          'Unit 29A (Pages 157–158): Inventions from Activities 1–3 and passive descriptions.',
      coverImagePath: 'assets/starter_images/u29a_1.jpg',
      accessCode: '2901',
      words: [
        VocabWord(
          id: 'w-29a-1',
          word: 'car',
          phoneticHint: 'First developed by Karl Benz in 1885; uses gasoline',
          imagePaths: ['assets/starter_images/u29a_1.jpg'],
        ),
        VocabWord(
          id: 'w-29a-2',
          word: 'mobile phone',
          phoneticHint: 'Picture 1: First call made by Martin Cooper in New York in 1973',
          imagePaths: ['assets/starter_images/u29a_1.jpg'],
        ),
        VocabWord(
          id: 'w-29a-3',
          word: 'glasses',
          phoneticHint: 'Made of glass or plastic; helps people see things clearly',
          imagePaths: ['assets/starter_images/u29a_1.jpg'],
        ),
        VocabWord(
          id: 'w-29a-4',
          word: 'camera',
          phoneticHint: 'Picture 4: Used by photographers like Joseph Nicéphore Niépce',
          imagePaths: ['assets/starter_images/u29a_1.jpg'],
        ),
        VocabWord(
          id: 'w-29a-5',
          word: 'plane',
          phoneticHint: 'Picture 3: English is used in all international flights',
          imagePaths: ['assets/starter_images/u29a_1.jpg'],
        ),
        VocabWord(
          id: 'w-29a-6',
          word: 'vaccine',
          phoneticHint: 'Picture 5: Saves millions of lives from illness',
          imagePaths: ['assets/starter_images/u29a_2.jpg'],
        ),
        VocabWord(
          id: 'w-29a-7',
          word: 'computer',
          phoneticHint: 'Picture 6: First invented by a German-American game developer in 1960s',
          imagePaths: ['assets/starter_images/u29a_2.jpg'],
        ),
        VocabWord(
          id: 'w-29a-8',
          word: 'light bulb',
          phoneticHint: 'Picture 2: Developed by Thomas Edison',
          imagePaths: ['assets/starter_images/u29a_2.jpg'],
        ),
      ],
    ),
    VocabCategory(
      id: 'cat-29a-word-building',
      name: '29A: Suffixes (-er, -or, -ion)',
      bookName: 'Unit 29A',
      description:
          'Unit 29A (Pages 158–159): Verbs and suffix nouns from Activities 4 & 5.',
      coverImagePath: 'assets/starter_images/u29a_2.jpg',
      accessCode: '2902',
      words: [
        VocabWord(
          id: 'w-29a-9',
          word: 'inventor',
          phoneticHint: 'invent + -or: person who creates a new thing',
          imagePaths: ['assets/starter_images/u29a_2.jpg'],
        ),
        VocabWord(
          id: 'w-29a-10',
          word: 'invention',
          phoneticHint: 'invent + -ion: a new thing or idea that is created',
          imagePaths: ['assets/starter_images/u29a_2.jpg'],
        ),
        VocabWord(
          id: 'w-29a-11',
          word: 'photographer',
          phoneticHint: 'photograph + -er: person who takes photos',
          imagePaths: ['assets/starter_images/u29a_1.jpg'],
        ),
        VocabWord(
          id: 'w-29a-12',
          word: 'developer',
          phoneticHint: 'develop + -er: person who designs or improves something',
          imagePaths: ['assets/starter_images/u29a_2.jpg'],
        ),
        VocabWord(
          id: 'w-29a-13',
          word: 'direction',
          phoneticHint: 'direct + -ion: information showing where to go',
          imagePaths: ['assets/starter_images/u29a_2.jpg'],
        ),
        VocabWord(
          id: 'w-29a-14',
          word: 'action',
          phoneticHint: 'act + -ion: acting or doing something',
          imagePaths: ['assets/starter_images/u29a_2.jpg'],
        ),
        VocabWord(
          id: 'w-29a-15',
          word: 'creator',
          phoneticHint: 'create + -or: person who makes or creates something',
          imagePaths: ['assets/starter_images/u29a_2.jpg'],
        ),
        VocabWord(
          id: 'w-29a-16',
          word: 'selection',
          phoneticHint: 'select + -ion: choosing from a group',
          imagePaths: ['assets/starter_images/u29a_2.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 29B VOCABULARY CATEGORIES
    // =========================================================================
    VocabCategory(
      id: 'cat-29b-internet-tech',
      name: '29B: The Internet & Communication',
      bookName: 'Unit 29B',
      description:
          'Unit 29B (Page 160): Key vocabulary from Tim\'s homework about the Internet.',
      coverImagePath: 'assets/starter_images/u29b_1.jpg',
      accessCode: '2903',
      words: [
        VocabWord(
          id: 'w-29b-1',
          word: 'internet',
          phoneticHint: 'Global network invented in the 1960s by scientists, engineers & programmers',
          imagePaths: ['assets/starter_images/u29b_1.jpg'],
        ),
        VocabWord(
          id: 'w-29b-2',
          word: 'scientist',
          phoneticHint: 'A person who studies science and makes discoveries',
          imagePaths: ['assets/starter_images/u29b_1.jpg'],
        ),
        VocabWord(
          id: 'w-29b-3',
          word: 'engineer',
          phoneticHint: 'A person who designs and builds machines or systems',
          imagePaths: ['assets/starter_images/u29b_1.jpg'],
        ),
        VocabWord(
          id: 'w-29b-4',
          word: 'programmer',
          phoneticHint: 'A person who writes computer code',
          imagePaths: ['assets/starter_images/u29b_1.jpg'],
        ),
        VocabWord(
          id: 'w-29b-5',
          word: 'communicate',
          phoneticHint: 'Share ideas or talk (chat or video call) with others',
          imagePaths: ['assets/starter_images/u29b_1.jpg'],
        ),
        VocabWord(
          id: 'w-29b-6',
          word: 'information',
          phoneticHint: 'Facts you search for online or in books',
          imagePaths: ['assets/starter_images/u29b_2.jpg'],
        ),
      ],
    ),
    VocabCategory(
      id: 'cat-29b-relative-clauses',
      name: '29B: Relative Clause Words',
      bookName: 'Unit 29B',
      description:
          'Unit 29B (Pages 160–162): Relative pronouns, adverbs, and nouns from Activities 1–5.',
      coverImagePath: 'assets/starter_images/u29b_2.jpg',
      accessCode: '2904',
      words: [
        VocabWord(
          id: 'w-29b-7',
          word: 'who',
          phoneticHint: 'Relative pronoun for people (e.g. grandparents who live in England)',
          imagePaths: ['assets/starter_images/u29b_2.jpg'],
        ),
        VocabWord(
          id: 'w-29b-8',
          word: 'which',
          phoneticHint: 'Relative pronoun for things (e.g. the homework which Tim\'s teacher gave)',
          imagePaths: ['assets/starter_images/u29b_2.jpg'],
        ),
        VocabWord(
          id: 'w-29b-9',
          word: 'that',
          phoneticHint: 'Relative pronoun for people + things (e.g. invention that I think is useful)',
          imagePaths: ['assets/starter_images/u29b_2.jpg'],
        ),
        VocabWord(
          id: 'w-29b-10',
          word: 'where',
          phoneticHint: 'Relative adverb for places (e.g. places where they go on holidays)',
          imagePaths: ['assets/starter_images/u29b_2.jpg'],
        ),
        VocabWord(
          id: 'w-29b-11',
          word: 'when',
          phoneticHint: 'Relative adverb for time (e.g. winter is a season when it is cold)',
          imagePaths: ['assets/starter_images/u29b_2.jpg'],
        ),
        VocabWord(
          id: 'w-29b-12',
          word: 'science contest',
          phoneticHint: 'School competition where students present projects and win medals',
          imagePaths: ['assets/starter_images/u29b_1.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 30A VOCABULARY CATEGORIES
    // =========================================================================
    VocabCategory(
      id: 'cat-30a-chance-discoveries',
      name: '30A: Chance Discoveries',
      bookName: 'Unit 30A',
      description:
          'Unit 30A (Page 163): Accidental inventions and key story words from Activities 1 & 2.',
      coverImagePath: 'assets/starter_images/u30a_1.jpg',
      accessCode: '3001',
      words: [
        VocabWord(
          id: 'w-30a-1',
          word: 'potato chips',
          phoneticHint: 'Invented in 1853 in New York by Chef George Crum after customer complaints',
          imagePaths: ['assets/starter_images/u30a_1.jpg'],
        ),
        VocabWord(
          id: 'w-30a-2',
          word: 'corn flakes',
          phoneticHint: 'Discovered in 1894 at a hospital by John Kellogg and his brother using wheat',
          imagePaths: ['assets/starter_images/u30a_1.jpg'],
        ),
        VocabWord(
          id: 'w-30a-3',
          word: 'play-doh',
          phoneticHint: 'Invented in 1955 as a wallpaper cleaner; named by teacher Kay Zufall',
          imagePaths: ['assets/starter_images/u30a_1.jpg'],
        ),
        VocabWord(
          id: 'w-30a-4',
          word: 'wheat',
          phoneticHint: 'Grain boiled too long by Kellogg\'s assistants that separated into flakes',
          imagePaths: ['assets/starter_images/u30a_1.jpg'],
        ),
        VocabWord(
          id: 'w-30a-5',
          word: 'wallpaper cleaner',
          phoneticHint: 'Product Noah McVicker made at a soap factory before removing detergent',
          imagePaths: ['assets/starter_images/u30a_2.jpg'],
        ),
        VocabWord(
          id: 'w-30a-6',
          word: 'crunchy',
          phoneticHint: 'Crisp and noisy when bitten — how the customer wanted his fried potatoes',
          imagePaths: ['assets/starter_images/u30a_1.jpg'],
        ),
      ],
    ),
    VocabCategory(
      id: 'cat-30a-science-actions',
      name: '30A: Science & Simultaneous Actions',
      bookName: 'Unit 30A',
      description:
          'Unit 30A (Pages 164–165): Science class vocabulary and "while" action verbs.',
      coverImagePath: 'assets/starter_images/u30a_2.jpg',
      accessCode: '3002',
      words: [
        VocabWord(
          id: 'w-30a-7',
          word: 'experiment',
          phoneticHint: 'Scientific test (e.g. Pich was designing an important science experiment)',
          imagePaths: ['assets/starter_images/u30a_2.jpg'],
        ),
        VocabWord(
          id: 'w-30a-8',
          word: 'chemistry',
          phoneticHint: 'Science of substances and reactions (e.g. mixing chemicals)',
          imagePaths: ['assets/starter_images/u30a_2.jpg'],
        ),
        VocabWord(
          id: 'w-30a-9',
          word: 'physics',
          phoneticHint: 'Science of matter, energy, and motion (Nobel Prize for Physics)',
          imagePaths: ['assets/starter_images/u30a_2.jpg'],
        ),
        VocabWord(
          id: 'w-30a-10',
          word: 'DNA',
          phoneticHint: 'Genetic material Rosalind Franklin helped discover',
          imagePaths: ['assets/starter_images/u30a_2.jpg'],
        ),
        VocabWord(
          id: 'w-30a-11',
          word: 'science museum',
          phoneticHint: 'Place with displays and films (Nary looked at displays about Albert Einstein)',
          imagePaths: ['assets/starter_images/u30a_2.jpg'],
        ),
        VocabWord(
          id: 'w-30a-12',
          word: 'by chance',
          phoneticHint: 'By accident, without planning beforehand',
          imagePaths: ['assets/starter_images/u30a_1.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 30B VOCABULARY CATEGORIES
    // =========================================================================
    VocabCategory(
      id: 'cat-30b-ada-lovelace',
      name: '30B: Ada Lovelace & Computing',
      bookName: 'Unit 30B',
      description:
          'Unit 30B (Page 166): Key words from "The First Computer Programmer".',
      coverImagePath: 'assets/starter_images/u30b_1.jpg',
      accessCode: '3003',
      words: [
        VocabWord(
          id: 'w-30b-1',
          word: 'computer programmer',
          phoneticHint: 'Ada Lovelace is called the world\'s first computer programmer',
          imagePaths: ['assets/starter_images/u30b_1.jpg'],
        ),
        VocabWord(
          id: 'w-30b-2',
          word: 'algorithm',
          phoneticHint: 'Step-by-step computer programme published by Ada Lovelace',
          imagePaths: ['assets/starter_images/u30b_1.jpg'],
        ),
        VocabWord(
          id: 'w-30b-3',
          word: 'equation',
          phoneticHint: 'Mathematical statement Ada added to Charles Babbage\'s paper',
          imagePaths: ['assets/starter_images/u30b_1.jpg'],
        ),
        VocabWord(
          id: 'w-30b-4',
          word: 'calculation',
          phoneticHint: 'Using numbers to find an answer; Ada performed calculations',
          imagePaths: ['assets/starter_images/u30b_1.jpg'],
        ),
        VocabWord(
          id: 'w-30b-5',
          word: 'translate',
          phoneticHint: 'Change writing from one language (French) into another',
          imagePaths: ['assets/starter_images/u30b_2.jpg'],
        ),
        VocabWord(
          id: 'w-30b-6',
          word: 'private tutor',
          phoneticHint: 'Teacher who teaches one student at home',
          imagePaths: ['assets/starter_images/u30b_1.jpg'],
        ),
      ],
    ),
    VocabCategory(
      id: 'cat-30b-scientists-diary',
      name: '30B: Scientists, Diary & Awards',
      bookName: 'Unit 30B',
      description:
          'Unit 30B (Pages 166–168): Famous figures, Ada\'s diary, and time phrases.',
      coverImagePath: 'assets/starter_images/u30b_2.jpg',
      accessCode: '3004',
      words: [
        VocabWord(
          id: 'w-30b-7',
          word: 'poet',
          phoneticHint: 'Writer of poems — Ada\'s father, Lord Byron, was a well-known poet',
          imagePaths: ['assets/starter_images/u30b_2.jpg'],
        ),
        VocabWord(
          id: 'w-30b-8',
          word: 'flying machine',
          phoneticHint: 'At age 12, Ada thought about a flying machine on Wednesday at noon',
          imagePaths: ['assets/starter_images/u30b_2.jpg'],
        ),
        VocabWord(
          id: 'w-30b-9',
          word: 'predict',
          phoneticHint: 'Say what will happen in the future (Ada predicted modern computers)',
          imagePaths: ['assets/starter_images/u30b_1.jpg'],
        ),
        VocabWord(
          id: 'w-30b-10',
          word: 'science award',
          phoneticHint: 'Prize for achievement in science (Activity 4 #4)',
          imagePaths: ['assets/starter_images/u30b_2.jpg'],
        ),
        VocabWord(
          id: 'w-30b-11',
          word: 'research',
          phoneticHint: 'Careful study to find new facts (research about electricity)',
          imagePaths: ['assets/starter_images/u30b_2.jpg'],
        ),
        VocabWord(
          id: 'w-30b-12',
          word: 'noon',
          phoneticHint: '12 o\'clock in the middle of the day (from Ada\'s February 1827 diary)',
          imagePaths: ['assets/starter_images/u30b_2.jpg'],
        ),
      ],
    ),
  ],
  games: [
    // =========================================================================
    // UNIT 29A GAMES
    // =========================================================================
    const UnitGameDefinition(
      id: 'game_29a_1',
      unitId: '29A',
      gameNumber: 1,
      title: 'Game 29A-1: Present vs Past Passive Sorter',
      pdfReference: 'Unit 29A • Book Pages 157–158, Activities 2A, 2B & 3',
      description:
          'Sort invention sentences into Present Simple Passive or Past Simple Passive!',
      icon: Icons.view_column_rounded,
      cardColor: Color(0xFFEFF6FF),
    ),
    const UnitGameDefinition(
      id: 'game_29a_2',
      unitId: '29A',
      gameNumber: 2,
      title: 'Game 29A-2: Amazing Inventions Detective',
      pdfReference: 'Unit 29A • Book Pages 157–158, Activities 1–4',
      description:
          'Guess the inventions from Karl Benz, Martin Cooper, Thomas Edison, and suffix Look Box clues!',
      icon: Icons.lightbulb_rounded,
      cardColor: Color(0xFFF0FDF4),
    ),
    const UnitGameDefinition(
      id: 'game_29a_3',
      unitId: '29A',
      gameNumber: 3,
      title: 'Game 29A-3: Passives & Suffixes Builder',
      pdfReference: 'Unit 29A • Grammar Extension',
      description:
          'Build brand-new passive sentences and choose -er, -or, and -ion suffix nouns!',
      icon: Icons.build_rounded,
      cardColor: Color(0xFFFEF3C7),
    ),
    const UnitGameDefinition(
      id: 'game_29a_4',
      unitId: '29A',
      gameNumber: 4,
      title: 'Game 29A-4: Inventions & Suffixes Scramble',
      pdfReference: 'Unit 29A • Vocabulary Extension',
      description:
          'Unscramble 10 fresh words about world inventions and -er/-or/-ion nouns!',
      icon: Icons.spellcheck_rounded,
      cardColor: Color(0xFFFAF5FF),
    ),
    const UnitGameDefinition(
      id: 'game_29a_5',
      unitId: '29A',
      gameNumber: 5,
      title: 'Game 29A-5: Read-Along Voice Accuracy (Inventions)',
      pdfReference: 'Unit 29A • Book Pages 157–158 (2 Passages • Accuracy % + pts)',
      description:
          'Read the three descriptions of amazing inventions (car, mobile phone, glasses) aloud!',
      icon: Icons.record_voice_over_rounded,
      cardColor: Color(0xFFFFF1F2),
    ),

    // =========================================================================
    // UNIT 29B GAMES
    // =========================================================================
    const UnitGameDefinition(
      id: 'game_29b_1',
      unitId: '29B',
      gameNumber: 1,
      title: 'Game 29B-1: Relative Pronoun & Adverb Sorter',
      pdfReference: 'Unit 29B • Book Pages 160–162, Activities 1A, 3 & 5',
      description:
          'Sort relative clauses and words by Who (people), Which (things), Where (places), or When (time)!',
      icon: Icons.view_column_rounded,
      cardColor: Color(0xFFEFF6FF),
    ),
    const UnitGameDefinition(
      id: 'game_29b_2',
      unitId: '29B',
      gameNumber: 2,
      title: 'Game 29B-2: Tim\'s Homework & Relative Clause Detective',
      pdfReference: 'Unit 29B • Book Pages 160–161, Activities 1–4',
      description:
          'Spot real relative clauses, find the nouns they describe, and check Tim\'s Internet homework!',
      icon: Icons.public_rounded,
      cardColor: Color(0xFFF0FDF4),
    ),
    const UnitGameDefinition(
      id: 'game_29b_3',
      unitId: '29B',
      gameNumber: 3,
      title: 'Game 29B-3: Relative Clause Builder',
      pdfReference: 'Unit 29B • Grammar Extension',
      description:
          'Build brand-new relative clause definitions using who, which, that, where, and when!',
      icon: Icons.build_rounded,
      cardColor: Color(0xFFFEF3C7),
    ),
    const UnitGameDefinition(
      id: 'game_29b_4',
      unitId: '29B',
      gameNumber: 4,
      title: 'Game 29B-4: Digital World Scramble',
      pdfReference: 'Unit 29B • Vocabulary Extension',
      description:
          'Unscramble 10 fresh technology and Internet vocabulary words!',
      icon: Icons.spellcheck_rounded,
      cardColor: Color(0xFFFAF5FF),
    ),
    const UnitGameDefinition(
      id: 'game_29b_5',
      unitId: '29B',
      gameNumber: 5,
      title: 'Game 29B-5: Read-Along Voice Accuracy (Tim\'s Homework)',
      pdfReference: 'Unit 29B • Book Pages 160 & 162 (2 Passages • Accuracy % + pts)',
      description:
          'Read Tim\'s Internet homework presentation and the Activity 5B definitions aloud!',
      icon: Icons.record_voice_over_rounded,
      cardColor: Color(0xFFFFF1F2),
    ),

    // =========================================================================
    // UNIT 30A GAMES
    // =========================================================================
    const UnitGameDefinition(
      id: 'game_30a_1',
      unitId: '30A',
      gameNumber: 1,
      title: 'Game 30A-1: Interrupted vs Simultaneous Actions Sorter',
      pdfReference: 'Unit 30A • Book Pages 163–165, Activities 3 & 4',
      description:
          'Sort past continuous sentences into Interrupted Actions or Two Simultaneous Actions!',
      icon: Icons.view_column_rounded,
      cardColor: Color(0xFFEFF6FF),
    ),
    const UnitGameDefinition(
      id: 'game_30a_2',
      unitId: '30A',
      gameNumber: 2,
      title: 'Game 30A-2: Accidental Discoveries Detective',
      pdfReference: 'Unit 30A • Book Page 163, Activities 1 & 2',
      description:
          'Match clues to Potato Chips (1853), Corn Flakes (1894), and Play-Doh (1955)!',
      icon: Icons.science_rounded,
      cardColor: Color(0xFFF0FDF4),
    ),
    const UnitGameDefinition(
      id: 'game_30a_3',
      unitId: '30A',
      gameNumber: 3,
      title: 'Game 30A-3: Past Continuous Builder',
      pdfReference: 'Unit 30A • Grammar Extension',
      description:
          'Build brand-new simultaneous ("while") and interrupted ("when") past continuous sentences!',
      icon: Icons.build_rounded,
      cardColor: Color(0xFFFEF3C7),
    ),
    const UnitGameDefinition(
      id: 'game_30a_4',
      unitId: '30A',
      gameNumber: 4,
      title: 'Game 30A-4: Science & Discovery Scramble',
      pdfReference: 'Unit 30A • Vocabulary Extension',
      description:
          'Unscramble 10 fresh science lab and discovery vocabulary words!',
      icon: Icons.spellcheck_rounded,
      cardColor: Color(0xFFFAF5FF),
    ),
    const UnitGameDefinition(
      id: 'game_30a_5',
      unitId: '30A',
      gameNumber: 5,
      title: 'Game 30A-5: Read-Along Voice Accuracy (By Chance)',
      pdfReference: 'Unit 30A • Book Pages 163–165 (2 Passages • Accuracy % + pts)',
      description:
          'Read the true stories of potato chips, corn flakes, play-doh, and Lynn\'s science class aloud!',
      icon: Icons.record_voice_over_rounded,
      cardColor: Color(0xFFFFF1F2),
    ),

    // =========================================================================
    // UNIT 30B GAMES
    // =========================================================================
    const UnitGameDefinition(
      id: 'game_30b_1',
      unitId: '30B',
      gameNumber: 1,
      title: 'Game 30B-1: Past Continuous Proofreader Sorter',
      pdfReference: 'Unit 30B • Book Pages 167–168, Activities 3, 4 & 5',
      description:
          'Sort sentences into Grammatically Correct ✓ or Needs Tense Fix ✗!',
      icon: Icons.view_column_rounded,
      cardColor: Color(0xFFEFF6FF),
    ),
    const UnitGameDefinition(
      id: 'game_30b_2',
      unitId: '30B',
      gameNumber: 2,
      title: 'Game 30B-2: Ada Lovelace & Diary Detective',
      pdfReference: 'Unit 30B • Book Pages 166–167, Activities 2 & 3A',
      description:
          'Answer reading comprehension questions about Ada Lovelace and her February 1827 diary!',
      icon: Icons.computer_rounded,
      cardColor: Color(0xFFF0FDF4),
    ),
    const UnitGameDefinition(
      id: 'game_30b_3',
      unitId: '30B',
      gameNumber: 3,
      title: 'Game 30B-3: Past Continuous Questions Builder',
      pdfReference: 'Unit 30B • Grammar Extension',
      description:
          'Build brand-new past continuous Wh-questions and fix verb/tense agreement mistakes!',
      icon: Icons.build_rounded,
      cardColor: Color(0xFFFEF3C7),
    ),
    const UnitGameDefinition(
      id: 'game_30b_4',
      unitId: '30B',
      gameNumber: 4,
      title: 'Game 30B-4: Scientists & Computing Scramble',
      pdfReference: 'Unit 30B • Vocabulary Extension',
      description:
          'Unscramble 10 fresh words about scientists, research, and early computing!',
      icon: Icons.spellcheck_rounded,
      cardColor: Color(0xFFFAF5FF),
    ),
    const UnitGameDefinition(
      id: 'game_30b_5',
      unitId: '30B',
      gameNumber: 5,
      title: 'Game 30B-5: Read-Along Voice Accuracy (Ada Lovelace)',
      pdfReference: 'Unit 30B • Book Page 166 (2 Passages • Accuracy % + pts)',
      description:
          'Read the biography "The First Computer Programmer" about Ada Lovelace aloud!',
      icon: Icons.record_voice_over_rounded,
      cardColor: Color(0xFFFFF1F2),
    ),
  ],
  gameSpecsById: {
    // =========================================================================
    // UNIT 29A GAME SPECS
    // =========================================================================
    'game_29a_1': const SorterGameSpec(
      title: 'Present vs Past Passive Sorter',
      subtitle: 'Unit 29A • Book Pages 157–158 (Activities 2A, 2B & 3)',
      instructions:
          'Sort each sentence into Present Simple Passive (am/is/are + V3) or Past Simple Passive (was/were + V3).',
      completionTitle: 'Passive Voice Mastered!',
      completionSubtitle:
          'You accurately distinguished present simple passive from past simple passive!',
      autoSpeakOnShow: true,
      categories: [
        SorterCategory(
          id: 'past_passive',
          label: 'Past Simple Passive (was/were + V3)',
          colorHex: '#6366F1',
          iconName: 'history',
        ),
        SorterCategory(
          id: 'present_passive',
          label: 'Present Simple Passive (is/are + V3)',
          colorHex: '#10B981',
          iconName: 'clock',
        ),
      ],
      items: [
        SorterItem(
          text: 'It was first developed by Karl Benz in 1885.',
          hint: 'Activity 2B Example: "was developed" = past simple passive.',
          correctCategoryId: 'past_passive',
        ),
        SorterItem(
          text: 'They are made out of luxurious materials.',
          hint: 'Reading 1 (TG Key): "are made" = present simple passive.',
          correctCategoryId: 'present_passive',
        ),
        SorterItem(
          text: 'At first, it was created so people could carry it around.',
          hint: 'Reading 2 (TG Key): "was created" = past simple passive.',
          correctCategoryId: 'past_passive',
        ),
        SorterItem(
          text: 'The first ever call using one was made in 1973 by Martin Cooper.',
          hint: 'Reading 2 (TG Key): "was made" = past simple passive.',
          correctCategoryId: 'past_passive',
        ),
        SorterItem(
          text: 'Now more options are added so people can email and take pictures.',
          hint: 'Reading 2 (TG Key): "are added" = present simple passive.',
          correctCategoryId: 'present_passive',
        ),
        SorterItem(
          text: 'Many people are amazed by modern technological gadgets.',
          hint: 'Reading 3 (TG Key): "are amazed" = present simple passive.',
          correctCategoryId: 'present_passive',
        ),
        SorterItem(
          text: 'Traditionally, they are made of glass and can be heavy.',
          hint: 'Reading 3 (TG Key): "are made" = present simple passive.',
          correctCategoryId: 'present_passive',
        ),
        SorterItem(
          text: 'English is used in all international flights.',
          hint: 'Activity 3 #2: "is used" = present simple passive.',
          correctCategoryId: 'present_passive',
        ),
        SorterItem(
          text: 'It was first invented by a German-American game developer in 1960s.',
          hint: 'Activity 3 #3: "was invented" = past simple passive.',
          correctCategoryId: 'past_passive',
        ),
        SorterItem(
          text: 'It was developed by Thomas Edison.',
          hint: 'Activity 3 #5: "was developed" = past simple passive.',
          correctCategoryId: 'past_passive',
        ),
      ],
    ),
    'game_29a_2': const QuizDetectiveGameSpec(
      title: 'Amazing Inventions Detective',
      subtitle: 'Unit 29A • Book Pages 157–158 (Activities 1–4)',
      instructions:
          'Read each clue from Unit 29A and choose the matching invention or word-building rule.',
      completionTitle: 'Unit 29A Detective Complete!',
      completionSubtitle:
          'You identified every invention, inventor, and suffix rule in Unit 29A!',
      referenceBannerText:
          'Activity 1A Pictures: 1 = mobile phone • 2 = light bulb • 3 = plane • 4 = camera • 5 = vaccine • 6 = computer',
      items: [
        QuizDetectiveItem(
          clueText: 'Activity 2A #1: First developed by German inventor Karl Benz in 1885; most of the time uses gasoline.',
          question: 'Which invention is Speaker 1 describing?',
          choices: ['A car', 'A bicycle', 'A mobile phone', 'A plane'],
          correctIndex: 0,
          explanation: 'TG Answer Key (p157): 1. a car (one favourite model is Mercedes Benz).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2A #2: First ever call was made in 1973 by Martin Cooper in New York; now used to call, email, and search online.',
          question: 'Which invention is Speaker 2 describing?',
          choices: ['A mobile phone', 'A camera', 'A light bulb', 'Glasses'],
          correctIndex: 0,
          explanation: 'TG Answer Key (p157): 2. a mobile phone.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2A #3: Traditionally made of glass; without it, many people would have difficulty reading, writing, and driving clearly.',
          question: 'Which simple invention is Speaker 3 describing?',
          choices: ['Glasses', 'A vaccine', 'A computer', 'A car'],
          correctIndex: 0,
          explanation: 'TG Answer Key (p157): 3. glasses.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3 #1: "A first known photographer in history is Joseph Nicéphore Niépce."',
          question: 'Which picture in Activity 1A matches sentence #1 about Joseph Nicéphore Niépce?',
          choices: [
            'Picture 4 (Camera)',
            'Picture 2 (Light bulb)',
            'Picture 5 (Vaccine)',
            'Picture 3 (Plane)',
          ],
          correctIndex: 0,
          explanation: 'TG Answer Key (p158): 1. Picture 4 (Camera).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3 #2: "English is used in all international flights."',
          question: 'Which picture in Activity 1A matches sentence #2 about international flights?',
          choices: [
            'Picture 3 (Plane)',
            'Picture 1 (Mobile phone)',
            'Picture 6 (Computer)',
            'Picture 4 (Camera)',
          ],
          correctIndex: 0,
          explanation: 'TG Answer Key (p158): 2. Picture 3 (Plane).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3 #3: "It was first invented by a German-American game developer in 1960s."',
          question: 'Which picture in Activity 1A matches sentence #3 about the 1960s game developer?',
          choices: [
            'Picture 6 (Computer)',
            'Picture 2 (Light bulb)',
            'Picture 4 (Camera)',
            'Picture 5 (Vaccine)',
          ],
          correctIndex: 0,
          explanation: 'TG Answer Key (p158): 3. Picture 6 (Computer).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3 #4: "It saves millions of lives from illness."',
          question: 'Which picture in Activity 1A matches sentence #4 about saving millions of lives?',
          choices: [
            'Picture 5 (Vaccine)',
            'Picture 3 (Plane)',
            'Picture 1 (Mobile phone)',
            'Picture 6 (Computer)',
          ],
          correctIndex: 0,
          explanation: 'TG Answer Key (p158): 4. Picture 5 (Vaccine).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3 #5: "It was developed by Thomas Edison."',
          question: 'Which picture in Activity 1A matches sentence #5 about Thomas Edison?',
          choices: [
            'Picture 2 (Light bulb)',
            'Picture 4 (Camera)',
            'Picture 5 (Vaccine)',
            'Picture 1 (Mobile phone)',
          ],
          correctIndex: 0,
          explanation: 'TG Answer Key (p158): 5. Picture 2 (Light bulb).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4 Look Box (Page 158): "invent -> inventor" and "develop -> developer".',
          question: 'What kind of nouns do suffixes -er and -or make from verbs?',
          choices: [
            'People who do the action',
            'Past tense verbs',
            'Names of countries',
            'Adjectives for colours',
          ],
          correctIndex: 0,
          explanation: 'Look Box (p158): We add -er or -or to some verbs to make nouns (people who do the action).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4 Look Box (Page 158): "invent -> invention" and "direct -> direction".',
          question: 'Which word in the word cloud is a VERB (not a noun)?',
          choices: ['develop', 'developer', 'invention', 'photographer'],
          correctIndex: 0,
          explanation: 'TG Answer Key (p158): Verbs: photograph, develop, act, direct.',
        ),
      ],
    ),
    'game_29a_3': const SentenceBuilderGameSpec(
      title: 'Grammar Extension: Passives & Suffixes',
      subtitle: 'Unit 29A • Extension Practice',
      instructions:
          'Choose the accurate -er / -or / -ion noun or arrange the tiles to build brand-new present and past passive sentences about inventions.',
      completionTitle: 'Unit 29A Builder Complete!',
      completionSubtitle:
          'You mastered passive sentences and -er / -or / -ion word building!',
      items: [
        SentenceBuilderItem(
          prompt: 'Suffixes (design): Choose the noun for a person who designs buildings or clothes.',
          choiceOptions: ['designer', 'designion', 'designor'],
          correctChoiceIndex: 0,
          answerSentence: 'A skilled designer drew the plans for this electric bicycle.',
          explanation: 'Add -er to "design" to form the person noun "designer".',
        ),
        SentenceBuilderItem(
          prompt: 'Suffixes (collect): Choose the idea/thing noun from "collect".',
          choiceOptions: ['collector', 'collection', 'collecter'],
          correctChoiceIndex: 1,
          answerSentence: 'The science museum displays a rare collection of early clocks.',
          explanation: 'Add -ion to "collect" to name the group of gathered items ("collection").',
        ),
        SentenceBuilderItem(
          prompt: 'Suffixes (educate): Choose the person noun from "educate".',
          choiceOptions: ['education', 'educater', 'educator'],
          correctChoiceIndex: 2,
          answerSentence: 'Every educator in the workshop praised the students\' solar lantern.',
          explanation: 'Add -or to "educate" (dropping final e) -> "educator".',
        ),
        SentenceBuilderItem(
          prompt: 'Suffixes (decorate): Choose the thing/idea noun from "decorate".',
          choiceOptions: ['decoration', 'decorator', 'decorater'],
          correctChoiceIndex: 0,
          answerSentence: 'Bright paper lanterns are used as decoration during the city festival.',
          explanation: 'Add -ion to "decorate" -> "decoration".',
        ),
        SentenceBuilderItem(
          prompt: 'Suffixes (sail): Choose the person noun from "sail".',
          choiceOptions: ['sailion', 'sailor', 'sailer'],
          correctChoiceIndex: 1,
          answerSentence: 'An experienced sailor used a magnetic compass to cross the bay.',
          explanation: 'A person who sails ships is a "sailor" (-or).',
        ),
        SentenceBuilderItem(
          prompt: 'Suffixes (protect): Choose the idea noun from "protect".',
          choiceOptions: ['protector', 'protecter', 'protection'],
          correctChoiceIndex: 2,
          answerSentence: 'Safety helmets offer strong protection for bicycle riders.',
          explanation: 'Add -ion to "protect" -> "protection".',
        ),
        SentenceBuilderItem(
          prompt: 'Past simple passive: Arrange the tiles about the printing press.',
          wordTiles: ['The', 'printing', 'press', 'was', 'built', 'in', 'Germany', 'around', '1440', '.'],
          answerSentence: 'The printing press was built in Germany around 1440.',
          explanation: 'Past simple passive: singular "The printing press" + "was built".',
        ),
        SentenceBuilderItem(
          prompt: 'Present simple passive: Arrange the tiles about solar panels.',
          wordTiles: ['Solar', 'panels', 'are', 'used', 'to', 'produce', 'clean', 'electricity', '.'],
          answerSentence: 'Solar panels are used to produce clean electricity.',
          explanation: 'Present simple passive for plural subject: "are used".',
        ),
        SentenceBuilderItem(
          prompt: 'Past simple passive: Arrange the tiles about early bicycles.',
          wordTiles: ['Wooden', 'bicycles', 'were', 'ridden', 'in', 'Europe', 'two', 'centuries', 'ago', '.'],
          answerSentence: 'Wooden bicycles were ridden in Europe two centuries ago.',
          explanation: 'Plural past passive: "were ridden" (V3 of ride).',
        ),
        SentenceBuilderItem(
          prompt: 'Present simple passive: Choose the accurate sentence about modern refrigerators.',
          choiceOptions: [
            'Fresh vegetables are kept cold inside electric refrigerators.',
            'Fresh vegetables is kept cold inside electric refrigerators.',
            'Fresh vegetables were kept cold inside electric refrigerators every day now.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'Fresh vegetables are kept cold inside electric refrigerators.',
          explanation: 'General present fact with plural "vegetables" -> "are kept".',
        ),
      ],
    ),
    'game_29a_4': const WordScrambleGameSpec(
      title: 'Vocabulary Extension: Inventions & Suffixes',
      subtitle: 'Unit 29A • Extension Practice',
      instructions:
          'Unscramble 10 fresh words about useful inventions and -er/-or/-ion nouns!',
      completionTitle: 'Unit 29A Spelling Master!',
      completionSubtitle:
          'You unscrambled all 10 invention and suffix words!',
      items: [
        WordScrambleItem(
          targetWord: 'telescope',
          clue: 'An optical tube with lenses used to view distant stars and planets.',
          meaning: 'Star-viewing instrument',
          imageAsset: 'assets/starter_images/u29a_1.jpg',
          hint: '9 letters: t e l _ s c _ p e',
        ),
        WordScrambleItem(
          targetWord: 'compass',
          clue: 'A navigation device with a magnetic needle pointing north.',
          meaning: 'Navigation pointer',
          imageAsset: 'assets/starter_images/u29a_1.jpg',
          hint: '7 letters: c o m _ _ s s',
        ),
        WordScrambleItem(
          targetWord: 'battery',
          clue: 'A small power cell that stores energy for torches and phones.',
          meaning: 'Stored power cell',
          imageAsset: 'assets/starter_images/u29a_1.jpg',
          hint: '7 letters: b a t _ _ r y',
        ),
        WordScrambleItem(
          targetWord: 'educator',
          clue: 'Suffix -or noun: a person whose job is teaching and guiding students.',
          meaning: 'Teacher or instructor',
          imageAsset: 'assets/starter_images/u29a_2.jpg',
          hint: '8 letters: e d u _ _ t o r',
        ),
        WordScrambleItem(
          targetWord: 'collection',
          clue: 'Suffix -ion noun: a group of interesting objects gathered together.',
          meaning: 'Gathered set of items',
          imageAsset: 'assets/starter_images/u29a_2.jpg',
          hint: '10 letters: c o l _ e c t _ o n',
        ),
        WordScrambleItem(
          targetWord: 'painter',
          clue: 'Suffix -er noun: an artist who creates pictures with brushes and colour.',
          meaning: 'Artist using paint',
          imageAsset: 'assets/starter_images/u29a_1.jpg',
          hint: '7 letters: p a i _ _ e r',
        ),
        WordScrambleItem(
          targetWord: 'director',
          clue: 'Suffix -or noun: the person who guides actors while filming a movie.',
          meaning: 'Film or team leader',
          imageAsset: 'assets/starter_images/u29a_2.jpg',
          hint: '8 letters: d i r _ _ t o r',
        ),
        WordScrambleItem(
          targetWord: 'generator',
          clue: 'Suffix -or noun: a machine that turns fuel or water flow into electricity.',
          meaning: 'Power-producing machine',
          imageAsset: 'assets/starter_images/u29a_2.jpg',
          hint: '9 letters: g e n _ r a t _ r',
        ),
        WordScrambleItem(
          targetWord: 'printing',
          clue: 'Process of putting ink text onto paper pages to make books.',
          meaning: 'Making books with ink',
          imageAsset: 'assets/starter_images/u29a_1.jpg',
          hint: '8 letters: p r i _ _ i n g',
        ),
        WordScrambleItem(
          targetWord: 'gadget',
          clue: 'A small, clever electronic or mechanical tool.',
          meaning: 'Clever small tool',
          imageAsset: 'assets/starter_images/u29a_2.jpg',
          hint: '6 letters: g a _ _ e t',
        ),
      ],
    ),

    // =========================================================================
    // UNIT 29B GAME SPECS
    // =========================================================================
    'game_29b_1': const SorterGameSpec(
      title: 'Relative Pronoun & Adverb Sorter',
      subtitle: 'Unit 29B • Book Pages 160–162 (Activities 1A, 3 & 5)',
      instructions:
          'Sort each noun or relative clause into Who (people), Which (things), Where (places), or When (time).',
      completionTitle: 'Relative Clauses Sorted!',
      completionSubtitle:
          'You mastered choosing who, which, where, and when for people, things, places, and times!',
      autoSpeakOnShow: true,
      categories: [
        SorterCategory(
          id: 'who',
          label: 'Who (People)',
          colorHex: '#6366F1',
          iconName: 'person',
        ),
        SorterCategory(
          id: 'which',
          label: 'Which (Things)',
          colorHex: '#10B981',
          iconName: 'star',
        ),
        SorterCategory(
          id: 'where',
          label: 'Where (Places)',
          colorHex: '#F59E0B',
          iconName: 'map',
        ),
        SorterCategory(
          id: 'when',
          label: 'When (Time)',
          colorHex: '#EC4899',
          iconName: 'clock',
        ),
      ],
      items: [
        SorterItem(
          text: 'my grandparents ___ live in England',
          hint: 'Activity 3a: Grandparents are people -> who.',
          correctCategoryId: 'who',
        ),
        SorterItem(
          text: 'the pilot ___ flew the first airplane',
          hint: 'Activity 4A #5: The pilot is a person -> who.',
          correctCategoryId: 'who',
        ),
        SorterItem(
          text: 'an inventor is a person ___ invents an object',
          hint: 'Activity 5B: A person -> who.',
          correctCategoryId: 'who',
        ),
        SorterItem(
          text: 'the homework ___ Tim\'s teacher gave',
          hint: 'Activity 3b: Homework is a thing -> which.',
          correctCategoryId: 'which',
        ),
        SorterItem(
          text: 'a plane is transportation ___ flies high in the sky',
          hint: 'Activity 5B: Transportation is a thing -> which.',
          correctCategoryId: 'which',
        ),
        SorterItem(
          text: 'information ___ we cannot easily find in books',
          hint: 'Activity 2B: Information is a thing -> which.',
          correctCategoryId: 'which',
        ),
        SorterItem(
          text: 'the shop ___ I bought my bike',
          hint: 'Look Box (p161): The shop is a place -> where.',
          correctCategoryId: 'where',
        ),
        SorterItem(
          text: 'the city ___ the first phone call was made',
          hint: 'Activity 3c: The city is a place -> where.',
          correctCategoryId: 'where',
        ),
        SorterItem(
          text: 'school is a place ___ students learn different subjects',
          hint: 'Activity 5B: A place -> where.',
          correctCategoryId: 'where',
        ),
        SorterItem(
          text: 'winter is a season ___ the weather is really cold',
          hint: 'Activity 5B: A season/time -> when.',
          correctCategoryId: 'when',
        ),
        SorterItem(
          text: 'the time ___ we won a gold medal at our science contest',
          hint: 'Activity 4A #4: The time -> when.',
          correctCategoryId: 'when',
        ),
      ],
    ),
    'game_29b_2': const QuizDetectiveGameSpec(
      title: 'Tim\'s Homework & Relative Clause Detective',
      subtitle: 'Unit 29B • Book Pages 160–161 (Activities 1–4)',
      instructions:
          'Check Tim\'s listening text and identify real relative clauses and the nouns they describe.',
      completionTitle: 'Relative Clause Detective Complete!',
      completionSubtitle:
          'You spotted every relative clause and what noun it describes!',
      referenceBannerText:
          'Look Box: A relative clause describes a noun or phrase in the sentence and starts with who, which, that, where, or when.',
      items: [
        QuizDetectiveItem(
          clueText: 'Activity 1A (Page 160): Matching relative words to categories.',
          question: 'What does the relative word "that" describe?',
          choices: ['people + things', 'places only', 'time only', 'weather only'],
          correctIndex: 0,
          explanation: 'TG Answer Key (p160): 1. Where – c (places); 2. Which – e (things); 3. That – d (people + things); 4. When – a (time).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2A (Page 160): Tim reads his writing homework to his classmates.',
          question: 'Which invention is Tim talking about in his homework?',
          choices: ['The Internet', 'The light bulb', 'The car', 'Glasses'],
          correctIndex: 0,
          explanation: 'TG Answer Key (p160): Tim is talking about the Internet.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2B Audioscript: "It was invented by a group of ___ who were scientists, engineers, and programmers in 1960s."',
          question: 'Who invented the Internet according to Tim\'s homework?',
          choices: [
            'A group of people (scientists, engineers, and programmers)',
            'One single inventor in 1973',
            'Tim\'s grandparents in England',
            'Karl Benz and Thomas Edison',
          ],
          correctIndex: 0,
          explanation: 'Audioscript: Not just one single person, but a group of people who were scientists, engineers, and programmers in the 1960s.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2B Audioscript: "I can chat or do video calls with my grandparents and uncle who live in England."',
          question: 'What does Tim\'s family in England send them on the Internet?',
          choices: [
            'Photos of beautiful places where they go on their holidays',
            'New bicycles from Modern Bikes',
            'Radio programmes about strange inventions',
            'Gold medals from science contests',
          ],
          correctIndex: 0,
          explanation: 'Audioscript: "They can also send us photos of beautiful places where they go on their holidays."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2C #1: "I\'m going to talk about the invention that I think is the most amazing and useful."',
          question: 'Which word does the relative clause "that I think is the most amazing and useful" describe?',
          choices: ['invention', 'morning', 'classmates', 'homework'],
          correctIndex: 0,
          explanation: 'TG Answer Key (p160): 1. The underlined words describe "invention".',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3b: "The homework which Tim\'s teacher gave was about inventions."',
          question: 'What is the relative clause, and what noun does it describe?',
          choices: [
            '"which Tim\'s teacher gave" — describes "homework"',
            '"about inventions" — describes "Tim"',
            '"The homework which" — describes "teacher"',
            '"was about inventions" — describes "gave"',
          ],
          correctIndex: 0,
          explanation: 'TG Answer Key (p161): b. "which Tim\'s teacher gave" describes "homework".',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3c: "The city where the first phone call was made was New York in America."',
          question: 'What noun does "where the first phone call was made" describe?',
          choices: ['city', 'phone call', 'America', 'first'],
          correctIndex: 0,
          explanation: 'TG Answer Key (p161): c. "where the first phone call was made" describes "city".',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4A (Page 161): Not all sentences with who/when/which have a relative clause!',
          question: 'Which three items in Activity 4A HAVE a relative clause?',
          choices: ['2, 4, and 5', '1, 3, and 6', '1, 2, and 3', '4, 5, and 6'],
          correctIndex: 0,
          explanation: 'TG Answer Key (p161): Sentences/questions that have a relative clause are 2, 4, and 5 (#1 is a wh-question, #3 is a "when" time clause, #6 is an indirect question).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4B #2: "This radio programme is about inventions that people think are strange."',
          question: 'Which noun does "that people think are strange" describe?',
          choices: ['inventions', 'radio programme', 'people', 'strange'],
          correctIndex: 0,
          explanation: 'TG Answer Key (p161): 2. word described: "inventions"; relative clause: "that people think are strange."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4B #4: "Do you remember the time when we won gold medal at our science contest?"',
          question: 'Which noun phrase does "when we won gold medal at our science contest" describe?',
          choices: ['the time', 'gold medal', 'science contest', 'remember'],
          correctIndex: 0,
          explanation: 'TG Answer Key (p161): 4. word/words described: "the time"; relative clause: "when we won gold medal at our science contest?"',
        ),
      ],
    ),
    'game_29b_3': const SentenceBuilderGameSpec(
      title: 'Grammar Extension: Relative Clause Builder',
      subtitle: 'Unit 29B • Extension Practice',
      instructions:
          'Build brand-new relative clause definitions using who, which, that, where, and when!',
      completionTitle: 'Relative Clauses Mastered!',
      completionSubtitle:
          'You built all 10 relative clause definitions!',
      items: [
        SentenceBuilderItem(
          prompt: 'Person (who): Define an astronaut.',
          wordTiles: ['An', 'astronaut', 'is', 'a', 'person', 'who', 'travels', 'into', 'space', '.'],
          answerSentence: 'An astronaut is a person who travels into space.',
          explanation: 'Use "who" to describe people ("a person").',
        ),
        SentenceBuilderItem(
          prompt: 'Thing (which): Define a dictionary.',
          wordTiles: ['A', 'dictionary', 'is', 'a', 'book', 'which', 'explains', 'word', 'meanings', '.'],
          answerSentence: 'A dictionary is a book which explains word meanings.',
          explanation: 'Use "which" to describe objects or things ("a book").',
        ),
        SentenceBuilderItem(
          prompt: 'Place (where): Choose the accurate relative clause for a laboratory.',
          choiceOptions: [
            'A laboratory is a room which scientists test ideas.',
            'A laboratory is a room where scientists test ideas.',
            'A laboratory is a room who scientists test ideas.',
          ],
          correctChoiceIndex: 1,
          answerSentence: 'A laboratory is a room where scientists test ideas.',
          explanation: 'Use "where" to describe a place ("a room").',
        ),
        SentenceBuilderItem(
          prompt: 'Time (when): Build a sentence about the harvest season.',
          wordTiles: ['Harvest', 'is', 'the', 'time', 'when', 'farmers', 'gather', 'ripe', 'rice', '.'],
          answerSentence: 'Harvest is the time when farmers gather ripe rice.',
          explanation: 'Use "when" to describe a time or season ("the time").',
        ),
        SentenceBuilderItem(
          prompt: 'Thing (that): Choose the accurate relative clause describing headphones.',
          choiceOptions: [
            'Headphones are devices where you wear over your ears.',
            'Headphones are devices who play quiet music.',
            'Headphones are devices that let you listen privately.',
          ],
          correctChoiceIndex: 2,
          answerSentence: 'Headphones are devices that let you listen privately.',
          explanation: '"that" can describe things ("devices") just like "which".',
        ),
        SentenceBuilderItem(
          prompt: 'Person (who): Arrange the tiles to define a librarian.',
          wordTiles: ['A', 'librarian', 'is', 'someone', 'who', 'helps', 'readers', 'find', 'books', '.'],
          answerSentence: 'A librarian is someone who helps readers find books.',
          explanation: '"someone" refers to a person, so use "who".',
        ),
        SentenceBuilderItem(
          prompt: 'Place (where): Arrange the tiles to describe a museum.',
          wordTiles: ['A', 'museum', 'is', 'a', 'place', 'where', 'visitors', 'admire', 'old', 'objects', '.'],
          answerSentence: 'A museum is a place where visitors admire old objects.',
          explanation: '"a place" takes relative adverb "where".',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the sentence that contains a real relative clause:',
          choiceOptions: [
            'The website that we visited yesterday had useful study videos.',
            'Where did you find that useful study website?',
            'When I finish my homework, I always close the laptop.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'The website that we visited yesterday had useful study videos.',
          explanation: '"that we visited yesterday" describes the noun "The website".',
        ),
        SentenceBuilderItem(
          prompt: 'Time (when): Arrange the tiles to describe childhood.',
          wordTiles: ['Childhood', 'is', 'a', 'period', 'when', 'we', 'learn', 'by', 'playing', '.'],
          answerSentence: 'Childhood is a period when we learn by playing.',
          explanation: '"a period" is a time noun, so use "when".',
        ),
        SentenceBuilderItem(
          prompt: 'Thing (which): Choose the accurate sentence about an electric kettle.',
          choiceOptions: [
            'A kettle is a machine who boils water quickly.',
            'A kettle is a machine which boils water quickly.',
            'A kettle is a machine where boils water quickly.',
          ],
          correctChoiceIndex: 1,
          answerSentence: 'A kettle is a machine which boils water quickly.',
          explanation: '"a machine" is a thing -> use "which" (or "that").',
        ),
      ],
    ),
    'game_29b_4': const WordScrambleGameSpec(
      title: 'Vocabulary Extension: Digital World',
      subtitle: 'Unit 29B • Extension Practice',
      instructions:
          'Unscramble 10 fresh words about computers, the Internet, and modern technology!',
      completionTitle: 'Digital Vocabulary Master!',
      completionSubtitle:
          'You unscrambled all 10 technology words!',
      items: [
        WordScrambleItem(
          targetWord: 'browser',
          clue: 'Software application used to open and read websites online.',
          meaning: 'Web-viewing app',
          imageAsset: 'assets/starter_images/u29b_1.jpg',
          hint: '7 letters: b r _ w _ e r',
        ),
        WordScrambleItem(
          targetWord: 'network',
          clue: 'A system of connected computers sharing data worldwide.',
          meaning: 'Connected system',
          imageAsset: 'assets/starter_images/u29b_1.jpg',
          hint: '7 letters: n e _ w _ r k',
        ),
        WordScrambleItem(
          targetWord: 'keyboard',
          clue: 'A board of letter and number keys used for typing.',
          meaning: 'Typing key panel',
          imageAsset: 'assets/starter_images/u29b_2.jpg',
          hint: '8 letters: k e _ b _ a r d',
        ),
        WordScrambleItem(
          targetWord: 'password',
          clue: 'A secret word or code that keeps your account safe.',
          meaning: 'Secret login code',
          imageAsset: 'assets/starter_images/u29b_2.jpg',
          hint: '8 letters: p a _ s _ o r d',
        ),
        WordScrambleItem(
          targetWord: 'software',
          clue: 'The programmes and apps that run inside a computer.',
          meaning: 'Computer programmes',
          imageAsset: 'assets/starter_images/u29b_1.jpg',
          hint: '8 letters: s o _ t _ a r e',
        ),
        WordScrambleItem(
          targetWord: 'satellite',
          clue: 'An object sent into space to carry weather and radio signals.',
          meaning: 'Orbiting signal station',
          imageAsset: 'assets/starter_images/u29b_2.jpg',
          hint: '9 letters: s a t _ l l _ t e',
        ),
        WordScrambleItem(
          targetWord: 'wireless',
          clue: 'Connecting to the Internet or speakers without any cables.',
          meaning: 'Without cables',
          imageAsset: 'assets/starter_images/u29b_1.jpg',
          hint: '8 letters: w i _ e _ e s s',
        ),
        WordScrambleItem(
          targetWord: 'download',
          clue: 'To copy a file or lesson from the Internet onto your device.',
          meaning: 'Save file from online',
          imageAsset: 'assets/starter_images/u29b_1.jpg',
          hint: '8 letters: d o _ n _ o a d',
        ),
        WordScrambleItem(
          targetWord: 'microphone',
          clue: 'A device that records your voice during a video call.',
          meaning: 'Voice input device',
          imageAsset: 'assets/starter_images/u29b_2.jpg',
          hint: '10 letters: m i c _ o p _ o n e',
        ),
        WordScrambleItem(
          targetWord: 'headphones',
          clue: 'Speakers worn over your ears so only you hear the sound.',
          meaning: 'Personal ear speakers',
          imageAsset: 'assets/starter_images/u29b_2.jpg',
          hint: '10 letters: h e a _ p h _ n e s',
        ),
      ],
    ),

    // =========================================================================
    // UNIT 30A GAME SPECS
    // =========================================================================
    'game_30a_1': const SorterGameSpec(
      title: 'Interrupted vs Simultaneous Actions Sorter',
      subtitle: 'Unit 30A • Book Pages 163–165 (Activities 3 & 4)',
      instructions:
          'Decide if each sentence shows an Interrupted Action (past continuous + past simple) or Two Simultaneous Actions (happening at the same time).',
      completionTitle: 'Past Continuous Uses Sorted!',
      completionSubtitle:
          'You accurately distinguished interrupted actions from two simultaneous actions!',
      autoSpeakOnShow: true,
      categories: [
        SorterCategory(
          id: 'interrupted',
          label: 'Interrupted Action',
          colorHex: '#F59E0B',
          iconName: 'alert',
        ),
        SorterCategory(
          id: 'simultaneous',
          label: 'Two Simultaneous Actions',
          colorHex: '#10B981',
          iconName: 'clock',
        ),
      ],
      items: [
        SorterItem(
          text: 'While Dara was doing his homework, his friend Pich was designing an important science experiment.',
          hint: 'Activity 4 Example: Both actions in past continuous -> simultaneous.',
          correctCategoryId: 'simultaneous',
        ),
        SorterItem(
          text: 'We were having our science lesson when my mum called.',
          hint: 'Activity 4 #1 (TG Key): "were having" interrupted by "called".',
          correctCategoryId: 'interrupted',
        ),
        SorterItem(
          text: 'While they were discussing about Rosalind Franklin, Moly and Bopha were taking photos.',
          hint: 'Activity 4 #2 (TG Key): Both "were discussing" & "were taking" happened at the same time.',
          correctCategoryId: 'simultaneous',
        ),
        SorterItem(
          text: 'We were sleeping when they announced the winner of the Nobel Prize for Physics.',
          hint: 'Activity 4 #3 (TG Key): "were sleeping" interrupted by "announced".',
          correctCategoryId: 'interrupted',
        ),
        SorterItem(
          text: 'While Nary was looking at the displays, her classmates were watching a short film about Albert Einstein.',
          hint: 'Activity 4 #4 (TG Key): Both actions in past continuous -> simultaneous.',
          correctCategoryId: 'simultaneous',
        ),
        SorterItem(
          text: 'I accidentally deleted all my computer files while I was studying for my chemistry exam.',
          hint: 'Activity 4 #5 (TG Key): "was studying" interrupted by "deleted".',
          correctCategoryId: 'interrupted',
        ),
        SorterItem(
          text: 'While his assistants were boiling wheat, he was chatting to his brother.',
          hint: 'Activity 3 #1: Two actions happening at the same time.',
          correctCategoryId: 'simultaneous',
        ),
        SorterItem(
          text: 'While McVicker was worrying about his business, Kay Zufall was making decorations with her students.',
          hint: 'Activity 3 #2: Two actions happening at the same time.',
          correctCategoryId: 'simultaneous',
        ),
        SorterItem(
          text: 'John Kellogg and his brother were working for a hospital when they discovered corn flakes.',
          hint: 'Audioscript: Ongoing work interrupted by accidental discovery.',
          correctCategoryId: 'interrupted',
        ),
        SorterItem(
          text: 'While her science teacher was teaching, Lynn was sleeping.',
          hint: 'Activity 5 Example: Two actions happening at the same time.',
          correctCategoryId: 'simultaneous',
        ),
      ],
    ),
    'game_30a_2': const QuizDetectiveGameSpec(
      title: 'Accidental Discoveries Detective',
      subtitle: 'Unit 30A • Book Page 163 (Activities 1 & 2)',
      instructions:
          'Read each clue from the Unit 30A listening and match it to Potato Chips (PC), Corn Flakes (CF), or Play-Doh (PD).',
      completionTitle: 'Discovery Detective Complete!',
      completionSubtitle:
          'You mastered all three accidental discoveries from Unit 30A!',
      referenceBannerText:
          'Timeline: 1st Potato Chips (1853, George Crum) • 2nd Corn Flakes (1894, John Kellogg) • 3rd Play-Doh (1955, Noah McVicker & Kay Zufall)',
      items: [
        QuizDetectiveItem(
          clueText: 'Activity 1A & 1B (Page 163): Matching the 3 pictures (A, B, C) to words.',
          question: 'Which picture-to-product matching is correct in Activity 1B?',
          choices: [
            '1. corn flakes — B; 2. potato chips — C; 3. play-doh — A',
            '1. corn flakes — A; 2. potato chips — B; 3. play-doh — C',
            '1. corn flakes — C; 2. potato chips — A; 3. play-doh — B',
            '1. corn flakes — B; 2. potato chips — A; 3. play-doh — C',
          ],
          correctIndex: 0,
          explanation: 'TG Answer Key (p163): 1. corn flakes — b; 2. potato chips — c; 3. play-doh — a.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2A (Page 163): Listen for the years (1853, 1894, 1955) and order the inventions.',
          question: 'What is the correct chronological order (1st, 2nd, 3rd)?',
          choices: [
            '1st: potato chips (1853), 2nd: corn flakes (1894), 3rd: play-doh (1955)',
            '1st: corn flakes (1853), 2nd: play-doh (1894), 3rd: potato chips (1955)',
            '1st: play-doh (1853), 2nd: potato chips (1894), 3rd: corn flakes (1955)',
            '1st: potato chips (1894), 2nd: corn flakes (1955), 3rd: play-doh (1853)',
          ],
          correctIndex: 0,
          explanation: 'TG Answer Key (p163): 1st — potato chips (1853); 2nd — corn flakes (1894); 3rd — play-doh (1955).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2B #1: "They first made this snack with wheat."',
          question: 'Which product does sentence #1 describe?',
          choices: ['CF (Corn Flakes)', 'PC (Potato Chips)', 'PD (Play-Doh)'],
          correctIndex: 0,
          explanation: 'TG Answer Key (p164): 1. CF (later they found they could use corn instead of wheat).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2B #2: "This product was supposed to be a wallpaper cleaner."',
          question: 'Which product does sentence #2 describe?',
          choices: ['PD (Play-Doh)', 'PC (Potato Chips)', 'CF (Corn Flakes)'],
          correctIndex: 0,
          explanation: 'TG Answer Key (p164): 2. PD (Noah McVicker invented it as a wallpaper cleaner in 1955).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2B #3: "The inventors of this product worked at a hospital."',
          question: 'Which product does sentence #3 describe?',
          choices: ['CF (Corn Flakes)', 'PD (Play-Doh)', 'PC (Potato Chips)'],
          correctIndex: 0,
          explanation: 'TG Answer Key (p164): 3. CF (John Kellogg and his brother were working for a hospital).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2B #4: "This product was first made in New York."',
          question: 'Which product does sentence #4 describe?',
          choices: ['PC (Potato Chips)', 'CF (Corn Flakes)', 'PD (Play-Doh)'],
          correctIndex: 0,
          explanation: 'TG Answer Key (p164): 4. PC (created in 1853 in New York at Moon Lake lodge and resort).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2B #5: "This product was made because of complaints from a customer."',
          question: 'Which product does sentence #5 describe?',
          choices: ['PC (Potato Chips)', 'PD (Play-Doh)', 'CF (Corn Flakes)'],
          correctIndex: 0,
          explanation: 'TG Answer Key (p164): 5. PC (a customer kept saying the fried potatoes were not crunchy).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2B Audioscript: How did Chef George Crum solve the customer\'s complaint?',
          question: 'What did George Crum do to the potatoes?',
          choices: [
            'Sliced them as thin as possible, fried them in hot oil, and added lots of salt',
            'Boiled them too long until they separated into flakes',
            'Removed the detergent and added food colouring',
            'Baked them with wheat and corn',
          ],
          correctIndex: 0,
          explanation: 'Audioscript: Tired of complaints, Crum sliced the potatoes as thin as possible, fried them in hot oil, and added lots of salt.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2B Example & Audioscript: Play-Doh started as a soap-factory wallpaper cleaner.',
          question: 'Who suggested the name "play-doh" after making decorations with her students?',
          choices: [
            'Kay Zufall, a nursery school teacher',
            'Noah McVicker\'s brother',
            'Rosalind Franklin',
            'John Kellogg',
          ],
          correctIndex: 0,
          explanation: 'Audioscript: Kay Zufall, a nursery school teacher, used it for decorations and suggested the name "play-doh".',
        ),
        QuizDetectiveItem(
          clueText: 'TG Focus Box (Page 164): Using "while" for two simultaneous actions.',
          question: 'When "while" is placed in the MIDDLE of a sentence between two simultaneous actions, what happens to the comma?',
          choices: [
            'The comma is no longer needed',
            'You must add two commas',
            'You change "while" to "when"',
            'You must use past simple for both verbs',
          ],
          correctIndex: 0,
          explanation: 'TG Focus Box (p164): "Note that when you use while in the middle of the sentence, the comma is no longer needed."',
        ),
      ],
    ),
    'game_30a_3': const SentenceBuilderGameSpec(
      title: 'Grammar Extension: Past Continuous Builder',
      subtitle: 'Unit 30A • Extension Practice',
      instructions:
          'Build brand-new sentences using past continuous for two simultaneous actions ("while") and interrupted actions ("when").',
      completionTitle: 'Unit 30A Builder Complete!',
      completionSubtitle:
          'You mastered simultaneous and interrupted past continuous sentences!',
      items: [
        SentenceBuilderItem(
          prompt: 'Two simultaneous actions: Build a sentence starting with "While".',
          wordTiles: ['While', 'Bopha', 'was', 'watering', 'the', 'plants,', 'her', 'brother', 'was', 'sweeping', '.'],
          answerSentence: 'While Bopha was watering the plants, her brother was sweeping.',
          explanation: 'Two ongoing actions at the same time both use past continuous.',
        ),
        SentenceBuilderItem(
          prompt: 'Two simultaneous actions: Choose the accurate verb pair.',
          choiceOptions: [
            'While the baker mixed dough, his assistant was heat the oven.',
            'While the baker was mixing dough, his assistant was heating the oven.',
            'While the baker was mix dough, his assistant heated the oven.',
          ],
          correctChoiceIndex: 1,
          answerSentence: 'While the baker was mixing dough, his assistant was heating the oven.',
          explanation: 'Both simultaneous background actions take "was + verb-ing".',
        ),
        SentenceBuilderItem(
          prompt: 'Interrupted action: Arrange the tiles about a science lab.',
          wordTiles: ['We', 'were', 'testing', 'the', 'water', 'when', 'the', 'school', 'bell', 'rang', '.'],
          answerSentence: 'We were testing the water when the school bell rang.',
          explanation: 'Ongoing action ("were testing") interrupted by past simple ("rang").',
        ),
        SentenceBuilderItem(
          prompt: 'Comma rule with "while" in the middle: Choose the correctly punctuated sentence.',
          choiceOptions: [
            'Sovann was sketching a map, while his teammates were checking the compass.',
            'Sovann was sketching a map while, his teammates were checking the compass.',
            'Sovann was sketching a map while his teammates were checking the compass.',
          ],
          correctChoiceIndex: 2,
          answerSentence: 'Sovann was sketching a map while his teammates were checking the compass.',
          explanation: 'No comma is needed when "while" sits in the middle of the sentence.',
        ),
        SentenceBuilderItem(
          prompt: 'Interrupted action: Arrange the tiles about a rainy bicycle ride.',
          wordTiles: ['I', 'was', 'cycling', 'home', 'when', 'heavy', 'rain', 'started', 'falling', '.'],
          answerSentence: 'I was cycling home when heavy rain started falling.',
          explanation: '"was cycling" (ongoing) interrupted by "started".',
        ),
        SentenceBuilderItem(
          prompt: 'Two simultaneous actions with plural subjects: Choose the right sentence.',
          choiceOptions: [
            'While the students were observing the crystals, the teachers were taking notes.',
            'While the students was observing the crystals, the teachers were taking notes.',
            'While the students were observe the crystals, the teachers were took notes.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'While the students were observing the crystals, the teachers were taking notes.',
          explanation: 'Plural subjects ("students", "teachers") take "were + verb-ing".',
        ),
        SentenceBuilderItem(
          prompt: 'Interrupted action: Arrange the tiles about an accidental discovery.',
          wordTiles: ['A', 'glass', 'jar', 'broke', 'while', 'he', 'was', 'cleaning', 'the', 'shelf', '.'],
          answerSentence: 'A glass jar broke while he was cleaning the shelf.',
          explanation: 'Short interrupting event ("broke") + ongoing action ("while he was cleaning").',
        ),
        SentenceBuilderItem(
          prompt: 'Simultaneous actions at the library: Order the tiles.',
          wordTiles: ['While', 'Rith', 'was', 'reading', 'quietly,', 'Moly', 'was', 'writing', 'her', 'report', '.'],
          answerSentence: 'While Rith was reading quietly, Moly was writing her report.',
          explanation: 'Use a comma after the opening "While..." clause.',
        ),
        SentenceBuilderItem(
          prompt: 'Interrupted action: Choose the accurate ending for "She was filming a bird when..."',
          choiceOptions: [
            'her camera battery suddenly died.',
            'her camera battery was suddenly dying.',
            'her camera battery suddenly dies.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'She was filming a bird when her camera battery suddenly died.',
          explanation: 'Use past simple ("died") for the sudden interrupting action.',
        ),
        SentenceBuilderItem(
          prompt: 'Simultaneous actions in the evening: Order the tiles.',
          wordTiles: ['Dad', 'was', 'cooking', 'soup', 'while', 'we', 'were', 'setting', 'the', 'table', '.'],
          answerSentence: 'Dad was cooking soup while we were setting the table.',
          explanation: 'Two ongoing actions happening together with "while" in the middle.',
        ),
      ],
    ),
    'game_30a_4': const WordScrambleGameSpec(
      title: 'Vocabulary Extension: Science & Discovery',
      subtitle: 'Unit 30A • Extension Practice',
      instructions:
          'Unscramble 10 fresh words about laboratory tools, discoveries, and scientific curiosity!',
      completionTitle: 'Discovery Spelling Master!',
      completionSubtitle:
          'You unscrambled all 10 science and discovery words!',
      items: [
        WordScrambleItem(
          targetWord: 'microscope',
          clue: 'A lab tool with strong lenses for seeing tiny cells or bacteria.',
          meaning: 'Magnifying lab instrument',
          imageAsset: 'assets/starter_images/u30a_2.jpg',
          hint: '10 letters: m i c _ o s c _ p e',
        ),
        WordScrambleItem(
          targetWord: 'medicine',
          clue: 'A substance used by doctors to treat illness and heal patients.',
          meaning: 'Healing treatment',
          imageAsset: 'assets/starter_images/u30a_1.jpg',
          hint: '8 letters: m e d _ c _ n e',
        ),
        WordScrambleItem(
          targetWord: 'curiosity',
          clue: 'A strong desire to ask questions and find out how things work.',
          meaning: 'Eagerness to learn',
          imageAsset: 'assets/starter_images/u30a_2.jpg',
          hint: '9 letters: c u r _ o s _ t y',
        ),
        WordScrambleItem(
          targetWord: 'notebook',
          clue: 'A paper pad where a scientist records test results and ideas.',
          meaning: 'Book for writing notes',
          imageAsset: 'assets/starter_images/u30a_2.jpg',
          hint: '8 letters: n o t _ b _ o k',
        ),
        WordScrambleItem(
          targetWord: 'substance',
          clue: 'A particular kind of solid, liquid, or gas material.',
          meaning: 'Physical material',
          imageAsset: 'assets/starter_images/u30a_2.jpg',
          hint: '9 letters: s u b _ t a _ c e',
        ),
        WordScrambleItem(
          targetWord: 'crystal',
          clue: 'A clear, solid mineral shape such as salt or sugar grain.',
          meaning: 'Clear geometric solid',
          imageAsset: 'assets/starter_images/u30a_1.jpg',
          hint: '7 letters: c r y _ _ a l',
        ),
        WordScrambleItem(
          targetWord: 'mixture',
          clue: 'Two or more different materials stirred or combined together.',
          meaning: 'Combined ingredients',
          imageAsset: 'assets/starter_images/u30a_1.jpg',
          hint: '7 letters: m i x _ _ r e',
        ),
        WordScrambleItem(
          targetWord: 'solution',
          clue: 'A liquid in which salt or another solid has completely dissolved.',
          meaning: 'Dissolved liquid mix',
          imageAsset: 'assets/starter_images/u30a_2.jpg',
          hint: '8 letters: s o l _ t _ o n',
        ),
        WordScrambleItem(
          targetWord: 'beaker',
          clue: 'A wide glass cup used for holding and heating liquids in a lab.',
          meaning: 'Glass lab container',
          imageAsset: 'assets/starter_images/u30a_2.jpg',
          hint: '6 letters: b e _ _ e r',
        ),
        WordScrambleItem(
          targetWord: 'reaction',
          clue: 'A change that happens when two chemicals meet and form something new.',
          meaning: 'Chemical change event',
          imageAsset: 'assets/starter_images/u30a_2.jpg',
          hint: '8 letters: r e a _ t _ o n',
        ),
      ],
    ),

    // =========================================================================
    // UNIT 30B GAME SPECS
    // =========================================================================
    'game_30b_1': const SorterGameSpec(
      title: 'Past Continuous Proofreader Sorter',
      subtitle: 'Unit 30B • Book Pages 167–168 (Activities 4 & 5)',
      instructions:
          'Sort each sentence into Grammatically Correct ✓ or Needs Tense Fix ✗!',
      completionTitle: 'Grammar Proofreader Complete!',
      completionSubtitle:
          'You spotted every past continuous and past simple error in Activity 4!',
      autoSpeakOnShow: true,
      categories: [
        SorterCategory(
          id: 'correct',
          label: 'Grammatically Correct ✓',
          colorHex: '#10B981',
          iconName: 'check',
        ),
        SorterCategory(
          id: 'mistake',
          label: 'Needs Tense Fix ✗',
          colorHex: '#EF4444',
          iconName: 'block',
        ),
      ],
      items: [
        SorterItem(
          text: 'When the storm came, Jona is reading about Charles Babbage.',
          hint: 'Activity 4 #1: "is" should be "was" (past event!).',
          correctCategoryId: 'mistake',
        ),
        SorterItem(
          text: 'When the storm came, Jona was reading about Charles Babbage.',
          hint: 'TG Key 4 #1: "was reading" matches "when the storm came".',
          correctCategoryId: 'correct',
        ),
        SorterItem(
          text: 'What was our chemistry teacher do last night at 7 o\'clock?',
          hint: 'Activity 4 #2: "do" should be "doing" (was + verb-ing).',
          correctCategoryId: 'mistake',
        ),
        SorterItem(
          text: 'What was our chemistry teacher doing last night at 7 o\'clock?',
          hint: 'TG Key 4 #2: "was ... doing" is correct past continuous.',
          correctCategoryId: 'correct',
        ),
        SorterItem(
          text: 'My friends and I was watching a film about Stephen Hawking when the lights went out.',
          hint: 'Activity 4 #3: "My friends and I" is plural -> "were", not "was".',
          correctCategoryId: 'mistake',
        ),
        SorterItem(
          text: 'My friends and I were watching a film about Stephen Hawking when the lights went out.',
          hint: 'TG Key 4 #3: "were watching" agrees with "My friends and I".',
          correctCategoryId: 'correct',
        ),
        SorterItem(
          text: 'We was having dinner when my friend won a science award.',
          hint: 'Activity 4 #4: "We" takes "were", not "was".',
          correctCategoryId: 'mistake',
        ),
        SorterItem(
          text: 'We were having dinner when my friend won a science award.',
          hint: 'TG Key 4 #4: "We were having" is correct!',
          correctCategoryId: 'correct',
        ),
        SorterItem(
          text: 'We were singing songs at the party when the guests arrive.',
          hint: 'Activity 4 #5: Interrupting past event needs "arrived", not "arrive".',
          correctCategoryId: 'mistake',
        ),
        SorterItem(
          text: 'Chenda was helping her mum do the dishes at 9 o\'clock this morning.',
          hint: 'Activity 5C Example: "was helping" at a specific past time.',
          correctCategoryId: 'correct',
        ),
      ],
    ),
    'game_30b_2': const QuizDetectiveGameSpec(
      title: 'Ada Lovelace & Diary Detective',
      subtitle: 'Unit 30B • Book Pages 166–167 (Activities 2 & 3A)',
      instructions:
          'Answer each question using facts from "The First Computer Programmer" and Ada\'s February 1827 diary.',
      completionTitle: 'Ada Lovelace Detective Complete!',
      completionSubtitle:
          'You mastered Ada Lovelace\'s biography and diary schedule!',
      referenceBannerText:
          'Ada Lovelace (born 1815, London) • Studied at home • Met Charles Babbage at 17 • Ada Lovelace Day: 2nd Tuesday of October',
      items: [
        QuizDetectiveItem(
          clueText: 'Activity 2 Example (Page 166–167): Paragraph 1.',
          question: 'When and where was Ada Lovelace born?',
          choices: [
            'In 1815 in London, England',
            'In 1827 in New York, USA',
            'In 1853 in Paris, France',
            'In 1894 in Cambridge, England',
          ],
          correctIndex: 0,
          explanation: 'Paragraph 1: "Ada Lovelace was born in 1815 in London, England."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2A (Page 166): "Which famous people did Ada meet or work with?"',
          question: 'Which two famous people did Ada meet or become friends with?',
          choices: [
            'Charles Babbage and Charles Dickens',
            'Karl Benz and Thomas Edison',
            'Martin Cooper and George Crum',
            'Albert Einstein and John Kellogg',
          ],
          correctIndex: 0,
          explanation: 'TG Answer Key (p166): Ada worked with Charles Babbage and became friends with writer Charles Dickens.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2B #1 (Page 167): Her father was Lord Byron.',
          question: 'What did Ada\'s father do?',
          choices: [
            'He was a well-known poet.',
            'He was a computer programmer.',
            'He was a chemistry teacher.',
            'He was a private tutor.',
          ],
          correctIndex: 0,
          explanation: 'TG Answer Key (p166): 1. Her father was a poet.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2B #2 (Page 167): Girls did not normally go to school or university at the time.',
          question: 'Where did Ada Lovelace study?',
          choices: [
            'At home (with private tutors)',
            'At a London university',
            'At a nursery school',
            'In France',
          ],
          correctIndex: 0,
          explanation: 'TG Answer Key (p166): 2. at home (with private tutors).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2B #3 (Page 167): Her mother left when Ada was 1 month old? No, her father left; her mother insisted she study hard.',
          question: 'Which two favourite subjects did Ada\'s mother want her to focus on?',
          choices: [
            'Science and maths',
            'French and music',
            'History and art',
            'Cooking and sports',
          ],
          correctIndex: 0,
          explanation: 'TG Answer Key (p166): 3. science and maths.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2B #4 (Page 167): She translated a French paper about Charles Babbage\'s work.',
          question: 'What did Ada add to the paper she was asked to translate?',
          choices: [
            'Detailed notes, equations, calculations, and the world\'s first published computer algorithm',
            'Photographs of a flying machine',
            'A dictionary of French and English poems',
            'Letters from Charles Dickens',
          ],
          correctIndex: 0,
          explanation: 'TG Answer Key (p166): 4. her equations / calculations / her own algorithm (plus notes 3x more detailed).',
        ),
        QuizDetectiveItem(
          clueText: 'Paragraph 4 (Page 166): Ada predicted modern computers could go beyond numbers.',
          question: 'What did Ada understand could be converted into numbers?',
          choices: [
            'Anything, such as images, music, or alphabet',
            'Only big numbers and dates',
            'Only French words',
            'Only weather reports',
          ],
          correctIndex: 0,
          explanation: 'Paragraph 4: "She understood that anything could be converted to numbers, such as images, music or alphabet."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2B #5 (Page 167): Celebrating women in STEM.',
          question: 'When is Ada Lovelace Day celebrated?',
          choices: [
            'Every second Tuesday of October',
            'Every first Monday of February',
            'On December 10th each year',
            'Every Sunday in July',
          ],
          correctIndex: 0,
          explanation: 'TG Answer Key (p166): 5. second Tuesday of October.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3A Diary (Page 167): February 1827 – Week 1.',
          question: 'What was Ada doing on Wednesday at noon?',
          choices: [
            'Thinking about a flying machine',
            'Walking in the park',
            'Studying French',
            'Practising music',
          ],
          correctIndex: 0,
          explanation: 'Activity 3A #1: "On Wednesday at noon, she was thinking about a flying machine."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3A Diary (Page 167): February 1827 – Week 1.',
          question: 'What was Ada doing on Friday morning?',
          choices: [
            'Doing a science experiment',
            'Studying maths',
            'Reading her favourite book',
            'Walking in the park',
          ],
          correctIndex: 0,
          explanation: 'Activity 3A #5: "On Friday morning, she was doing a science experiment."',
        ),
      ],
    ),
    'game_30b_3': const SentenceBuilderGameSpec(
      title: 'Grammar Extension: Past Continuous Questions',
      subtitle: 'Unit 30B • Extension Practice',
      instructions:
          'Build brand-new past continuous Wh-questions and fix tense or subject-verb agreement errors!',
      completionTitle: 'Unit 30B Builder Complete!',
      completionSubtitle:
          'You mastered past continuous questions and error correction!',
      items: [
        SentenceBuilderItem(
          prompt: 'Wh-question: Ask about a friend\'s activity at 8 pm last night.',
          wordTiles: ['What', 'were', 'you', 'watching', 'at', '8', 'pm', 'last', 'night', '?'],
          answerSentence: 'What were you watching at 8 pm last night?',
          explanation: 'Wh-word + were + subject ("you") + verb-ing ("watching")?',
        ),
        SentenceBuilderItem(
          prompt: 'Wh-question: Ask where a classmate was walking this morning.',
          wordTiles: ['Where', 'was', 'Sophea', 'walking', 'at', 'seven', 'this', 'morning', '?'],
          answerSentence: 'Where was Sophea walking at seven this morning?',
          explanation: 'Singular "Sophea" takes "was" + "walking".',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the grammatically accurate past continuous Wh-question:',
          choiceOptions: [
            'Why the students were laughing during break?',
            'Why were the students laughing during break?',
            'Why did the students laughing during break?',
          ],
          correctChoiceIndex: 1,
          answerSentence: 'Why were the students laughing during break?',
          explanation: 'Question word order puts "were" before the plural subject "the students".',
        ),
        SentenceBuilderItem(
          prompt: 'Fix the verb error: "Our neighbours was planting trees at 9 am yesterday."',
          choiceOptions: [
            'Our neighbours is planting trees at 9 am yesterday.',
            'Our neighbours were plant trees at 9 am yesterday.',
            'Our neighbours were planting trees at 9 am yesterday.',
          ],
          correctChoiceIndex: 2,
          answerSentence: 'Our neighbours were planting trees at 9 am yesterday.',
          explanation: 'Plural "Our neighbours" requires "were planting".',
        ),
        SentenceBuilderItem(
          prompt: 'Fix the tense error: "When the rain began, Panha is repairing his bicycle."',
          choiceOptions: [
            'When the rain began, Panha was repairing his bicycle.',
            'When the rain began, Panha were repairing his bicycle.',
            'When the rain began, Panha was repair his bicycle.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'When the rain began, Panha was repairing his bicycle.',
          explanation: 'Past event ("When the rain began") needs past continuous "was repairing" (not "is").',
        ),
        SentenceBuilderItem(
          prompt: 'Wh-question: Order the tiles to ask who was speaking.',
          wordTiles: ['Who', 'was', 'explaining', 'the', 'planet', 'chart', 'at', 'noon', '?'],
          answerSentence: 'Who was explaining the planet chart at noon?',
          explanation: 'Subject question with "Who" uses singular "was explaining".',
        ),
        SentenceBuilderItem(
          prompt: 'Fix the verb-ing error: "What was the mechanic fix at four o\'clock?"',
          choiceOptions: [
            'What were the mechanic fixing at four o\'clock?',
            'What was the mechanic fixing at four o\'clock?',
            'What was the mechanic fixed at four o\'clock?',
          ],
          correctChoiceIndex: 1,
          answerSentence: 'What was the mechanic fixing at four o\'clock?',
          explanation: 'Past continuous uses "was/were + verb-ing" ("fixing").',
        ),
        SentenceBuilderItem(
          prompt: 'Specific past time: Order the tiles for yesterday afternoon.',
          wordTiles: ['At', 'three', 'o\'clock,', 'we', 'were', 'measuring', 'wind', 'speed', '.'],
          answerSentence: 'At three o\'clock, we were measuring wind speed.',
          explanation: 'Plural "we" takes "were measuring".',
        ),
        SentenceBuilderItem(
          prompt: 'Fix the interrupting verb: "They were painting the banner when the wind blow it down."',
          choiceOptions: [
            'They were painting the banner when the wind blowing it down.',
            'They was painting the banner when the wind blew it down.',
            'They were painting the banner when the wind blew it down.',
          ],
          correctChoiceIndex: 2,
          answerSentence: 'They were painting the banner when the wind blew it down.',
          explanation: 'Interrupting past action uses past simple "blew" (V2 of blow).',
        ),
        SentenceBuilderItem(
          prompt: 'Wh-question: Ask what your parents were doing two hours ago.',
          wordTiles: ['What', 'were', 'your', 'parents', 'cooking', 'two', 'hours', 'ago', '?'],
          answerSentence: 'What were your parents cooking two hours ago?',
          explanation: 'Plural "your parents" takes "were" + "cooking".',
        ),
      ],
    ),
    'game_30b_4': const WordScrambleGameSpec(
      title: 'Vocabulary Extension: Scientists & Computing',
      subtitle: 'Unit 30B • Extension Practice',
      instructions:
          'Unscramble 10 fresh words about great scientists, astronomy, and early machines!',
      completionTitle: 'Unit 30B Spelling Master!',
      completionSubtitle:
          'You unscrambled all 10 science and computing words!',
      items: [
        WordScrambleItem(
          targetWord: 'biography',
          clue: 'The true written story of a real person\'s life and achievements.',
          meaning: 'Life story book',
          imageAsset: 'assets/starter_images/u30b_1.jpg',
          hint: '9 letters: b i _ g r _ p h y',
        ),
        WordScrambleItem(
          targetWord: 'astronomy',
          clue: 'The scientific study of stars, moons, and planets in space.',
          meaning: 'Study of space and stars',
          imageAsset: 'assets/starter_images/u30b_2.jpg',
          hint: '9 letters: a s _ r o _ o m y',
        ),
        WordScrambleItem(
          targetWord: 'gravity',
          clue: 'The natural force that pulls apples and objects down toward Earth.',
          meaning: 'Pulling force of Earth',
          imageAsset: 'assets/starter_images/u30b_2.jpg',
          hint: '7 letters: g r a _ _ t y',
        ),
        WordScrambleItem(
          targetWord: 'formula',
          clue: 'A mathematical rule written with letters and symbols.',
          meaning: 'Maths or science rule',
          imageAsset: 'assets/starter_images/u30b_1.jpg',
          hint: '7 letters: f o r _ _ l a',
        ),
        WordScrambleItem(
          targetWord: 'robotics',
          clue: 'The science of designing and programming smart machines that move.',
          meaning: 'Science of building robots',
          imageAsset: 'assets/starter_images/u30b_1.jpg',
          hint: '8 letters: r o _ o _ i c s',
        ),
        WordScrambleItem(
          targetWord: 'pioneer',
          clue: 'One of the very first people to explore a new idea or field.',
          meaning: 'Early trailblazer',
          imageAsset: 'assets/starter_images/u30b_1.jpg',
          hint: '7 letters: p i _ _ e e r',
        ),
        WordScrambleItem(
          targetWord: 'journal',
          clue: 'A daily notebook or scientific magazine for recording ideas.',
          meaning: 'Daily diary or magazine',
          imageAsset: 'assets/starter_images/u30b_2.jpg',
          hint: '7 letters: j o u _ _ a l',
        ),
        WordScrambleItem(
          targetWord: 'digital',
          clue: 'Using electronic numbers 0 and 1, as modern computers do.',
          meaning: 'Electronic data format',
          imageAsset: 'assets/starter_images/u30b_1.jpg',
          hint: '7 letters: d i _ _ t a l',
        ),
        WordScrambleItem(
          targetWord: 'genius',
          clue: 'Someone with extraordinary natural talent in maths, science, or art.',
          meaning: 'Brilliant thinker',
          imageAsset: 'assets/starter_images/u30b_2.jpg',
          hint: '6 letters: g e _ _ u s',
        ),
        WordScrambleItem(
          targetWord: 'magnet',
          clue: 'A piece of metal that attracts iron and steel objects toward itself.',
          meaning: 'Iron-attracting metal',
          imageAsset: 'assets/starter_images/u30b_2.jpg',
          hint: '6 letters: m a _ _ e t',
        ),
      ],
    ),
  },
  readAlongPassages: [
    // =========================================================================
    // UNIT 29A READ-ALONG PASSAGES
    // =========================================================================
    ReadAlongPassageModel(
      id: 'read_29a_car_phone',
      unitId: '29A',
      title: 'Unit 29A Reading 1: The Car & The Mobile Phone (Page 157)',
      characterName: 'Invention Speakers 1 & 2',
      passageText:
          'The car was first developed by a German inventor called Karl Benz in 1885. '
          'People can travel faster and further than bicycles and horses, and it uses gasoline. '
          'Some cars cost a fortune because they are made out of luxurious materials. '
          'The mobile phone was created so people could carry it around and talk without wires. '
          'The first ever call using one was made in 1973 by Martin Cooper in New York. '
          'Now more options are added to call, email, listen to music, take pictures, and search the internet.',
      maxPoints: 10,
    ),
    ReadAlongPassageModel(
      id: 'read_29a_glasses_facts',
      unitId: '29A',
      title: 'Unit 29A Reading 2: Glasses & Invention Facts (Page 158)',
      characterName: 'Invention Speaker 3',
      passageText:
          'While many people are amazed by modern technological gadgets, I find glasses the most useful invention. '
          'Without them, many people would have difficulties driving, writing, reading, and watching TV because they could not see clearly. '
          'Traditionally, they are made of glass and can be heavy, though today they can be produced from plastic and lightweight metals. '
          'English is used in all international flights. Vaccines save millions of lives from illness, and the light bulb was developed by Thomas Edison.',
      maxPoints: 10,
    ),

    // =========================================================================
    // UNIT 29B READ-ALONG PASSAGES
    // =========================================================================
    ReadAlongPassageModel(
      id: 'read_29b_tim_internet',
      unitId: '29B',
      title: 'Unit 29B Reading 1: Tim\'s Homework on the Internet (Page 160)',
      characterName: 'Tim',
      passageText:
          'Good morning everyone. I have enjoyed listening to all the inventions that we heard about in class today. '
          'For me, I\'m going to talk about the invention that I think is the most amazing and useful. '
          'It has helped billions of people around the world to connect to each other. It is the Internet! '
          'Do you know that the Internet was invented by a group of people who were scientists, engineers, and programmers in the 1960s? '
          'I can chat or do video calls with my grandparents and uncle who live in England. '
          'They can send us photos of beautiful places where they go on their holidays, and we can search for information which we might not easily find in books.',
      maxPoints: 10,
    ),
    ReadAlongPassageModel(
      id: 'read_29b_definitions',
      unitId: '29B',
      title: 'Unit 29B Reading 2: Relative Clause Definitions (Pages 161–162)',
      characterName: 'Class Examples',
      passageText:
          'An invention is something that a person or a group of people create. '
          'An inventor is a person who invents an object. '
          'A plane is a form of transportation which flies high in the sky. '
          'A mobile phone is something which allows you to call other people. '
          'A school is a place where students go and learn different subjects. '
          'Winter is a season when the weather is really cold.',
      maxPoints: 10,
    ),

    // =========================================================================
    // UNIT 30A READ-ALONG PASSAGES
    // =========================================================================
    ReadAlongPassageModel(
      id: 'read_30a_snacks',
      unitId: '30A',
      title: 'Unit 30A Reading 1: Potato Chips & Corn Flakes (Page 163)',
      characterName: 'Discovery Narrator',
      passageText:
          'Potato chips were created in 1853 in New York. Chef George Crum was working at Moon Lake lodge and resort. '
          'One customer kept complaining that his fried potatoes were not crunchy. '
          'Crum sliced the potatoes as thin as possible, fried them in hot oil, and added lots of salt, and everyone loved them. '
          'Later in 1894, John Kellogg and his brother were working for a hospital when they discovered corn flakes by accident. '
          'One day, while his assistants were boiling wheat, he was chatting to his brother. '
          'They accidentally left the wheat cooking too long, baked the flakes into a crispy snack, and later used corn instead of wheat.',
      maxPoints: 10,
    ),
    ReadAlongPassageModel(
      id: 'read_30a_playdoh_lynn',
      unitId: '30A',
      title: 'Unit 30A Reading 2: Play-Doh & Simultaneous Actions (Pages 163–165)',
      characterName: 'Discovery Narrator & Lynn',
      passageText:
          'Play-Doh was invented as a wallpaper cleaner in 1955 by Noah McVicker and his brother at a soap factory. '
          'While McVicker was worrying about his business, Kay Zufall, a nursery school teacher, was making decorations with her students using the cleaner. '
          'They removed the detergent, added colouring, and named it Play-Doh. '
          'In science class, while Dara was doing his homework, Pich was designing an experiment. '
          'While her science teacher was teaching, Lynn was sleeping, and while her teacher was marking exam papers, Lynn was watching TV.',
      maxPoints: 10,
    ),

    // =========================================================================
    // UNIT 30B READ-ALONG PASSAGES
    // =========================================================================
    ReadAlongPassageModel(
      id: 'read_30b_ada_early',
      unitId: '30B',
      title: 'Unit 30B Reading 1: The First Computer Programmer (Page 166)',
      characterName: 'Ada Lovelace Bio',
      passageText:
          'Ada Lovelace was born in 1815 in London, England. She has been called the first computer programmer. '
          'Her father, Lord Byron, was a well-known poet, and her mother loved science and maths. '
          'Ada studied at home with private tutors, focusing on science, maths, French, and music. '
          'When she was 17, she met Charles Babbage, the person who first thought of the modern digital computer. '
          'While translating a French paper about his work, she added detailed notes, equations, calculations, and the world\'s first published computer algorithm.',
      maxPoints: 10,
    ),
    ReadAlongPassageModel(
      id: 'read_30b_ada_legacy',
      unitId: '30B',
      title: 'Unit 30B Reading 2: Ada Lovelace\'s Vision & Legacy (Page 166)',
      characterName: 'Ada Lovelace Bio',
      passageText:
          'Ada Lovelace also became friends with the famous writer Charles Dickens. '
          'She predicted that modern computers could go beyond numbers. '
          'She understood that anything could be converted to numbers, such as images, music, or alphabet. '
          'Hundreds of years later, we can see modern computers functioning as Ada imagined. '
          'The US military named their computing language ADA in honour of her, and Ada Lovelace Day is celebrated every second Tuesday of October.',
      maxPoints: 10,
    ),
  ],
  unitTests: [
    // =========================================================================
    // UNIT 29 — TEST 1
    // =========================================================================
    UnitTestModel(
      id: 'test_unit_29_1',
      unitId: '29',
      title: 'Unit 29 — Test 1',
      description:
          'Covers Unit 29A & 29B (Book Pages 157–162): Present & past simple passive, suffixes (-er, -or, -ion), relative clauses (who, which, that, where, when), Tim\'s Internet homework, and pronunciation.',
      accessCode: '2921',
      grammarQuestions: [
        TestQuestionItem(
          id: 'g_29_1_1',
          prompt: '1. Unit 29A Activity 2B: "The car _______ first developed by Karl Benz in 1885."',
          options: ['was', 'is', 'are', 'were'],
          correctAnswer: 'was',
          correctIndex: 0,
          explanation: 'Activity 2B Example: 1885 is in the past and "car" is singular -> "was developed".',
        ),
        TestQuestionItem(
          id: 'g_29_1_2',
          prompt: '2. Unit 29A Activity 2A #3: "Traditionally, glasses _______ made of glass and can be heavy."',
          options: ['is', 'are', 'was', 'were'],
          correctAnswer: 'are',
          correctIndex: 1,
          explanation: 'Activity 2A #3 (TG Key): Present simple passive with plural "glasses" -> "are made".',
        ),
        TestQuestionItem(
          id: 'g_29_1_3',
          prompt: '3. Unit 29A Look Box (p158): Which suffix turns a verb into an IDEA noun (not a person)?',
          options: ['-er', '-or', '-ion', '-ly'],
          correctAnswer: '-ion',
          correctIndex: 2,
          explanation: 'Look Box: We add "-ion" to some verbs to make them into idea/thing nouns (e.g. invention, direction).',
        ),
        TestQuestionItem(
          id: 'g_29_1_4',
          prompt: '4. Unit 29A Activity 5 #1: "The new Canon camera is loved by many photograph_______."',
          options: ['ion', 'or', 'ing', 'ers'],
          correctAnswer: 'ers',
          correctIndex: 3,
          explanation: 'TG Answer Key (p159): 1. photographers.',
        ),
        TestQuestionItem(
          id: 'g_29_1_5',
          prompt: '5. Unit 29A Activity 5 #4: "The creat_______ of this famous cartoon was a woman."',
          options: ['or', 'ion', 'er', 'ing'],
          correctAnswer: 'or',
          correctIndex: 0,
          explanation: 'TG Answer Key (p159): 4. creator.',
        ),
        TestQuestionItem(
          id: 'g_29_1_6',
          prompt: '6. Unit 29B Activity 3a: "I can chat with my grandparents _______ live in England."',
          options: ['where', 'who', 'which', 'when'],
          correctAnswer: 'who',
          correctIndex: 1,
          explanation: 'Activity 3a: "my grandparents" are people -> use "who".',
        ),
        TestQuestionItem(
          id: 'g_29_1_7',
          prompt: '7. Unit 29B Activity 3c: "The city _______ the first phone call was made was New York."',
          options: ['who', 'when', 'where', 'which'],
          correctAnswer: 'where',
          correctIndex: 2,
          explanation: 'Activity 3c: "The city" is a place -> use "where".',
        ),
        TestQuestionItem(
          id: 'g_29_1_8',
          prompt: '8. Unit 29B Activity 3b: "The homework _______ Tim\'s teacher gave was about inventions."',
          options: ['who', 'where', 'when', 'which'],
          correctAnswer: 'which',
          correctIndex: 3,
          explanation: 'Activity 3b: "The homework" is a thing -> use "which".',
        ),
        TestQuestionItem(
          id: 'g_29_1_9',
          prompt: '9. Unit 29B Activity 4A: Which item DOES NOT contain a relative clause?',
          options: [
            'Who invented the first plane?',
            'This radio programme is about inventions that people think are strange.',
            'Do you remember the time when we won gold medal at our science contest?',
            'Do you know anything about the pilot who flew the first airplane?',
          ],
          correctAnswer: 'Who invented the first plane?',
          correctIndex: 0,
          explanation: 'TG Answer Key (p161): Sentences 2, 4, and 5 have relative clauses; #1 is an ordinary wh-question.',
        ),
        TestQuestionItem(
          id: 'g_29_1_10',
          prompt: '10. Unit 29B Activity 5B: "Winter is a season _______ the weather is really cold."',
          options: ['where', 'when', 'who', 'which'],
          correctAnswer: 'when',
          correctIndex: 1,
          explanation: 'TG Answer Key (p162): "Winter is a season when the weather is really cold."',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'v_29_1_1',
          prompt: '1. Unit 29A Reading 2: Where and when did Martin Cooper make the first ever mobile phone call?',
          options: [
            'In New York in 1973',
            'In Germany in 1885',
            'In London in 1815',
            'In France in 1960',
          ],
          correctAnswer: 'In New York in 1973',
          correctIndex: 0,
          explanation: 'Reading 2 (p157): Made in 1973 by Martin Cooper in New York.',
        ),
        TestQuestionItem(
          id: 'v_29_1_2',
          prompt: '2. Unit 29A Activity 3 #1: Joseph Nicéphore Niépce is known as the first _______ in history.',
          options: ['developer', 'photographer', 'creator', 'actor'],
          correctAnswer: 'photographer',
          correctIndex: 1,
          explanation: 'Activity 3 #1 (p158): "A first known photographer in history is Joseph Nicéphore Niépce" (camera).',
        ),
        TestQuestionItem(
          id: 'v_29_1_3',
          prompt: '3. Unit 29A Activity 1A (Picture 5): Which invention "saves millions of lives from illness"?',
          options: ['Plane', 'Computer', 'Vaccine', 'Light bulb'],
          correctAnswer: 'Vaccine',
          correctIndex: 2,
          explanation: 'TG Answer Key (p158): 4. Picture 5 (Vaccine).',
        ),
        TestQuestionItem(
          id: 'v_29_1_4',
          prompt: '4. Unit 29A Activity 1A (Picture 2): Which invention was developed by Thomas Edison?',
          options: ['Camera', 'Plane', 'Mobile phone', 'Light bulb'],
          correctAnswer: 'Light bulb',
          correctIndex: 3,
          explanation: 'TG Answer Key (p158): 5. Picture 2 (Light bulb).',
        ),
        TestQuestionItem(
          id: 'v_29_1_5',
          prompt: '5. Unit 29A Activity 6: "They\'re made of metal and plastic. They\'re used for cutting things." What are they?',
          options: ['Scissors', 'Glasses', 'Vaccines', 'Cameras'],
          correctAnswer: 'Scissors',
          correctIndex: 0,
          explanation: 'Activity 6 Example (p159): "Scissors?".',
        ),
        TestQuestionItem(
          id: 'v_29_1_6',
          prompt: '6. Unit 29B Activity 2A: What invention does Tim say has helped billions of people connect to each other?',
          options: ['The radio', 'The Internet', 'The bicycle', 'The camera'],
          correctAnswer: 'The Internet',
          correctIndex: 1,
          explanation: 'TG Answer Key (p160): Tim is talking about the Internet.',
        ),
        TestQuestionItem(
          id: 'v_29_1_7',
          prompt: '7. Unit 29B Audioscript: Which three groups of people invented the Internet together in the 1960s?',
          options: [
            'Poets, writers, and teachers',
            'Chefs, doctors, and drivers',
            'Scientists, engineers, and programmers',
            'Pilots, actors, and photographers',
          ],
          correctAnswer: 'Scientists, engineers, and programmers',
          correctIndex: 2,
          explanation: 'Audioscript (p160): "...who were scientists, engineers, and programmers in 1960s".',
        ),
        TestQuestionItem(
          id: 'v_29_1_8',
          prompt: '8. Unit 29B Activity 2B Gap 4: Besides his grandparents, who does Tim chat with in England?',
          options: ['his teacher', 'his sister', 'his cousin', 'his uncle'],
          correctAnswer: 'his uncle',
          correctIndex: 3,
          explanation: 'TG Answer Key (p160): 4. uncle ("my grandparents and uncle who live in England").',
        ),
        TestQuestionItem(
          id: 'v_29_1_9',
          prompt: '9. Unit 29B Activity 2B Gap 6: "With Internet, we can search for _______ which we might not be able to easily find in books."',
          options: ['information', 'inventions', 'places', 'holidays'],
          correctAnswer: 'information',
          correctIndex: 0,
          explanation: 'TG Answer Key (p160): 6. information.',
        ),
        TestQuestionItem(
          id: 'v_29_1_10',
          prompt: '10. Unit 29B Activity 6B: "[Bleep] is something that you use to write on the whiteboard." What is [Bleep]?',
          options: ['A pilot', 'A marker', 'A holiday', 'A medal'],
          correctAnswer: 'A marker',
          correctIndex: 1,
          explanation: 'Activity 6B Example (p162): "Is it a marker?"',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'p_29_1_1',
          word: 'invention',
          phoneticHint: '3 syllables: in-VEN-tion',
          imagePaths: ['assets/starter_images/u29a_1.jpg'],
        ),
        VocabWord(
          id: 'p_29_1_2',
          word: 'photographer',
          phoneticHint: '4 syllables: pho-TOG-ra-pher',
          imagePaths: ['assets/starter_images/u29a_1.jpg'],
        ),
        VocabWord(
          id: 'p_29_1_3',
          word: 'vaccine',
          phoneticHint: '2 syllables: vac-CINE',
          imagePaths: ['assets/starter_images/u29a_2.jpg'],
        ),
        VocabWord(
          id: 'p_29_1_4',
          word: 'engineer',
          phoneticHint: '3 syllables: en-gi-NEER',
          imagePaths: ['assets/starter_images/u29b_1.jpg'],
        ),
        VocabWord(
          id: 'p_29_1_5',
          word: 'information',
          phoneticHint: '4 syllables: in-for-MA-tion',
          imagePaths: ['assets/starter_images/u29b_2.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 29 — TEST 2
    // =========================================================================
    UnitTestModel(
      id: 'test_unit_29_2',
      unitId: '29',
      title: 'Unit 29 — Test 2',
      description:
          'Brand-new passive voice comparisons (present vs past), -er / -or / -ion word-building items, relative clauses, and technology vocabulary.',
      accessCode: '2922',
      grammarQuestions: [
        TestQuestionItem(
          id: 'g_29_2_1',
          prompt: '1. "Today, millions of ebooks _______ online every day, whereas in 1990 most books were printed on paper."',
          options: ['are read', 'were read', 'is read', 'read'],
          correctAnswer: 'are read',
          correctIndex: 0,
          explanation: 'General present time ("Today... every day") + plural "millions of ebooks" -> "are read".',
        ),
        TestQuestionItem(
          id: 'g_29_2_2',
          prompt: '2. "The first mechanical clock in this town _______ by a Swiss clockmaker in 1780."',
          options: ['is built', 'was built', 'were built', 'built'],
          correctAnswer: 'was built',
          correctIndex: 1,
          explanation: 'Singular subject + past year "1780" -> past simple passive "was built".',
        ),
        TestQuestionItem(
          id: 'g_29_2_3',
          prompt: '3. Choose the accurate noun from "translate" to complete the sentence: "Her Khmer-to-English _______ of the poem won first prize."',
          options: ['translater', 'translator', 'translation', 'translate'],
          correctAnswer: 'translation',
          correctIndex: 2,
          explanation: 'We need the thing/result noun ("translation"), not the person ("translator").',
        ),
        TestQuestionItem(
          id: 'g_29_2_4',
          prompt: '4. "Before boarding the bus, every ticket is checked by the ticket _______." (inspect)',
          options: ['inspection', 'inspecter', 'inspect', 'inspector'],
          correctAnswer: 'inspector',
          correctIndex: 3,
          explanation: 'The person who inspects tickets is an "inspector" (-or).',
        ),
        TestQuestionItem(
          id: 'g_29_2_5',
          prompt: '5. "We visited the workshop _______ electric tuk-tuks are repaired."',
          options: ['where', 'which', 'who', 'when'],
          correctAnswer: 'where',
          correctIndex: 0,
          explanation: '"the workshop" is a place where the action happens -> "where".',
        ),
        TestQuestionItem(
          id: 'g_29_2_6',
          prompt: '6. "I still remember the afternoon _______ our school first connected to fast Wi-Fi."',
          options: ['where', 'when', 'which', 'who'],
          correctAnswer: 'when',
          correctIndex: 1,
          explanation: '"the afternoon" is a time -> relative adverb "when".',
        ),
        TestQuestionItem(
          id: 'g_29_2_7',
          prompt: '7. "The young programmer _______ built our school\'s library app lives in Battambang."',
          options: ['which', 'where', 'who', 'when'],
          correctAnswer: 'who',
          correctIndex: 2,
          explanation: '"The young programmer" is a person -> use "who" (or "that").',
        ),
        TestQuestionItem(
          id: 'g_29_2_8',
          prompt: '8. Which sentence uses "that" accurately in a relative clause?',
          options: [
            'The valley that my uncle works has clean solar power.',
            'The inventor that I met him spoke three languages.',
            'Do you know that where the camera was made?',
            'A solar charger is a handy tool that works without wall sockets.',
          ],
          correctAnswer: 'A solar charger is a handy tool that works without wall sockets.',
          correctIndex: 3,
          explanation: '"that works without wall sockets" cleanly defines the thing ("a handy tool") without extra pronouns.',
        ),
        TestQuestionItem(
          id: 'g_29_2_9',
          prompt: '9. Which sentence does NOT contain a relative clause?',
          options: [
            'Can you tell me where the science fair will take place?',
            'This is the desk where I keep my laptop and charger.',
            'The engineer who fixed the bridge won an award.',
            'Autumn is the season when the wind turns cool.',
          ],
          correctAnswer: 'Can you tell me where the science fair will take place?',
          correctIndex: 0,
          explanation: '"Can you tell me where...?" is an indirect question, not a relative clause describing a noun.',
        ),
        TestQuestionItem(
          id: 'g_29_2_10',
          prompt: '10. Choose the sentence that combines BOTH passive voice and a relative clause accurately:',
          options: [
            'The radio which was fixed by Uncle Dara now plays clearly.',
            'The radio who was fixed by Uncle Dara now plays clearly.',
            'The radio which fixed by Uncle Dara now plays clearly.',
            'The radio where was fixed by Uncle Dara now plays clearly.',
          ],
          correctAnswer: 'The radio which was fixed by Uncle Dara now plays clearly.',
          correctIndex: 0,
          explanation: '"which" describes the thing ("The radio"), and "was fixed by Uncle Dara" is past simple passive.',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'v_29_2_1',
          prompt: '1. Before selling a new electric scooter in shops, engineers build a first test model called a _______.',
          options: ['prototype', 'password', 'brochure', 'direction'],
          correctAnswer: 'prototype',
          correctIndex: 0,
          explanation: 'A prototype is the first working sample or model of a new invention.',
        ),
        TestQuestionItem(
          id: 'v_29_2_2',
          prompt: '2. Finding a safe vaccine for a serious disease is a major scientific _______.',
          options: ['keyboard', 'breakthrough', 'software', 'collection'],
          correctAnswer: 'breakthrough',
          correctIndex: 1,
          explanation: 'A breakthrough is an important, sudden step forward in knowledge or technology.',
        ),
        TestQuestionItem(
          id: 'v_29_2_3',
          prompt: '3. New LED light bulbs are very _______ because they give bright light while using very little electricity.',
          options: ['ancient', 'forgetful', 'efficient', 'misty'],
          correctAnswer: 'efficient',
          correctIndex: 2,
          explanation: 'Efficient = working well without wasting energy, time, or money.',
        ),
        TestQuestionItem(
          id: 'v_29_2_4',
          prompt: '4. An inventor applies for a legal _______ so nobody else can copy and sell their design without permission.',
          options: ['gadget', 'battery', 'network', 'patent'],
          correctAnswer: 'patent',
          correctIndex: 3,
          explanation: 'A patent gives an inventor legal protection for a new invention.',
        ),
        TestQuestionItem(
          id: 'v_29_2_5',
          prompt: '5. Our teacher used a classroom _______ to show the invention slides on the big white screen.',
          options: ['projector', 'compass', 'microphone', 'satellite'],
          correctAnswer: 'projector',
          correctIndex: 0,
          explanation: 'A projector shines images or slides from a computer onto a screen or wall.',
        ),
        TestQuestionItem(
          id: 'v_29_2_6',
          prompt: '6. Students are allowed to use a pocket _______ during the physics exam to multiply large numbers.',
          options: ['telescope', 'calculator', 'generator', 'browser'],
          correctAnswer: 'calculator',
          correctIndex: 1,
          explanation: 'A calculator is a small electronic device for doing mathematical calculations.',
        ),
        TestQuestionItem(
          id: 'v_29_2_7',
          prompt: '7. Because the mountain village had a weak Wi-Fi _______, it took ten minutes to load one page.',
          options: ['protection', 'decoration', 'connection', 'selection'],
          correctAnswer: 'connection',
          correctIndex: 2,
          explanation: 'Internet connection = the link allowing a device to go online.',
        ),
        TestQuestionItem(
          id: 'v_29_2_8',
          prompt: '8. A person who travels through unknown oceans or lands to map new places is an _______.',
          options: ['actor', 'painter', 'creator', 'explorer'],
          correctAnswer: 'explorer',
          correctIndex: 3,
          explanation: 'Explore + -er -> explorer (someone who explores new places).',
        ),
        TestQuestionItem(
          id: 'v_29_2_9',
          prompt: '9. The bilingual book had a Khmer story on the left page and an English _______ on the right.',
          options: ['translation', 'invention', 'direction', 'education'],
          correctAnswer: 'translation',
          correctIndex: 0,
          explanation: 'Translation = text changed from one language into another.',
        ),
        TestQuestionItem(
          id: 'v_29_2_10',
          prompt: '10. A safety _______ visited the factory to make sure all new machines met safety rules.',
          options: ['director', 'inspector', 'sailor', 'educator'],
          correctAnswer: 'inspector',
          correctIndex: 1,
          explanation: 'Inspector = an official person whose job is to inspect and check standards.',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'p_29_2_1',
          word: 'prototype',
          phoneticHint: '3 syllables: PRO-to-type',
          imagePaths: ['assets/starter_images/u29a_1.jpg'],
        ),
        VocabWord(
          id: 'p_29_2_2',
          word: 'breakthrough',
          phoneticHint: '2 syllables: BREAK-through',
          imagePaths: ['assets/starter_images/u29a_2.jpg'],
        ),
        VocabWord(
          id: 'p_29_2_3',
          word: 'calculator',
          phoneticHint: '4 syllables: CAL-cu-la-tor',
          imagePaths: ['assets/starter_images/u29b_1.jpg'],
        ),
        VocabWord(
          id: 'p_29_2_4',
          word: 'translation',
          phoneticHint: '3 syllables: trans-LA-tion',
          imagePaths: ['assets/starter_images/u29b_2.jpg'],
        ),
        VocabWord(
          id: 'p_29_2_5',
          word: 'connection',
          phoneticHint: '3 syllables: con-NEC-tion',
          imagePaths: ['assets/starter_images/u29b_1.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 30 — TEST 1
    // =========================================================================
    UnitTestModel(
      id: 'test_unit_30_1',
      unitId: '30',
      title: 'Unit 30 — Test 1',
      description:
          'Covers Unit 30A & 30B (Book Pages 163–168): Past continuous for simultaneous & interrupted actions, wh-questions, error fixing, accidental discoveries (PC, CF, PD), and Ada Lovelace.',
      accessCode: '3021',
      grammarQuestions: [
        TestQuestionItem(
          id: 'g_30_1_1',
          prompt: '1. Unit 30A Activity 3 #1: "While his assistants _______ wheat, he _______ to his brother."',
          options: [
            'were boiling / was chatting',
            'boiled / chatted',
            'are boiling / is chatting',
            'was boiling / were chatting',
          ],
          correctAnswer: 'were boiling / was chatting',
          correctIndex: 0,
          explanation: 'Activity 3 #1 & Audioscript: Plural "assistants" -> "were boiling"; singular "he" -> "was chatting".',
        ),
        TestQuestionItem(
          id: 'g_30_1_2',
          prompt: '2. Unit 30A Activity 4: Which sentence describes an INTERRUPTED action?',
          options: [
            'While Dara was doing his homework, Pich was designing an experiment.',
            'We were having our science lesson when my mum called.',
            'While Nary was looking at displays, her classmates were watching a film.',
            'While her science teacher was teaching, Lynn was sleeping.',
          ],
          correctAnswer: 'We were having our science lesson when my mum called.',
          correctIndex: 1,
          explanation: 'TG Answer Key (p164): Activity 4 #1 is past continuous for an interrupted action.',
        ),
        TestQuestionItem(
          id: 'g_30_1_3',
          prompt: '3. Unit 30A Activity 4 #5: "I accidentally _______ all my computer files while I was studying for my chemistry exam."',
          options: ['was deleting', 'delete', 'deleted', 'deleting'],
          correctAnswer: 'deleted',
          correctIndex: 2,
          explanation: 'Activity 4 #5: Single interrupting past action -> past simple "deleted".',
        ),
        TestQuestionItem(
          id: 'g_30_1_4',
          prompt: '4. Unit 30A TG Focus Box: Choose the correctly punctuated sentence with "while" in the middle:',
          options: [
            'Her students were revising, while the teacher was doing research.',
            'Her students were revising while, the teacher was doing research.',
            'Her students revising while the teacher was doing research.',
            'Her students were revising while the teacher was doing research.',
          ],
          correctAnswer: 'Her students were revising while the teacher was doing research.',
          correctIndex: 3,
          explanation: 'TG Focus Box (p164): When "while" is in the middle of the sentence, no comma is needed.',
        ),
        TestQuestionItem(
          id: 'g_30_1_5',
          prompt: '5. Unit 30A Activity 5 #4: "While her science teacher was mixing chemicals, Lynn _______ an experiment."',
          options: ['was doing', 'did', 'does', 'were doing'],
          correctAnswer: 'was doing',
          correctIndex: 0,
          explanation: 'TG Suggested Answer (p165): Simultaneous action -> "was doing".',
        ),
        TestQuestionItem(
          id: 'g_30_1_6',
          prompt: '6. Unit 30B Look Box (p167): How do we form past continuous wh-questions?',
          options: [
            'Wh-word + did + subject + verb-ing?',
            'Wh-word + was/were + subject + verb-ing?',
            'Was/Were + wh-word + subject + verb?',
            'Wh-word + subject + was/were + base verb?',
          ],
          correctAnswer: 'Wh-word + was/were + subject + verb-ing?',
          correctIndex: 1,
          explanation: 'Look Box (p167): We put where/what/why before was/were + verb-ing.',
        ),
        TestQuestionItem(
          id: 'g_30_1_7',
          prompt: '7. Unit 30B Activity 3B #2: Rewrite "On Monday and Tuesday morning, she was studying maths" as a question.',
          options: [
            'What did she study on Monday and Tuesday morning?',
            'What were she studying on Monday and Tuesday morning?',
            'What was she studying on Monday and Tuesday morning?',
            'Where was she studying maths?',
          ],
          correctAnswer: 'What was she studying on Monday and Tuesday morning?',
          correctIndex: 2,
          explanation: 'TG Answer Key (p167): 2. What was she studying on Monday and Tuesday morning?',
        ),
        TestQuestionItem(
          id: 'g_30_1_8',
          prompt: '8. Unit 30B Activity 4 #1: Fix the mistake: "When the storm came, Jona _______ reading about Charles Babbage."',
          options: ['is', 'are', 'were', 'was'],
          correctAnswer: 'was',
          correctIndex: 3,
          explanation: 'TG Answer Key (p168): 1. When the storm came, Jona was reading about Charles Babbage.',
        ),
        TestQuestionItem(
          id: 'g_30_1_9',
          prompt: '9. Unit 30B Activity 4 #3: Fix the mistake: "My friends and I _______ watching a film about Stephen Hawking when the lights went out."',
          options: ['were', 'was', 'are', 'is'],
          correctAnswer: 'were',
          correctIndex: 0,
          explanation: 'TG Answer Key (p168): 3. My friends and I were watching...',
        ),
        TestQuestionItem(
          id: 'g_30_1_10',
          prompt: '10. Unit 30B Activity 5A #2: Choose the correctly ordered question.',
          options: [
            'What you were doing two days ago at 6 PM?',
            'What were you doing two days ago at 6 PM?',
            'Were what you doing at 6 PM two days ago?',
            'What doing were you two days ago at 6 PM?',
          ],
          correctAnswer: 'What were you doing two days ago at 6 PM?',
          correctIndex: 1,
          explanation: 'TG Answer Key (p168): 2. What were you doing two days ago at 6 PM?',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'v_30_1_1',
          prompt: '1. Unit 30A Activity 2A: Which of the three products was invented FIRST (in 1853)?',
          options: ['Potato chips', 'Corn flakes', 'Play-Doh', 'Whiteboards'],
          correctAnswer: 'Potato chips',
          correctIndex: 0,
          explanation: 'TG Answer Key (p163): 1st — potato chips (1853); 2nd — corn flakes (1894); 3rd — play-doh (1955).',
        ),
        TestQuestionItem(
          id: 'v_30_1_2',
          prompt: '2. Unit 30A Activity 2B #2: "This product was supposed to be a wallpaper cleaner."',
          options: ['Corn flakes (CF)', 'Play-Doh (PD)', 'Potato chips (PC)', 'Soap'],
          correctAnswer: 'Play-Doh (PD)',
          correctIndex: 1,
          explanation: 'TG Answer Key (p164): 2. PD.',
        ),
        TestQuestionItem(
          id: 'v_30_1_3',
          prompt: '3. Unit 30A Activity 2B #3: "The inventors of this product worked at a hospital."',
          options: ['Play-Doh (PD)', 'Potato chips (PC)', 'Corn flakes (CF)', 'Kiw-tiw'],
          correctAnswer: 'Corn flakes (CF)',
          correctIndex: 2,
          explanation: 'TG Answer Key (p164): 3. CF (John Kellogg and his brother).',
        ),
        TestQuestionItem(
          id: 'v_30_1_4',
          prompt: '4. Unit 30A Audioscript: Who sliced the potatoes super thin in 1853 because a customer complained?',
          options: ['Noah McVicker', 'John Kellogg', 'Kay Zufall', 'Chef George Crum'],
          correctAnswer: 'Chef George Crum',
          correctIndex: 3,
          explanation: 'Audioscript (p163): Chef George Crum at Moon Lake lodge and resort.',
        ),
        TestQuestionItem(
          id: 'v_30_1_5',
          prompt: '5. Unit 30A Audioscript: What did Noah McVicker remove from the wallpaper cleaner before turning it into Play-Doh?',
          options: ['detergent', 'wheat', 'salt', 'oil'],
          correctAnswer: 'detergent',
          correctIndex: 0,
          explanation: 'Audioscript (p163): "They decided to remove the detergent and add colouring, turning it into a children\'s toy."',
        ),
        TestQuestionItem(
          id: 'v_30_1_6',
          prompt: '6. Unit 30B Reading: What title is Ada Lovelace often given in computing history?',
          options: [
            'The inventor of potato chips',
            'The world\'s first computer programmer',
            'The founder of Play-Doh',
            'The discoverer of DNA',
          ],
          correctAnswer: 'The world\'s first computer programmer',
          correctIndex: 1,
          explanation: 'Reading (p166): "She has been called the first computer programmer."',
        ),
        TestQuestionItem(
          id: 'v_30_1_7',
          prompt: '7. Unit 30B Activity 2B #1–3: What was Ada\'s father Lord Byron, and where did Ada study?',
          options: [
            'A doctor — at a London university',
            'A chef — in France',
            'A well-known poet — at home with private tutors',
            'A programmer — at a nursery school',
          ],
          correctAnswer: 'A well-known poet — at home with private tutors',
          correctIndex: 2,
          explanation: 'TG Answer Key (p166): 1. Her father was a poet; 2. she studied at home.',
        ),
        TestQuestionItem(
          id: 'v_30_1_8',
          prompt: '8. Unit 30B Reading: Who did Ada meet when she was 17, the person who first thought of the modern digital computer?',
          options: [
            'Stephen Hawking',
            'Charles Dickens',
            'Thomas Edison',
            'Charles Babbage',
          ],
          correctAnswer: 'Charles Babbage',
          correctIndex: 3,
          explanation: 'Reading (p166): "When she was 17, she met Charles Babbage, the person who first thought of the modern digital computer."',
        ),
        TestQuestionItem(
          id: 'v_30_1_9',
          prompt: '9. Unit 30B Activity 2B #4: What did Ada add to the French paper she translated?',
          options: [
            'Equations, calculations, and the first published computer algorithm',
            'Poems by her father Lord Byron',
            'Diagrams of potato chips and corn flakes',
            'A street map of London',
          ],
          correctAnswer: 'Equations, calculations, and the first published computer algorithm',
          correctIndex: 0,
          explanation: 'TG Answer Key (p166): 4. her equations / calculations / her own algorithm.',
        ),
        TestQuestionItem(
          id: 'v_30_1_10',
          prompt: '10. Unit 30B Activity 2B #5: When is Ada Lovelace Day celebrated?',
          options: [
            'Every first Monday of February',
            'Every second Tuesday of October',
            'Every Friday morning',
            'Every fourth Thursday of November',
          ],
          correctAnswer: 'Every second Tuesday of October',
          correctIndex: 1,
          explanation: 'TG Answer Key (p166): 5. second Tuesday of October.',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'p_30_1_1',
          word: 'discovery',
          phoneticHint: '4 syllables: dis-COV-er-y',
          imagePaths: ['assets/starter_images/u30a_1.jpg'],
        ),
        VocabWord(
          id: 'p_30_1_2',
          word: 'experiment',
          phoneticHint: '4 syllables: ex-PER-i-ment',
          imagePaths: ['assets/starter_images/u30a_2.jpg'],
        ),
        VocabWord(
          id: 'p_30_1_3',
          word: 'chemistry',
          phoneticHint: '3 syllables: CHEM-is-try ("ch" = /k/)',
          imagePaths: ['assets/starter_images/u30a_2.jpg'],
        ),
        VocabWord(
          id: 'p_30_1_4',
          word: 'algorithm',
          phoneticHint: '4 syllables: AL-go-ri-thm',
          imagePaths: ['assets/starter_images/u30b_1.jpg'],
        ),
        VocabWord(
          id: 'p_30_1_5',
          word: 'calculation',
          phoneticHint: '4 syllables: cal-cu-LA-tion',
          imagePaths: ['assets/starter_images/u30b_1.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 30 — TEST 2
    // =========================================================================
    UnitTestModel(
      id: 'test_unit_30_2',
      unitId: '30',
      title: 'Unit 30 — Test 2',
      description:
          'Brand-new past continuous items (simultaneous actions, interrupted actions, specific past times, Wh-questions, and error correction) plus extended science discovery vocabulary.',
      accessCode: '3022',
      grammarQuestions: [
        TestQuestionItem(
          id: 'g_30_2_1',
          prompt: '1. "While Dr. Chea _______ the water samples, her assistant _______ the temperature."',
          options: [
            'was examining / was recording',
            'examined / recorded',
            'were examining / were recording',
            'is examining / records',
          ],
          correctAnswer: 'was examining / was recording',
          correctIndex: 0,
          explanation: 'Two simultaneous past actions with singular subjects take "was + verb-ing".',
        ),
        TestQuestionItem(
          id: 'g_30_2_2',
          prompt: '2. "The astronomy club _______ Saturn through the telescope when a bright meteor flashed across the sky."',
          options: ['watched', 'was watching', 'were watch', 'watches'],
          correctAnswer: 'was watching',
          correctIndex: 1,
          explanation: 'Ongoing action interrupted by past simple ("flashed") -> "was watching".',
        ),
        TestQuestionItem(
          id: 'g_30_2_3',
          prompt: '3. "At half past four yesterday afternoon, we _______ our robot on the classroom floor."',
          options: ['test', 'was testing', 'were testing', 'testing'],
          correctAnswer: 'were testing',
          correctIndex: 2,
          explanation: 'Specific past time ("At half past four yesterday") + plural "we" -> "were testing".',
        ),
        TestQuestionItem(
          id: 'g_30_2_4',
          prompt: '4. "What _______ your lab partners _______ when the fire alarm went off?"',
          options: [
            'was / do',
            'did / doing',
            'were / do',
            'were / doing',
          ],
          correctAnswer: 'were / doing',
          correctIndex: 3,
          explanation: 'Plural "your lab partners" in a past continuous Wh-question -> "were ... doing".',
        ),
        TestQuestionItem(
          id: 'g_30_2_5',
          prompt: '5. Spot the sentence with a past continuous AGREEMENT mistake:',
          options: [
            'My cousin and I was sorting old fossils in the museum basement.',
            'My cousin was sorting old fossils while I was cleaning the trays.',
            'We were sorting old fossils at two o\'clock on Sunday.',
            'Were you sorting old fossils when the curator arrived?',
          ],
          correctAnswer: 'My cousin and I was sorting old fossils in the museum basement.',
          correctIndex: 0,
          explanation: '"My cousin and I" is a plural subject and must use "were sorting", not "was sorting".',
        ),
        TestQuestionItem(
          id: 'g_30_2_6',
          prompt: '6. Choose the correctly punctuated sentence with two simultaneous actions:',
          options: [
            'While the rain was pouring outside the students were building paper bridges inside.',
            'The students were building paper bridges inside while the rain was pouring outside.',
            'The students were building paper bridges inside, while, the rain was pouring outside.',
            'While, the rain was pouring outside, the students were building paper bridges inside.',
          ],
          correctAnswer: 'The students were building paper bridges inside while the rain was pouring outside.',
          correctIndex: 1,
          explanation: 'When "while" connects two clauses in the middle of the sentence, no comma is needed.',
        ),
        TestQuestionItem(
          id: 'g_30_2_7',
          prompt: '7. "He wasn\'t wearing safety goggles when the warm liquid _______ out of the flask."',
          options: ['was splashing', 'splashes', 'splashed', 'splash'],
          correctAnswer: 'splashed',
          correctIndex: 2,
          explanation: 'Short interrupting event after "when" uses past simple ("splashed").',
        ),
        TestQuestionItem(
          id: 'g_30_2_8',
          prompt: '8. Choose the negative past continuous sentence that is grammatically correct:',
          options: [
            'Nita didn\'t sleeping at ten o\'clock; she was finishing her coding project.',
            'Nita wasn\'t sleep at ten o\'clock; she was finishing her coding project.',
            'Nita weren\'t sleeping at ten o\'clock; she was finishing her coding project.',
            'Nita wasn\'t sleeping at ten o\'clock; she was finishing her coding project.',
          ],
          correctAnswer: 'Nita wasn\'t sleeping at ten o\'clock; she was finishing her coding project.',
          correctIndex: 3,
          explanation: 'Negative past continuous for singular "Nita" is "wasn\'t + verb-ing" ("wasn\'t sleeping").',
        ),
        TestQuestionItem(
          id: 'g_30_2_9',
          prompt: '9. Form a question for the answer: "They were studying ocean plants at 11 am."',
          options: [
            'What were they studying at 11 am?',
            'What did they studying at 11 am?',
            'What they were studying at 11 am?',
            'Where were they studying at 11 am?',
          ],
          correctAnswer: 'What were they studying at 11 am?',
          correctIndex: 0,
          explanation: '"What" asks about the object ("ocean plants"), with "were" before "they".',
        ),
        TestQuestionItem(
          id: 'g_30_2_10',
          prompt: '10. Which sentence shows TWO SIMULTANEOUS actions (NOT an interrupted action)?',
          options: [
            'I was writing an equation when my pencil snapped.',
            'While Vanna was sketching the leaf, Sokha was measuring its length.',
            'They were boiling tea when a guest knocked on the door.',
            'We were walking past the lab when the lights flickered.',
          ],
          correctAnswer: 'While Vanna was sketching the leaf, Sokha was measuring its length.',
          correctIndex: 1,
          explanation: 'Both clauses use past continuous ("was sketching" and "was measuring") for actions happening at the same time.',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'v_30_2_1',
          prompt: '1. In 1928, Alexander Fleming discovered _______ by chance when mould killed bacteria in a dish.',
          options: ['penicillin', 'wallpaper', 'detergent', 'cereal'],
          correctAnswer: 'penicillin',
          correctIndex: 0,
          explanation: 'Penicillin was the world\'s first widely used antibiotic, discovered by chance.',
        ),
        TestQuestionItem(
          id: 'v_30_2_2',
          prompt: '2. Watching carefully and noting every small detail during a test is called scientific _______.',
          options: ['accident', 'observation', 'complaint', 'decoration'],
          correctAnswer: 'observation',
          correctIndex: 1,
          explanation: 'Observation = carefully watching and recording what happens in an experiment.',
        ),
        TestQuestionItem(
          id: 'v_30_2_3',
          prompt: '3. Scientists wear white coats and goggles while mixing liquids inside a _______.',
          options: ['bakery', 'graveyard', 'laboratory', 'harbour'],
          correctAnswer: 'laboratory',
          correctIndex: 2,
          explanation: 'A laboratory (lab) is a room equipped for scientific experiments and research.',
        ),
        TestQuestionItem(
          id: 'v_30_2_4',
          prompt: '4. Before starting an experiment, a scientist writes a _______ — an educated guess to test.',
          options: ['biography', 'receipt', 'poster', 'hypothesis'],
          correctAnswer: 'hypothesis',
          correctIndex: 3,
          explanation: 'A hypothesis is a proposed explanation that you test through experiments.',
        ),
        TestQuestionItem(
          id: 'v_30_2_5',
          prompt: '5. A glass or digital instrument used to measure how hot or cold something is is a _______.',
          options: ['thermometer', 'compass', 'microchip', 'magnet'],
          correctAnswer: 'thermometer',
          correctIndex: 0,
          explanation: 'A thermometer measures temperature.',
        ),
        TestQuestionItem(
          id: 'v_30_2_6',
          prompt: '6. Doctors prescribe an _______ to kill harmful bacteria inside the body.',
          options: ['equation', 'antibiotic', 'algorithm', 'ingredient'],
          correctAnswer: 'antibiotic',
          correctIndex: 1,
          explanation: 'An antibiotic is a medicine that fights bacterial infections.',
        ),
        TestQuestionItem(
          id: 'v_30_2_7',
          prompt: '7. The biology teacher brought a leaf _______ on a glass slide for students to inspect.',
          options: ['horizon', 'recipe', 'specimen', 'formula'],
          correctAnswer: 'specimen',
          correctIndex: 2,
          explanation: 'A specimen is a single sample of a plant, animal, or mineral used for study.',
        ),
        TestQuestionItem(
          id: 'v_30_2_8',
          prompt: '8. The invisible force by which magnets pull iron nails across a table is called _______.',
          options: ['curiosity', 'digestion', 'gravity', 'magnetism'],
          correctAnswer: 'magnetism',
          correctIndex: 3,
          explanation: 'Magnetism = the physical force produced by magnets and electric currents.',
        ),
        TestQuestionItem(
          id: 'v_30_2_9',
          prompt: '9. Inside every smartphone or laptop, a tiny silicon _______ processes millions of calculations per second.',
          options: ['microchip', 'beaker', 'crystal', 'journal'],
          correctAnswer: 'microchip',
          correctIndex: 0,
          explanation: 'A microchip is a tiny piece of silicon holding electronic circuits.',
        ),
        TestQuestionItem(
          id: 'v_30_2_10',
          prompt: '10. Space, stars, galaxies, and everything that exists together make up the _______.',
          options: ['laboratory', 'universe', 'substance', 'solution'],
          correctAnswer: 'universe',
          correctIndex: 1,
          explanation: 'The universe includes all space, stars, planets, and matter.',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'p_30_2_1',
          word: 'laboratory',
          phoneticHint: '4–5 syllables: LAB-o-ra-to-ry',
          imagePaths: ['assets/starter_images/u30a_2.jpg'],
        ),
        VocabWord(
          id: 'p_30_2_2',
          word: 'thermometer',
          phoneticHint: '4 syllables: ther-MOM-e-ter',
          imagePaths: ['assets/starter_images/u30a_1.jpg'],
        ),
        VocabWord(
          id: 'p_30_2_3',
          word: 'observation',
          phoneticHint: '4 syllables: ob-ser-VA-tion',
          imagePaths: ['assets/starter_images/u30a_2.jpg'],
        ),
        VocabWord(
          id: 'p_30_2_4',
          word: 'electricity',
          phoneticHint: '5 syllables: e-lec-TRIC-i-ty',
          imagePaths: ['assets/starter_images/u30b_1.jpg'],
        ),
        VocabWord(
          id: 'p_30_2_5',
          word: 'hypothesis',
          phoneticHint: '4 syllables: hy-POTH-e-sis',
          imagePaths: ['assets/starter_images/u30b_2.jpg'],
        ),
      ],
    ),
  ],
);
