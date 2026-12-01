import 'package:flutter/material.dart';
import '../models/unit_seed_bundle.dart';
import '../models/vocab_models.dart';
import '../screens/unit_games_screens.dart';

/// Complete seed bundle for:
/// - Unit 31A (Book Pages 169–171, SB PDF Pages 1–3): "GENERAL KNOWLEDGE"
/// - Unit 31B (Book Pages 172–174 & 193, 196, SB PDF Pages 4–6, 25, 28): "GENERAL KNOWLEDGE"
/// - Unit 32  (Book Pages 175–178 & 193, 196, SB PDF Pages 7–10, 25, 28): "REVIEW (UNITS 27–31)"
/// - Unit 33  (Book Pages 179–182, SB PDF Pages 11–14): "CONSOLIDATION (UNITS 1–11)"
/// - Unit 34  (Book Pages 183–186, SB PDF Pages 15–18): "CONSOLIDATION (UNITS 13–31)"
/// - Unit 35  (Book Pages 187–190, SB PDF Pages 19–22): "CONSOLIDATION (UNITS 1–31)"
final UnitSeedBundle kUnit31To35SeedBundle = UnitSeedBundle(
  units: [
    BookUnitConfig(
      unitId: '31A',
      title: 'Unit 31A — General Knowledge',
      subtitle:
          'Lesson A (Book Pages 169–171): General knowledge True/False quiz, Lynn\'s Penicillin poster (Dr. Alexander Fleming, Dr. Chain & Dr. Florey), identifying objects in sentences, and forming object questions.',
      pdfPageRange: 'Book Pages 169–171',
      coverImagePath: 'assets/starter_images/unit31a_cover.jpg',
      aims: [
        'Practise talking about general knowledge, facts, and famous discoveries such as penicillin.',
        'Identify objects in sentences from reading answers and everyday facts.',
        'Form and distinguish object questions (asking for the object of the answer).',
      ],
    ),
    BookUnitConfig(
      unitId: '31B',
      title: 'Unit 31B — General Knowledge',
      subtitle:
          'Lesson B (Book Pages 172–174 & 193, 196): School quiz competition (Science, Geography, Important Discovery), identifying subjects, subject vs object questions, and Albert Einstein info-gap.',
      pdfPageRange: 'Book Pages 172–174',
      coverImagePath: 'assets/starter_images/unit31b_cover.jpg',
      aims: [
        'Identify subjects in complete sentences about science, geography, and discoveries.',
        'Make subject questions and object questions using given information.',
        'Differentiate between subject questions and object questions (including the Albert Einstein info-gap).',
      ],
    ),
    BookUnitConfig(
      unitId: '32',
      title: 'Unit 32 — Review (Units 27–31)',
      subtitle:
          'Review Unit (Book Pages 175–178 & 193, 196): Health, fitness & science vocabulary, gym tag questions, do vs make, present & past passive, -or/-er/-ion suffixes, Wright brothers relative clauses, and past simple vs past continuous.',
      pdfPageRange: 'Book Pages 175–178',
      coverImagePath: 'assets/starter_images/unit32_cover.jpg',
      aims: [
        'Write and match health, fitness, and science words (carbohydrates, proteins, laboratory, investigation) and form tag questions.',
        'Use do vs make collocations, active to passive transformations, and -or / -er / -ion noun suffixes.',
        'Combine relative clauses (who, which, that, where) and past simple with past continuous to describe past events.',
      ],
    ),
    BookUnitConfig(
      unitId: '33',
      title: 'Unit 33 — Consolidation (Units 1–11)',
      subtitle:
          'Consolidation Unit (Book Pages 179–182): Personal interview questions, school rules (must/mustn\'t), giving advice (should), can/can\'t (ability, permission, requests), animals, beetle/frog/butterfly life cycles, -ing/-ed adjectives, and reported speech.',
      pdfPageRange: 'Book Pages 179–182',
      coverImagePath: 'assets/starter_images/unit33_cover.jpg',
      aims: [
        'Ask and answer personal interview questions, state school rules with must/mustn\'t, and give advice with should.',
        'Distinguish can/can\'t for ability, permission, and requests, and describe animal life cycles with sequencers.',
        'Respond to news headlines with -ing/-ed adjectives and report what people said using reported speech.',
      ],
    ),
    BookUnitConfig(
      unitId: '34',
      title: 'Unit 34 — Consolidation (Units 13–31)',
      subtitle:
          'Consolidation Unit (Book Pages 183–186): Words within words, relative pronouns, desert island survival modals, question tags, monarchy history dialogue (present perfect, past simple, past continuous), error correction, odd-one-out pronunciation, and indirect questions.',
      pdfPageRange: 'Book Pages 183–186',
      coverImagePath: 'assets/starter_images/unit34_cover.jpg',
      aims: [
        'Combine sentences with relative pronouns (who, which, that, when), match question tags, and use modals for island survival.',
        'Complete historical dialogues using present perfect, past simple, and past continuous, and fix common grammar errors.',
        'Identify words with different pronunciation (odd one out) and write polite indirect questions.',
      ],
    ),
    BookUnitConfig(
      unitId: '35',
      title: 'Unit 35 — Consolidation (Units 1–31)',
      subtitle:
          'Consolidation Unit (Book Pages 187–190): Subject & object questions, Paul\'s Pchum Ben visit to Cambodia, Cambodian customs advice, immediate offers with will, comparing Greenland, Iceland & Singapore, passive rewrites, and Pka Chhuk High School reported speech.',
      pdfPageRange: 'Book Pages 187–190',
      coverImagePath: 'assets/starter_images/unit35_cover.jpg',
      aims: [
        'Use present simple and past simple to describe Cambodian customs and exchange trips, and offer immediate help using will.',
        'Compare countries using comparative and superlative sentences and rewrite active facts into present and past passive.',
        'Report school interview notes using reported speech and form subject and object questions.',
      ],
    ),
  ],
  categories: [
    // =========================================================================
    // UNIT 31A VOCABULARY CATEGORIES
    // =========================================================================
    VocabCategory(
      id: 'cat-31a-penicillin',
      name: '31A: Penicillin & Discovery',
      bookName: 'Unit 31A',
      description:
          'Unit 31A (Pages 169–170): Vocabulary from Lynn\'s Penicillin poster and Activity 2A.',
      coverImagePath: 'assets/starter_images/u31a_1.jpg',
      accessCode: '3101',
      words: [
        VocabWord(
          id: 'w-31a-1',
          word: 'laboratory',
          phoneticHint: 'A room or place used for research or scientific experiments',
          imagePaths: ['assets/starter_images/u31a_1.jpg'],
        ),
        VocabWord(
          id: 'w-31a-2',
          word: 'mould',
          phoneticHint: 'A type of fungi which is neither a plant nor an animal',
          imagePaths: ['assets/starter_images/u31a_1.jpg'],
        ),
        VocabWord(
          id: 'w-31a-3',
          word: 'investigation',
          phoneticHint: 'A careful study to examine something',
          imagePaths: ['assets/starter_images/u31a_1.jpg'],
        ),
        VocabWord(
          id: 'w-31a-4',
          word: 'impressed',
          phoneticHint: 'Amazed by something (Dr. Chain was impressed by Fleming\'s paper)',
          imagePaths: ['assets/starter_images/u31a_1.jpg'],
        ),
        VocabWord(
          id: 'w-31a-5',
          word: 'infection',
          phoneticHint: 'When someone is affected by dangerous bacteria',
          imagePaths: ['assets/starter_images/u31a_1.jpg'],
        ),
        VocabWord(
          id: 'w-31a-6',
          word: 'accidental',
          phoneticHint: 'Happening by chance without planning in advance',
          imagePaths: ['assets/starter_images/u31a_1.jpg'],
        ),
        VocabWord(
          id: 'w-31a-7',
          word: 'penicillin',
          phoneticHint: 'Anti-biotic medicine that destroys bacteria in our bodies',
          imagePaths: ['assets/starter_images/unit31a_cover.jpg'],
        ),
        VocabWord(
          id: 'w-31a-8',
          word: 'bacteria',
          phoneticHint: 'Tiny organisms killed by penicillin around the green mould',
          imagePaths: ['assets/starter_images/u31a_1.jpg'],
        ),
      ],
    ),
    VocabCategory(
      id: 'cat-31a-general-knowledge',
      name: '31A: World Facts & Grammar',
      bookName: 'Unit 31A',
      description:
          'Unit 31A (Pages 169–171): General knowledge quiz facts and object questions.',
      coverImagePath: 'assets/starter_images/u31a_2.jpg',
      accessCode: '3102',
      words: [
        VocabWord(
          id: 'w-31a-9',
          word: 'octopus',
          phoneticHint: 'Sea animal that has eight arms',
          imagePaths: ['assets/starter_images/u31a_2.jpg'],
        ),
        VocabWord(
          id: 'w-31a-10',
          word: 'camel',
          phoneticHint: 'Desert animal that can live without water for less than 2 or 3 weeks',
          imagePaths: ['assets/starter_images/u31a_2.jpg'],
        ),
        VocabWord(
          id: 'w-31a-11',
          word: 'Sahara Desert',
          phoneticHint: 'Famous desert located in Africa',
          imagePaths: ['assets/starter_images/u31a_2.jpg'],
        ),
        VocabWord(
          id: 'w-31a-12',
          word: 'Nile River',
          phoneticHint: 'The longest river in the world (not the Mekong River)',
          imagePaths: ['assets/starter_images/u31a_2.jpg'],
        ),
        VocabWord(
          id: 'w-31a-13',
          word: 'cub',
          phoneticHint: 'A baby bear (not a baby cow)',
          imagePaths: ['assets/starter_images/u31a_2.jpg'],
        ),
        VocabWord(
          id: 'w-31a-14',
          word: 'calf',
          phoneticHint: 'What a baby cow is called',
          imagePaths: ['assets/starter_images/u31a_2.jpg'],
        ),
        VocabWord(
          id: 'w-31a-15',
          word: 'cheetah',
          phoneticHint: 'The animal that runs the fastest',
          imagePaths: ['assets/starter_images/u31a_2.jpg'],
        ),
        VocabWord(
          id: 'w-31a-16',
          word: 'object question',
          phoneticHint: 'A common question asking for the object of the answer',
          imagePaths: ['assets/starter_images/unit31a_cover.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 31B VOCABULARY CATEGORIES
    // =========================================================================
    VocabCategory(
      id: 'cat-31b-quiz-rounds',
      name: '31B: Quiz Bowl & World Facts',
      bookName: 'Unit 31B',
      description:
          'Unit 31B (Pages 172–173): School quiz competition rounds (Science, Geography, Discovery).',
      coverImagePath: 'assets/starter_images/u31b_1.jpg',
      accessCode: '3111',
      words: [
        VocabWord(
          id: 'w-31b-1',
          word: 'competition',
          phoneticHint: 'Annual school contest between Team A (8A) and Team B (8B)',
          imagePaths: ['assets/starter_images/u31b_1.jpg'],
        ),
        VocabWord(
          id: 'w-31b-2',
          word: 'Mercury',
          phoneticHint: 'The planet closest to the sun',
          imagePaths: ['assets/starter_images/u31b_1.jpg'],
        ),
        VocabWord(
          id: 'w-31b-3',
          word: 'theory of relativity',
          phoneticHint: 'Famous physics discovery developed by Albert Einstein',
          imagePaths: ['assets/starter_images/u31b_1.jpg'],
        ),
        VocabWord(
          id: 'w-31b-4',
          word: 'light waves',
          phoneticHint: 'Waves that can travel faster than sound waves',
          imagePaths: ['assets/starter_images/u31b_1.jpg'],
        ),
        VocabWord(
          id: 'w-31b-5',
          word: 'Russia',
          phoneticHint: 'The country with the biggest land area',
          imagePaths: ['assets/starter_images/u31b_1.jpg'],
        ),
        VocabWord(
          id: 'w-31b-6',
          word: 'Oceania',
          phoneticHint: 'The smallest continent in the world',
          imagePaths: ['assets/starter_images/u31b_1.jpg'],
        ),
        VocabWord(
          id: 'w-31b-7',
          word: 'Prasat Bayon',
          phoneticHint: 'Cambodian temple that has over 200 smiling stone faces',
          imagePaths: ['assets/starter_images/unit31b_cover.jpg'],
        ),
        VocabWord(
          id: 'w-31b-8',
          word: 'potato chips',
          phoneticHint: 'Popular snack invented by Chef George Crum',
          imagePaths: ['assets/starter_images/u31b_1.jpg'],
        ),
      ],
    ),
    VocabCategory(
      id: 'cat-31b-einstein-info',
      name: '31B: Einstein & Subject Questions',
      bookName: 'Unit 31B',
      description:
          'Unit 31B (Pages 173–174, 193, 196): Albert Einstein info-gap vocabulary and subject questions.',
      coverImagePath: 'assets/starter_images/u31b_2.jpg',
      accessCode: '3112',
      words: [
        VocabWord(
          id: 'w-31b-9',
          word: 'physics',
          phoneticHint: 'Branch of science in which Albert Einstein is a well-known name',
          imagePaths: ['assets/starter_images/u31b_2.jpg'],
        ),
        VocabWord(
          id: 'w-31b-10',
          word: 'scientist',
          phoneticHint: 'Person who studies science (Einstein is one of the greatest)',
          imagePaths: ['assets/starter_images/u31b_2.jpg'],
        ),
        VocabWord(
          id: 'w-31b-11',
          word: 'speech problems',
          phoneticHint: 'Difficulty talking until around four years old',
          imagePaths: ['assets/starter_images/u31b_2.jpg'],
        ),
        VocabWord(
          id: 'w-31b-12',
          word: 'intelligent',
          phoneticHint: 'Smart; able to understand complex ideas',
          imagePaths: ['assets/starter_images/u31b_2.jpg'],
        ),
        VocabWord(
          id: 'w-31b-13',
          word: 'extraordinary',
          phoneticHint: 'Remarkable and far beyond the ordinary',
          imagePaths: ['assets/starter_images/u31b_2.jpg'],
        ),
        VocabWord(
          id: 'w-31b-14',
          word: 'publish',
          phoneticHint: 'Print and share scientific papers (over 300 in his lifetime)',
          imagePaths: ['assets/starter_images/u31b_2.jpg'],
        ),
        VocabWord(
          id: 'w-31b-15',
          word: 'Nobel Prize',
          phoneticHint: 'Award Einstein received in 1921 for physics',
          imagePaths: ['assets/starter_images/u31b_2.jpg'],
        ),
        VocabWord(
          id: 'w-31b-16',
          word: 'subject question',
          phoneticHint: 'Question asking for the subject of the answer (Who discovered...?)',
          imagePaths: ['assets/starter_images/unit31b_cover.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 32 VOCABULARY CATEGORIES
    // =========================================================================
    VocabCategory(
      id: 'cat-32-health-science',
      name: '32: Health, Tech & Science Words',
      bookName: 'Unit 32',
      description:
          'Unit 32 (Page 175, Activity 1): Ten review vocabulary words from Units 27–31.',
      coverImagePath: 'assets/starter_images/u32_1.jpg',
      accessCode: '3201',
      words: [
        VocabWord(
          id: 'w-32-1',
          word: 'inventor',
          phoneticHint: 'A person who creates something new and original',
          imagePaths: ['assets/starter_images/u32_1.jpg'],
        ),
        VocabWord(
          id: 'w-32-2',
          word: 'carbohydrates',
          phoneticHint: 'Used to get energy and improve the brain',
          imagePaths: ['assets/starter_images/u32_1.jpg'],
        ),
        VocabWord(
          id: 'w-32-3',
          word: 'proteins',
          phoneticHint: 'Used to repair damage and build muscles',
          imagePaths: ['assets/starter_images/u32_1.jpg'],
        ),
        VocabWord(
          id: 'w-32-4',
          word: 'weight training',
          phoneticHint: 'An exercise to build muscles',
          imagePaths: ['assets/starter_images/u32_1.jpg'],
        ),
        VocabWord(
          id: 'w-32-5',
          word: 'laboratory',
          phoneticHint: 'A place where scientists work',
          imagePaths: ['assets/starter_images/u32_1.jpg'],
        ),
        VocabWord(
          id: 'w-32-6',
          word: 'unhealthy',
          phoneticHint: 'Happens to the body when someone eats or drinks bad things a lot',
          imagePaths: ['assets/starter_images/u32_1.jpg'],
        ),
        VocabWord(
          id: 'w-32-7',
          word: 'programmer',
          phoneticHint: 'A person who writes programs for computers',
          imagePaths: ['assets/starter_images/u32_1.jpg'],
        ),
        VocabWord(
          id: 'w-32-8',
          word: 'infection',
          phoneticHint: 'When something new enters the body and damages it',
          imagePaths: ['assets/starter_images/u32_1.jpg'],
        ),
        VocabWord(
          id: 'w-32-9',
          word: 'cardio',
          phoneticHint: 'Exercise like running that helps a person become fitter',
          imagePaths: ['assets/starter_images/u32_1.jpg'],
        ),
        VocabWord(
          id: 'w-32-10',
          word: 'investigation',
          phoneticHint: 'An action to find the truth about something or someone',
          imagePaths: ['assets/starter_images/u32_1.jpg'],
        ),
      ],
    ),
    VocabCategory(
      id: 'cat-32-suffixes-flight',
      name: '32: Suffixes & Flight History',
      bookName: 'Unit 32',
      description:
          'Unit 32 (Pages 176–178, 193, 196): -or/-er/-ion nouns and the Wright brothers\' aircraft.',
      coverImagePath: 'assets/starter_images/u32_2.jpg',
      accessCode: '3202',
      words: [
        VocabWord(
          id: 'w-32-11',
          word: 'explorer',
          phoneticHint: 'Noun from explore (verb + -er, drop final -e)',
          imagePaths: ['assets/starter_images/u32_2.jpg'],
        ),
        VocabWord(
          id: 'w-32-12',
          word: 'producer',
          phoneticHint: 'Noun from produce (also production)',
          imagePaths: ['assets/starter_images/u32_2.jpg'],
        ),
        VocabWord(
          id: 'w-32-13',
          word: 'director',
          phoneticHint: 'Noun from direct (also direction)',
          imagePaths: ['assets/starter_images/u32_2.jpg'],
        ),
        VocabWord(
          id: 'w-32-14',
          word: 'painter',
          phoneticHint: 'Noun from paint (Leonardo da Vinci painted the Mona Lisa)',
          imagePaths: ['assets/starter_images/u32_2.jpg'],
        ),
        VocabWord(
          id: 'w-32-15',
          word: 'creator',
          phoneticHint: 'Noun from create (also creation)',
          imagePaths: ['assets/starter_images/u32_2.jpg'],
        ),
        VocabWord(
          id: 'w-32-16',
          word: 'glider',
          phoneticHint: 'Winged aircraft flown by German engineer Otto Lilienthal',
          imagePaths: ['assets/starter_images/unit32_cover.jpg'],
        ),
        VocabWord(
          id: 'w-32-17',
          word: 'aircraft',
          phoneticHint: 'Flying machine tested by the Wright brothers at Kitty Hawk',
          imagePaths: ['assets/starter_images/unit32_cover.jpg'],
        ),
        VocabWord(
          id: 'w-32-18',
          word: 'emoji',
          phoneticHint: 'Created by Shigetaka Kurita in 1999',
          imagePaths: ['assets/starter_images/u32_2.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 33 VOCABULARY CATEGORIES
    // =========================================================================
    VocabCategory(
      id: 'cat-33-animals-lifecycles',
      name: '33: Animals & Life Cycles',
      bookName: 'Unit 33',
      description:
          'Unit 33 (Pages 181–182): Scrambled animals and beetle, frog, and butterfly life cycle stages.',
      coverImagePath: 'assets/starter_images/u33_1.jpg',
      accessCode: '3301',
      words: [
        VocabWord(
          id: 'w-33-1',
          word: 'alligator',
          phoneticHint: 'Large reptile (scrambled: igaatllor)',
          imagePaths: ['assets/starter_images/u33_1.jpg'],
        ),
        VocabWord(
          id: 'w-33-2',
          word: 'hippopotamus',
          phoneticHint: 'Big grey animal living in Africa (scrambled: ppsiuoomtaph)',
          imagePaths: ['assets/starter_images/u33_1.jpg'],
        ),
        VocabWord(
          id: 'w-33-3',
          word: 'scorpion',
          phoneticHint: 'Small animal with a sting (scrambled: roosncpi)',
          imagePaths: ['assets/starter_images/u33_1.jpg'],
        ),
        VocabWord(
          id: 'w-33-4',
          word: 'cockroach',
          phoneticHint: 'Common brown insect (scrambled: ahcoocckr)',
          imagePaths: ['assets/starter_images/u33_1.jpg'],
        ),
        VocabWord(
          id: 'w-33-5',
          word: 'frogspawn',
          phoneticHint: 'Lots of frog eggs stuck together in water',
          imagePaths: ['assets/starter_images/u33_1.jpg'],
        ),
        VocabWord(
          id: 'w-33-6',
          word: 'tadpole',
          phoneticHint: 'Young frog stage born from frogspawn',
          imagePaths: ['assets/starter_images/u33_1.jpg'],
        ),
        VocabWord(
          id: 'w-33-7',
          word: 'froglet',
          phoneticHint: 'Baby frog stage after tadpole with legs',
          imagePaths: ['assets/starter_images/u33_1.jpg'],
        ),
        VocabWord(
          id: 'w-33-8',
          word: 'caterpillar',
          phoneticHint: 'Insect hatched from butterfly eggs before becoming a pupa',
          imagePaths: ['assets/starter_images/u33_1.jpg'],
        ),
        VocabWord(
          id: 'w-33-9',
          word: 'larva',
          phoneticHint: 'Stage born from beetle eggs before turning into a pupa',
          imagePaths: ['assets/starter_images/u33_1.jpg'],
        ),
        VocabWord(
          id: 'w-33-10',
          word: 'pupa',
          phoneticHint: 'Stage between larva/caterpillar and adult beetle or butterfly',
          imagePaths: ['assets/starter_images/u33_1.jpg'],
        ),
      ],
    ),
    VocabCategory(
      id: 'cat-33-rules-feelings',
      name: '33: School Rules & Headlines',
      bookName: 'Unit 33',
      description:
          'Unit 33 (Pages 179–182): School rules vocabulary and -ing/-ed headline reactions.',
      coverImagePath: 'assets/starter_images/u33_2.jpg',
      accessCode: '3302',
      words: [
        VocabWord(
          id: 'w-33-11',
          word: 'uniform',
          phoneticHint: 'School clothes that students must wear at school',
          imagePaths: ['assets/starter_images/u33_2.jpg'],
        ),
        VocabWord(
          id: 'w-33-12',
          word: 'crash helmet',
          phoneticHint: 'Protective head gear you must wear when riding a scooter',
          imagePaths: ['assets/starter_images/u33_2.jpg'],
        ),
        VocabWord(
          id: 'w-33-13',
          word: 'jewellery',
          phoneticHint: 'Rings or necklaces students mustn\'t wear in class',
          imagePaths: ['assets/starter_images/u33_2.jpg'],
        ),
        VocabWord(
          id: 'w-33-14',
          word: 'worrying',
          phoneticHint: '-ing adjective describing a bad news situation (tornado/tsunami)',
          imagePaths: ['assets/starter_images/u33_2.jpg'],
        ),
        VocabWord(
          id: 'w-33-15',
          word: 'frightened',
          phoneticHint: '-ed adjective describing how you feel after an earthquake',
          imagePaths: ['assets/starter_images/u33_2.jpg'],
        ),
        VocabWord(
          id: 'w-33-16',
          word: 'encouraging',
          phoneticHint: '-ing adjective for positive Earth Day celebrations',
          imagePaths: ['assets/starter_images/u33_2.jpg'],
        ),
        VocabWord(
          id: 'w-33-17',
          word: 'frustrating',
          phoneticHint: '-ing adjective when only 5% of rubbish gets recycled',
          imagePaths: ['assets/starter_images/u33_2.jpg'],
        ),
        VocabWord(
          id: 'w-33-18',
          word: 'fascinating',
          phoneticHint: '-ing adjective for an amazing nature TV show or rescue',
          imagePaths: ['assets/starter_images/unit33_cover.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 34 VOCABULARY CATEGORIES
    // =========================================================================
    VocabCategory(
      id: 'cat-34-monarchy-adventure',
      name: '34: History, Monarchy & Island',
      bookName: 'Unit 34',
      description:
          'Unit 34 (Pages 183–185): Monarchy dialogue, landmarks, and island survival items.',
      coverImagePath: 'assets/starter_images/u34_1.jpg',
      accessCode: '3401',
      words: [
        VocabWord(
          id: 'w-34-1',
          word: 'civilisation',
          phoneticHint: 'Activity 1 word puzzle source (tin, salt, civil, ants, sail)',
          imagePaths: ['assets/starter_images/u34_1.jpg'],
        ),
        VocabWord(
          id: 'w-34-2',
          word: 'monarchy',
          phoneticHint: 'System of kings and queens (British, Cambodian, Swedish)',
          imagePaths: ['assets/starter_images/u34_1.jpg'],
        ),
        VocabWord(
          id: 'w-34-3',
          word: 'monarch',
          phoneticHint: 'A king or queen (pronounced with /k/, odd one out vs church)',
          imagePaths: ['assets/starter_images/u34_1.jpg'],
        ),
        VocabWord(
          id: 'w-34-4',
          word: 'search and rescue',
          phoneticHint: 'Prince William worked as a search and rescue pilot for the military',
          imagePaths: ['assets/starter_images/u34_1.jpg'],
        ),
        VocabWord(
          id: 'w-34-5',
          word: 'saxophone',
          phoneticHint: 'Musical instrument played by King Sihanouk',
          imagePaths: ['assets/starter_images/u34_1.jpg'],
        ),
        VocabWord(
          id: 'w-34-6',
          word: 'Independence Monument',
          phoneticHint: 'Important local monument in Cambodia built in 1958',
          imagePaths: ['assets/starter_images/unit34_cover.jpg'],
        ),
        VocabWord(
          id: 'w-34-7',
          word: 'matches',
          phoneticHint: 'Island survival item useful for making a fire',
          imagePaths: ['assets/starter_images/u34_1.jpg'],
        ),
        VocabWord(
          id: 'w-34-8',
          word: 'glaciers',
          phoneticHint: 'Huge slow-moving ice masses (Activity 8: Do you have any idea how big glaciers can be?)',
          imagePaths: ['assets/starter_images/u34_1.jpg'],
        ),
      ],
    ),
    VocabCategory(
      id: 'cat-34-grammar-pronunciation',
      name: '34: Grammar & Pronunciation',
      bookName: 'Unit 34',
      description:
          'Unit 34 (Pages 183–186): Error-correction words and odd-one-out pronunciation items.',
      coverImagePath: 'assets/starter_images/u34_2.jpg',
      accessCode: '3402',
      words: [
        VocabWord(
          id: 'w-34-9',
          word: 'decision',
          phoneticHint: 'Noun form needed in Act 6 #5: "Roy\'s decision to eat healthy food..."',
          imagePaths: ['assets/starter_images/u34_2.jpg'],
        ),
        VocabWord(
          id: 'w-34-10',
          word: 'inventor',
          phoneticHint: 'Noun needed in Act 6 #4: "...developed by a German inventor in 1885"',
          imagePaths: ['assets/starter_images/u34_2.jpg'],
        ),
        VocabWord(
          id: 'w-34-11',
          word: 'era',
          phoneticHint: 'Period of history (odd vowel sound vs empire, tent, legend)',
          imagePaths: ['assets/starter_images/u34_2.jpg'],
        ),
        VocabWord(
          id: 'w-34-12',
          word: 'empire',
          phoneticHint: 'Large group of countries ruled by one power (starts with /e/)',
          imagePaths: ['assets/starter_images/u34_2.jpg'],
        ),
        VocabWord(
          id: 'w-34-13',
          word: 'headache',
          phoneticHint: 'Pain in the head (ch = /k/, odd one out vs chocolate, chance, children)',
          imagePaths: ['assets/starter_images/u34_2.jpg'],
        ),
        VocabWord(
          id: 'w-34-14',
          word: 'butterfly',
          phoneticHint: 'Ends in /aɪ/ (odd one out vs memory, discovery, money)',
          imagePaths: ['assets/starter_images/u34_2.jpg'],
        ),
        VocabWord(
          id: 'w-34-15',
          word: 'remembered',
          phoneticHint: 'Ends in /d/ sound (odd one out vs packed, searched, spent)',
          imagePaths: ['assets/starter_images/u34_2.jpg'],
        ),
        VocabWord(
          id: 'w-34-16',
          word: 'promise',
          phoneticHint: 'Starts with /s/ sound in middle/end? No—pronounced with /s/, odd one out vs shoes, ocean, glaciers (/ʃ/)',
          imagePaths: ['assets/starter_images/unit34_cover.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 35 VOCABULARY CATEGORIES
    // =========================================================================
    VocabCategory(
      id: 'cat-35-cambodia-culture',
      name: '35: Exchange Trip & Customs',
      bookName: 'Unit 35',
      description:
          'Unit 35 (Pages 187–188): Paul\'s Pchum Ben visit to Cambodia and cultural customs.',
      coverImagePath: 'assets/starter_images/u35_1.jpg',
      accessCode: '3501',
      words: [
        VocabWord(
          id: 'w-35-1',
          word: 'exchange program',
          phoneticHint: 'School visit where students live in another country',
          imagePaths: ['assets/starter_images/u35_1.jpg'],
        ),
        VocabWord(
          id: 'w-35-2',
          word: 'host family',
          phoneticHint: 'Local family that welcomes an exchange student into their home',
          imagePaths: ['assets/starter_images/u35_1.jpg'],
        ),
        VocabWord(
          id: 'w-35-3',
          word: 'Pchum Ben',
          phoneticHint: 'Cambodian national celebration when families visit pagodas',
          imagePaths: ['assets/starter_images/u35_1.jpg'],
        ),
        VocabWord(
          id: 'w-35-4',
          word: 'pagoda',
          phoneticHint: 'Sacred Buddhist temple where visitors wear proper clothes and no hat',
          imagePaths: ['assets/starter_images/u35_1.jpg'],
        ),
        VocabWord(
          id: 'w-35-5',
          word: 'customs',
          phoneticHint: 'Traditional ways of behaving in a country or culture',
          imagePaths: ['assets/starter_images/u35_1.jpg'],
        ),
        VocabWord(
          id: 'w-35-6',
          word: 'appropriate',
          phoneticHint: 'Proper and respectful for a place like a pagoda or Royal Palace',
          imagePaths: ['assets/starter_images/u35_1.jpg'],
        ),
        VocabWord(
          id: 'w-35-7',
          word: 'handshake',
          phoneticHint: 'Greeting elders with a handshake is not traditional in Cambodia',
          imagePaths: ['assets/starter_images/u35_1.jpg'],
        ),
        VocabWord(
          id: 'w-35-8',
          word: 'interactive',
          phoneticHint: 'Involving active communication (Daro likes English classes to be interactive)',
          imagePaths: ['assets/starter_images/unit35_cover.jpg'],
        ),
      ],
    ),
    VocabCategory(
      id: 'cat-35-world-history',
      name: '35: Places & Passive History',
      bookName: 'Unit 35',
      description:
          'Unit 35 (Pages 189–190): Greenland, Iceland, Singapore comparisons and historical inventions.',
      coverImagePath: 'assets/starter_images/u35_2.jpg',
      accessCode: '3502',
      words: [
        VocabWord(
          id: 'w-35-9',
          word: 'Greenland',
          phoneticHint: 'Largest of the three (2.166M km²), snowy and cold (-10°C), <60,000 people',
          imagePaths: ['assets/starter_images/u35_2.jpg'],
        ),
        VocabWord(
          id: 'w-35-10',
          word: 'Iceland',
          phoneticHint: 'European island (103,000 km², ~357,050 people), mild 13–25°C summers',
          imagePaths: ['assets/starter_images/u35_2.jpg'],
        ),
        VocabWord(
          id: 'w-35-11',
          word: 'Singapore',
          phoneticHint: 'Smallest area (719 km²) but largest population (~5.61M), hot 31–33°C',
          imagePaths: ['assets/starter_images/u35_2.jpg'],
        ),
        VocabWord(
          id: 'w-35-12',
          word: 'population',
          phoneticHint: 'Number of people living in a country (5.61M in Singapore)',
          imagePaths: ['assets/starter_images/u35_2.jpg'],
        ),
        VocabWord(
          id: 'w-35-13',
          word: 'Colosseum',
          phoneticHint: 'Famous site in Italy visited by over 4 million tourists every year',
          imagePaths: ['assets/starter_images/u35_2.jpg'],
        ),
        VocabWord(
          id: 'w-35-14',
          word: 'Eiffel Tower',
          phoneticHint: 'Paris landmark named after Gustave Eiffel',
          imagePaths: ['assets/starter_images/u35_2.jpg'],
        ),
        VocabWord(
          id: 'w-35-15',
          word: 'mobile phone',
          phoneticHint: 'First call made by Martin Cooper in 1973 in New York City',
          imagePaths: ['assets/starter_images/u35_2.jpg'],
        ),
        VocabWord(
          id: 'w-35-16',
          word: 'video game console',
          phoneticHint: 'First developed by a German-American game developer in the 1960s',
          imagePaths: ['assets/starter_images/unit35_cover.jpg'],
        ),
      ],
    ),
  ],
  games: [
    // =========================================================================
    // UNIT 31A GAMES
    // =========================================================================
    const UnitGameDefinition(
      id: 'game_31a_1',
      unitId: '31A',
      gameNumber: 1,
      title: 'Game 31A-1: Object Question vs Subject Question Sorter',
      pdfReference: 'Unit 31A • Book Pages 170–171, Look Box & Activity 5',
      description:
          'Sort Unit 31A questions into Object Questions (ask for the object) or Subject Questions (ask for the subject)!',
      icon: Icons.view_column_rounded,
      cardColor: Color(0xFFEFF6FF),
    ),
    const UnitGameDefinition(
      id: 'game_31a_2',
      unitId: '31A',
      gameNumber: 2,
      title: 'Game 31A-2: General Knowledge & Penicillin Detective',
      pdfReference: 'Unit 31A • Book Pages 169–170, Activities 1 & 2',
      description:
          'Judge True/False world facts and solve vocabulary and reading clues from Lynn\'s Penicillin poster!',
      icon: Icons.biotech_rounded,
      cardColor: Color(0xFFF0FDF4),
    ),
    const UnitGameDefinition(
      id: 'game_31a_3',
      unitId: '31A',
      gameNumber: 3,
      title: 'Game 31A-3: Object Questions Builder',
      pdfReference: 'Unit 31A • Grammar Extension',
      description:
          'Build brand-new object questions and identify sentence objects!',
      icon: Icons.build_rounded,
      cardColor: Color(0xFFFEF3C7),
    ),
    const UnitGameDefinition(
      id: 'game_31a_4',
      unitId: '31A',
      gameNumber: 4,
      title: 'Game 31A-4: Science & Discovery Scramble',
      pdfReference: 'Unit 31A • Vocabulary Extension',
      description:
          'Unscramble 10 new science, health, and world-knowledge words!',
      icon: Icons.spellcheck_rounded,
      cardColor: Color(0xFFFAF5FF),
    ),
    const UnitGameDefinition(
      id: 'game_31a_5',
      unitId: '31A',
      gameNumber: 5,
      title: 'Game 31A-5: Read-Along Voice Accuracy (Lynn\'s Penicillin Poster)',
      pdfReference: 'Unit 31A • Book Pages 169–170, Activity 2A (2 Passages)',
      description:
          'Read Lynn\'s full Penicillin poster aloud to test your pronunciation and accuracy!',
      icon: Icons.record_voice_over_rounded,
      cardColor: Color(0xFFFFF1F2),
    ),

    // =========================================================================
    // UNIT 31B GAMES
    // =========================================================================
    const UnitGameDefinition(
      id: 'game_31b_1',
      unitId: '31B',
      gameNumber: 1,
      title: 'Game 31B-1: Subject vs Object Question Sorter',
      pdfReference: 'Unit 31B • Book Pages 172–174, 193 & 196',
      description:
          'Sort questions from the Quiz Bowl, Activity 4 table, and Einstein info-gap into Subject or Object questions!',
      icon: Icons.view_column_rounded,
      cardColor: Color(0xFFEFF6FF),
    ),
    const UnitGameDefinition(
      id: 'game_31b_2',
      unitId: '31B',
      gameNumber: 2,
      title: 'Game 31B-2: School Quiz Bowl & Einstein Info-Gap Detective',
      pdfReference: 'Unit 31B • Book Pages 172, 174, 193 & 196, Activities 2 & 5',
      description:
          'Answer Science, Geography, and Discovery competition questions plus Student A & B Albert Einstein info-gap clues!',
      icon: Icons.emoji_events_rounded,
      cardColor: Color(0xFFF0FDF4),
    ),
    const UnitGameDefinition(
      id: 'game_31b_3',
      unitId: '31B',
      gameNumber: 3,
      title: 'Game 31B-3: Subject & Object Question Builder',
      pdfReference: 'Unit 31B • Grammar Extension',
      description:
          'Build brand-new subject and object questions from fresh world facts!',
      icon: Icons.build_rounded,
      cardColor: Color(0xFFFEF3C7),
    ),
    const UnitGameDefinition(
      id: 'game_31b_4',
      unitId: '31B',
      gameNumber: 4,
      title: 'Game 31B-4: Quiz & Biography Word Scramble',
      pdfReference: 'Unit 31B • Vocabulary Extension',
      description:
          'Unscramble 8 new words about astronomy, biographies, and competitions!',
      icon: Icons.spellcheck_rounded,
      cardColor: Color(0xFFFAF5FF),
    ),
    const UnitGameDefinition(
      id: 'game_31b_5',
      unitId: '31B',
      gameNumber: 5,
      title: 'Game 31B-5: Read-Along Voice Accuracy (Quiz & Einstein)',
      pdfReference: 'Unit 31B • Book Pages 172, 174, 193 & 196 (2 Passages)',
      description:
          'Read the school competition highlights and full Albert Einstein Student A + B biography aloud!',
      icon: Icons.record_voice_over_rounded,
      cardColor: Color(0xFFFFF1F2),
    ),

    // =========================================================================
    // UNIT 32 GAMES
    // =========================================================================
    const UnitGameDefinition(
      id: 'game_32_1',
      unitId: '32',
      gameNumber: 1,
      title: 'Game 32-1: Do vs Make Collocation Sorter',
      pdfReference: 'Unit 32 • Book Page 176, Activity 4A',
      description:
          'Sort all 10 everyday phrases from Activity 4 into DO or MAKE!',
      icon: Icons.view_column_rounded,
      cardColor: Color(0xFFEFF6FF),
    ),
    const UnitGameDefinition(
      id: 'game_32_2',
      unitId: '32',
      gameNumber: 2,
      title: 'Game 32-2: Review Units 27–31 & Gym Tags Detective',
      pdfReference: 'Unit 32 • Book Pages 175–178, Activities 1, 3, 5 & 9',
      description:
          'Match Unit 32 definitions, fix Liya\'s gym tag questions, and beat the Race Against Time!',
      icon: Icons.fitness_center_rounded,
      cardColor: Color(0xFFF0FDF4),
    ),
    const UnitGameDefinition(
      id: 'game_32_3',
      unitId: '32',
      gameNumber: 3,
      title: 'Game 32-3: Passive, Relative & Past Builder',
      pdfReference: 'Unit 32 • Grammar Extension',
      description:
          'Build brand-new passive sentences, relative clauses, and past simple/continuous stories!',
      icon: Icons.flight_takeoff_rounded,
      cardColor: Color(0xFFFEF3C7),
    ),
    const UnitGameDefinition(
      id: 'game_32_4',
      unitId: '32',
      gameNumber: 4,
      title: 'Game 32-4: Fitness, Tech & Suffix Scramble',
      pdfReference: 'Unit 32 • Vocabulary Extension',
      description:
          'Unscramble 10 new fitness, technology, and -er/-or/-ion words!',
      icon: Icons.spellcheck_rounded,
      cardColor: Color(0xFFFAF5FF),
    ),
    const UnitGameDefinition(
      id: 'game_32_5',
      unitId: '32',
      gameNumber: 5,
      title: 'Game 32-5: Read-Along Voice Accuracy (ABC Gym & Wright Brothers)',
      pdfReference: 'Unit 32 • Book Pages 175, 177, 193 & 196 (2 Passages)',
      description:
          'Read Liya\'s corrected ABC Gym post and the complete Wright brothers flight story aloud!',
      icon: Icons.record_voice_over_rounded,
      cardColor: Color(0xFFFFF1F2),
    ),

    // =========================================================================
    // UNIT 33 GAMES
    // =========================================================================
    const UnitGameDefinition(
      id: 'game_33_1',
      unitId: '33',
      gameNumber: 1,
      title: 'Game 33-1: Can / Can\'t Sorter (Ability, Permission, Request)',
      pdfReference: 'Unit 33 • Book Page 181, Activity 4',
      description:
          'Classify sentences with can and can\'t as Ability (A), Permission (P), or Request (R)!',
      icon: Icons.view_column_rounded,
      cardColor: Color(0xFFEFF6FF),
    ),
    const UnitGameDefinition(
      id: 'game_33_2',
      unitId: '33',
      gameNumber: 2,
      title: 'Game 33-2: Rules, Advice, Life Cycles & Headlines Detective',
      pdfReference: 'Unit 33 • Book Pages 179–182, Activities 2, 3, 6 & 7',
      description:
          'Solve school rules, should advice, beetle/frog/butterfly life cycles, and -ing/-ed headline clues!',
      icon: Icons.pets_rounded,
      cardColor: Color(0xFFF0FDF4),
    ),
    const UnitGameDefinition(
      id: 'game_33_3',
      unitId: '33',
      gameNumber: 3,
      title: 'Game 33-3: Rules, Advice & Reported Speech Builder',
      pdfReference: 'Unit 33 • Grammar Extension',
      description:
          'Build brand-new questions, rules, advice, and reported speech!',
      icon: Icons.build_rounded,
      cardColor: Color(0xFFFEF3C7),
    ),
    const UnitGameDefinition(
      id: 'game_33_4',
      unitId: '33',
      gameNumber: 4,
      title: 'Game 33-4: Wildlife & Feelings Word Scramble',
      pdfReference: 'Unit 33 • Vocabulary Extension',
      description:
          'Unscramble 10 new wildlife, environment, and feelings words!',
      icon: Icons.spellcheck_rounded,
      cardColor: Color(0xFFFAF5FF),
    ),
    const UnitGameDefinition(
      id: 'game_33_5',
      unitId: '33',
      gameNumber: 5,
      title: 'Game 33-5: Read-Along Voice Accuracy (Life Cycles & News)',
      pdfReference: 'Unit 33 • Book Pages 181–182, Activities 6 & 8 (2 Passages)',
      description:
          'Read the beetle, frog & butterfly life cycles and Activity 8 reported news aloud!',
      icon: Icons.record_voice_over_rounded,
      cardColor: Color(0xFFFFF1F2),
    ),

    // =========================================================================
    // UNIT 34 GAMES
    // =========================================================================
    const UnitGameDefinition(
      id: 'game_34_1',
      unitId: '34',
      gameNumber: 1,
      title: 'Game 34-1: Present Perfect vs Past Simple vs Past Continuous Sorter',
      pdfReference: 'Unit 34 • Book Pages 185–186, Activities 5 & 6',
      description:
          'Sort sentences from Lina & Tony\'s monarchy dialogue and error correction into the right tense!',
      icon: Icons.view_column_rounded,
      cardColor: Color(0xFFEFF6FF),
    ),
    const UnitGameDefinition(
      id: 'game_34_2',
      unitId: '34',
      gameNumber: 2,
      title: 'Game 34-2: Tags, Monarchy & Odd-One-Out Detective',
      pdfReference: 'Unit 34 • Book Pages 183–186, Activities 3, 4, 5 & 7',
      description:
          'Match question tags, pick desert island survival items, and spot odd-one-out pronunciations!',
      icon: Icons.castle_rounded,
      cardColor: Color(0xFFF0FDF4),
    ),
    const UnitGameDefinition(
      id: 'game_34_3',
      unitId: '34',
      gameNumber: 3,
      title: 'Game 34-3: Relative Clauses, Tags & Indirect Qs',
      pdfReference: 'Unit 34 • Grammar Extension',
      description:
          'Build brand-new relative clauses, error fixes, tags, and indirect questions!',
      icon: Icons.build_rounded,
      cardColor: Color(0xFFFEF3C7),
    ),
    const UnitGameDefinition(
      id: 'game_34_4',
      unitId: '34',
      gameNumber: 4,
      title: 'Game 34-4: History, Survival & Sounds Scramble',
      pdfReference: 'Unit 34 • Vocabulary Extension',
      description:
          'Unscramble 10 new history, survival, and pronunciation-pattern words!',
      icon: Icons.spellcheck_rounded,
      cardColor: Color(0xFFFAF5FF),
    ),
    const UnitGameDefinition(
      id: 'game_34_5',
      unitId: '34',
      gameNumber: 5,
      title: 'Game 34-5: Read-Along Voice Accuracy (Monarchy & Island Bottle)',
      pdfReference: 'Unit 34 • Book Pages 183–185, Activities 3 & 5 (2 Passages)',
      description:
          'Read Lina & Tony\'s monarchy dialogue and the 100-year-old bottle island adventure aloud!',
      icon: Icons.record_voice_over_rounded,
      cardColor: Color(0xFFFFF1F2),
    ),

    // =========================================================================
    // UNIT 35 GAMES
    // =========================================================================
    const UnitGameDefinition(
      id: 'game_35_1',
      unitId: '35',
      gameNumber: 1,
      title: 'Game 35-1: Present Simple (Facts) vs Past Simple (Paul\'s Trip) Sorter',
      pdfReference: 'Unit 35 • Book Pages 187–188, Activity 3A',
      description:
          'Sort Paul\'s statements into General Facts/Habits (Present Simple) or Pchum Ben Trip Events (Past Simple)!',
      icon: Icons.view_column_rounded,
      cardColor: Color(0xFFEFF6FF),
    ),
    const UnitGameDefinition(
      id: 'game_35_2',
      unitId: '35',
      gameNumber: 2,
      title: 'Game 35-2: Pchum Ben, World Comparisons & Passive Detective',
      pdfReference: 'Unit 35 • Book Pages 187–190, Activities 3, 4, 5 & 7',
      description:
          'Check Paul\'s Pchum Ben verb gaps, compare Greenland, Iceland & Singapore, and spot passive facts!',
      icon: Icons.public_rounded,
      cardColor: Color(0xFFF0FDF4),
    ),
    const UnitGameDefinition(
      id: 'game_35_3',
      unitId: '35',
      gameNumber: 3,
      title: 'Game 35-3: Will Offers, Comparisons & Passive',
      pdfReference: 'Unit 35 • Grammar Extension',
      description:
          'Build brand-new will offers, comparisons, passive facts, and reported speech!',
      icon: Icons.build_rounded,
      cardColor: Color(0xFFFEF3C7),
    ),
    const UnitGameDefinition(
      id: 'game_35_4',
      unitId: '35',
      gameNumber: 4,
      title: 'Game 35-4: Culture, Geography & History Scramble',
      pdfReference: 'Unit 35 • Vocabulary Extension',
      description:
          'Unscramble 10 new culture, travel, geography, and history words!',
      icon: Icons.spellcheck_rounded,
      cardColor: Color(0xFFFAF5FF),
    ),
    const UnitGameDefinition(
      id: 'game_35_5',
      unitId: '35',
      gameNumber: 5,
      title: 'Game 35-5: Read-Along Voice Accuracy (Pchum Ben & World Places)',
      pdfReference: 'Unit 35 • Book Pages 187–189, Activities 3A & 5 (2 Passages)',
      description:
          'Read Paul\'s Pchum Ben story and the Greenland, Iceland & Singapore comparison aloud!',
      icon: Icons.record_voice_over_rounded,
      cardColor: Color(0xFFFFF1F2),
    ),
  ],
  gameSpecsById: {
    // =========================================================================
    // UNIT 31A GAME SPECS
    // =========================================================================
    'game_31a_1': const SorterGameSpec(
      title: 'Object Question vs Subject Question Sorter',
      subtitle: 'Unit 31A • Book Pages 170–171 (Look Box & Activity 5)',
      instructions:
          'Sort each question into Object Question (asks for the object of the answer) or Subject Question (asks for the subject of the answer).',
      completionTitle: 'Object & Subject Questions Sorted!',
      completionSubtitle:
          'You classified all 10 Unit 31A questions accurately!',
      autoSpeakOnShow: true,
      categories: [
        SorterCategory(
          id: 'object_q',
          label: 'Object Question',
          colorHex: '#2563EB',
          iconName: 'target',
        ),
        SorterCategory(
          id: 'subject_q',
          label: 'Subject Question',
          colorHex: '#10B981',
          iconName: 'person',
        ),
      ],
      items: [
        SorterItem(
          text: 'Where did Dr. Fleming go for holiday with his family in 1928?',
          hint: 'Activity 5 #2: Answer is "He went to the seaside." (asks for object/place).',
          correctCategoryId: 'object_q',
        ),
        SorterItem(
          text: 'What does penicillin do?',
          hint: 'Activity 5 #3: Answer is "Penicillin kills bacteria."',
          correctCategoryId: 'object_q',
        ),
        SorterItem(
          text: 'What is a baby cow called?',
          hint: 'Activity 5 #5: Answer is "A baby cow is called a calf."',
          correctCategoryId: 'object_q',
        ),
        SorterItem(
          text: 'What does penicillin do to bacteria?',
          hint: 'Look Box p.170: Answer "The penicillin destroys the bacteria." -> object: the bacteria.',
          correctCategoryId: 'object_q',
        ),
        SorterItem(
          text: 'How many legs does a spider have?',
          hint: 'Look Box p.170: Answer "A spider has eight legs." -> object: eight legs.',
          correctCategoryId: 'object_q',
        ),
        SorterItem(
          text: 'What can trained dogs smell?',
          hint: 'Activity 6B: Answer "Trained dogs can smell bombs." -> object: bombs.',
          correctCategoryId: 'object_q',
        ),
        SorterItem(
          text: 'Who discovered penicillin?',
          hint: 'Activity 5 #1: Answer "Dr. Fleming discovered penicillin." -> asks for the subject!',
          correctCategoryId: 'subject_q',
        ),
        SorterItem(
          text: 'Which animal runs the fastest?',
          hint: 'Activity 5 #4: Answer "The cheetah runs the fastest." -> asks for the subject!',
          correctCategoryId: 'subject_q',
        ),
        SorterItem(
          text: 'Who invented Microsoft?',
          hint: 'Activity 5 #6: Answer "Bill Gates invented Microsoft." -> asks for the subject!',
          correctCategoryId: 'subject_q',
        ),
        SorterItem(
          text: 'Which mountain is the tallest mountain on earth?',
          hint: 'Activity 5 #7: Answer "Mount Everest is the tallest mountain on earth." -> asks for the subject!',
          correctCategoryId: 'subject_q',
        ),
      ],
    ),
    'game_31a_2': const QuizDetectiveGameSpec(
      title: 'General Knowledge & Penicillin Detective',
      subtitle: 'Unit 31A • Book Pages 169–170 (Activities 1 & 2)',
      instructions:
          'Use the Activity 1 quiz and Lynn\'s Penicillin poster to solve all 10 detective clues!',
      completionTitle: 'Unit 31A Detective Complete!',
      completionSubtitle:
          'You mastered all general knowledge facts and penicillin clues!',
      referenceBannerText:
          'Activity 1 True items: #1 (octopus), #5 (Sahara), #6 (cub). False items corrected: camel (<2-3 weeks), Hawaii (Pacific Ocean), longest river (Nile).',
      items: [
        QuizDetectiveItem(
          clueText: 'Activity 1A #2: "A camel can live without water for 30 days in very hot summer days."',
          question: 'Is this statement true or false, and what is the correct fact?',
          choices: [
            'False — a camel can live without water for less than 2 or 3 weeks in very hot summer days',
            'True — a camel can easily go 30 days in hot summer days',
            'False — a camel needs water every single hour',
            'True — only baby camels need water',
          ],
          correctIndex: 0,
          explanation: 'TG p.169: False. Correct answer: A camel can live without water less than 2 or 3 weeks in very hot summer days.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 1A #3 & #4: World Geography Quiz',
          question: 'Which correction makes BOTH #3 (Hawaii) and #4 (longest river) true?',
          choices: [
            'Hawaii is located in the Pacific Ocean; the longest river in the world is the Nile River',
            'Hawaii is in the Indian Ocean; the longest river is the Mekong River',
            'Hawaii is in the Atlantic Ocean; the longest river is the Amazon River',
            'Hawaii is in Africa; the longest river is the Sahara River',
          ],
          correctIndex: 0,
          explanation: 'TG p.169: Hawaii is located in the Pacific Ocean, and the longest river in the world is the Nile River.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 1A #5 & #6: True Statements',
          question: 'Which two statements from Activity 1A are TRUE?',
          choices: [
            'The Sahara Desert is in Africa, and a baby bear is called a cub',
            'A baby bear is called a calf, and the Sahara is in Asia',
            'An octopus has six arms, and Hawaii is in the Indian Ocean',
            'The Mekong is the longest river, and camels go 30 days without water',
          ],
          correctIndex: 0,
          explanation: 'Activity 1A #1 (octopus has 8 arms), #5 (Sahara Desert is in Africa), and #6 (baby bear is a cub) are true!',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2A #1: Meaning clue from Lynn\'s Penicillin poster',
          question: 'Which word on the poster means "a room or a place that is used for research or scientific experiments"?',
          choices: [
            'laboratory',
            'investigation',
            'mould',
            'infection',
          ],
          correctIndex: 0,
          explanation: 'Activity 2A #1 (TG p.169): laboratory.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2A #2 & #3: Meaning clues from the poster',
          question: 'Which pair matches "a type of fungi which is neither a plant nor an animal" and "a study to examine something"?',
          choices: [
            'mould & investigation',
            'bacteria & accidental',
            'impressed & infection',
            'laboratory & penicillin',
          ],
          correctIndex: 0,
          explanation: 'Activity 2A #2 = mould; #3 = investigation.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2A #4, #5 & #6: Meaning clues',
          question: 'Which word means "happening by chance without planning in advance"?',
          choices: [
            'accidental',
            'impressed',
            'infection',
            'destroys',
          ],
          correctIndex: 0,
          explanation: 'Activity 2A #4 = impressed; #5 = infection; #6 = accidental.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2B #1 & #2: Dr. Alexander Fleming in 1928',
          question: 'What was Dr. Fleming\'s laboratory like when he left for holiday to the seaside in 1928?',
          choices: [
            'It was in a big mess filled with old food, dirty tubes, and dishes',
            'It was spotless and empty',
            'It was locked inside Oxford University',
            'It was filled with factories and clean bottles',
          ],
          correctIndex: 0,
          explanation: 'Poster p.169 & TG p.170: His laboratory was in a big mess filled with old food, dirty tubes, and dishes.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2B #3: Looking at the green mould',
          question: 'What did Dr. Fleming discover after investigating the area around the green mould?',
          choices: [
            'He discovered that the mould killed the bacteria',
            'He discovered that bacteria ate the dishes',
            'He discovered a new way to cook food',
            'He discovered that nobody liked holidays',
          ],
          correctIndex: 0,
          explanation: 'Activity 2B #3 (TG p.170): He discovered the mould killed the bacteria.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2B #4 & #5: Ten years later in 1938',
          question: 'Where was German scientist Dr. Chain working, and who did he share the news with?',
          choices: [
            'At Oxford University; he shared it with his Australian friend Dr. Florey',
            'At the seaside; he shared it with Lynn',
            'In a factory; he shared it with Bill Gates',
            'In Africa; he shared it with Dr. Fleming\'s family',
          ],
          correctIndex: 0,
          explanation: 'Activity 2B #4 & #5: Dr. Chain was working at Oxford University and shared the exciting news with Dr. Florey.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2B #6 & #7: Since 1945',
          question: 'How was penicillin made available to many people, and what has it done since 1945?',
          choices: [
            'It was produced in factories and tested for safety, and it has saved millions of lives',
            'It was kept only in one laboratory and never sold',
            'It was grown on old food in schools',
            'It was forgotten until 1999',
          ],
          correctIndex: 0,
          explanation: 'Activity 2B #6 & #7: Penicillin was produced in factories and tested for safety; since 1945 it has saved millions of lives.',
        ),
      ],
    ),
    'game_31a_3': const SentenceBuilderGameSpec(
      title: 'Object Questions Builder',
      subtitle: 'Unit 31A • Grammar Extension',
      instructions:
          'Build brand-new object questions and identify sentence objects using facts!',
      completionTitle: 'extension Builder Complete!',
      completionSubtitle:
          'You mastered fresh object questions!',
      items: [
        SentenceBuilderItem(
          prompt: 'Build the object question for: "Marie Curie discovered radium in 1898."',
          wordTiles: ['What', 'did', 'Marie', 'Curie', 'discover', 'in', '1898?'],
          answerSentence: 'What did Marie Curie discover in 1898?',
          explanation: '"radium" is the object -> use "What did + subject + base verb?".',
        ),
        SentenceBuilderItem(
          prompt: 'Build the object question for: "A honeybee has five eyes."',
          wordTiles: ['How', 'many', 'eyes', 'does', 'a', 'honeybee', 'have?'],
          answerSentence: 'How many eyes does a honeybee have?',
          explanation: '"five eyes" is the object -> "How many eyes does a honeybee have?".',
        ),
        SentenceBuilderItem(
          prompt: 'Build the object question for: "The Amazon River flows through South America."',
          wordTiles: ['Where', 'does', 'the', 'Amazon', 'River', 'flow?'],
          answerSentence: 'Where does the Amazon River flow?',
          explanation: 'Asks for the place -> "Where does the Amazon River flow?".',
        ),
        SentenceBuilderItem(
          prompt: 'Build the object question for: "Doctors use vaccines to prevent serious illnesses."',
          wordTiles: ['Why', 'do', 'doctors', 'use', 'vaccines?'],
          answerSentence: 'Why do doctors use vaccines?',
          explanation: 'Asks for the reason -> "Why do doctors use vaccines?".',
        ),
        SentenceBuilderItem(
          prompt: 'Build the object question for: "Local farmers sell fresh mangoes at the morning market."',
          wordTiles: ['Where', 'do', 'local', 'farmers', 'sell', 'fresh', 'mangoes?'],
          answerSentence: 'Where do local farmers sell fresh mangoes?',
          explanation: '"at the morning market" answers the place question "Where...?".',
        ),
        SentenceBuilderItem(
          prompt: 'Build the object question for: "A telescope helps astronomers study distant stars."',
          wordTiles: ['What', 'does', 'a', 'telescope', 'help', 'astronomers', 'study?'],
          answerSentence: 'What does a telescope help astronomers study?',
          explanation: '"distant stars" is the object -> "What does a telescope help astronomers study?".',
        ),
        SentenceBuilderItem(
          prompt: 'Identify the direct object in: "The school nurse checked every student\'s temperature carefully."',
          choiceOptions: [
            'The school nurse',
            'every student\'s temperature',
            'checked',
            'carefully',
          ],
          correctChoiceIndex: 1,
          answerSentence: 'The school nurse checked every student\'s temperature carefully.',
          explanation: 'The nurse (subject) checked what? "every student\'s temperature" (direct object).',
        ),
        SentenceBuilderItem(
          prompt: 'Identify the direct object in: "The young chemist heated the clear liquid in a glass tube."',
          choiceOptions: [
            'The young chemist',
            'heated',
            'the clear liquid',
            'a glass tube',
          ],
          correctChoiceIndex: 2,
          answerSentence: 'The young chemist heated the clear liquid in a glass tube.',
          explanation: '"the clear liquid" is the direct object of the verb "heated".',
        ),
      ],
    ),
    'game_31a_4': const WordScrambleGameSpec(
      title: 'Science & Discovery Scramble',
      subtitle: 'Unit 31A • Vocabulary Extension',
      instructions:
          'Unscramble 10 new words about science, health, and world geography!',
      completionTitle: 'Vocabulary Extension Master!',
      completionSubtitle:
          'You unscrambled all 10 new science & world words!',
      items: [
        WordScrambleItem(
          targetWord: 'microscope',
          clue: 'Science tool that makes tiny cells or germs look much larger.',
          meaning: 'Magnifying lab instrument',
          imageAsset: 'assets/starter_images/u31a_1.jpg',
          hint: '10 letters: m i c r _ s c _ p e',
        ),
        WordScrambleItem(
          targetWord: 'experiment',
          clue: 'Careful scientific test done to see if an idea works.',
          meaning: 'Scientific test',
          imageAsset: 'assets/starter_images/u31a_1.jpg',
          hint: '10 letters: e x p _ r i m _ n t',
        ),
        WordScrambleItem(
          targetWord: 'vaccine',
          clue: 'Medical shot that helps protect the body before a disease starts.',
          meaning: 'Disease-preventing medicine',
          imageAsset: 'assets/starter_images/u31a_1.jpg',
          hint: '7 letters: v a c _ _ n e',
        ),
        WordScrambleItem(
          targetWord: 'researcher',
          clue: 'Person who studies a subject carefully to discover new facts.',
          meaning: 'Fact-finding scientist',
          imageAsset: 'assets/starter_images/unit31a_cover.jpg',
          hint: '10 letters: r e s _ a r c h _ r',
        ),
        WordScrambleItem(
          targetWord: 'treatment',
          clue: 'Medical care given to a sick patient so they recover.',
          meaning: 'Medical care',
          imageAsset: 'assets/starter_images/u31a_1.jpg',
          hint: '9 letters: t r e _ t m _ n t',
        ),
        WordScrambleItem(
          targetWord: 'symptom',
          clue: 'Sign of illness in the body, such as a cough or high fever.',
          meaning: 'Sign of illness',
          imageAsset: 'assets/starter_images/u31a_1.jpg',
          hint: '7 letters: s y m _ t _ m',
        ),
        WordScrambleItem(
          targetWord: 'habitat',
          clue: 'Natural environment where a plant or wild animal normally lives.',
          meaning: 'Natural animal home',
          imageAsset: 'assets/starter_images/u31a_2.jpg',
          hint: '7 letters: h a b _ t _ t',
        ),
        WordScrambleItem(
          targetWord: 'compass',
          clue: 'Navigation tool whose needle always points north.',
          meaning: 'Direction-finding tool',
          imageAsset: 'assets/starter_images/u31a_2.jpg',
          hint: '7 letters: c o m _ _ s s',
        ),
        WordScrambleItem(
          targetWord: 'continent',
          clue: 'One of the seven huge land areas on Earth, like Asia or Africa.',
          meaning: 'Large landmass',
          imageAsset: 'assets/starter_images/u31a_2.jpg',
          hint: '9 letters: c o n t _ n _ n t',
        ),
        WordScrambleItem(
          targetWord: 'volcano',
          clue: 'Mountain with an opening where hot melted rock can erupt.',
          meaning: 'Erupting mountain',
          imageAsset: 'assets/starter_images/u31a_2.jpg',
          hint: '7 letters: v o l _ _ n o',
        ),
      ],
    ),

    // =========================================================================
    // UNIT 31B GAME SPECS
    // =========================================================================
    'game_31b_1': const SorterGameSpec(
      title: 'Subject vs Object Question Sorter',
      subtitle: 'Unit 31B • Book Pages 172–174, 193 & 196',
      instructions:
          'Sort all 6 questions into Subject Question (asks who/what did it) or Object Question (asks about the object/place/time).',
      completionTitle: 'Subject vs Object Mastered!',
      completionSubtitle:
          'You sorted all 6 Unit 31B questions without a single mistake!',
      autoSpeakOnShow: true,
      categories: [
        SorterCategory(
          id: 'subject_q',
          label: 'Subject Question',
          colorHex: '#10B981',
          iconName: 'person',
        ),
        SorterCategory(
          id: 'object_q',
          label: 'Object Question',
          colorHex: '#2563EB',
          iconName: 'target',
        ),
      ],
      items: [
        SorterItem(
          text: 'Who developed the theory of relativity?',
          hint: 'Activity 2B #1: Answer "Albert Einstein developed..." -> subject question.',
          correctCategoryId: 'subject_q',
        ),
        SorterItem(
          text: 'What can travel faster than sound waves?',
          hint: 'Activity 2B #2: Answer "Light waves can travel..." -> subject question.',
          correctCategoryId: 'subject_q',
        ),
        SorterItem(
          text: 'Which country has the biggest land area?',
          hint: 'Activity 2B #3: Answer "Russia has the biggest land area." -> subject question.',
          correctCategoryId: 'subject_q',
        ),
        SorterItem(
          text: 'What did Chef George Crum invent?',
          hint: 'Activity 4 #1: Answer "Chef George Crum invented potato chips." -> object question.',
          correctCategoryId: 'object_q',
        ),
        SorterItem(
          text: 'When did Albert Einstein receive the Nobel Prize?',
          hint: 'Activity 5A #5: Answer "He received the Nobel Prize in 1921." -> object/time question.',
          correctCategoryId: 'object_q',
        ),
        SorterItem(
          text: 'How many countries in Asia does the Mekong River flow across?',
          hint: 'Activity 4 #3: Answer "...flows across six countries." -> object question.',
          correctCategoryId: 'object_q',
        ),
      ],
    ),
    'game_31b_2': const QuizDetectiveGameSpec(
      title: 'School Quiz Bowl & Einstein Info-Gap Detective',
      subtitle: 'Unit 31B • Book Pages 172, 174, 193 & 196',
      instructions:
          'Answer all 6 school competition questions and fill Albert Einstein\'s missing Student A & B facts!',
      completionTitle: 'Quiz Bowl Champion!',
      completionSubtitle:
          'You solved all 6 Quiz Bowl rounds and the Einstein info-gap!',
      referenceBannerText:
          'Competition Rounds: 1. Science | 2. Geography | 3. Important Discovery. Einstein Info-Gap: SB p.174/193 (Student A) & p.196 (Student B).',
      items: [
        QuizDetectiveItem(
          clueText: 'Activity 2A Audioscript: Lynn, Jenny & John (Team A, 8A) vs Diana, Rose & Sammy (Team B, 8B).',
          question: 'What are the subjects of the three competition rounds?',
          choices: [
            'Round 1: Science, Round 2: Geography, Round 3: Important discovery',
            'Round 1: Maths, Round 2: History, Round 3: English',
            'Round 1: Sports, Round 2: Music, Round 3: Art',
            'Round 1: Geography, Round 2: Biology, Round 3: Chemistry',
          ],
          correctIndex: 0,
          explanation: 'TG p.172 Act 2A: Round 1 = Science; Round 2 = Geography; Round 3 = Important discovery.',
        ),
        QuizDetectiveItem(
          clueText: 'Round 1 (Science): Team A answers all 3 questions first.',
          question: 'Which planet is closest to the sun, and what travels faster than sound waves?',
          choices: [
            'Mercury, and light waves',
            'Mars, and ocean waves',
            'Venus, and radio waves',
            'Earth, and wind',
          ],
          correctIndex: 0,
          explanation: 'Activity 2B & Audioscript: Mercury is closest to the sun; light waves travel faster than sound waves.',
        ),
        QuizDetectiveItem(
          clueText: 'Round 2 (Geography): Team B presses their bell first.',
          question: 'Which country has the biggest land area, and what is the smallest continent?',
          choices: [
            'Russia, and Oceania',
            'China, and Europe',
            'Canada, and Antarctica',
            'Brazil, and Asia',
          ],
          correctIndex: 0,
          explanation: 'Activity 2B & TG p.173: Russia has the biggest land area; Oceania is the smallest continent.',
        ),
        QuizDetectiveItem(
          clueText: 'Round 2 (Geography) & Round 3 (Important discovery):',
          question: 'How many Asian countries does the Mekong River flow through, and since when has penicillin been widely available?',
          choices: [
            '6 countries, and since 1945',
            '4 countries, and since 1928',
            '9 countries, and since 1938',
            '5 countries, and since 1921',
          ],
          correctIndex: 0,
          explanation: 'Activity 2B #5 & #8 (TG p.173): Six countries; since 1945 (discovered in 1928).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 5A Info-Gap (Student A p.174/193 & Student B p.196): Gap 1',
          question: 'What fills Student A Gap 1 ("____ is a well-known name in physics") and Student B Gap 1 ("His most famous discovery is ____")?',
          choices: [
            'Albert Einstein (A1) & the Theory of Relativity (B1)',
            'Alexander Fleming (A1) & Penicillin (B1)',
            'Otto Lilienthal (A1) & the glider (B1)',
            'George Crum (A1) & potato chips (B1)',
          ],
          correctIndex: 0,
          explanation: 'SB p.174 & p.196: Student B reveals "Albert Einstein" (A1); Student A reveals "the Theory of Relativity" (B1).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 5A Info-Gap (Student A Gaps 4 & 5 / Student B Gap 5)',
          question: 'How many scientific papers did Einstein publish, and what did he receive in 1921?',
          choices: [
            'Over 300 scientific papers; he received the Nobel Prize in 1921',
            'Over 50 papers; he received a gold bell in 1938',
            'Over 200 papers; he received a glider in 1902',
            'Over 100 papers; he received penicillin in 1945',
          ],
          correctIndex: 0,
          explanation: 'SB p.193 & p.196: He published over 300 scientific papers within his lifetime and received the Nobel Prize in 1921.',
        ),
      ],
    ),
    'game_31b_3': const SentenceBuilderGameSpec(
      title: 'Subject & Object Question Builder',
      subtitle: 'Unit 31B • Grammar Extension',
      instructions:
          'Build brand-new subject and object questions from fresh world facts!',
      completionTitle: 'Question Extension Complete!',
      completionSubtitle:
          'You mastered both subject and object questions!',
      items: [
        SentenceBuilderItem(
          prompt: 'Subject question for: "Thomas Edison improved the electric light bulb."',
          wordTiles: ['Who', 'improved', 'the', 'electric', 'light', 'bulb?'],
          answerSentence: 'Who improved the electric light bulb?',
          explanation: 'Asks for the subject ("Thomas Edison") -> no "did" needed after "Who".',
        ),
        SentenceBuilderItem(
          prompt: 'Object question for: "Thomas Edison improved the electric light bulb."',
          wordTiles: ['What', 'did', 'Thomas', 'Edison', 'improve?'],
          answerSentence: 'What did Thomas Edison improve?',
          explanation: 'Asks for the object ("the electric light bulb") -> uses "did + subject + base verb".',
        ),
        SentenceBuilderItem(
          prompt: 'Subject question for: "Mount Fuji attracts thousands of climbers each summer."',
          wordTiles: ['Which', 'mountain', 'attracts', 'thousands', 'of', 'climbers', 'each', 'summer?'],
          answerSentence: 'Which mountain attracts thousands of climbers each summer?',
          explanation: 'Asks for the subject ("Mount Fuji") -> keeps the -s verb "attracts".',
        ),
        SentenceBuilderItem(
          prompt: 'Object question for: "The human heart pumps blood around the body."',
          wordTiles: ['What', 'does', 'the', 'human', 'heart', 'pump', 'around', 'the', 'body?'],
          answerSentence: 'What does the human heart pump around the body?',
          explanation: 'Asks for the object ("blood") -> uses "does + the human heart + pump".',
        ),
        SentenceBuilderItem(
          prompt: 'Subject question for: "Solar panels turn sunlight into clean electricity."',
          wordTiles: ['What', 'turns', 'sunlight', 'into', 'clean', 'electricity?'],
          answerSentence: 'What turns sunlight into clean electricity?',
          explanation: 'Asks for the subject ("Solar panels") -> uses singular 3rd-person verb "turns".',
        ),
        SentenceBuilderItem(
          prompt: 'Object question for: "Students visited the science museum last Friday."',
          wordTiles: ['When', 'did', 'students', 'visit', 'the', 'science', 'museum?'],
          answerSentence: 'When did students visit the science museum?',
          explanation: 'Asks for the time ("last Friday") -> uses "When did + subject + base verb".',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the SUBJECT question for: "Blue whales eat tons of tiny sea creatures."',
          choiceOptions: [
            'What do blue whales eat?',
            'Which whales eat tons of tiny sea creatures?',
            'Where do blue whales live?',
            'How much do blue whales weigh?',
          ],
          correctChoiceIndex: 1,
          answerSentence: 'Which whales eat tons of tiny sea creatures?',
          explanation: '"Blue whales" is the subject -> "Which whales eat...?" asks for the subject.',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the OBJECT question for: "Galileo used a telescope to observe Jupiter\'s moons."',
          choiceOptions: [
            'Who used a telescope to observe Jupiter\'s moons?',
            'Which scientist observed Jupiter\'s moons?',
            'What did Galileo use to observe Jupiter\'s moons?',
            'Whose telescope showed Jupiter\'s moons?',
          ],
          correctChoiceIndex: 2,
          answerSentence: 'What did Galileo use to observe Jupiter\'s moons?',
          explanation: '"a telescope" is the object -> "What did Galileo use...?" asks for the object.',
        ),
      ],
    ),
    'game_31b_4': const WordScrambleGameSpec(
      title: 'Quiz & Biography Word Scramble',
      subtitle: 'Unit 31B • Vocabulary Extension',
      instructions:
          'Unscramble 10 new words about astronomy, biographies, and quiz competitions!',
      completionTitle: 'Vocabulary Extension Complete!',
      completionSubtitle:
          'You unscrambled all 10 new Unit 31B extension words!',
      items: [
        WordScrambleItem(
          targetWord: 'astronomy',
          clue: 'Scientific study of stars, moons, planets, and space.',
          meaning: 'Study of outer space',
          imageAsset: 'assets/starter_images/u31b_1.jpg',
          hint: '9 letters: a s t r _ n _ m y',
        ),
        WordScrambleItem(
          targetWord: 'biography',
          clue: 'True story of a person\'s life written by someone else.',
          meaning: 'Life story book',
          imageAsset: 'assets/starter_images/u31b_2.jpg',
          hint: '9 letters: b i o _ r _ p h y',
        ),
        WordScrambleItem(
          targetWord: 'telescope',
          clue: 'Tube-shaped tool used to see faraway stars and planets clearly.',
          meaning: 'Space viewing tool',
          imageAsset: 'assets/starter_images/u31b_1.jpg',
          hint: '9 letters: t e l _ s c _ p e',
        ),
        WordScrambleItem(
          targetWord: 'champion',
          clue: 'First-place winner of a quiz competition or tournament.',
          meaning: 'Overall winner',
          imageAsset: 'assets/starter_images/u31b_1.jpg',
          hint: '8 letters: c h a m _ _ o n',
        ),
        WordScrambleItem(
          targetWord: 'gravity',
          clue: 'Natural force that pulls objects down toward the Earth.',
          meaning: 'Pulling force of Earth',
          imageAsset: 'assets/starter_images/u31b_2.jpg',
          hint: '7 letters: g r a _ _ t y',
        ),
        WordScrambleItem(
          targetWord: 'equator',
          clue: 'Imaginary line circling the middle of the Earth.',
          meaning: 'Earth\'s middle line',
          imageAsset: 'assets/starter_images/u31b_1.jpg',
          hint: '7 letters: e q u _ _ o r',
        ),
        WordScrambleItem(
          targetWord: 'achieve',
          clue: 'To reach a goal or succeed after working hard.',
          meaning: 'Succeed in reaching',
          imageAsset: 'assets/starter_images/u31b_2.jpg',
          hint: '7 letters: a c h _ _ v e',
        ),
        WordScrambleItem(
          targetWord: 'curious',
          clue: 'Eager to learn new facts and ask smart questions.',
          meaning: 'Interested to learn',
          imageAsset: 'assets/starter_images/unit31b_cover.jpg',
          hint: '7 letters: c u r _ _ u s',
        ),
        WordScrambleItem(
          targetWord: 'galaxy',
          clue: 'Huge system made of billions of stars and gas in space.',
          meaning: 'Giant star system',
          imageAsset: 'assets/starter_images/u31b_1.jpg',
          hint: '6 letters: g a l _ _ y',
        ),
        WordScrambleItem(
          targetWord: 'trophy',
          clue: 'Silver or gold cup awarded to the winning quiz team.',
          meaning: 'Winner\'s cup prize',
          imageAsset: 'assets/starter_images/unit31b_cover.jpg',
          hint: '6 letters: t r _ p _ y',
        ),
      ],
    ),

    // =========================================================================
    // UNIT 32 GAME SPECS
    // =========================================================================
    'game_32_1': const SorterGameSpec(
      title: 'Do vs Make Collocation Sorter',
      subtitle: 'Unit 32 • Book Page 176 (Activity 4A)',
      instructions:
          'Sort all 10 phrases from Activity 4A into the correct verb column: DO or MAKE!',
      completionTitle: 'Do & Make Master!',
      completionSubtitle:
          'You sorted all 10 Unit 32 collocations into DO and MAKE!',
      autoSpeakOnShow: true,
      categories: [
        SorterCategory(
          id: 'do',
          label: 'DO',
          colorHex: '#2563EB',
          iconName: 'check',
        ),
        SorterCategory(
          id: 'make',
          label: 'MAKE',
          colorHex: '#10B981',
          iconName: 'build',
        ),
      ],
      items: [
        SorterItem(
          text: 'the shopping',
          hint: 'Activity 4A: Do the shopping.',
          correctCategoryId: 'do',
        ),
        SorterItem(
          text: 'the ironing',
          hint: 'Activity 4A: Do the ironing.',
          correctCategoryId: 'do',
        ),
        SorterItem(
          text: 'the gardening',
          hint: 'Activity 4A: Do the gardening (printed "a gardening" in cloud, TG key: the gardening).',
          correctCategoryId: 'do',
        ),
        SorterItem(
          text: 'the dishes',
          hint: 'Activity 4A: Do the dishes.',
          correctCategoryId: 'do',
        ),
        SorterItem(
          text: 'some juice',
          hint: 'Activity 4A: Make some juice.',
          correctCategoryId: 'make',
        ),
        SorterItem(
          text: 'a call',
          hint: 'Activity 4A: Make a call.',
          correctCategoryId: 'make',
        ),
        SorterItem(
          text: 'the bed',
          hint: 'Activity 4A Example: Make the bed.',
          correctCategoryId: 'make',
        ),
        SorterItem(
          text: 'a plan',
          hint: 'Activity 4A: Make a plan.',
          correctCategoryId: 'make',
        ),
        SorterItem(
          text: 'an ice cream',
          hint: 'Activity 4A: Make an ice cream.',
          correctCategoryId: 'make',
        ),
        SorterItem(
          text: 'a promise',
          hint: 'Activity 4A: Make a promise.',
          correctCategoryId: 'make',
        ),
      ],
    ),
    'game_32_2': const QuizDetectiveGameSpec(
      title: 'Review Units 27–31 & Gym Tags Detective',
      subtitle: 'Unit 32 • Book Pages 175–178 (Activities 1, 3, 5 & 9)',
      instructions:
          'Match Unit 32 definitions, fix Liya\'s gym tag questions, and answer Race Against Time clues!',
      completionTitle: 'Unit 32 Review Complete!',
      completionSubtitle:
          'You aced every review clue from Units 27–31!',
      referenceBannerText:
          'Tag rule: Positive statement -> negative tag (don\'t you? / isn\'t it?). Negative statement -> positive tag (can you? / do you?).',
      items: [
        QuizDetectiveItem(
          clueText: 'Activity 1B #2 & #5: Health & Nutrition Definitions',
          question: 'Which pair matches "used to repair damage and build muscles" and "used to get energy and improve the brain"?',
          choices: [
            'proteins & carbohydrates',
            'cardio & weight training',
            'infection & unhealthy',
            'laboratory & investigation',
          ],
          correctIndex: 0,
          explanation: 'TG p.175 Act 1B: #2 proteins (repair damage and build muscles); #5 carbohydrates (energy and improve the brain).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 1B #6, #8 & #10: People & Exercise',
          question: 'Which word means "an exercise like running that helps a person become fitter"?',
          choices: [
            'cardio',
            'weight training',
            'programmer',
            'inventor',
          ],
          correctIndex: 0,
          explanation: 'TG p.175 Act 1B: #4 weight training builds muscles; #6 programmer; #8 inventor; #10 cardio.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3A Mistake 1 & 2: Liya at ABC Gym ("You get tired easily, doesn\'t you? You also can\'t sleep very well at night, can\'t you?")',
          question: 'How should those two tag questions be corrected?',
          choices: [
            'don\'t you? and can you?',
            'aren\'t you? and can\'t you?',
            'do you? and couldn\'t you?',
            'doesn\'t it? and do you?',
          ],
          correctIndex: 0,
          explanation: 'TG p.175 Act 3A: "You get tired easily, don\'t you?" and "You also can\'t sleep very well at night, can you?"',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3A Mistakes 3–6: "You like eating sweets..., do you? You like to take a nap..., doesn\'t you? You don\'t have any muscles, does you? Your stomach is too big, aren\'t it?"',
          question: 'What are the 4 corrected tags in order?',
          choices: [
            'don\'t you?, don\'t you?, do you?, isn\'t it?',
            'do you?, isn\'t it?, don\'t you?, aren\'t it?',
            'aren\'t you?, doesn\'t you?, does you?, is it?',
            'didn\'t you?, won\'t you?, do you?, wasn\'t it?',
          ],
          correctIndex: 0,
          explanation: 'TG p.175 Act 3A: ...don\'t you? ...don\'t you? ...do you? ...isn\'t it?',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 5A #2 & #5: Complete with the right verb form',
          question: 'Which verbs fit "Emperor Penguins ____ one egg per year" and "In 1999, Shigetaka Kurita ____ the first emoji"?',
          choices: [
            'produce & created',
            'produced & explores',
            'directs & painted',
            'create & produced',
          ],
          correctIndex: 0,
          explanation: 'TG p.176 Act 5A: #2 produce (present simple general fact); #5 created (1999 past simple).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 5C Focus Box: Turning verbs into nouns with -or, -er, or -ion',
          question: 'Which noun set correctly applies the suffix rules to "explore", "produce", and "direct"?',
          choices: [
            'explorer; producer / production; director / direction',
            'exploror; produceor; directer',
            'exploretion; producion; directer',
            'explorist; producerer; directorion',
          ],
          correctIndex: 0,
          explanation: 'TG p.176 Act 5C: explore -> explorer; produce -> producer, production; direct -> director, direction.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 9 Race Against Time #1 & #2 (Units 27 & 28)',
          question: 'Who has a list of chores to do on Sunday (Unit 27), and who wants to have big muscles and get stronger (Unit 28)?',
          choices: [
            'Channy (Unit 27) & Kosal (Unit 28)',
            'Lynn (Unit 27) & Tim (Unit 28)',
            'Vicki (Unit 27) & Richard (Unit 28)',
            'Liya (Unit 27) & Piseth (Unit 28)',
          ],
          correctIndex: 0,
          explanation: 'TG p.178 Act 9: #1 Channy; #2 Kosal.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 9 Race Against Time #3, #4 & #5 (Units 30 & 31)',
          question: 'What were John Kellogg and his brother doing when they discovered corn flakes, and who was Charles Babbage?',
          choices: [
            'They were working for a hospital; Babbage first thought of the modern digital computer',
            'They were flying a glider; Babbage discovered penicillin',
            'They were painting the Mona Lisa; Babbage created the first emoji',
            'They were exploring the moon; Babbage directed the first film',
          ],
          correctIndex: 0,
          explanation: 'TG p.178 Act 9: #3 working for a hospital; #4 first thought of the modern digital computer; #5 Dr. Fleming discovered penicillin.',
        ),
      ],
    ),
    'game_32_3': const SentenceBuilderGameSpec(
      title: 'Passive, Relative & Past Builder',
      subtitle: 'Unit 32 • Grammar Extension',
      instructions:
          'Build brand-new passive sentences, relative clauses, and past continuous/simple stories!',
      completionTitle: 'extension Builder Complete!',
      completionSubtitle:
          'You mastered passive voice, relative clauses, and past tenses!',
      items: [
        SentenceBuilderItem(
          prompt: 'Turn into present passive: "Farmers grow rice in many Cambodian provinces."',
          wordTiles: ['Rice', 'is', 'grown', 'in', 'many', 'Cambodian', 'provinces.'],
          answerSentence: 'Rice is grown in many Cambodian provinces.',
          explanation: 'Present passive uses "is/are + past participle (grown)".',
        ),
        SentenceBuilderItem(
          prompt: 'Turn into past passive: "Alexander Bell invented the telephone in 1876."',
          wordTiles: ['The', 'telephone', 'was', 'invented', 'by', 'Alexander', 'Bell', 'in', '1876.'],
          answerSentence: 'The telephone was invented by Alexander Bell in 1876.',
          explanation: 'Past passive for a singular object uses "was + past participle + by...".',
        ),
        SentenceBuilderItem(
          prompt: 'Combine with a relative pronoun: "She is the coach. She trains our school runners."',
          wordTiles: ['She', 'is', 'the', 'coach', 'who', 'trains', 'our', 'school', 'runners.'],
          answerSentence: 'She is the coach who trains our school runners.',
          explanation: 'Use "who" (or "that") to refer to a person ("the coach").',
        ),
        SentenceBuilderItem(
          prompt: 'Build the relative clause for a place: "That is the clinic where my aunt works as a nurse."',
          wordTiles: ['That', 'is', 'the', 'clinic', 'where', 'my', 'aunt', 'works', 'as', 'a', 'nurse.'],
          answerSentence: 'That is the clinic where my aunt works as a nurse.',
          explanation: 'Use "where" to give information about a place ("the clinic").',
        ),
        SentenceBuilderItem(
          prompt: 'Interrupted past action: Dara + ride home + start to rain.',
          wordTiles: ['Dara', 'was', 'riding', 'home', 'when', 'it', 'started', 'to', 'rain.'],
          answerSentence: 'Dara was riding home when it started to rain.',
          explanation: 'Longer ongoing action ("was riding") interrupted by a short event ("when it started").',
        ),
        SentenceBuilderItem(
          prompt: 'Simultaneous past actions: The students + take notes + teacher + explain the chart.',
          wordTiles: ['The', 'students', 'were', 'taking', 'notes', 'while', 'the', 'teacher', 'was', 'explaining', 'the', 'chart.'],
          answerSentence: 'The students were taking notes while the teacher was explaining the chart.',
          explanation: 'Two ongoing actions at the same time use past continuous + "while" + past continuous.',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the correct present passive verb: "Millions of messages _____ around the world every minute."',
          choiceOptions: [
            'is sending',
            'are sent',
            'were send',
            'sent',
          ],
          correctChoiceIndex: 1,
          answerSentence: 'Millions of messages are sent around the world every minute.',
          explanation: '"Millions of messages" is plural and present habit ("every minute") -> "are sent".',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the right relative pronoun: "A smartwatch is a small device _____ tracks your daily steps."',
          choiceOptions: [
            'who',
            'where',
            'which',
            'when',
          ],
          correctChoiceIndex: 2,
          answerSentence: 'A smartwatch is a small device which tracks your daily steps.',
          explanation: '"which" (or "that") refers to a thing ("a small device").',
        ),
      ],
    ),
    'game_32_4': const WordScrambleGameSpec(
      title: 'Fitness, Tech & Suffix Scramble',
      subtitle: 'Unit 32 • Vocabulary Extension',
      instructions:
          'Unscramble 10 new words about health, technology, flight, and -er/-or/-ion nouns!',
      completionTitle: 'Vocabulary Extension Complete!',
      completionSubtitle:
          'You unscrambled all 10 new Unit 32 extension words!',
      items: [
        WordScrambleItem(
          targetWord: 'nutrition',
          clue: 'Study or process of eating healthy food so the body grows well.',
          meaning: 'Healthy eating science',
          imageAsset: 'assets/starter_images/u32_1.jpg',
          hint: '9 letters: n u t r _ t _ o n',
        ),
        WordScrambleItem(
          targetWord: 'stamina',
          clue: 'Physical strength to keep running or exercising for a long time.',
          meaning: 'Long-lasting energy',
          imageAsset: 'assets/starter_images/u32_1.jpg',
          hint: '7 letters: s t _ m _ n a',
        ),
        WordScrambleItem(
          targetWord: 'balanced',
          clue: 'Describes a healthy meal that has the right mix of food groups.',
          meaning: 'Well-proportioned',
          imageAsset: 'assets/starter_images/u32_1.jpg',
          hint: '8 letters: b a l _ n c _ d',
        ),
        WordScrambleItem(
          targetWord: 'stretching',
          clue: 'Gentle exercise done before sport to warm up muscles.',
          meaning: 'Muscle warm-up',
          imageAsset: 'assets/starter_images/u32_1.jpg',
          hint: '10 letters: s t r _ t c h _ n g',
        ),
        WordScrambleItem(
          targetWord: 'keyboard',
          clue: 'Set of letter and number buttons used to type on a computer.',
          meaning: 'Computer typing board',
          imageAsset: 'assets/starter_images/u32_2.jpg',
          hint: '8 letters: k e y _ _ a r d',
        ),
        WordScrambleItem(
          targetWord: 'designer',
          clue: 'Noun from "design" + -er: person who plans how apps or clothes look.',
          meaning: 'Creative planner',
          imageAsset: 'assets/starter_images/u32_2.jpg',
          hint: '8 letters: d e s _ g n _ r',
        ),
        WordScrambleItem(
          targetWord: 'collector',
          clue: 'Noun from "collect" + -or: person who gathers stamps, books, or coins.',
          meaning: 'Item gatherer',
          imageAsset: 'assets/starter_images/u32_2.jpg',
          hint: '9 letters: c o l l _ c t _ r',
        ),
        WordScrambleItem(
          targetWord: 'solution',
          clue: 'Noun ending in -ion meaning the answer to a problem.',
          meaning: 'Answer to a problem',
          imageAsset: 'assets/starter_images/u32_2.jpg',
          hint: '8 letters: s o l _ t _ o n',
        ),
        WordScrambleItem(
          targetWord: 'engine',
          clue: 'Machine part that burns fuel or uses power to move an airplane.',
          meaning: 'Power machine',
          imageAsset: 'assets/starter_images/unit32_cover.jpg',
          hint: '6 letters: e n _ _ n e',
        ),
        WordScrambleItem(
          targetWord: 'pilot',
          clue: 'Person trained to fly an aircraft safely.',
          meaning: 'Aircraft flyer',
          imageAsset: 'assets/starter_images/unit32_cover.jpg',
          hint: '5 letters: p _ l _ t',
        ),
      ],
    ),

    // =========================================================================
    // UNIT 33 GAME SPECS
    // =========================================================================
    'game_33_1': const SorterGameSpec(
      title: 'Can / Can\'t Sorter (Ability, Permission, Request)',
      subtitle: 'Unit 33 • Book Page 181 (Activity 4)',
      instructions:
          'Decide whether each sentence with can or can\'t expresses Ability (A), Permission (P), or a Request (R)!',
      completionTitle: 'Can / Can\'t Functions Mastered!',
      completionSubtitle:
          'You sorted all 10 Ability, Permission, and Request sentences!',
      autoSpeakOnShow: true,
      categories: [
        SorterCategory(
          id: 'ability',
          label: 'Ability (A)',
          colorHex: '#10B981',
          iconName: 'check',
        ),
        SorterCategory(
          id: 'permission',
          label: 'Permission (P)',
          colorHex: '#2563EB',
          iconName: 'shield',
        ),
        SorterCategory(
          id: 'request',
          label: 'Request (R)',
          colorHex: '#F59E0B',
          iconName: 'help',
        ),
      ],
      items: [
        SorterItem(
          text: 'You can\'t take photos inside the temple.',
          hint: 'Activity 4 #1 (TG: P): Rule about what is allowed.',
          correctCategoryId: 'permission',
        ),
        SorterItem(
          text: 'Tim\'s been practising with Kosal. He can speak Khmer quite well now.',
          hint: 'Activity 4 #2 (TG: A): Skill Tim has learned.',
          correctCategoryId: 'ability',
        ),
        SorterItem(
          text: 'Can I borrow your pencil?',
          hint: 'Activity 4 #3 (TG: R): Asking someone for something.',
          correctCategoryId: 'request',
        ),
        SorterItem(
          text: 'Can you take me to the bus station on your scooter?',
          hint: 'Activity 4 #4 (TG: R): Asking someone to do something for you.',
          correctCategoryId: 'request',
        ),
        SorterItem(
          text: 'At Lynn\'s cousin\'s school, you can choose what you want to do in class!',
          hint: 'Activity 4 #5 (TG: P): What students are allowed to do.',
          correctCategoryId: 'permission',
        ),
        SorterItem(
          text: 'Tim\'s Dad can cook amazing food!',
          hint: 'Activity 4 #6 (TG: A): Cooking skill.',
          correctCategoryId: 'ability',
        ),
        SorterItem(
          text: 'I am not good at sports. I can\'t play football at all!',
          hint: 'Activity 4 #7 (TG: A): Lack of sports ability.',
          correctCategoryId: 'ability',
        ),
        SorterItem(
          text: 'You can\'t enter the museum if you don\'t have a ticket.',
          hint: 'Activity 4 #8 (TG: P): Entry rule / permission.',
          correctCategoryId: 'permission',
        ),
        SorterItem(
          text: 'Can you pass me the salt, please?',
          hint: 'Polite request asking someone to pass something.',
          correctCategoryId: 'request',
        ),
        SorterItem(
          text: 'No, a panda can\'t fly.',
          hint: 'Activity 5B Example: Whether an animal has the ability to fly.',
          correctCategoryId: 'ability',
        ),
      ],
    ),
    'game_33_2': const QuizDetectiveGameSpec(
      title: 'Rules, Advice, Life Cycles & Headlines Detective',
      subtitle: 'Unit 33 • Book Pages 179–182 (Activities 2, 3, 6 & 7)',
      instructions:
          'Solve school rules, should advice, life cycle steps, and -ing/-ed headline reactions!',
      completionTitle: 'Unit 33 Detective Complete!',
      completionSubtitle:
          'You mastered Units 1–11 consolidation clues!',
      referenceBannerText:
          'Life Cycles: Beetle (eggs->larva->pupa->adult), Frog (frogspawn->tadpole->tadpole with legs->froglet->adult), Butterfly (eggs->caterpillar->pupa->adult).',
      items: [
        QuizDetectiveItem(
          clueText: 'Activity 2 Pictures 1–4 (Page 179–180): School Rules',
          question: 'Which school rules match the pictures of the phone, uniform, cap, and raised hand?',
          choices: [
            'Mustn\'t talk on mobile phone, must wear uniform, mustn\'t wear a cap, must put your hand up',
            'Must talk on phone, mustn\'t wear uniform, must wear a cap, mustn\'t raise hand',
            'Should chew gum, must wear jewellery, must cheat',
            'Can ride without a helmet, can fight in class',
          ],
          correctIndex: 0,
          explanation: 'TG p.180 Act 2: 1. mustn\'t talk on mobile phone; 2. must wear uniform; 3. mustn\'t wear a cap; 4. must put your hand up.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2 Pictures 5–8 (TG Page 180): More School Rules',
          question: 'What must you wear if you ride a scooter to school (Picture 8)?',
          choices: [
            'You must wear a crash helmet',
            'You must wear jewellery',
            'You must wear a cap in class',
            'You must chew gum',
          ],
          correctIndex: 0,
          explanation: 'TG p.180 Act 2 #8: You must wear a crash helmet if you ride a scooter (to school).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3 #1 & #3: "Oh no! I really don\'t feel well." / "My house is in a mess."',
          question: 'What advice using "should" fits best for these two situations?',
          choices: [
            'You should go to the doctor\'s / hospital, and you should tidy your house',
            'You should play football, and you should make more mess',
            'You should buy a scooter, and you should chew gum',
            'You shouldn\'t see a doctor, and you should sleep all day',
          ],
          correctIndex: 0,
          explanation: 'TG p.180 Act 3: #1 go to the doctor\'s / hospital; #3 tidy your house / tidy up.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3 #5 & #6: "I need to learn about Cambodian history." / "I haven\'t seen my grandma and grandad for two weeks."',
          question: 'What advice does the Teacher\'s Guide suggest?',
          choices: [
            'Visit the museum / Angkor Wat / read a book, and visit your grandparents',
            'Go to the market, and watch TV all day',
            'Go swimming, and play video games',
            'Cheat on the test, and call nobody',
          ],
          correctIndex: 0,
          explanation: 'TG p.180 Act 3: #5 visit the museum / go to Angkor Wat / read a book; #6 visit them / your grandparents.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 6A (TG Page 181): Life Cycle of a Frog',
          question: 'What is the correct order of a frog\'s life cycle?',
          choices: [
            'adult frog -> frogspawn -> tadpole -> tadpole with legs -> froglet -> adult frog',
            'adult frog -> larva -> pupa -> froglet -> tadpole',
            'adult frog -> caterpillar -> tadpole -> pupa -> froglet',
            'frogspawn -> froglet -> tadpole -> pupa -> adult frog',
          ],
          correctIndex: 0,
          explanation: 'TG p.181 Act 6: frogspawn -> tadpole -> tadpole with legs -> froglet -> adult frog.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 6A (TG Page 181): Beetle vs Butterfly Life Cycles',
          question: 'What hatches from beetle eggs vs butterfly eggs?',
          choices: [
            'A larva hatches from beetle eggs; a caterpillar hatches from butterfly eggs (both then become a pupa)',
            'A tadpole hatches from beetle eggs; a froglet hatches from butterfly eggs',
            'A pupa hatches first from beetle eggs; a frogspawn from butterfly eggs',
            'An adult hatches directly from both',
          ],
          correctIndex: 0,
          explanation: 'TG p.181 Act 6: Beetle: eggs -> larva -> pupa -> adult; Butterfly: eggs -> caterpillar -> pupa -> adult.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 7 #1 & #4: "Tornado in Phnom Penh!" / "Tsunami hits Sihanoukville."',
          question: 'Which pair correctly uses an -ing adjective for the situation and an -ed adjective for your feeling?',
          choices: [
            'That\'s worrying / frightening! I\'m worried / frightened.',
            'That\'s worried! I\'m worrying.',
            'That\'s tired! I\'m tiring.',
            'That\'s pleased! I\'m pleasing.',
          ],
          correctIndex: 0,
          explanation: 'TG p.182 Act 7: -ing describes the situation (worrying, frightening); -ed describes how you feel (worried, frightened).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 7 #3 & #8: "Earth day celebrations in Cambodia." vs "Only 5% of rubbish gets recycled in Cambodia."',
          question: 'Which reactions match #3 (Earth Day) and #8 (5% recycled)?',
          choices: [
            '#3: That\'s encouraging / I\'m pleased. #8: That\'s depressing / frustrating / embarrassing.',
            '#3: That\'s depressing. #8: I\'m inspired.',
            '#3: That\'s frightening. #8: That\'s fascinating.',
            '#3: I\'m exhausted. #8: I\'m pleased.',
          ],
          correctIndex: 0,
          explanation: 'TG p.182 Act 7: #3 encouraging / pleased; #8 embarrassing / depressing / frustrating.',
        ),
      ],
    ),
    'game_33_3': const SentenceBuilderGameSpec(
      title: 'Rules, Advice & Reported Speech Builder',
      subtitle: 'Unit 33 • Grammar Extension',
      instructions:
          'Build brand-new questions, rules, advice, and reported speech!',
      completionTitle: 'extension Builder Complete!',
      completionSubtitle:
          'You mastered Unit 33 grammar!',
      items: [
        SentenceBuilderItem(
          prompt: 'Build the frequency question: how often / practise / speak English / home?',
          wordTiles: ['How', 'often', 'do', 'you', 'practise', 'speaking', 'English', 'at', 'home?'],
          answerSentence: 'How often do you practise speaking English at home?',
          explanation: 'Present simple question: "How often + do + subject + base verb?".',
        ),
        SentenceBuilderItem(
          prompt: 'Build a library rule using "mustn\'t":',
          wordTiles: ['Visitors', 'mustn\'t', 'eat', 'or', 'drink', 'near', 'the', 'library', 'computers.'],
          answerSentence: 'Visitors mustn\'t eat or drink near the library computers.',
          explanation: '"mustn\'t + base verb" expresses a strict rule or prohibition.',
        ),
        SentenceBuilderItem(
          prompt: 'Build health advice using "should":',
          wordTiles: ['You', 'should', 'drink', 'plenty', 'of', 'water', 'when', 'the', 'weather', 'is', 'hot.'],
          answerSentence: 'You should drink plenty of water when the weather is hot.',
          explanation: '"should + base verb" gives friendly advice.',
        ),
        SentenceBuilderItem(
          prompt: 'Report Sophy\'s sentence: "I walk to school with my sister."',
          wordTiles: ['Sophy', 'said', 'that', 'she', 'walked', 'to', 'school', 'with', 'her', 'sister.'],
          answerSentence: 'Sophy said that she walked to school with her sister.',
          explanation: 'In reported speech: I -> she, walk -> walked, my -> her.',
        ),
        SentenceBuilderItem(
          prompt: 'Report Narith\'s sentence: "I can swim across the wide river."',
          wordTiles: ['Narith', 'said', 'that', 'he', 'could', 'swim', 'across', 'the', 'wide', 'river.'],
          answerSentence: 'Narith said that he could swim across the wide river.',
          explanation: 'In reported speech: "can" shifts back to "could".',
        ),
        SentenceBuilderItem(
          prompt: 'Report the twins\' words: "We don\'t like waking up early on Sundays."',
          choiceOptions: [
            'The twins said that they don\'t liked waking up early on Sundays.',
            'The twins said that they didn\'t like waking up early on Sundays.',
            'The twins said that we didn\'t like waking up early on Sundays.',
            'The twins told that they weren\'t like waking up early.',
          ],
          correctChoiceIndex: 1,
          answerSentence: 'The twins said that they didn\'t like waking up early on Sundays.',
          explanation: '"We" -> "they", and present negative "don\'t like" -> past negative "didn\'t like".',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the right -ing / -ed adjectives: "The wildlife film was _____, so the students felt _____."',
          choiceOptions: [
            'fascinated / fascinating',
            'encouraged / encouraging',
            'fascinating / fascinated',
            'bored / boring',
          ],
          correctChoiceIndex: 2,
          answerSentence: 'The wildlife film was fascinating, so the students felt fascinated.',
          explanation: '-ing describes the film; -ed describes how the students felt.',
        ),
        SentenceBuilderItem(
          prompt: 'Identify the function of "can/can\'t" in: "Park visitors can take photos on the main path, but they can\'t feed the monkeys."',
          choiceOptions: [
            'Ability',
            'Request',
            'Permission',
            'Past habit',
          ],
          correctChoiceIndex: 2,
          answerSentence: 'Park visitors can take photos on the main path, but they can\'t feed the monkeys.',
          explanation: '"can/can\'t" states what visitors are allowed or not allowed to do (Permission).',
        ),
      ],
    ),
    'game_33_4': const WordScrambleGameSpec(
      title: 'Wildlife & Feelings Word Scramble',
      subtitle: 'Unit 33 • Vocabulary Extension',
      instructions:
          'Unscramble 10 new words about wildlife, nature, rules, and feelings!',
      completionTitle: 'Vocabulary Extension Complete!',
      completionSubtitle:
          'You unscrambled all 10 new Unit 33 extension words!',
      items: [
        WordScrambleItem(
          targetWord: 'amphibian',
          clue: 'Cold-blooded animal like a frog that can live in water and on land.',
          meaning: 'Water-and-land animal',
          imageAsset: 'assets/starter_images/u33_1.jpg',
          hint: '9 letters: a m p h _ b _ a n',
        ),
        WordScrambleItem(
          targetWord: 'dragonfly',
          clue: 'Fast-flying pond insect with two pairs of long clear wings.',
          meaning: 'Pond flying insect',
          imageAsset: 'assets/starter_images/u33_1.jpg',
          hint: '9 letters: d r a g _ n f _ y',
        ),
        WordScrambleItem(
          targetWord: 'chameleon',
          clue: 'Lizard famous for changing the colour of its skin to hide.',
          meaning: 'Colour-changing lizard',
          imageAsset: 'assets/starter_images/u33_1.jpg',
          hint: '9 letters: c h a m _ l _ o n',
        ),
        WordScrambleItem(
          targetWord: 'hedgehog',
          clue: 'Small night animal whose back is covered in sharp spines.',
          meaning: 'Spiny small mammal',
          imageAsset: 'assets/starter_images/u33_1.jpg',
          hint: '8 letters: h e d g _ h _ g',
        ),
        WordScrambleItem(
          targetWord: 'ecosystem',
          clue: 'Community of living plants, animals, and their natural environment.',
          meaning: 'Natural living community',
          imageAsset: 'assets/starter_images/u33_1.jpg',
          hint: '9 letters: e c o _ y s _ e m',
        ),
        WordScrambleItem(
          targetWord: 'pollution',
          clue: 'Harmful smoke, chemicals, or waste that make air or water dirty.',
          meaning: 'Environmental dirt/waste',
          imageAsset: 'assets/starter_images/u33_2.jpg',
          hint: '9 letters: p o l l _ t _ o n',
        ),
        WordScrambleItem(
          targetWord: 'recycle',
          clue: 'To turn used paper, glass, or plastic into new useful items.',
          meaning: 'Reuse waste materials',
          imageAsset: 'assets/starter_images/u33_2.jpg',
          hint: '7 letters: r e c _ _ l e',
        ),
        WordScrambleItem(
          targetWord: 'thrilled',
          clue: '-ed adjective meaning very excited and happy about good news.',
          meaning: 'Extremely excited',
          imageAsset: 'assets/starter_images/u33_2.jpg',
          hint: '8 letters: t h r _ l l _ d',
        ),
        WordScrambleItem(
          targetWord: 'exhausted',
          clue: '-ed adjective meaning completely tired out after hard work.',
          meaning: 'Very tired',
          imageAsset: 'assets/starter_images/u33_2.jpg',
          hint: '9 letters: e x h _ u s _ e d',
        ),
        WordScrambleItem(
          targetWord: 'respectful',
          clue: 'Polite and careful to follow school rules and treat others kindly.',
          meaning: 'Polite and considerate',
          imageAsset: 'assets/starter_images/unit33_cover.jpg',
          hint: '10 letters: r e s p _ c t _ u l',
        ),
      ],
    ),

    // =========================================================================
    // UNIT 34 GAME SPECS
    // =========================================================================
    'game_34_1': const SorterGameSpec(
      title: 'Present Perfect vs Past Simple vs Past Continuous Sorter',
      subtitle: 'Unit 34 • Book Pages 185–186 (Activities 5 & 6)',
      instructions:
          'Sort each sentence from Lina & Tony\'s monarchy dialogue and Activity 6 into Present Perfect, Past Simple, or Past Continuous!',
      completionTitle: 'Unit 34 Tense Sorter Complete!',
      completionSubtitle:
          'You sorted all 10 monarchy & review sentences by tense!',
      autoSpeakOnShow: true,
      categories: [
        SorterCategory(
          id: 'present_perfect',
          label: 'Present Perfect',
          colorHex: '#10B981',
          iconName: 'check',
        ),
        SorterCategory(
          id: 'past_simple',
          label: 'Past Simple',
          colorHex: '#2563EB',
          iconName: 'history',
        ),
        SorterCategory(
          id: 'past_continuous',
          label: 'Past Continuous',
          colorHex: '#F59E0B',
          iconName: 'clock',
        ),
      ],
      items: [
        SorterItem(
          text: 'I have just read about Queen Christina of Sweden.',
          hint: 'Activity 5 #7: have + just + read (V3).',
          correctCategoryId: 'present_perfect',
        ),
        SorterItem(
          text: 'I wonder if they have seen the Loch Ness monster.',
          hint: 'Activity 5 #5: have + seen (V3).',
          correctCategoryId: 'present_perfect',
        ),
        SorterItem(
          text: 'Tom has already done his cardio exercises.',
          hint: 'Activity 6 #3 (correct sentence): has + already + done (V3).',
          correctCategoryId: 'present_perfect',
        ),
        SorterItem(
          text: 'Kanika has never failed her English exams.',
          hint: 'Activity 6 #1 (corrected): has + never + failed (V3).',
          correctCategoryId: 'present_perfect',
        ),
        SorterItem(
          text: 'Prince William worked as a search and rescue pilot.',
          hint: 'Activity 5 #1: Finished past role -> worked.',
          correctCategoryId: 'past_simple',
        ),
        SorterItem(
          text: 'King Sihanouk directed films, wrote songs, and played the saxophone.',
          hint: 'Activity 5 #6: Past simple "wrote".',
          correctCategoryId: 'past_simple',
        ),
        SorterItem(
          text: 'Queen Christina didn\'t like wearing royal clothes.',
          hint: 'Activity 5 #8: Past simple negative.',
          correctCategoryId: 'past_simple',
        ),
        SorterItem(
          text: 'I was thinking about my lunch when it was mentioned.',
          hint: 'Activity 5 #2: Action in progress at a past moment -> was thinking.',
          correctCategoryId: 'past_continuous',
        ),
        SorterItem(
          text: 'William and Kate met while they were studying at St. Andrews University.',
          hint: 'Activity 5 #3: Longer background action -> were studying.',
          correctCategoryId: 'past_continuous',
        ),
        SorterItem(
          text: 'Maybe I was sleeping when the teacher was talking about it.',
          hint: 'Activity 5 #4: Past continuous "was talking".',
          correctCategoryId: 'past_continuous',
        ),
      ],
    ),
    'game_34_2': const QuizDetectiveGameSpec(
      title: 'Tags, Monarchy & Odd-One-Out Detective',
      subtitle: 'Unit 34 • Book Pages 183–186 (Activities 3, 4, 5 & 7)',
      instructions:
          'Match question tags, solve island adventure clues, and find the odd-one-out pronunciation!',
      completionTitle: 'Unit 34 Detective Complete!',
      completionSubtitle:
          'You solved all Unit 34 tag, island, and pronunciation puzzles!',
      referenceBannerText:
          'Activity 7 Odd-One-Out Key: 1. monarch (/k/), 2. era (/ɪə/), 3. headache (/k/), 4. butterfly (/aɪ/), 5. remembered (/d/).',
      items: [
        QuizDetectiveItem(
          clueText: 'Activity 4 #1 & #2: Question Tags',
          question: 'Which tags correctly complete "We shouldn\'t eat too much meat, ___?" and "You can\'t do the laundry, ___?"',
          choices: [
            'should we? (c) & can you? (d)',
            'shouldn\'t we? & can\'t you?',
            'do we? & will you?',
            'has she? & is he?',
          ],
          correctIndex: 0,
          explanation: 'TG p.184 Act 4: 1. c (should we?); 2. d (can you?).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4 #3, #4 & #5: Question Tags',
          question: 'Match "Tanya\'s friends believe in the Yeti, ___?", "Gina hasn\'t been to Angkor Wat, ___?", and "He isn\'t going to help you, ___?"',
          choices: [
            'don\'t they? (g), has she? (a), is he? (f)',
            'aren\'t they?, hasn\'t she?, isn\'t he?',
            'didn\'t he?, was she?, does he?',
            'do they?, is she?, wasn\'t he?',
          ],
          correctIndex: 0,
          explanation: 'TG p.184 Act 4: 3. g (don\'t they?); 4. a (has she?); 5. f (is he?).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4 #6 & #7: Question Tags',
          question: 'Which tags match "King Sihanouk was born in Phnom Penh, ___?" and "The Amazon rainforest crosses 9 countries, ___?"',
          choices: [
            'wasn\'t he? (b) & doesn\'t it? (e)',
            'didn\'t he? & don\'t they?',
            'isn\'t he? & isn\'t it?',
            'was he? & does it?',
          ],
          correctIndex: 0,
          explanation: 'TG p.184 Act 4: 6. b (wasn\'t he?); 7. e (doesn\'t it?).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3 (Page 183–184): Island Adventure in a 100-year-old bottle',
          question: 'In the Activity 3 example, why must you bring matches to the island?',
          choices: [
            'They are useful for making a fire',
            'They are useful for sending emails',
            'They are useful for reading maps at night',
            'They are useful for catching fish',
          ],
          correctIndex: 0,
          explanation: 'SB p.184 Act 3 Example: "We must bring matches. They are useful for making a fire."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 6 (Page 186): "There is one correct sentence. Which one?"',
          question: 'Which sentence in Activity 6 is ALREADY 100% grammatically correct?',
          choices: [
            '3. Tom has already done his cardio exercises.',
            '1. Kanika has ever failed her English exams.',
            '2. Yes, I\'ll looked for it right away.',
            '5. Roy\'s decide to eat healthy food only was supported by his family.',
          ],
          correctIndex: 0,
          explanation: 'TG p.186 Act 6: Sentence 3 ("Tom has already done his cardio exercises.") is the only correct sentence.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 7 #1 & #3: Pronunciation Odd-One-Out (ch sounds)',
          question: 'In Set 1 (church, choose, cheese, monarch) and Set 3 (headache, chocolate, chance, children), which two words are pronounced differently?',
          choices: [
            'monarch & headache (ch = /k/, while the others use /tʃ/)',
            'church & chocolate',
            'choose & chance',
            'cheese & children',
          ],
          correctIndex: 0,
          explanation: 'TG p.186 Act 7: #1 monarch (/k/); #3 headache (/k/). All others begin/end with /tʃ/.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 7 #2 & #4: Pronunciation Odd-One-Out (vowel sounds)',
          question: 'Which word is the odd one out in Set 2 (empire, era, tent, legend) and Set 4 (memory, butterfly, discovery, money)?',
          choices: [
            'era (#2) & butterfly (#4)',
            'empire (#2) & memory (#4)',
            'tent (#2) & discovery (#4)',
            'legend (#2) & money (#4)',
          ],
          correctIndex: 0,
          explanation: 'TG p.186 Act 7: #2 era (starts with /ɪə/ vs /e/); #4 butterfly (ends in /aɪ/ vs /i/).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 7 #5: Pronunciation Odd-One-Out (packed, searched, remembered, spent)',
          question: 'Which word is the odd one out in Set 5?',
          choices: [
            'remembered (ends in voiced /d/, while packed, searched, and spent end in /t/)',
            'packed',
            'searched',
            'spent',
          ],
          correctIndex: 0,
          explanation: 'TG p.186 Act 7 #5: remembered (voiced /d/ ending vs voiceless /t/ endings).',
        ),
      ],
    ),
    'game_34_3': const SentenceBuilderGameSpec(
      title: 'Relative Clauses, Tags & Indirect Qs',
      subtitle: 'Unit 34 • Grammar Extension',
      instructions:
          'Build brand-new relative clauses, error fixes, question tags, and indirect questions!',
      completionTitle: 'extension Builder Complete!',
      completionSubtitle:
          'You mastered Unit 34 grammar structures!',
      items: [
        SentenceBuilderItem(
          prompt: 'Build a polite indirect question: Could you tell me / where / royal palace / is?',
          wordTiles: ['Could', 'you', 'tell', 'me', 'where', 'the', 'royal', 'palace', 'is?'],
          answerSentence: 'Could you tell me where the royal palace is?',
          explanation: 'Indirect questions keep subject + verb order ("the royal palace is").',
        ),
        SentenceBuilderItem(
          prompt: 'Build an indirect yes/no question using "if":',
          wordTiles: ['Do', 'you', 'know', 'if', 'the', 'museum', 'opens', 'on', 'Monday?'],
          answerSentence: 'Do you know if the museum opens on Monday?',
          explanation: 'Yes/no indirect questions use "if" (or "whether") + normal statement word order.',
        ),
        SentenceBuilderItem(
          prompt: 'Combine with "who": "The guide showed us the ruins. She spoke three languages."',
          wordTiles: ['The', 'guide', 'who', 'showed', 'us', 'the', 'ruins', 'spoke', 'three', 'languages.'],
          answerSentence: 'The guide who showed us the ruins spoke three languages.',
          explanation: 'Use "who" to join extra information about a person ("The guide").',
        ),
        SentenceBuilderItem(
          prompt: 'Combine with "which": "We found an old compass. It still pointed north."',
          wordTiles: ['We', 'found', 'an', 'old', 'compass', 'which', 'still', 'pointed', 'north.'],
          answerSentence: 'We found an old compass which still pointed north.',
          explanation: 'Use "which" (or "that") for an object ("an old compass").',
        ),
        SentenceBuilderItem(
          prompt: 'Build island survival advice using "should":',
          wordTiles: ['We', 'should', 'pack', 'a', 'first-aid', 'kit', 'before', 'our', 'boat', 'trip.'],
          answerSentence: 'We should pack a first-aid kit before our boat trip.',
          explanation: '"should + base verb" gives sensible survival preparation advice.',
        ),
        SentenceBuilderItem(
          prompt: 'Fix the Present Perfect mistake: "Has Bopha finish her history essay already yet?"',
          choiceOptions: [
            'Did Bopha finished her history essay yet?',
            'Has Bopha finished her history essay yet?',
            'Has Bopha already finish her history essay?',
            'Is Bopha finished her history essay yet?',
          ],
          correctChoiceIndex: 1,
          answerSentence: 'Has Bopha finished her history essay yet?',
          explanation: 'Present Perfect questions use "Has + subject + past participle (finished) + ... yet?".',
        ),
        SentenceBuilderItem(
          prompt: 'Fix the Past Continuous / Past Simple mistake: "While the explorers crossed the river, they were seeing a crocodile."',
          choiceOptions: [
            'While the explorers were crossing the river, they saw a crocodile.',
            'While the explorers were cross the river, they seen a crocodile.',
            'When the explorers crossed the river, they were saw a crocodile.',
            'While the explorers crossing the river, they saw a crocodile.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'While the explorers were crossing the river, they saw a crocodile.',
          explanation: 'Ongoing background action ("were crossing") + sudden past event ("saw").',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the right question tag: "Your brother has visited Angkor Thom twice, _____?"',
          choiceOptions: [
            'didn\'t he?',
            'isn\'t he?',
            'doesn\'t he?',
            'hasn\'t he?',
          ],
          correctChoiceIndex: 3,
          answerSentence: 'Your brother has visited Angkor Thom twice, hasn\'t he?',
          explanation: 'Positive Present Perfect ("has visited") takes the negative tag "hasn\'t he?".',
        ),
      ],
    ),
    'game_34_4': const WordScrambleGameSpec(
      title: 'History, Survival & Sounds Scramble',
      subtitle: 'Unit 34 • Vocabulary Extension',
      instructions:
          'Unscramble 10 new words about history, island survival, and pronunciation patterns!',
      completionTitle: 'Vocabulary Extension Complete!',
      completionSubtitle:
          'You unscrambled all 10 new Unit 34 extension words!',
      items: [
        WordScrambleItem(
          targetWord: 'heritage',
          clue: 'Valuable monuments and cultural traditions passed down from the past.',
          meaning: 'Cultural legacy',
          imageAsset: 'assets/starter_images/u34_1.jpg',
          hint: '8 letters: h e r _ t _ g e',
        ),
        WordScrambleItem(
          targetWord: 'kingdom',
          clue: 'Country or nation ruled by a king or queen.',
          meaning: 'Monarch\'s realm',
          imageAsset: 'assets/starter_images/u34_1.jpg',
          hint: '7 letters: k i n g _ _ m',
        ),
        WordScrambleItem(
          targetWord: 'voyage',
          clue: 'Long journey across the sea by ship or boat.',
          meaning: 'Long sea journey',
          imageAsset: 'assets/starter_images/u34_1.jpg',
          hint: '6 letters: v o y _ _ e',
        ),
        WordScrambleItem(
          targetWord: 'shelter',
          clue: 'Simple camp or roof built to protect people from rain and wind.',
          meaning: 'Protective camp',
          imageAsset: 'assets/starter_images/unit34_cover.jpg',
          hint: '7 letters: s h e l _ _ r',
        ),
        WordScrambleItem(
          targetWord: 'lantern',
          clue: 'Portable lamp with a handle used to light up a dark campsite.',
          meaning: 'Carried camp light',
          imageAsset: 'assets/starter_images/unit34_cover.jpg',
          hint: '7 letters: l a n _ _ r n',
        ),
        WordScrambleItem(
          targetWord: 'flashlight',
          clue: 'Small battery-powered hand light useful on a dark island.',
          meaning: 'Hand-held torch',
          imageAsset: 'assets/starter_images/unit34_cover.jpg',
          hint: '10 letters: f l a s h _ i g _ t',
        ),
        WordScrambleItem(
          targetWord: 'ancestor',
          clue: 'Family relative who lived many generations ago in the past.',
          meaning: 'Past family relative',
          imageAsset: 'assets/starter_images/u34_1.jpg',
          hint: '8 letters: a n c _ s t _ r',
        ),
        WordScrambleItem(
          targetWord: 'orchestra',
          clue: 'Large group of classical musicians ("ch" is pronounced /k/ like monarch).',
          meaning: 'Large music group',
          imageAsset: 'assets/starter_images/u34_2.jpg',
          hint: '9 letters: o r c h _ s t _ a',
        ),
        WordScrambleItem(
          targetWord: 'chemistry',
          clue: 'Science of substances and reactions ("ch" is pronounced /k/ like headache).',
          meaning: 'Matter science',
          imageAsset: 'assets/starter_images/u34_2.jpg',
          hint: '9 letters: c h e m _ s t _ y',
        ),
        WordScrambleItem(
          targetWord: 'discovered',
          clue: 'Past tense verb ending in a voiced /d/ sound (like remembered).',
          meaning: 'Found for the first time',
          imageAsset: 'assets/starter_images/u34_2.jpg',
          hint: '10 letters: d i s c _ v _ r e d',
        ),
      ],
    ),

    // =========================================================================
    // UNIT 35 GAME SPECS
    // =========================================================================
    'game_35_1': const SorterGameSpec(
      title: 'Present Simple (Facts) vs Past Simple (Paul\'s Trip) Sorter',
      subtitle: 'Unit 35 • Book Pages 187–188 (Activity 3A)',
      instructions:
          'Sort each sentence from Paul\'s Cambodia story into Present Simple (always true / routine) or Past Simple (finished event on his trip)!',
      completionTitle: 'Unit 35 Tense Sorter Complete!',
      completionSubtitle:
          'You sorted all 10 sentences from Paul\'s Pchum Ben visit accurately!',
      autoSpeakOnShow: true,
      categories: [
        SorterCategory(
          id: 'present_simple',
          label: 'Present Simple (Routine / Fact)',
          colorHex: '#10B981',
          iconName: 'refresh',
        ),
        SorterCategory(
          id: 'past_simple',
          label: 'Past Simple (Paul\'s Trip)',
          colorHex: '#2563EB',
          iconName: 'history',
        ),
      ],
      items: [
        SorterItem(
          text: 'I usually feel nervous every time I travel without my parents.',
          hint: 'Activity 3A #3: Routine with "usually" -> feel.',
          correctCategoryId: 'present_simple',
        ),
        SorterItem(
          text: 'For every exchange program, students stay with a host family.',
          hint: 'Activity 3A #7: General program rule -> stay.',
          correctCategoryId: 'present_simple',
        ),
        SorterItem(
          text: 'Students stay with a host family of the country they visit.',
          hint: 'Activity 3A #8: General truth -> visit.',
          correctCategoryId: 'present_simple',
        ),
        SorterItem(
          text: 'In Cambodia, Pchum Ben is a national celebration when families go to pagodas.',
          hint: 'Activity 3A #13: Timeless cultural fact -> is.',
          correctCategoryId: 'present_simple',
        ),
        SorterItem(
          text: 'Last September, my school arranged some exchange programs.',
          hint: 'Activity 3A #1: Specific past time ("Last September") -> arranged.',
          correctCategoryId: 'past_simple',
        ),
        SorterItem(
          text: 'My Cambodian friends sent me emails before I went to Cambodia.',
          hint: 'Activity 3A #5: Completed past action -> sent.',
          correctCategoryId: 'past_simple',
        ),
        SorterItem(
          text: 'This time I stayed with a Cambodian host family during my trip.',
          hint: 'Activity 3A #9: Paul\'s specific trip -> stayed.',
          correctCategoryId: 'past_simple',
        ),
        SorterItem(
          text: 'Piseth gave me useful advice about Cambodian customs.',
          hint: 'Activity 3A #12: Past event -> gave.',
          correctCategoryId: 'past_simple',
        ),
        SorterItem(
          text: 'My host family took me to a pagoda with them twice.',
          hint: 'Activity 3A #14: Past event during Pchum Ben -> took.',
          correctCategoryId: 'past_simple',
        ),
        SorterItem(
          text: 'I really had a great time and learnt many things about Cambodia.',
          hint: 'Activity 3A #17 & #18: Past feelings and learning -> had, learnt.',
          correctCategoryId: 'past_simple',
        ),
      ],
    ),
    'game_35_2': const QuizDetectiveGameSpec(
      title: 'Pchum Ben, World Comparisons & Passive Detective',
      subtitle: 'Unit 35 • Book Pages 187–190 (Activities 3, 4, 5 & 7)',
      instructions:
          'Solve clues about Paul\'s Pchum Ben visit, Greenland vs Iceland vs Singapore, and historical passive facts!',
      completionTitle: 'Unit 35 Detective Complete!',
      completionSubtitle:
          'You conquered all Unit 35 consolidation clues!',
      referenceBannerText:
          'Greenland: 2.166M km², <60k people, -10°C (summer 0–10°C). Iceland: 103k km², ~357k people, summer 13–25°C. Singapore: 719 km², ~5.61M people, 31–33°C.',
      items: [
        QuizDetectiveItem(
          clueText: 'Activity 3A #10–12: Paul\'s host brother Piseth in Cambodia',
          question: 'Which verbs fill gaps 10, 11, and 12 ("Piseth ___ with me everywhere I ___ and he ___ me useful advice")?',
          choices: [
            'was, went, gave',
            'is, go, gives',
            'were, gone, given',
            'will be, going, gave',
          ],
          correctIndex: 0,
          explanation: 'TG p.187 Act 3A: 10. was; 11. went; 12. gave.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3A & 3B: Visiting Pagodas at Pchum Ben',
          question: 'What advice did Piseth give Paul before visiting pagodas, and how should exchange students greet elders?',
          choices: [
            'Wear appropriate clothes and no hat; greet people by pressing hands together (not a handshake)',
            'Wear a cap and shorts; greet elders with a high five',
            'Wear heavy winter coats; never speak at pagodas',
            'Bring matches and tents; wear sunglasses inside',
          ],
          correctIndex: 0,
          explanation: 'SB & TG p.188 Act 3A/3B: Wear appropriate/proper clothes and no hat; greet by pressing hands together (not a handshake).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4 #1 & #2: "We\'ve run out of milk at home." / "I need to buy a book, but it\'s so expensive."',
          question: 'Which immediate offers using "will" match these two problems?',
          choices: [
            'I\'ll buy you some. / I\'ll lend you some money.',
            'I\'ll break your bike. / I\'ll sell your book.',
            'I\'ll drink the milk. / I\'ll hide your money.',
            'I bought some yesterday. / I lent you last year.',
          ],
          correctIndex: 0,
          explanation: 'TG p.188 Act 4: #1 I\'ll buy you some; #2 I\'ll lend you some money.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4 #3, #4 & #5: Bike broken, cooking a lot of food, setting up a tent',
          question: 'Which immediate offers match Problems 3, 4, and 5?',
          choices: [
            'I\'ll fix it for you (bike); I\'ll help you (cooking); I\'ll show you (tent)',
            'I\'ll show you (bike); I\'ll fix it (cooking); I\'ll lend money (tent)',
            'I\'ll buy milk (bike); I\'ll sleep (cooking); I\'ll run (tent)',
            'I won\'t help (bike); I won\'t eat (cooking); I won\'t go (tent)',
          ],
          correctIndex: 0,
          explanation: 'TG p.188 Act 4: #3 I\'ll fix it for you; #4 I\'ll help you; #5 I\'ll show you.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 5 (Page 189): Comparing Greenland, Iceland, and Singapore',
          question: 'Which country has the LARGEST area, and which has the LARGEST population?',
          choices: [
            'Greenland has the largest area (2.166M km²); Singapore has the largest population (~5.61 million)',
            'Singapore has the largest area; Greenland has the largest population',
            'Iceland has the largest area; Iceland has the largest population',
            'Greenland has both the largest area and largest population',
          ],
          correctIndex: 0,
          explanation: 'SB & TG p.189 Act 5: Greenland is the largest (2.166M km²) and coldest; Singapore is the smallest (719 km²) with the largest population (5.61M).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 5 (Page 189): Summer temperatures in Greenland vs Iceland vs Singapore',
          question: 'Which comparison is TRUE according to the text?',
          choices: [
            'Iceland (13–25°C in summer) is warmer than Greenland (0–10°C in summer), and Singapore (31–33°C) is the hottest',
            'Greenland is hotter than Singapore all year round',
            'Iceland is colder than Greenland in summer',
            'Singapore is larger than Iceland in land area',
          ],
          correctIndex: 0,
          explanation: 'SB & TG p.189 Act 5: Greenland is colder than Iceland in summer; Singapore is hotter than both.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 7 #1 & #2: Passive Facts',
          question: 'Which passive sentences are grammatically accurate for Wales/Queen Elizabeth II and the Colosseum?',
          choices: [
            'Queen Elizabeth II was gifted a home by the people of Wales; the Colosseum is visited by over 4 million tourists every year',
            'Queen Elizabeth II is gifted a home; the Colosseum was visited every year',
            'Queen Elizabeth II gifted a home; the Colosseum visits tourists',
            'Queen Elizabeth II were gifted a home; the Colosseum are visited',
          ],
          correctIndex: 0,
          explanation: 'TG p.190 Act 7: #1 past passive "was gifted"; #2 present passive "is visited" (every year).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 7 #7 & #8: 1973 Mobile Phone & 1960s Video Game Console',
          question: 'Who made the first ever mobile phone call in 1973 in New York City?',
          choices: [
            'Martin Cooper (to his rival)',
            'Chef George Crum',
            'Gustave Eiffel',
            'King Suryavarman II',
          ],
          correctIndex: 0,
          explanation: 'SB & TG p.190 Act 7 #7: The first ever mobile phone call was made by Martin Cooper in 1973 in New York City to his rival.',
        ),
      ],
    ),
    'game_35_3': const SentenceBuilderGameSpec(
      title: 'Will Offers, Comparisons & Passive',
      subtitle: 'Unit 35 • Grammar Extension',
      instructions:
          'Build brand-new will offers, world comparisons, passive facts, and reported speech!',
      completionTitle: 'extension Builder Complete!',
      completionSubtitle:
          'You mastered Unit 35 grammar!',
      items: [
        SentenceBuilderItem(
          prompt: 'Build an immediate offer with "will" for someone carrying a heavy suitcase:',
          wordTiles: ['I\'ll', 'carry', 'that', 'heavy', 'suitcase', 'upstairs', 'for', 'you.'],
          answerSentence: 'I\'ll carry that heavy suitcase upstairs for you.',
          explanation: 'Use "I\'ll + base verb" for a spontaneous offer made at the moment of speaking.',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the right Present Simple & Past Simple pair: "Our school _____ a cultural fair every October, and last year we _____ guests from Japan."',
          choiceOptions: [
            'held / invite',
            'holds / invited',
            'hold / invited',
            'is holding / invites',
          ],
          correctChoiceIndex: 1,
          answerSentence: 'Our school holds a cultural fair every October, and last year we invited guests from Japan.',
          explanation: '"every October" is a regular habit (holds); "last year" is a finished past time (invited).',
        ),
        SentenceBuilderItem(
          prompt: 'Build a comparative sentence comparing Tokyo and Phnom Penh:',
          wordTiles: ['Tokyo', 'has', 'a', 'much', 'larger', 'population', 'than', 'Phnom', 'Penh.'],
          answerSentence: 'Tokyo has a much larger population than Phnom Penh.',
          explanation: 'Comparative adjective + "than": "larger population than".',
        ),
        SentenceBuilderItem(
          prompt: 'Build a superlative fact about Lake Baikal:',
          wordTiles: ['Lake', 'Baikal', 'is', 'the', 'deepest', 'freshwater', 'lake', 'in', 'the', 'world.'],
          answerSentence: 'Lake Baikal is the deepest freshwater lake in the world.',
          explanation: 'Short-adjective superlative: "the + adjective-est" ("the deepest").',
        ),
        SentenceBuilderItem(
          prompt: 'Build a present passive sentence about Cambodian silk:',
          wordTiles: ['Traditional', 'silk', 'scarves', 'are', 'woven', 'by', 'skilled', 'villagers.'],
          answerSentence: 'Traditional silk scarves are woven by skilled villagers.',
          explanation: 'Plural present passive uses "are + past participle (woven)".',
        ),
        SentenceBuilderItem(
          prompt: 'Build a past passive sentence about an ancient bridge:',
          wordTiles: ['The', 'ancient', 'stone', 'bridge', 'was', 'built', 'over', 'eight', 'centuries', 'ago.'],
          answerSentence: 'The ancient stone bridge was built over eight centuries ago.',
          explanation: 'Singular past passive uses "was + past participle (built)".',
        ),
        SentenceBuilderItem(
          prompt: 'Report Rathana\'s words: "I am preparing a presentation about ASEAN festivals."',
          choiceOptions: [
            'Rathana said that he is preparing a presentation about ASEAN festivals.',
            'Rathana said that he was preparing a presentation about ASEAN festivals.',
            'Rathana told that he prepared a presentation about ASEAN festivals.',
            'Rathana said that I was preparing a presentation about ASEAN festivals.',
          ],
          correctChoiceIndex: 1,
          answerSentence: 'Rathana said that he was preparing a presentation about ASEAN festivals.',
          explanation: 'In reported speech: "I am preparing" -> "he was preparing".',
        ),
        SentenceBuilderItem(
          prompt: 'Build the subject question for: "The school principal welcomed the exchange students at the airport."',
          wordTiles: ['Who', 'welcomed', 'the', 'exchange', 'students', 'at', 'the', 'airport?'],
          answerSentence: 'Who welcomed the exchange students at the airport?',
          explanation: 'Asks for the subject ("The school principal") -> "Who + past verb".',
        ),
      ],
    ),
    'game_35_4': const WordScrambleGameSpec(
      title: 'Culture, Geography & History Scramble',
      subtitle: 'Unit 35 • Vocabulary Extension',
      instructions:
          'Unscramble 10 new words about travel, culture, geography, and history!',
      completionTitle: 'Vocabulary Extension Complete!',
      completionSubtitle:
          'You unscrambled all 10 new Unit 35 extension words!',
      items: [
        WordScrambleItem(
          targetWord: 'tradition',
          clue: 'Custom or belief passed down from older to younger generations.',
          meaning: 'Cultural practice',
          imageAsset: 'assets/starter_images/u35_1.jpg',
          hint: '9 letters: t r a d _ t _ o n',
        ),
        WordScrambleItem(
          targetWord: 'hospitality',
          clue: 'Warm and friendly welcome given to guests and travellers.',
          meaning: 'Friendly guest welcome',
          imageAsset: 'assets/starter_images/u35_1.jpg',
          hint: '11 letters: h o s p _ t a l _ t y',
        ),
        WordScrambleItem(
          targetWord: 'festival',
          clue: 'Special public celebration with food, music, and ceremonies.',
          meaning: 'Cultural celebration',
          imageAsset: 'assets/starter_images/u35_1.jpg',
          hint: '8 letters: f e s _ _ v a l',
        ),
        WordScrambleItem(
          targetWord: 'souvenir',
          clue: 'Small gift bought during a trip to help remember a place.',
          meaning: 'Travel keepsake',
          imageAsset: 'assets/starter_images/u35_1.jpg',
          hint: '8 letters: s o u _ e n _ r',
        ),
        WordScrambleItem(
          targetWord: 'climate',
          clue: 'Usual weather pattern of a country over many years.',
          meaning: 'Typical weather pattern',
          imageAsset: 'assets/starter_images/u35_2.jpg',
          hint: '7 letters: c l _ m _ t e',
        ),
        WordScrambleItem(
          targetWord: 'island',
          clue: 'Piece of land surrounded completely by water.',
          meaning: 'Water-surrounded land',
          imageAsset: 'assets/starter_images/u35_2.jpg',
          hint: '6 letters: i s _ _ n d',
        ),
        WordScrambleItem(
          targetWord: 'landmark',
          clue: 'Famous building or monument that helps identify a city.',
          meaning: 'Famous city site',
          imageAsset: 'assets/starter_images/u35_2.jpg',
          hint: '8 letters: l a n d _ _ r k',
        ),
        WordScrambleItem(
          targetWord: 'currency',
          clue: 'System of money used in a country, like the riel or dollar.',
          meaning: 'National money',
          imageAsset: 'assets/starter_images/u35_2.jpg',
          hint: '8 letters: c u r _ e n _ y',
        ),
        WordScrambleItem(
          targetWord: 'passport',
          clue: 'Official travel booklet needed to enter another country.',
          meaning: 'International ID book',
          imageAsset: 'assets/starter_images/unit35_cover.jpg',
          hint: '8 letters: p a s s _ _ r t',
        ),
        WordScrambleItem(
          targetWord: 'fluent',
          clue: 'Able to speak a second language smoothly and easily.',
          meaning: 'Speaking smoothly',
          imageAsset: 'assets/starter_images/unit35_cover.jpg',
          hint: '6 letters: f l _ _ n t',
        ),
      ],
    ),
  },
  readAlongPassages: [
    // =========================================================================
    // UNIT 31A READ-ALONG PASSAGES
    // =========================================================================
    ReadAlongPassageModel(
      id: 'read_31a_penicillin_part1',
      unitId: '31A',
      title: 'Unit 31A Reading 1: Fleming\'s Accidental Discovery (Page 169)',
      characterName: 'Lynn\'s Poster (Part 1)',
      passageText:
          'Penicillin is a type of anti-biotic medicine that destroys bacteria in our bodies. '
          'Did you know Alexander Fleming first discovered penicillin by accident in 1928? '
          'In other words, he did not really plan to create this life-changing medicine. '
          'In 1928, Dr. Fleming left his laboratory in a big mess filled with old food, dirty tubes and dishes and then went away for holiday to the seaside with his family. '
          'When he returned to his laboratory, he noticed one of his dirty dishes had disgusting green mould on it. '
          'Through his investigation, the bacteria all around the green mould in the dish were dead. '
          'Dr. Fleming discovered that the mould killed the bacteria and he called it penicillin.',
      maxPoints: 10,
    ),
    ReadAlongPassageModel(
      id: 'read_31a_penicillin_part2',
      unitId: '31A',
      title: 'Unit 31A Reading 2: Dr. Chain, Dr. Florey & Public Use (Page 170)',
      characterName: 'Lynn\'s Poster (Part 2)',
      passageText:
          'Dr. Fleming\'s discovery remained unnoticed until ten years later. '
          'In 1938, a German scientist named Dr. Chain read Dr. Fleming\'s paper about his discovery of penicillin and became impressed. '
          'Dr. Chain, who was working at Oxford University, thought the idea was brilliant. '
          'He shared the news with his Australian friend named Dr. Florey. Together, they tested if penicillin could truly kill infection. '
          'The result of the test proved that it could! To make it available for as many people as possible, penicillin was produced in factories and tested for safety before putting it into public use. '
          'Since 1945, penicillin has been one of the most useful anti-biotics and has saved millions of lives.',
      maxPoints: 10,
    ),

    // =========================================================================
    // UNIT 31B READ-ALONG PASSAGES
    // =========================================================================
    ReadAlongPassageModel(
      id: 'read_31b_competition',
      unitId: '31B',
      title: 'Unit 31B Reading 1: Annual School Quiz Competition (Pages 172–173)',
      characterName: 'Quiz Host, Lynn & John',
      passageText:
          'Welcome to our annual school competition! Today Team A from class 8A — Lynn, Jenny, and John — competes against Team B from class 8B — Diana, Rose, and Sammy. '
          'Round 1 is science: Mercury is the closest planet to the sun, Albert Einstein developed the theory of relativity, and light waves can travel faster than sound waves. '
          'Round 2 is geography: Russia has the biggest land area, Oceania is the smallest continent, and the Mekong River flows across six countries in Asia. '
          'Round 3 is about an important discovery: Dr. Fleming discovered penicillin in 1928, and it has become widely available since 1945. Team A wins today\'s competition!',
      maxPoints: 10,
    ),
    ReadAlongPassageModel(
      id: 'read_31b_einstein_bio',
      unitId: '31B',
      title: 'Unit 31B Reading 2: Albert Einstein Biography (Pages 174, 193 & 196)',
      characterName: 'Student A & Student B Combined',
      passageText:
          'Albert Einstein is a well-known name in physics. He is one of the greatest scientists of all time. '
          'His most famous discovery is the Theory of Relativity. Einstein\'s discovery has changed the world of science ever since. '
          'Einstein was born in 1897 in Germany. Young Einstein had some speech problems and did not talk until he was around four years old. '
          'That was why his parents and some other people thought he was not very intelligent. '
          'He didn\'t like school, but he loved reading and studying on his own. '
          'Later on, he was known for his extraordinary intelligence and understanding in science. '
          'He published over 300 scientific papers within his lifetime. In 1921, he received the Nobel Prize for his contributions and discoveries in physics.',
      maxPoints: 10,
    ),

    // =========================================================================
    // UNIT 32 READ-ALONG PASSAGES
    // =========================================================================
    ReadAlongPassageModel(
      id: 'read_32_liya_gym',
      unitId: '32',
      title: 'Unit 32 Reading 1: Liya\'s ABC Gym Post (Page 175)',
      characterName: 'Liya (ABC Gym Trainer)',
      passageText:
          'Hi, I\'m Liya, and I\'m a trainer at ABC gym! '
          'I received some questions about how to know if you should go to the gym. '
          'Instead of asking me, I need you to answer my questions. '
          'You get tired easily, don\'t you? You also can\'t sleep very well at night, can you? '
          'You like eating sweets and fast food, don\'t you? You like to take a nap in the afternoon, don\'t you? '
          'You don\'t have any muscles, do you? Your stomach is too big, isn\'t it? '
          'If most of your answers are yes, you really need to go to the gym!',
      maxPoints: 10,
    ),
    ReadAlongPassageModel(
      id: 'read_32_wright_brothers',
      unitId: '32',
      title: 'Unit 32 Reading 2: The First Airplane — Wright Brothers (Pages 177, 193 & 196)',
      characterName: 'Student B + Student A Story',
      passageText:
          'After learning of the glider flight from Otto Lilienthal, who was a German engineer, the Wright brothers were inspired to design and fly the first aircraft. '
          'To start with, the brothers researched the science of building aircrafts in 1899. '
          'After reading many books, they noted down the problems and discussed some solutions, which they thought would work. '
          'During this time, they built an aircraft that looked like a kite. '
          'They flew it at Kitty Hawk, North Carolina where there were always high winds from the ocean. '
          'This helped them learn how to control the flight. After the experiment, the brothers noticed that the data didn\'t meet the targets, which they wanted to see. '
          'Then, they tried out over two hundred different wings and models to gather new data, and finally built a successful aircraft in 1902.',
      maxPoints: 10,
    ),

    // =========================================================================
    // UNIT 33 READ-ALONG PASSAGES
    // =========================================================================
    ReadAlongPassageModel(
      id: 'read_33_life_cycles',
      unitId: '33',
      title: 'Unit 33 Reading 1: Beetle, Frog & Butterfly Life Cycles (Pages 181–182)',
      characterName: 'Life Cycle Narrator',
      passageText:
          'First, the adult beetle produces some eggs. Then, a larva is born from the eggs, but it isn\'t a beetle yet. '
          'After that, the larva turns into a pupa. Finally, the pupa becomes an adult beetle. '
          'For a frog, first the adult frog produces a lot of eggs stuck together, called frogspawn. '
          'Then, tadpoles are born from the frogspawn. Next, the tadpole grows legs. '
          'After that, the tadpole with legs changes into a baby frog, called a froglet. Finally, the froglet turns into an adult frog. '
          'For a butterfly, first the adult butterfly produces eggs. After that, a caterpillar is born. Next, the caterpillar turns into a pupa. Finally, the pupa becomes an adult butterfly.',
      maxPoints: 10,
    ),
    ReadAlongPassageModel(
      id: 'read_33_reported_news',
      unitId: '33',
      title: 'Unit 33 Reading 2: Reported Speech & Nature News (Page 182)',
      characterName: 'Student Reporter',
      passageText:
          'The fisherman said that people were overfishing the rivers in his area. '
          'The teacher said that polar bears lived in very cold places, and that frogs had a very interesting life cycle. '
          'My neighbour said that the floods always came to our village in September, and the farmer said that the droughts always killed the food in his fields. '
          'The hotel owner said that they didn\'t wash the towels every day because he wanted to save water. '
          'The villagers said that they worried a lot about forest fires near their village, and Tim\'s mum said that she recycled all of her paper, metal and glass.',
      maxPoints: 10,
    ),

    // =========================================================================
    // UNIT 34 READ-ALONG PASSAGES
    // =========================================================================
    ReadAlongPassageModel(
      id: 'read_34_monarchy_dialogue',
      unitId: '34',
      title: 'Unit 34 Reading 1: Lina & Tony\'s Monarchy Dialogue (Page 185)',
      characterName: 'Lina & Tony',
      passageText:
          'Lina: Did you like our history lesson today about kings and queens? '
          'Did you know that Prince William worked as a search and rescue pilot for the military? '
          'And he and Kate met while they were studying at St. Andrews University in Scotland. '
          'Tony: Wait a minute. Scotland? Isn\'t that where the Loch Ness monster lives? I wonder if they have seen the monster. '
          'Lina: Well, King Sihanouk directed films, wrote songs and played the saxophone. '
          'Tony: My favourite monarch is Queen Christina of Sweden. She died a long time ago, but I have just read about her. '
          'She was famous because she didn\'t like wearing the clothes that queens were supposed to wear at the time.',
      maxPoints: 10,
    ),
    ReadAlongPassageModel(
      id: 'read_34_island_bottle',
      unitId: '34',
      title: 'Unit 34 Reading 2: The 100-Year-Old Bottle Island Adventure (Pages 183–184)',
      characterName: 'Adventure Guide',
      passageText:
          'Congratulations! You won an adventure for finding this 100-year-old bottle! '
          'You are going to live on an island with two friends for a week. '
          'You need to decide what to bring in order of importance. '
          'Make sure you bring everything you need or you will not be able to get out of the island! '
          'We must bring matches because they are useful for making a fire. '
          'We should also bring clean water, a tent, a map, a torch, and a pocket knife so we can stay safe.',
      maxPoints: 10,
    ),

    // =========================================================================
    // UNIT 35 READ-ALONG PASSAGES
    // =========================================================================
    ReadAlongPassageModel(
      id: 'read_35_paul_pchum_ben',
      unitId: '35',
      title: 'Unit 35 Reading 1: Paul\'s Pchum Ben Visit to Cambodia (Pages 187–188)',
      characterName: 'Paul (Exchange Student)',
      passageText:
          'My name is Paul. I am from England and I have some friends in Cambodia through school projects. '
          'Last September, my school arranged some exchange programs and I got the chance to visit Cambodia! '
          'I usually feel nervous every time I travel without my parents, but I only felt excited for my trip to Cambodia. '
          'I stayed with a Cambodian host family during my trip. Their son Piseth was with me everywhere I went and he gave me useful advice about Cambodian customs. '
          'In Cambodia, Pchum Ben is a national celebration when families go to pagodas, so my host family took me to a pagoda with them twice. '
          'Piseth told me to wear appropriate clothes and not to wear a hat. I really had a great time and learnt many things about Cambodia.',
      maxPoints: 10,
    ),
    ReadAlongPassageModel(
      id: 'read_35_greenland_iceland_singapore',
      unitId: '35',
      title: 'Unit 35 Reading 2: Greenland, Iceland & Singapore (Page 189)',
      characterName: 'Geography Reader',
      passageText:
          'Greenland is in fact not very green! A large area is covered in snow, and there are less than 60,000 people living there. '
          'The area of Greenland is about 2.166 million square kilometres, and it is almost always cold at about minus 10 degrees. '
          'Iceland is a country in Europe with an area of about 103,000 square kilometres and about 357,050 people. '
          'In summer months, the weather can be between 13 and 15 degrees and sometimes goes up to 25 degrees. '
          'Singapore is one of the most modern countries in Asia. Its area is only about 719 square kilometres, with a population around 5.61 million, and hot weather around 31 to 33 degrees all year round.',
      maxPoints: 10,
    ),
  ],
  unitTests: [
    // =========================================================================
    // UNIT 31 TESTS (Test 1 + Test 2)
    // =========================================================================
    UnitTestModel(
      id: 'test_unit_31_1',
      unitId: '31',
      title: 'Unit 31 — Test 1',
      description:
          'Covers Unit 31A & 31B (Book Pages 169–174, 193 & 196): Object questions, subject questions, Lynn\'s Penicillin poster, School Quiz Bowl, and Albert Einstein info-gap.',
      accessCode: '3121',
      grammarQuestions: [
        TestQuestionItem(
          id: 'g_31_1_1',
          prompt: '1. According to the Unit 31A Look Box, what does an object question ask for?',
          options: [
            'The object of the answer',
            'Always the subject at the start of the sentence',
            'Only a yes/no response',
            'A sentence without any verb',
          ],
          correctAnswer: 'The object of the answer',
          correctIndex: 0,
          explanation: 'Look Box (p.170): "Object Questions: are common questions that we ask for the object of the answer."',
        ),
        TestQuestionItem(
          id: 'g_31_1_2',
          prompt: '2. In "The penicillin destroys the bacteria." (Activity 3 Example), which part is the object?',
          options: [
            'The penicillin',
            'the bacteria',
            'destroys',
            'the',
          ],
          correctAnswer: 'the bacteria',
          correctIndex: 1,
          explanation: 'Activity 3 Example (p.170): "The penicillin destroys the bacteria. -> object: the bacteria".',
        ),
        TestQuestionItem(
          id: 'g_31_1_3',
          prompt: '3. Choose the correct object question for: "An octopus has eight arms." (Activity 4 Example)',
          options: [
            'What has eight arms?',
            'Which animal has eight arms?',
            'How many arms does an octopus have?',
            'Who has eight arms?',
          ],
          correctAnswer: 'How many arms does an octopus have?',
          correctIndex: 2,
          explanation: 'Activity 4 Example (p.171): "How many arms does an octopus have?" asks for the object ("eight arms").',
        ),
        TestQuestionItem(
          id: 'g_31_1_4',
          prompt: '4. Choose the correct object question for: "A baby bear is called a cub." (Activity 4 #6)',
          options: [
            'Which animal is called a cub?',
            'Who is a baby bear?',
            'What does a cub eat?',
            'What is a baby bear called?',
          ],
          correctAnswer: 'What is a baby bear called?',
          correctIndex: 3,
          explanation: 'TG p.171 Act 4 #6: "What is a baby bear called?"',
        ),
        TestQuestionItem(
          id: 'g_31_1_5',
          prompt: '5. In Activity 5 (Unit 31A), which numbers are the THREE object questions?',
          options: [
            'Questions 2, 3, and 5',
            'Questions 1, 4, and 6',
            'Questions 1, 2, and 7',
            'Questions 4, 6, and 7',
          ],
          correctAnswer: 'Questions 2, 3, and 5',
          correctIndex: 0,
          explanation: 'TG p.171 Act 5: "Object questions: question 2, 3, and 5." (1, 4, 6, and 7 are subject questions.)',
        ),
        TestQuestionItem(
          id: 'g_31_1_6',
          prompt: '6. According to the Unit 31B Look Box, what is the subject in "Mercury is the closest to the sun."?',
          options: [
            'the sun',
            'Mercury',
            'closest',
            'is',
          ],
          correctAnswer: 'Mercury',
          correctIndex: 1,
          explanation: 'Look Box (p.173): "Mercury is the subject of the answer."',
        ),
        TestQuestionItem(
          id: 'g_31_1_7',
          prompt: '7. Make a SUBJECT question for: "Chef George Crum invented potato chips." (Unit 31B Activity 4 #1)',
          options: [
            'What did Chef George Crum invent?',
            'When did he invent potato chips?',
            'Who invented potato chips?',
            'How did he make potato chips?',
          ],
          correctAnswer: 'Who invented potato chips?',
          correctIndex: 2,
          explanation: 'TG p.174 Act 4 #1 Subject Question: "Who invented potato chips?"',
        ),
        TestQuestionItem(
          id: 'g_31_1_8',
          prompt: '8. Make a SUBJECT question for: "Prasat Bayon has over 200 smiling stone faces." (Unit 31B Activity 4 #2)',
          options: [
            'How many smiling stone faces does Prasat Bayon have?',
            'Where is Prasat Bayon?',
            'What does Prasat Bayon look like?',
            'Which temple has over 200 smiling stone faces?',
          ],
          correctAnswer: 'Which temple has over 200 smiling stone faces?',
          correctIndex: 3,
          explanation: 'TG p.174 Act 4 #2 Subject Question: "Which temple has over 200 smiling stone faces?"',
        ),
        TestQuestionItem(
          id: 'g_31_1_9',
          prompt: '9. Which Einstein info-gap question from Unit 31B Activity 5A is a SUBJECT question?',
          options: [
            'Who is a well-known name in physics?',
            'When was Einstein born?',
            'What did Einstein love doing?',
            'When did he receive the Nobel Prize?',
          ],
          correctAnswer: 'Who is a well-known name in physics?',
          correctIndex: 0,
          explanation: 'TG p.174 Act 5A Student A #1: "Who is a well-known name in physics?" asks for the subject (Albert Einstein).',
        ),
        TestQuestionItem(
          id: 'g_31_1_10',
          prompt: '10. Which questions in Unit 31B Activity 2B (1–8) are SUBJECT questions?',
          options: [
            'Questions 5, 7, and 8',
            'Questions 1, 2, 3, 4, and 6',
            'Questions 1, 5, and 8',
            'Questions 2, 4, and 7',
          ],
          correctAnswer: 'Questions 1, 2, 3, 4, and 6',
          correctIndex: 1,
          explanation: 'TG p.173 Act 3B: Subject questions are Questions 1, 2, 3, 4, and 6.',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'v_31_1_1',
          prompt: '1. In Unit 31A Activity 1A, which statement is FALSE?',
          options: [
            'An octopus has eight arms.',
            'The Sahara Desert is in Africa.',
            'The longest river in the world is Mekong River.',
            'A baby bear is called a cub.',
          ],
          correctAnswer: 'The longest river in the world is Mekong River.',
          correctIndex: 2,
          explanation: 'TG p.169 Act 1: False — the longest river in the world is the Nile River.',
        ),
        TestQuestionItem(
          id: 'v_31_1_2',
          prompt: '2. According to Unit 31A Activity 1, where is Hawaii located?',
          options: [
            'in the Indian Ocean',
            'in the Sahara Desert',
            'in the Mekong River',
            'in the Pacific Ocean',
          ],
          correctAnswer: 'in the Pacific Ocean',
          correctIndex: 3,
          explanation: 'TG p.169 Act 1 #3: Hawaii is located in the Pacific Ocean.',
        ),
        TestQuestionItem(
          id: 'v_31_1_3',
          prompt: '3. On Lynn\'s Penicillin poster (Unit 31A), which word means "when someone is affected by dangerous bacteria"?',
          options: ['infection', 'laboratory', 'investigation', 'mould'],
          correctAnswer: 'infection',
          correctIndex: 0,
          explanation: 'TG p.169 Act 2A #5: infection.',
        ),
        TestQuestionItem(
          id: 'v_31_1_4',
          prompt: '4. On Lynn\'s poster, which word means "amazed by something"?',
          options: ['accidental', 'impressed', 'messy', 'unnoticed'],
          correctAnswer: 'impressed',
          correctIndex: 1,
          explanation: 'TG p.169 Act 2A #4: impressed.',
        ),
        TestQuestionItem(
          id: 'v_31_1_5',
          prompt: '5. Who was Dr. Florey on Lynn\'s Penicillin poster?',
          options: [
            'the inventor of Microsoft',
            'a doctor from the Mekong River',
            'an Australian scientist who tested penicillin with Dr. Chain',
            'a chef who invented potato chips',
          ],
          correctAnswer: 'an Australian scientist who tested penicillin with Dr. Chain',
          correctIndex: 2,
          explanation: 'Poster p.170: Dr. Chain shared the news with his Australian friend named Dr. Florey.',
        ),
        TestQuestionItem(
          id: 'v_31_1_6',
          prompt: '6. In Unit 31B Activity 2B, who developed the theory of relativity?',
          options: [
            'Dr. Alexander Fleming',
            'Chef George Crum',
            'Dr. Florey',
            'Albert Einstein',
          ],
          correctAnswer: 'Albert Einstein',
          correctIndex: 3,
          explanation: 'TG p.173 Act 2B #1: Albert Einstein developed the theory of relativity.',
        ),
        TestQuestionItem(
          id: 'v_31_1_7',
          prompt: '7. In the Unit 31B Activity 5A info-gap, which country was Albert Einstein born in?',
          options: ['Germany', 'England', 'Australia', 'Sweden'],
          correctAnswer: 'Germany',
          correctIndex: 0,
          explanation: 'SB p.174/193 (Student A): "Einstein was born in 1897 in Germany."',
        ),
        TestQuestionItem(
          id: 'v_31_1_8',
          prompt: '8. Why did people think young Einstein was not very intelligent?',
          options: [
            'He could not read any books until age twenty',
            'He had some speech problems and did not talk until around four years old',
            'He never went to Germany',
            'He refused to win any prizes',
          ],
          correctAnswer: 'He had some speech problems and did not talk until around four years old',
          correctIndex: 1,
          explanation: 'SB p.174 & p.196: Young Einstein had some speech problems and did not talk until he was around four years old.',
        ),
        TestQuestionItem(
          id: 'v_31_1_9',
          prompt: '9. What did young Einstein love doing even though he didn\'t like school?',
          options: [
            'playing football every afternoon',
            'making potato chips',
            'reading and studying on his own',
            'visiting laboratories at the seaside',
          ],
          correctAnswer: 'reading and studying on his own',
          correctIndex: 2,
          explanation: 'SB p.196 (Student B): "He didn\'t like school, but he loved reading and studying on his own."',
        ),
        TestQuestionItem(
          id: 'v_31_1_10',
          prompt: '10. What prize did Einstein receive in 1921 for his contributions and discoveries in physics?',
          options: [
            'Olympic Medal',
            'School Quiz Bell',
            'Wright Flight Award',
            'Nobel Prize',
          ],
          correctAnswer: 'Nobel Prize',
          correctIndex: 3,
          explanation: 'SB p.193 & p.196: In 1921, he received the Nobel Prize for his contributions and discoveries in physics.',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'p_31_1_1',
          word: 'laboratory',
          phoneticHint: '4–5 syllables: la-BOR-a-to-ry',
          imagePaths: ['assets/starter_images/u31a_1.jpg'],
        ),
        VocabWord(
          id: 'p_31_1_2',
          word: 'penicillin',
          phoneticHint: '4 syllables: pen-i-CIL-lin',
          imagePaths: ['assets/starter_images/unit31a_cover.jpg'],
        ),
        VocabWord(
          id: 'p_31_1_3',
          word: 'competition',
          phoneticHint: '4 syllables: com-pe-TI-tion',
          imagePaths: ['assets/starter_images/u31b_1.jpg'],
        ),
        VocabWord(
          id: 'p_31_1_4',
          word: 'relativity',
          phoneticHint: '5 syllables: rel-a-TIV-i-ty',
          imagePaths: ['assets/starter_images/u31b_1.jpg'],
        ),
        VocabWord(
          id: 'p_31_1_5',
          word: 'extraordinary',
          phoneticHint: '5–6 syllables: ex-TRAOR-di-na-ry',
          imagePaths: ['assets/starter_images/u31b_2.jpg'],
        ),
      ],
    ),
    UnitTestModel(
      id: 'test_unit_31_2',
      unitId: '31',
      title: 'Unit 31 — Test 2',
      description:
          'Extension test for Unit 31: Subject vs object question grammar, auxiliary rules, and extended science & world-knowledge vocabulary.',
      accessCode: '3122',
      grammarQuestions: [
        TestQuestionItem(
          id: 'g_31_2_1',
          prompt: '1. Why does the question "Who discovered X-rays?" NOT use the auxiliary verb "did"?',
          options: [
            'Because "Who" is the subject of the verb "discovered"',
            'Because "discovered" is a present simple verb',
            'Because past questions never use "did" in English',
            'Because "X-rays" is the subject of the sentence',
          ],
          correctAnswer: 'Because "Who" is the subject of the verb "discovered"',
          correctIndex: 0,
          explanation: 'In a subject question, the question word ("Who") acts as the subject, so we do not add do/does/did.',
        ),
        TestQuestionItem(
          id: 'g_31_2_2',
          prompt: '2. In "The astronomy club observed Saturn\'s rings last night.", which question asks for the OBJECT?',
          options: [
            'Which club observed Saturn\'s rings last night?',
            'What did the astronomy club observe last night?',
            'Who observed Saturn\'s rings last night?',
            'What happened last night?',
          ],
          correctAnswer: 'What did the astronomy club observe last night?',
          correctIndex: 1,
          explanation: '"Saturn\'s rings" is the direct object -> "What did the astronomy club observe last night?".',
        ),
        TestQuestionItem(
          id: 'g_31_2_3',
          prompt: '3. Choose the grammatically correct OBJECT question for: "Dr. Sokha presented her research to the medical team."',
          options: [
            'Who presented her research to the medical team?',
            'Who did present her research to the medical team?',
            'Who did Dr. Sokha present her research to?',
            'What presented Dr. Sokha to the medical team?',
          ],
          correctAnswer: 'Who did Dr. Sokha present her research to?',
          correctIndex: 2,
          explanation: 'Asking about the object of "to" requires "Who did + subject + base verb + to?".',
        ),
        TestQuestionItem(
          id: 'g_31_2_4',
          prompt: '4. Which of these four questions is a SUBJECT question?',
          options: [
            'Where do emperor penguins spend the winter?',
            'How many moons does Jupiter have?',
            'When did humans first land on the moon?',
            'Which instrument measures air pressure?',
          ],
          correctAnswer: 'Which instrument measures air pressure?',
          correctIndex: 3,
          explanation: '"Which instrument" is the subject of "measures" (no do/does/did).',
        ),
        TestQuestionItem(
          id: 'g_31_2_5',
          prompt: '5. Spot the grammar mistake: "Which student did win the first prize in yesterday\'s science fair?"',
          options: [
            'It is a subject question, so it should be "Which student won the first prize...?"',
            'It should use "does win" instead of "did win"',
            'It should put "yesterday" before "Which"',
            'It should use "winning" after "did"',
          ],
          correctAnswer: 'It is a subject question, so it should be "Which student won the first prize...?"',
          correctIndex: 0,
          explanation: 'Subject questions in the past simple use the past verb ("won") without "did".',
        ),
        TestQuestionItem(
          id: 'g_31_2_6',
          prompt: '6. Complete the pair: "_____ wrote that biography?" (Subject Q) vs "_____ did she write about?" (Object Q)',
          options: [
            'What / Which',
            'Who / Who',
            'Did / Was',
            'Where / Why',
          ],
          correctAnswer: 'Who / Who',
          correctIndex: 1,
          explanation: '"Who wrote...?" asks for the writer (subject); "Who did she write about?" asks for the person described (object).',
        ),
        TestQuestionItem(
          id: 'g_31_2_7',
          prompt: '7. Make an object question for the underlined part: "An adult elephant drinks about 150 litres of water every day." (underlined: about 150 litres of water)',
          options: [
            'Which animal drinks water every day?',
            'How many elephants drink water every day?',
            'How much water does an adult elephant drink every day?',
            'Where does an adult elephant drink water?',
          ],
          correctAnswer: 'How much water does an adult elephant drink every day?',
          correctIndex: 2,
          explanation: 'Water is uncountable, so we ask "How much water does an adult elephant drink every day?".',
        ),
        TestQuestionItem(
          id: 'g_31_2_8',
          prompt: '8. In "Strong winds damaged the old wooden bridge during the storm.", what is the subject and what is the direct object?',
          options: [
            'Subject: the old wooden bridge | Object: Strong winds',
            'Subject: the storm | Object: damaged',
            'Subject: Strong winds | Object: during the storm',
            'Subject: Strong winds | Object: the old wooden bridge',
          ],
          correctAnswer: 'Subject: Strong winds | Object: the old wooden bridge',
          correctIndex: 3,
          explanation: '"Strong winds" did the action (subject); "the old wooden bridge" received the action (direct object).',
        ),
        TestQuestionItem(
          id: 'g_31_2_9',
          prompt: '9. Choose the correct question for the answer: "Vitamin C helps our immune system fight colds." (asking for "Vitamin C")',
          options: [
            'Which vitamin helps our immune system fight colds?',
            'Which vitamin does help our immune system fight colds?',
            'What does Vitamin C help our immune system do?',
            'Why do we take Vitamin C in winter?',
          ],
          correctAnswer: 'Which vitamin helps our immune system fight colds?',
          correctIndex: 0,
          explanation: '"Vitamin C" is the subject, so "Which vitamin helps...?" is the correct subject question.',
        ),
        TestQuestionItem(
          id: 'g_31_2_10',
          prompt: '10. Choose the correct question for the answer: "The team captain rang the bell to answer the bonus clue." (asking for "to answer the bonus clue")',
          options: [
            'Who rang the bell in the final round?',
            'Why did the team captain ring the bell?',
            'What rang during the bonus clue?',
            'Which bell did the team captain ring?',
          ],
          correctAnswer: 'Why did the team captain ring the bell?',
          correctIndex: 1,
          explanation: '"to answer the bonus clue" gives the purpose/reason -> "Why did the team captain ring the bell?".',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'v_31_2_1',
          prompt: '1. Complete the sentence: "Before entering the chemistry _____, every student must put on safety goggles and a white coat."',
          options: ['competition', 'continent', 'laboratory', 'relativity'],
          correctAnswer: 'laboratory',
          correctIndex: 2,
          explanation: 'A chemistry laboratory is where students and scientists conduct experiments.',
        ),
        TestQuestionItem(
          id: 'v_31_2_2',
          prompt: '2. Complete the sentence: "If you do not clean a deep cut on your knee, dangerous germs can cause a painful _____."',
          options: ['investigation', 'discovery', 'prize', 'infection'],
          correctAnswer: 'infection',
          correctIndex: 3,
          explanation: 'An infection happens when harmful bacteria enter a wound or the body.',
        ),
        TestQuestionItem(
          id: 'v_31_2_3',
          prompt: '3. Complete the sentence: "Dropping the glass beaker was completely _____; the student did not mean to break it."',
          options: ['accidental', 'intelligent', 'extraordinary', 'impressed'],
          correctAnswer: 'accidental',
          correctIndex: 0,
          explanation: '"Accidental" describes something that happens by chance without anyone planning it.',
        ),
        TestQuestionItem(
          id: 'v_31_2_4',
          prompt: '4. Complete the sentence: "After a six-month _____ into river pollution, the science team wrote a detailed report for the city."',
          options: ['mould', 'investigation', 'speech', 'calf'],
          correctAnswer: 'investigation',
          correctIndex: 1,
          explanation: 'An investigation is a careful study or examination to discover the facts.',
        ),
        TestQuestionItem(
          id: 'v_31_2_5',
          prompt: '5. Complete the sentence: "The judges at the national science fair were deeply _____ by the students\' solar-powered water pump."',
          options: ['unnoticed', 'accidental', 'impressed', 'dirty'],
          correctAnswer: 'impressed',
          correctIndex: 2,
          explanation: 'To be "impressed" means to admire or feel amazed by how good something is.',
        ),
        TestQuestionItem(
          id: 'v_31_2_6',
          prompt: '6. Complete the sentence: "Washing your hands with soap and warm water before meals helps remove harmful _____."',
          options: ['continents', 'prizes', 'planets', 'bacteria'],
          correctAnswer: 'bacteria',
          correctIndex: 3,
          explanation: 'Bacteria are tiny microscopic organisms that can cause illness if they enter the body.',
        ),
        TestQuestionItem(
          id: 'v_31_2_7',
          prompt: '7. Complete the sentence: "Next month, the university journal will _____ Dr. Chan\'s new article on clean energy."',
          options: ['publish', 'smell', 'destroy', 'flow'],
          correctAnswer: 'publish',
          correctIndex: 0,
          explanation: 'To "publish" means to print or release a paper, book, or article for the public to read.',
        ),
        TestQuestionItem(
          id: 'v_31_2_8',
          prompt: '8. Complete the sentence: "Dolphins are highly _____ sea mammals that can learn complex signals and solve puzzles."',
          options: ['accidental', 'intelligent', 'messy', 'disgusting'],
          correctAnswer: 'intelligent',
          correctIndex: 1,
          explanation: '"Intelligent" means smart and able to learn and understand things easily.',
        ),
        TestQuestionItem(
          id: 'v_31_2_9',
          prompt: '9. Complete the sentence: "The young pianist has _____ talent; she could play difficult classical concerts at age seven."',
          options: ['ordinary', 'dirty', 'extraordinary', 'harmful'],
          correctAnswer: 'extraordinary',
          correctIndex: 2,
          explanation: '"Extraordinary" means remarkable and far beyond what is usual or ordinary.',
        ),
        TestQuestionItem(
          id: 'v_31_2_10',
          prompt: '10. Complete the sentence: "In our high school _____ class, we study how light, heat, electricity, and motion work."',
          options: ['geography', 'history', 'literature', 'physics'],
          correctAnswer: 'physics',
          correctIndex: 3,
          explanation: 'Physics is the branch of science that studies matter, energy, light, and motion.',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'p_31_2_1',
          word: 'electricity',
          phoneticHint: '5 syllables: e-lec-TRIC-i-ty',
          imagePaths: ['assets/starter_images/u31a_1.jpg'],
        ),
        VocabWord(
          id: 'p_31_2_2',
          word: 'atmosphere',
          phoneticHint: '3 syllables: AT-mos-phere (ph = /f/)',
          imagePaths: ['assets/starter_images/u31b_1.jpg'],
        ),
        VocabWord(
          id: 'p_31_2_3',
          word: 'calculator',
          phoneticHint: '4 syllables: CAL-cu-la-tor',
          imagePaths: ['assets/starter_images/u31b_2.jpg'],
        ),
        VocabWord(
          id: 'p_31_2_4',
          word: 'achievement',
          phoneticHint: '3 syllables: a-CHIEVE-ment',
          imagePaths: ['assets/starter_images/unit31b_cover.jpg'],
        ),
        VocabWord(
          id: 'p_31_2_5',
          word: 'thermometer',
          phoneticHint: '4 syllables: ther-MOM-e-ter',
          imagePaths: ['assets/starter_images/u31a_2.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 32 TESTS (Test 1 + Test 2)
    // =========================================================================
    UnitTestModel(
      id: 'test_unit_32_1',
      unitId: '32',
      title: 'Unit 32 — Test 1',
      description:
          'Covers Unit 32 (Book Pages 175–178 & 193, 196): Tag questions, do vs make, passive voice, suffixes (-or/-er/-ion), relative clauses, and past simple vs past continuous.',
      accessCode: '3221',
      grammarQuestions: [
        TestQuestionItem(
          id: 'g_32_1_1',
          prompt: '1. Fix Liya\'s tag question (Activity 3A): "You get tired easily, _____?"',
          options: ['don\'t you?', 'doesn\'t you?', 'aren\'t you?', 'do you?'],
          correctAnswer: 'don\'t you?',
          correctIndex: 0,
          explanation: 'TG p.175 Act 3A: Positive present simple with "You" takes "don\'t you?".',
        ),
        TestQuestionItem(
          id: 'g_32_1_2',
          prompt: '2. Fix Liya\'s tag questions (Activity 3A): "You also can\'t sleep very well at night, _____? You don\'t have any muscles, _____?"',
          options: [
            'can\'t you? / does you?',
            'can you? / do you?',
            'do you? / aren\'t you?',
            'could you? / don\'t you?',
          ],
          correctAnswer: 'can you? / do you?',
          correctIndex: 1,
          explanation: 'TG p.175 Act 3A: Negative statements take positive tags ("can you?" and "do you?").',
        ),
        TestQuestionItem(
          id: 'g_32_1_3',
          prompt: '3. Fix Liya\'s last tag question (Activity 3A): "Your stomach is too big, _____?"',
          options: ['aren\'t it?', 'doesn\'t it?', 'isn\'t it?', 'is it?'],
          correctAnswer: 'isn\'t it?',
          correctIndex: 2,
          explanation: 'TG p.175 Act 3A: "Your stomach" is singular -> "isn\'t it?".',
        ),
        TestQuestionItem(
          id: 'g_32_1_4',
          prompt: '4. Which set of phrases ALL go with "DO" in Activity 4A?',
          options: [
            'some juice, a call, a plan, a promise',
            'the bed, an ice cream, the shopping, a call',
            'a promise, the dishes, a plan, the bed',
            'the shopping, the ironing, the gardening, the dishes',
          ],
          correctAnswer: 'the shopping, the ironing, the gardening, the dishes',
          correctIndex: 3,
          explanation: 'TG p.176 Act 4A: Do = the shopping, the ironing, the gardening, the dishes.',
        ),
        TestQuestionItem(
          id: 'g_32_1_5',
          prompt: '5. Turn into past simple passive (Activity 5B #4): "Leonardo da Vinci painted the Mona Lisa in 1503."',
          options: [
            'The Mona Lisa was painted in 1503 by Leonardo da Vinci.',
            'The Mona Lisa is painted in 1503 by Leonardo da Vinci.',
            'Leonardo da Vinci was painted by the Mona Lisa in 1503.',
            'The Mona Lisa were painted in 1503 by Leonardo da Vinci.',
          ],
          correctAnswer: 'The Mona Lisa was painted in 1503 by Leonardo da Vinci.',
          correctIndex: 0,
          explanation: 'TG p.176 Act 5B #4: "The Mona Lisa was painted in 1503 by Leonardo da Vinci."',
        ),
        TestQuestionItem(
          id: 'g_32_1_6',
          prompt: '6. Turn into past simple passive (Activity 5B #5): "In 1999, Shigetaka Kurita created the first emoji."',
          options: [
            'In 1999, the first emoji is created by Shigetaka Kurita.',
            'In 1999, the first emoji was created by Shigetaka Kurita.',
            'In 1999, the first emoji created Shigetaka Kurita.',
            'In 1999, Shigetaka Kurita was created the first emoji.',
          ],
          correctAnswer: 'In 1999, the first emoji was created by Shigetaka Kurita.',
          correctIndex: 1,
          explanation: 'TG p.176 Act 5B #5: "In 1999, the first emoji was created by Shigetaka Kurita."',
        ),
        TestQuestionItem(
          id: 'g_32_1_7',
          prompt: '7. Complete the Wright brothers text (Act 6A Student B, p.196): "Otto Lilienthal, _____ (be) a German engineer..."',
          options: [
            'which was',
            'where were',
            'who was',
            'that are',
          ],
          correctAnswer: 'who was',
          correctIndex: 2,
          explanation: 'SB p.177 & TG p.177 Act 6A: "who was a German engineer" (non-defining relative clause with comma).',
        ),
        TestQuestionItem(
          id: 'g_32_1_8',
          prompt: '8. Complete the Wright brothers text (Act 6A Student A, p.193): "the targets, _____ they _____ (want) to see"',
          options: [
            'who ... wants',
            'where ... wanting',
            'whom ... want',
            'which / that ... wanted',
          ],
          correctAnswer: 'which / that ... wanted',
          correctIndex: 3,
          explanation: 'TG p.177 Act 6A: "...the targets, which/that they wanted to see...".',
        ),
        TestQuestionItem(
          id: 'g_32_1_9',
          prompt: '9. Describe Activity 8 Picture 1: Kosal + football + fall over.',
          options: [
            'Kosal was playing football when he fell over.',
            'Kosal played football while he was falling over.',
            'Kosal is playing football when he falls over.',
            'Kosal was fall over when he played football.',
          ],
          correctAnswer: 'Kosal was playing football when he fell over.',
          correctIndex: 0,
          explanation: 'TG p.178 Act 8 #1: "Kosal was playing football when he fell over."',
        ),
        TestQuestionItem(
          id: 'g_32_1_10',
          prompt: '10. Describe Activity 8 Picture 2: Vicki + cook + listen to the radio (same time).',
          options: [
            'Vicki cooked while she listening to the radio.',
            'Vicki was cooking while she was listening to the radio.',
            'Vicki was cooked when she listened to the radio.',
            'Vicki cooks while she was listening to the radio.',
          ],
          correctAnswer: 'Vicki was cooking while she was listening to the radio.',
          correctIndex: 1,
          explanation: 'TG p.178 Act 8 #2: Two actions at the same time use past continuous ("was cooking while she was listening").',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'v_32_1_1',
          prompt: '1. In Activity 1B, which word means "an action to find the truth about something or someone"?',
          options: ['infection', 'cardio', 'investigation', 'proteins'],
          correctAnswer: 'investigation',
          correctIndex: 2,
          explanation: 'TG p.175 Act 1B #1: investigation.',
        ),
        TestQuestionItem(
          id: 'v_32_1_2',
          prompt: '2. Which nutrient in Activity 1B is "used to repair damage and build muscles"?',
          options: ['carbohydrates', 'unhealthy', 'cardio', 'proteins'],
          correctAnswer: 'proteins',
          correctIndex: 3,
          explanation: 'TG p.175 Act 1B #2: proteins.',
        ),
        TestQuestionItem(
          id: 'v_32_1_3',
          prompt: '3. Which word in Activity 1B means "used to get energy and improve the brain"?',
          options: ['carbohydrates', 'proteins', 'infection', 'laboratory'],
          correctAnswer: 'carbohydrates',
          correctIndex: 0,
          explanation: 'TG p.175 Act 1B #5: carbohydrates.',
        ),
        TestQuestionItem(
          id: 'v_32_1_4',
          prompt: '4. Which word in Activity 1B means "a person who writes programs for computers"?',
          options: ['inventor', 'programmer', 'director', 'explorer'],
          correctAnswer: 'programmer',
          correctIndex: 1,
          explanation: 'TG p.175 Act 1B #6: programmer.',
        ),
        TestQuestionItem(
          id: 'v_32_1_5',
          prompt: '5. Which word in Activity 1B means "when something new enters the body and damages it"?',
          options: ['investigation', 'weight training', 'infection', 'unhealthy'],
          correctAnswer: 'infection',
          correctIndex: 2,
          explanation: 'TG p.175 Act 1B #9: infection.',
        ),
        TestQuestionItem(
          id: 'v_32_1_6',
          prompt: '6. Which exercise builds muscles (#4) vs helps you become fitter like running (#10)?',
          options: [
            'cardio (#4) & weight training (#10)',
            'unhealthy (#4) & laboratory (#10)',
            'proteins (#4) & carbohydrates (#10)',
            'weight training (#4) & cardio (#10)',
          ],
          correctAnswer: 'weight training (#4) & cardio (#10)',
          correctIndex: 3,
          explanation: 'TG p.175 Act 1B: #4 weight training; #10 cardio.',
        ),
        TestQuestionItem(
          id: 'v_32_1_7',
          prompt: '7. Complete Activity 5A #3: "Louis Le Prince _____ the first film."',
          options: ['directed', 'explored', 'painted', 'produced'],
          correctAnswer: 'directed',
          correctIndex: 0,
          explanation: 'TG p.176 Act 5A #3: directed.',
        ),
        TestQuestionItem(
          id: 'v_32_1_8',
          prompt: '8. Using the Activity 5C suffix rules, what are the nouns for "create" and "paint"?',
          options: [
            'creater, and paintor',
            'creator / creation, and painter',
            'creation, and paintion',
            'creator, and paintment',
          ],
          correctAnswer: 'creator / creation, and painter',
          correctIndex: 1,
          explanation: 'TG p.176 Act 5C: create -> creator, creation; paint -> painter.',
        ),
        TestQuestionItem(
          id: 'v_32_1_9',
          prompt: '9. In the Activity 5C Focus Box, when a verb ends in -e (e.g. reduce, write), what do you do before adding -er/-or/-ion?',
          options: [
            'Keep the -e and double the last consonant',
            'Change -e to -y',
            'Delete the final -e (and add -t before -ion after -c, e.g. reduction)',
            'Always add -s before -ion',
          ],
          correctAnswer: 'Delete the final -e (and add -t before -ion after -c, e.g. reduction)',
          correctIndex: 2,
          explanation: 'TG p.177 Focus Box: Delete -e before -or/-er/-ion; if -c remains after deleting -e, add -t before -ion (reduce -> reduction).',
        ),
        TestQuestionItem(
          id: 'v_32_1_10',
          prompt: '10. In Activity 9 ("Race against time!"), who was Charles Babbage (Unit 30)?',
          options: [
            'The inventor of potato chips',
            'The trainer at ABC Gym',
            'The scientist who discovered penicillin',
            'The person who first thought of the modern digital computer',
          ],
          correctAnswer: 'The person who first thought of the modern digital computer',
          correctIndex: 3,
          explanation: 'TG p.178 Act 9 #4: "He was the person who first thought of the modern digital computer."',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'p_32_1_1',
          word: 'carbohydrates',
          phoneticHint: '4 syllables: car-bo-HY-drates',
          imagePaths: ['assets/starter_images/u32_1.jpg'],
        ),
        VocabWord(
          id: 'p_32_1_2',
          word: 'investigation',
          phoneticHint: '5 syllables: in-ves-ti-GA-tion',
          imagePaths: ['assets/starter_images/u32_1.jpg'],
        ),
        VocabWord(
          id: 'p_32_1_3',
          word: 'programmer',
          phoneticHint: '3 syllables: PRO-gram-mer',
          imagePaths: ['assets/starter_images/u32_1.jpg'],
        ),
        VocabWord(
          id: 'p_32_1_4',
          word: 'director',
          phoneticHint: '3 syllables: di-REC-tor',
          imagePaths: ['assets/starter_images/u32_2.jpg'],
        ),
        VocabWord(
          id: 'p_32_1_5',
          word: 'laboratory',
          phoneticHint: '4–5 syllables: la-BOR-a-to-ry',
          imagePaths: ['assets/starter_images/unit32_cover.jpg'],
        ),
      ],
    ),
    UnitTestModel(
      id: 'test_unit_32_2',
      unitId: '32',
      title: 'Unit 32 — Test 2',
      description:
          'Extension test for Unit 32: Tag questions across tenses, do/make collocations, present/past passive, -or/-er/-ion suffixes, relative clauses, and past simple vs past continuous in fresh contexts.',
      accessCode: '3222',
      grammarQuestions: [
        TestQuestionItem(
          id: 'g_32_2_1',
          prompt: '1. Complete the tag questions: "Nary joined the running club last month, _____? And she hasn\'t missed a single training session, _____?"',
          options: [
            'didn\'t she? / has she?',
            'doesn\'t she? / hasn\'t she?',
            'wasn\'t she? / did she?',
            'did she? / is she?',
          ],
          correctAnswer: 'didn\'t she? / has she?',
          correctIndex: 0,
          explanation: 'Past simple positive ("joined") takes "didn\'t she?"; present perfect negative ("hasn\'t missed") takes "has she?".',
        ),
        TestQuestionItem(
          id: 'g_32_2_2',
          prompt: '2. Complete the sentence with the right "do" or "make" forms: "Before you _____ a final decision, please _____ your best to check all the data."',
          options: [
            'do / make',
            'make / do',
            'make / make',
            'do / do',
          ],
          correctAnswer: 'make / do',
          correctIndex: 1,
          explanation: 'We say "make a decision" and "do your best".',
        ),
        TestQuestionItem(
          id: 'g_32_2_3',
          prompt: '3. Choose the correct passive rewrite: "Technicians check the aircraft engines before every flight."',
          options: [
            'The aircraft engines were checked by technicians before every flight.',
            'The aircraft engines is checked by technicians before every flight.',
            'The aircraft engines are checked by technicians before every flight.',
            'Technicians are checked by the aircraft engines before every flight.',
          ],
          correctAnswer: 'The aircraft engines are checked by technicians before every flight.',
          correctIndex: 2,
          explanation: 'Present simple habit ("before every flight") + plural subject ("The aircraft engines") -> "are checked".',
        ),
        TestQuestionItem(
          id: 'g_32_2_4',
          prompt: '4. Choose the correct passive rewrite: "Two young engineers designed these solar gliders in 2022."',
          options: [
            'These solar gliders are designed by two young engineers in 2022.',
            'These solar gliders was designed by two young engineers in 2022.',
            'Two young engineers were designed by these solar gliders in 2022.',
            'These solar gliders were designed by two young engineers in 2022.',
          ],
          correctAnswer: 'These solar gliders were designed by two young engineers in 2022.',
          correctIndex: 3,
          explanation: 'Past simple ("in 2022") + plural object ("These solar gliders") -> "were designed".',
        ),
        TestQuestionItem(
          id: 'g_32_2_5',
          prompt: '5. Complete the non-defining relative clause: "Mr. Vannak, _____ used to be a professional sprinter, now coaches our school athletics team."',
          options: [
            'who',
            'which',
            'where',
            'that',
          ],
          correctAnswer: 'who',
          correctIndex: 0,
          explanation: 'In a non-defining relative clause (after a comma) referring to a person, we must use "who" (never "that").',
        ),
        TestQuestionItem(
          id: 'g_32_2_6',
          prompt: '6. Complete the sentence: "The sports centre _____ we do our weight training on Saturdays has brand-new equipment."',
          options: [
            'who',
            'where',
            'which',
            'when',
          ],
          correctAnswer: 'where',
          correctIndex: 1,
          explanation: '"where" introduces a relative clause describing the place where an action happens.',
        ),
        TestQuestionItem(
          id: 'g_32_2_7',
          prompt: '7. Choose the correct past verb forms: "While the programmer _____ the new app, the electricity suddenly _____ off."',
          options: [
            'tested / was going',
            'was testing / was going',
            'was testing / went',
            'is testing / went',
          ],
          correctAnswer: 'was testing / went',
          correctIndex: 2,
          explanation: 'Ongoing background action ("was testing") interrupted by a sudden short event ("went off").',
        ),
        TestQuestionItem(
          id: 'g_32_2_8',
          prompt: '8. Using the Unit 32 suffix rules (-er, -or, -ion), which sentence uses the correct noun forms of "invent" and "educate"?',
          options: [
            'The inventer gave a talk about science educater.',
            'The invention gave a talk about science educator.',
            'The inventor gave a talk about science educationship.',
            'The inventor gave a talk about science education.',
          ],
          correctAnswer: 'The inventor gave a talk about science education.',
          correctIndex: 3,
          explanation: 'Person who invents = inventor (+ -or); noun for the process of educating = education (drop -e + -ion).',
        ),
        TestQuestionItem(
          id: 'g_32_2_9',
          prompt: '9. Which sentence correctly describes two actions happening at the exact same time in the past?',
          options: [
            'Sophea was stretching her legs while her brother was jogging around the track.',
            'Sophea stretched her legs while her brother jogs around the track.',
            'Sophea was stretching her legs when her brother was jogged.',
            'Sophea stretches her legs while her brother was jogging.',
          ],
          correctAnswer: 'Sophea was stretching her legs while her brother was jogging around the track.',
          correctIndex: 0,
          explanation: 'Two simultaneous ongoing past actions use Past Continuous + while + Past Continuous.',
        ),
        TestQuestionItem(
          id: 'g_32_2_10',
          prompt: '10. Complete the tag question: "Those sugary energy drinks aren\'t very good for your heart, _____?"',
          options: [
            'isn\'t it?',
            'are they?',
            'aren\'t they?',
            'do they?',
          ],
          correctAnswer: 'are they?',
          correctIndex: 1,
          explanation: '"Those sugary energy drinks" is plural and the verb "aren\'t" is negative -> positive tag "are they?".',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'v_32_2_1',
          prompt: '1. Complete the sentence: "Runners eat rice, pasta, or bananas before a long race because _____ give their bodies quick energy."',
          options: ['infections', 'programmers', 'carbohydrates', 'laboratories'],
          correctAnswer: 'carbohydrates',
          correctIndex: 2,
          explanation: 'Carbohydrates provide the body and brain with energy.',
        ),
        TestQuestionItem(
          id: 'v_32_2_2',
          prompt: '2. Complete the sentence: "Fish, eggs, beans, and chicken are rich in _____, which help repair and build strong muscles after exercise."',
          options: ['emojis', 'gliders', 'investigations', 'proteins'],
          correctAnswer: 'proteins',
          correctIndex: 3,
          explanation: 'Proteins repair body tissue and build muscle.',
        ),
        TestQuestionItem(
          id: 'v_32_2_3',
          prompt: '3. Complete the sentence: "Doing 30 minutes of _____ such as brisk cycling, swimming, or jogging strengthens your heart and lungs."',
          options: ['cardio', 'ironing', 'gardening', 'painting'],
          correctAnswer: 'cardio',
          correctIndex: 0,
          explanation: 'Cardio exercise raises your heart rate and improves overall fitness.',
        ),
        TestQuestionItem(
          id: 'v_32_2_4',
          prompt: '4. Complete the sentence: "If you want stronger arms and shoulders, the gym coach recommends safe _____ twice a week."',
          options: ['shopping', 'weight training', 'infection', 'direction'],
          correctAnswer: 'weight training',
          correctIndex: 1,
          explanation: 'Weight training uses weights or resistance to build muscle strength.',
        ),
        TestQuestionItem(
          id: 'v_32_2_5',
          prompt: '5. Complete the sentence: "Staying up until 2 a.m. every night and eating only fried snacks is a very _____ lifestyle."',
          options: ['impressed', 'creative', 'unhealthy', 'original'],
          correctAnswer: 'unhealthy',
          correctIndex: 2,
          explanation: '"Unhealthy" means harmful to your physical or mental health.',
        ),
        TestQuestionItem(
          id: 'v_32_2_6',
          prompt: '6. Complete the sentence: "My older cousin works as a computer _____ who writes code for mobile banking apps."',
          options: ['explorer', 'painter', 'glider', 'programmer'],
          correctAnswer: 'programmer',
          correctIndex: 3,
          explanation: 'A programmer writes software programs for computers or phones.',
        ),
        TestQuestionItem(
          id: 'v_32_2_7',
          prompt: '7. Complete the sentence: "Unlike a modern jet plane, a _____ has no engine and floats on rising currents of air."',
          options: ['glider', 'laboratory', 'protein', 'promise'],
          correctAnswer: 'glider',
          correctIndex: 0,
          explanation: 'A glider is a light winged aircraft that flies without an engine.',
        ),
        TestQuestionItem(
          id: 'v_32_2_8',
          prompt: '8. Complete the sentence: "Roald Amundsen was a brave polar _____ who led the first expedition to reach the South Pole."',
          options: ['producer', 'explorer', 'programmer', 'infection'],
          correctAnswer: 'explorer',
          correctIndex: 1,
          explanation: 'An explorer travels to unfamiliar places to learn about them.',
        ),
        TestQuestionItem(
          id: 'v_32_2_9',
          prompt: '9. Complete the sentence: "During the test flight, the pilots recorded wind speed and wing _____ to see how well the plane performed."',
          options: ['juice', 'sweets', 'data', 'dishes'],
          correctAnswer: 'data',
          correctIndex: 2,
          explanation: 'Data is factual information or measurements collected during an experiment or test.',
        ),
        TestQuestionItem(
          id: 'v_32_2_10',
          prompt: '10. Complete the sentence: "The film _____ shouted \'Action!\' and told the camera crew to follow the actors across the bridge."',
          options: ['inventor', 'explorer', 'painter', 'director'],
          correctAnswer: 'director',
          correctIndex: 3,
          explanation: 'A film director leads the making of a movie and guides the actors and crew.',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'p_32_2_1',
          word: 'vitamin',
          phoneticHint: '3 syllables: VI-ta-min',
          imagePaths: ['assets/starter_images/u32_1.jpg'],
        ),
        VocabWord(
          id: 'p_32_2_2',
          word: 'equipment',
          phoneticHint: '3 syllables: e-QUIP-ment',
          imagePaths: ['assets/starter_images/u32_1.jpg'],
        ),
        VocabWord(
          id: 'p_32_2_3',
          word: 'translator',
          phoneticHint: '3 syllables: trans-LA-tor',
          imagePaths: ['assets/starter_images/u32_2.jpg'],
        ),
        VocabWord(
          id: 'p_32_2_4',
          word: 'energetic',
          phoneticHint: '4 syllables: en-er-GET-ic',
          imagePaths: ['assets/starter_images/u32_1.jpg'],
        ),
        VocabWord(
          id: 'p_32_2_5',
          word: 'technology',
          phoneticHint: '4 syllables: tech-NOL-o-gy',
          imagePaths: ['assets/starter_images/unit32_cover.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 33 TESTS (Test 1 + Test 2)
    // =========================================================================
    UnitTestModel(
      id: 'test_unit_33_1',
      unitId: '33',
      title: 'Unit 33 — Test 1',
      description:
          'Covers Unit 33 (Book Pages 179–182): Question prompts, school rules, should advice, can/can\'t functions, animals, life cycles, -ing/-ed adjectives, and reported speech.',
      accessCode: '3321',
      grammarQuestions: [
        TestQuestionItem(
          id: 'g_33_1_1',
          prompt: '1. Form the question from Activity 1A #8: "what / eat / lunch / yesterday?"',
          options: [
            'What did you eat for lunch yesterday?',
            'What do you eat for lunch yesterday?',
            'What were you eat for lunch yesterday?',
            'What are you eating yesterday?',
          ],
          correctAnswer: 'What did you eat for lunch yesterday?',
          correctIndex: 0,
          explanation: 'TG p.179 Act 1A #8: "What did you eat for lunch yesterday?"',
        ),
        TestQuestionItem(
          id: 'g_33_1_2',
          prompt: '2. Form the question from Activity 1A #10: "what / like / do / free time?"',
          options: [
            'What did you liked to do in free time?',
            'What do you like to do in your free time?',
            'What are you like do in free time?',
            'What does you like in free time?',
          ],
          correctAnswer: 'What do you like to do in your free time?',
          correctIndex: 1,
          explanation: 'TG p.179 Act 1A #10: "What do you like to do in your free time?"',
        ),
        TestQuestionItem(
          id: 'g_33_1_3',
          prompt: '3. Which school rule correctly uses "must" or "mustn\'t" in Activity 2?',
          options: [
            'You mustn\'t wear your uniform at school.',
            'You must chew gum in class.',
            'You mustn\'t talk on your mobile phone in class.',
            'You must cheat in exams.',
          ],
          correctAnswer: 'You mustn\'t talk on your mobile phone in class.',
          correctIndex: 2,
          explanation: 'TG p.180 Act 2 #1: "You mustn\'t talk on your mobile phone in class."',
        ),
        TestQuestionItem(
          id: 'g_33_1_4',
          prompt: '4. Give advice using "should" for Activity 3 #2: "We don\'t have any food in the house for dinner tonight."',
          options: [
            'You mustn\'t eat dinner.',
            'You can\'t go to the market.',
            'You went to the market yesterday.',
            'You should go shopping / go to the market.',
          ],
          correctAnswer: 'You should go shopping / go to the market.',
          correctIndex: 3,
          explanation: 'TG p.180 Act 3 #2: "You should go shopping / go to the market."',
        ),
        TestQuestionItem(
          id: 'g_33_1_5',
          prompt: '5. In Activity 4, what does "Can you take me to the bus station on your scooter?" express?',
          options: ['a request (R)', 'ability (A)', 'permission (P)', 'a warning'],
          correctAnswer: 'a request (R)',
          correctIndex: 0,
          explanation: 'TG p.180 Act 4 #4: R (request).',
        ),
        TestQuestionItem(
          id: 'g_33_1_6',
          prompt: '6. In Activity 4, what does "At Lynn\'s cousin\'s school, you can choose what you want to do in class!" express?',
          options: ['ability (A)', 'permission (P)', 'a request (R)', 'past time'],
          correctAnswer: 'permission (P)',
          correctIndex: 1,
          explanation: 'TG p.180 Act 4 #5: P (permission).',
        ),
        TestQuestionItem(
          id: 'g_33_1_7',
          prompt: '7. Complete the short answers in Activity 5B: "Does it live in the river?" — "No, _____." / "Is it fluffy?" — "Yes, _____."',
          options: [
            'it isn\'t / it does',
            'it can\'t / it doesn\'t',
            'it doesn\'t / it is',
            'doesn\'t it / is it',
          ],
          correctAnswer: 'it doesn\'t / it is',
          correctIndex: 2,
          explanation: 'SB p.181 Act 5B: "Does it...?" -> "No, it doesn\'t." / "Is it...?" -> "Yes, it is."',
        ),
        TestQuestionItem(
          id: 'g_33_1_8',
          prompt: '8. Choose the correct -ing / -ed response to "First ever earthquake in Kampung Cham." (Act 7 #7)',
          options: [
            'That\'s frightened! I\'m frightening.',
            'That\'s worried! I\'m worrying.',
            'That\'s encouraged! I\'m encouraging.',
            'That\'s frightening / worrying! I\'m frightened / worried.',
          ],
          correctAnswer: 'That\'s frightening / worrying! I\'m frightened / worried.',
          correctIndex: 3,
          explanation: 'TG p.182 Act 7 #7: Situation = frightening / worrying; feeling = frightened / worried.',
        ),
        TestQuestionItem(
          id: 'g_33_1_9',
          prompt: '9. Report the Farmer\'s sentence (Act 8 #3): "The droughts always kill the food in our fields."',
          options: [
            'The farmer said that the droughts always killed the food in his fields.',
            'The farmer said that the droughts always kill the food in my fields.',
            'The farmer said that the droughts killing the food in his fields.',
            'The farmer said that the droughts will killed the food.',
          ],
          correctAnswer: 'The farmer said that the droughts always killed the food in his fields.',
          correctIndex: 0,
          explanation: 'TG p.182 Act 8 #3: "The farmer said that the droughts always killed the food in his fields."',
        ),
        TestQuestionItem(
          id: 'g_33_1_10',
          prompt: '10. Report the Radio Presenter\'s sentence (Act 8 #6): "People are scared of insects but most of them don\'t hurt us."',
          options: [
            'The radio presenter said that people are scared of insects and don\'t hurt them.',
            'The radio presenter said that people were scared of insects but most of them didn\'t hurt us.',
            'The radio presenter said that people were scared of insects but most of them don\'t hurt us.',
            'The radio presenter said that insects were scared of people.',
          ],
          correctAnswer: 'The radio presenter said that people were scared of insects but most of them didn\'t hurt us.',
          correctIndex: 1,
          explanation: 'TG p.182 Act 8 #6: are -> were; don\'t hurt -> didn\'t hurt.',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'v_33_1_1',
          prompt: '1. In Activity 2 (School Rules), Picture 4 shows a student raising her hand. What is the rule?',
          options: [
            'You mustn\'t fight with the other students.',
            'You mustn\'t wear jewellery in class.',
            'You must put your hand up if you want to talk.',
            'You must wear a crash helmet.',
          ],
          correctAnswer: 'You must put your hand up if you want to talk.',
          correctIndex: 2,
          explanation: 'TG p.180 Act 2 #4: "You must put your hand up if you want to talk."',
        ),
        TestQuestionItem(
          id: 'v_33_1_2',
          prompt: '2. In Activity 2, what must you NOT wear in class according to Picture 3 and Picture 5?',
          options: [
            'your uniform (#2) and shoes',
            'a crash helmet (#8) and glasses',
            'a backpack and notebook',
            'a cap (#3) and jewellery (#5)',
          ],
          correctAnswer: 'a cap (#3) and jewellery (#5)',
          correctIndex: 3,
          explanation: 'TG p.180 Act 2: #3 You mustn\'t wear a cap in class; #5 You mustn\'t wear jewellery in class.',
        ),
        TestQuestionItem(
          id: 'v_33_1_3',
          prompt: '3. Unscramble these three Activity 5A animal names: "igaatllor", "roosncpi", "ppsiuoomtaph".',
          options: [
            'alligator, scorpion, hippopotamus',
            'crocodile, beetle, rhinoceros',
            'alligator, snake, polar bear',
            'gecko, mosquito, panda',
          ],
          correctAnswer: 'alligator, scorpion, hippopotamus',
          correctIndex: 0,
          explanation: 'TG p.180 Act 5A: alligator, scorpion, hippopotamus.',
        ),
        TestQuestionItem(
          id: 'v_33_1_4',
          prompt: '4. Unscramble these four Activity 5A animal names: "ehachte", "sraetmh", "ahcoocckr", "iqtouosm".',
          options: [
            'chicken, rabbit, cricket, moth',
            'cheetah, hamster, cockroach, mosquito',
            'cheetah, turtle, gecko, toad',
            'camel, hamster, beetle, butterfly',
          ],
          correctAnswer: 'cheetah, hamster, cockroach, mosquito',
          correctIndex: 1,
          explanation: 'TG p.180 Act 5A: cheetah, hamster, cockroach, mosquito.',
        ),
        TestQuestionItem(
          id: 'v_33_1_5',
          prompt: '5. In Activity 6 (Life Cycles), what is "frogspawn"?',
          options: [
            'a baby frog with legs',
            'the resting stage of a butterfly',
            'a lot of frog eggs stuck together',
            'a young beetle larva',
          ],
          correctAnswer: 'a lot of frog eggs stuck together',
          correctIndex: 2,
          explanation: 'TG p.181 Act 6: "First, the adult frog produces a lot of eggs stuck together, called frogspawn."',
        ),
        TestQuestionItem(
          id: 'v_33_1_6',
          prompt: '6. In the frog life cycle, what stage comes right between "tadpole with legs" and "adult frog"?',
          options: ['frogspawn', 'larva', 'pupa', 'froglet'],
          correctAnswer: 'froglet',
          correctIndex: 3,
          explanation: 'TG p.181 Act 6: tadpole with legs -> baby frog called a froglet -> adult frog.',
        ),
        TestQuestionItem(
          id: 'v_33_1_7',
          prompt: '7. In the beetle life cycle, what is the correct 4-stage sequence?',
          options: [
            'eggs -> larva -> pupa -> adult beetle',
            'eggs -> caterpillar -> froglet -> adult beetle',
            'frogspawn -> tadpole -> pupa -> adult beetle',
            'pupa -> larva -> eggs -> adult beetle',
          ],
          correctAnswer: 'eggs -> larva -> pupa -> adult beetle',
          correctIndex: 0,
          explanation: 'TG p.181 Act 6: Beetle: eggs -> larva -> pupa -> adult beetle.',
        ),
        TestQuestionItem(
          id: 'v_33_1_8',
          prompt: '8. Which five sequencers are listed in the Activity 6B box?',
          options: [
            'before, while, during, until, since',
            'first, then, next, after that, finally',
            'always, never, sometimes, often, usually',
            'who, which, that, where, when',
          ],
          correctAnswer: 'first, then, next, after that, finally',
          correctIndex: 1,
          explanation: 'SB p.182 Act 6B box: first, then, next, after that, finally.',
        ),
        TestQuestionItem(
          id: 'v_33_1_9',
          prompt: '9. In Activity 7, which adjective describes how you feel if "Only 5% of rubbish gets recycled in Cambodia"?',
          options: [
            'encouraged / inspired',
            'pleased / fascinated',
            'embarrassed / depressed / frustrated / worried',
            'exhausted / proud',
          ],
          correctAnswer: 'embarrassed / depressed / frustrated / worried',
          correctIndex: 2,
          explanation: 'TG p.182 Act 7 #8: "That\'s embarrassing / depressing / frustrating / I\'m embarrassed / depressed / worried."',
        ),
        TestQuestionItem(
          id: 'v_33_1_10',
          prompt: '10. Which word from the TG Extension ("Describe the Word") means "a natural disaster and the ground shakes"?',
          options: ['hippopotamus', 'drought', 'flood', 'earthquake'],
          correctAnswer: 'earthquake',
          correctIndex: 3,
          explanation: 'TG p.182 Extension: "It\'s a natural disaster and the ground shakes (earthquake)."',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'p_33_1_1',
          word: 'hippopotamus',
          phoneticHint: '5 syllables: hip-po-POT-a-mus',
          imagePaths: ['assets/starter_images/u33_1.jpg'],
        ),
        VocabWord(
          id: 'p_33_1_2',
          word: 'caterpillar',
          phoneticHint: '4 syllables: CAT-er-pil-lar',
          imagePaths: ['assets/starter_images/u33_1.jpg'],
        ),
        VocabWord(
          id: 'p_33_1_3',
          word: 'cockroach',
          phoneticHint: '2 syllables: COCK-roach',
          imagePaths: ['assets/starter_images/u33_1.jpg'],
        ),
        VocabWord(
          id: 'p_33_1_4',
          word: 'mosquito',
          phoneticHint: '3 syllables: mos-QUI-to',
          imagePaths: ['assets/starter_images/u33_2.jpg'],
        ),
        VocabWord(
          id: 'p_33_1_5',
          word: 'fascinating',
          phoneticHint: '4 syllables: FAS-ci-na-ting',
          imagePaths: ['assets/starter_images/unit33_cover.jpg'],
        ),
      ],
    ),
    UnitTestModel(
      id: 'test_unit_33_2',
      unitId: '33',
      title: 'Unit 33 — Test 2',
      description:
          'Extension test for Unit 33: Modals (must/mustn\'t, should/shouldn\'t, can/can\'t), sequencers, -ing/-ed adjectives, reported speech backshift, and Unit 33 vocabulary in fresh contexts.',
      accessCode: '3322',
      grammarQuestions: [
        TestQuestionItem(
          id: 'g_33_2_1',
          prompt: '1. Choose the correct pair of modals: "Motorbike riders _____ wear a helmet by law, and they _____ check their brakes before a long trip."',
          options: [
            'must / should',
            'mustn\'t / shouldn\'t',
            'can\'t / mustn\'t',
            'shouldn\'t / can',
          ],
          correctAnswer: 'must / should',
          correctIndex: 0,
          explanation: '"must" expresses a legal rule/obligation; "should" gives good safety advice.',
        ),
        TestQuestionItem(
          id: 'g_33_2_2',
          prompt: '2. In which sentence does "can" express a polite REQUEST rather than ability or permission?',
          options: [
            'Adult frogs can breathe through their skin and lungs.',
            'Can you hold the classroom door open for me, please?',
            'Students can use the school library until 4:30 p.m.',
            'My little sister can count to one hundred in English.',
          ],
          correctAnswer: 'Can you hold the classroom door open for me, please?',
          correctIndex: 1,
          explanation: '"Can you ... please?" asks someone to do something for you (a request).',
        ),
        TestQuestionItem(
          id: 'g_33_2_3',
          prompt: '3. Report the science teacher\'s statement: "A caterpillar turns into a pupa before it becomes a butterfly."',
          options: [
            'The science teacher said that a caterpillar turn into a pupa before it become a butterfly.',
            'The science teacher said that a caterpillar was turning into a pupa yesterday.',
            'The science teacher said that a caterpillar turned into a pupa before it became a butterfly.',
            'The science teacher told that a caterpillar turned into a pupa.',
          ],
          correctAnswer: 'The science teacher said that a caterpillar turned into a pupa before it became a butterfly.',
          correctIndex: 2,
          explanation: 'In reported speech, present simple verbs ("turns", "becomes") shift back to past simple ("turned", "became").',
        ),
        TestQuestionItem(
          id: 'g_33_2_4',
          prompt: '4. Report Lina\'s words: "I am reading an article about river dolphins, and I can\'t stop smiling."',
          options: [
            'Lina said that she is reading an article and can\'t stop smiling.',
            'Lina said that I was reading an article and couldn\'t stop smiling.',
            'Lina told that she was reading an article and didn\'t stop smiling.',
            'Lina said that she was reading an article about river dolphins, and she couldn\'t stop smiling.',
          ],
          correctAnswer: 'Lina said that she was reading an article about river dolphins, and she couldn\'t stop smiling.',
          correctIndex: 3,
          explanation: '"I am reading" -> "she was reading", and "I can\'t" -> "she couldn\'t".',
        ),
        TestQuestionItem(
          id: 'g_33_2_5',
          prompt: '5. Choose the correct -ing / -ed adjectives: "It was _____ when our team lost the ball five times, so the players looked very _____."',
          options: [
            'frustrating / frustrated',
            'frustrated / frustrating',
            'frustrate / frustrating',
            'frustrating / encouraging',
          ],
          correctAnswer: 'frustrating / frustrated',
          correctIndex: 0,
          explanation: 'The situation was "frustrating" (-ing); the players felt "frustrated" (-ed).',
        ),
        TestQuestionItem(
          id: 'g_33_2_6',
          prompt: '6. Choose the grammatically correct past simple interview question:',
          options: [
            'Where did you went with your cousins last Sunday?',
            'Where did you go with your cousins last Sunday?',
            'Where were you go with your cousins last Sunday?',
            'Where do you went with your cousins last Sunday?',
          ],
          correctAnswer: 'Where did you go with your cousins last Sunday?',
          correctIndex: 1,
          explanation: 'Past simple Wh-questions use "Where + did + subject + base verb (go)?".',
        ),
        TestQuestionItem(
          id: 'g_33_2_7',
          prompt: '7. Complete the short-answer dialogue: "Can scorpions survive in dry deserts?" — "Yes, _____." / "Do they lay frogspawn?" — "No, _____."',
          options: [
            'they do / they can\'t',
            'it can / it doesn\'t',
            'they can / they don\'t',
            'they are / they aren\'t',
          ],
          correctAnswer: 'they can / they don\'t',
          correctIndex: 2,
          explanation: '"Can scorpions...?" -> "Yes, they can." / "Do they...?" -> "No, they don\'t."',
        ),
        TestQuestionItem(
          id: 'g_33_2_8',
          prompt: '8. Which sequence of linkers best completes this process: "_____, wash the plastic bottles. _____, remove the old labels. _____, place them in the recycling bin."',
          options: [
            'Finally / First / Then',
            'After that / Finally / First',
            'Next / First / Finally',
            'First / Next / Finally',
          ],
          correctAnswer: 'First / Next / Finally',
          correctIndex: 3,
          explanation: '"First" starts the process, "Next" (or "Then") continues it, and "Finally" marks the last step.',
        ),
        TestQuestionItem(
          id: 'g_33_2_9',
          prompt: '9. Report the park ranger\'s warning: "Visitors don\'t feed the wild monkeys because human food makes them sick."',
          options: [
            'The park ranger said that visitors didn\'t feed the wild monkeys because human food made them sick.',
            'The park ranger said that visitors don\'t fed the wild monkeys.',
            'The park ranger said that visitors weren\'t feed the wild monkeys.',
            'The park ranger told that visitors didn\'t fed the wild monkeys.',
          ],
          correctAnswer: 'The park ranger said that visitors didn\'t feed the wild monkeys because human food made them sick.',
          correctIndex: 0,
          explanation: '"don\'t feed" -> "didn\'t feed" and "makes" -> "made".',
        ),
        TestQuestionItem(
          id: 'g_33_2_10',
          prompt: '10. Choose the best advice for a classmate who says: "I have a sore throat and a high fever today."',
          options: [
            'You mustn\'t drink any water today.',
            'You shouldn\'t shout, and you should rest and see a doctor.',
            'You can play football in the rain this afternoon.',
            'You should eat lots of ice and stay up late.',
          ],
          correctAnswer: 'You shouldn\'t shout, and you should rest and see a doctor.',
          correctIndex: 1,
          explanation: '"should" and "shouldn\'t" give helpful advice for someone who feels ill.',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'v_33_2_1',
          prompt: '1. Complete the sentence: "Every morning at Bakan High School, students wear a neat white shirt and blue skirt or trousers as their school _____."',
          options: ['crash helmet', 'jewellery', 'uniform', 'caterpillar'],
          correctAnswer: 'uniform',
          correctIndex: 2,
          explanation: 'A school uniform is the standard clothing students wear at school.',
        ),
        TestQuestionItem(
          id: 'v_33_2_2',
          prompt: '2. Complete the sentence: "Always fasten your _____ before riding a scooter or motorbike so your head is protected."',
          options: ['frogspawn', 'uniform', 'jewellery', 'crash helmet'],
          correctAnswer: 'crash helmet',
          correctIndex: 3,
          explanation: 'A crash helmet protects a rider\'s head in case of an accident.',
        ),
        TestQuestionItem(
          id: 'v_33_2_3',
          prompt: '3. Complete the sentence: "For safety during physical education class, students must remove rings, gold chains, and other _____."',
          options: ['jewellery', 'tadpoles', 'headlines', 'droughts'],
          correctAnswer: 'jewellery',
          correctIndex: 0,
          explanation: 'Rings, necklaces, and bracelets are examples of jewellery.',
        ),
        TestQuestionItem(
          id: 'v_33_2_4',
          prompt: '4. Complete the sentence: "In the pond, a young _____ swims with a long tail before it grows legs and becomes a froglet."',
          options: ['pupa', 'tadpole', 'caterpillar', 'cockroach'],
          correctAnswer: 'tadpole',
          correctIndex: 1,
          explanation: 'A tadpole hatches from frogspawn and swims in water before growing legs.',
        ),
        TestQuestionItem(
          id: 'v_33_2_5',
          prompt: '5. Complete the sentence: "Inside a hard shell called a _____, a caterpillar slowly changes into an adult butterfly."',
          options: ['froglet', 'frogspawn', 'pupa', 'scorpion'],
          correctAnswer: 'pupa',
          correctIndex: 2,
          explanation: 'The pupa is the resting transformation stage between larva/caterpillar and adult insect.',
        ),
        TestQuestionItem(
          id: 'v_33_2_6',
          prompt: '6. Complete the sentence: "Be careful when lifting dry rocks in the desert because a _____ can sting you with its curved tail."',
          options: ['hamster', 'hippopotamus', 'tadpole', 'scorpion'],
          correctAnswer: 'scorpion',
          correctIndex: 3,
          explanation: 'A scorpion has pincers and a venomous sting at the end of its curved tail.',
        ),
        TestQuestionItem(
          id: 'v_33_2_7',
          prompt: '7. Complete the sentence: "Seeing hundreds of volunteers plant young trees along the river was very _____ news for our town."',
          options: ['encouraging', 'frightened', 'worried', 'embarrassed'],
          correctAnswer: 'encouraging',
          correctIndex: 0,
          explanation: '"Encouraging" (-ing) describes positive news that gives people hope and confidence.',
        ),
        TestQuestionItem(
          id: 'v_33_2_8',
          prompt: '8. Complete the sentence: "The little boy felt _____ when he heard loud thunder outside his bedroom window at midnight."',
          options: ['frightening', 'frightened', 'fascinating', 'encouraging'],
          correctAnswer: 'frightened',
          correctIndex: 1,
          explanation: '"Frightened" (-ed) describes how a person feels when they are scared.',
        ),
        TestQuestionItem(
          id: 'v_33_2_9',
          prompt: '9. Complete the sentence: "When there is no rain for many months, a severe _____ dries up the soil and damages farm crops."',
          options: ['tsunami', 'flood', 'drought', 'tornado'],
          correctAnswer: 'drought',
          correctIndex: 2,
          explanation: 'A drought is a long period with little or no rain.',
        ),
        TestQuestionItem(
          id: 'v_33_2_10',
          prompt: '10. Complete the sentence: "Sleeping under a net at night protects you from being bitten by a _____."',
          options: ['alligator', 'hippopotamus', 'hamster', 'mosquito'],
          correctAnswer: 'mosquito',
          correctIndex: 3,
          explanation: 'A mosquito is a small flying insect that bites people and animals.',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'p_33_2_1',
          word: 'environment',
          phoneticHint: '4 syllables: en-VI-ron-ment',
          imagePaths: ['assets/starter_images/u33_2.jpg'],
        ),
        VocabWord(
          id: 'p_33_2_2',
          word: 'conservation',
          phoneticHint: '4 syllables: con-ser-VA-tion',
          imagePaths: ['assets/starter_images/unit33_cover.jpg'],
        ),
        VocabWord(
          id: 'p_33_2_3',
          word: 'embarrassing',
          phoneticHint: '4 syllables: em-BAR-ras-sing',
          imagePaths: ['assets/starter_images/u33_2.jpg'],
        ),
        VocabWord(
          id: 'p_33_2_4',
          word: 'disappointed',
          phoneticHint: '4 syllables: dis-ap-POINT-ed',
          imagePaths: ['assets/starter_images/u33_2.jpg'],
        ),
        VocabWord(
          id: 'p_33_2_5',
          word: 'reptile',
          phoneticHint: '2 syllables: REP-tile',
          imagePaths: ['assets/starter_images/u33_1.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 34 TESTS (Test 1 + Test 2)
    // =========================================================================
    UnitTestModel(
      id: 'test_unit_34_1',
      unitId: '34',
      title: 'Unit 34 — Test 1',
      description:
          'Covers Unit 34 (Book Pages 183–186): Relative pronouns, island modals, question tags, monarchy dialogue tenses, error correction, odd-one-out pronunciation, and indirect questions.',
      accessCode: '3421',
      grammarQuestions: [
        TestQuestionItem(
          id: 'g_34_1_1',
          prompt: '1. Combine Activity 2 #4: "I just finished reading the book about ghosts. My friend gave me the book."',
          options: [
            'I just finished reading the book about ghosts which / that my friend gave me.',
            'I just finished reading the book about ghosts who my friend gave me.',
            'I just finished reading the book about ghosts where my friend gave me.',
            'I just finished reading the book about ghosts when my friend gave me.',
          ],
          correctAnswer: 'I just finished reading the book about ghosts which / that my friend gave me.',
          correctIndex: 0,
          explanation: 'TG p.183 Act 2 #4: "which / that" refers to the book.',
        ),
        TestQuestionItem(
          id: 'g_34_1_2',
          prompt: '2. Combine Activity 2 #5: "Jana wasn\'t interested in the inventions. They were talking about them."',
          options: [
            'Jana wasn\'t interested in the inventions who they were talking about.',
            'Jana wasn\'t interested in the inventions which / that they were talking about.',
            'Jana wasn\'t interested in the inventions where they were talking about.',
            'Jana wasn\'t interested in the inventions when they were talking.',
          ],
          correctAnswer: 'Jana wasn\'t interested in the inventions which / that they were talking about.',
          correctIndex: 1,
          explanation: 'TG p.183 Act 2 #5: Uses "which / that" for "the inventions".',
        ),
        TestQuestionItem(
          id: 'g_34_1_3',
          prompt: '3. Match the question tag (Act 4 #4 & #6): "Gina hasn\'t been to Angkor Wat, ___?" / "King Sihanouk was born in Phnom Penh, ___?"',
          options: [
            'hasn\'t she? / was he?',
            'is she? / didn\'t he?',
            'has she? / wasn\'t he?',
            'does she? / isn\'t he?',
          ],
          correctAnswer: 'has she? / wasn\'t he?',
          correctIndex: 2,
          explanation: 'TG p.184 Act 4: #4 a. has she?; #6 b. wasn\'t he?.',
        ),
        TestQuestionItem(
          id: 'g_34_1_4',
          prompt: '4. Match the question tag (Act 4 #3 & #7): "Tanya\'s friends believe in the Yeti, ___?" / "The Amazon rainforest crosses 9 countries, ___?"',
          options: [
            'aren\'t they? / isn\'t it?',
            'do they? / does it?',
            'didn\'t they? / wasn\'t it?',
            'don\'t they? / doesn\'t it?',
          ],
          correctAnswer: 'don\'t they? / doesn\'t it?',
          correctIndex: 3,
          explanation: 'TG p.184 Act 4: #3 g. don\'t they?; #7 e. doesn\'t it?.',
        ),
        TestQuestionItem(
          id: 'g_34_1_5',
          prompt: '5. Complete Lina & Tony\'s dialogue (Act 5 #3 & #5): "met while they ___ (study)" and "I wonder if they ___ (see) the monster."',
          options: [
            'were studying / have seen',
            'studied / saw',
            'are studying / will seeing',
            'was studying / has seen',
          ],
          correctAnswer: 'were studying / have seen',
          correctIndex: 0,
          explanation: 'TG p.185 Act 5: #3 were studying; #5 have seen.',
        ),
        TestQuestionItem(
          id: 'g_34_1_6',
          prompt: '6. Complete Act 5 #7 & #8 about Queen Christina of Sweden: "I have just ___ (read) about her. She ___ (not like) wearing the clothes..."',
          options: [
            'reading / wasn\'t like',
            'read / didn\'t like',
            'readed / don\'t like',
            'read / hasn\'t liked',
          ],
          correctAnswer: 'read / didn\'t like',
          correctIndex: 1,
          explanation: 'TG p.185 Act 5: #7 read (V3); #8 didn\'t like.',
        ),
        TestQuestionItem(
          id: 'g_34_1_7',
          prompt: '7. Correct Activity 6 #1: "Kanika has ever failed her English exams."',
          options: [
            'Kanika has already fail her English exams.',
            'Kanika have never failed her English exams.',
            'Kanika has never failed her English exams.',
            'Kanika is ever failing her English exams.',
          ],
          correctAnswer: 'Kanika has never failed her English exams.',
          correctIndex: 2,
          explanation: 'TG p.186 Act 6 #1: "ever" in a positive statement should be "never" -> "Kanika has never failed her English exams."',
        ),
        TestQuestionItem(
          id: 'g_34_1_8',
          prompt: '8. Correct Activity 6 #2 & #6: "Yes, I\'ll looked for it right away." / "Jin has visited her grandparents in the province yet."',
          options: [
            'Yes, I\'ll looking for it. / Jin have visited yet.',
            'Yes, I looked for it right away. / Jin doesn\'t visited yet.',
            'Yes, I\'ll look for it. / Jin hasn\'t already visited yet.',
            'Yes, I\'ll look for it right away. / Jin hasn\'t visited her grandparents in the province yet.',
          ],
          correctAnswer: 'Yes, I\'ll look for it right away. / Jin hasn\'t visited her grandparents in the province yet.',
          correctIndex: 3,
          explanation: 'TG p.186 Act 6 #2 ("I\'ll look") and #6 ("Jin hasn\'t visited ... yet." or "Jin has visited ...").',
        ),
        TestQuestionItem(
          id: 'g_34_1_9',
          prompt: '9. Which sentence in Activity 6 has NO mistakes?',
          options: [
            'Tom has already done his cardio exercises.',
            'The first car was developed by a German invent in 1885.',
            'Roy\'s decide to eat healthy food only was supported by his family.',
            'Oh, I haven\'t yet. I\'ll doing that in a few minutes.',
          ],
          correctAnswer: 'Tom has already done his cardio exercises.',
          correctIndex: 0,
          explanation: 'TG p.186 Act 6 #3: "Tom has already done his cardio exercises. (correct sentence)".',
        ),
        TestQuestionItem(
          id: 'g_34_1_10',
          prompt: '10. Choose a grammatically correct indirect question using Activity 8 phrases:',
          options: [
            'Do you know where did the monarch live?',
            'Do you have any idea how big glaciers can be?',
            'Can you tell me what is an era?',
            'Would you mind telling me why does my head ache?',
          ],
          correctAnswer: 'Do you have any idea how big glaciers can be?',
          correctIndex: 1,
          explanation: 'SB p.186 Act 8 Example: Indirect questions use statement word order (subject before verb: "glaciers can be").',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'v_34_1_1',
          prompt: '1. In Activity 1 ("Words within words"), which words can ALL be made from the letters of "civilisation"?',
          options: [
            'ran, monarch, queen, ship',
            'glacier, bottle, match, torch',
            'tin, salt, civil, ants, sail',
            'museum, palace, hospital',
          ],
          correctAnswer: 'tin, salt, civil, ants, sail',
          correctIndex: 2,
          explanation: 'TG p.183 Act 1: "(e.g. civilisation — tin, salt, civil, ants, sail)".',
        ),
        TestQuestionItem(
          id: 'v_34_1_2',
          prompt: '2. In Activity 3, how long will you live on the island with two friends after finding the bottle?',
          options: ['for one day', 'for a year', 'for six months', 'for a week'],
          correctAnswer: 'for a week',
          correctIndex: 3,
          explanation: 'SB p.183 Act 3: "You are going to live on an island with two friends for a week."',
        ),
        TestQuestionItem(
          id: 'v_34_1_3',
          prompt: '3. How old is the bottle in Activity 3, and why do you bring matches?',
          options: [
            '100 years old; matches are useful for making a fire',
            '10 years old; matches are useful for writing notes',
            '50 years old; matches are useful for catching fish',
            '1,000 years old; matches are useful for reading maps',
          ],
          correctAnswer: '100 years old; matches are useful for making a fire',
          correctIndex: 0,
          explanation: 'SB p.183–184 Act 3: 100-year-old bottle; "We must bring matches. They are useful for making a fire."',
        ),
        TestQuestionItem(
          id: 'v_34_1_4',
          prompt: '4. In Activity 5, what did Prince William work as for the military?',
          options: [
            'a saxophone player',
            'a search and rescue pilot',
            'a film director',
            'a history teacher',
          ],
          correctAnswer: 'a search and rescue pilot',
          correctIndex: 1,
          explanation: 'SB p.185 Act 5: "...worked as a search and rescue pilot for the military".',
        ),
        TestQuestionItem(
          id: 'v_34_1_5',
          prompt: '5. Where did Prince William and Kate meet according to Lina?',
          options: [
            'at Oxford University in England',
            'in Phnom Penh',
            'at St. Andrews University in Scotland',
            'in Sweden',
          ],
          correctAnswer: 'at St. Andrews University in Scotland',
          correctIndex: 2,
          explanation: 'SB p.185 Act 5: "...met while they were studying at St. Andrews University in Scotland."',
        ),
        TestQuestionItem(
          id: 'v_34_1_6',
          prompt: '6. What three artistic things did Lina say King Sihanouk did?',
          options: [
            'built gliders, painted portraits, and invented emojis',
            'studied in Scotland, flew rescue planes, and sailed ships',
            'discovered penicillin, wrote papers, and won a Nobel Prize',
            'directed films, wrote songs, and played the saxophone',
          ],
          correctAnswer: 'directed films, wrote songs, and played the saxophone',
          correctIndex: 3,
          explanation: 'SB p.185 Act 5: "Well, King Sihanouk directed films, wrote songs and played the saxophone."',
        ),
        TestQuestionItem(
          id: 'v_34_1_7',
          prompt: '7. Why was Queen Christina of Sweden famous according to Tony?',
          options: [
            'She didn\'t like wearing the clothes queens were supposed to wear or "acting" like a queen',
            'She discovered the Loch Ness monster',
            'She built the Independence Monument in 1958',
            'She won the Nobel Prize for physics',
          ],
          correctAnswer: 'She didn\'t like wearing the clothes queens were supposed to wear or "acting" like a queen',
          correctIndex: 0,
          explanation: 'SB p.185 Act 5: She didn\'t like wearing queen clothes or "acting" like a queen.',
        ),
        TestQuestionItem(
          id: 'v_34_1_8',
          prompt: '8. In Activity 6 #4 & #5, which two corrected nouns replace "invent" and "decide"?',
          options: [
            'invention & decider',
            'inventor & decision',
            'inventing & deciding',
            'inventor & decided',
          ],
          correctAnswer: 'inventor & decision',
          correctIndex: 1,
          explanation: 'TG p.186 Act 6 #4 ("a German inventor") & #5 ("Roy\'s decision").',
        ),
        TestQuestionItem(
          id: 'v_34_1_9',
          prompt: '9. In Activity 7 #1 ("church, choose, cheese, monarch"), which word is pronounced differently?',
          options: ['church', 'choose', 'monarch', 'cheese'],
          correctAnswer: 'monarch',
          correctIndex: 2,
          explanation: 'TG p.186 Act 7 #1: monarch (ch = /k/, others = /tʃ/).',
        ),
        TestQuestionItem(
          id: 'v_34_1_10',
          prompt: '10. In Activity 7 #3 ("headache, chocolate, chance, children") and #5 ("packed, searched, remembered, spent"), which words are odd ones out?',
          options: [
            'chocolate (#3) & packed (#5)',
            'chance (#3) & searched (#5)',
            'children (#3) & spent (#5)',
            'headache (#3) & remembered (#5)',
          ],
          correctAnswer: 'headache (#3) & remembered (#5)',
          correctIndex: 3,
          explanation: 'TG p.186 Act 7: #3 headache (/k/); #5 remembered (/d/).',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'p_34_1_1',
          word: 'monarch',
          phoneticHint: '2 syllables: MON-arch (ch = /k/)',
          imagePaths: ['assets/starter_images/u34_1.jpg'],
        ),
        VocabWord(
          id: 'p_34_1_2',
          word: 'era',
          phoneticHint: '2 syllables: E-ra (starts with /ɪə/)',
          imagePaths: ['assets/starter_images/u34_2.jpg'],
        ),
        VocabWord(
          id: 'p_34_1_3',
          word: 'headache',
          phoneticHint: '2 syllables: HEAD-ache (ch = /k/)',
          imagePaths: ['assets/starter_images/u34_2.jpg'],
        ),
        VocabWord(
          id: 'p_34_1_4',
          word: 'butterfly',
          phoneticHint: '3 syllables: BUT-ter-fly (ends in /aɪ/)',
          imagePaths: ['assets/starter_images/u34_1.jpg'],
        ),
        VocabWord(
          id: 'p_34_1_5',
          word: 'remembered',
          phoneticHint: '3 syllables: re-MEM-bered (ends in /d/)',
          imagePaths: ['assets/starter_images/unit34_cover.jpg'],
        ),
      ],
    ),
    UnitTestModel(
      id: 'test_unit_34_2',
      unitId: '34',
      title: 'Unit 34 — Test 2',
      description:
          'Extension test for Unit 34: Relative clauses, question tags, Present Perfect vs Past Simple vs Past Continuous, indirect questions, error correction, pronunciation patterns, and Unit 34 vocabulary in fresh contexts.',
      accessCode: '3422',
      grammarQuestions: [
        TestQuestionItem(
          id: 'g_34_2_1',
          prompt: '1. Choose the correct indirect question for: "When was the Royal Palace built?"',
          options: [
            'Do you know when the Royal Palace was built?',
            'Do you know when was the Royal Palace built?',
            'Could you tell me when did they build the Royal Palace?',
            'Do you have any idea when was built the Royal Palace?',
          ],
          correctAnswer: 'Do you know when the Royal Palace was built?',
          correctIndex: 0,
          explanation: 'In an indirect question, the embedded clause uses normal statement word order ("the Royal Palace was built").',
        ),
        TestQuestionItem(
          id: 'g_34_2_2',
          prompt: '2. Choose the correct indirect question for the yes/no question: "Have the rescue pilots landed safely?"',
          options: [
            'I wonder have the rescue pilots landed safely.',
            'I wonder if the rescue pilots have landed safely.',
            'Can you tell me whether did the rescue pilots land safely?',
            'Do you know if have the rescue pilots landed safely?',
          ],
          correctAnswer: 'I wonder if the rescue pilots have landed safely.',
          correctIndex: 1,
          explanation: 'Indirect yes/no questions use "if" or "whether" + subject + auxiliary + verb ("if the rescue pilots have landed").',
        ),
        TestQuestionItem(
          id: 'g_34_2_3',
          prompt: '3. Complete the historical dialogue with the right tenses: "Have you ever _____ (visit) the National Museum?" — "Yes, I _____ (go) there with my class while we _____ (study) Khmer art last term."',
          options: [
            'visited / have gone / studied',
            'visit / went / are studying',
            'visited / went / were studying',
            'visiting / was going / studied',
          ],
          correctAnswer: 'visited / went / were studying',
          correctIndex: 2,
          explanation: 'Life experience ("Have you ever visited"), specific past trip ("went"), and background past action ("while we were studying").',
        ),
        TestQuestionItem(
          id: 'g_34_2_4',
          prompt: '4. Complete both question tags: "The campers haven\'t run out of clean water, _____? And they brought a map and a torch, _____?"',
          options: [
            'haven\'t they? / did they?',
            'do they? / wasn\'t it?',
            'did they? / haven\'t they?',
            'have they? / didn\'t they?',
          ],
          correctAnswer: 'have they? / didn\'t they?',
          correctIndex: 3,
          explanation: '"haven\'t run" (negative present perfect) -> "have they?"; "brought" (positive past simple) -> "didn\'t they?".',
        ),
        TestQuestionItem(
          id: 'g_34_2_5',
          prompt: '5. Combine the two sentences using a relative pronoun: "1953 was the historic year. Cambodia gained its independence in that year."',
          options: [
            '1953 was the historic year when Cambodia gained its independence.',
            '1953 was the historic year who Cambodia gained its independence.',
            '1953 was the historic year which Cambodia gained its independence in that year.',
            '1953 was the historic year where Cambodia gained its independence.',
          ],
          correctAnswer: '1953 was the historic year when Cambodia gained its independence.',
          correctIndex: 0,
          explanation: 'Use "when" to refer to a time or year ("the historic year").',
        ),
        TestQuestionItem(
          id: 'g_34_2_6',
          prompt: '6. Spot and fix the grammar error: "Our team has already pack the tents, matches, and water bottles for the island trip."',
          options: [
            'Change "has" to "did"',
            'Change "pack" to the past participle "packed"',
            'Change "already" to "yet"',
            'Change "Our team" to "They"',
          ],
          correctAnswer: 'Change "pack" to the past participle "packed"',
          correctIndex: 1,
          explanation: 'Present Perfect ("has already ...") requires the past participle "packed".',
        ),
        TestQuestionItem(
          id: 'g_34_2_7',
          prompt: '7. Spot and fix the word-form error: "The teacher praised Nita\'s create of a solar lantern for the camping trip."',
          options: [
            'Change "praised" to "praising"',
            'Change "create" to "created"',
            'Change the verb "create" to the noun "creation"',
            'Change "camping" to "camped"',
          ],
          correctAnswer: 'Change the verb "create" to the noun "creation"',
          correctIndex: 2,
          explanation: 'After a possessive noun ("Nita\'s") and before "of", we need the noun form "creation".',
        ),
        TestQuestionItem(
          id: 'g_34_2_8',
          prompt: '8. Which sentence uses "yet" and "just" accurately?',
          options: [
            'We have yet eaten lunch, but we haven\'t packed our bags just.',
            'We didn\'t eat lunch yet, and we just have pack our bags.',
            'We have already eaten lunch yet, and we just packed.',
            'We have just eaten lunch, but we haven\'t packed our bags yet.',
          ],
          correctAnswer: 'We have just eaten lunch, but we haven\'t packed our bags yet.',
          correctIndex: 3,
          explanation: '"just" goes between have/has and V3 in positive sentences; "yet" goes at the end of negative sentences and questions.',
        ),
        TestQuestionItem(
          id: 'g_34_2_9',
          prompt: '9. Complete the survival sentence with the best modal: "You _____ drink seawater on a desert island because the salt will make you even thirstier."',
          options: [
            'mustn\'t',
            'must',
            'have to',
            'should',
          ],
          correctAnswer: 'mustn\'t',
          correctIndex: 0,
          explanation: '"mustn\'t" warns strongly against a dangerous action.',
        ),
        TestQuestionItem(
          id: 'g_34_2_10',
          prompt: '10. Which word has the SAME /k/ consonant sound for "ch" as "monarch" and "headache"?',
          options: [
            'champion',
            'stomach',
            'cherry',
            'kitchen',
          ],
          correctAnswer: 'stomach',
          correctIndex: 1,
          explanation: '"stomach" ends in /k/ just like "monarch" and "headache", whereas champion, cherry, and kitchen use /tʃ/.',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'v_34_2_1',
          prompt: '1. Complete the sentence: "Ancient Angkor was a remarkable _____ famous for its stone temples, canals, and reservoirs."',
          options: ['saxophone', 'headache', 'civilisation', 'match'],
          correctAnswer: 'civilisation',
          correctIndex: 2,
          explanation: 'A civilisation is an advanced human society with its own culture, cities, and government.',
        ),
        TestQuestionItem(
          id: 'v_34_2_2',
          prompt: '2. Complete the sentence: "Both the United Kingdom and Cambodia have a constitutional _____, where a king or queen is head of state."',
          options: ['glacier', 'decision', 'promise', 'monarchy'],
          correctAnswer: 'monarchy',
          correctIndex: 3,
          explanation: 'A monarchy is a system of government with a king or queen as monarch.',
        ),
        TestQuestionItem(
          id: 'v_34_2_3',
          prompt: '3. Complete the sentence: "When two hikers got lost in the mountains during a snowstorm, a _____ helicopter flew out to find them."',
          options: ['search and rescue', 'rock and roll', 'hide and seek', 'lost and found'],
          correctAnswer: 'search and rescue',
          correctIndex: 0,
          explanation: 'Search and rescue teams locate and save people who are lost or in danger.',
        ),
        TestQuestionItem(
          id: 'v_34_2_4',
          prompt: '4. Complete the sentence: "As the climate warms, huge icy _____ in polar regions are melting into the sea."',
          options: ['monarchs', 'glaciers', 'saxophones', 'matches'],
          correctAnswer: 'glaciers',
          correctIndex: 1,
          explanation: 'Glaciers are massive, slow-moving rivers or sheets of ice.',
        ),
        TestQuestionItem(
          id: 'v_34_2_5',
          prompt: '5. Complete the sentence: "In Phnom Penh, the lotus-shaped _____ was built in 1958 to celebrate Cambodia\'s freedom."',
          options: ['Eiffel Tower', 'St. Andrews University', 'Independence Monument', 'Loch Ness'],
          correctAnswer: 'Independence Monument',
          correctIndex: 2,
          explanation: 'The Independence Monument in Phnom Penh was built in 1958.',
        ),
        TestQuestionItem(
          id: 'v_34_2_6',
          prompt: '6. Complete the sentence: "Moving to a new city was a big _____, so the family discussed it carefully for weeks."',
          options: ['monarch', 'headache', 'empire', 'decision'],
          correctAnswer: 'decision',
          correctIndex: 3,
          explanation: 'A decision is a choice you make after thinking carefully.',
        ),
        TestQuestionItem(
          id: 'v_34_2_7',
          prompt: '7. Complete the sentence: "The Angkorian _____ lasted for several centuries and left behind magnificent temples across Southeast Asia."',
          options: ['era', 'match', 'headache', 'pocket'],
          correctAnswer: 'era',
          correctIndex: 0,
          explanation: 'An era is a long and important period of history.',
        ),
        TestQuestionItem(
          id: 'v_34_2_8',
          prompt: '8. Complete the sentence: "At the jazz concert, the musician played a smooth melody on his shiny brass _____."',
          options: ['glacier', 'saxophone', 'compass', 'bottle'],
          correctAnswer: 'saxophone',
          correctIndex: 1,
          explanation: 'A saxophone is a brass wind instrument often used in jazz and popular music.',
        ),
        TestQuestionItem(
          id: 'v_34_2_9',
          prompt: '9. Complete the sentence: "If you make a _____ to help your friend study for the history test, you should keep your word."',
          options: ['monarch', 'glacier', 'promise', 'legend'],
          correctAnswer: 'promise',
          correctIndex: 2,
          explanation: 'A promise is a firm statement that you will definitely do something.',
        ),
        TestQuestionItem(
          id: 'v_34_2_10',
          prompt: '10. Which past simple verb has a voiced /d/ ending like "remembered" (and NOT a /t/ ending like "packed" or "searched")?',
          options: ['washed', 'laughed', 'helped', 'travelled'],
          correctAnswer: 'travelled',
          correctIndex: 3,
          explanation: '"travelled" ends in the voiced /l/ sound, so -ed is pronounced /d/ (unlike washed, laughed, helped which end in /t/).',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'p_34_2_1',
          word: 'ancient',
          phoneticHint: '2 syllables: AN-cient',
          imagePaths: ['assets/starter_images/u34_1.jpg'],
        ),
        VocabWord(
          id: 'p_34_2_2',
          word: 'treasure',
          phoneticHint: '2 syllables: TREAS-ure',
          imagePaths: ['assets/starter_images/unit34_cover.jpg'],
        ),
        VocabWord(
          id: 'p_34_2_3',
          word: 'calendar',
          phoneticHint: '3 syllables: CAL-en-dar',
          imagePaths: ['assets/starter_images/u34_2.jpg'],
        ),
        VocabWord(
          id: 'p_34_2_4',
          word: 'mechanic',
          phoneticHint: '3 syllables: me-CHAN-ic (ch = /k/)',
          imagePaths: ['assets/starter_images/u34_2.jpg'],
        ),
        VocabWord(
          id: 'p_34_2_5',
          word: 'ceremony',
          phoneticHint: '4 syllables: CER-e-mo-ny',
          imagePaths: ['assets/starter_images/u34_1.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 35 TESTS (Test 1 + Test 2)
    // =========================================================================
    UnitTestModel(
      id: 'test_unit_35_1',
      unitId: '35',
      title: 'Unit 35 — Test 1',
      description:
          'Covers Unit 35 (Book Pages 187–190): Subject & object questions, Paul\'s Pchum Ben visit (present/past simple), will offers, Greenland/Iceland/Singapore comparisons, passive voice, and reported speech.',
      accessCode: '3521',
      grammarQuestions: [
        TestQuestionItem(
          id: 'g_35_1_1',
          prompt: '1. From Activity 2 ("I love swimming and I went to the beach with my friends last weekend."), which is the SUBJECT question?',
          options: [
            'Who went to the beach with friends last weekend?',
            'What do you love?',
            'Where did you go last weekend?',
            'When did you go to the beach?',
          ],
          correctAnswer: 'Who went to the beach with friends last weekend?',
          correctIndex: 0,
          explanation: 'SB p.187 Act 2 Example: "Subject Questions: Who went to the beach with friends last weekend?"',
        ),
        TestQuestionItem(
          id: 'g_35_1_2',
          prompt: '2. Complete Paul\'s story (Act 3A #1–4): "Last September, my school ___ (arrange) some exchange programs and I ___ (get) the chance... I usually ___ (feel) nervous, but I only ___ (feel) excited."',
          options: [
            'arranges / gets / felt / feel',
            'arranged / got / feel / felt',
            'arranged / get / feeling / felt',
            'arrange / got / feels / felt',
          ],
          correctAnswer: 'arranged / got / feel / felt',
          correctIndex: 1,
          explanation: 'TG p.187 Act 3A: 1. arranged; 2. got; 3. feel ("usually" present habit); 4. felt (past trip).',
        ),
        TestQuestionItem(
          id: 'g_35_1_3',
          prompt: '3. Complete Act 3A #7–9: "For every exchange program, students ___ (stay) with a host family of the country they ___ (visit). Therefore, this time I ___ (stay)..."',
          options: [
            'stayed / visited / stay',
            'stay / visited / stays',
            'stay / visit / stayed',
            'staying / visit / stayed',
          ],
          correctAnswer: 'stay / visit / stayed',
          correctIndex: 2,
          explanation: 'TG p.187 Act 3A: 7. stay; 8. visit (general rule); 9. stayed ("this time" past trip).',
        ),
        TestQuestionItem(
          id: 'g_35_1_4',
          prompt: '4. Complete Act 3A #13–14 & #17–18: "Pchum Ben ___ (be) a national celebration... my host family ___ (take) me to pagoda... I really ___ (have) a great time and ___ (learn) many things."',
          options: [
            'was / take / have / learn',
            'is / takes / had / learning',
            'were / took / has / learnt',
            'is / took / had / learnt',
          ],
          correctAnswer: 'is / took / had / learnt',
          correctIndex: 3,
          explanation: 'TG p.187 Act 3A: 13. is; 14. took; 17. had; 18. learnt.',
        ),
        TestQuestionItem(
          id: 'g_35_1_5',
          prompt: '5. Give an immediate response using "will" (Act 4 #2): "I need to buy a book, but it\'s so expensive."',
          options: [
            'I\'ll lend you some money.',
            'I lent you some money yesterday.',
            'I\'ll buying you a book.',
            'I won\'t read books.',
          ],
          correctAnswer: 'I\'ll lend you some money.',
          correctIndex: 0,
          explanation: 'TG p.188 Act 4 #2: "I\'ll lend you some money."',
        ),
        TestQuestionItem(
          id: 'g_35_1_6',
          prompt: '6. Choose the accurate comparative and superlative sentences from Activity 5:',
          options: [
            'Singapore is larger than Iceland, and Greenland is the hottest.',
            'Iceland is smaller than Greenland, and Singapore has the largest population.',
            'Greenland is the smallest country, and Iceland is hotter than Singapore.',
            'Iceland is more cold than Greenland in winter.',
          ],
          correctAnswer: 'Iceland is smaller than Greenland, and Singapore has the largest population.',
          correctIndex: 1,
          explanation: 'TG p.189 Act 5 Suggested answers: "Iceland is smaller than Greenland." / "Singapore has the largest population."',
        ),
        TestQuestionItem(
          id: 'g_35_1_7',
          prompt: '7. Rewrite in PRESENT passive (Act 7 #2): "Over 4 million tourists visit the Colosseum in Italy every year."',
          options: [
            'The Colosseum in Italy was visited by over 4 million tourists every year.',
            'Over 4 million tourists are visited the Colosseum every year.',
            'The Colosseum in Italy is visited by over 4 million tourists every year.',
            'The Colosseum in Italy visiting by over 4 million tourists.',
          ],
          correctAnswer: 'The Colosseum in Italy is visited by over 4 million tourists every year.',
          correctIndex: 2,
          explanation: 'TG p.190 Act 7 #2: "The Colosseum in Italy is visited by over 4 million tourists every year."',
        ),
        TestQuestionItem(
          id: 'g_35_1_8',
          prompt: '8. Rewrite in PAST passive (Act 7 #3): "They named the Eiffel Tower in Paris after Gustave Eiffel."',
          options: [
            'The Eiffel Tower in Paris is named after Gustave Eiffel.',
            'Gustave Eiffel was named after the Eiffel Tower.',
            'The Eiffel Tower in Paris named by them.',
            'The Eiffel Tower in Paris was named after Gustave Eiffel.',
          ],
          correctAnswer: 'The Eiffel Tower in Paris was named after Gustave Eiffel.',
          correctIndex: 3,
          explanation: 'TG p.190 Act 7 #3: "The Eiffel Tower in Paris was named after Gustave Eiffel."',
        ),
        TestQuestionItem(
          id: 'g_35_1_9',
          prompt: '9. Rewrite in PAST passive (Act 7 #7): "Martin Cooper made the first ever mobile phone call in 1973 in New York City to his rival."',
          options: [
            'The first ever mobile phone call was made by Martin Cooper in 1973 in New York City to his rival.',
            'The first ever mobile phone call is made by Martin Cooper in 1973.',
            'Martin Cooper was made the first ever mobile phone call in 1973.',
            'The first ever mobile phone call were made in 1973.',
          ],
          correctAnswer: 'The first ever mobile phone call was made by Martin Cooper in 1973 in New York City to his rival.',
          correctIndex: 0,
          explanation: 'TG p.190 Act 7 #7: "The first ever mobile phone call was made by Martin Cooper in 1973 in New York City to his rival."',
        ),
        TestQuestionItem(
          id: 'g_35_1_10',
          prompt: '10. Report Mrs. Dany\'s notes (Act 8 Example): "Mrs. Dany: teaches English to 5 different 11 grade classes. Is struggling to find extra resources..."',
          options: [
            'Mrs. Dany said she teaches English to 5 grade 11 classes and is struggling.',
            'Mrs. Dany said she taught English to 5 grade 11 classes and she was struggling to find extra resources.',
            'Mrs. Dany said she teaching English and was struggle.',
            'Mrs. Dany told me she will teach 5 grade 11 classes.',
          ],
          correctAnswer: 'Mrs. Dany said she taught English to 5 grade 11 classes and she was struggling to find extra resources.',
          correctIndex: 1,
          explanation: 'SB p.190 Act 8 Example: teaches -> taught; is struggling -> was struggling.',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'v_35_1_1',
          prompt: '1. Where is Paul from, and who was his Cambodian host brother during Pchum Ben?',
          options: [
            'Australia; his host brother was Daro',
            'Iceland; his host brother was Tola',
            'England; his host brother was Piseth',
            'Singapore; his host brother was Tim',
          ],
          correctAnswer: 'England; his host brother was Piseth',
          correctIndex: 2,
          explanation: 'SB p.187 Act 3A: "My name is Paul. I am from England... His name is Piseth."',
        ),
        TestQuestionItem(
          id: 'v_35_1_2',
          prompt: '2. What did Piseth tell Paul BEFORE they went to the pagodas?',
          options: [
            'to greet elders with a handshake',
            'to bring heavy winter jackets',
            'to wear a cap inside the pagoda',
            'to wear appropriate clothes and not to wear a hat',
          ],
          correctAnswer: 'to wear appropriate clothes and not to wear a hat',
          correctIndex: 3,
          explanation: 'SB p.188 Act 3A: "Before we went to the pagodas, Piseth told me to wear appropriate clothes and not to wear a hat."',
        ),
        TestQuestionItem(
          id: 'v_35_1_3',
          prompt: '3. According to Activity 3B, how should exchange students greet people in Cambodia (instead of a handshake with elders)?',
          options: [
            'by putting their hands pressed together',
            'by waving from across the street',
            'by bowing to the floor',
            'by clapping twice',
          ],
          correctAnswer: 'by putting their hands pressed together',
          correctIndex: 0,
          explanation: 'TG p.188 Act 3B #1: "You should greet people by putting your hands pressed together."',
        ),
        TestQuestionItem(
          id: 'v_35_1_4',
          prompt: '4. In Activity 4, what problem does the response "I\'ll show you" solve?',
          options: [
            'We\'ve run out of milk at home.',
            'Setting up this tent is very confusing and difficult.',
            'Urghhhh my bike is broken again.',
            'I need to buy a book, but it\'s so expensive.',
          ],
          correctAnswer: 'Setting up this tent is very confusing and difficult.',
          correctIndex: 1,
          explanation: 'TG p.188 Act 4 #5: "Setting up this tent is very confusing and difficult." -> "I\'ll show you."',
        ),
        TestQuestionItem(
          id: 'v_35_1_5',
          prompt: '5. Which country in Activity 5 is almost always cold (-10°C), has a large snowy area (2.166M km²), and fewer than 60,000 people?',
          options: ['Iceland', 'Singapore', 'Greenland', 'Cambodia'],
          correctAnswer: 'Greenland',
          correctIndex: 2,
          explanation: 'SB p.189 Act 5: Greenland.',
        ),
        TestQuestionItem(
          id: 'v_35_1_6',
          prompt: '6. Which country in Activity 5 is in Europe, has ~357,050 people, and summer weather between 13–15°C (up to 20–25°C)?',
          options: ['Greenland', 'Singapore', 'England', 'Iceland'],
          correctAnswer: 'Iceland',
          correctIndex: 3,
          explanation: 'SB p.189 Act 5: Iceland.',
        ),
        TestQuestionItem(
          id: 'v_35_1_7',
          prompt: '7. Which country in Activity 5 has an area of only 719 km², 5.61 million people, and average temperature 31–33°C?',
          options: ['Singapore', 'Iceland', 'Greenland', 'Italy'],
          correctAnswer: 'Singapore',
          correctIndex: 0,
          explanation: 'SB p.189 Act 5: Singapore.',
        ),
        TestQuestionItem(
          id: 'v_35_1_8',
          prompt: '8. Why did Chef George Crum create potato chips in 1853 (Activity 7 #4)?',
          options: [
            'Because he wanted to win the Nobel Prize',
            'Because his customers kept complaining his potatoes were not crunchy',
            'Because he ran out of milk at home',
            'Because he worked in a laboratory',
          ],
          correctAnswer: 'Because his customers kept complaining his potatoes were not crunchy',
          correctIndex: 1,
          explanation: 'SB p.190 Act 7 #4: "...after his customers kept complaining his potatoes were not crunchy."',
        ),
        TestQuestionItem(
          id: 'v_35_1_9',
          prompt: '9. Why do people celebrate Ada Lovelace Day (ADA) according to Activity 7 #5?',
          options: [
            'for building the Eiffel Tower',
            'for gifting a home to Queen Elizabeth II',
            'for her impressive contribution to science',
            'for making the first mobile phone call',
          ],
          correctAnswer: 'for her impressive contribution to science',
          correctIndex: 2,
          explanation: 'SB p.190 Act 7 #5: "People celebrate Ada Lovelace Day (ADA) for her impressive contribution to science."',
        ),
        TestQuestionItem(
          id: 'v_35_1_10',
          prompt: '10. At Pka Chhuk High School (Activity 8), how does Yada love learning English?',
          options: [
            'by working only in big noisy debates',
            'by playing mobile video games',
            'by writing passive sentences only',
            'through reading and pictures',
          ],
          correctAnswer: 'through reading and pictures',
          correctIndex: 3,
          explanation: 'SB p.190 Act 8: "Yada: is usually shy when speaking English. Loves learning English through reading and pictures."',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'p_35_1_1',
          word: 'appropriate',
          phoneticHint: '4 syllables: ap-PRO-pri-ate',
          imagePaths: ['assets/starter_images/u35_1.jpg'],
        ),
        VocabWord(
          id: 'p_35_1_2',
          word: 'celebration',
          phoneticHint: '4 syllables: cel-e-BRA-tion',
          imagePaths: ['assets/starter_images/u35_1.jpg'],
        ),
        VocabWord(
          id: 'p_35_1_3',
          word: 'population',
          phoneticHint: '4 syllables: pop-u-LA-tion',
          imagePaths: ['assets/starter_images/u35_2.jpg'],
        ),
        VocabWord(
          id: 'p_35_1_4',
          word: 'Colosseum',
          phoneticHint: '4 syllables: Col-os-SE-um',
          imagePaths: ['assets/starter_images/u35_2.jpg'],
        ),
        VocabWord(
          id: 'p_35_1_5',
          word: 'interactive',
          phoneticHint: '4 syllables: in-ter-AC-tive',
          imagePaths: ['assets/starter_images/unit35_cover.jpg'],
        ),
      ],
    ),
    UnitTestModel(
      id: 'test_unit_35_2',
      unitId: '35',
      title: 'Unit 35 — Test 2',
      description:
          'Extension test for Unit 35: Present Simple vs Past Simple, spontaneous "will" offers, comparatives & superlatives, present/past passive, reported speech, subject/object questions, and Unit 35 vocabulary in fresh contexts.',
      accessCode: '3522',
      grammarQuestions: [
        TestQuestionItem(
          id: 'g_35_2_1',
          prompt: '1. Complete the paragraph with Present Simple or Past Simple: "Cambodian families usually _____ (prepare) special rice cakes for Pchum Ben, and last autumn my cousin _____ (teach) me how to wrap them in banana leaves."',
          options: [
            'prepare / taught',
            'prepared / teaches',
            'prepares / taught',
            'are preparing / teach',
          ],
          correctAnswer: 'prepare / taught',
          correctIndex: 0,
          explanation: '"usually" signals a Present Simple tradition ("prepare"); "last autumn" signals a finished Past Simple event ("taught").',
        ),
        TestQuestionItem(
          id: 'g_35_2_2',
          prompt: '2. Your friend says: "Oh no, I left my umbrella at home and it\'s starting to rain!" Choose the best immediate offer:',
          options: [
            'I shared my umbrella with you yesterday.',
            'Don\'t worry, I\'ll share my umbrella with you.',
            'I am sharing my umbrella every week.',
            'I\'ll shared my umbrella with you.',
          ],
          correctAnswer: 'Don\'t worry, I\'ll share my umbrella with you.',
          correctIndex: 1,
          explanation: 'Spontaneous offers made at the moment of speaking use "I\'ll + base verb".',
        ),
        TestQuestionItem(
          id: 'g_35_2_3',
          prompt: '3. Compare the three cities using the data: City A (400 km², 4M people), City B (1,200 km², 1.5M people), City C (900 km², 800k people). Which statement is TRUE?',
          options: [
            'City A has the largest land area, and City B is smaller than City C.',
            'City C is more crowded than City A, and City B is the smallest.',
            'City A is the smallest in area, but it is more crowded than City B and City C.',
            'City B has a larger population than City A.',
          ],
          correctAnswer: 'City A is the smallest in area, but it is more crowded than City B and City C.',
          correctIndex: 2,
          explanation: '400 km² is the smallest area, and 4 million people is the largest population (most crowded).',
        ),
        TestQuestionItem(
          id: 'g_35_2_4',
          prompt: '4. Choose the correct PRESENT passive rewrite: "Millions of travellers use Changi Airport in Singapore every month."',
          options: [
            'Changi Airport in Singapore was used by millions of travellers every month.',
            'Changi Airport in Singapore are used by millions of travellers every month.',
            'Millions of travellers are used by Changi Airport every month.',
            'Changi Airport in Singapore is used by millions of travellers every month.',
          ],
          correctAnswer: 'Changi Airport in Singapore is used by millions of travellers every month.',
          correctIndex: 3,
          explanation: '"Changi Airport" is singular and "every month" is present simple -> "is used".',
        ),
        TestQuestionItem(
          id: 'g_35_2_5',
          prompt: '5. Choose the correct PAST passive rewrite: "Cambodian artisans carved the stone bas-reliefs at Angkor Wat centuries ago."',
          options: [
            'The stone bas-reliefs at Angkor Wat were carved by Cambodian artisans centuries ago.',
            'The stone bas-reliefs at Angkor Wat was carved by Cambodian artisans centuries ago.',
            'The stone bas-reliefs at Angkor Wat are carved by Cambodian artisans centuries ago.',
            'Cambodian artisans were carved by the stone bas-reliefs centuries ago.',
          ],
          correctAnswer: 'The stone bas-reliefs at Angkor Wat were carved by Cambodian artisans centuries ago.',
          correctIndex: 0,
          explanation: 'Plural subject ("The stone bas-reliefs") + past time ("centuries ago") -> "were carved".',
        ),
        TestQuestionItem(
          id: 'g_35_2_6',
          prompt: '6. Report Vicheka\'s interview notes: "Vicheka: enjoys speaking English with exchange students. Is planning a cultural club at school."',
          options: [
            'Vicheka said that he enjoys speaking English and is planning a cultural club.',
            'Vicheka said that he enjoyed speaking English with exchange students and he was planning a cultural club at school.',
            'Vicheka told that he enjoying speaking English and was plan a cultural club.',
            'Vicheka said that I enjoyed speaking English and was planning a cultural club.',
          ],
          correctAnswer: 'Vicheka said that he enjoyed speaking English with exchange students and he was planning a cultural club at school.',
          correctIndex: 1,
          explanation: 'In reported speech: enjoys -> enjoyed; is planning -> was planning.',
        ),
        TestQuestionItem(
          id: 'g_35_2_7',
          prompt: '7. For the sentence "My host mother cooked fish amok for our welcome dinner.", which option pairs the correct SUBJECT question and OBJECT question?',
          options: [
            'Subject Q: What did your host mother cook? | Object Q: Who cooked fish amok?',
            'Subject Q: Who did cook fish amok? | Object Q: What cooked your host mother?',
            'Subject Q: Who cooked fish amok for your welcome dinner? | Object Q: What did your host mother cook for your welcome dinner?',
            'Subject Q: Where did she cook fish amok? | Object Q: When did she cook it?',
          ],
          correctAnswer: 'Subject Q: Who cooked fish amok for your welcome dinner? | Object Q: What did your host mother cook for your welcome dinner?',
          correctIndex: 2,
          explanation: '"Who cooked...?" asks for the subject; "What did your host mother cook...?" asks for the object.',
        ),
        TestQuestionItem(
          id: 'g_35_2_8',
          prompt: '8. Complete the cultural advice sentence: "When visiting a Buddhist pagoda, you _____ wear respectful clothes that cover your shoulders and knees."',
          options: [
            'mustn\'t',
            'shouldn\'t',
            'can\'t',
            'should',
          ],
          correctAnswer: 'should',
          correctIndex: 3,
          explanation: '"should + base verb" gives cultural advice about appropriate behaviour.',
        ),
        TestQuestionItem(
          id: 'g_35_2_9',
          prompt: '9. Complete the passive comparison: "More coffee _____ in Brazil than in Iceland because Brazil\'s climate is much _____."',
          options: [
            'is grown / warmer',
            'was grow / warmest',
            'are grown / more warm',
            'grows / warmest',
          ],
          correctAnswer: 'is grown / warmer',
          correctIndex: 0,
          explanation: 'Uncountable "coffee" takes singular present passive "is grown", and comparing two countries takes "warmer".',
        ),
        TestQuestionItem(
          id: 'g_35_2_10',
          prompt: '10. Report the exchange student\'s sentence: "I don\'t want to leave Cambodia because my host family is so kind to me."',
          options: [
            'He said that he doesn\'t want to leave Cambodia because his host family was kind.',
            'He said that he didn\'t want to leave Cambodia because his host family was so kind to him.',
            'He said that I didn\'t want to leave Cambodia because my host family was kind.',
            'He told that he wasn\'t want to leave Cambodia.',
          ],
          correctAnswer: 'He said that he didn\'t want to leave Cambodia because his host family was so kind to him.',
          correctIndex: 1,
          explanation: 'don\'t want -> didn\'t want; my -> his; is -> was; me -> him.',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'v_35_2_1',
          prompt: '1. Complete the sentence: "Through the high school _____, ten Cambodian students spent a month studying in Japan."',
          options: ['video game console', 'handshake', 'exchange program', 'Colosseum'],
          correctAnswer: 'exchange program',
          correctIndex: 2,
          explanation: 'An exchange program lets students study and live in another country.',
        ),
        TestQuestionItem(
          id: 'v_35_2_2',
          prompt: '2. Complete the sentence: "During her stay in Battambang, Sarah lived with a welcoming _____ who treated her like their own daughter."',
          options: ['population', 'Eiffel Tower', 'mobile phone', 'host family'],
          correctAnswer: 'host family',
          correctIndex: 3,
          explanation: 'A host family welcomes an exchange student into their home.',
        ),
        TestQuestionItem(
          id: 'v_35_2_3',
          prompt: '3. Complete the sentence: "Taking off your shoes before entering a home or temple is one of the most important _____ in Cambodia."',
          options: ['customs', 'consoles', 'rivals', 'glaciers'],
          correctAnswer: 'customs',
          correctIndex: 0,
          explanation: 'Customs are traditional ways of behaving in a society or culture.',
        ),
        TestQuestionItem(
          id: 'v_35_2_4',
          prompt: '4. Complete the sentence: "Shorts and a beach cap are not _____ clothes for visiting the Royal Palace or a sacred temple."',
          options: ['crunchy', 'appropriate', 'interactive', 'snowy'],
          correctAnswer: 'appropriate',
          correctIndex: 1,
          explanation: '"Appropriate" means suitable, proper, and respectful for a situation or place.',
        ),
        TestQuestionItem(
          id: 'v_35_2_5',
          prompt: '5. Complete the sentence: "In Western business meetings, people often greet each other with a firm _____, whereas Cambodians press their hands together."',
          options: ['pagoda', 'population', 'handshake', 'celebration'],
          correctAnswer: 'handshake',
          correctIndex: 2,
          explanation: 'A handshake is a greeting where two people clasp hands.',
        ),
        TestQuestionItem(
          id: 'v_35_2_6',
          prompt: '6. Complete the sentence: "Students enjoy Mrs. Sokha\'s English lessons because she uses _____ games, pair interviews, and role-plays."',
          options: ['frozen', 'unnoticed', 'crunchy', 'interactive'],
          correctAnswer: 'interactive',
          correctIndex: 3,
          explanation: 'Interactive lessons involve students actively talking and working with each other.',
        ),
        TestQuestionItem(
          id: 'v_35_2_7',
          prompt: '7. Complete the sentence: "Phnom Penh\'s _____ has grown rapidly over the past twenty years as more people move to the capital for work and study."',
          options: ['population', 'handshake', 'console', 'pagoda'],
          correctAnswer: 'population',
          correctIndex: 0,
          explanation: 'Population is the total number of people living in a city or country.',
        ),
        TestQuestionItem(
          id: 'v_35_2_8',
          prompt: '8. Complete the sentence: "During _____, Cambodian families gather at pagodas to offer food and prayers in honour of their ancestors."',
          options: ['Ada Lovelace Day', 'Pchum Ben', 'Earth Day', 'Mother\'s Day'],
          correctAnswer: 'Pchum Ben',
          correctIndex: 1,
          explanation: 'Pchum Ben is the 15-day Cambodian religious festival when families visit pagodas.',
        ),
        TestQuestionItem(
          id: 'v_35_2_9',
          prompt: '9. Complete the sentence: "Before smartphones existed, families connected a _____ to their television set to play games together."',
          options: ['host family', 'custom', 'video game console', 'pagoda'],
          correctAnswer: 'video game console',
          correctIndex: 2,
          explanation: 'A video game console is an electronic device made for playing video games.',
        ),
        TestQuestionItem(
          id: 'v_35_2_10',
          prompt: '10. Complete the sentence: "Freshly fried potato chips and spring rolls should be crispy and _____, not soft or soggy."',
          options: ['shy', 'cold', 'polite', 'crunchy'],
          correctAnswer: 'crunchy',
          correctIndex: 3,
          explanation: '"Crunchy" describes food that makes a crisp sound when you bite it.',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'p_35_2_1',
          word: 'generous',
          phoneticHint: '3 syllables: GEN-er-ous',
          imagePaths: ['assets/starter_images/u35_1.jpg'],
        ),
        VocabWord(
          id: 'p_35_2_2',
          word: 'temperature',
          phoneticHint: '3–4 syllables: TEM-per-a-ture',
          imagePaths: ['assets/starter_images/u35_2.jpg'],
        ),
        VocabWord(
          id: 'p_35_2_3',
          word: 'architecture',
          phoneticHint: '4 syllables: AR-chi-tec-ture (ch = /k/)',
          imagePaths: ['assets/starter_images/u35_2.jpg'],
        ),
        VocabWord(
          id: 'p_35_2_4',
          word: 'monument',
          phoneticHint: '3 syllables: MON-u-ment',
          imagePaths: ['assets/starter_images/u35_2.jpg'],
        ),
        VocabWord(
          id: 'p_35_2_5',
          word: 'experience',
          phoneticHint: '4 syllables: ex-PE-ri-ence',
          imagePaths: ['assets/starter_images/unit35_cover.jpg'],
        ),
      ],
    ),
  ],
);
