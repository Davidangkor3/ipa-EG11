import 'package:flutter/material.dart';
import '../models/unit_seed_bundle.dart';
import '../models/vocab_models.dart';
import '../screens/unit_games_screens.dart';

/// Complete seed bundle for:
/// - Unit 6 (PDF Pages 25–28, Book Pages 31–34): "REVIEW (Units 1–5)"
/// - Unit 7A (PDF Pages 29–31, Book Pages 35–37): "THE WORLD AROUND US"
/// - Unit 7B (PDF Pages 32–34, Book Pages 38–40): "THE WORLD AROUND US"
/// - Unit 8A (PDF Pages 35–37, Book Pages 41–43): "THE NATURAL WORLD"
/// - Unit 8B (PDF Pages 38–40, Book Pages 44–46): "THE NATURAL WORLD"
final UnitSeedBundle kUnit6To8SeedBundle = UnitSeedBundle(
  units: [
    BookUnitConfig(
      unitId: '6',
      title: 'Unit 6 — Review (Units 1–5)',
      subtitle:
          'Review (PDF Pages 25–28, Book Pages 31–34): Question forms, Richard\'s email (present vs past simple), signs with must/mustn\'t, modal review (should/can/must), giving directions from the pagoda, and Wat Phnom tour guide rules.',
      pdfPageRange: 'PDF Pages 25–28',
      coverImagePath: 'assets/starter_images/unit6_cover.jpg',
      aims: [
        'Write questions from answers and contrast present simple vs past simple in Richard\'s email to England.',
        'Interpret signs and everyday rules using must, mustn\'t, should, shouldn\'t, can, and can\'t.',
        'Describe how to get from the pagoda to places on a town map and give rainy-season tour guide advice for Wat Phnom.',
      ],
    ),
    BookUnitConfig(
      unitId: '7A',
      title: 'Unit 7A — The World Around Us',
      subtitle:
          'Lesson A (PDF Pages 29–31, Book Pages 35–37): Natural places (ocean, lake, river, desert, volcano, mountain, waterfall, forest, hill), comparative adjectives (-er vs more), and Antarctica vs The Sahara.',
      pdfPageRange: 'PDF Pages 29–31',
      coverImagePath: 'assets/starter_images/unit7a_cover.jpg',
      aims: [
        'Identify and describe natural features including deserts, hills, mountains, rivers, oceans, lakes, forests, waterfalls, and volcanoes.',
        'Form and apply comparative adjectives (-er / -ier vs more + adjective) to compare natural places.',
        'Read and compare extreme climates, wildlife, population, freshwater, and solar energy in Antarctica and the Sahara.',
      ],
    ),
    BookUnitConfig(
      unitId: '7B',
      title: 'Unit 7B — The World Around Us',
      subtitle:
          'Lesson B (PDF Pages 32–34, Book Pages 38–40): Wild & cute animals (alligator, scorpion, hippopotamus, cheetah, hamster, rabbit), adjectives (adorable, dangerous, fluffy, heavy, light, quick), superlatives, and three types of bears.',
      pdfPageRange: 'PDF Pages 32–34',
      coverImagePath: 'assets/starter_images/unit7b_cover.jpg',
      aims: [
        'Name and describe animals such as alligators, scorpions, hippopotamuses, cheetahs, hamsters, rabbits, and bears.',
        'Form comparative and superlative adjectives (e.g. fluffier / fluffiest, more dangerous / most dangerous).',
        'Compare brown bears (grizzlies), pandas, and polar bears using comparative and superlative sentences.',
      ],
    ),
    BookUnitConfig(
      unitId: '8A',
      title: 'Unit 8A — The Natural World',
      subtitle:
          'Lesson A (PDF Pages 35–37, Book Pages 41–43): Insects, amphibians & reptiles (beetle, cockroach, mosquito, butterfly, frog, toad, crocodile, turtle, snake, gecko), describing animals, and Yes/No questions & short answers.',
      pdfPageRange: 'PDF Pages 35–37',
      coverImagePath: 'assets/starter_images/unit8a_cover.jpg',
      aims: [
        'Name common small animals in Southeast Asia and group them into insects, amphibians, and reptiles.',
        'Describe animals using adjective pairs such as black and fat, pretty and colourful, or small and dangerous.',
        'Ask and answer Yes/No questions starting with Do, Are, and Can using pronouns in short answers.',
      ],
    ),
    BookUnitConfig(
      unitId: '8B',
      title: 'Unit 8B — The Natural World',
      subtitle:
          'Lesson B (PDF Pages 38–40, Book Pages 44–46): Life cycle of a beetle (eggs, larva, pupa, adult beetle), life cycle of a frog (frogspawn, tadpole, tadpole with legs, froglet, adult frog), sequencing words, and verbs of change.',
      pdfPageRange: 'PDF Pages 38–40',
      coverImagePath: 'assets/starter_images/unit8b_cover.jpg',
      aims: [
        'Describe the four stages of a beetle\'s life cycle (eggs, larva, pupa, adult beetle).',
        'Describe the five stages of a frog\'s life cycle (frogspawn, tadpole, tadpole with legs, froglet, adult frog).',
        'Use sequencing words (first, then, next, after that, finally) and verbs of change (become, turn into, change into).',
      ],
    ),
  ],
  categories: [
    // =========================================================================
    // UNIT 6 CATEGORIES (2 categories, 8 words each)
    // =========================================================================
    VocabCategory(
      id: 'cat-6-1',
      name: '6A: Signs, Rules & Town Places',
      bookName: 'Unit 6',
      description:
          'Unit 6 (Pages 32–34): Town map places around the pagoda, traffic signs, and Wat Phnom rainy-season items.',
      coverImagePath: 'assets/starter_images/u6_1.jpg',
      accessCode: '6101',
      words: [
        VocabWord(
          id: 'w-6-1',
          word: 'cinema',
          phoneticHint: '/ˈsɪnəmə/ — Top row on the map, left of the railway station',
          imagePaths: ['assets/starter_images/u6_1.jpg'],
        ),
        VocabWord(
          id: 'w-6-2',
          word: 'railway station',
          phoneticHint: '/ˈreɪlweɪ ˈsteɪʃən/ — Between the cinema and post office',
          imagePaths: ['assets/starter_images/u6_1.jpg'],
        ),
        VocabWord(
          id: 'w-6-3',
          word: 'post office',
          phoneticHint: '/pəʊst ˈɒfɪs/ — Top-right building on the town map',
          imagePaths: ['assets/starter_images/u6_1.jpg'],
        ),
        VocabWord(
          id: 'w-6-4',
          word: 'museum',
          phoneticHint: '/mjuːˈziːəm/ — Above the night market and below the bus station',
          imagePaths: ['assets/starter_images/u6_1.jpg'],
        ),
        VocabWord(
          id: 'w-6-5',
          word: 'night market',
          phoneticHint: '/naɪt ˈmɑːkɪt/ — Right next to the pagoda on the bottom road',
          imagePaths: ['assets/starter_images/u6_1.jpg'],
        ),
        VocabWord(
          id: 'w-6-6',
          word: 'roundabout',
          phoneticHint: '/ˈraʊndəbaʊt/ — Circular road junction near the bank and hospital',
          imagePaths: ['assets/starter_images/u6_1.jpg'],
        ),
        VocabWord(
          id: 'w-6-7',
          word: 'raincoat',
          phoneticHint: '/ˈreɪnkəʊt/ — You should wear a raincoat when it rains',
          imagePaths: ['assets/starter_images/u6_1.jpg'],
        ),
        VocabWord(
          id: 'w-6-8',
          word: 'umbrella',
          phoneticHint: '/ʌmˈbrelə/ — Bring an umbrella on the rainy-season Wat Phnom tour',
          imagePaths: ['assets/starter_images/u6_1.jpg'],
        ),
      ],
    ),
    VocabCategory(
      id: 'cat-6-2',
      name: '6B: Customs, Modals & Past Review',
      bookName: 'Unit 6',
      description:
          'Unit 6 (Pages 31–32): Key words from Richard\'s email, sign rules, and modal review sentences.',
      coverImagePath: 'assets/starter_images/u6_2.jpg',
      accessCode: '6102',
      words: [
        VocabWord(
          id: 'w-6-9',
          word: 'passport',
          phoneticHint: '/ˈpɑːspɔːt/ — Foreigners must show their passports at a hotel',
          imagePaths: ['assets/starter_images/u6_2.jpg'],
        ),
        VocabWord(
          id: 'w-6-10',
          word: 'toothache',
          phoneticHint: '/ˈtuːθeɪk/ — Sophal shouldn\'t eat too much ice cream',
          imagePaths: ['assets/starter_images/u6_2.jpg'],
        ),
        VocabWord(
          id: 'w-6-11',
          word: 'custom',
          phoneticHint: '/ˈkʌstəm/ — Traditional rule (women mustn\'t touch monks)',
          imagePaths: ['assets/starter_images/u6_2.jpg'],
        ),
        VocabWord(
          id: 'w-6-12',
          word: 'keep out',
          phoneticHint: '/kiːp aʊt/ — Warning sign meaning you must not enter',
          imagePaths: ['assets/starter_images/u6_2.jpg'],
        ),
        VocabWord(
          id: 'w-6-13',
          word: 'one way',
          phoneticHint: '/wʌn weɪ/ — Traffic sign showing cars must go in one direction',
          imagePaths: ['assets/starter_images/u6_2.jpg'],
        ),
        VocabWord(
          id: 'w-6-14',
          word: 'turn left',
          phoneticHint: '/tɜːn left/ — Crossed-out arrow means you mustn\'t turn left',
          imagePaths: ['assets/starter_images/u6_2.jpg'],
        ),
        VocabWord(
          id: 'w-6-15',
          word: 'Italian restaurant',
          phoneticHint: '/ɪˈtæliən ˈrestərɒnt/ — Where Richard and Vicki went for dinner',
          imagePaths: ['assets/starter_images/u6_2.jpg'],
        ),
        VocabWord(
          id: 'w-6-16',
          word: 'beef soup',
          phoneticHint: '/biːf suːp/ — "My mum\'s favourite food is beef soup."',
          imagePaths: ['assets/starter_images/u6_2.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 7A CATEGORIES (2 categories, 8 words each)
    // =========================================================================
    VocabCategory(
      id: 'cat-7a-1',
      name: '7A: Natural Places',
      bookName: 'Unit 7A',
      description:
          'Unit 7A (Page 35, Activity 1A): Nine natural features of the world around us.',
      coverImagePath: 'assets/starter_images/u7a_1.jpg',
      accessCode: '7101',
      words: [
        VocabWord(
          id: 'w-7a-1',
          word: 'ocean',
          phoneticHint: '/ˈəʊʃən/ — Huge body of salty water (bigger than a lake)',
          imagePaths: ['assets/starter_images/u7a_1.jpg'],
        ),
        VocabWord(
          id: 'w-7a-2',
          word: 'lake',
          phoneticHint: '/leɪk/ — Fresh water surrounded by land',
          imagePaths: ['assets/starter_images/u7a_1.jpg'],
        ),
        VocabWord(
          id: 'w-7a-3',
          word: 'river',
          phoneticHint: '/ˈrɪvə/ — Long flowing stream of water winding through land',
          imagePaths: ['assets/starter_images/u7a_1.jpg'],
        ),
        VocabWord(
          id: 'w-7a-4',
          word: 'desert',
          phoneticHint: '/ˈdezət/ — Very dry land with barely any rain or snow',
          imagePaths: ['assets/starter_images/u7a_1.jpg'],
        ),
        VocabWord(
          id: 'w-7a-5',
          word: 'volcano',
          phoneticHint: '/vɒlˈkeɪnəʊ/ — Mountain that can explode with hot lava',
          imagePaths: ['assets/starter_images/u7a_1.jpg'],
        ),
        VocabWord(
          id: 'w-7a-6',
          word: 'mountain',
          phoneticHint: '/ˈmaʊntɪn/ — Very high steep peak taller than a hill',
          imagePaths: ['assets/starter_images/u7a_1.jpg'],
        ),
        VocabWord(
          id: 'w-7a-7',
          word: 'waterfall',
          phoneticHint: '/ˈwɔːtəfɔːl/ — Water falling steeply down over rocks',
          imagePaths: ['assets/starter_images/u7a_1.jpg'],
        ),
        VocabWord(
          id: 'w-7a-8',
          word: 'forest',
          phoneticHint: '/ˈfɒrɪst/ — Large area full of tall trees and wild animals',
          imagePaths: ['assets/starter_images/u7a_1.jpg'],
        ),
      ],
    ),
    VocabCategory(
      id: 'cat-7a-2',
      name: '7A: Comparatives & Extreme Deserts',
      bookName: 'Unit 7A',
      description:
          'Unit 7A (Pages 35–37): Hill, comparative adjectives, and vocabulary from Antarctica vs The Sahara.',
      coverImagePath: 'assets/starter_images/u7a_2.jpg',
      accessCode: '7102',
      words: [
        VocabWord(
          id: 'w-7a-9',
          word: 'hill',
          phoneticHint: '/hɪl/ — Raised green land smaller than a mountain',
          imagePaths: ['assets/starter_images/u7a_2.jpg'],
        ),
        VocabWord(
          id: 'w-7a-10',
          word: 'drier',
          phoneticHint: '/ˈdraɪə/ — Comparative of dry ("It\'s drier than normal land.")',
          imagePaths: ['assets/starter_images/u7a_2.jpg'],
        ),
        VocabWord(
          id: 'w-7a-11',
          word: 'deeper',
          phoneticHint: '/ˈdiːpə/ — Comparative of deep ("the sea water is deeper there")',
          imagePaths: ['assets/starter_images/u7a_2.jpg'],
        ),
        VocabWord(
          id: 'w-7a-12',
          word: 'saltier',
          phoneticHint: '/ˈsɔːltiə/ — Comparative of salty (having more salt)',
          imagePaths: ['assets/starter_images/u7a_2.jpg'],
        ),
        VocabWord(
          id: 'w-7a-13',
          word: 'explosive',
          phoneticHint: '/ɪkˈspləʊsɪv/ — Comparative: more explosive (volcano)',
          imagePaths: ['assets/starter_images/u7a_2.jpg'],
        ),
        VocabWord(
          id: 'w-7a-14',
          word: 'refreshing',
          phoneticHint: '/rɪˈfreʃɪŋ/ — Comparative: more refreshing (beach relaxation)',
          imagePaths: ['assets/starter_images/u7a_2.jpg'],
        ),
        VocabWord(
          id: 'w-7a-15',
          word: 'freshwater',
          phoneticHint: '/ˈfreʃwɔːtə/ — Water without salt stored in Antarctica\'s ice sheet',
          imagePaths: ['assets/starter_images/u7a_2.jpg'],
        ),
        VocabWord(
          id: 'w-7a-16',
          word: 'solar energy',
          phoneticHint: '/ˈsəʊlər ˈenədʒi/ — Clean power from the sun in deserts',
          imagePaths: ['assets/starter_images/u7a_2.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 7B CATEGORIES (2 categories, 8 words each)
    // =========================================================================
    VocabCategory(
      id: 'cat-7b-1',
      name: '7B: Animals & Three Bears',
      bookName: 'Unit 7B',
      description:
          'Unit 7B (Pages 38–39): Six animals from the word chain plus brown bears, pandas, and polar bears.',
      coverImagePath: 'assets/starter_images/u7b_1.jpg',
      accessCode: '7201',
      words: [
        VocabWord(
          id: 'w-7b-1',
          word: 'alligator',
          phoneticHint: '/ˈælɪɡeɪtə/ — Large dangerous water reptile with sharp teeth',
          imagePaths: ['assets/starter_images/u7b_1.jpg'],
        ),
        VocabWord(
          id: 'w-7b-2',
          word: 'scorpion',
          phoneticHint: '/ˈskɔːpiən/ — Small desert creature with claws and a stinging tail',
          imagePaths: ['assets/starter_images/u7b_1.jpg'],
        ),
        VocabWord(
          id: 'w-7b-3',
          word: 'hippopotamus',
          phoneticHint: '/ˌhɪpəˈpɒtəməs/ — Huge heavy river animal ("the heaviest")',
          imagePaths: ['assets/starter_images/u7b_1.jpg'],
        ),
        VocabWord(
          id: 'w-7b-4',
          word: 'cheetah',
          phoneticHint: '/ˈtʃiːtə/ — Spotted wild cat that runs very fast',
          imagePaths: ['assets/starter_images/u7b_1.jpg'],
        ),
        VocabWord(
          id: 'w-7b-5',
          word: 'hamster',
          phoneticHint: '/ˈhæmstə/ — Tiny furry pet lighter than a rabbit',
          imagePaths: ['assets/starter_images/u7b_1.jpg'],
        ),
        VocabWord(
          id: 'w-7b-6',
          word: 'rabbit',
          phoneticHint: '/ˈræbɪt/ — Cute long-eared pet ("the fluffiest animal")',
          imagePaths: ['assets/starter_images/u7b_1.jpg'],
        ),
        VocabWord(
          id: 'w-7b-7',
          word: 'grizzly bear',
          phoneticHint: '/ˈɡrɪzli beə/ — Brown bear; fastest of the three bears',
          imagePaths: ['assets/starter_images/u7b_1.jpg'],
        ),
        VocabWord(
          id: 'w-7b-8',
          word: 'polar bear',
          phoneticHint: '/ˈpəʊlə beə/ — Biggest, scariest Arctic bear with fluffiest fur',
          imagePaths: ['assets/starter_images/u7b_1.jpg'],
        ),
      ],
    ),
    VocabCategory(
      id: 'cat-7b-2',
      name: '7B: Adjectives & Superlatives',
      bookName: 'Unit 7B',
      description:
          'Unit 7B (Pages 38–40): Six core adjectives and superlative terms from Activity 2 & 4.',
      coverImagePath: 'assets/starter_images/u7b_2.jpg',
      accessCode: '7202',
      words: [
        VocabWord(
          id: 'w-7b-9',
          word: 'adorable',
          phoneticHint: '/əˈdɔːrəbəl/ — Cute (more adorable / most adorable)',
          imagePaths: ['assets/starter_images/u7b_2.jpg'],
        ),
        VocabWord(
          id: 'w-7b-10',
          word: 'dangerous',
          phoneticHint: '/ˈdeɪndʒərəs/ — Causes harm or injury (most dangerous)',
          imagePaths: ['assets/starter_images/u7b_2.jpg'],
        ),
        VocabWord(
          id: 'w-7b-11',
          word: 'fluffy',
          phoneticHint: '/ˈflʌfi/ — Has thick and soft fur (fluffier / fluffiest)',
          imagePaths: ['assets/starter_images/u7b_2.jpg'],
        ),
        VocabWord(
          id: 'w-7b-12',
          word: 'heavy',
          phoneticHint: '/ˈhevi/ — Difficult to lift because of weight (heavier / heaviest)',
          imagePaths: ['assets/starter_images/u7b_2.jpg'],
        ),
        VocabWord(
          id: 'w-7b-13',
          word: 'light',
          phoneticHint: '/laɪt/ — Easy to lift because of weight (lighter / lightest)',
          imagePaths: ['assets/starter_images/u7b_2.jpg'],
        ),
        VocabWord(
          id: 'w-7b-14',
          word: 'quick',
          phoneticHint: '/kwɪk/ — Moves very fast (quicker / quickest)',
          imagePaths: ['assets/starter_images/u7b_2.jpg'],
        ),
        VocabWord(
          id: 'w-7b-15',
          word: 'scariest',
          phoneticHint: '/ˈskeəriəst/ — Superlative of scary (polar bears when hungry)',
          imagePaths: ['assets/starter_images/u7b_2.jpg'],
        ),
        VocabWord(
          id: 'w-7b-16',
          word: 'cubs',
          phoneticHint: '/kʌbz/ — Baby bears protected by brown bear mothers',
          imagePaths: ['assets/starter_images/u7b_2.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 8A CATEGORIES (2 categories, 8 words each)
    // =========================================================================
    VocabCategory(
      id: 'cat-8a-1',
      name: '8A: Insects & Amphibians',
      bookName: 'Unit 8A',
      description:
          'Unit 8A (Page 41, Boxes A & B): Insects and amphibians of Southeast Asia.',
      coverImagePath: 'assets/starter_images/u8a_1.jpg',
      accessCode: '8101',
      words: [
        VocabWord(
          id: 'w-8a-1',
          word: 'beetle',
          phoneticHint: '/ˈbiːtəl/ — Insect that is black and fat',
          imagePaths: ['assets/starter_images/u8a_1.jpg'],
        ),
        VocabWord(
          id: 'w-8a-2',
          word: 'cockroach',
          phoneticHint: '/ˈkɒkrəʊtʃ/ — Like a beetle, can fly, and people don\'t like it',
          imagePaths: ['assets/starter_images/u8a_1.jpg'],
        ),
        VocabWord(
          id: 'w-8a-3',
          word: 'mosquito',
          phoneticHint: '/məˈskiːtəʊ/ — Small and dangerous insect that makes people sick',
          imagePaths: ['assets/starter_images/u8a_1.jpg'],
        ),
        VocabWord(
          id: 'w-8a-4',
          word: 'butterfly',
          phoneticHint: '/ˈbʌtəflaɪ/ — Pretty and colourful insect with wings',
          imagePaths: ['assets/starter_images/u8a_1.jpg'],
        ),
        VocabWord(
          id: 'w-8a-5',
          word: 'frog',
          phoneticHint: '/frɒɡ/ — Wet, green amphibian that can jump',
          imagePaths: ['assets/starter_images/u8a_1.jpg'],
        ),
        VocabWord(
          id: 'w-8a-6',
          word: 'toad',
          phoneticHint: '/təʊd/ — Dry, grey amphibian similar to a frog',
          imagePaths: ['assets/starter_images/u8a_1.jpg'],
        ),
        VocabWord(
          id: 'w-8a-7',
          word: 'insect',
          phoneticHint: '/ˈɪnsekt/ — Box A animal group (beetle, cockroach, mosquito, butterfly)',
          imagePaths: ['assets/starter_images/u8a_1.jpg'],
        ),
        VocabWord(
          id: 'w-8a-8',
          word: 'amphibian',
          phoneticHint: '/æmˈfɪbiən/ — Box B animal group (frog, toad; lives on land & water)',
          imagePaths: ['assets/starter_images/u8a_1.jpg'],
        ),
      ],
    ),
    VocabCategory(
      id: 'cat-8a-2',
      name: '8A: Reptiles & Animal Features',
      bookName: 'Unit 8A',
      description:
          'Unit 8A (Pages 41–43, Box C & Activities 3–5): Reptiles and describing features.',
      coverImagePath: 'assets/starter_images/u8a_2.jpg',
      accessCode: '8102',
      words: [
        VocabWord(
          id: 'w-8a-9',
          word: 'crocodile',
          phoneticHint: '/ˈkrɒkədaɪl/ — Dangerous water reptile with big teeth',
          imagePaths: ['assets/starter_images/u8a_2.jpg'],
        ),
        VocabWord(
          id: 'w-8a-10',
          word: 'turtle',
          phoneticHint: '/ˈtɜːtəl/ — Big, round reptile living mostly in water',
          imagePaths: ['assets/starter_images/u8a_2.jpg'],
        ),
        VocabWord(
          id: 'w-8a-11',
          word: 'snake',
          phoneticHint: '/sneɪk/ — Long, thin reptile with no legs',
          imagePaths: ['assets/starter_images/u8a_2.jpg'],
        ),
        VocabWord(
          id: 'w-8a-12',
          word: 'gecko',
          phoneticHint: '/ˈɡekəʊ/ — Small reptile in houses that eats mosquitoes',
          imagePaths: ['assets/starter_images/u8a_2.jpg'],
        ),
        VocabWord(
          id: 'w-8a-13',
          word: 'reptile',
          phoneticHint: '/ˈreptaɪl/ — Box C group (crocodile, turtle, snake, gecko)',
          imagePaths: ['assets/starter_images/u8a_2.jpg'],
        ),
        VocabWord(
          id: 'w-8a-14',
          word: 'colourful',
          phoneticHint: '/ˈkʌləfəl/ — Having many bright colours like a butterfly',
          imagePaths: ['assets/starter_images/u8a_2.jpg'],
        ),
        VocabWord(
          id: 'w-8a-15',
          word: 'teeth',
          phoneticHint: '/tiːθ/ — "Do crocodiles have big teeth? Yes, they do."',
          imagePaths: ['assets/starter_images/u8a_2.jpg'],
        ),
        VocabWord(
          id: 'w-8a-16',
          word: 'wings',
          phoneticHint: '/wɪŋz/ — Body parts insects use to fly',
          imagePaths: ['assets/starter_images/u8a_2.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 8B CATEGORIES (2 categories, 8 words each)
    // =========================================================================
    VocabCategory(
      id: 'cat-8b-1',
      name: '8B: Beetle Life Cycle & Sequencing',
      bookName: 'Unit 8B',
      description:
          'Unit 8B (Pages 44–45): Diagram terms, the 4 beetle stages, and sequencing words.',
      coverImagePath: 'assets/starter_images/u8b_1.jpg',
      accessCode: '8201',
      words: [
        VocabWord(
          id: 'w-8b-1',
          word: 'diagram',
          phoneticHint: '/ˈdaɪəɡræm/ — A picture which shows how something works',
          imagePaths: ['assets/starter_images/u8b_1.jpg'],
        ),
        VocabWord(
          id: 'w-8b-2',
          word: 'life cycle',
          phoneticHint: '/ˈlaɪf saɪkəl/ — All parts of an animal\'s life from birth to death',
          imagePaths: ['assets/starter_images/u8b_1.jpg'],
        ),
        VocabWord(
          id: 'w-8b-3',
          word: 'stage',
          phoneticHint: '/steɪdʒ/ — One part of an animal\'s life cycle',
          imagePaths: ['assets/starter_images/u8b_1.jpg'],
        ),
        VocabWord(
          id: 'w-8b-4',
          word: 'eggs',
          phoneticHint: '/eɡz/ — First stage of a beetle\'s life before it is born',
          imagePaths: ['assets/starter_images/u8b_1.jpg'],
        ),
        VocabWord(
          id: 'w-8b-5',
          word: 'larva',
          phoneticHint: '/ˈlɑːvə/ — Long, thin baby insect that isn\'t a beetle yet',
          imagePaths: ['assets/starter_images/u8b_1.jpg'],
        ),
        VocabWord(
          id: 'w-8b-6',
          word: 'pupa',
          phoneticHint: '/ˈpjuːpə/ — Stage where larva curls into a ball and changes',
          imagePaths: ['assets/starter_images/u8b_1.jpg'],
        ),
        VocabWord(
          id: 'w-8b-7',
          word: 'adult beetle',
          phoneticHint: '/ˈædʌlt ˈbiːtəl/ — Final grown-up stage that produces more eggs',
          imagePaths: ['assets/starter_images/u8b_1.jpg'],
        ),
        VocabWord(
          id: 'w-8b-8',
          word: 'finally',
          phoneticHint: '/ˈfaɪnəli/ — Sequencing word introducing the last stage',
          imagePaths: ['assets/starter_images/u8b_1.jpg'],
        ),
      ],
    ),
    VocabCategory(
      id: 'cat-8b-2',
      name: '8B: Frog Life Cycle & Change Verbs',
      bookName: 'Unit 8B',
      description:
          'Unit 8B (Pages 45–46): Five frog life-cycle stages and verbs of change.',
      coverImagePath: 'assets/starter_images/u8b_2.jpg',
      accessCode: '8202',
      words: [
        VocabWord(
          id: 'w-8b-9',
          word: 'frogspawn',
          phoneticHint: '/ˈfrɒɡspɔːn/ — Sticky lot of frog\'s eggs left in the water',
          imagePaths: ['assets/starter_images/u8b_2.jpg'],
        ),
        VocabWord(
          id: 'w-8b-10',
          word: 'tadpole',
          phoneticHint: '/ˈtædpəʊl/ — Baby frog with only a head and a tail',
          imagePaths: ['assets/starter_images/u8b_2.jpg'],
        ),
        VocabWord(
          id: 'w-8b-11',
          word: 'tadpole with legs',
          phoneticHint: '/ˈtædpəʊl wɪð leɡz/ — Stage that grows two back legs',
          imagePaths: ['assets/starter_images/u8b_2.jpg'],
        ),
        VocabWord(
          id: 'w-8b-12',
          word: 'froglet',
          phoneticHint: '/ˈfrɒɡlɪt/ — Young small frog with four legs that leaves water',
          imagePaths: ['assets/starter_images/u8b_2.jpg'],
        ),
        VocabWord(
          id: 'w-8b-13',
          word: 'adult frog',
          phoneticHint: '/ˈædʌlt frɒɡ/ — Fully grown frog that produces eggs again',
          imagePaths: ['assets/starter_images/u8b_2.jpg'],
        ),
        VocabWord(
          id: 'w-8b-14',
          word: 'become',
          phoneticHint: '/bɪˈkʌm/ — Verb of change: "The beetle larva becomes a pupa."',
          imagePaths: ['assets/starter_images/u8b_2.jpg'],
        ),
        VocabWord(
          id: 'w-8b-15',
          word: 'turn into',
          phoneticHint: '/tɜːn ˈɪntuː/ — Verb of change: "The pupa turns into an adult beetle."',
          imagePaths: ['assets/starter_images/u8b_2.jpg'],
        ),
        VocabWord(
          id: 'w-8b-16',
          word: 'change into',
          phoneticHint: '/tʃeɪndʒ ˈɪntuː/ — Verb of change: "The tadpole with legs changes into a froglet."',
          imagePaths: ['assets/starter_images/u8b_2.jpg'],
        ),
      ],
    ),
  ],
  games: [
    // =========================================================================
    // UNIT 6 GAMES (5 games)
    // =========================================================================
    const UnitGameDefinition(
      id: 'game_6_1',
      unitId: '6',
      gameNumber: 1,
      title: 'Game 6-1: Present Simple vs Past Simple Sorter',
      pdfReference: 'Unit 6 • PDF Page 25, Activity 2 (Richard\'s Email)',
      description:
          'Sort the sentences from Richard\'s email to England into Present Simple (habits/now) or Past Simple (last week/yesterday)!',
      icon: Icons.view_column_rounded,
      cardColor: Color(0xFFEFF6FF),
    ),
    const UnitGameDefinition(
      id: 'game_6_2',
      unitId: '6',
      gameNumber: 2,
      title: 'Game 6-2: Signs, Modals & Pagoda Map Detective',
      pdfReference: 'Unit 6 • PDF Pages 26–27, Activities 3, 4 & 5',
      description:
          'Read traffic signs with must/mustn\'t, choose the right modal rule or advice, and locate places from the pagoda on the map!',
      icon: Icons.map_rounded,
      cardColor: Color(0xFFF0FDF4),
    ),
    const UnitGameDefinition(
      id: 'game_6_3',
      unitId: '6',
      gameNumber: 3,
      title: 'Game 6-3: Grammar Extension (Units 1–5 Review)',
      pdfReference: 'Unit 6 • Grammar Extension',
      description:
          'Build fresh review sentences combining Present/Past Simple, modals, and polite questions!',
      icon: Icons.build_rounded,
      cardColor: Color(0xFFFEF3C7),
    ),
    const UnitGameDefinition(
      id: 'game_6_4',
      unitId: '6',
      gameNumber: 4,
      title: 'Game 6-4: Vocabulary Extension (Review Scramble)',
      pdfReference: 'Unit 6 • Vocabulary Extension',
      description:
          'Unscramble 8 new travel, town, and daily-life review words!',
      icon: Icons.spellcheck_rounded,
      cardColor: Color(0xFFFAF5FF),
    ),
    const UnitGameDefinition(
      id: 'game_6_5',
      unitId: '6',
      gameNumber: 5,
      title: 'Game 6-5: Read-Along Voice Accuracy (Richard\'s Email)',
      pdfReference: 'Unit 6 • PDF Page 25, Activity 2 (2 Passages • Accuracy % + pts)',
      description:
          'Read Richard\'s completed email to his parents in England aloud and verify your reading accuracy!',
      icon: Icons.record_voice_over_rounded,
      cardColor: Color(0xFFFFF1F2),
    ),

    // =========================================================================
    // UNIT 7A GAMES (5 games)
    // =========================================================================
    const UnitGameDefinition(
      id: 'game_7a_1',
      unitId: '7A',
      gameNumber: 1,
      title: 'Game 7A-1: Comparative Adjectives Sorter (-er vs more)',
      pdfReference: 'Unit 7A • PDF Pages 30–31, Activities 3 & 5',
      description:
          'Sort comparative forms into short -er/-ier adjectives or longer "more + adjective" forms!',
      icon: Icons.view_column_rounded,
      cardColor: Color(0xFFEFF6FF),
    ),
    const UnitGameDefinition(
      id: 'game_7a_2',
      unitId: '7A',
      gameNumber: 2,
      title: 'Game 7A-2: Natural World & Antarctica vs Sahara Quiz',
      pdfReference: 'Unit 7A • PDF Pages 29–31, Activities 1, 4 & 5',
      description:
          'Identify the 9 natural places and solve facts from the Antarctica vs The Sahara article!',
      icon: Icons.landscape_rounded,
      cardColor: Color(0xFFF0FDF4),
    ),
    const UnitGameDefinition(
      id: 'game_7a_3',
      unitId: '7A',
      gameNumber: 3,
      title: 'Game 7A-3: Grammar Extension (Comparatives)',
      pdfReference: 'Unit 7A • Grammar Extension',
      description:
          'Build fresh comparative sentences comparing natural landscapes, climates, and regions!',
      icon: Icons.compare_arrows_rounded,
      cardColor: Color(0xFFFEF3C7),
    ),
    const UnitGameDefinition(
      id: 'game_7a_4',
      unitId: '7A',
      gameNumber: 4,
      title: 'Game 7A-4: Vocabulary Extension (Landforms)',
      pdfReference: 'Unit 7A • Vocabulary Extension',
      description:
          'Unscramble 8 new geographical landform and nature words!',
      icon: Icons.spellcheck_rounded,
      cardColor: Color(0xFFFAF5FF),
    ),
    const UnitGameDefinition(
      id: 'game_7a_5',
      unitId: '7A',
      gameNumber: 5,
      title: 'Game 7A-5: Read-Along Voice Accuracy (Antarctica vs The Sahara)',
      pdfReference: 'Unit 7A • PDF Page 31, Activity 5 (2 Passages • Accuracy % + pts)',
      description:
          'Read the Antarctica vs The Sahara article aloud with voice recognition verification!',
      icon: Icons.record_voice_over_rounded,
      cardColor: Color(0xFFFFF1F2),
    ),

    // =========================================================================
    // UNIT 7B GAMES (5 games)
    // =========================================================================
    const UnitGameDefinition(
      id: 'game_7b_1',
      unitId: '7B',
      gameNumber: 1,
      title: 'Game 7B-1: Comparative vs Superlative Sorter',
      pdfReference: 'Unit 7B • PDF Pages 32–33, Activities 2B & 4A',
      description:
          'Sort each adjective form into Comparative (comparing 2) or Superlative (the -est / most)!',
      icon: Icons.view_column_rounded,
      cardColor: Color(0xFFEFF6FF),
    ),
    const UnitGameDefinition(
      id: 'game_7b_2',
      unitId: '7B',
      gameNumber: 2,
      title: 'Game 7B-2: Adjective Definitions & Three Bears Detective',
      pdfReference: 'Unit 7B • PDF Pages 32–34, Activities 2A, 4A & 4B',
      description:
          'Match the 6 animal adjectives to their definitions and compare brown bears, pandas, and polar bears!',
      icon: Icons.pets_rounded,
      cardColor: Color(0xFFF0FDF4),
    ),
    const UnitGameDefinition(
      id: 'game_7b_3',
      unitId: '7B',
      gameNumber: 3,
      title: 'Game 7B-3: Grammar Extension (Superlatives)',
      pdfReference: 'Unit 7B • Grammar Extension',
      description:
          'Build fresh comparative and superlative sentences about world wildlife!',
      icon: Icons.build_rounded,
      cardColor: Color(0xFFFEF3C7),
    ),
    const UnitGameDefinition(
      id: 'game_7b_4',
      unitId: '7B',
      gameNumber: 4,
      title: 'Game 7B-4: Vocabulary Extension (Wildlife)',
      pdfReference: 'Unit 7B • Vocabulary Extension',
      description:
          'Unscramble 8 new wild animals and animal feature words!',
      icon: Icons.spellcheck_rounded,
      cardColor: Color(0xFFFAF5FF),
    ),
    const UnitGameDefinition(
      id: 'game_7b_5',
      unitId: '7B',
      gameNumber: 5,
      title: 'Game 7B-5: Read-Along Voice Accuracy (Three Types of Bears)',
      pdfReference: 'Unit 7B • PDF Page 33, Activity 4A (2 Passages • Accuracy % + pts)',
      description:
          'Read the completed radio programme about brown bears, pandas, and polar bears aloud!',
      icon: Icons.record_voice_over_rounded,
      cardColor: Color(0xFFFFF1F2),
    ),

    // =========================================================================
    // UNIT 8A GAMES (5 games)
    // =========================================================================
    const UnitGameDefinition(
      id: 'game_8a_1',
      unitId: '8A',
      gameNumber: 1,
      title: 'Game 8A-1: Insects, Amphibians & Reptiles Sorter',
      pdfReference: 'Unit 8A • PDF Page 35, Activities 1 & 2A',
      description:
          'Sort all 10 small animals from Unit 8A into Box A (Insects), Box B (Amphibians), or Box C (Reptiles)!',
      icon: Icons.bug_report_rounded,
      cardColor: Color(0xFFEFF6FF),
    ),
    const UnitGameDefinition(
      id: 'game_8a_2',
      unitId: '8A',
      gameNumber: 2,
      title: 'Game 8A-2: Animal Riddle & Yes/No Detective',
      pdfReference: 'Unit 8A • PDF Pages 35–36, Activities 2B, 4A & 4B',
      description:
          'Guess the animal from the radio programme clues and match Yes/No questions with pronoun short answers!',
      icon: Icons.help_outline_rounded,
      cardColor: Color(0xFFF0FDF4),
    ),
    const UnitGameDefinition(
      id: 'game_8a_3',
      unitId: '8A',
      gameNumber: 3,
      title: 'Game 8A-3: Grammar Extension (Yes/No Questions)',
      pdfReference: 'Unit 8A • Grammar Extension',
      description:
          'Build fresh Yes/No animal questions and pronoun short answers!',
      icon: Icons.chat_bubble_outline_rounded,
      cardColor: Color(0xFFFEF3C7),
    ),
    const UnitGameDefinition(
      id: 'game_8a_4',
      unitId: '8A',
      gameNumber: 4,
      title: 'Game 8A-4: Vocabulary Extension (Small Creatures)',
      pdfReference: 'Unit 8A • Vocabulary Extension',
      description:
          'Unscramble 8 new small creatures and reptile/insect feature words!',
      icon: Icons.spellcheck_rounded,
      cardColor: Color(0xFFFAF5FF),
    ),
    const UnitGameDefinition(
      id: 'game_8a_5',
      unitId: '8A',
      gameNumber: 5,
      title: 'Game 8A-5: Read-Along Voice Accuracy (Guess the Animal)',
      pdfReference: 'Unit 8A • PDF Pages 36–37, Activities 3 & 6 (2 Passages • Accuracy % + pts)',
      description:
          'Read the Unit 8A animal descriptions and Yes/No guessing dialogue aloud!',
      icon: Icons.record_voice_over_rounded,
      cardColor: Color(0xFFFFF1F2),
    ),

    // =========================================================================
    // UNIT 8B GAMES (5 games)
    // =========================================================================
    const UnitGameDefinition(
      id: 'game_8b_1',
      unitId: '8B',
      gameNumber: 1,
      title: 'Game 8B-1: Beetle & Frog Life Cycle Sorter',
      pdfReference: 'Unit 8B • PDF Pages 38–40, Activities 1, 3, 4 & Look Box',
      description:
          'Sort terms into Beetle Life Cycle, Frog Life Cycle, or Sequencing & Change Words!',
      icon: Icons.loop_rounded,
      cardColor: Color(0xFFEFF6FF),
    ),
    const UnitGameDefinition(
      id: 'game_8b_2',
      unitId: '8B',
      gameNumber: 2,
      title: 'Game 8B-2: Life Cycle Stage Detective',
      pdfReference: 'Unit 8B • PDF Pages 38–40, Activities 1, 2B, 4B & 5A',
      description:
          'Match beetle and frog stage clues and biology terms (diagram, life cycle, stage, frogspawn, tadpole, froglet, pupa)!',
      icon: Icons.science_rounded,
      cardColor: Color(0xFFF0FDF4),
    ),
    const UnitGameDefinition(
      id: 'game_8b_3',
      unitId: '8B',
      gameNumber: 3,
      title: 'Game 8B-3: Grammar Extension (Change & Sequence)',
      pdfReference: 'Unit 8B • Grammar Extension',
      description:
          'Build fresh natural cycle sentences using sequencing words and verbs of change!',
      icon: Icons.timeline_rounded,
      cardColor: Color(0xFFFEF3C7),
    ),
    const UnitGameDefinition(
      id: 'game_8b_4',
      unitId: '8B',
      gameNumber: 4,
      title: 'Game 8B-4: Vocabulary Extension (Nature Cycles)',
      pdfReference: 'Unit 8B • Vocabulary Extension',
      description:
          'Unscramble 8 new plant and insect growth-cycle words!',
      icon: Icons.spellcheck_rounded,
      cardColor: Color(0xFFFAF5FF),
    ),
    const UnitGameDefinition(
      id: 'game_8b_5',
      unitId: '8B',
      gameNumber: 5,
      title: 'Game 8B-5: Read-Along Voice Accuracy (Beetle & Frog Life Cycles)',
      pdfReference: 'Unit 8B • PDF Pages 39–40, Activities 3B & 5B (2 Passages • Accuracy % + pts)',
      description:
          'Read the complete life cycles of a beetle and a frog aloud with voice recognition!',
      icon: Icons.record_voice_over_rounded,
      cardColor: Color(0xFFFFF1F2),
    ),
  ],
  gameSpecsById: {
    // =========================================================================
    // UNIT 6 GAME SPECS (Games 1–4)
    // =========================================================================
    'game_6_1': const SorterGameSpec(
      title: 'Present Simple vs Past Simple Sorter',
      subtitle: 'Unit 6 • PDF Page 25 (Activity 2: Richard\'s Email)',
      instructions:
          'Tap Present Simple (habits/now) or Past Simple (last week/yesterday) for each clause from Richard\'s email.',
      completionTitle: 'Email Tenses Mastered!',
      completionSubtitle:
          'You sorted all 10 present simple and past simple clauses from Richard\'s email!',
      categories: [
        SorterCategory(
          id: 'present',
          label: 'Present Simple (Routine / Now)',
          colorHex: '#2563EB',
          iconName: 'present',
        ),
        SorterCategory(
          id: 'past',
          label: 'Past Simple (Last Week / Yesterday)',
          colorHex: '#059669',
          iconName: 'past',
        ),
      ],
      items: [
        SorterItem(
          text: 'after we got back last week',
          correctCategoryId: 'past',
          hint: '"got" is past simple (last week).',
        ),
        SorterItem(
          text: 'Vicki and I are both very busy',
          correctCategoryId: 'present',
          hint: '"are" describes how busy they are now (Present Simple).',
        ),
        SorterItem(
          text: 'we miss you guys so much',
          correctCategoryId: 'present',
          hint: '"miss" expresses how Richard and Vicki feel now.',
        ),
        SorterItem(
          text: 'Tim and Lynn keep talking about you all the time',
          correctCategoryId: 'present',
          hint: '"keep" + "all the time" shows a current habit.',
        ),
        SorterItem(
          text: 'the kids had a wonderful holiday in England',
          correctCategoryId: 'past',
          hint: '"had" refers to their finished holiday.',
        ),
        SorterItem(
          text: 'they enjoyed their time in London a lot',
          correctCategoryId: 'past',
          hint: '"enjoyed" is the regular past simple of enjoy.',
        ),
        SorterItem(
          text: 'Vicki always cooks delicious food at home',
          correctCategoryId: 'present',
          hint: '"always" + "cooks" is a present simple routine.',
        ),
        SorterItem(
          text: 'yesterday was Vicki\'s birthday and we went out',
          correctCategoryId: 'past',
          hint: '"yesterday" triggers past simple (was / went).',
        ),
        SorterItem(
          text: 'we usually go to our same favourite restaurant',
          correctCategoryId: 'present',
          hint: '"usually" + "go" is present simple.',
        ),
        SorterItem(
          text: 'last night we didn\'t eat there; we went to a new Italian restaurant',
          correctCategoryId: 'past',
          hint: '"last night" triggers past simple (didn\'t eat / went).',
        ),
      ],
    ),
    'game_6_2': const QuizDetectiveGameSpec(
      title: 'Signs, Modals & Pagoda Map Detective',
      subtitle: 'Unit 6 • PDF Pages 26–27 (Activities 3, 4 & 5)',
      instructions:
          'Choose the exact meaning of each sign, pick the right modal, and follow the town map from the Pagoda!',
      completionTitle: 'Unit 6 Review Detective!',
      completionSubtitle:
          'You solved all 10 sign, modal, and map direction questions!',
      referenceBannerText:
          'Pagoda is at the bottom center. Night market is right; swimming pool, shopping mall & railway station are straight north.',
      items: [
        QuizDetectiveItem(
          clueText: 'Activity 3A Example (Page 32): Red circle with a person holding a finger to lips.',
          question: 'What does this sign mean?',
          choices: [
            'You must bring your pets.',
            'You must not make noise.',
            'You must turn left.',
            'You must eat here.',
          ],
          correctIndex: 1,
          explanation: 'Page 32 Example: "You must not make noise."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3A #1 (Page 32): Red circle with a crossed-out dog.',
          question: 'What does Sign 1 mean?',
          choices: [
            'You mustn\'t bring your pet in.',
            'You must walk your dog here.',
            'You must feed the dogs.',
            'You can bring any pet.',
          ],
          correctIndex: 0,
          explanation: 'A crossed-out pet/dog sign means "You mustn\'t bring your pet in."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3A #2 (Page 32): Red circle with a crossed-out glass, fork, and knife.',
          question: 'What does Sign 2 mean?',
          choices: [
            'You must cook here.',
            'You must order dinner.',
            'You mustn\'t eat or drink here.',
            'You should bring a snack.',
          ],
          correctIndex: 2,
          explanation: 'A crossed-out fork, knife, and glass means "You mustn\'t eat or drink here."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3A #3 & #5 (Page 32): "ONE WAY →" and a crossed-out mobile phone.',
          question: 'Which pair of rules matches Signs 3 and 5?',
          choices: [
            'You mustn\'t go straight; you must call friends.',
            'You must go one way; you mustn\'t use your mobile phone.',
            'You must turn left; you should buy a phone.',
            'You can park anywhere; you can\'t take photos.',
          ],
          correctIndex: 1,
          explanation: '"ONE WAY →" means you must go one way, and the crossed phone means you mustn\'t use your mobile phone.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4 #1 (Page 32): Meeting elders in Cambodia.',
          question: 'In Cambodia, when we meet people who are older than us, we _______ greet them properly.',
          choices: ['shouldn\'t', 'mustn\'t', 'should', 'can\'t'],
          correctIndex: 2,
          explanation: 'Greeting elders politely is good cultural advice: "we should greet them properly."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4 #2 & #3 (Page 32): Class rules and Cambodian custom.',
          question: 'Food is not allowed in class. Nita _______ bring any cookies to class tomorrow.',
          choices: ['can', 'must', 'should', 'can\'t'],
          correctIndex: 3,
          explanation: 'Because food is not allowed, "Nita can\'t bring any cookies to class tomorrow."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4 #3 & #4 (Page 32): Cambodian custom and Sophal\'s toothache.',
          question: 'According to Cambodian custom, women _______ touch monks. Also, Sophal _______ eat too much ice cream.',
          choices: [
            'mustn\'t / shouldn\'t',
            'must / should',
            'can / must',
            'should / can\'t',
          ],
          correctIndex: 0,
          explanation: 'Women mustn\'t touch monks (strict custom), and Sophal shouldn\'t eat too much ice cream (advice for toothache).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4 #5 & #7 (Page 32): Hotel check-in rule and traffic lights.',
          question: 'As a rule, foreigners _______ show their passports at a hotel, and you _______ cross when the traffic light is red.',
          choices: [
            'should / can\'t',
            'must / mustn\'t',
            'can / shouldn\'t',
            'mustn\'t / must',
          ],
          correctIndex: 1,
          explanation: 'Both are strict rules: foreigners must show passports, and you mustn\'t cross on a red light.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 5A Map (Page 33): You are at the Pagoda.',
          question: 'Which place is directly next to the Pagoda on the right along the bottom street?',
          choices: ['bank', 'cinema', 'night market', 'hospital'],
          correctIndex: 2,
          explanation: 'On the Page 33 map, the night market is right next to the Pagoda.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 5A Map (Page 33): Looking north from the Pagoda.',
          question: 'On the Page 33 map, what is directly between the swimming pool and the railway station?',
          choices: ['bank', 'supermarket', 'post office', 'shopping mall'],
          correctIndex: 3,
          explanation: 'Going north from the Pagoda you pass the swimming pool, then the shopping mall, with the cinema and railway station at the top.',
        ),
      ],
    ),
    'game_6_3': const SentenceBuilderGameSpec(
      title: 'Game 6-3: Grammar Extension',
      subtitle: 'Unit 6 • Extension Practice',
      instructions:
          'Put the tiles in order or choose the accurate grammar combining Present/Past Simple, modals, and Wh-questions!',
      completionTitle: 'Unit 6 Extension Master!',
      completionSubtitle:
          'You reviewed Present/Past Simple, modals, and questions!',
      items: [
        SentenceBuilderItem(
          prompt: 'Build a Present vs Past Simple contrast sentence:',
          wordTiles: ['We', 'usually', 'walk', 'to', 'school,', 'but', 'yesterday', 'we', 'cycled.'],
          answerSentence: 'We usually walk to school, but yesterday we cycled.',
          explanation: '"usually" takes Present Simple ("walk"); "yesterday" takes Past Simple ("cycled").',
        ),
        SentenceBuilderItem(
          prompt: 'Build a Wh-question asking about a past weekend:',
          wordTiles: ['Where', 'did', 'your', 'family', 'have', 'dinner', 'last', 'Saturday?'],
          answerSentence: 'Where did your family have dinner last Saturday?',
          explanation: 'Past Simple question: Where + did + subject + base verb ("have").',
        ),
        SentenceBuilderItem(
          prompt: 'Build a strict safety rule using "mustn\'t":',
          wordTiles: ['Drivers', 'mustn\'t', 'use', 'their', 'phones', 'on', 'busy', 'roads.'],
          answerSentence: 'Drivers mustn\'t use their phones on busy roads.',
          explanation: 'Use "mustn\'t + base verb" for strict safety rules.',
        ),
        SentenceBuilderItem(
          prompt: 'Build travel advice for visiting a river town:',
          wordTiles: ['Tourists', 'should', 'wear', 'sunscreen', 'on', 'the', 'boat', 'trip.'],
          answerSentence: 'Tourists should wear sunscreen on the boat trip.',
          explanation: 'Use "should + base verb" to give helpful advice.',
        ),
        SentenceBuilderItem(
          prompt: 'Build a polite request for directions:',
          wordTiles: ['Can', 'you', 'show', 'me', 'the', 'nearest', 'bus', 'stop?'],
          answerSentence: 'Can you show me the nearest bus stop?',
          explanation: '"Can you + base verb...?" makes a polite request.',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the sentence with NO tense or modal error:',
          choiceOptions: [
            'Last night it rained, so we didn\'t went to the park.',
            'Last night it rained, so we didn\'t go to the park.',
            'Last night it rains, so we didn\'t go to the park.',
            'Last night it rained, so we wasn\'t go to the park.',
          ],
          correctChoiceIndex: 1,
          answerSentence: 'Last night it rained, so we didn\'t go to the park.',
          explanation: 'Past Simple negative uses "didn\'t + base verb" ("didn\'t go").',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the right modal: "Entrance is free on Sunday morning, so visitors _______ buy a ticket."',
          choiceOptions: [
            'mustn\'t',
            'can\'t',
            'don\'t have to',
            'must',
          ],
          correctChoiceIndex: 2,
          answerSentence: 'Entrance is free on Sunday morning, so visitors don\'t have to buy a ticket.',
          explanation: '"don\'t have to" expresses no obligation when entry is free.',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the right indirect question:',
          choiceOptions: [
            'Do you know where is the ferry terminal?',
            'Do you know where the ferry terminal is?',
            'Do you know does the ferry terminal be?',
            'Do you know the ferry terminal where is?',
          ],
          correctChoiceIndex: 1,
          answerSentence: 'Do you know where the ferry terminal is?',
          explanation: 'Indirect questions keep subject before verb ("where the ferry terminal is").',
        ),
      ],
    ),
    'game_6_4': const WordScrambleGameSpec(
      title: 'Game 6-4: Vocabulary Extension',
      subtitle: 'Unit 6 • Extension Practice',
      instructions:
          'Unscramble 8 brand-new review words across travel, town, and customs!',
      completionTitle: 'Unit 6 Vocabulary Champion!',
      completionSubtitle:
          'You unscrambled all 8 extended Unit 6 review words!',
      items: [
        WordScrambleItem(
          targetWord: 'arrival',
          clue: 'The time when a train, bus, or flight reaches its destination.',
          meaning: 'Reaching a destination',
          imageAsset: 'assets/starter_images/u6_1.jpg',
          iconName: 'clock',
          hint: '7 letters: a _ r _ v _ l',
        ),
        WordScrambleItem(
          targetWord: 'calendar',
          clue: 'A chart showing all twelve months, weeks, and holiday dates.',
          meaning: 'Chart of days, weeks, and months',
          imageAsset: 'assets/starter_images/u6_2.jpg',
          iconName: 'book',
          hint: '8 letters: c _ l _ n _ a r',
        ),
        WordScrambleItem(
          targetWord: 'departure',
          clue: 'The time when a coach or plane leaves the station or airport.',
          meaning: 'Leaving a place to start a trip',
          imageAsset: 'assets/starter_images/u6_1.jpg',
          iconName: 'bus',
          hint: '9 letters: d _ p _ r _ u _ e',
        ),
        WordScrambleItem(
          targetWord: 'discount',
          clue: 'A lower price offered to students or early buyers.',
          meaning: 'Price reduction',
          imageAsset: 'assets/starter_images/u6_2.jpg',
          iconName: 'star',
          hint: '8 letters: d _ s _ o _ n t',
        ),
        WordScrambleItem(
          targetWord: 'forecast',
          clue: 'A weather report telling you if it will be sunny or rainy tomorrow.',
          meaning: 'Prediction of future weather',
          imageAsset: 'assets/starter_images/u6_1.jpg',
          iconName: 'holiday',
          hint: '8 letters: f _ r _ c _ s t',
        ),
        WordScrambleItem(
          targetWord: 'manners',
          clue: 'Polite social behaviour when eating, greeting, or talking with others.',
          meaning: 'Polite ways of behaving in society',
          imageAsset: 'assets/starter_images/u6_2.jpg',
          iconName: 'thumb_up',
          hint: '7 letters: m _ n _ e _ s',
        ),
        WordScrambleItem(
          targetWord: 'platform',
          clue: 'The raised concrete area beside the tracks where passengers board a train.',
          meaning: 'Raised boarding area at a railway station',
          imageAsset: 'assets/starter_images/u6_1.jpg',
          iconName: 'map',
          hint: '8 letters: p _ a _ f _ r m',
        ),
        WordScrambleItem(
          targetWord: 'weekend',
          clue: 'Saturday and Sunday, when most students do not have classes.',
          meaning: 'Saturday and Sunday',
          imageAsset: 'assets/starter_images/unit6_cover.jpg',
          iconName: 'holiday',
          hint: '7 letters: w _ e _ e _ d',
        ),
      ],
    ),

    // =========================================================================
    // UNIT 7A GAME SPECS (Games 1–4)
    // =========================================================================
    'game_7a_1': const SorterGameSpec(
      title: 'Comparative Adjectives Sorter (-er vs more)',
      subtitle: 'Unit 7A • PDF Pages 30–31 (Activities 3 & 5)',
      instructions:
          'Sort each comparative into "-er / -ier (Short Adjectives)" or "more + Adjective (Longer Adjectives)".',
      completionTitle: 'Comparatives Mastered!',
      completionSubtitle:
          'You sorted all 10 comparative adjectives from Unit 7A!',
      categories: [
        SorterCategory(
          id: 'er',
          label: '-er / -ier (Short Adjectives)',
          colorHex: '#2563EB',
          iconName: 'bolt',
        ),
        SorterCategory(
          id: 'more',
          label: 'more + Adjective (Longer)',
          colorHex: '#7C3AED',
          iconName: 'star',
        ),
      ],
      items: [
        SorterItem(
          text: 'drier (dry)',
          spokenText: 'drier',
          correctCategoryId: 'er',
          hint: 'Short adjective ending in consonant + y -> drier.',
        ),
        SorterItem(
          text: 'deeper (deep)',
          spokenText: 'deeper',
          correctCategoryId: 'er',
          hint: 'One-syllable adjective -> deeper.',
        ),
        SorterItem(
          text: 'larger (large)',
          spokenText: 'larger',
          correctCategoryId: 'er',
          hint: 'One-syllable adjective ending in -e -> larger.',
        ),
        SorterItem(
          text: 'saltier (salty)',
          spokenText: 'saltier',
          correctCategoryId: 'er',
          hint: 'Two-syllable adjective ending in -y -> saltier.',
        ),
        SorterItem(
          text: 'wilder (wild)',
          spokenText: 'wilder',
          correctCategoryId: 'er',
          hint: 'One-syllable adjective -> wilder.',
        ),
        SorterItem(
          text: 'smaller (small)',
          spokenText: 'smaller',
          correctCategoryId: 'er',
          hint: 'One-syllable adjective -> smaller.',
        ),
        SorterItem(
          text: 'more beautiful (beautiful)',
          spokenText: 'more beautiful',
          correctCategoryId: 'more',
          hint: 'Long 3-syllable adjective -> more beautiful.',
        ),
        SorterItem(
          text: 'more explosive (explosive)',
          spokenText: 'more explosive',
          correctCategoryId: 'more',
          hint: 'Long 3-syllable adjective -> more explosive.',
        ),
        SorterItem(
          text: 'more refreshing (refreshing)',
          spokenText: 'more refreshing',
          correctCategoryId: 'more',
          hint: 'Long 3-syllable adjective -> more refreshing.',
        ),
        SorterItem(
          text: 'more dangerous (dangerous)',
          spokenText: 'more dangerous',
          correctCategoryId: 'more',
          hint: 'Long 3-syllable adjective -> more dangerous.',
        ),
      ],
    ),
    'game_7a_2': const QuizDetectiveGameSpec(
      title: 'Natural World & Antarctica vs Sahara Quiz',
      subtitle: 'Unit 7A • PDF Pages 29–31 (Activities 1, 4 & 5)',
      instructions:
          'Identify the natural places and answer comprehension questions from Antarctica vs The Sahara.',
      completionTitle: 'Nature Explorer!',
      completionSubtitle:
          'You solved all 10 Unit 7A geography and reading questions!',
      items: [
        QuizDetectiveItem(
          clueText: 'Activity 1A Photo 1 (Page 35): Golden sand dunes under a clear blue sky.',
          question: 'Which natural place is shown in Photo 1?',
          choices: ['forest', 'desert', 'waterfall', 'lake'],
          correctIndex: 1,
          explanation: 'Photo 1 shows sand dunes in a desert.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 1A Photo 9 (Page 35): Glowing red lava erupting from a peak.',
          question: 'Which natural place is shown in Photo 9?',
          choices: ['hill', 'river', 'volcano', 'ocean'],
          correctIndex: 2,
          explanation: 'Photo 9 shows an erupting volcano.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 1A Photos 7 & 8 (Page 35): Tall green trees in sunlight, and water dropping over rocks.',
          question: 'What are Photos 7 and 8?',
          choices: [
            'forest and waterfall',
            'hill and desert',
            'lake and volcano',
            'ocean and river',
          ],
          correctIndex: 0,
          explanation: 'Photo 7 is a forest, and Photo 8 is a waterfall.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2B #1 (Page 36): Tim and Kosal\'s "Guess what?" clue.',
          question: '"It\'s drier than normal land." Which place are they describing?',
          choices: ['lake', 'waterfall', 'forest', 'desert'],
          correctIndex: 3,
          explanation: 'Activity 2B #1: desert — "It\'s drier than normal land."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4 #5 (Page 36): Complete with the comparative from Activity 3.',
          question: 'Nothing is _______ than when the volcano explodes.',
          choices: ['explosiver', 'more explosive', 'most explosive', 'salty'],
          correctIndex: 1,
          explanation: 'Activity 3 #5: explosive -> more explosive.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 5 Article (Page 37): Antarctica vs The Sahara.',
          question: 'What are temperatures in Antarctica compared to the Sahara?',
          choices: [
            'Antarctica is between 40°C and 47°C; Sahara is -10°C.',
            'Antarctica is between -10°C and -60°C; Sahara is around 40°C–47°C.',
            'Both deserts have the exact same temperature.',
            'Antarctica has more sand than the Sahara.',
          ],
          correctIndex: 1,
          explanation: 'Page 37: Antarctica is -10°C to -60°C, while the Sahara is around 40°C–47°C.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 5 Article (Page 37): Wildlife in Antarctica.',
          question: 'Only 2% of Antarctica isn\'t fully covered by ice. Which animals live there?',
          choices: [
            'snakes, lizards, and camels',
            'seals, penguins, and other birds',
            'cheetahs and date palms',
            'hippopotamuses and crocodiles',
          ],
          correctIndex: 1,
          explanation: 'Page 37: "that is where seals, penguins, and other birds live."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 5 Article (Page 37): Population comparison.',
          question: 'What is Antarctica\'s population compared to the Sahara\'s 2.5 million people?',
          choices: [
            'smaller than 5,000, mostly researchers',
            'larger than 5 million',
            'about 2.5 million researchers',
            'zero people live or work there',
          ],
          correctIndex: 0,
          explanation: 'Page 37: "Antarctica\'s population is smaller than 5000, and they are mostly researchers."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 5 Article (Page 37): Why these two deserts matter.',
          question: 'What important resource does Antarctica\'s ice sheet store more of than other places?',
          choices: ['sand', 'freshwater', 'date palms', 'lava'],
          correctIndex: 1,
          explanation: 'Page 37: "The Antarctica\'s ice sheet stores a larger amount of freshwater than other places on earth."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 5 Article (Page 37): Clean energy from deserts.',
          question: 'What kind of clean energy could deserts provide from the sun?',
          choices: ['tidal energy', 'wind energy', 'solar energy', 'coal energy'],
          correctIndex: 2,
          explanation: 'Page 37: "and the deserts could provide more solar energy (from the sun), which could be used for clean energy."',
        ),
      ],
    ),
    'game_7a_3': const SentenceBuilderGameSpec(
      title: 'Game 7A-3: Grammar Extension',
      subtitle: 'Unit 7A • Extension Practice',
      instructions:
          'Order the tiles or choose the accurate comparative adjective in these brand-new geography comparisons!',
      completionTitle: 'Comparative Extension Complete!',
      completionSubtitle:
          'You mastered short -er/-ier, doubled-consonant, and "more + adjective" comparisons!',
      items: [
        SentenceBuilderItem(
          prompt: 'Build a comparative sentence comparing two rivers:',
          wordTiles: ['The', 'Mekong', 'River', 'is', 'wider', 'than', 'our', 'local', 'stream.'],
          answerSentence: 'The Mekong River is wider than our local stream.',
          explanation: 'Short adjective ending in -e adds -r: wide → wider.',
        ),
        SentenceBuilderItem(
          prompt: 'Build a comparative sentence about a mountain trail:',
          wordTiles: ['The', 'northern', 'trail', 'is', 'steeper', 'than', 'the', 'valley', 'path.'],
          answerSentence: 'The northern trail is steeper than the valley path.',
          explanation: 'One-syllable adjective adds -er: steep → steeper.',
        ),
        SentenceBuilderItem(
          prompt: 'Build a comparative sentence with a longer adjective:',
          wordTiles: ['A', 'coral', 'reef', 'is', 'more', 'colourful', 'than', 'a', 'muddy', 'pond.'],
          answerSentence: 'A coral reef is more colourful than a muddy pond.',
          explanation: 'Multi-syllable adjective "colourful" uses "more + adjective".',
        ),
        SentenceBuilderItem(
          prompt: 'Build a comparative sentence about weather in the mountains:',
          wordTiles: ['Evening', 'air', 'in', 'the', 'highlands', 'is', 'fresher', 'than', 'city', 'air.'],
          answerSentence: 'Evening air in the highlands is fresher than city air.',
          explanation: 'One-syllable adjective: fresh → fresher.',
        ),
        SentenceBuilderItem(
          prompt: 'Build a comparative sentence using "more peaceful":',
          wordTiles: ['Camping', 'by', 'a', 'quiet', 'creek', 'is', 'more', 'peaceful', 'than', 'city', 'life.'],
          answerSentence: 'Camping by a quiet creek is more peaceful than city life.',
          explanation: 'Two-syllable adjective ending in -ful uses "more peaceful".',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the accurate comparative spelling: "After the rain, the jungle path became _______ than before."',
          choiceOptions: ['more muddy', 'muddier', 'muddyer', 'muddiest'],
          correctChoiceIndex: 1,
          answerSentence: 'After the rain, the jungle path became muddier than before.',
          explanation: 'Adjectives ending in consonant + y change y to -ier ("muddier").',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the grammatically correct comparison:',
          choiceOptions: [
            'Summer nights in the desert are cooler than summer afternoons.',
            'Summer nights in the desert are more cool than summer afternoons.',
            'Summer nights in the desert are coolest than summer afternoons.',
            'Summer nights in the desert is cooler than summer afternoons.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'Summer nights in the desert are cooler than summer afternoons.',
          explanation: 'Plural subject "nights" takes "are"; "cool" becomes "cooler".',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the accurate irregular comparative: "The water quality in the mountain spring is _______ than in the canal."',
          choiceOptions: ['gooder', 'more good', 'better', 'best'],
          correctChoiceIndex: 2,
          answerSentence: 'The water quality in the mountain spring is better than in the canal.',
          explanation: 'Irregular comparative of "good" is "better".',
        ),
      ],
    ),
    'game_7a_4': const WordScrambleGameSpec(
      title: 'Game 7A-4: Vocabulary Extension',
      subtitle: 'Unit 7A • Extension Practice',
      instructions:
          'Unscramble 8 brand-new geographical landform and nature words!',
      completionTitle: 'Nature Explorer Star!',
      completionSubtitle:
          'You unscrambled all 8 extended geography and landform words!',
      items: [
        WordScrambleItem(
          targetWord: 'canyon',
          clue: 'A deep narrow valley with steep rocky sides carved by a river.',
          meaning: 'Deep rocky river valley',
          imageAsset: 'assets/starter_images/u7a_1.jpg',
          iconName: 'map',
          hint: '6 letters: c _ n _ o n',
        ),
        WordScrambleItem(
          targetWord: 'cliff',
          clue: 'A very steep, high rock face beside the sea or a mountain.',
          meaning: 'Steep high rock face',
          imageAsset: 'assets/starter_images/u7a_1.jpg',
          iconName: 'warning',
          hint: '5 letters: c _ i _ f',
        ),
        WordScrambleItem(
          targetWord: 'coastline',
          clue: 'The edge of the land where the sea or ocean meets the shore.',
          meaning: 'Outline of a coast by the sea',
          imageAsset: 'assets/starter_images/u7a_2.jpg',
          iconName: 'beach',
          hint: '9 letters: c _ a _ t _ i _ e',
        ),
        WordScrambleItem(
          targetWord: 'glacier',
          clue: 'A huge, slow-moving river of thick ice in cold polar mountains.',
          meaning: 'Large slow-moving mass of ice',
          imageAsset: 'assets/starter_images/u7a_2.jpg',
          iconName: 'globe',
          hint: '7 letters: g _ a _ i _ r',
        ),
        WordScrambleItem(
          targetWord: 'island',
          clue: 'A piece of land completely surrounded by water.',
          meaning: 'Land surrounded by sea or lake water',
          imageAsset: 'assets/starter_images/u7a_1.jpg',
          iconName: 'beach',
          hint: '6 letters (silent s): i _ l _ n d',
        ),
        WordScrambleItem(
          targetWord: 'jungle',
          clue: 'A thick tropical forest where vines, ferns, and wild animals grow closely.',
          meaning: 'Dense tropical rainforest',
          imageAsset: 'assets/starter_images/u7a_1.jpg',
          iconName: 'globe',
          hint: '6 letters: j _ n _ l e',
        ),
        WordScrambleItem(
          targetWord: 'stream',
          clue: 'A small, narrow flow of fresh water moving over pebbles in the woods.',
          meaning: 'Small shallow river',
          imageAsset: 'assets/starter_images/u7a_1.jpg',
          iconName: 'map',
          hint: '6 letters: s _ r _ a m',
        ),
        WordScrambleItem(
          targetWord: 'valley',
          clue: 'Low green land lying between two hills or mountain ranges.',
          meaning: 'Lowland area between hills or mountains',
          imageAsset: 'assets/starter_images/unit7a_cover.jpg',
          iconName: 'map',
          hint: '6 letters: v _ l _ e y',
        ),
      ],
    ),

    // =========================================================================
    // UNIT 7B GAME SPECS (Games 1–4)
    // =========================================================================
    'game_7b_1': const SorterGameSpec(
      title: 'Comparative vs Superlative Sorter',
      subtitle: 'Unit 7B • PDF Pages 32–33 (Activities 2B & 4A)',
      instructions:
          'Sort each form from Unit 7B into Comparative (comparing 2) or Superlative (the -est / most).',
      completionTitle: 'Comparatives & Superlatives Sorted!',
      completionSubtitle:
          'You sorted all 10 adjective forms from Unit 7B!',
      categories: [
        SorterCategory(
          id: 'comp',
          label: 'Comparative (comparing 2)',
          colorHex: '#0EA5E9',
          iconName: 'bolt',
        ),
        SorterCategory(
          id: 'sup',
          label: 'Superlative (the -est / most)',
          colorHex: '#E11D48',
          iconName: 'star',
        ),
      ],
      items: [
        SorterItem(
          text: 'fluffier (than brown bears)',
          spokenText: 'fluffier',
          correctCategoryId: 'comp',
          hint: '-ier compares two things.',
        ),
        SorterItem(
          text: 'heavier (than pandas)',
          spokenText: 'heavier',
          correctCategoryId: 'comp',
          hint: '-ier compares two things.',
        ),
        SorterItem(
          text: 'lighter (than polar bears)',
          spokenText: 'lighter',
          correctCategoryId: 'comp',
          hint: '-er compares two things.',
        ),
        SorterItem(
          text: 'more dangerous (than pandas)',
          spokenText: 'more dangerous',
          correctCategoryId: 'comp',
          hint: '"more + adjective" compares two things.',
        ),
        SorterItem(
          text: 'more adorable (than tigers)',
          spokenText: 'more adorable',
          correctCategoryId: 'comp',
          hint: '"more adorable" compares cats and tigers.',
        ),
        SorterItem(
          text: 'biggest (feet)',
          spokenText: 'biggest',
          correctCategoryId: 'sup',
          hint: '-est shows the top degree among 3 or more.',
        ),
        SorterItem(
          text: 'fastest (grizzlies)',
          spokenText: 'fastest',
          correctCategoryId: 'sup',
          hint: '-est shows the highest speed of all bears.',
        ),
        SorterItem(
          text: 'slowest (pandas)',
          spokenText: 'slowest',
          correctCategoryId: 'sup',
          hint: '-est shows the lowest speed of all three bears.',
        ),
        SorterItem(
          text: 'most adorable (pandas)',
          spokenText: 'most adorable',
          correctCategoryId: 'sup',
          hint: '"most + adjective" is the superlative form.',
        ),
        SorterItem(
          text: 'most dangerous (when hungry)',
          spokenText: 'most dangerous',
          correctCategoryId: 'sup',
          hint: '"most dangerous" is the superlative form.',
        ),
      ],
    ),
    'game_7b_2': const QuizDetectiveGameSpec(
      title: 'Adjectives & Three Bears Detective',
      subtitle: 'Unit 7B • PDF Pages 32–34 (Activities 2A, 4A & 4B)',
      instructions:
          'Match the 6 adjectives to their definitions and answer questions about brown bears, pandas, and polar bears.',
      completionTitle: 'Animal Detective!',
      completionSubtitle:
          'You solved all 10 adjective and bear-fact challenges!',
      items: [
        QuizDetectiveItem(
          clueText: 'Activity 2A (Page 38): Definition A.',
          question: 'Which adjective "is used to describe anything that has thick and soft fur"?',
          choices: ['heavy', 'fluffy', 'quick', 'dangerous'],
          correctIndex: 1,
          explanation: 'Activity 2A (3–A): fluffy = thick and soft fur.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2A (Page 38): Definition B.',
          question: 'Which adjective "is used to describe anything that causes harm or injury"?',
          choices: ['adorable', 'light', 'dangerous', 'fluffy'],
          correctIndex: 2,
          explanation: 'Activity 2A (2–B): dangerous = causes harm or injury.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2A (Page 38): Definitions C & F.',
          question: 'Which pair means "difficult to lift because of weight" and "easy to lift because of weight"?',
          choices: [
            'heavy and light',
            'quick and adorable',
            'fluffy and scary',
            'fast and big',
          ],
          correctIndex: 0,
          explanation: 'Activity 2A: heavy (C) and light (F).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2A (Page 38): Definitions D & E.',
          question: 'Which adjective means "cute" (D), and which means "moves very fast" (E)?',
          choices: [
            'fluffy (D) and heavy (E)',
            'adorable (D) and quick (E)',
            'light (D) and dangerous (E)',
            'scary (D) and slow (E)',
          ],
          correctIndex: 1,
          explanation: 'Activity 2A: 1. adorable -> D (cute), 6. quick -> E (moves very fast).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2B (Page 38): Comparative & Superlative forms.',
          question: 'What are the comparative and superlative forms of "heavy"?',
          choices: [
            'more heavy / most heavy',
            'heavyer / heavyest',
            'heavier / heaviest',
            'heaviest / heavier',
          ],
          correctIndex: 2,
          explanation: 'Change -y to -ier / -iest: heavier / heaviest.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4A (Page 39): Brown bears (grizzlies) vs pandas vs polar bears.',
          question: 'How does a brown bear\'s weight compare to pandas and polar bears?',
          choices: [
            'Heavier than pandas, but lighter than polar bears.',
            'Lighter than pandas, and heaviest of all.',
            'The lightest of all three bears.',
            'Heavier than polar bears, but lighter than pandas.',
          ],
          correctIndex: 0,
          explanation: 'Page 39: "They are heavier than pandas but lighter than polar bears."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4A (Page 39): Pandas from China.',
          question: 'What does the radio programme say about pandas?',
          choices: [
            'They are the fastest bears.',
            'They are the most adorable, and the slowest.',
            'They have the biggest feet.',
            'They live in Norway and Alaska.',
          ],
          correctIndex: 1,
          explanation: 'Page 39: Pandas are the most adorable and the slowest (but still dangerous!).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4A & 4B (Pages 39–40): Speed of the three bears.',
          question: 'Which bear is the fastest of the three?',
          choices: ['pandas', 'polar bears', 'grizzlies (brown bears)', 'hamsters'],
          correctIndex: 2,
          explanation: 'Page 39–40: Pandas are the slowest, polar bears are faster than pandas, and grizzlies are the fastest.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4A & 4B (Pages 39–40): Polar bears in cold places.',
          question: 'When are polar bears the most dangerous and the scariest?',
          choices: [
            'when they are sleeping',
            'when they are playing',
            'when they are swimming',
            'when they are hungry',
          ],
          correctIndex: 3,
          explanation: 'Page 39–40: Polar bears are the most dangerous when they\'re hungry.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4A & 4B (Pages 39–40): Polar bears\' feet and fur.',
          question: 'Which statement about polar bears is TRUE?',
          choices: [
            'They have the biggest feet and fluffier fur than brown bears and pandas.',
            'They have the smallest feet and shortest fur.',
            'They are lighter than pandas.',
            'They live only in China.',
          ],
          correctIndex: 0,
          explanation: 'Page 39–40: Polar bears have the biggest feet and the fluffiest fur to protect from cold weather.',
        ),
      ],
    ),
    'game_7b_3': const SentenceBuilderGameSpec(
      title: 'Game 7B-3: Grammar Extension',
      subtitle: 'Unit 7B • Extension Practice',
      instructions:
          'Arrange tiles or choose the accurate comparative and superlative animal sentences!',
      completionTitle: 'Wildlife Comparison Pro!',
      completionSubtitle:
          'You mastered superlatives and comparatives for wild animals!',
      items: [
        SentenceBuilderItem(
          prompt: 'Build a superlative sentence about the blue whale:',
          wordTiles: ['The', 'blue', 'whale', 'is', 'the', 'largest', 'animal', 'on', 'Earth.'],
          answerSentence: 'The blue whale is the largest animal on Earth.',
          explanation: 'Superlative of "large" is "the largest".',
        ),
        SentenceBuilderItem(
          prompt: 'Build a superlative sentence about giraffes:',
          wordTiles: ['Giraffes', 'have', 'the', 'longest', 'necks', 'of', 'all', 'land', 'mammals.'],
          answerSentence: 'Giraffes have the longest necks of all land mammals.',
          explanation: 'Superlative of "long" is "the longest".',
        ),
        SentenceBuilderItem(
          prompt: 'Build a superlative sentence with "the most intelligent":',
          wordTiles: ['Dolphins', 'are', 'among', 'the', 'most', 'intelligent', 'sea', 'creatures.'],
          answerSentence: 'Dolphins are among the most intelligent sea creatures.',
          explanation: 'Long adjective "intelligent" uses "the most intelligent".',
        ),
        SentenceBuilderItem(
          prompt: 'Build a comparison between owls and eagles:',
          wordTiles: ['Owls', 'fly', 'more', 'silently', 'than', 'eagles', 'at', 'night.'],
          answerSentence: 'Owls fly more silently than eagles at night.',
          explanation: 'Comparing two birds uses "more + adverb/adjective + than".',
        ),
        SentenceBuilderItem(
          prompt: 'Build a superlative sentence about penguins in cold water:',
          wordTiles: ['Emperor', 'penguins', 'are', 'the', 'deepest', 'divers', 'among', 'birds.'],
          answerSentence: 'Emperor penguins are the deepest divers among birds.',
          explanation: 'Superlative of "deep" is "the deepest".',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the accurate superlative form: "The falcon is _______ bird in the sky when it dives."',
          choiceOptions: ['more fast', 'the fastest', 'the most fast', 'faster'],
          correctChoiceIndex: 1,
          answerSentence: 'The falcon is the fastest bird in the sky when it dives.',
          explanation: 'One-syllable adjective "fast" takes "the -est" ("the fastest").',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the accurate comparative form: "Elephants are _______ than zebras, even though zebras are fast."',
          choiceOptions: ['heaviest', 'more heavy', 'heavier', 'heavyer'],
          correctChoiceIndex: 2,
          answerSentence: 'Elephants are heavier than zebras, even though zebras are fast.',
          explanation: 'Comparing two animals uses "heavier than" (drop -y, add -ier).',
        ),
        SentenceBuilderItem(
          prompt: 'Spot the error-free sentence:',
          choiceOptions: [
            'Koalas are sleepier than monkeys during the afternoon.',
            'Koalas are the sleepier than monkeys during the afternoon.',
            'Koalas are more sleepy than monkeys during the afternoon.',
            'Koalas are sleepiest than monkeys during the afternoon.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'Koalas are sleepier than monkeys during the afternoon.',
          explanation: 'Two-syllable adjective ending in -y forms comparative "sleepier than" without "the".',
        ),
      ],
    ),
    'game_7b_4': const WordScrambleGameSpec(
      title: 'Game 7B-4: Vocabulary Extension',
      subtitle: 'Unit 7B • Extension Practice',
      instructions:
          'Unscramble 8 brand-new wild animals and animal feature words!',
      completionTitle: 'Wildlife Vocabulary Master!',
      completionSubtitle:
          'You unscrambled all 8 extended wild animal words!',
      items: [
        WordScrambleItem(
          targetWord: 'dolphin',
          clue: 'A clever, friendly grey sea mammal that leaps above the waves.',
          meaning: 'Intelligent ocean mammal',
          imageAsset: 'assets/starter_images/u7b_1.jpg',
          iconName: 'globe',
          hint: '7 letters: d _ l _ h _ n',
        ),
        WordScrambleItem(
          targetWord: 'elephant',
          clue: 'The heaviest land mammal with a long trunk and large ears.',
          meaning: 'Huge mammal with a trunk',
          imageAsset: 'assets/starter_images/u7b_1.jpg',
          iconName: 'star',
          hint: '8 letters: e _ e _ h _ n t',
        ),
        WordScrambleItem(
          targetWord: 'falcon',
          clue: 'A sharp-eyed hunting bird that dives faster than any other bird.',
          meaning: 'Fast-diving bird of prey',
          imageAsset: 'assets/starter_images/u7b_2.jpg',
          iconName: 'bolt',
          hint: '6 letters: f _ l _ o n',
        ),
        WordScrambleItem(
          targetWord: 'giraffe',
          clue: 'The tallest land animal, covered in brown patches with a very long neck.',
          meaning: 'Tall long-necked African mammal',
          imageAsset: 'assets/starter_images/u7b_1.jpg',
          iconName: 'star',
          hint: '7 letters: g _ r _ f _ e',
        ),
        WordScrambleItem(
          targetWord: 'kangaroo',
          clue: 'An Australian animal that hops on strong back legs and carries babies in a pouch.',
          meaning: 'Hopping Australian marsupial',
          imageAsset: 'assets/starter_images/u7b_1.jpg',
          iconName: 'bolt',
          hint: '8 letters: k _ n _ a _ o o',
        ),
        WordScrambleItem(
          targetWord: 'leopard',
          clue: 'A spotted wild cat strong enough to climb trees while carrying heavy prey.',
          meaning: 'Spotted climbing wild cat',
          imageAsset: 'assets/starter_images/u7b_2.jpg',
          iconName: 'warning',
          hint: '7 letters: l _ o _ a _ d',
        ),
        WordScrambleItem(
          targetWord: 'penguin',
          clue: 'A black-and-white seabird that cannot fly but swims expertly in icy water.',
          meaning: 'Flightless swimming bird of cold seas',
          imageAsset: 'assets/starter_images/u7b_2.jpg',
          iconName: 'globe',
          hint: '7 letters: p _ n _ u _ n',
        ),
        WordScrambleItem(
          targetWord: 'whiskers',
          clue: 'Long stiff hairs growing near the mouth of a cat, rabbit, or hamster.',
          meaning: 'Sensory facial hairs on mammals',
          imageAsset: 'assets/starter_images/u7b_2.jpg',
          iconName: 'thumb_up',
          hint: '8 letters: w _ i _ k _ r s',
        ),
      ],
    ),

    // =========================================================================
    // UNIT 8A GAME SPECS (Games 1–4)
    // =========================================================================
    'game_8a_1': const SorterGameSpec(
      title: 'Insects, Amphibians & Reptiles Sorter',
      subtitle: 'Unit 8A • PDF Page 35 (Activities 1 & 2A)',
      instructions:
          'Sort all 10 small animals into Box A (Insects), Box B (Amphibians), or Box C (Reptiles).',
      completionTitle: 'Animal Classification Pro!',
      completionSubtitle:
          'You sorted all 10 insects, amphibians, and reptiles into the right boxes!',
      categories: [
        SorterCategory(
          id: 'insects',
          label: 'Box A: Insects',
          colorHex: '#D97706',
          iconName: 'star',
        ),
        SorterCategory(
          id: 'amphibians',
          label: 'Box B: Amphibians',
          colorHex: '#059669',
          iconName: 'globe',
        ),
        SorterCategory(
          id: 'reptiles',
          label: 'Box C: Reptiles',
          colorHex: '#DB2777',
          iconName: 'shield',
        ),
      ],
      items: [
        SorterItem(
          text: 'beetle',
          correctCategoryId: 'insects',
          hint: 'Box A #1: Beetles are black and fat insects.',
        ),
        SorterItem(
          text: 'cockroach',
          correctCategoryId: 'insects',
          hint: 'Box A #2: Like a beetle, can fly, big and dirty insect.',
        ),
        SorterItem(
          text: 'mosquito',
          correctCategoryId: 'insects',
          hint: 'Box A #3: Small and dangerous flying insect.',
        ),
        SorterItem(
          text: 'butterfly',
          correctCategoryId: 'insects',
          hint: 'Box A #4: Pretty and colourful insect.',
        ),
        SorterItem(
          text: 'frog',
          correctCategoryId: 'amphibians',
          hint: 'Box B #5: Wet, green amphibian that can jump.',
        ),
        SorterItem(
          text: 'toad',
          correctCategoryId: 'amphibians',
          hint: 'Box B #6: Dry, grey amphibian.',
        ),
        SorterItem(
          text: 'crocodile',
          correctCategoryId: 'reptiles',
          hint: 'Box C #7: Dangerous reptile with big teeth.',
        ),
        SorterItem(
          text: 'turtle',
          correctCategoryId: 'reptiles',
          hint: 'Box C #8: Big, round reptile living mostly in water.',
        ),
        SorterItem(
          text: 'snake',
          correctCategoryId: 'reptiles',
          hint: 'Box C #9: Long, thin reptile.',
        ),
        SorterItem(
          text: 'gecko',
          correctCategoryId: 'reptiles',
          hint: 'Box C #10: Small green/spotted reptile that eats mosquitoes.',
        ),
      ],
    ),
    'game_8a_2': const QuizDetectiveGameSpec(
      title: 'Animal Riddle & Yes/No Detective',
      subtitle: 'Unit 8A • PDF Pages 35–36 (Activities 2B, 4A & 4B)',
      instructions:
          'Guess each animal from the radio programme clues and pick the right Yes/No short answer!',
      completionTitle: 'Natural World Detective!',
      completionSubtitle:
          'You solved all 10 animal riddles and Yes/No grammar checks!',
      items: [
        QuizDetectiveItem(
          clueText: 'Activity 2B #1 (Page 41): Radio programme animal clue.',
          question: 'Which animal is a bit like a beetle, can fly, and people don\'t like them?',
          choices: ['butterfly', 'cockroach', 'frog', 'gecko'],
          correctIndex: 1,
          explanation: 'Activity 2B #1 describes a cockroach.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2B #2 (Page 41): Radio programme animal clue.',
          question: 'Which insect is pretty and colourful?',
          choices: ['mosquito', 'beetle', 'butterfly', 'toad'],
          correctIndex: 2,
          explanation: 'Activity 2B #2 describes a butterfly.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2B #3 (Page 41): Radio programme animal clue.',
          question: 'Which animal is small and dangerous, and can make people very sick?',
          choices: ['mosquito', 'turtle', 'frog', 'butterfly'],
          correctIndex: 0,
          explanation: 'Activity 2B #3 describes a mosquito.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2B #4 & #5 (Page 41): Radio programme clues.',
          question: 'Which is a green amphibian that can jump (#4), and which is round and lives mostly in water (#5)?',
          choices: [
            'toad (#4) and snake (#5)',
            'frog (#4) and turtle (#5)',
            'gecko (#4) and beetle (#5)',
            'crocodile (#4) and cockroach (#5)',
          ],
          correctIndex: 1,
          explanation: '#4 is a frog (green amphibian that jumps), #5 is a turtle (round, lives in water).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2B #6 & #7 (Page 41): Radio programme clues.',
          question: 'Which reptile is common in our houses and eats insects like mosquitoes (#7)?',
          choices: ['crocodile', 'snake', 'turtle', 'gecko'],
          correctIndex: 3,
          explanation: 'Activity 2B #7 describes a gecko (#6 is crocodile, which can eat people).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4A #1 (Page 42): Match the question with its short answer.',
          question: '"Do crocodiles have big teeth?"',
          choices: ['Yes, it is.', 'Yes, they do.', 'No, it isn\'t.', 'No, she can\'t.'],
          correctIndex: 1,
          explanation: 'Activity 4A (1–d): "Yes, they do."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4A #3 & #4 (Page 42): Short answers with pronouns.',
          question: '"Do butterflies bite people?" and "Is a turtle an insect?"',
          choices: [
            'No, they don\'t. / No, it isn\'t.',
            'Yes, they do. / Yes, it is.',
            'No, she can\'t. / Yes, they can.',
            'No, I\'m not. / Yes, they do.',
          ],
          correctIndex: 0,
          explanation: 'Activity 4A: 3–f ("No, they don\'t.") and 4–b ("No, it isn\'t.").',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4A #5 & #6 (Page 42): Questions with "Can".',
          question: '"Can frogs jump?" and "Can Channy swim better than a turtle?"',
          choices: [
            'No, they can\'t. / Yes, he can.',
            'Yes, they do. / No, it isn\'t.',
            'Yes, they can. / No, she can\'t.',
            'Yes, I am. / No, they don\'t.',
          ],
          correctIndex: 2,
          explanation: 'Activity 4A: 5–e ("Yes, they can.") and 6–c ("No, she can\'t.").',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4B #2 & #3 (Page 42): True or False grammar rule.',
          question: 'How do Yes / No questions begin?',
          choices: [
            'With a wh- word like what, where, when, why.',
            'With an auxiliary verb like do, is/am/are, have/has, will, can.',
            'Always with a noun like crocodiles or snakes.',
            'Always with an adjective like green or round.',
          ],
          correctIndex: 1,
          explanation: 'Activity 4B #2 (True): Yes/No questions begin with an auxiliary verb like do, is/am/are, have/has, will, can.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4B #4 & #5 (Page 42): Short answers grammar rule.',
          question: 'What do we use in short answers instead of repeating nouns like crocodiles or Channy?',
          choices: [
            'We repeat the full noun every time.',
            'We use wh- words.',
            'We use pronouns like I, you, she, it, they.',
            'We use adjectives.',
          ],
          correctIndex: 2,
          explanation: 'Activity 4B #5 (True): "In short answers, we use pronouns like I, you, she, it, they."',
        ),
      ],
    ),
    'game_8a_3': const SentenceBuilderGameSpec(
      title: 'Game 8A-3: Grammar Extension',
      subtitle: 'Unit 8A • Extension Practice',
      instructions:
          'Put the word tiles in order or pick the accurate Yes/No question and pronoun short answer!',
      completionTitle: 'Yes/No Questions Extension Complete!',
      completionSubtitle:
          'You mastered auxiliary verbs (Do/Does/Is/Are/Can) and pronoun short answers!',
      items: [
        SentenceBuilderItem(
          prompt: 'Build a Yes/No question about dragonflies:',
          wordTiles: ['Do', 'dragonflies', 'have', 'four', 'clear', 'wings?'],
          answerSentence: 'Do dragonflies have four clear wings?',
          explanation: 'Plural subject with main verb "have" starts with "Do".',
        ),
        SentenceBuilderItem(
          prompt: 'Build a Yes/No question using "Are":',
          wordTiles: ['Are', 'earthworms', 'helpful', 'for', 'garden', 'soil?'],
          answerSentence: 'Are earthworms helpful for garden soil?',
          explanation: 'Plural noun + adjective ("helpful") starts with "Are".',
        ),
        SentenceBuilderItem(
          prompt: 'Build a Yes/No question about a lizard\'s ability:',
          wordTiles: ['Can', 'a', 'lizard', 'regrow', 'its', 'tail', 'safely?'],
          answerSentence: 'Can a lizard regrow its tail safely?',
          explanation: 'Ability question: Can + subject + base verb ("regrow").',
        ),
        SentenceBuilderItem(
          prompt: 'Build a singular Yes/No question starting with "Does":',
          wordTiles: ['Does', 'a', 'ladybird', 'eat', 'tiny', 'garden', 'pests?'],
          answerSentence: 'Does a ladybird eat tiny garden pests?',
          explanation: 'Singular subject "a ladybird" takes "Does + subject + base verb".',
        ),
        SentenceBuilderItem(
          prompt: 'Build a negative short answer and animal description:',
          wordTiles: ['No,', 'it', 'isn\'t.', 'A', 'bat', 'is', 'a', 'mammal.'],
          answerSentence: 'No, it isn\'t. A bat is a mammal.',
          explanation: 'Use singular pronoun "it" in the short answer.',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the accurate short answer: "Do grasshoppers live near rice fields?" — "_______"',
          choiceOptions: [
            'Yes, they are.',
            'Yes, they do.',
            'Yes, it does.',
            'Yes, grasshoppers do.',
          ],
          correctChoiceIndex: 1,
          answerSentence: 'Yes, they do.',
          explanation: 'Questions starting with "Do + plural noun" take the pronoun short answer "Yes, they do."',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the accurate question and answer:',
          choiceOptions: [
            'Is a salamander a reptile? No, it isn\'t.',
            'Does a salamander a reptile? No, it doesn\'t.',
            'Are a salamander a reptile? No, they aren\'t.',
            'Can a salamander a reptile? No, it can\'t.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'Is a salamander a reptile? No, it isn\'t.',
          explanation: 'Use "Is + singular noun + noun?" and short answer "No, it isn\'t." (A salamander is an amphibian.)',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the grammatically correct question:',
          choiceOptions: [
            'Does venomous snakes live in dry forests?',
            'Do venomous snakes live in dry forests?',
            'Are venomous snakes live in dry forests?',
            'Do venomous snakes lives in dry forests?',
          ],
          correctChoiceIndex: 1,
          answerSentence: 'Do venomous snakes live in dry forests?',
          explanation: 'Plural subject "venomous snakes" + main verb "live" uses "Do ... live?".',
        ),
      ],
    ),
    'game_8a_4': const WordScrambleGameSpec(
      title: 'Game 8A-4: Vocabulary Extension',
      subtitle: 'Unit 8A • Extension Practice',
      instructions:
          'Unscramble 8 brand-new small creatures and animal feature words!',
      completionTitle: 'Creatures Vocabulary Champion!',
      completionSubtitle:
          'You unscrambled all 8 extended Unit 8A creature words!',
      items: [
        WordScrambleItem(
          targetWord: 'dragonfly',
          clue: 'A fast-flying pond insect with a long thin body and two pairs of clear wings.',
          meaning: 'Slender pond insect with four transparent wings',
          imageAsset: 'assets/starter_images/u8a_1.jpg',
          iconName: 'star',
          hint: '9 letters: d _ a _ o _ f _ y',
        ),
        WordScrambleItem(
          targetWord: 'earthworm',
          clue: 'A soft, legless soil creature that helps keep garden earth healthy.',
          meaning: 'Long pink-brown worm living in soil',
          imageAsset: 'assets/starter_images/u8a_1.jpg',
          iconName: 'globe',
          hint: '9 letters: e _ r _ h _ o _ m',
        ),
        WordScrambleItem(
          targetWord: 'grasshopper',
          clue: 'A green field insect with strong back legs that can leap long distances.',
          meaning: 'Jumping green insect',
          imageAsset: 'assets/starter_images/u8a_1.jpg',
          iconName: 'bolt',
          hint: '11 letters: g _ a _ s _ o _ p _ r',
        ),
        WordScrambleItem(
          targetWord: 'ladybird',
          clue: 'A tiny round red beetle with black spots that is helpful in gardens.',
          meaning: 'Small spotted red beetle',
          imageAsset: 'assets/starter_images/u8a_1.jpg',
          iconName: 'star',
          hint: '8 letters: l _ d _ b _ r d',
        ),
        WordScrambleItem(
          targetWord: 'lizard',
          clue: 'A scaly reptile with four short legs and a long tail that basks in the sun.',
          meaning: 'Four-legged scaly reptile',
          imageAsset: 'assets/starter_images/u8a_2.jpg',
          iconName: 'globe',
          hint: '6 letters: l _ z _ r d',
        ),
        WordScrambleItem(
          targetWord: 'salamander',
          clue: 'A moist-skinned amphibian with a tail that looks a little like a lizard.',
          meaning: 'Tailed amphibian living near damp places',
          imageAsset: 'assets/starter_images/u8a_1.jpg',
          iconName: 'globe',
          hint: '10 letters: s _ l _ m _ n _ e r',
        ),
        WordScrambleItem(
          targetWord: 'shell',
          clue: 'The hard outer covering that protects a turtle\'s soft body.',
          meaning: 'Hard protective outer case on a turtle',
          imageAsset: 'assets/starter_images/u8a_2.jpg',
          iconName: 'shield',
          hint: '5 letters: s _ e _ l',
        ),
        WordScrambleItem(
          targetWord: 'venomous',
          clue: 'Describes a snake or spider that produces poison when it bites.',
          meaning: 'Capable of injecting poison with a bite or sting',
          imageAsset: 'assets/starter_images/u8a_2.jpg',
          iconName: 'warning',
          hint: '8 letters: v _ n _ m _ u s',
        ),
      ],
    ),

    // =========================================================================
    // UNIT 8B GAME SPECS (Games 1–4)
    // =========================================================================
    'game_8b_1': const SorterGameSpec(
      title: 'Beetle & Frog Life Cycle Sorter',
      subtitle: 'Unit 8B • PDF Pages 38–40 (Activities 1, 3, 4 & Look Box)',
      instructions:
          'Sort each word into Beetle Life Cycle, Frog Life Cycle, or Sequencing & Change Words.',
      completionTitle: 'Life Cycles Sorted!',
      completionSubtitle:
          'You sorted all 10 life-cycle stages and sequencing/change words!',
      categories: [
        SorterCategory(
          id: 'beetle',
          label: 'Beetle Life Cycle',
          colorHex: '#B45309',
          iconName: 'clock',
        ),
        SorterCategory(
          id: 'frog',
          label: 'Frog Life Cycle',
          colorHex: '#059669',
          iconName: 'globe',
        ),
        SorterCategory(
          id: 'seq',
          label: 'Sequencing & Change',
          colorHex: '#4F46E5',
          iconName: 'star',
        ),
      ],
      items: [
        SorterItem(
          text: 'larva',
          correctCategoryId: 'beetle',
          hint: 'Stage 2 of a beetle\'s life cycle (long and thin).',
        ),
        SorterItem(
          text: 'pupa',
          correctCategoryId: 'beetle',
          hint: 'Stage 3 of a beetle\'s life cycle (curls into a ball).',
        ),
        SorterItem(
          text: 'adult beetle',
          correctCategoryId: 'beetle',
          hint: 'Stage 4 (final stage) of a beetle\'s life cycle.',
        ),
        SorterItem(
          text: 'frogspawn',
          correctCategoryId: 'frog',
          hint: 'Stage 1 of a frog\'s life cycle (sticky eggs in water).',
        ),
        SorterItem(
          text: 'tadpole',
          correctCategoryId: 'frog',
          hint: 'Stage 2 of a frog\'s life cycle (only a head and tail).',
        ),
        SorterItem(
          text: 'tadpole with legs',
          correctCategoryId: 'frog',
          hint: 'Stage 3 of a frog\'s life cycle (grows two back legs).',
        ),
        SorterItem(
          text: 'froglet',
          correctCategoryId: 'frog',
          hint: 'Stage 4 of a frog\'s life cycle (four legs, leaves water).',
        ),
        SorterItem(
          text: 'first / after that / finally',
          spokenText: 'first, after that, finally',
          correctCategoryId: 'seq',
          hint: 'Sequencing words used to order stages of a process.',
        ),
        SorterItem(
          text: 'become',
          correctCategoryId: 'seq',
          hint: 'Verb of change: "The beetle larva becomes a pupa."',
        ),
        SorterItem(
          text: 'turn into / change into',
          spokenText: 'turn into, change into',
          correctCategoryId: 'seq',
          hint: 'Verbs of change showing one stage becomes the next.',
        ),
      ],
    ),
    'game_8b_2': const QuizDetectiveGameSpec(
      title: 'Life Cycle Stage Detective',
      subtitle: 'Unit 8B • PDF Pages 38–40 (Activities 1, 2B, 4B & 5A)',
      instructions:
          'Match the biology terms, beetle life-cycle stages, and frog life-cycle clues!',
      completionTitle: 'Life Cycle Detective!',
      completionSubtitle:
          'You solved all 10 beetle and frog life-cycle clues!',
      items: [
        QuizDetectiveItem(
          clueText: 'Activity 1.1 (Page 44): Match the word with its meaning.',
          question: 'What is "a picture which shows how something works"?',
          choices: ['text', 'diagram', 'stage', 'larva'],
          correctIndex: 1,
          explanation: 'Activity 1.1 (1–c): diagram = a picture which shows how something works.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 1.1 (Page 44): Match the word with its meaning.',
          question: 'What is "all the different parts of an animal\'s life from birth to death"?',
          choices: ['life cycle', 'stage', 'pupa', 'frogspawn'],
          correctIndex: 0,
          explanation: 'Activity 1.1 (2–a): life cycle = all parts of an animal\'s life from birth to death.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2B (Page 44): Beetle life cycle stages.',
          question: 'Which stage is "the baby insect that isn\'t really a beetle yet; it\'s long and thin"?',
          choices: ['egg', 'pupa', 'larva', 'adult beetle'],
          correctIndex: 2,
          explanation: 'Activity 2B (2–d): Larva is long and thin before turning into a pupa.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2B & 3B (Pages 44–45): Beetle life cycle stages.',
          question: 'In which stage does the insect curl into a ball, stop moving or eating, and slowly change into a beetle?',
          choices: ['eggs', 'larva', 'adult beetle', 'pupa'],
          correctIndex: 3,
          explanation: 'Activity 2B (3–b) & 3B: Inside the pupa, the insect slowly changes.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3A (Page 45): Sequencing words box.',
          question: 'Which word introduces the beginning stage, and which introduces the last stage?',
          choices: [
            'first (beginning) / finally (last)',
            'next (beginning) / then (last)',
            'after that (beginning) / first (last)',
            'finally (beginning) / next (last)',
          ],
          correctIndex: 0,
          explanation: 'Activity 3A: "first" introduces the beginning stage; "finally" introduces the last stage.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4A & 4B (Page 45): Frog life cycle.',
          question: 'How many stages are there in the frog\'s life cycle, and what is the first stage?',
          choices: [
            '4 stages; larva',
            '5 stages; frogspawn',
            '3 stages; tadpole',
            '6 stages; froglet',
          ],
          correctIndex: 1,
          explanation: 'Page 45: There are 5 stages, starting with frogspawn (a lot of frog\'s eggs stuck together).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 5A #3 & #8 (Page 46): Frog life cycle clues.',
          question: '"It is sticky and made from a lot of frog\'s eggs. The adult leaves it in the water so that the baby frogs can grow." Which stage is this?',
          choices: ['tadpole', 'froglet', 'frogspawn', 'adult frog'],
          correctIndex: 2,
          explanation: 'Activity 5A clues #3 and #8 describe frogspawn.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 5A #1 & #6 (Page 46): Frog life cycle clues.',
          question: '"The first stage after the frog comes from the egg. It doesn\'t have legs or a body yet (only a head and a tail)." Which stage is this?',
          choices: ['tadpole', 'tadpole with legs', 'froglet', 'frogspawn'],
          correctIndex: 0,
          explanation: 'Activity 5A clues #1 and #6 describe a tadpole.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 5A #5 & #10 (Page 46): Frog life cycle clues.',
          question: '"The back legs start to grow. Its tail gets smaller and it starts to change into a baby frog." Which stage is this?',
          choices: ['frogspawn', 'tadpole', 'adult frog', 'tadpole with legs'],
          correctIndex: 3,
          explanation: 'Activity 5A clues #5 and #10 describe a tadpole with legs.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 5A #4 & #9 (Page 46): Frog life cycle clues.',
          question: '"It is not a tadpole any more and looks like a small frog. It has four legs now and can leave the water for the first time."',
          choices: ['frogspawn', 'froglet', 'tadpole', 'pupa'],
          correctIndex: 1,
          explanation: 'Activity 5A clues #4 and #9 describe a froglet.',
        ),
      ],
    ),
    'game_8b_3': const SentenceBuilderGameSpec(
      title: 'Game 8B-3: Grammar Extension',
      subtitle: 'Unit 8B • Extension Practice',
      instructions:
          'Order the tiles or choose the accurate sequencing word and verb of change in brand-new natural life cycles!',
      completionTitle: 'Cycles & Sequencing Master!',
      completionSubtitle:
          'You mastered sequencing connectors and verbs of change!',
      items: [
        SentenceBuilderItem(
          prompt: 'Build the first stage of a butterfly\'s life cycle:',
          wordTiles: ['First,', 'a', 'female', 'butterfly', 'lays', 'tiny', 'eggs', 'on', 'leaves.'],
          answerSentence: 'First, a female butterfly lays tiny eggs on leaves.',
          explanation: 'Use "First," to introduce the opening stage of a natural cycle.',
        ),
        SentenceBuilderItem(
          prompt: 'Build a change sentence using "becomes":',
          wordTiles: ['Soon,', 'the', 'hungry', 'caterpillar', 'becomes', 'a', 'chrysalis.'],
          answerSentence: 'Soon, the hungry caterpillar becomes a chrysalis.',
          explanation: 'Singular subject "caterpillar" takes "becomes" (without "into").',
        ),
        SentenceBuilderItem(
          prompt: 'Build a plant growth sentence using "turns into":',
          wordTiles: ['After', 'two', 'weeks,', 'the', 'seedling', 'turns', 'into', 'a', 'tall', 'stem.'],
          answerSentence: 'After two weeks, the seedling turns into a tall stem.',
          explanation: 'Use "turns into" with singular subject "the seedling".',
        ),
        SentenceBuilderItem(
          prompt: 'Build a flower growth sentence using "change into":',
          wordTiles: ['In', 'spring,', 'green', 'flower', 'buds', 'change', 'into', 'bright', 'blossoms.'],
          answerSentence: 'In spring, green flower buds change into bright blossoms.',
          explanation: 'Plural subject "buds" takes "change into".',
        ),
        SentenceBuilderItem(
          prompt: 'Build the final stage of a river turtle\'s hatching cycle:',
          wordTiles: ['Finally,', 'the', 'baby', 'turtles', 'hatch', 'and', 'crawl', 'to', 'water.'],
          answerSentence: 'Finally, the baby turtles hatch and crawl to water.',
          explanation: 'Use "Finally," to introduce the last stage in the sequence.',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the grammatically accurate verb of change: "Inside its silk cocoon, a moth larva _______ an adult moth."',
          choiceOptions: [
            'becomes into',
            'turns into',
            'turn into',
            'changing into',
          ],
          correctChoiceIndex: 1,
          answerSentence: 'Inside its silk cocoon, a moth larva turns into an adult moth.',
          explanation: '"become" never takes "into"; singular "larva" takes "turns into".',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the logical sequence of connectors for a 4-step plant cycle:',
          choiceOptions: [
            'Finally → First → Next → Then',
            'First → Next → After that → Finally',
            'After that → Finally → First → Next',
            'Next → First → Finally → After that',
          ],
          correctChoiceIndex: 1,
          answerSentence: 'First → Next → After that → Finally',
          explanation: '"First" starts the process, "Next / After that" continue middle stages, and "Finally" ends it.',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the accurate plural verb of change: "As dragonflies grow, water nymphs _______ flying insects."',
          choiceOptions: [
            'changes into',
            'becomes',
            'change into',
            'turns',
          ],
          correctChoiceIndex: 2,
          answerSentence: 'As dragonflies grow, water nymphs change into flying insects.',
          explanation: 'Plural subject "water nymphs" takes "change into".',
        ),
      ],
    ),
    'game_8b_4': const WordScrambleGameSpec(
      title: 'Game 8B-4: Vocabulary Extension',
      subtitle: 'Unit 8B • Extension Practice',
      instructions:
          'Unscramble 8 brand-new plant and animal growth-cycle words!',
      completionTitle: 'Nature Cycles Champion!',
      completionSubtitle:
          'You unscrambled all 8 extended nature life-cycle words!',
      items: [
        WordScrambleItem(
          targetWord: 'blossom',
          clue: 'A delicate flower on a fruit tree that appears before the fruit grows.',
          meaning: 'Flower on a tree or bush',
          imageAsset: 'assets/starter_images/u8b_2.jpg',
          iconName: 'star',
          hint: '7 letters: b _ o _ s _ m',
        ),
        WordScrambleItem(
          targetWord: 'caterpillar',
          clue: 'The leafy-eating larva stage of a butterfly or moth.',
          meaning: 'Butterfly larva before the pupa stage',
          imageAsset: 'assets/starter_images/u8b_1.jpg',
          iconName: 'clock',
          hint: '11 letters: c _ t _ r _ i _ l _ r',
        ),
        WordScrambleItem(
          targetWord: 'cocoon',
          clue: 'A soft silk case that some moth larvae spin around themselves before changing.',
          meaning: 'Silky protective pupa case',
          imageAsset: 'assets/starter_images/u8b_1.jpg',
          iconName: 'clock',
          hint: '6 letters: c _ c _ o n',
        ),
        WordScrambleItem(
          targetWord: 'gills',
          clue: 'The breathing organs that fish and young tadpoles use underwater.',
          meaning: 'Underwater breathing organs',
          imageAsset: 'assets/starter_images/u8b_2.jpg',
          iconName: 'globe',
          hint: '5 letters: g _ l _ s',
        ),
        WordScrambleItem(
          targetWord: 'hatch',
          clue: 'Break open out of an egg when a baby bird, turtle, or insect is born.',
          meaning: 'Emerge from an egg',
          imageAsset: 'assets/starter_images/u8b_2.jpg',
          iconName: 'star',
          hint: '5 letters: h _ t _ h',
        ),
        WordScrambleItem(
          targetWord: 'petal',
          clue: 'One of the colourful leaf-like parts around the centre of a flower.',
          meaning: 'Coloured part of a flower head',
          imageAsset: 'assets/starter_images/u8b_2.jpg',
          iconName: 'star',
          hint: '5 letters: p _ t _ l',
        ),
        WordScrambleItem(
          targetWord: 'seedling',
          clue: 'A very young plant with tiny leaves that has just grown from a seed.',
          meaning: 'Young plant grown from a seed',
          imageAsset: 'assets/starter_images/unit8b_cover.jpg',
          iconName: 'globe',
          hint: '8 letters: s _ e _ l _ n g',
        ),
        WordScrambleItem(
          targetWord: 'sprout',
          clue: 'Begin to grow shoots and small green leaves from a seed in damp soil.',
          meaning: 'Start growing from a seed',
          imageAsset: 'assets/starter_images/unit8b_cover.jpg',
          iconName: 'check',
          hint: '6 letters: s _ r _ u t',
        ),
      ],
    ),
  },
  readAlongPassages: [
    // =========================================================================
    // UNIT 6 READ-ALONG PASSAGES (Page 31, Activity 2)
    // =========================================================================
    ReadAlongPassageModel(
      id: 'read_6_email_1',
      unitId: '6',
      title: 'Unit 6 Reading 1: Richard\'s Email — Part 1 (Page 31)',
      characterName: 'Richard',
      passageText:
          'Dear mum and dad, sorry for not writing this email after we got back last week! '
          'Vicki and I are both very busy. But we miss you guys so much! '
          'Tim and Lynn keep talking about you all the time. '
          'The kids had a wonderful holiday with you in England and enjoyed their time in London with their uncle a lot.',
      maxPoints: 10,
    ),
    ReadAlongPassageModel(
      id: 'read_6_email_2',
      unitId: '6',
      title: 'Unit 6 Reading 2: Richard\'s Email — Part 2 (Page 31)',
      characterName: 'Richard',
      passageText:
          'Yesterday was Vicki\'s birthday and we went out for a nice dinner. '
          'Vicki always cooks delicious food at home for any of our birthdays, '
          'but I didn\'t want her to do it on her own birthday yesterday. '
          'We usually go to our same favourite restaurant, but last night we didn\'t eat there. '
          'We went to a new Italian restaurant in town and the food was delicious. '
          'Tim and Lynn will be back to school soon. They are very excited to start their new school year.',
      maxPoints: 10,
    ),

    // =========================================================================
    // UNIT 7A READ-ALONG PASSAGES (Page 37, Activity 5)
    // =========================================================================
    ReadAlongPassageModel(
      id: 'read_7a_deserts_1',
      unitId: '7A',
      title: 'Unit 7A Reading 1: Antarctica vs The Sahara — Climate & Wildlife (Page 37)',
      characterName: 'Geography Article',
      passageText:
          'The Antarctic desert and the Sahara desert are drier than other types of land with barely any precipitation every year. '
          'While the cold desert, Antarctica, is covered by a huge sheet of ice with temperatures between minus ten and minus sixty degrees, '
          'the Sahara has a hotter temperature around forty to forty-seven degrees, making it one of the hottest deserts. '
          'Only two percent of Antarctica isn\'t fully covered by ice, and that is where seals, penguins, and other birds live. '
          'In contrast, the Sahara is full of sand, but it has more types of plants and animals such as snakes, lizards, cheetahs, camels, and date palms.',
      maxPoints: 10,
    ),
    ReadAlongPassageModel(
      id: 'read_7a_deserts_2',
      unitId: '7A',
      title: 'Unit 7A Reading 2: Antarctica vs The Sahara — People & Energy (Page 37)',
      characterName: 'Geography Article',
      passageText:
          'Although the Sahara is hotter, it has a population of approximately two point five million people; '
          'whereas Antarctica\'s population is smaller than five thousand, and they are mostly researchers. '
          'Despite the terrible conditions, these two deserts are more important than we think. '
          'Antarctica\'s ice sheet stores a larger amount of freshwater than other places on earth, '
          'and the deserts could provide more solar energy from the sun, which could be used for clean energy.',
      maxPoints: 10,
    ),

    // =========================================================================
    // UNIT 7B READ-ALONG PASSAGES (Page 39, Activity 4A)
    // =========================================================================
    ReadAlongPassageModel(
      id: 'read_7b_bears_1',
      unitId: '7B',
      title: 'Unit 7B Reading 1: Brown Bears & Pandas (Page 39)',
      characterName: 'Radio Programme',
      passageText:
          'Brown bears or grizzlies are from Europe, Asia or North America. '
          'They are heavier than pandas but lighter than polar bears. '
          'They are more dangerous than pandas when it comes to protecting their cubs. '
          'Pandas are from China and they are the most adorable. '
          'However, don\'t let their cuteness deceive you because they are still dangerous, '
          'and you won\'t know when they will attack you. '
          'If we talk about speed, pandas are the slowest, and grizzlies are the fastest.',
      maxPoints: 10,
    ),
    ReadAlongPassageModel(
      id: 'read_7b_bears_2',
      unitId: '7B',
      title: 'Unit 7B Reading 2: Polar Bears (Page 39)',
      characterName: 'Radio Programme',
      passageText:
          'Polar bears live in places that are very cold such as Russia, Alaska, Canada, Greenland and Norway. '
          'They are the most dangerous and the scariest when they are hungry. '
          'They also have the biggest feet compared to the other bears. '
          'Since they need to protect themselves from the cold weather, '
          'their fur is fluffier than brown bears and pandas.',
      maxPoints: 10,
    ),

    // =========================================================================
    // UNIT 8A READ-ALONG PASSAGES (Pages 42–43, Activities 3 & 6)
    // =========================================================================
    ReadAlongPassageModel(
      id: 'read_8a_animals_1',
      unitId: '8A',
      title: 'Unit 8A Reading 1: Insects, Amphibians & Reptiles (Pages 41–42)',
      characterName: 'Animal Facts',
      passageText:
          'Beetles are insects. They are black and fat. '
          'Butterflies are pretty and colourful insects, while mosquitoes are small and dangerous. '
          'Frogs and toads are amphibians. Frogs are wet and green and can jump. '
          'Crocodiles, turtles, snakes, and geckos are reptiles. '
          'Crocodiles have big teeth, and geckos are common in our houses and eat mosquitoes.',
      maxPoints: 10,
    ),
    ReadAlongPassageModel(
      id: 'read_8a_dialogue_2',
      unitId: '8A',
      title: 'Unit 8A Reading 2: Guess the Animal Dialogue (Page 43)',
      characterName: 'Pair Guessing Game',
      passageText:
          'Is it an insect? No, it isn\'t. '
          'Does it live in the water? Yes, it does. '
          'Is it round? No, it isn\'t. '
          'Can it swim? Yes, it can. '
          'Is it dangerous? Yes, it is. '
          'Is it a crocodile? Yes, it is.',
      maxPoints: 10,
    ),

    // =========================================================================
    // UNIT 8B READ-ALONG PASSAGES (Pages 45–46, Activities 3B & 5B)
    // =========================================================================
    ReadAlongPassageModel(
      id: 'read_8b_beetle_1',
      unitId: '8B',
      title: 'Unit 8B Reading 1: The Life Cycle of a Beetle (Page 45)',
      characterName: 'Kosal\'s Biology Text',
      passageText:
          'There are four stages in the life cycle of a beetle. '
          'First, an adult beetle produces eggs. '
          'Then, the insect is born but it isn\'t a beetle yet, it\'s called a larva. '
          'It looks nothing like a beetle. It\'s long and thin and it\'s hard to see the head or the legs. '
          'After that, the larva curls into a ball and doesn\'t move or eat. This is called a pupa. '
          'Inside the pupa, the insect slowly changes. '
          'Finally, when it finishes changing, the adult beetle comes out of the pupa. '
          'This adult produces more eggs and the cycle starts again.',
      maxPoints: 10,
    ),
    ReadAlongPassageModel(
      id: 'read_8b_frog_2',
      unitId: '8B',
      title: 'Unit 8B Reading 2: The Life Cycle of a Frog (Pages 45–46)',
      characterName: 'Biology Summary',
      passageText:
          'There are five stages in the life cycle of a frog. '
          'First, the adult frog produces frogspawn, a lot of eggs stuck together in the water. '
          'Next, a tadpole comes out of the egg with only a head and a tail. '
          'Then, it grows two back legs and becomes a tadpole with legs. '
          'After that, the tadpole with legs changes into a froglet with four legs and leaves the water. '
          'Finally, the froglet turns into an adult frog and the life cycle starts again.',
      maxPoints: 10,
    ),
  ],
  unitTests: [
    // =========================================================================
    // UNIT 6 — TEST 1
    // =========================================================================
    UnitTestModel(
      id: 'test_unit_6_1',
      unitId: '6',
      title: 'Unit 6 — Test 1',
      description:
          'Covers Unit 6 textbook pages (Pages 31–34): Question forms, Present vs Past Simple (Richard\'s email), traffic & public signs (must/mustn\'t), modals (should/can/must), pagoda map directions, and Wat Phnom tour guide advice.',
      accessCode: '6011',
      grammarQuestions: [
        TestQuestionItem(
          id: 'g_6_1_1',
          prompt: '1. Complete Unit 6 Activity 1A: Which question matches the answer "I wake up at 6:00 am everyday."?',
          options: [
            'What time do you wake up everyday?',
            'Where do you wake up?',
            'What did you wake up?',
            'When are you waking up?',
          ],
          correctAnswer: 'What time do you wake up everyday?',
          correctIndex: 0,
          explanation: 'Page 31 Activity 1A: "What time do you wake up everyday?"',
        ),
        TestQuestionItem(
          id: 'g_6_1_2',
          prompt: '2. Complete Richard\'s email (Page 31): "Sorry for not writing this email after we _______ back last week!"',
          options: ['get', 'got', 'getting', 'gets'],
          correctAnswer: 'got',
          correctIndex: 1,
          explanation: 'Page 31 Activity 2: "last week" requires past simple "got".',
        ),
        TestQuestionItem(
          id: 'g_6_1_3',
          prompt: '3. Complete Richard\'s email (Page 31): "Tim and Lynn _______ talking about you all the time."',
          options: ['kept', 'keeping', 'keep', 'keeps'],
          correctAnswer: 'keep',
          correctIndex: 2,
          explanation: '"Tim and Lynn" (plural) + "all the time" takes present simple "keep".',
        ),
        TestQuestionItem(
          id: 'g_6_1_4',
          prompt: '4. Complete Richard\'s email (Page 31): "Vicki always _______ delicious food at home for any of our birthdays."',
          options: ['cooked', 'cook', 'cooking', 'cooks'],
          correctAnswer: 'cooks',
          correctIndex: 3,
          explanation: '"Vicki" (3rd person singular) + "always" -> present simple "cooks".',
        ),
        TestQuestionItem(
          id: 'g_6_1_5',
          prompt: '5. Complete Richard\'s email (Page 31): "We usually go to our favourite restaurant, but last night we _______ there."',
          options: ['don\'t eat', 'didn\'t eat', 'not ate', 'doesn\'t eat'],
          correctAnswer: 'didn\'t eat',
          correctIndex: 1,
          explanation: '"last night" takes past simple negative: "didn\'t eat".',
        ),
        TestQuestionItem(
          id: 'g_6_1_6',
          prompt: '6. Complete Richard\'s email (Page 31): "Tim and Lynn _______ back to school soon."',
          options: ['will be', 'was', 'were', 'did be'],
          correctAnswer: 'will be',
          correctIndex: 0,
          explanation: 'Page 31 Activity 2: "Tim and Lynn will be back to school soon."',
        ),
        TestQuestionItem(
          id: 'g_6_1_7',
          prompt: '7. Unit 6 Activity 3B Example: A crossed-out left-turn arrow sign means "You _______ turn left."',
          options: ['must', 'should', 'mustn\'t', 'can'],
          correctAnswer: 'mustn\'t',
          correctIndex: 2,
          explanation: 'Page 32 Activity 3B Example: "You mustn\'t turn left."',
        ),
        TestQuestionItem(
          id: 'g_6_1_8',
          prompt: '8. Unit 6 Activity 4 #1: In Cambodia, when we meet people who are older than us, we _______ greet them properly.',
          options: ['shouldn\'t', 'mustn\'t', 'can\'t', 'should'],
          correctAnswer: 'should',
          correctIndex: 3,
          explanation: 'Page 32 Activity 4 #1: "we should greet them properly."',
        ),
        TestQuestionItem(
          id: 'g_6_1_9',
          prompt: '9. Unit 6 Activity 4 #2: Food is not allowed in class. Nita _______ bring any cookies to class tomorrow.',
          options: ['can\'t', 'can', 'must', 'should'],
          correctAnswer: 'can\'t',
          correctIndex: 0,
          explanation: 'Page 32 Activity 4 #2: "Nita can\'t bring any cookies to class tomorrow."',
        ),
        TestQuestionItem(
          id: 'g_6_1_10',
          prompt: '10. Unit 6 Activity 4 #7: You _______ cross the road when the traffic light is red.',
          options: ['should', 'mustn\'t', 'can', 'must'],
          correctAnswer: 'mustn\'t',
          correctIndex: 1,
          explanation: 'Page 32 Activity 4 #7: "You mustn\'t cross the road when the traffic light is red."',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'v_6_1_1',
          prompt: '1. On the Page 32 sign showing a finger over lips, what must you NOT make?',
          options: ['noise', 'notes', 'soup', 'dinner'],
          correctAnswer: 'noise',
          correctIndex: 0,
          explanation: 'Page 32 Example: "You must not make noise."',
        ),
        TestQuestionItem(
          id: 'v_6_1_2',
          prompt: '2. What does the red "KEEP OUT" sign on Page 32 mean?',
          options: [
            'You must turn left.',
            'You mustn\'t enter.',
            'You should bring dogs.',
            'You can eat and drink.',
          ],
          correctAnswer: 'You mustn\'t enter.',
          correctIndex: 1,
          explanation: 'KEEP OUT warns people that they must not enter.',
        ),
        TestQuestionItem(
          id: 'v_6_1_3',
          prompt: '3. According to Unit 6 Activity 4 #5, what must foreigners show to check in at any hotel?',
          options: ['umbrellas', 'raincoats', 'passports', 'cookies'],
          correctAnswer: 'passports',
          correctIndex: 2,
          explanation: 'Page 32 Activity 4 #5: "foreigners must show their passports."',
        ),
        TestQuestionItem(
          id: 'v_6_1_4',
          prompt: '4. Sophal always has _______, so he shouldn\'t eat too much ice cream.',
          options: ['free time', 'beef soup', 'a raincoat', 'toothache'],
          correctAnswer: 'toothache',
          correctIndex: 3,
          explanation: 'Page 32 Activity 4 #4: "Sophal always has toothache."',
        ),
        TestQuestionItem(
          id: 'v_6_1_5',
          prompt: '5. On the Page 33 map, where are "You" standing at the start of Activity 5A?',
          options: ['Pagoda', 'cinema', 'bank', 'hospital'],
          correctAnswer: 'Pagoda',
          correctIndex: 0,
          explanation: 'Page 33 Activity 5A: "You are at a pagoda."',
        ),
        TestQuestionItem(
          id: 'v_6_1_6',
          prompt: '6. On the Page 33 map, which building sits between the cinema and the post office?',
          options: ['night market', 'railway station', 'hospital', 'supermarket'],
          correctAnswer: 'railway station',
          correctIndex: 1,
          explanation: 'Top row of the map: cinema — railway station — post office.',
        ),
        TestQuestionItem(
          id: 'v_6_1_7',
          prompt: '7. On the Page 33 map, which place is directly across the road in front of the Pagoda?',
          options: ['bank', 'post office', 'swimming pool', 'supermarket'],
          correctAnswer: 'swimming pool',
          correctIndex: 2,
          explanation: 'On the map, the swimming pool is directly north across the street from the Pagoda.',
        ),
        TestQuestionItem(
          id: 'v_6_1_8',
          prompt: '8. What should a Wat Phnom tour guide tell visitors to bring in the rainy season (Page 34)?',
          options: [
            'a skateboard',
            'ice cream',
            'beef soup',
            'a raincoat or an umbrella',
          ],
          correctAnswer: 'a raincoat or an umbrella',
          correctIndex: 3,
          explanation: 'Page 34 Activity 6A Example: "You should bring a raincoat or an umbrella with you."',
        ),
        TestQuestionItem(
          id: 'v_6_1_9',
          prompt: '9. In Richard\'s email (Page 31), what kind of new restaurant did they go to for Vicki\'s birthday?',
          options: ['Italian restaurant', 'French bakery', 'Chinese café', 'Korean BBQ'],
          correctAnswer: 'Italian restaurant',
          correctIndex: 0,
          explanation: 'Page 31 Activity 2: "We went to a new Italian restaurant in town..."',
        ),
        TestQuestionItem(
          id: 'v_6_1_10',
          prompt: '10. In Unit 6 Activity 1A, what is "my mum\'s favourite food"?',
          options: ['ice cream', 'beef soup', 'cookies', 'fish amok'],
          correctAnswer: 'beef soup',
          correctIndex: 1,
          explanation: 'Page 31 Activity 1A: "MY MUM\'S FAVOURITE FOOD IS BEEF SOUP."',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'p_6_1_1',
          word: 'umbrella',
          phoneticHint: '3 syllables: um-BREL-la',
          imagePaths: ['assets/starter_images/u6_1.jpg'],
        ),
        VocabWord(
          id: 'p_6_1_2',
          word: 'passport',
          phoneticHint: '2 syllables: PASS-port',
          imagePaths: ['assets/starter_images/u6_2.jpg'],
        ),
        VocabWord(
          id: 'p_6_1_3',
          word: 'museum',
          phoneticHint: '3 syllables: mu-SE-um',
          imagePaths: ['assets/starter_images/u6_1.jpg'],
        ),
        VocabWord(
          id: 'p_6_1_4',
          word: 'roundabout',
          phoneticHint: '3 syllables: ROUND-a-bout',
          imagePaths: ['assets/starter_images/u6_1.jpg'],
        ),
        VocabWord(
          id: 'p_6_1_5',
          word: 'toothache',
          phoneticHint: '2 syllables: TOOTH-ache',
          imagePaths: ['assets/starter_images/u6_2.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 6 — TEST 2
    // =========================================================================
    UnitTestModel(
      id: 'test_unit_6_2',
      unitId: '6',
      title: 'Unit 6 — Test 2',
      description:
          'Extension test for Unit 6 (Review of Units 1–5): Present vs Past Simple, indirect & direct questions, modals (must/mustn\'t/should/can/don\'t have to) in fresh contexts, and review vocabulary.',
      accessCode: '6021',
      grammarQuestions: [
        TestQuestionItem(
          id: 'g_6_2_1',
          prompt: '1. Choose the question that matches the answer: "We waited at the bus station for forty minutes."',
          options: [
            'How long did you wait at the bus station?',
            'How long were you wait at the bus station?',
            'Where did you waited for forty minutes?',
            'How much did you wait at the bus station?',
          ],
          correctAnswer: 'How long did you wait at the bus station?',
          correctIndex: 0,
          explanation:
              'Questions about duration in the past use "How long + did + subject + base verb?".',
        ),
        TestQuestionItem(
          id: 'g_6_2_2',
          prompt: '2. My sister usually _______ breakfast at 6:30, but this morning she _______ late and only grabbed a banana.',
          options: [
            'eats / woke up',
            'ate / wakes up',
            'eats / wakes up',
            'eat / woke up',
          ],
          correctAnswer: 'eats / woke up',
          correctIndex: 0,
          explanation:
              '"usually" signals Present Simple 3rd person ("eats"); "this morning ... grabbed" signals Past Simple ("woke up").',
        ),
        TestQuestionItem(
          id: 'g_6_2_3',
          prompt: '3. Which sentence uses "mustn\'t" and "don\'t have to" ACCURATELY?',
          options: [
            'Swimmers don\'t have to run near the wet pool edge because it is slippery.',
            'Our school gives free water, so you mustn\'t bring your own bottle if you forget.',
            'You mustn\'t park in front of the hospital gate, and on Sundays you don\'t have to pay for parking.',
            'Students mustn\'t to wear sandals during chemistry lab.',
          ],
          correctAnswer: 'You mustn\'t park in front of the hospital gate, and on Sundays you don\'t have to pay for parking.',
          correctIndex: 2,
          explanation:
              '"mustn\'t" = forbidden (blocking a hospital gate); "don\'t have to" = not necessary (free parking on Sundays).',
        ),
        TestQuestionItem(
          id: 'g_6_2_4',
          prompt: '4. "Excuse me, could you tell me how _______ to the night market from this roundabout?"',
          options: [
            'do I get',
            'I get',
            'getting',
            'to getting',
          ],
          correctAnswer: 'I get',
          correctIndex: 1,
          explanation:
              'Indirect questions use statement word order ("how I get") without "do".',
        ),
        TestQuestionItem(
          id: 'g_6_2_5',
          prompt: '5. "Why _______ Sokha at football practice yesterday?" — "She _______ to Phnom Penh with her family."',
          options: [
            'didn\'t / drove',
            'wasn\'t / drove',
            'wasn\'t / drived',
            'weren\'t / drove',
          ],
          correctAnswer: 'wasn\'t / drove',
          correctIndex: 1,
          explanation:
              'Singular subject Sokha + place uses "wasn\'t"; Past Simple of "drive" is "drove".',
        ),
        TestQuestionItem(
          id: 'g_6_2_6',
          prompt: '6. When riding on a public ferry, you _______ wear a life jacket if the crew tells you to, and you _______ lean over the side rail.',
          options: [
            'shouldn\'t / must',
            'must / shouldn\'t',
            'can\'t / should',
            'don\'t have to / can',
          ],
          correctAnswer: 'must / shouldn\'t',
          correctIndex: 1,
          explanation:
              'Following crew safety instructions is an obligation ("must"); leaning over the rail is unsafe advice ("shouldn\'t").',
        ),
        TestQuestionItem(
          id: 'g_6_2_7',
          prompt: '7. "Can your uncle repair broken bicycles?" — "Yes, he _______, and he also _______ a small repair shop last year."',
          options: [
            'can / opened',
            'does / opens',
            'can / open',
            'is / opened',
          ],
          correctAnswer: 'can / opened',
          correctIndex: 0,
          explanation:
              'Short answer to "Can he...?" is "Yes, he can"; "last year" takes Past Simple "opened".',
        ),
        TestQuestionItem(
          id: 'g_6_2_8',
          prompt: '8. Which regular Past Simple verb ends with the /t/ sound when spoken aloud?',
          options: ['decided', 'stayed', 'helped', 'invited'],
          correctAnswer: 'helped',
          correctIndex: 2,
          explanation:
              '"help" ends with a voiceless /p/ sound, so "-ed" is pronounced /t/.',
        ),
        TestQuestionItem(
          id: 'g_6_2_9',
          prompt: '9. Spot the grammar mistake: "Do you mind to speak more slowly so our exchange students can take notes?"',
          options: [
            'Change "to speak" to "speaking"',
            'Change "can take" to "can taking"',
            'Change "Do you mind" to "Are you mind"',
            'No mistake',
          ],
          correctAnswer: 'Change "to speak" to "speaking"',
          correctIndex: 0,
          explanation:
              '"Do you mind...?" is always followed by a gerund (-ing form): "Do you mind speaking...".',
        ),
        TestQuestionItem(
          id: 'g_6_2_10',
          prompt: '10. Choose the Unit 6 review sentence about free time that is 100% grammatically CORRECT:',
          options: [
            'Should we leaves our muddy shoes outside the pagoda door?',
            'Vannak enjoys reading history magazines in his free time.',
            'Did your cousins bought any souvenirs at the riverside market?',
            'Nary doesn\'t can swim across the wide river yet.',
          ],
          correctAnswer: 'Vannak enjoys reading history magazines in his free time.',
          correctIndex: 1,
          explanation:
              'After "enjoy", use verb + -ing ("enjoys reading") with 3rd-person singular "-s".',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'v_6_2_1',
          prompt: '1. Dark clouds are gathering and the wind is getting stronger, so pack a _______ before cycling to school.',
          options: ['passport', 'raincoat', 'toothache', 'menu'],
          correctAnswer: 'raincoat',
          correctIndex: 1,
          explanation:
              'A "raincoat" (Unit 6) keeps you dry when it rains during a bike ride.',
        ),
        TestQuestionItem(
          id: 'v_6_2_2',
          prompt: '2. Before boarding an international flight, every traveller must show a valid _______ at the check-in desk.',
          options: ['umbrella', 'raincoat', 'passport', 'receipt'],
          correctAnswer: 'passport',
          correctIndex: 2,
          explanation:
              'A "passport" (Unit 6) is an official government document for travelling and hotel check-in.',
        ),
        TestQuestionItem(
          id: 'v_6_2_3',
          prompt: '3. After eating too many sweet candies without brushing his teeth, little Dara complained of a bad _______.',
          options: ['toothache', 'custom', 'departure', 'forecast'],
          correctAnswer: 'toothache',
          correctIndex: 0,
          explanation:
              '"toothache" (Unit 6) is pain inside a tooth.',
        ),
        TestQuestionItem(
          id: 'v_6_2_4',
          prompt: '4. Leaving shoes by the doorway before entering a Cambodian home is an old and respectful _______.',
          options: ['cinema', 'roundabout', 'custom', 'platform'],
          correctAnswer: 'custom',
          correctIndex: 2,
          explanation:
              'A "custom" (Unit 5/6) is a traditional way of behaving in a society.',
        ),
        TestQuestionItem(
          id: 'v_6_2_5',
          prompt: '5. To celebrate our parents\' anniversary, we reserved a quiet table at a cosy family _______ overlooking the river.',
          options: ['hospital', 'restaurant', 'post office', 'railway station'],
          correctAnswer: 'restaurant',
          correctIndex: 1,
          explanation:
              'A "restaurant" (Unit 6) is a place where meals are prepared and served to guests.',
        ),
        TestQuestionItem(
          id: 'v_6_2_6',
          prompt: '6. Our class bought popcorn and sat in the third row of the _______ to watch a documentary film.',
          options: ['pharmacy', 'cinema', 'pagoda', 'hospital'],
          correctAnswer: 'cinema',
          correctIndex: 1,
          explanation:
              'A "cinema" (Unit 6) is a theatre where films are shown.',
        ),
        TestQuestionItem(
          id: 'v_6_2_7',
          prompt: '7. Because the narrow street in front of the market is _______ only, cars cannot drive down it in the opposite direction.',
          options: ['keep out', 'one way', 'free time', 'turn left'],
          correctAnswer: 'one way',
          correctIndex: 1,
          explanation:
              '"one way" (Unit 6) means traffic may travel in only a single direction.',
        ),
        TestQuestionItem(
          id: 'v_6_2_8',
          prompt: '8. When the traffic light turns green, pedestrians should still look both ways before stepping onto the _______.',
          options: ['crossing', 'raincoat', 'toothache', 'calendar'],
          correctAnswer: 'crossing',
          correctIndex: 0,
          explanation:
              'A "crossing" (Unit 3/6) is the marked place on a road where pedestrians cross safely.',
        ),
        TestQuestionItem(
          id: 'v_6_2_9',
          prompt: '9. Let\'s check tomorrow\'s weather _______ on the radio before deciding whether to visit the outdoor waterfall.',
          options: ['manners', 'forecast', 'discount', 'platform'],
          correctAnswer: 'forecast',
          correctIndex: 1,
          explanation:
              'A weather "forecast" predicts upcoming rain, wind, or sunshine.',
        ),
        TestQuestionItem(
          id: 'v_6_2_10',
          prompt: '10. Students with a valid school ID card receive a twenty percent _______ on museum entry tickets.',
          options: ['arrival', 'discount', 'calendar', 'custom'],
          correctAnswer: 'discount',
          correctIndex: 1,
          explanation:
              'A "discount" is a reduction in the usual price of a ticket or item.',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'p_6_2_1',
          word: 'raincoat',
          phoneticHint: '2 syllables: RAIN-coat',
          imagePaths: ['assets/starter_images/u6_1.jpg'],
        ),
        VocabWord(
          id: 'p_6_2_2',
          word: 'restaurant',
          phoneticHint: '2–3 syllables: RES-tau-rant',
          imagePaths: ['assets/starter_images/u6_2.jpg'],
        ),
        VocabWord(
          id: 'p_6_2_3',
          word: 'custom',
          phoneticHint: '2 syllables: CUS-tom',
          imagePaths: ['assets/starter_images/u6_2.jpg'],
        ),
        VocabWord(
          id: 'p_6_2_4',
          word: 'cinema',
          phoneticHint: '3 syllables: CIN-e-ma',
          imagePaths: ['assets/starter_images/u6_1.jpg'],
        ),
        VocabWord(
          id: 'p_6_2_5',
          word: 'hospital',
          phoneticHint: '3 syllables: HOS-pi-tal',
          imagePaths: ['assets/starter_images/unit6_cover.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 7 — TEST 1
    // =========================================================================
    UnitTestModel(
      id: 'test_unit_7_1',
      unitId: '7',
      title: 'Unit 7 — Test 1',
      description:
          'Covers Unit 7A & 7B textbook pages (Pages 35–40): Natural places, comparative & superlative adjectives, Antarctica vs The Sahara, wild & cute animals, and Three Types of Bears.',
      accessCode: '7011',
      grammarQuestions: [
        TestQuestionItem(
          id: 'g_7_1_1',
          prompt: '1. Complete Unit 7A Activity 3A Example: What is the comparative form of "dry"?',
          options: ['drier', 'more dry', 'dryest', 'dryer more'],
          correctAnswer: 'drier',
          correctIndex: 0,
          explanation: 'Page 36 Activity 3A Example: dry → drier.',
        ),
        TestQuestionItem(
          id: 'g_7_1_2',
          prompt: '2. Complete Unit 7A Activity 3A #4: Choose the comparative form of "salty" in "The Atlantic Ocean is _______ than the Pacific Ocean."',
          options: ['more salty', 'saltyer', 'saltiest', 'saltier'],
          correctAnswer: 'saltier',
          correctIndex: 3,
          explanation: 'Page 36 Activity 3A #4: salty → saltier.',
        ),
        TestQuestionItem(
          id: 'g_7_1_3',
          prompt: '3. Complete Unit 7A Activity 5: "The Antarctic desert and the Sahara desert _______ other types of land."',
          options: [
            'is drier than',
            'are more dry',
            'be drier than',
            'are drier than',
          ],
          correctAnswer: 'are drier than',
          correctIndex: 3,
          explanation: 'Page 37 Activity 5 Example: "are drier than".',
        ),
        TestQuestionItem(
          id: 'g_7_1_4',
          prompt: '4. Complete Unit 7A Activity 5: "These areas are also more difficult and _______ to live in."',
          options: ['more dangerous', 'dangerouser', 'most dangerous', 'dangerousest'],
          correctAnswer: 'more dangerous',
          correctIndex: 0,
          explanation: 'Page 37 Activity 5: "more difficult and more dangerous".',
        ),
        TestQuestionItem(
          id: 'g_7_1_5',
          prompt: '5. Complete Unit 7A Activity 5: "Antarctica\'s ice sheet stores a _______ amount of freshwater than other places on earth."',
          options: ['more large', 'larger', 'largest', 'large'],
          correctAnswer: 'larger',
          correctIndex: 1,
          explanation: 'Page 37 Activity 5: "a larger amount of freshwater than...".',
        ),
        TestQuestionItem(
          id: 'g_7_1_6',
          prompt: '6. Complete Unit 7B Activity 3A Example: "A rabbit is _______ animal."',
          options: ['the fluffiest', 'fluffier', 'the most fluffy', 'fluffy'],
          correctAnswer: 'the fluffiest',
          correctIndex: 0,
          explanation: 'Page 39 Activity 3A: "A rabbit is the fluffiest animal."',
        ),
        TestQuestionItem(
          id: 'g_7_1_7',
          prompt: '7. Complete Unit 7B Activity 4A: "Brown bears are _______ than pandas, but _______ than polar bears."',
          options: [
            'lighter / heavier',
            'heaviest / lightest',
            'more heavy / more light',
            'heavier / lighter',
          ],
          correctAnswer: 'heavier / lighter',
          correctIndex: 3,
          explanation: 'Page 39: "They are heavier than pandas but lighter than polar bears."',
        ),
        TestQuestionItem(
          id: 'g_7_1_8',
          prompt: '8. Complete Unit 7B Activity 4A: "If we talk about speed, pandas are the _______, and grizzlies are the _______."',
          options: [
            'fastest / slowest',
            'slowest / fastest',
            'slower / faster',
            'most slow / most fast',
          ],
          correctAnswer: 'slowest / fastest',
          correctIndex: 1,
          explanation: 'Page 39: "pandas are the slowest, and grizzlies are the fastest."',
        ),
        TestQuestionItem(
          id: 'g_7_1_9',
          prompt: '9. Complete Unit 7B Activity 4A: "Polar bears have the _______ feet compared to the other bears."',
          options: ['bigger', 'most big', 'biggest', 'more big'],
          correctAnswer: 'biggest',
          correctIndex: 2,
          explanation: 'Page 39–40: "They also have the biggest feet compared to the other bears."',
        ),
        TestQuestionItem(
          id: 'g_7_1_10',
          prompt: '10. Complete Unit 7B Activity 5A: "Hamsters are _______ than rabbits, but hippopotamuses are the _______."',
          options: [
            'lighter / heaviest',
            'lightest / heavier',
            'more light / most heavy',
            'light / heavy',
          ],
          correctAnswer: 'lighter / heaviest',
          correctIndex: 0,
          explanation: 'Page 40 Activity 5A: "Hamsters are lighter than rabbits, but hippopotamuses are the heaviest."',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'v_7_1_1',
          prompt: '1. In Unit 7A Activity 1A Photo 9, what natural place erupts with red hot lava?',
          options: ['waterfall', 'volcano', 'river', 'mountain'],
          correctAnswer: 'volcano',
          correctIndex: 1,
          explanation: 'Page 35 Photo 9 shows a volcano.',
        ),
        TestQuestionItem(
          id: 'v_7_1_2',
          prompt: '2. Which raised green landform in Unit 7A Photo 2 is smaller than a mountain?',
          options: ['ocean', 'lake', 'forest', 'hill'],
          correctAnswer: 'hill',
          correctIndex: 3,
          explanation: 'Page 35 Photo 2 shows a hill.',
        ),
        TestQuestionItem(
          id: 'v_7_1_3',
          prompt: '3. In Unit 7A Activity 5 (Page 37), what does "precipitation" mean?',
          options: [
            'wind and sunshine',
            'snow or rain, etc.',
            'sand dunes',
            'clean solar power',
          ],
          correctAnswer: 'snow or rain, etc.',
          correctIndex: 1,
          explanation: 'Page 37 Activity 5: "barely any precipitation (snow or rain, etc.) every year."',
        ),
        TestQuestionItem(
          id: 'v_7_1_4',
          prompt: '4. Which animals live on the 2% of Antarctica that isn\'t fully covered by ice?',
          options: [
            'snakes and lizards',
            'cheetahs and camels',
            'seals, penguins, and other birds',
            'hippopotamuses and rabbits',
          ],
          correctAnswer: 'seals, penguins, and other birds',
          correctIndex: 2,
          explanation: 'Page 37: "that is where seals, penguins, and other birds live."',
        ),
        TestQuestionItem(
          id: 'v_7_1_5',
          prompt: '5. What clean energy could the Sahara and Antarctica provide from the sun (Page 37)?',
          options: ['freshwater', 'solar energy', 'lava power', 'ice sheets'],
          correctAnswer: 'solar energy',
          correctIndex: 1,
          explanation: 'Page 37: "and the deserts could provide more solar energy (from the sun)..."',
        ),
        TestQuestionItem(
          id: 'v_7_1_6',
          prompt: '6. Which animal in Unit 7B Activity 1A is small, has front claws, and has a stinging tail?',
          options: ['alligator', 'scorpion', 'hippopotamus', 'rabbit'],
          correctAnswer: 'scorpion',
          correctIndex: 1,
          explanation: 'Page 38 Photo 2 shows a scorpion.',
        ),
        TestQuestionItem(
          id: 'v_7_1_7',
          prompt: '7. In Unit 7B Activity 2A, which adjective means "has thick and soft fur"?',
          options: ['heavy', 'quick', 'light', 'fluffy'],
          correctAnswer: 'fluffy',
          correctIndex: 3,
          explanation: 'Page 38 Activity 2A (3–A): fluffy.',
        ),
        TestQuestionItem(
          id: 'v_7_1_8',
          prompt: '8. In Unit 7B Activity 2A, which adjective means "cute"?',
          options: ['quick', 'heavy', 'adorable', 'dangerous'],
          correctAnswer: 'adorable',
          correctIndex: 2,
          explanation: 'Page 38 Activity 2A (1–D): adorable.',
        ),
        TestQuestionItem(
          id: 'v_7_1_9',
          prompt: '9. What are baby bears called when brown bears protect them in Unit 7B Activity 4A?',
          options: ['cubs', 'tadpoles', 'larvae', 'puppies'],
          correctAnswer: 'cubs',
          correctIndex: 0,
          explanation: 'Page 39–40: "when it comes to protecting their cubs."',
        ),
        TestQuestionItem(
          id: 'v_7_1_10',
          prompt: '10. Which bears live in very cold places like Russia, Alaska, Canada, Greenland, and Norway?',
          options: ['pandas', 'polar bears', 'grizzlies', 'hamsters'],
          correctAnswer: 'polar bears',
          correctIndex: 1,
          explanation: 'Page 39: Polar bears live in Russia, Alaska, Canada, Greenland and Norway.',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'p_7_1_1',
          word: 'volcano',
          phoneticHint: '3 syllables: vol-CA-no',
          imagePaths: ['assets/starter_images/u7a_1.jpg'],
        ),
        VocabWord(
          id: 'p_7_1_2',
          word: 'waterfall',
          phoneticHint: '3 syllables: WA-ter-fall',
          imagePaths: ['assets/starter_images/u7a_1.jpg'],
        ),
        VocabWord(
          id: 'p_7_1_3',
          word: 'desert',
          phoneticHint: '2 syllables: DE-sert (/ˈdezət/)',
          imagePaths: ['assets/starter_images/u7a_2.jpg'],
        ),
        VocabWord(
          id: 'p_7_1_4',
          word: 'hippopotamus',
          phoneticHint: '5 syllables: hip-po-POT-a-mus',
          imagePaths: ['assets/starter_images/u7b_1.jpg'],
        ),
        VocabWord(
          id: 'p_7_1_5',
          word: 'adorable',
          phoneticHint: '4 syllables: a-DOR-a-ble',
          imagePaths: ['assets/starter_images/u7b_2.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 7 — TEST 2
    // =========================================================================
    UnitTestModel(
      id: 'test_unit_7_2',
      unitId: '7',
      title: 'Unit 7 — Test 2',
      description:
          'Extension test for Unit 7: Comparative & superlative rules (spelling, irregulars good/bad/far, -er vs more, -est vs most) and natural-world & animal vocabulary in fresh contexts.',
      accessCode: '7021',
      grammarQuestions: [
        TestQuestionItem(
          id: 'g_7_2_1',
          prompt: '1. Choose the sentence that uses BOTH a comparative and a superlative CORRECTLY:',
          options: [
            'Lake Baikal is deeper than Lake Victoria, and it is the deepest lake in the world.',
            'Lake Baikal is more deep than Lake Victoria, and it is the most deep lake in the world.',
            'Lake Baikal is deeper than Lake Victoria, and it is deepest lake in the world.',
            'Lake Baikal is deepper than Lake Victoria, and it is the deepest lake in the world.',
          ],
          correctAnswer: 'Lake Baikal is deeper than Lake Victoria, and it is the deepest lake in the world.',
          correctIndex: 0,
          explanation:
              'One-syllable "deep" takes "-er" ("deeper than") and "the -est" ("the deepest").',
        ),
        TestQuestionItem(
          id: 'g_7_2_2',
          prompt: '2. Which pair shows the CORRECT irregular comparative and superlative forms of "bad"?',
          options: [
            'badder / baddest',
            'more bad / most bad',
            'worse / worst',
            'worst / worse',
          ],
          correctAnswer: 'worse / worst',
          correctIndex: 2,
          explanation:
              'Irregular adjective: bad → worse → (the) worst.',
        ),
        TestQuestionItem(
          id: 'g_7_2_3',
          prompt: '3. Which group of adjectives ALL double their final consonant before adding "-er" and "-est"?',
          options: [
            'hot, big, wet, thin',
            'cold, dry, tall, fast',
            'wide, large, cute, safe',
            'heavy, fluffy, salty, sunny',
          ],
          correctAnswer: 'hot, big, wet, thin',
          correctIndex: 0,
          explanation:
              'Short CVC adjectives (hotter/hottest, bigger/biggest, wetter/wettest, thinner/thinnest) double the final consonant.',
        ),
        TestQuestionItem(
          id: 'g_7_2_4',
          prompt: '4. Which animal is _______ swimmer: a sea turtle, a dolphin, or a penguin?',
          options: [
            'the quickest',
            'quicker than',
            'the most quick',
            'more quick',
          ],
          correctAnswer: 'the quickest',
          correctIndex: 0,
          explanation:
              'Comparing three animals requires the superlative ("the quickest").',
        ),
        TestQuestionItem(
          id: 'g_7_2_5',
          prompt: '5. "Living near an active volcano is _______ than living in a quiet valley."',
          options: [
            'most dangerous',
            'more dangerous',
            'dangerouser',
            'dangerousest',
          ],
          correctAnswer: 'more dangerous',
          correctIndex: 1,
          explanation:
              'Comparing two places with a 3-syllable adjective uses "more dangerous than".',
        ),
        TestQuestionItem(
          id: 'g_7_2_6',
          prompt: '6. Our camping site is _______ from the main town than the riverside hotel, so we walked for an extra hour.',
          options: ['farer', 'more far', 'farther', 'farthest'],
          correctAnswer: 'farther',
          correctIndex: 2,
          explanation:
              'Irregular comparative of "far" (with "than") is "farther" or "further".',
        ),
        TestQuestionItem(
          id: 'g_7_2_7',
          prompt: '7. Of all the waterfalls in the national park, the upper waterfall is _______ to reach because of the steep rocks.',
          options: [
            'the most difficult',
            'the more difficult',
            'difficultest',
            'more difficult than',
          ],
          correctAnswer: 'the most difficult',
          correctIndex: 0,
          explanation:
              '"Of all..." compares three or more waterfalls and takes the superlative "the most difficult".',
        ),
        TestQuestionItem(
          id: 'g_7_2_8',
          prompt: '8. Today\'s air in the pine forest feels much _______ than yesterday\'s humid air in the city.',
          options: [
            'more fresh',
            'fresher',
            'freshest',
            'freshly',
          ],
          correctAnswer: 'fresher',
          correctIndex: 1,
          explanation:
              'Short adjective "fresh" forms its comparative with "-er" ("fresher than").',
        ),
        TestQuestionItem(
          id: 'g_7_2_9',
          prompt: '9. Spot and fix the grammar error: "Some small desert snakes are more deadlier than larger snakes."',
          options: [
            'Remove "more" (use "deadlier than")',
            'Change "deadlier" to "deadliest"',
            'Change "than" to "that"',
            'No error',
          ],
          correctAnswer: 'Remove "more" (use "deadlier than")',
          correctIndex: 0,
          explanation:
              'Never combine "more" with an "-er/-ier" comparative ("deadlier", not "more deadlier").',
        ),
        TestQuestionItem(
          id: 'g_7_2_10',
          prompt: '10. Choose the nature comparison sentence that is 100% grammatically CORRECT:',
          options: [
            'Which mountain in Cambodia is the higher?',
            'Antarctica is the coldest and windiest continent on Earth.',
            'Cheetahs run more quick than lions over short distances.',
            'A kitten\'s fur is fluffyer than a puppy\'s fur.',
          ],
          correctAnswer: 'Antarctica is the coldest and windiest continent on Earth.',
          correctIndex: 1,
          explanation:
              '"the coldest and windiest" uses superlatives accurately; other options have wrong comparative/superlative forms.',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'v_7_2_1',
          prompt: '1. After swimming in the salty sea under the hot sun, drinking cool coconut water felt wonderfully _______.',
          options: ['explosive', 'refreshing', 'heavy', 'scary'],
          correctAnswer: 'refreshing',
          correctIndex: 1,
          explanation:
              '"refreshing" (Unit 7A) describes something that makes you feel cool, clean, and full of energy.',
        ),
        TestQuestionItem(
          id: 'v_7_2_2',
          prompt: '2. Scientists warned nearby villages when the sleeping _______ began sending ash and steam high into the sky.',
          options: ['volcano', 'waterfall', 'pond', 'meadow'],
          correctAnswer: 'volcano',
          correctIndex: 0,
          explanation:
              'A "volcano" (Unit 7A) is a mountain that can erupt with lava, ash, and steam.',
        ),
        TestQuestionItem(
          id: 'v_7_2_3',
          prompt: '3. Because melting polar ice is mostly _______ rather than salty seawater, Antarctica holds a huge share of the world\'s drinking-water reserves.',
          options: ['solar energy', 'precipitation', 'freshwater', 'sand'],
          correctAnswer: 'freshwater',
          correctIndex: 2,
          explanation:
              '"freshwater" (Unit 7A) is water without salt, unlike ocean water.',
        ),
        TestQuestionItem(
          id: 'v_7_2_4',
          prompt: '4. We hiked along a cool, shaded forest path until we heard the loud roar of a thirty-metre _______ dropping into a rocky pool.',
          options: ['desert', 'hill', 'island', 'waterfall'],
          correctAnswer: 'waterfall',
          correctIndex: 3,
          explanation:
              'A "waterfall" (Unit 7A) occurs where a river falls steeply over rocks.',
        ),
        TestQuestionItem(
          id: 'v_7_2_5',
          prompt: '5. Because desert regions receive intense sunlight almost every day, engineers build huge panels there to collect _______.',
          options: ['solar energy', 'freshwater', 'precipitation', 'lava'],
          correctAnswer: 'solar energy',
          correctIndex: 0,
          explanation:
              '"solar energy" (Unit 7A) is clean electricity or heat produced from sunlight.',
        ),
        TestQuestionItem(
          id: 'v_7_2_6',
          prompt: '6. Although the small orange kitten looked soft and _______, its claws were surprisingly sharp.',
          options: ['heavy', 'fluffy', 'salty', 'explosive'],
          correctAnswer: 'fluffy',
          correctIndex: 1,
          explanation:
              '"fluffy" (Unit 7B) means covered with soft, thick fur or feathers.',
        ),
        TestQuestionItem(
          id: 'v_7_2_7',
          prompt: '7. Lifting the stone box required two strong workers because it was much too _______ for one person.',
          options: ['light', 'quick', 'heavy', 'adorable'],
          correctAnswer: 'heavy',
          correctIndex: 2,
          explanation:
              '"heavy" (Unit 7B) means having great weight and being difficult to lift.',
        ),
        TestQuestionItem(
          id: 'v_7_2_8',
          prompt: '8. A baby _______ has spots at first and stays close to its mother until it learns how to catch salmon in the river.',
          options: ['scorpion', 'hamster', 'cheetah', 'grizzly bear'],
          correctAnswer: 'grizzly bear',
          correctIndex: 3,
          explanation:
              'A "grizzly bear" (brown bear, Unit 7B) catches fish such as salmon and protects its cubs.',
        ),
        TestQuestionItem(
          id: 'v_7_2_9',
          prompt: '9. Unlike the huge hippopotamus, a pet _______ weighs only a few hundred grams and fits in the palm of your hand.',
          options: ['hamster', 'alligator', 'polar bear', 'elephant'],
          correctAnswer: 'hamster',
          correctIndex: 0,
          explanation:
              'A "hamster" (Unit 7B) is a tiny furry rodent kept as a pet.',
        ),
        TestQuestionItem(
          id: 'v_7_2_10',
          prompt: '10. Hikers must check inside their boots in the morning so a hiding _______ does not sting their toes.',
          options: ['rabbit', 'scorpion', 'penguin', 'seal'],
          correctAnswer: 'scorpion',
          correctIndex: 1,
          explanation:
              'A "scorpion" (Unit 7B) is a small desert creature with a curved stinging tail.',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'p_7_2_1',
          word: 'explosive',
          phoneticHint: '3 syllables: ex-PLO-sive',
          imagePaths: ['assets/starter_images/u7a_2.jpg'],
        ),
        VocabWord(
          id: 'p_7_2_2',
          word: 'refreshing',
          phoneticHint: '3 syllables: re-FRESH-ing',
          imagePaths: ['assets/starter_images/unit7a_cover.jpg'],
        ),
        VocabWord(
          id: 'p_7_2_3',
          word: 'alligator',
          phoneticHint: '4 syllables: AL-li-ga-tor',
          imagePaths: ['assets/starter_images/u7b_1.jpg'],
        ),
        VocabWord(
          id: 'p_7_2_4',
          word: 'dangerous',
          phoneticHint: '3 syllables: DAN-ger-ous',
          imagePaths: ['assets/starter_images/u7b_2.jpg'],
        ),
        VocabWord(
          id: 'p_7_2_5',
          word: 'scorpion',
          phoneticHint: '3 syllables: SCOR-pi-on',
          imagePaths: ['assets/starter_images/unit7b_cover.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 8 — TEST 1
    // =========================================================================
    UnitTestModel(
      id: 'test_unit_8_1',
      unitId: '8',
      title: 'Unit 8 — Test 1',
      description:
          'Covers Unit 8A & 8B textbook pages (Pages 41–46): Insects, amphibians & reptiles, animal descriptions, Yes/No questions & pronoun short answers, beetle & frog life cycles, sequencing words, and verbs of change.',
      accessCode: '8011',
      grammarQuestions: [
        TestQuestionItem(
          id: 'g_8_1_1',
          prompt: '1. Unit 8A Activity 4A #1: "Do crocodiles have big teeth?" — "_______"',
          options: ['Yes, they do.', 'Yes, it does.', 'No, they aren\'t.', 'Yes, they can.'],
          correctAnswer: 'Yes, they do.',
          correctIndex: 0,
          explanation: 'Page 42 Activity 4A (1–d): "Yes, they do."',
        ),
        TestQuestionItem(
          id: 'g_8_1_2',
          prompt: '2. Unit 8A Activity 4A #4: "Is a turtle an insect?" — "_______"',
          options: ['No, they don\'t.', 'Yes, it is.', 'No, she can\'t.', 'No, it isn\'t.'],
          correctAnswer: 'No, it isn\'t.',
          correctIndex: 3,
          explanation: 'Page 42 Activity 4A (4–b): "No, it isn\'t." (A turtle is a reptile.)',
        ),
        TestQuestionItem(
          id: 'g_8_1_3',
          prompt: '3. Unit 8A Activity 4A #6: "Can Channy swim better than a turtle?" — "_______"',
          options: ['No, it isn\'t.', 'No, she can\'t.', 'No, they don\'t.', 'Yes, they can.'],
          correctAnswer: 'No, she can\'t.',
          correctIndex: 1,
          explanation: 'Page 42 Activity 4A (6–c): "No, she can\'t."',
        ),
        TestQuestionItem(
          id: 'g_8_1_4',
          prompt: '4. Unit 8A Activity 4B #3: "Yes / no questions begin with a wh- word like what, where, when, why." Is this True or False?',
          options: [
            'True — all Yes/No questions start with "what".',
            'True — all Yes/No questions start with "why".',
            'False — Yes/No questions begin with an auxiliary verb like do, is/am/are, or can.',
            'False — Yes/No questions have no verbs.',
          ],
          correctAnswer:
              'False — Yes/No questions begin with an auxiliary verb like do, is/am/are, or can.',
          correctIndex: 2,
          explanation: 'Page 42 Activity 4B #2 & #3.',
        ),
        TestQuestionItem(
          id: 'g_8_1_5',
          prompt: '5. Unit 8A Activity 6: "_______ it live in the water?" — "Yes, it does."',
          options: ['Is', 'Does', 'Can', 'Are'],
          correctAnswer: 'Does',
          correctIndex: 1,
          explanation: 'Page 43 Activity 6: "Does it live in the water? Yes, it does."',
        ),
        TestQuestionItem(
          id: 'g_8_1_6',
          prompt: '6. Unit 8B Activity 3A #1: Which sequencing word introduces the beginning stage of a process?',
          options: ['first', 'finally', 'after that', 'then'],
          correctAnswer: 'first',
          correctIndex: 0,
          explanation: 'Page 45 Activity 3A: "first" introduces the beginning stage.',
        ),
        TestQuestionItem(
          id: 'g_8_1_7',
          prompt: '7. Unit 8B Activity 3B #12: "_______, when it finishes changing, the adult beetle comes out of the pupa."',
          options: ['First', 'Before', 'Never', 'Finally'],
          correctAnswer: 'Finally',
          correctIndex: 3,
          explanation: 'Page 45 Activity 3B #12: "Finally, when it finishes changing..."',
        ),
        TestQuestionItem(
          id: 'g_8_1_8',
          prompt: '8. Unit 8B Look Box (Page 46): "The beetle larva _______ a pupa."',
          options: ['turn into', 'becomes', 'change into', 'becoming'],
          correctAnswer: 'becomes',
          correctIndex: 1,
          explanation: 'Singular subject "The beetle larva" -> "becomes".',
        ),
        TestQuestionItem(
          id: 'g_8_1_9',
          prompt: '9. Unit 8B Look Box (Page 46): "The pupa _______ an adult beetle."',
          options: ['becomes into', 'turn to', 'turns into', 'changing into'],
          correctAnswer: 'turns into',
          correctIndex: 2,
          explanation: 'Page 46 Look Box: "The pupa turns into an adult beetle."',
        ),
        TestQuestionItem(
          id: 'g_8_1_10',
          prompt: '10. Unit 8B Look Box (Page 46): "The tadpole with legs _______ a froglet."',
          options: ['change into', 'turns', 'become', 'changes into'],
          correctAnswer: 'changes into',
          correctIndex: 3,
          explanation: 'Page 46 Look Box: "The tadpole with legs changes into a froglet."',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'v_8_1_1',
          prompt: '1. Which two animals are in Box B (amphibians) on Page 41?',
          options: [
            'snake and gecko',
            'frog and toad',
            'turtle and crocodile',
            'beetle and butterfly',
          ],
          correctAnswer: 'frog and toad',
          correctIndex: 1,
          explanation: 'Page 41 Box B contains 5. frog and 6. toad.',
        ),
        TestQuestionItem(
          id: 'v_8_1_2',
          prompt: '2. Which four animals are in Box C (reptiles) on Page 41?',
          options: [
            'beetle, cockroach, mosquito, butterfly',
            'frog, toad, hamster, rabbit',
            'crocodile, turtle, snake, gecko',
            'alligator, scorpion, cheetah, bear',
          ],
          correctAnswer: 'crocodile, turtle, snake, gecko',
          correctIndex: 2,
          explanation: 'Page 41 Box C contains crocodile, turtle, snake, and gecko.',
        ),
        TestQuestionItem(
          id: 'v_8_1_3',
          prompt: '3. In Unit 8A Activity 2B #3, which small and dangerous insect can make people very sick?',
          options: ['mosquito', 'butterfly', 'beetle', 'turtle'],
          correctAnswer: 'mosquito',
          correctIndex: 0,
          explanation: 'Page 41 Activity 2B #3: mosquito.',
        ),
        TestQuestionItem(
          id: 'v_8_1_4',
          prompt: '4. In Unit 8A Activity 2B #7, which reptile is common in our houses and eats insects like mosquitoes?',
          options: ['crocodile', 'gecko', 'snake', 'toad'],
          correctAnswer: 'gecko',
          correctIndex: 1,
          explanation: 'Page 41 Activity 2B #7: gecko.',
        ),
        TestQuestionItem(
          id: 'v_8_1_5',
          prompt: '5. In Unit 8A Activity 3 Example, "Beetles are insects. They are _______."',
          options: ['long and thin', 'pretty and colourful', 'black and fat', 'dry and grey'],
          correctAnswer: 'black and fat',
          correctIndex: 2,
          explanation: 'Page 42 Activity 3 Example: "Beetles are insects. They are black and fat."',
        ),
        TestQuestionItem(
          id: 'v_8_1_6',
          prompt: '6. In Unit 8B Activity 1.1, what is "a picture which shows how something works"?',
          options: ['diagram', 'text', 'stage', 'froglet'],
          correctAnswer: 'diagram',
          correctIndex: 0,
          explanation: 'Page 44 Activity 1.1 (1–c): diagram.',
        ),
        TestQuestionItem(
          id: 'v_8_1_7',
          prompt: '7. In Unit 8B Activity 2B & 3B, what is the long, thin baby insect that isn\'t really a beetle yet?',
          options: ['egg', 'pupa', 'tadpole', 'larva'],
          correctAnswer: 'larva',
          correctIndex: 3,
          explanation: 'Page 44–45: larva.',
        ),
        TestQuestionItem(
          id: 'v_8_1_8',
          prompt: '8. In Unit 8B Activity 4B, what is "a lot of frog\'s eggs, all stuck together"?',
          options: ['tadpole', 'frogspawn', 'froglet', 'pupa'],
          correctAnswer: 'frogspawn',
          correctIndex: 1,
          explanation: 'Page 45 Activity 4B: frogspawn.',
        ),
        TestQuestionItem(
          id: 'v_8_1_9',
          prompt: '9. In Unit 8B Activity 4B, which baby frog has only a head and a tail?',
          options: ['frogspawn', 'froglet', 'tadpole', 'adult frog'],
          correctAnswer: 'tadpole',
          correctIndex: 2,
          explanation: 'Page 45 Activity 4B: tadpole ("has only a head and a tail").',
        ),
        TestQuestionItem(
          id: 'v_8_1_10',
          prompt: '10. In Unit 8B Activity 5A, which stage has four legs now and can leave the water for the first time?',
          options: ['froglet', 'frogspawn', 'tadpole', 'pupa'],
          correctAnswer: 'froglet',
          correctIndex: 0,
          explanation: 'Page 46 Activity 5A #9: froglet.',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'p_8_1_1',
          word: 'amphibian',
          phoneticHint: '4 syllables: am-PHIB-i-an',
          imagePaths: ['assets/starter_images/u8a_1.jpg'],
        ),
        VocabWord(
          id: 'p_8_1_2',
          word: 'crocodile',
          phoneticHint: '3 syllables: CROC-o-dile',
          imagePaths: ['assets/starter_images/u8a_2.jpg'],
        ),
        VocabWord(
          id: 'p_8_1_3',
          word: 'mosquito',
          phoneticHint: '3 syllables: mos-QUI-to',
          imagePaths: ['assets/starter_images/u8a_1.jpg'],
        ),
        VocabWord(
          id: 'p_8_1_4',
          word: 'frogspawn',
          phoneticHint: '2 syllables: FROG-spawn',
          imagePaths: ['assets/starter_images/u8b_2.jpg'],
        ),
        VocabWord(
          id: 'p_8_1_5',
          word: 'tadpole',
          phoneticHint: '2 syllables: TAD-pole',
          imagePaths: ['assets/starter_images/u8b_2.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 8 — TEST 2
    // =========================================================================
    UnitTestModel(
      id: 'test_unit_8_2',
      unitId: '8',
      title: 'Unit 8 — Test 2',
      description:
          'Extension test for Unit 8: Yes/No questions & pronoun short answers, sequencing connectors & verbs of change in new nature cycles, and insects/amphibians/reptiles/life-cycle vocabulary.',
      accessCode: '8021',
      grammarQuestions: [
        TestQuestionItem(
          id: 'g_8_2_1',
          prompt: '1. Choose the Yes/No question and short answer that are 100% grammatically CORRECT:',
          options: [
            'Does a green tree frog live near ponds? Yes, it does.',
            'Does a green tree frog lives near ponds? Yes, it does.',
            'Is a green tree frog live near ponds? Yes, it is.',
            'Do a green tree frog live near ponds? Yes, it do.',
          ],
          correctAnswer: 'Does a green tree frog live near ponds? Yes, it does.',
          correctIndex: 0,
          explanation:
              'Singular subject "a green tree frog" + main verb "live" uses "Does ... live?" and short answer "Yes, it does."',
        ),
        TestQuestionItem(
          id: 'g_8_2_2',
          prompt: '2. "_______ tortoises swim as fast as sea turtles?" — "No, _______. Sea turtles have flippers."',
          options: [
            'Do / they can\'t',
            'Can / they can\'t',
            'Are / they aren\'t',
            'Can / it can\'t',
          ],
          correctAnswer: 'Can / they can\'t',
          correctIndex: 1,
          explanation:
              'Questions asking about ability start with "Can", and plural "tortoises" takes pronoun "they" ("No, they can\'t.").',
        ),
        TestQuestionItem(
          id: 'g_8_2_3',
          prompt: '3. "Are all snakes dangerous to humans?" — "No, _______. Most garden snakes are completely harmless."',
          options: [
            'they don\'t',
            'it isn\'t',
            'they aren\'t',
            'snakes aren\'t',
          ],
          correctAnswer: 'they aren\'t',
          correctIndex: 2,
          explanation:
              'Questions starting with "Are + plural noun" take pronoun short answer "No, they aren\'t."',
        ),
        TestQuestionItem(
          id: 'g_8_2_4',
          prompt: '4. "_______ your science teacher show a life-cycle diagram in class yesterday?" — "Yes, _______ did."',
          options: [
            'Does / he',
            'Was / she',
            'Did / he',
            'Is / she',
          ],
          correctAnswer: 'Did / he',
          correctIndex: 2,
          explanation:
              '"yesterday" + main verb "show" requires "Did", matched by "Yes, he/she did."',
        ),
        TestQuestionItem(
          id: 'g_8_2_5',
          prompt: '5. Which verb phrase completes the sentence ACCURATELY: "During winter, liquid pond water _______ solid ice."',
          options: [
            'becomes into',
            'turns into',
            'change into',
            'turn into',
          ],
          correctAnswer: 'turns into',
          correctIndex: 1,
          explanation:
              'Uncountable singular subject "liquid pond water" takes "turns into" (never "becomes into").',
        ),
        TestQuestionItem(
          id: 'g_8_2_6',
          prompt: '6. Over several sunny weeks, tiny green flower buds _______ bright red blossoms on the tree.',
          options: [
            'changes into',
            'becomes',
            'change into',
            'turns into',
          ],
          correctAnswer: 'change into',
          correctIndex: 2,
          explanation:
              'Plural subject "buds" takes the plural verb "change into".',
        ),
        TestQuestionItem(
          id: 'g_8_2_7',
          prompt: '7. Complete the 4-stage rain cycle: "_______, sunlight warms ocean water. _______, the vapour rises and cools. _______, clouds form. _______, rain falls back to the land."',
          options: [
            'First / Next / After that / Finally',
            'Finally / First / Then / Next',
            'First / Finally / Next / After that',
            'Next / After that / First / Finally',
          ],
          correctAnswer: 'First / Next / After that / Finally',
          correctIndex: 0,
          explanation:
              'Processes begin with "First", move through middle stages with "Next" / "After that", and conclude with "Finally".',
        ),
        TestQuestionItem(
          id: 'g_8_2_8',
          prompt: '8. Spot and fix the grammar error: "The young moth larva becomes into a pupa inside its silk cocoon."',
          options: [
            'Change "becomes into" to "becomes" (or "turns into")',
            'Change "larva" to "larvas"',
            'Change "its" to "their"',
            'No error',
          ],
          correctAnswer: 'Change "becomes into" to "becomes" (or "turns into")',
          correctIndex: 0,
          explanation:
              '"become" is followed directly by a noun ("becomes a pupa"), without the preposition "into".',
        ),
        TestQuestionItem(
          id: 'g_8_2_9',
          prompt: '9. "Does a gecko have eyelids to blink its eyes?" — "No, _______. It licks its eyes to keep them clean!"',
          options: [
            'they don\'t',
            'it isn\'t',
            'it doesn\'t',
            'it hasn\'t',
          ],
          correctAnswer: 'it doesn\'t',
          correctIndex: 2,
          explanation:
              'Questions starting with "Does + singular noun" take the short answer "No, it doesn\'t."',
        ),
        TestQuestionItem(
          id: 'g_8_2_10',
          prompt: '10. Choose the animal question and explanation that are 100% grammatically CORRECT:',
          options: [
            'Why do mosquitoes bite people at dusk? Because they need blood for their eggs.',
            'Are butterflies have six legs? Yes, they do.',
            'After that, the baby frog becomes an adult frog finally.',
            'Do a crocodile sleep with one eye open?',
          ],
          correctAnswer: 'Why do mosquitoes bite people at dusk? Because they need blood for their eggs.',
          correctIndex: 0,
          explanation:
              'Plural subject "mosquitoes" + base verb "bite" uses "do", and the explanation is grammatically sound.',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'v_8_2_1',
          prompt: '1. Unlike insects that stay only on land or in air, a frog is an _______ because it lives in water as a baby and on land as an adult.',
          options: ['amphibian', 'reptile', 'insect', 'stage'],
          correctAnswer: 'amphibian',
          correctIndex: 0,
          explanation:
              'An "amphibian" (Unit 8A) lives both in water and on land at different stages of its life.',
        ),
        TestQuestionItem(
          id: 'v_8_2_2',
          prompt: '2. Scales cover the dry skin of a _______, such as a snake, a turtle, or a gecko.',
          options: ['pupa', 'larva', 'reptile', 'tadpole'],
          correctAnswer: 'reptile',
          correctIndex: 2,
          explanation:
              'A "reptile" (Unit 8A) is a cold-blooded scaly animal such as a snake, crocodile, turtle, or gecko.',
        ),
        TestQuestionItem(
          id: 'v_8_2_3',
          prompt: '3. Every summer, our science teacher draws a neat _______ with arrows on the board to show how water moves from oceans to clouds and back.',
          options: ['froglet', 'diagram', 'cockroach', 'tail'],
          correctAnswer: 'diagram',
          correctIndex: 1,
          explanation:
              'A "diagram" (Unit 8B) is a labelled drawing or chart showing how a process works.',
        ),
        TestQuestionItem(
          id: 'v_8_2_4',
          prompt: '4. Inside the silent _______, the curled insect neither eats nor moves while its wings and legs develop.',
          options: ['frogspawn', 'pupa', 'beetle', 'wings'],
          correctAnswer: 'pupa',
          correctIndex: 1,
          explanation:
              'The "pupa" (Unit 8B) is the resting transformation stage between larva and adult insect.',
        ),
        TestQuestionItem(
          id: 'v_8_2_5',
          prompt: '5. Because each insect grows from egg to larva to adult and lays new eggs again, nature repeats the same _______.',
          options: ['life cycle', 'frogspawn', 'toad', 'teeth'],
          correctAnswer: 'life cycle',
          correctIndex: 0,
          explanation:
              'A "life cycle" (Unit 8B) is the complete series of stages an animal passes through from birth to reproduction.',
        ),
        TestQuestionItem(
          id: 'v_8_2_6',
          prompt: '6. Unlike the smooth, wet skin of a frog, a _______ usually has drier, bumpy grey-brown skin and shorter back legs.',
          options: ['butterfly', 'toad', 'beetle', 'mosquito'],
          correctAnswer: 'toad',
          correctIndex: 1,
          explanation:
              'A "toad" (Unit 8A) is a dry, grey amphibian closely related to a frog.',
        ),
        TestQuestionItem(
          id: 'v_8_2_7',
          prompt: '7. A _______ has four large, brightly patterned _______ that help it glide gracefully from flower to flower.',
          options: [
            'crocodile / teeth',
            'beetle / shells',
            'butterfly / wings',
            'snake / legs',
          ],
          correctAnswer: 'butterfly / wings',
          correctIndex: 2,
          explanation:
              '"butterfly" and "wings" (Unit 8A) match the description of flying from flower to flower.',
        ),
        TestQuestionItem(
          id: 'v_8_2_8',
          prompt: '8. When the young frog\'s tail disappears and all four legs are strong, it reaches the _______ stage and hops onto muddy banks.',
          options: ['larva', 'tadpole', 'frogspawn', 'froglet'],
          correctAnswer: 'froglet',
          correctIndex: 3,
          explanation:
              'A "froglet" (Unit 8B) is a young four-legged frog ready to leave the water.',
        ),
        TestQuestionItem(
          id: 'v_8_2_9',
          prompt: '9. A _______ is a hard-shelled insect; some species are shiny black and fat, while others have bright metallic colours.',
          options: ['beetle', 'gecko', 'turtle', 'frog'],
          correctAnswer: 'beetle',
          correctIndex: 0,
          explanation:
              'A "beetle" (Unit 8A/8B) is a hard-shelled insect.',
        ),
        TestQuestionItem(
          id: 'v_8_2_10',
          prompt: '10. Each separate step in a butterfly\'s growth—egg, larva, pupa, and adult—is called a _______.',
          options: ['diagram', 'stage', 'tail', 'skin'],
          correctAnswer: 'stage',
          correctIndex: 1,
          explanation:
              'A "stage" (Unit 8B) is one distinct part or step in a life cycle.',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'p_8_2_1',
          word: 'butterfly',
          phoneticHint: '3 syllables: BUT-ter-fly',
          imagePaths: ['assets/starter_images/u8a_1.jpg'],
        ),
        VocabWord(
          id: 'p_8_2_2',
          word: 'cockroach',
          phoneticHint: '2 syllables: COCK-roach',
          imagePaths: ['assets/starter_images/u8a_1.jpg'],
        ),
        VocabWord(
          id: 'p_8_2_3',
          word: 'reptile',
          phoneticHint: '2 syllables: REP-tile',
          imagePaths: ['assets/starter_images/unit8a_cover.jpg'],
        ),
        VocabWord(
          id: 'p_8_2_4',
          word: 'diagram',
          phoneticHint: '3 syllables: DI-a-gram',
          imagePaths: ['assets/starter_images/u8b_1.jpg'],
        ),
        VocabWord(
          id: 'p_8_2_5',
          word: 'froglet',
          phoneticHint: '2 syllables: FROG-let',
          imagePaths: ['assets/starter_images/unit8b_cover.jpg'],
        ),
      ],
    ),
  ],
);
