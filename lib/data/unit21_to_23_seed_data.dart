import 'package:flutter/material.dart';
import '../models/unit_seed_bundle.dart';
import '../models/vocab_models.dart';
import '../screens/unit_games_screens.dart';

/// Complete seed bundle for:
/// - Unit 21A (Book Pages 111–113): "CAMBODIAN HISTORY" (The Funan Era)
/// - Unit 21B (Book Pages 114–116): "CAMBODIAN HISTORY" (The Chenla Era)
/// - Unit 22A (Book Pages 117–119): "THE MONARCHY" (Cambodian Royal Family & King Sihanouk)
/// - Unit 22B (Book Pages 120–122): "THE MONARCHY" (Queen Elizabeth II & Past Continuous)
/// - Unit 23A (Book Pages 123–125): "WONDERS OF THE WORLD" (Ancient Wonders & Passive Voice)
/// - Unit 23B (Book Pages 126–128): "WONDERS OF THE WORLD" (Modern Wonders & Passive Questions)
final UnitSeedBundle kUnit21To23SeedBundle = UnitSeedBundle(
  units: [
    BookUnitConfig(
      unitId: '21A',
      title: 'Unit 21A — Cambodian History',
      subtitle:
          'Lesson A (Book Pages 111–113): History vocabulary (civilisation, impact, significant, trade, account, military chief, era), the Funan era & Queen Soma, Roth\'s voicemail to Kosal, and past simple forms.',
      pdfPageRange: 'Book Pages 111–113',
      coverImagePath: 'assets/starter_images/unit21a_cover.jpg',
      aims: [
        'Use common history vocabulary (civilisation, impact, significant, trade, account, military chief, era) to discuss past events.',
        'Read and answer comprehension questions about the Funan era (1st–6th century AD) and Queen Soma.',
        'Use past simple positive (Subject + V2), negative (didn\'t + V1), and question (did + V1) forms to talk and write about the past.',
      ],
    ),
    BookUnitConfig(
      unitId: '21B',
      title: 'Unit 21B — Cambodian History',
      subtitle:
          'Lesson B (Book Pages 114–116): History words (kingdom, crown, event, historical, memory, importance), Kosal & Lynn\'s conversation about Chenla, regular vs irregular past simple verbs, and Water & Land Chenla.',
      pdfPageRange: 'Book Pages 114–116',
      coverImagePath: 'assets/starter_images/unit21b_cover.jpg',
      aims: [
        'Differentiate common words used in history (kingdom, crown, event, historical, memory, importance).',
        'Use past simple in positive, negative, and question forms and sort regular (-d/-ed/-ied) from irregular V2 verbs.',
        'Summarise key historical facts about the Funan and Chenla eras in writing and presentations.',
      ],
    ),
    BookUnitConfig(
      unitId: '22A',
      title: 'Unit 22A — The Monarchy',
      subtitle:
          'Lesson A (Book Pages 117–119): Monarchy vocabulary (monarchy, heir, throne, royal family), regular & irregular past simple verbs, King Norodom Sihanouk\'s life, and Queen Mother Monineath\'s timeline.',
      pdfPageRange: 'Book Pages 117–119',
      coverImagePath: 'assets/starter_images/unit22a_cover.jpg',
      aims: [
        'Talk about the system of monarchy and members of Cambodia\'s royal family.',
        'Distinguish regular and irregular simple past verbs (cared, admired, produced vs went, became, built, held, wrote).',
        'Identify key historical dates and events in biographies of King Sihanouk and Queen Mother Monineath.',
      ],
    ),
    BookUnitConfig(
      unitId: '22B',
      title: 'Unit 22B — The Monarchy',
      subtitle:
          'Lesson B (Book Pages 120–122): Queen Elizabeth II facts and three true royal stories, past continuous (was/were + verb-ing) interrupted by past simple, picture Q&A, and Prince William\'s bear-costume story.',
      pdfPageRange: 'Book Pages 120–122',
      coverImagePath: 'assets/starter_images/unit22b_cover.jpg',
      aims: [
        'Understand facts and humorous true stories about Queen Elizabeth II and the British royal family.',
        'Use past continuous (was/were + verb-ing) and simple past together to describe one action interrupting another in the past.',
        'Form and answer past continuous Yes/No questions and complete narrative stories using both tenses.',
      ],
    ),
    BookUnitConfig(
      unitId: '23A',
      title: 'Unit 23A — Wonders Of The World',
      subtitle:
          'Lesson A (Book Pages 123–125): Famous ancient wonders (the Colosseum in Rome, the Pyramids of Giza, and the Taj Mahal in Agra) and forming the present simple and past simple passive (to be + V3).',
      pdfPageRange: 'Book Pages 123–125',
      coverImagePath: 'assets/starter_images/unit23a_cover.jpg',
      aims: [
        'Read and understand key facts about the Colosseum, the Pyramids of Giza, and the Taj Mahal.',
        'Tell the difference between active sentences (subject does the action) and passive sentences (action happens to the subject).',
        'Use present simple passive (is/are + V3) and past simple passive (was/were + V3) to describe ancient buildings.',
      ],
    ),
    BookUnitConfig(
      unitId: '23B',
      title: 'Unit 23B — Wonders Of The World',
      subtitle:
          'Lesson B (Book Pages 126–128): Famous modern buildings (Sydney Opera House, Eiffel Tower, Burj Khalifa), architecture vocabulary, radio programme & encyclopedia facts, and passive questions.',
      pdfPageRange: 'Book Pages 126–128',
      coverImagePath: 'assets/starter_images/unit23b_cover.jpg',
      aims: [
        'Talk about the Sydney Opera House, the Eiffel Tower, and the Burj Khalifa using key architecture vocabulary.',
        'Understand and complete encyclopedia facts using terms like recognisable, architect, construction, venue, completed, and annually.',
        'Form and answer present and past simple passive questions about famous modern buildings.',
      ],
    ),
  ],
  categories: [
    // =========================================================================
    // UNIT 21A VOCABULARY CATEGORIES
    // =========================================================================
    VocabCategory(
      id: 'cat-21a-history-terms',
      name: '21A: History Key Words',
      bookName: 'Unit 21A',
      description:
          'Unit 21A (Pages 111–112): Core history vocabulary from Activity 1A and the Funan Era reading.',
      coverImagePath: 'assets/starter_images/u21a_1.jpg',
      accessCode: '2101',
      words: [
        VocabWord(
          id: 'w-21a-1',
          word: 'civilisation',
          phoneticHint: 'Human society with its own culture, way of life and good living conditions',
          imagePaths: ['assets/starter_images/u21a_1.jpg'],
        ),
        VocabWord(
          id: 'w-21a-2',
          word: 'impact',
          phoneticHint: 'The result of something that has changed a person or society',
          imagePaths: ['assets/starter_images/u21a_1.jpg'],
        ),
        VocabWord(
          id: 'w-21a-3',
          word: 'significant',
          phoneticHint: 'Important (e.g. Queen Soma was a significant queen)',
          imagePaths: ['assets/starter_images/u21a_1.jpg'],
        ),
        VocabWord(
          id: 'w-21a-4',
          word: 'trade',
          phoneticHint: 'The act of buying and selling things (improved Funan\'s economy)',
          imagePaths: ['assets/starter_images/u21a_1.jpg'],
        ),
        VocabWord(
          id: 'w-21a-5',
          word: 'account',
          phoneticHint: 'A text or report to describe a past event (Chinese accounts)',
          imagePaths: ['assets/starter_images/u21a_1.jpg'],
        ),
        VocabWord(
          id: 'w-21a-6',
          word: 'military chief',
          phoneticHint: 'A person that leads many soldiers (Queen Soma was a powerful military chief)',
          imagePaths: ['assets/starter_images/u21a_1.jpg'],
        ),
        VocabWord(
          id: 'w-21a-7',
          word: 'era',
          phoneticHint: 'One point in time famous for its development or important events (Funan era)',
          imagePaths: ['assets/starter_images/u21a_1.jpg'],
        ),
      ],
    ),
    VocabCategory(
      id: 'cat-21a-funan-verbs',
      name: '21A: Funan & Past Simple Verbs',
      bookName: 'Unit 21A',
      description:
          'Unit 21A (Pages 111–113): Key historical names and past simple verbs from Funan and Roth\'s voicemail.',
      coverImagePath: 'assets/starter_images/u21a_2.jpg',
      accessCode: '2102',
      words: [
        VocabWord(
          id: 'w-21a-8',
          word: 'Funan',
          phoneticHint: 'Cambodian kingdom from the 1st to 6th century AD; linked to Phnom (mountain)',
          imagePaths: ['assets/starter_images/u21a_2.jpg'],
        ),
        VocabWord(
          id: 'w-21a-9',
          word: 'Queen Soma',
          phoneticHint: 'First female leader of Funan (also called Neang Neak or Liv Yi)',
          imagePaths: ['assets/starter_images/u21a_2.jpg'],
        ),
        VocabWord(
          id: 'w-21a-10',
          word: 'Sanskrit',
          phoneticHint: 'Ancient language found on inscriptions; studied by Funanese monks',
          imagePaths: ['assets/starter_images/u21a_2.jpg'],
        ),
        VocabWord(
          id: 'w-21a-11',
          word: 'learnt',
          phoneticHint: 'Past simple of learn (Roth learnt about Funan this morning)',
          imagePaths: ['assets/starter_images/u21a_2.jpg'],
        ),
        VocabWord(
          id: 'w-21a-12',
          word: 'found',
          phoneticHint: 'Past simple of find (I found some interesting facts about Funan)',
          imagePaths: ['assets/starter_images/u21a_2.jpg'],
        ),
        VocabWord(
          id: 'w-21a-13',
          word: 'sold',
          phoneticHint: 'Past simple of sell (what they sold to the Chinese people)',
          imagePaths: ['assets/starter_images/u21a_2.jpg'],
        ),
        VocabWord(
          id: 'w-21a-14',
          word: 'knew',
          phoneticHint: 'Past simple of know (negative: didn\'t know)',
          imagePaths: ['assets/starter_images/u21a_2.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 21B VOCABULARY CATEGORIES
    // =========================================================================
    VocabCategory(
      id: 'cat-21b-history-vocab',
      name: '21B: Chenla History Vocabulary',
      bookName: 'Unit 21B',
      description:
          'Unit 21B (Pages 114–115): History definitions from Activities 1 and 2.',
      coverImagePath: 'assets/starter_images/u21b_1.jpg',
      accessCode: '2111',
      words: [
        VocabWord(
          id: 'w-21b-1',
          word: 'kingdom',
          phoneticHint: 'A country that has a king or queen as its leader',
          imagePaths: ['assets/starter_images/u21b_1.jpg'],
        ),
        VocabWord(
          id: 'w-21b-2',
          word: 'crown',
          phoneticHint: 'To make someone a king or queen (the kingdom crowned him)',
          imagePaths: ['assets/starter_images/u21b_1.jpg'],
        ),
        VocabWord(
          id: 'w-21b-3',
          word: 'event',
          phoneticHint: 'A situation that happened in the past and is important',
          imagePaths: ['assets/starter_images/u21b_1.jpg'],
        ),
        VocabWord(
          id: 'w-21b-4',
          word: 'historical',
          phoneticHint: 'About the past or history (historical events)',
          imagePaths: ['assets/starter_images/u21b_1.jpg'],
        ),
        VocabWord(
          id: 'w-21b-5',
          word: 'memory',
          phoneticHint: 'Something that we remember from the past',
          imagePaths: ['assets/starter_images/u21b_1.jpg'],
        ),
        VocabWord(
          id: 'w-21b-6',
          word: 'importance',
          phoneticHint: 'Something that is important (the importance of Buddhism)',
          imagePaths: ['assets/starter_images/u21b_1.jpg'],
        ),
        VocabWord(
          id: 'w-21b-7',
          word: 'income',
          phoneticHint: 'The money we get after selling products',
          imagePaths: ['assets/starter_images/u21b_1.jpg'],
        ),
      ],
    ),
    VocabCategory(
      id: 'cat-21b-chenla-verbs',
      name: '21B: Chenla Figures & Verbs',
      bookName: 'Unit 21B',
      description:
          'Unit 21B (Pages 115–116): Chenla kings, religions, and regular/irregular V2 verbs.',
      coverImagePath: 'assets/starter_images/u21b_2.jpg',
      accessCode: '2112',
      words: [
        VocabWord(
          id: 'w-21b-8',
          word: 'Chenla',
          phoneticHint: 'Kingdom that took over Funan in the 6th–7th century AD; later Water & Land Chenla',
          imagePaths: ['assets/starter_images/u21b_2.jpg'],
        ),
        VocabWord(
          id: 'w-21b-9',
          word: 'Shaivism',
          phoneticHint: 'Part of Hinduism followed by King Bhavavarman I; its god is Siva',
          imagePaths: ['assets/starter_images/u21b_2.jpg'],
        ),
        VocabWord(
          id: 'w-21b-10',
          word: 'fought',
          phoneticHint: 'Irregular V2 of fight (King Bhavavarman I fought and took over Funan)',
          imagePaths: ['assets/starter_images/u21b_2.jpg'],
        ),
        VocabWord(
          id: 'w-21b-11',
          word: 'won',
          phoneticHint: 'Irregular V2 of win (won the war around the 6th or 7th century AD)',
          imagePaths: ['assets/starter_images/u21b_2.jpg'],
        ),
        VocabWord(
          id: 'w-21b-12',
          word: 'destroyed',
          phoneticHint: 'Regular V2 of destroy (wars from the inside destroyed the kingdom)',
          imagePaths: ['assets/starter_images/u21b_2.jpg'],
        ),
        VocabWord(
          id: 'w-21b-13',
          word: 'meant',
          phoneticHint: 'Irregular V2 of mean (Buddhism meant nothing to Bhavavarman I)',
          imagePaths: ['assets/starter_images/u21b_2.jpg'],
        ),
        VocabWord(
          id: 'w-21b-14',
          word: 'kept',
          phoneticHint: 'Irregular V2 of keep (they kept fighting each other)',
          imagePaths: ['assets/starter_images/u21b_2.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 22A VOCABULARY CATEGORIES
    // =========================================================================
    VocabCategory(
      id: 'cat-22a-monarchy-terms',
      name: '22A: Monarchy & Royal Family',
      bookName: 'Unit 22A',
      description:
          'Unit 22A (Page 117): Core monarchy vocabulary from Activity 2A and listening.',
      coverImagePath: 'assets/starter_images/u22a_1.jpg',
      accessCode: '2201',
      words: [
        VocabWord(
          id: 'w-22a-1',
          word: 'monarchy',
          phoneticHint: 'A system of government having a king or queen',
          imagePaths: ['assets/starter_images/u22a_1.jpg'],
        ),
        VocabWord(
          id: 'w-22a-2',
          word: 'heir',
          phoneticHint: 'Someone who continues to do the work of someone important who has died',
          imagePaths: ['assets/starter_images/u22a_1.jpg'],
        ),
        VocabWord(
          id: 'w-22a-3',
          word: 'throne',
          phoneticHint: 'Being a ruler (inherited the throne when he was 18 years old)',
          imagePaths: ['assets/starter_images/u22a_1.jpg'],
        ),
        VocabWord(
          id: 'w-22a-4',
          word: 'royal family',
          phoneticHint: 'The king, queen and other members of their family',
          imagePaths: ['assets/starter_images/u22a_1.jpg'],
        ),
        VocabWord(
          id: 'w-22a-5',
          word: 'respectful',
          phoneticHint: 'Polite and showing respect (people bow their heads around royalty)',
          imagePaths: ['assets/starter_images/u22a_1.jpg'],
        ),
        VocabWord(
          id: 'w-22a-6',
          word: 'generation',
          phoneticHint: 'Parents passing the throne to children generation after generation',
          imagePaths: ['assets/starter_images/u22a_1.jpg'],
        ),
      ],
    ),
    VocabCategory(
      id: 'cat-22a-royal-verbs',
      name: '22A: Royal Biographies & Verbs',
      bookName: 'Unit 22A',
      description:
          'Unit 22A (Pages 118–119): Verbs and milestones from King Sihanouk and Queen Mother Monineath.',
      coverImagePath: 'assets/starter_images/u22a_2.jpg',
      accessCode: '2202',
      words: [
        VocabWord(
          id: 'w-22a-7',
          word: 'admired',
          phoneticHint: 'Regular V2 of admire (King Sihanouk was admired by many Cambodians)',
          imagePaths: ['assets/starter_images/u22a_2.jpg'],
        ),
        VocabWord(
          id: 'w-22a-8',
          word: 'cared',
          phoneticHint: 'Regular V2 of care (He cared deeply about his people)',
          imagePaths: ['assets/starter_images/u22a_2.jpg'],
        ),
        VocabWord(
          id: 'w-22a-9',
          word: 'became',
          phoneticHint: 'Irregular V2 of become (His eldest son became co-prime minister in 1993)',
          imagePaths: ['assets/starter_images/u22a_2.jpg'],
        ),
        VocabWord(
          id: 'w-22a-10',
          word: 'produced',
          phoneticHint: 'Regular V2 of produce (He produced many films throughout his lifetime)',
          imagePaths: ['assets/starter_images/u22a_2.jpg'],
        ),
        VocabWord(
          id: 'w-22a-11',
          word: 'built',
          phoneticHint: 'Irregular V2 of build (built a statue of King Sihanouk in 2013)',
          imagePaths: ['assets/starter_images/u22a_2.jpg'],
        ),
        VocabWord(
          id: 'w-22a-12',
          word: 'married',
          phoneticHint: 'Regular V2 of marry (Queen Monineath married King Sihanouk in 1952)',
          imagePaths: ['assets/starter_images/u22a_2.jpg'],
        ),
        VocabWord(
          id: 'w-22a-13',
          word: 'returned',
          phoneticHint: 'Regular V2 of return (returned to Cambodia in 1991)',
          imagePaths: ['assets/starter_images/u22a_2.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 22B VOCABULARY CATEGORIES
    // =========================================================================
    VocabCategory(
      id: 'cat-22b-royal-stories',
      name: '22B: Queen Elizabeth II Stories',
      bookName: 'Unit 22B',
      description:
          'Unit 22B (Pages 120–121): Vocabulary from Queen Elizabeth II\'s life and three true stories.',
      coverImagePath: 'assets/starter_images/u22b_1.jpg',
      accessCode: '2211',
      words: [
        VocabWord(
          id: 'w-22b-1',
          word: 'monarch',
          phoneticHint: 'King or queen (longest serving monarch ever in Britain)',
          imagePaths: ['assets/starter_images/u22b_1.jpg'],
        ),
        VocabWord(
          id: 'w-22b-2',
          word: 'recognise',
          phoneticHint: 'Know someone when you see them (the American tourists didn\'t recognise her)',
          imagePaths: ['assets/starter_images/u22b_1.jpg'],
        ),
        VocabWord(
          id: 'w-22b-3',
          word: 'outfit',
          phoneticHint: 'Set of clothes worn together (an all black outfit)',
          imagePaths: ['assets/starter_images/u22b_1.jpg'],
        ),
        VocabWord(
          id: 'w-22b-4',
          word: 'priest',
          phoneticHint: 'Religious leader (she was having dinner with some priests)',
          imagePaths: ['assets/starter_images/u22b_1.jpg'],
        ),
        VocabWord(
          id: 'w-22b-5',
          word: 'nervous',
          phoneticHint: 'Worried or anxious (the priest sitting next to her was nervous)',
          imagePaths: ['assets/starter_images/u22b_1.jpg'],
        ),
        VocabWord(
          id: 'w-22b-6',
          word: 'biscuits',
          phoneticHint: 'Small baked snacks (the silver plate held dog biscuits)',
          imagePaths: ['assets/starter_images/u22b_1.jpg'],
        ),
      ],
    ),
    VocabCategory(
      id: 'cat-22b-actions-interrupt',
      name: '22B: Actions & Bear Story',
      bookName: 'Unit 22B',
      description:
          'Unit 22B (Pages 121–122): Past continuous actions and Prince William\'s bear-costume story.',
      coverImagePath: 'assets/starter_images/u22b_2.jpg',
      accessCode: '2212',
      words: [
        VocabWord(
          id: 'w-22b-7',
          word: 'costume',
          phoneticHint: 'Special clothes to look like someone or an animal (special bear costume)',
          imagePaths: ['assets/starter_images/u22b_2.jpg'],
        ),
        VocabWord(
          id: 'w-22b-8',
          word: 'mask',
          phoneticHint: 'Cover worn over the face (he took his mask off)',
          imagePaths: ['assets/starter_images/u22b_2.jpg'],
        ),
        VocabWord(
          id: 'w-22b-9',
          word: 'violin',
          phoneticHint: 'Stringed musical instrument (the bear was playing the violin)',
          imagePaths: ['assets/starter_images/u22b_2.jpg'],
        ),
        VocabWord(
          id: 'w-22b-10',
          word: 'practise',
          phoneticHint: 'Do an activity regularly to improve (wanted to practise before the show)',
          imagePaths: ['assets/starter_images/u22b_2.jpg'],
        ),
        VocabWord(
          id: 'w-22b-11',
          word: 'travelling',
          phoneticHint: 'Past continuous verb (she was travelling in Kenya when her father died)',
          imagePaths: ['assets/starter_images/u22b_2.jpg'],
        ),
        VocabWord(
          id: 'w-22b-12',
          word: 'delivered',
          phoneticHint: 'Brought to someone (a black dress was delivered to her at the airport)',
          imagePaths: ['assets/starter_images/u22b_2.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 23A VOCABULARY CATEGORIES
    // =========================================================================
    VocabCategory(
      id: 'cat-23a-ancient-wonders',
      name: '23A: Ancient Wonders & People',
      bookName: 'Unit 23A',
      description:
          'Unit 23A (Pages 123–125): Famous ancient monuments and historical builders.',
      coverImagePath: 'assets/starter_images/u23a_1.jpg',
      accessCode: '2301',
      words: [
        VocabWord(
          id: 'w-23a-1',
          word: 'Colosseum',
          phoneticHint: 'Ancient amphitheatre in Rome, Italy, built between 72 and 80 AD',
          imagePaths: ['assets/starter_images/u23a_1.jpg'],
        ),
        VocabWord(
          id: 'w-23a-2',
          word: 'amphitheatre',
          phoneticHint: 'Open round building with seats rising in rows for entertainment',
          imagePaths: ['assets/starter_images/u23a_1.jpg'],
        ),
        VocabWord(
          id: 'w-23a-3',
          word: 'pyramids',
          phoneticHint: 'Ancient Egyptian stone tombs in Giza built around 2600 BC',
          imagePaths: ['assets/starter_images/u23a_1.jpg'],
        ),
        VocabWord(
          id: 'w-23a-4',
          word: 'pharaoh',
          phoneticHint: 'A king or queen of Ancient Egypt (pronounced fair-oh)',
          imagePaths: ['assets/starter_images/u23a_1.jpg'],
        ),
        VocabWord(
          id: 'w-23a-5',
          word: 'slaves',
          phoneticHint: 'People owned by others and made to work hard for no money',
          imagePaths: ['assets/starter_images/u23a_1.jpg'],
        ),
        VocabWord(
          id: 'w-23a-6',
          word: 'craftsmen',
          phoneticHint: 'People who are very good at making things with their hands',
          imagePaths: ['assets/starter_images/u23a_1.jpg'],
        ),
        VocabWord(
          id: 'w-23a-7',
          word: 'Taj Mahal',
          phoneticHint: 'Famous white stone monument in Agra, India (1632–1653)',
          imagePaths: ['assets/starter_images/u23a_1.jpg'],
        ),
      ],
    ),
    VocabCategory(
      id: 'cat-23a-materials-actions',
      name: '23A: Building & Passive Verbs',
      bookName: 'Unit 23A',
      description:
          'Unit 23A (Pages 123–125): Materials, events, and V3 participles used in passive descriptions.',
      coverImagePath: 'assets/starter_images/u23a_2.jpg',
      accessCode: '2302',
      words: [
        VocabWord(
          id: 'w-23a-8',
          word: 'constructed',
          phoneticHint: 'Built (constructed from wood, stone and other materials)',
          imagePaths: ['assets/starter_images/u23a_2.jpg'],
        ),
        VocabWord(
          id: 'w-23a-9',
          word: 'damaged',
          phoneticHint: 'Harmed or broken (damaged by fires, earthquakes, or a storm)',
          imagePaths: ['assets/starter_images/u23a_2.jpg'],
        ),
        VocabWord(
          id: 'w-23a-10',
          word: 'repaired',
          phoneticHint: 'Fixed after damage (it was repaired after the damage)',
          imagePaths: ['assets/starter_images/u23a_2.jpg'],
        ),
        VocabWord(
          id: 'w-23a-11',
          word: 'stolen',
          phoneticHint: 'V3 of steal (some materials were stolen by thieves)',
          imagePaths: ['assets/starter_images/u23a_2.jpg'],
        ),
        VocabWord(
          id: 'w-23a-12',
          word: 'earthquakes',
          phoneticHint: 'Sudden strong shaking of the ground that damaged the Colosseum',
          imagePaths: ['assets/starter_images/u23a_2.jpg'],
        ),
        VocabWord(
          id: 'w-23a-13',
          word: 'jewellery',
          phoneticHint: 'Precious objects put inside the pyramids with the pharaohs',
          imagePaths: ['assets/starter_images/u23a_2.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 23B VOCABULARY CATEGORIES
    // =========================================================================
    VocabCategory(
      id: 'cat-23b-modern-wonders',
      name: '23B: Architecture Vocabulary',
      bookName: 'Unit 23B',
      description:
          'Unit 23B (Pages 126–127): Core modern building vocabulary from Activity 2B.',
      coverImagePath: 'assets/starter_images/u23b_1.jpg',
      accessCode: '2311',
      words: [
        VocabWord(
          id: 'w-23b-1',
          word: 'recognisable',
          phoneticHint: 'Easy to see what it is',
          imagePaths: ['assets/starter_images/u23b_1.jpg'],
        ),
        VocabWord(
          id: 'w-23b-2',
          word: 'architect',
          phoneticHint: 'A person who designs buildings (e.g. Adrian Smith)',
          imagePaths: ['assets/starter_images/u23b_1.jpg'],
        ),
        VocabWord(
          id: 'w-23b-3',
          word: 'construction',
          phoneticHint: 'The process of building something',
          imagePaths: ['assets/starter_images/u23b_1.jpg'],
        ),
        VocabWord(
          id: 'w-23b-4',
          word: 'venue',
          phoneticHint: 'A place to hold events (concerts and music events)',
          imagePaths: ['assets/starter_images/u23b_1.jpg'],
        ),
        VocabWord(
          id: 'w-23b-5',
          word: 'competition',
          phoneticHint: 'An event where you try to win against other people',
          imagePaths: ['assets/starter_images/u23b_1.jpg'],
        ),
        VocabWord(
          id: 'w-23b-6',
          word: 'completed',
          phoneticHint: 'A formal word for "finished"',
          imagePaths: ['assets/starter_images/u23b_1.jpg'],
        ),
      ],
    ),
    VocabCategory(
      id: 'cat-23b-facts-figures',
      name: '23B: Modern Landmarks & Details',
      bookName: 'Unit 23B',
      description:
          'Unit 23B (Pages 126–128): Additional key words from the Sydney Opera House, Burj Khalifa, and Eiffel Tower.',
      coverImagePath: 'assets/starter_images/u23b_2.jpg',
      accessCode: '2312',
      words: [
        VocabWord(
          id: 'w-23b-7',
          word: 'design',
          phoneticHint: 'Draw how a building will look',
          imagePaths: ['assets/starter_images/u23b_2.jpg'],
        ),
        VocabWord(
          id: 'w-23b-8',
          word: 'annually',
          phoneticHint: 'Every year (visited by 7 million people annually)',
          imagePaths: ['assets/starter_images/u23b_2.jpg'],
        ),
        VocabWord(
          id: 'w-23b-9',
          word: 'expected',
          phoneticHint: 'Thought that something would happen (expected to cost \$7 million)',
          imagePaths: ['assets/starter_images/u23b_2.jpg'],
        ),
        VocabWord(
          id: 'w-23b-10',
          word: 'the late 1940s',
          phoneticHint: 'The years from 1947–1949',
          imagePaths: ['assets/starter_images/u23b_2.jpg'],
        ),
        VocabWord(
          id: 'w-23b-11',
          word: 'located',
          phoneticHint: 'Situated in a place (located in Dubai / Sydney / Paris)',
          imagePaths: ['assets/starter_images/u23b_2.jpg'],
        ),
        VocabWord(
          id: 'w-23b-12',
          word: 'iron',
          phoneticHint: 'Strong metal the Eiffel Tower is made of',
          imagePaths: ['assets/starter_images/u23b_2.jpg'],
        ),
      ],
    ),
  ],
  games: [
    // =========================================================================
    // UNIT 21A GAMES
    // =========================================================================
    const UnitGameDefinition(
      id: 'game_21a_1',
      unitId: '21A',
      gameNumber: 1,
      title: 'Game 21A-1: Regular vs Irregular Past Simple Sorter',
      pdfReference: 'Unit 21A • Book Pages 112–113, Activities 3A & 4A',
      description:
          'Sort past simple verbs from the Funan reading and Roth\'s voicemail into Regular (-ed/-d/-ied) or Irregular!',
      icon: Icons.view_column_rounded,
      cardColor: Color(0xFFEFF6FF),
    ),
    const UnitGameDefinition(
      id: 'game_21a_2',
      unitId: '21A',
      gameNumber: 2,
      title: 'Game 21A-2: Funan Era & Roth\'s Voicemail Detective',
      pdfReference: 'Unit 21A • Book Pages 111–113, Activities 1A, 2A–C & 4B',
      description:
          'Solve clues about Funan history, Queen Soma, Chinese accounts, and past simple grammar!',
      icon: Icons.account_balance_rounded,
      cardColor: Color(0xFFF0FDF4),
    ),
    const UnitGameDefinition(
      id: 'game_21a_3',
      unitId: '21A',
      gameNumber: 3,
      title: 'Game 21A-3: Grammar Extension',
      pdfReference: 'Unit 21A • Grammar Extension',
      description:
          "Build positive, negative (didn't + V1), and question (did + V1) past simple sentences!",
      icon: Icons.build_rounded,
      cardColor: Color(0xFFFEF3C7),
    ),
    const UnitGameDefinition(
      id: 'game_21a_4',
      unitId: '21A',
      gameNumber: 4,
      title: 'Game 21A-4: Vocabulary Extension',
      pdfReference: 'Unit 21A • Vocabulary Extension',
      description:
          'Unscramble 10 fresh ancient history & trade vocabulary words!',
      icon: Icons.spellcheck_rounded,
      cardColor: Color(0xFFFAF5FF),
    ),
    const UnitGameDefinition(
      id: 'game_21a_5',
      unitId: '21A',
      gameNumber: 5,
      title: 'Game 21A-5: Read-Along Voice Accuracy (Funan & Roth)',
      pdfReference: 'Unit 21A • Book Pages 111–113 (2 Passages • Accuracy % + pts)',
      description:
          'Read the Funan reading text and Roth\'s voicemail to Kosal aloud with voice recognition!',
      icon: Icons.record_voice_over_rounded,
      cardColor: Color(0xFFFFF1F2),
    ),

    // =========================================================================
    // UNIT 21B GAMES
    // =========================================================================
    const UnitGameDefinition(
      id: 'game_21b_1',
      unitId: '21B',
      gameNumber: 1,
      title: 'Game 21B-1: Chenla Verbs: Regular vs Irregular Sorter',
      pdfReference: 'Unit 21B • Book Page 116, Activity 4',
      description:
          'Sort the past simple verbs from Kosal & Lynn\'s conversation into the Regular or Irregular box!',
      icon: Icons.view_column_rounded,
      cardColor: Color(0xFFEFF6FF),
    ),
    const UnitGameDefinition(
      id: 'game_21b_2',
      unitId: '21B',
      gameNumber: 2,
      title: 'Game 21B-2: Chenla Kingdom Detective',
      pdfReference: 'Unit 21B • Book Pages 114–116, Activities 2A, 3A & 3C',
      description:
          'Investigate King Bhavavarman I, Mahendravarman, Shaivism, and Water & Land Chenla!',
      icon: Icons.history_edu_rounded,
      cardColor: Color(0xFFF0FDF4),
    ),
    const UnitGameDefinition(
      id: 'game_21b_3',
      unitId: '21B',
      gameNumber: 3,
      title: 'Game 21B-3: Grammar Extension',
      pdfReference: 'Unit 21B • Grammar Extension',
      description:
          'Regular (-d/-ed/-ied) and irregular V2 past simple sentences in brand-new historical contexts!',
      icon: Icons.build_rounded,
      cardColor: Color(0xFFFEF3C7),
    ),
    const UnitGameDefinition(
      id: 'game_21b_4',
      unitId: '21B',
      gameNumber: 4,
      title: 'Game 21B-4: Vocabulary Extension',
      pdfReference: 'Unit 21B • Vocabulary Extension',
      description:
          'Unscramble 10 fresh kingdom, heritage & historical discovery words!',
      icon: Icons.spellcheck_rounded,
      cardColor: Color(0xFFFAF5FF),
    ),
    const UnitGameDefinition(
      id: 'game_21b_5',
      unitId: '21B',
      gameNumber: 5,
      title: 'Game 21B-5: Read-Along Voice Accuracy (Kosal & Lynn)',
      pdfReference: 'Unit 21B • Book Page 115 (2 Passages • Accuracy % + pts)',
      description:
          'Read Kosal & Lynn\'s conversation about the Chenla era aloud with voice recognition!',
      icon: Icons.record_voice_over_rounded,
      cardColor: Color(0xFFFFF1F2),
    ),

    // =========================================================================
    // UNIT 22A GAMES
    // =========================================================================
    const UnitGameDefinition(
      id: 'game_22a_1',
      unitId: '22A',
      gameNumber: 1,
      title: 'Game 22A-1: Monarchy Verbs: Regular (R) vs Irregular (IR)',
      pdfReference: 'Unit 22A • Book Pages 118–119, Activities 3A, 3B & 5A',
      description:
          'Sort the verbs from King Sihanouk and Queen Monineath\'s biographies into Regular or Irregular!',
      icon: Icons.view_column_rounded,
      cardColor: Color(0xFFEFF6FF),
    ),
    const UnitGameDefinition(
      id: 'game_22a_2',
      unitId: '22A',
      gameNumber: 2,
      title: 'Game 22A-2: Cambodian Monarchy Detective',
      pdfReference: 'Unit 22A • Book Pages 117–119, Activities 2A, 4 & 5',
      description:
          'Solve clues about monarchy definitions, King Sihanouk\'s life, and Queen Mother Monineath\'s timeline!',
      icon: Icons.workspace_premium_rounded,
      cardColor: Color(0xFFF0FDF4),
    ),
    const UnitGameDefinition(
      id: 'game_22a_3',
      unitId: '22A',
      gameNumber: 3,
      title: 'Game 22A-3: Grammar Extension',
      pdfReference: 'Unit 22A • Grammar Extension',
      description:
          'Past simple biography sentences (was/were born, regular & irregular V2) in fresh contexts!',
      icon: Icons.build_rounded,
      cardColor: Color(0xFFFEF3C7),
    ),
    const UnitGameDefinition(
      id: 'game_22a_4',
      unitId: '22A',
      gameNumber: 4,
      title: 'Game 22A-4: Vocabulary Extension',
      pdfReference: 'Unit 22A • Vocabulary Extension',
      description:
          'Unscramble 10 fresh monarchy, leadership & biography words!',
      icon: Icons.spellcheck_rounded,
      cardColor: Color(0xFFFAF5FF),
    ),
    const UnitGameDefinition(
      id: 'game_22a_5',
      unitId: '22A',
      gameNumber: 5,
      title: 'Game 22A-5: Read-Along Voice Accuracy (Royal Biographies)',
      pdfReference: 'Unit 22A • Book Pages 117–119 (2 Passages • Accuracy % + pts)',
      description:
          'Read about the monarchy system, King Sihanouk, and Queen Mother Monineath aloud!',
      icon: Icons.record_voice_over_rounded,
      cardColor: Color(0xFFFFF1F2),
    ),

    // =========================================================================
    // UNIT 22B GAMES
    // =========================================================================
    const UnitGameDefinition(
      id: 'game_22b_1',
      unitId: '22B',
      gameNumber: 1,
      title: 'Game 22B-1: Past Continuous vs Past Simple Sorter',
      pdfReference: 'Unit 22B • Book Pages 121–122, Look Box, Activities 3 & 5',
      description:
          'Sort clauses into Longer Background Action (Past Continuous) or Short Interrupting Action (Past Simple)!',
      icon: Icons.view_column_rounded,
      cardColor: Color(0xFFEFF6FF),
    ),
    const UnitGameDefinition(
      id: 'game_22b_2',
      unitId: '22B',
      gameNumber: 2,
      title: 'Game 22B-2: Queen Elizabeth II & Park Picture Detective',
      pdfReference: 'Unit 22B • Book Pages 120–122, Activities 1B, 2A–B & 4A–B',
      description:
          'Check Queen Elizabeth II\'s true stories and answer the park picture past continuous questions!',
      icon: Icons.castle_rounded,
      cardColor: Color(0xFFF0FDF4),
    ),
    const UnitGameDefinition(
      id: 'game_22b_3',
      unitId: '22B',
      gameNumber: 3,
      title: 'Game 22B-3: Grammar Extension',
      pdfReference: 'Unit 22B • Grammar Extension',
      description:
          'Past continuous (was/were + -ing) interrupted by past simple (when/while) in fresh stories!',
      icon: Icons.build_rounded,
      cardColor: Color(0xFFFEF3C7),
    ),
    const UnitGameDefinition(
      id: 'game_22b_4',
      unitId: '22B',
      gameNumber: 4,
      title: 'Game 22B-4: Vocabulary Extension',
      pdfReference: 'Unit 22B • Vocabulary Extension',
      description:
          'Unscramble 10 fresh storytelling, palace & event words!',
      icon: Icons.spellcheck_rounded,
      cardColor: Color(0xFFFAF5FF),
    ),
    const UnitGameDefinition(
      id: 'game_22b_5',
      unitId: '22B',
      gameNumber: 5,
      title: 'Game 22B-5: Read-Along Voice Accuracy (Royal Stories & Bear)',
      pdfReference: 'Unit 22B • Book Pages 120–122 (2 Passages • Accuracy % + pts)',
      description:
          'Read Queen Elizabeth II\'s true stories and the Prince William bear story aloud!',
      icon: Icons.record_voice_over_rounded,
      cardColor: Color(0xFFFFF1F2),
    ),

    // =========================================================================
    // UNIT 23A GAMES
    // =========================================================================
    const UnitGameDefinition(
      id: 'game_23a_1',
      unitId: '23A',
      gameNumber: 1,
      title: 'Game 23A-1: Present Passive vs Past Passive Sorter',
      pdfReference: 'Unit 23A • Book Pages 123–125, Activities 2, 3, 4 & 5',
      description:
          'Sort sentences about the Colosseum, Pyramids, and Taj Mahal into Present Passive (is/are + V3) or Past Passive (was/were + V3)!',
      icon: Icons.view_column_rounded,
      cardColor: Color(0xFFEFF6FF),
    ),
    const UnitGameDefinition(
      id: 'game_23a_2',
      unitId: '23A',
      gameNumber: 2,
      title: 'Game 23A-2: Ancient Wonders Detective',
      pdfReference: 'Unit 23A • Book Pages 123–125, Activities 2, 3, 4 & 5',
      description:
          'Solve clues about the Colosseum, the Pyramids of Giza, the Taj Mahal, and passive grammar rules!',
      icon: Icons.museum_rounded,
      cardColor: Color(0xFFF0FDF4),
    ),
    const UnitGameDefinition(
      id: 'game_23a_3',
      unitId: '23A',
      gameNumber: 3,
      title: 'Game 23A-3: Grammar Extension',
      pdfReference: 'Unit 23A • Grammar Extension',
      description:
          'Present simple passive (is/are + V3) and past simple passive (was/were + V3) with brand-new world landmarks!',
      icon: Icons.build_rounded,
      cardColor: Color(0xFFFEF3C7),
    ),
    const UnitGameDefinition(
      id: 'game_23a_4',
      unitId: '23A',
      gameNumber: 4,
      title: 'Game 23A-4: Vocabulary Extension',
      pdfReference: 'Unit 23A • Vocabulary Extension',
      description:
          'Unscramble 10 fresh ancient monument & building-material words!',
      icon: Icons.spellcheck_rounded,
      cardColor: Color(0xFFFAF5FF),
    ),
    const UnitGameDefinition(
      id: 'game_23a_5',
      unitId: '23A',
      gameNumber: 5,
      title: 'Game 23A-5: Read-Along Voice Accuracy (Colosseum & Pyramids)',
      pdfReference: 'Unit 23A • Book Pages 123 & 125 (2 Passages • Accuracy % + pts)',
      description:
          'Read the Colosseum and Pyramids of Giza fact sheets aloud with voice recognition!',
      icon: Icons.record_voice_over_rounded,
      cardColor: Color(0xFFFFF1F2),
    ),

    // =========================================================================
    // UNIT 23B GAMES
    // =========================================================================
    const UnitGameDefinition(
      id: 'game_23b_1',
      unitId: '23B',
      gameNumber: 1,
      title: 'Game 23B-1: Three Modern Wonders Fact Sorter',
      pdfReference: 'Unit 23B • Book Pages 126–128, Activities 1, 2, 3 & 4',
      description:
          'Sort facts into Sydney Opera House, Eiffel Tower, or Burj Khalifa!',
      icon: Icons.view_column_rounded,
      cardColor: Color(0xFFEFF6FF),
    ),
    const UnitGameDefinition(
      id: 'game_23b_2',
      unitId: '23B',
      gameNumber: 2,
      title: 'Game 23B-2: Modern Buildings & Architecture Detective',
      pdfReference: 'Unit 23B • Book Pages 126–127, Activities 1, 2A–B & 3',
      description:
          'Match architecture definitions and answer questions from the Sydney Opera House & Burj Khalifa texts!',
      icon: Icons.location_city_rounded,
      cardColor: Color(0xFFF0FDF4),
    ),
    const UnitGameDefinition(
      id: 'game_23b_3',
      unitId: '23B',
      gameNumber: 3,
      title: 'Game 23B-3: Grammar Extension',
      pdfReference: 'Unit 23B • Grammar Extension',
      description:
          'Present and past passive questions & answers about modern engineering landmarks!',
      icon: Icons.build_rounded,
      cardColor: Color(0xFFFEF3C7),
    ),
    const UnitGameDefinition(
      id: 'game_23b_4',
      unitId: '23B',
      gameNumber: 4,
      title: 'Game 23B-4: Vocabulary Extension',
      pdfReference: 'Unit 23B • Vocabulary Extension',
      description:
          'Unscramble 10 fresh modern architecture & construction words!',
      icon: Icons.spellcheck_rounded,
      cardColor: Color(0xFFFAF5FF),
    ),
    const UnitGameDefinition(
      id: 'game_23b_5',
      unitId: '23B',
      gameNumber: 5,
      title: 'Game 23B-5: Read-Along Voice Accuracy (Modern Wonders)',
      pdfReference: 'Unit 23B • Book Pages 126–128 (2 Passages • Accuracy % + pts)',
      description:
          'Read the Sydney Opera House radio script and Burj Khalifa encyclopedia text aloud!',
      icon: Icons.record_voice_over_rounded,
      cardColor: Color(0xFFFFF1F2),
    ),
  ],
  gameSpecsById: {
    // =========================================================================
    // UNIT 21A GAME SPECS
    // =========================================================================
    'game_21a_1': const SorterGameSpec(
      title: 'Regular vs Irregular Past Simple Sorter',
      subtitle: 'Unit 21A • Book Pages 112–113 (Activities 3A & 4A)',
      instructions:
          'Tap whether each past simple verb from Funan & Roth\'s voicemail is Regular (-d/-ed/-ied) or Irregular!',
      completionTitle: 'Funan Past Verbs Sorted!',
      completionSubtitle:
          'You sorted all 12 regular and irregular past simple verbs from Unit 21A!',
      autoSpeakOnShow: true,
      categories: [
        SorterCategory(
          id: 'regular',
          label: 'Regular (-d / -ed / -ied)',
          colorHex: '#10B981',
          iconName: 'check',
        ),
        SorterCategory(
          id: 'irregular',
          label: 'Irregular (Changes Form)',
          colorHex: '#4F46E5',
          iconName: 'history',
        ),
      ],
      items: [
        SorterItem(
          text: 'began (from begin)',
          hint: 'The Funan era began in the first century AD.',
          correctCategoryId: 'irregular',
        ),
        SorterItem(
          text: 'ended (from end)',
          hint: 'Ended adds -ed to the base verb end.',
          correctCategoryId: 'regular',
        ),
        SorterItem(
          text: 'wanted (from want)',
          hint: 'They wanted to find some ports in Southeast Asia.',
          correctCategoryId: 'regular',
        ),
        SorterItem(
          text: 'sent (from send)',
          hint: 'China sent some of their people by ship.',
          correctCategoryId: 'irregular',
        ),
        SorterItem(
          text: 'stayed (from stay)',
          hint: 'Stayed adds -ed to stay.',
          correctCategoryId: 'regular',
        ),
        SorterItem(
          text: 'married (from marry)',
          hint: 'Marry changes -y to -ied: married.',
          correctCategoryId: 'regular',
        ),
        SorterItem(
          text: 'lost (from lose)',
          hint: 'Funan lost its huge income.',
          correctCategoryId: 'irregular',
        ),
        SorterItem(
          text: 'paid (from pay)',
          hint: 'The Chinese paid less attention to Funan.',
          correctCategoryId: 'irregular',
        ),
        SorterItem(
          text: 'improved (from improve)',
          hint: 'The economy improved a lot (+ d).',
          correctCategoryId: 'regular',
        ),
        SorterItem(
          text: 'fell (from fall)',
          hint: 'Fell is the irregular past form of fall.',
          correctCategoryId: 'irregular',
        ),
        SorterItem(
          text: 'continued (from continue)',
          hint: 'Queen Soma continued to take care of Funan.',
          correctCategoryId: 'regular',
        ),
        SorterItem(
          text: 'sold (from sell)',
          hint: 'I don\'t know what they sold to the Chinese people.',
          correctCategoryId: 'irregular',
        ),
      ],
    ),
    'game_21a_2': const QuizDetectiveGameSpec(
      title: 'Funan Era & Roth\'s Voicemail Detective',
      subtitle: 'Unit 21A • Book Pages 111–113 (Activities 1A, 2A–C & 4B)',
      instructions:
          'Use the Funan reading and Roth\'s voicemail to answer each history and grammar clue.',
      completionTitle: 'Unit 21A Detective Complete!',
      completionSubtitle:
          'You mastered Funan history facts, vocabulary, and past simple rules!',
      referenceBannerText:
          'Tip: Past simple describes completed past events. Positive = Subject + V2; Negative = didn\'t + V1; Question = did + subject + V1.',
      items: [
        QuizDetectiveItem(
          clueText: 'Activity 1A #1 (Page 111)',
          question: 'Which word means "a human society that has its own culture, way of life and good living conditions"?',
          choices: ['civilisation', 'account', 'trade', 'impact'],
          correctIndex: 0,
          explanation: 'Activity 1A: 1. civilisation = A. a human society with its own culture, way of life and good living conditions.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2A & 2B Question 1 (Pages 111–112)',
          question: 'When did the Funan era begin and end?',
          choices: [
            'From the first century AD to the sixth century AD',
            'From the sixth century AD to the eighth century AD',
            'From 1936 to 1991',
            'From 72 AD to 80 AD',
          ],
          correctIndex: 0,
          explanation: 'Activity 2B #1: The Funan era began in the first century AD and ended in the sixth century AD.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2A & 2B Question 2 (Pages 111–112)',
          question: 'Why did Chinese people come to Funan by ship?',
          choices: [
            'They wanted to find ports in Southeast Asia to buy and sell products',
            'They wanted to learn Sanskrit from Funanese monks',
            'They wanted to fight a war against Queen Soma',
            'They wanted to build a road from Indonesia',
          ],
          correctIndex: 0,
          explanation: 'Activity 2B #2: They wanted to find some ports in Southeast Asia to buy and sell products (trade).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2A & 2B Question 3 (Pages 111–112)',
          question: 'Why was Queen Soma significant?',
          choices: [
            'She was the first female leader of Funan and a powerful military chief',
            'She built a new trade road from Indonesia to China',
            'She wrote Chinese accounts about the word Phnom',
            'She was a fisherman and farmer in Funan',
          ],
          correctIndex: 0,
          explanation: 'Activity 2B #3: Queen Soma (Neang Neak / Liv Yi) was significant because she was the first female leader of Funan, and a powerful military chief.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2A Gap 5 & 2B Question 4 (Page 112)',
          question: 'What do some documents say about Funanese monks?',
          choices: [
            'They studied both Sanskrit and Buddhism',
            'They travelled by ship to Europe',
            'They wrote only in English',
            'They traded silk with Indonesia',
          ],
          correctIndex: 0,
          explanation: 'Activity 2B #4: Some documents say that some Funanese monks studied both Sanskrit and Buddhism.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2B Question 5 (Page 112)',
          question: 'What played a role in bringing the end of Funan around the sixth century AD?',
          choices: [
            'Losing its huge income from trading after a new road was made from Indonesia to China',
            'A volcanic eruption near Phnom',
            'Queen Soma leaving Funan for India',
            'Too many tourists visiting ports',
          ],
          correctIndex: 0,
          explanation: 'Activity 2B #5: After a new road was made from Indonesia to China, the Chinese paid less attention to Funan, so it lost its huge income from trading.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 1A #2 & #5 (Page 111)',
          question: 'In "a few in some Chinese accounts", what does "account" mean?',
          choices: [
            'A text or report to describe a past event',
            'A person who leads many soldiers',
            'The act of buying and selling things',
            'One point in time famous for events',
          ],
          correctIndex: 0,
          explanation: 'Activity 1A: 5. account (n) = B. a text or report to describe a past event.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2C Look Box (Page 112)',
          question: 'Which statement about the past simple tense is TRUE?',
          choices: [
            'The structure of a positive past simple sentence is Subject + V2 + object',
            'Past simple describes the future',
            'We add didn\'t + V2 in negative sentences',
            'We never use did in past simple questions',
          ],
          correctIndex: 0,
          explanation: 'Activity 2C: #1 is False (past simple describes the past); #2 is True (Subject + V2 + object).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4B Voicemail (Page 113)',
          question: 'In Roth\'s voicemail to Kosal, what were Funanese people mostly?',
          choices: [
            'Fishermen and farmers',
            'Soldiers and monks only',
            'Architects and sailors',
            'Teachers and writers',
          ],
          correctIndex: 0,
          explanation: 'Activity 4B Audioscript: "Firstly, Funanese people were fishermen and farmers."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4A & 4B Grammar (Page 113)',
          question: 'Complete Roth\'s negative sentence: "Queen Soma _______ the kingdom to Hun Tean at all."',
          choices: [
            'didn\'t give',
            'didn\'t gave',
            'not gave',
            'wasn\'t give',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 4A/4B: After "didn\'t", always use base verb V1 ("didn\'t give").',
        ),
      ],
    ),
    'game_21a_3': const SentenceBuilderGameSpec(
      title: 'Grammar Extension',
      subtitle: 'Unit 21A • Grammar Extension',
      instructions:
          "Build or choose accurate Past Simple positive (V2), negative (didn't + V1), and question (did + V1) sentences in brand-new history contexts!",
      completionTitle: 'Grammar Extension Complete!',
      completionSubtitle:
          'You mastered past simple positive, negative, and question forms!',
      items: [
        SentenceBuilderItem(
          prompt: 'Build a positive past simple sentence about ancient merchants:',
          wordTiles: ['Ancient', 'merchants', 'sailed', 'across', 'the', 'sea', '.'],
          answerSentence: 'Ancient merchants sailed across the sea.',
          explanation: 'Positive past simple uses Subject + V2 (sailed).',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the grammatically accurate negative past simple sentence:',
          choiceOptions: [
            "The farmers didn't used metal coins in that village.",
            "The farmers didn't use metal coins in that village.",
            'The farmers not used metal coins in that village.',
            "The farmers weren't use metal coins in that village.",
          ],
          correctChoiceIndex: 1,
          answerSentence: "The farmers didn't use metal coins in that village.",
          explanation: 'Negative past simple uses "didn\'t + base verb V1 (use)".',
        ),
        SentenceBuilderItem(
          prompt: 'Build a past simple question about what goods they traded:',
          wordTiles: ['What', 'goods', 'did', 'the', 'sailors', 'bring', '?'],
          answerSentence: 'What goods did the sailors bring?',
          explanation: 'Past simple question: Wh-word + did + subject + base verb V1 (bring)?',
        ),
        SentenceBuilderItem(
          prompt: 'Build a negative sentence about the ancient port:',
          wordTiles: ['The', 'storm', "didn't", 'damage', 'the', 'harbour', '.'],
          answerSentence: "The storm didn't damage the harbour.",
          explanation: 'After "didn\'t", always use base form V1 ("damage").',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the right past simple question and short answer:',
          choiceOptions: [
            'Did the scholars wrote on palm leaves? — Yes, they wrote.',
            'Did the scholars write on palm leaves? — Yes, they did.',
            'Were the scholars write on palm leaves? — Yes, they were.',
            'Did the scholars writed on palm leaves? — Yes, they did.',
          ],
          correctChoiceIndex: 1,
          answerSentence: 'Did the scholars write on palm leaves? — Yes, they did.',
          explanation: 'Use "Did + subject + V1 (write)?" and short answer "Yes, they did."',
        ),
        SentenceBuilderItem(
          prompt: 'Build a sentence with the irregular V2 of "teach":',
          wordTiles: ['Monks', 'taught', 'young', 'students', 'in', 'the', 'temple', '.'],
          answerSentence: 'Monks taught young students in the temple.',
          explanation: 'teach -> taught (irregular V2).',
        ),
        SentenceBuilderItem(
          prompt: 'Build a sentence with the irregular V2 of "build":',
          wordTiles: ['Workers', 'built', 'deep', 'canals', 'for', 'rice', 'fields', '.'],
          answerSentence: 'Workers built deep canals for rice fields.',
          explanation: 'build -> built (irregular V2).',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the sentence that correctly combines two past simple clauses:',
          choiceOptions: [
            'When the ships arrived, the traders sold silk and spices.',
            'When the ships arrive, the traders sold silk and spices.',
            'When the ships did arrived, the traders sell silk.',
            "When the ships arrived, the traders didn't sold silk.",
          ],
          correctChoiceIndex: 0,
          answerSentence: 'When the ships arrived, the traders sold silk and spices.',
          explanation: 'Both completed past actions use V2: "arrived" and "sold".',
        ),
        SentenceBuilderItem(
          prompt: 'Build a "Why did...?" question about the old city:',
          wordTiles: ['Why', 'did', 'people', 'leave', 'the', 'ancient', 'city', '?'],
          answerSentence: 'Why did people leave the ancient city?',
          explanation: 'Use "Why + did + subject + V1 (leave)?".',
        ),
        SentenceBuilderItem(
          prompt: 'Fix the mistake in "The general didn\'t led the army across the river.":',
          choiceOptions: [
            "The general didn't lead the army across the river.",
            "The general didn't leading the army across the river.",
            "The general wasn't lead the army across the river.",
            'The general not led the army across the river.',
          ],
          correctChoiceIndex: 0,
          answerSentence: "The general didn't lead the army across the river.",
          explanation: 'led is V2; after "didn\'t", use the base verb V1 "lead".',
        ),
      ],
    ),
    'game_21a_4': const WordScrambleGameSpec(
      title: 'Vocabulary Extension',
      subtitle: 'Unit 21A • Vocabulary Extension',
      instructions:
          'Unscramble 10 fresh ancient history and trade vocabulary words!',
      completionTitle: 'Vocabulary Extension Complete!',
      completionSubtitle:
          'You unscrambled all 10 extended ancient history words!',
      items: [
        WordScrambleItem(
          targetWord: 'artefact',
          clue: 'Ancient tool, coin, or pot made by humans and displayed in a museum',
          meaning: 'Ancient human-made object',
          imageAsset: 'assets/starter_images/u21a_1.jpg',
          hint: '8 letters: a r t _ f a _ t',
        ),
        WordScrambleItem(
          targetWord: 'merchant',
          clue: 'Person who buys and sells goods between different towns or countries',
          meaning: 'Trader / businessperson',
          imageAsset: 'assets/starter_images/u21a_1.jpg',
          hint: '8 letters: m e r _ h a _ t',
        ),
        WordScrambleItem(
          targetWord: 'empire',
          clue: 'Large group of countries or regions ruled by one powerful leader',
          meaning: 'Group of ruled lands',
          imageAsset: 'assets/starter_images/u21a_1.jpg',
          hint: '6 letters: e m _ i _ e',
        ),
        WordScrambleItem(
          targetWord: 'dynasty',
          clue: 'Line of hereditary rulers from the same family over many years',
          meaning: 'Ruling family line',
          imageAsset: 'assets/starter_images/u21a_1.jpg',
          hint: '7 letters: d y _ a s _ y',
        ),
        WordScrambleItem(
          targetWord: 'pottery',
          clue: 'Bowls, plates, and jars shaped from wet clay and baked hard',
          meaning: 'Clay bowls and jars',
          imageAsset: 'assets/starter_images/u21a_2.jpg',
          hint: '7 letters: p o _ t e _ y',
        ),
        WordScrambleItem(
          targetWord: 'century',
          clue: 'Period of one hundred years in history (such as 100 AD to 200 AD)',
          meaning: 'One hundred years',
          imageAsset: 'assets/starter_images/u21a_2.jpg',
          hint: '7 letters: c e n _ u _ y',
        ),
        WordScrambleItem(
          targetWord: 'scholar',
          clue: 'Educated person who studies ancient books, languages, and history',
          meaning: 'Learned researcher',
          imageAsset: 'assets/starter_images/u21a_2.jpg',
          hint: '7 letters: s c h _ l _ r',
        ),
        WordScrambleItem(
          targetWord: 'canal',
          clue: 'Man-made waterway dug to carry boats or water to farm fields',
          meaning: 'Artificial waterway',
          imageAsset: 'assets/starter_images/u21a_2.jpg',
          hint: '5 letters: c a _ a l',
        ),
        WordScrambleItem(
          targetWord: 'spice',
          clue: 'Plant seed or bark such as pepper or cinnamon traded by ancient ships',
          meaning: 'Flavouring plant product',
          imageAsset: 'assets/starter_images/u21a_1.jpg',
          hint: '5 letters: s p _ c e',
        ),
        WordScrambleItem(
          targetWord: 'scroll',
          clue: 'Long roll of paper or parchment with ancient writing on it',
          meaning: 'Rolled ancient document',
          imageAsset: 'assets/starter_images/u21a_2.jpg',
          hint: '6 letters: s c _ o l l',
        ),
      ],
    ),

    // =========================================================================
    // UNIT 21B GAME SPECS
    // =========================================================================
    'game_21b_1': const SorterGameSpec(
      title: 'Chenla Verbs: Regular vs Irregular Sorter',
      subtitle: 'Unit 21B • Book Page 116 (Activity 4)',
      instructions:
          'Sort the past simple verbs from Kosal & Lynn\'s conversation into Regular (-d/-ed/-ied) or Irregular!',
      completionTitle: 'Chenla Verbs Sorted!',
      completionSubtitle:
          'You sorted all 12 regular and irregular V2 verbs from Unit 21B!',
      autoSpeakOnShow: true,
      categories: [
        SorterCategory(
          id: 'regular',
          label: 'Regular (-d / -ed / -ied)',
          colorHex: '#10B981',
          iconName: 'check',
        ),
        SorterCategory(
          id: 'irregular',
          label: 'Irregular (Different V2)',
          colorHex: '#4F46E5',
          iconName: 'history',
        ),
      ],
      items: [
        SorterItem(
          text: 'showed (from show)',
          hint: 'Some accounts even showed that he might have been the grandson.',
          correctCategoryId: 'regular',
        ),
        SorterItem(
          text: 'studied (from study)',
          hint: 'Study changes -y to -ied: We studied about it this morning.',
          correctCategoryId: 'regular',
        ),
        SorterItem(
          text: 'crowned (from crown)',
          hint: 'The kingdom crowned him (+ ed).',
          correctCategoryId: 'regular',
        ),
        SorterItem(
          text: 'believed (from believe)',
          hint: 'Funan believed in Buddhism (+ d).',
          correctCategoryId: 'regular',
        ),
        SorterItem(
          text: 'destroyed (from destroy)',
          hint: 'The wars from the inside really destroyed the kingdom (+ ed).',
          correctCategoryId: 'regular',
        ),
        SorterItem(
          text: 'wanted (from want)',
          hint: 'Well, that\'s all I wanted to ask (+ ed).',
          correctCategoryId: 'regular',
        ),
        SorterItem(
          text: 'fought (from fight)',
          hint: 'Who fought and took over Funan?',
          correctCategoryId: 'irregular',
        ),
        SorterItem(
          text: 'took (from take)',
          hint: 'Took is the irregular V2 of take.',
          correctCategoryId: 'irregular',
        ),
        SorterItem(
          text: 'won (from win)',
          hint: 'King Bhavavarman I won the war.',
          correctCategoryId: 'irregular',
        ),
        SorterItem(
          text: 'meant (from mean)',
          hint: 'The importance of Buddhism meant nothing to him.',
          correctCategoryId: 'irregular',
        ),
        SorterItem(
          text: 'fell (from fall)',
          hint: 'Do you know one of the reasons why it fell?',
          correctCategoryId: 'irregular',
        ),
        SorterItem(
          text: 'kept (from keep)',
          hint: 'It was because they kept fighting each other.',
          correctCategoryId: 'irregular',
        ),
      ],
    ),
    'game_21b_2': const QuizDetectiveGameSpec(
      title: 'Chenla Kingdom Detective',
      subtitle: 'Unit 21B • Book Pages 114–116 (Activities 2A, 3A & 3C)',
      instructions:
          'Check Kosal & Lynn\'s conversation and Activity 2A definitions to solve each clue.',
      completionTitle: 'Chenla Detective Complete!',
      completionSubtitle:
          'You mastered Chenla history, vocabulary definitions, and Past Simple grammar!',
      referenceBannerText:
          'Key Facts: King Bhavavarman I took over Funan (6th/7th century AD), followed Shaivism, and Chenla later split into Water & Land Chenla (~707 AD).',
      items: [
        QuizDetectiveItem(
          clueText: 'Activity 2A #1 (Page 114)',
          question: 'Which verb means "to make someone a king or queen"?',
          choices: ['crown', 'event', 'memory', 'kingdom'],
          correctIndex: 0,
          explanation: 'Activity 2A: 1. crown ("the kingdom crowned him").',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2A #3 & #4 (Page 114)',
          question: 'Which word means "something that we remember from the past"?',
          choices: ['memory', 'historical', 'importance', 'event'],
          correctIndex: 0,
          explanation: 'Activity 2A: 4. memory = something that we remember from the past.',
        ),
        QuizDetectiveItem(
          clueText: 'Past Simple Grammar #1 (fight → fought)',
          question:
              'Choose the correct Past Simple form: "King Bhavavarman I _______ with Funan and won."',
          choices: ['fought', 'fight', 'fighting', 'fights'],
          correctIndex: 0,
          explanation:
              'The Past Simple (V2) of the irregular verb "fight" is "fought".',
        ),
        QuizDetectiveItem(
          clueText: 'Past Simple & History Vocabulary #2',
          question:
              'Complete the historical sentence: "Some accounts showed that King Bhavavarman I _______ the grandson of Funan\'s last king."',
          choices: ['was', 'were', 'is', 'being'],
          correctIndex: 0,
          explanation:
              'Use singular Past Simple "was" for one person ("King Bhavavarman I").',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3A & 3C Statement 3 (Pages 115–116)',
          question: 'Which religion did King Bhavavarman I follow instead of Buddhism?',
          choices: [
            'Shaivism (a part of Hinduism; its god is Siva)',
            'Buddhism',
            'Confucianism',
            'None — he banned all religions',
          ],
          correctIndex: 0,
          explanation: 'Activity 3A/3C #3: True that he didn\'t believe in Buddhism; he followed Shaivism, a part of Hinduism whose god is Siva.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3C Statement 4 (Pages 115–116)',
          question: '"Chenla was divided into Water and Forest Chenla." — What is the true correction?',
          choices: [
            'False — It was divided into Water and Land Chenla',
            'True — It was Water and Forest Chenla',
            'False — It was divided into North and South Funan',
            'False — It was never divided',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 3C #4: F — It was Water and Land Chenla (around the year 707 AD, in the eighth century).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3A (Page 115)',
          question: 'Around which year was Chenla divided into two parts?',
          choices: ['707 AD', '1632 AD', '72 AD', '1952 AD'],
          correctIndex: 0,
          explanation: 'Activity 3A: Kosal says Chenla was divided into two in the eighth century, around the year 707 AD.',
        ),
        QuizDetectiveItem(
          clueText: 'Past Simple Grammar #3 (fall → fell)',
          question:
              'Complete the sentence in the Past Simple: "Chenla _______ because internal wars destroyed the kingdom."',
          choices: ['fell', 'fall', 'falling', 'falls'],
          correctIndex: 0,
          explanation:
              'The Past Simple (V2) of the irregular verb "fall" is "fell".',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2A Example (Page 114)',
          question: 'Which word means "a country that has a king or queen as its leader"?',
          choices: ['kingdom', 'account', 'income', 'event'],
          correctIndex: 0,
          explanation: 'Activity 2A Example: kingdom = a country that has a king or queen as its leader.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3A Question 10 (Page 115)',
          question: 'Choose the correct past simple question from Lynn:',
          choices: [
            'Did Chenla also agree?',
            'Did Chenla also agreed?',
            'Was Chenla also agree?',
            'Does Chenla also agreed?',
          ],
          correctIndex: 0,
          explanation: 'Activity 3A #10: "Did Chenla also agree?" (Did + subject + V1).',
        ),
      ],
    ),
    'game_21b_3': const SentenceBuilderGameSpec(
      title: 'Grammar Extension',
      subtitle: 'Unit 21B • Grammar Extension',
      instructions:
          'Build or choose sentences using regular (-d/-ed/-ied) and irregular V2 verbs in brand-new historical contexts!',
      completionTitle: 'Grammar Extension Complete!',
      completionSubtitle:
          'You mastered regular and irregular past simple forms!',
      items: [
        SentenceBuilderItem(
          prompt: 'Build a sentence with the regular "-ied" past form of "carry":',
          wordTiles: ['Boats', 'carried', 'heavy', 'stone', 'blocks', 'down', 'the', 'river', '.'],
          answerSentence: 'Boats carried heavy stone blocks down the river.',
          explanation: 'carry (consonant + y) changes -y to -ied: carried.',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the sentence that spells all regular past simple verbs accurately:',
          choiceOptions: [
            'The king stoped the war and planed a new capital.',
            'The king stopped the war and planned a new capital.',
            'The king stopied the war and planied a new capital.',
            'The king stopping the war and planned a new capital.',
          ],
          correctChoiceIndex: 1,
          answerSentence: 'The king stopped the war and planned a new capital.',
          explanation: 'One-syllable CVC verbs (stop, plan) double the final consonant before -ed: stopped, planned.',
        ),
        SentenceBuilderItem(
          prompt: 'Build a past simple question about how the two kingdoms united:',
          wordTiles: ['How', 'did', 'the', 'two', 'kingdoms', 'unite', 'in', 'peace', '?'],
          answerSentence: 'How did the two kingdoms unite in peace?',
          explanation: 'Question form: How + did + subject + base verb V1 (unite)?',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the sentence with the accurate irregular V2 forms of "choose" and "keep":',
          choiceOptions: [
            'The ruler chose a hilltop site and kept watch over the valley.',
            'The ruler choosed a hilltop site and keeped watch over the valley.',
            'The ruler chosen a hilltop site and kept watch over the valley.',
            "The ruler didn't chose a hilltop site.",
          ],
          correctChoiceIndex: 0,
          answerSentence: 'The ruler chose a hilltop site and kept watch over the valley.',
          explanation: 'choose -> chose (V2); keep -> kept (V2).',
        ),
        SentenceBuilderItem(
          prompt: 'Build a negative past simple sentence about the stone bridge:',
          wordTiles: ['Floods', "didn't", 'destroy', 'the', 'ancient', 'stone', 'bridge', '.'],
          answerSentence: "Floods didn't destroy the ancient stone bridge.",
          explanation: 'Use "didn\'t + base verb V1 (destroy)".',
        ),
        SentenceBuilderItem(
          prompt: 'Build a sentence with the irregular V2 of "leave":',
          wordTiles: ['Carvers', 'left', 'clear', 'dates', 'on', 'the', 'temple', 'walls', '.'],
          answerSentence: 'Carvers left clear dates on the temple walls.',
          explanation: 'leave -> left (irregular V2).',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the right distinction between "was/were" and "did" in past questions:',
          choiceOptions: [
            'Did the capital city peaceful during his reign?',
            'Was the capital city peaceful during his reign?',
            'Were the capital city peaceful during his reign?',
            'Was the capital city agree with the treaty?',
          ],
          correctChoiceIndex: 1,
          answerSentence: 'Was the capital city peaceful during his reign?',
          explanation: 'With an adjective ("peaceful") and no action verb, use "Was + singular subject...?".',
        ),
        SentenceBuilderItem(
          prompt: 'Build a sentence with the irregular V2 of "grow":',
          wordTiles: ['The', 'coastal', 'town', 'grew', 'into', 'a', 'busy', 'port', '.'],
          answerSentence: 'The coastal town grew into a busy port.',
          explanation: 'grow -> grew (irregular V2).',
        ),
        SentenceBuilderItem(
          prompt: 'Build a question asking who ruled the northern province:',
          wordTiles: ['Who', 'ruled', 'the', 'northern', 'province', 'in', '800', 'AD', '?'],
          answerSentence: 'Who ruled the northern province in 800 AD?',
          explanation: 'Subject question with "Who" uses V2 directly ("Who ruled...?").',
        ),
        SentenceBuilderItem(
          prompt: 'Fix the error in "Historians founded three stone inscriptions in the forest.":',
          choiceOptions: [
            'Historians found three stone inscriptions in the forest.',
            'Historians finded three stone inscriptions in the forest.',
            'Historians did found three stone inscriptions in the forest.',
            'Historians were found three stone inscriptions.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'Historians found three stone inscriptions in the forest.',
          explanation: 'The past simple (V2) of "find" is "found".',
        ),
      ],
    ),
    'game_21b_4': const WordScrambleGameSpec(
      title: 'Vocabulary Extension',
      subtitle: 'Unit 21B • Vocabulary Extension',
      instructions:
          'Unscramble 10 fresh kingdom, heritage, and historical discovery words!',
      completionTitle: 'Vocabulary Extension Complete!',
      completionSubtitle:
          'You unscrambled all 10 extended historical vocabulary words!',
      items: [
        WordScrambleItem(
          targetWord: 'palace',
          clue: 'Grand official home where a king, queen, or emperor lives',
          meaning: 'Royal residence',
          imageAsset: 'assets/starter_images/u21b_1.jpg',
          hint: '6 letters: p a _ a _ e',
        ),
        WordScrambleItem(
          targetWord: 'ancestor',
          clue: 'Person in your family who lived a long time before you and your grandparents',
          meaning: 'Forefather / early relative',
          imageAsset: 'assets/starter_images/u21b_1.jpg',
          hint: '8 letters: a n _ e s _ o r',
        ),
        WordScrambleItem(
          targetWord: 'alliance',
          clue: 'Agreement between two kingdoms or countries to support each other',
          meaning: 'Friendly partnership',
          imageAsset: 'assets/starter_images/u21b_1.jpg',
          hint: '8 letters: a l _ i a _ c e',
        ),
        WordScrambleItem(
          targetWord: 'treasure',
          clue: 'Collection of gold, silver, and jewels hidden or kept safe',
          meaning: 'Valuable riches',
          imageAsset: 'assets/starter_images/u21b_1.jpg',
          hint: '8 letters: t r e _ s _ r e',
        ),
        WordScrambleItem(
          targetWord: 'chronicle',
          clue: 'Written historical record of events in the exact order they happened',
          meaning: 'Historical timeline record',
          imageAsset: 'assets/starter_images/u21b_2.jpg',
          hint: '9 letters: c h r _ n i _ l e',
        ),
        WordScrambleItem(
          targetWord: 'ruins',
          clue: 'Broken stone walls and remains of an ancient building or city',
          meaning: 'Ancient building remains',
          imageAsset: 'assets/starter_images/u21b_2.jpg',
          hint: '5 letters: r u _ n s',
        ),
        WordScrambleItem(
          targetWord: 'legacy',
          clue: 'Something important handed down from an earlier era or ruler to the future',
          meaning: 'Lasting gift from the past',
          imageAsset: 'assets/starter_images/u21b_2.jpg',
          hint: '6 letters: l e _ a _ y',
        ),
        WordScrambleItem(
          targetWord: 'reign',
          clue: 'The period of years during which a king or queen rules a kingdom',
          meaning: 'Rule of a monarch',
          imageAsset: 'assets/starter_images/u21b_2.jpg',
          hint: '5 letters: r e _ g n',
        ),
        WordScrambleItem(
          targetWord: 'heritage',
          clue: 'Traditions, monuments, and culture passed down through generations',
          meaning: 'Cultural inheritance',
          imageAsset: 'assets/starter_images/u21b_1.jpg',
          hint: '8 letters: h e r _ t _ g e',
        ),
        WordScrambleItem(
          targetWord: 'treaty',
          clue: 'Formal written peace agreement signed between two leaders or states',
          meaning: 'Peace agreement',
          imageAsset: 'assets/starter_images/u21b_2.jpg',
          hint: '6 letters: t r e _ t y',
        ),
      ],
    ),

    // =========================================================================
    // UNIT 22A GAME SPECS
    // =========================================================================
    'game_22a_1': const SorterGameSpec(
      title: 'Monarchy Verbs: Regular (R) vs Irregular (IR)',
      subtitle: 'Unit 22A • Book Pages 118–119 (Activities 3A, 3B & 5A)',
      instructions:
          'Sort the past simple verbs from Activity 3 & 5 into Regular (R: add -d/-ed/-ied) or Irregular (IR: changed form)!',
      completionTitle: 'Monarchy Verbs Sorted!',
      completionSubtitle:
          'You sorted all 12 regular and irregular verbs from Unit 22A!',
      autoSpeakOnShow: true,
      categories: [
        SorterCategory(
          id: 'regular',
          label: 'Regular (R)',
          colorHex: '#10B981',
          iconName: 'check',
        ),
        SorterCategory(
          id: 'irregular',
          label: 'Irregular (IR)',
          colorHex: '#4F46E5',
          iconName: 'history',
        ),
      ],
      items: [
        SorterItem(
          text: 'care → cared',
          hint: 'Activity 3: He cared deeply about his people.',
          correctCategoryId: 'regular',
        ),
        SorterItem(
          text: 'admire → admired',
          hint: 'Activity 3: King Sihanouk was admired by many Cambodians.',
          correctCategoryId: 'regular',
        ),
        SorterItem(
          text: 'produce → produced',
          hint: 'Activity 3: He produced many films throughout his lifetime.',
          correctCategoryId: 'regular',
        ),
        SorterItem(
          text: 'marry → married',
          hint: 'Activity 5A: Queen Monineath married King Sihanouk in 1952.',
          correctCategoryId: 'regular',
        ),
        SorterItem(
          text: 'return → returned',
          hint: 'Activity 5A: Returned to Cambodia in 1991.',
          correctCategoryId: 'regular',
        ),
        SorterItem(
          text: 'go → went',
          hint: 'Activity 3 Example: go - went - IR.',
          correctCategoryId: 'irregular',
        ),
        SorterItem(
          text: 'become → became',
          hint: 'Activity 3: His eldest son became a co-prime minister in 1993.',
          correctCategoryId: 'irregular',
        ),
        SorterItem(
          text: 'have → had',
          hint: 'Activity 3: They had two children.',
          correctCategoryId: 'irregular',
        ),
        SorterItem(
          text: 'build → built',
          hint: 'Activity 3: The government built a statue in 2013.',
          correctCategoryId: 'irregular',
        ),
        SorterItem(
          text: 'hold → held',
          hint: 'Activity 3: Cambodia held their first democratic election in 1993.',
          correctCategoryId: 'irregular',
        ),
        SorterItem(
          text: 'write → wrote',
          hint: 'Activity 3: He even wrote films on his own.',
          correctCategoryId: 'irregular',
        ),
        SorterItem(
          text: 'win → won',
          hint: 'Activity 5A: Won a beauty contest in 1951.',
          correctCategoryId: 'irregular',
        ),
      ],
    ),
    'game_22a_2': const QuizDetectiveGameSpec(
      title: 'Cambodian Monarchy Detective',
      subtitle: 'Unit 22A • Book Pages 117–119 (Activities 2A, 4 & 5)',
      instructions:
          'Use the monarchy definitions, King Sihanouk listening, and Queen Monineath timeline to answer each clue.',
      completionTitle: 'Unit 22A Detective Complete!',
      completionSubtitle:
          'You mastered monarchy vocabulary and royal history!',
      referenceBannerText:
          'Tip: Monarchy = system with a king/queen. King Sihanouk inherited the throne at 18 and married Queen Monineath in 1952.',
      items: [
        QuizDetectiveItem(
          clueText: 'Activity 2A #1 (Page 117)',
          question: 'What does "monarchy" mean?',
          choices: [
            'A system of having a king or queen',
            'A group of soldiers in a kingdom',
            'A type of beauty contest',
            'A democratic election',
          ],
          correctIndex: 0,
          explanation: 'Activity 2A: 1. monarchy — c. a system of having a king or queen.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2A #2 & #3 (Page 117)',
          question: 'Who is an "heir"?',
          choices: [
            'Someone who continues to do the work of someone important who has died',
            'The king\'s favourite musical instrument',
            'A person who directs films',
            'A statue built near a monument',
          ],
          correctIndex: 0,
          explanation: 'Activity 2A: 2. heir — d. someone who continues to do the work of someone important who has died.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2A #3 (Page 117)',
          question: 'In Activity 2A, what does "throne" match with?',
          choices: [
            'being a ruler',
            'a royal palace',
            'a family tree',
            'a private ceremony',
          ],
          correctIndex: 0,
          explanation: 'Activity 2A: 3. throne — a. being a ruler.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4B Question 1 (Page 118)',
          question: 'How old was King Sihanouk when he inherited the throne and became a ruler?',
          choices: ['18 years old', '21 years old', '15 years old', '25 years old'],
          correctIndex: 0,
          explanation: 'TG Activity 4B #1: He was 18 years old.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4A #1 & #3 (Page 118)',
          question: 'Where did King Sihanouk go to French schools, and what instrument did he learn?',
          choices: [
            'In Vietnam; he learnt to play the saxophone',
            'In France; he learnt to play the violin',
            'In China; he learnt to play the piano',
            'In Thailand; he learnt to play the flute',
          ],
          correctIndex: 0,
          explanation: 'Activity 4A #1 & #3: He went to French schools in Vietnam and learnt to play the saxophone while he was in school.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4B Question 2 & 3 (Page 118)',
          question: 'Who became co-prime minister in 1993 alongside King Sihanouk\'s eldest son Norodom Ranariddh?',
          choices: [
            'Prime Minister Hun Sen',
            'King Norodom Sihamoni',
            'Norodom Narindrapong',
            'Prince William',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 4B #3: Prime Minister Hun Sen was the other co-prime minister alongside Norodom Ranariddh in 1993.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4B Question 4 (Page 118)',
          question: 'What would King Sihanouk sometimes do in important meetings?',
          choices: [
            'He would entertain his guests by showing them his films',
            'He would play football with his guests',
            'He would build a statue',
            'He would organise a beauty contest',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 4B #4: He would entertain his guests by showing them his films.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4B Question 5 (Page 118)',
          question: 'What was built near the Independence Monument in 2013 to remember King Sihanouk?',
          choices: [
            'A huge statue of him',
            'A French school',
            'A cinema museum',
            'A royal palace',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 4B #5: A huge statue of him was built in 2013 on the first anniversary of his death.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 5A Timeline (Page 119)',
          question: 'What happened in Queen Mother Monineath\'s life in 1951?',
          choices: [
            'She won a beauty contest',
            'She was born in Saigon',
            'She returned to Cambodia',
            'She went to China with her entire family',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 5A: 1936 born in Saigon; 1951 won a beauty contest; 1952 married King Sihanouk; 1979 went to China; 1991 returned to Cambodia.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 5A Timeline (Page 119)',
          question: 'In which year did Queen Mother Monineath return to Cambodia?',
          choices: ['1991', '1979', '1952', '1936'],
          correctIndex: 0,
          explanation: 'TG Activity 5A: 1991 — returned to Cambodia.',
        ),
      ],
    ),
    'game_22a_3': const SentenceBuilderGameSpec(
      title: 'Grammar Extension',
      subtitle: 'Unit 22A • Grammar Extension',
      instructions:
          'Build or choose past simple biography sentences (was/were born, regular & irregular V2, time phrases) in fresh contexts!',
      completionTitle: 'Grammar Extension Complete!',
      completionSubtitle:
          'You mastered biographical past simple sentences!',
      items: [
        SentenceBuilderItem(
          prompt: 'Build a biography sentence about when and where the princess was born:',
          wordTiles: ['The', 'princess', 'was', 'born', 'in', 'Phnom', 'Penh', 'in', '1940', '.'],
          answerSentence: 'The princess was born in Phnom Penh in 1940.',
          explanation: 'Use "was born" + place + "in" + year.',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the accurate biography sentence with irregular V2 verbs:',
          choiceOptions: [
            'The young prince studied music and wrote three songs when he was twenty.',
            'The young prince studied music and wrote three symphonies in his twenties.',
            'The young prince studyed music and writed three symphonies.',
            'The young prince was studied music and wrote three symphonies.',
          ],
          correctChoiceIndex: 1,
          answerSentence: 'The young prince studied music and wrote three symphonies in his twenties.',
          explanation: 'study -> studied (regular -ied); write -> wrote (irregular V2).',
        ),
        SentenceBuilderItem(
          prompt: 'Build a sentence about inheriting leadership at a young age:',
          wordTiles: ['She', 'became', 'queen', 'at', 'the', 'age', 'of', 'twenty', '.'],
          answerSentence: 'She became queen at the age of twenty.',
          explanation: 'become -> became (irregular V2).',
        ),
        SentenceBuilderItem(
          prompt: 'Build a sentence about supporting hospitals and schools:',
          wordTiles: ['The', 'royal', 'family', 'built', 'three', 'new', 'hospitals', '.'],
          answerSentence: 'The royal family built three new hospitals.',
          explanation: 'build -> built (irregular V2).',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the sentence that uses "held" and "spoke" accurately:',
          choiceOptions: [
            'The king holded a meeting and speaked to foreign diplomats.',
            'The king held a meeting and spoke to foreign diplomats.',
            'The king held a meeting and spoken to foreign diplomats.',
            'Did the king held a meeting and spoke to diplomats?',
          ],
          correctChoiceIndex: 1,
          answerSentence: 'The king held a meeting and spoke to foreign diplomats.',
          explanation: 'hold -> held (V2); speak -> spoke (V2).',
        ),
        SentenceBuilderItem(
          prompt: 'Build a past simple question about a royal biography:',
          wordTiles: ['Where', 'did', 'the', 'prince', 'attend', 'secondary', 'school', '?'],
          answerSentence: 'Where did the prince attend secondary school?',
          explanation: 'Use "Where + did + subject + base verb V1 (attend)?".',
        ),
        SentenceBuilderItem(
          prompt: 'Build a sentence using the regular V2 verb "admired":',
          wordTiles: ['Citizens', 'admired', 'the', 'queen', 'for', 'her', 'kindness', '.'],
          answerSentence: 'Citizens admired the queen for her kindness.',
          explanation: 'admire + d -> admired.',
        ),
        SentenceBuilderItem(
          prompt: 'Fix the mistake in "They were borned in the same royal palace.":',
          choiceOptions: [
            'They were born in the same royal palace.',
            'They was born in the same royal palace.',
            'They born in the same royal palace.',
            'They did born in the same royal palace.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'They were born in the same royal palace.',
          explanation: 'Never add -ed to "born": use "was born" or "were born".',
        ),
        SentenceBuilderItem(
          prompt: 'Build a negative past simple biography sentence:',
          wordTiles: ['The', 'composer', "didn't", 'retire', 'until', 'he', 'was', 'eighty', '.'],
          answerSentence: "The composer didn't retire until he was eighty.",
          explanation: 'Use "didn\'t + base verb V1 (retire)".',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the right completion: "After ten years abroad, the ambassador _______ home in 1995."',
          choiceOptions: [
            'returned',
            'return',
            'was return',
            'did returned',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'returned',
          explanation: 'Regular V2: "returned".',
        ),
      ],
    ),
    'game_22a_4': const WordScrambleGameSpec(
      title: 'Vocabulary Extension',
      subtitle: 'Unit 22A • Vocabulary Extension',
      instructions:
          'Unscramble 10 fresh monarchy, leadership, and biography words!',
      completionTitle: 'Vocabulary Extension Complete!',
      completionSubtitle:
          'You unscrambled all 10 extended monarchy & biography words!',
      items: [
        WordScrambleItem(
          targetWord: 'coronation',
          clue: "Formal ceremony in which a crown is placed on a new king or queen's head",
          meaning: 'Crowning ceremony',
          imageAsset: 'assets/starter_images/u22a_1.jpg',
          hint: '10 letters: c o r _ n a _ i o n',
        ),
        WordScrambleItem(
          targetWord: 'diplomat',
          clue: 'Official who represents their country in meetings with foreign leaders',
          meaning: 'International representative',
          imageAsset: 'assets/starter_images/u22a_1.jpg',
          hint: '8 letters: d i p _ o m _ t',
        ),
        WordScrambleItem(
          targetWord: 'anniversary',
          clue: 'Date on which an important event happened in a previous year',
          meaning: 'Yearly remembrance date',
          imageAsset: 'assets/starter_images/u22a_2.jpg',
          hint: '11 letters: a n n _ v e r _ a r y',
        ),
        WordScrambleItem(
          targetWord: 'composer',
          clue: 'Musician who writes original pieces of music or songs',
          meaning: 'Music writer',
          imageAsset: 'assets/starter_images/u22a_2.jpg',
          hint: '8 letters: c o m _ o s _ r',
        ),
        WordScrambleItem(
          targetWord: 'biography',
          clue: "Book or article that tells the true story of a person's life",
          meaning: 'Life story account',
          imageAsset: 'assets/starter_images/u22a_1.jpg',
          hint: '9 letters: b i o _ r a _ h y',
        ),
        WordScrambleItem(
          targetWord: 'parliament',
          clue: 'Group of elected representatives who make laws in a constitutional monarchy',
          meaning: 'Law-making assembly',
          imageAsset: 'assets/starter_images/u22a_1.jpg',
          hint: '10 letters: p a r _ i a _ e n t',
        ),
        WordScrambleItem(
          targetWord: 'portrait',
          clue: "Painting, drawing, or photograph of a person's face and shoulders",
          meaning: 'Painted picture of a person',
          imageAsset: 'assets/starter_images/u22a_2.jpg',
          hint: '8 letters: p o r _ r a _ t',
        ),
        WordScrambleItem(
          targetWord: 'procession',
          clue: 'Line of people or carriages moving slowly and formally at a ceremony',
          meaning: 'Formal parade line',
          imageAsset: 'assets/starter_images/u22a_2.jpg',
          hint: '10 letters: p r o _ e s _ i o n',
        ),
        WordScrambleItem(
          targetWord: 'sovereign',
          clue: 'Supreme ruler of a monarchy, such as a king or queen',
          meaning: 'Supreme monarch',
          imageAsset: 'assets/starter_images/u22a_1.jpg',
          hint: '9 letters: s o v _ r e _ g n',
        ),
        WordScrambleItem(
          targetWord: 'director',
          clue: 'Person who guides actors and camera crews when making a film',
          meaning: 'Filmmaker leader',
          imageAsset: 'assets/starter_images/u22a_2.jpg',
          hint: '8 letters: d i r _ c t _ r',
        ),
      ],
    ),

    // =========================================================================
    // UNIT 22B GAME SPECS
    // =========================================================================
    'game_22b_1': const SorterGameSpec(
      title: 'Past Continuous vs Past Simple Sorter',
      subtitle: 'Unit 22B • Book Pages 121–122 (Look Box, Activities 3 & 5)',
      instructions:
          'Sort each action clause into Longer Background Action (Past Continuous) or Short Interrupting Action (Past Simple)!',
      completionTitle: 'Interruption Tenses Mastered!',
      completionSubtitle:
          'You sorted all 10 past continuous and past simple clauses!',
      autoSpeakOnShow: true,
      categories: [
        SorterCategory(
          id: 'past_continuous',
          label: 'Longer Action (was/were + -ing)',
          colorHex: '#4F46E5',
          iconName: 'clock',
        ),
        SorterCategory(
          id: 'past_simple',
          label: 'Interrupting Action (Past Simple)',
          colorHex: '#F59E0B',
          iconName: 'bolt',
        ),
      ],
      items: [
        SorterItem(
          text: 'while she was having a walk',
          hint: 'Longer action in Scotland (Activity 3 #1).',
          correctCategoryId: 'past_continuous',
        ),
        SorterItem(
          text: 'She met some tourists',
          hint: 'Interrupting action in Scotland (Activity 3 #1).',
          correctCategoryId: 'past_simple',
        ),
        SorterItem(
          text: 'while she was travelling in Kenya',
          hint: 'Longer action when her father died (Activity 3 #2).',
          correctCategoryId: 'past_continuous',
        ),
        SorterItem(
          text: 'Her father died',
          hint: 'Event that interrupted her trip (Activity 3 #2).',
          correctCategoryId: 'past_simple',
        ),
        SorterItem(
          text: 'She was having dinner with some priests',
          hint: 'Longer background action at the palace (Activity 3 #3).',
          correctCategoryId: 'past_continuous',
        ),
        SorterItem(
          text: 'when one of the workers brought biscuits',
          hint: 'Action interrupting dinner (Activity 3 #3).',
          correctCategoryId: 'past_simple',
        ),
        SorterItem(
          text: 'I was walking through the park',
          hint: 'Longer background action in the bear story (Activity 5 #1).',
          correctCategoryId: 'past_continuous',
        ),
        SorterItem(
          text: 'when I saw a large bear',
          hint: 'Sudden interrupting sight (Activity 5 #2).',
          correctCategoryId: 'past_simple',
        ),
        SorterItem(
          text: 'I was thinking of running',
          hint: 'Ongoing thought before the bear spoke (Activity 5 #5).',
          correctCategoryId: 'past_continuous',
        ),
        SorterItem(
          text: 'when the bear suddenly said, "I\'m not a real bear"',
          hint: 'Sudden action interrupting your thought (Activity 5 #6).',
          correctCategoryId: 'past_simple',
        ),
      ],
    ),
    'game_22b_2': const QuizDetectiveGameSpec(
      title: 'Queen Elizabeth II & Park Picture Detective',
      subtitle: 'Unit 22B • Book Pages 120–122 (Activities 1B, 2A–B & 4A–B)',
      instructions:
          'Check Queen Elizabeth II\'s stories and the park picture answers to solve each clue.',
      completionTitle: 'Unit 22B Detective Complete!',
      completionSubtitle:
          'You mastered Queen Elizabeth II\'s stories and past continuous Q&A!',
      referenceBannerText:
          'Tip: Past Continuous = was/were + verb-ing (longer action). Past Simple = V2 (interrupting action).',
      items: [
        QuizDetectiveItem(
          clueText: 'Activity 1B (Page 120)',
          question: 'Which special rule applies to Queen Elizabeth II in the UK?',
          choices: [
            'She is the only person in the UK allowed to drive without a licence',
            'She has to take a driving test every year',
            'She lives in Kenya all year',
            'She is not allowed to watch football',
          ],
          correctIndex: 0,
          explanation: 'Activity 1B: "She is also the only person in the UK allowed to drive without a licence."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2A Stories 1–3 (TG Page 10)',
          question: 'Which of the three stories about Queen Elizabeth II (Scotland tourists, Kenya black dress, dog biscuits) are true?',
          choices: [
            'All three stories are TRUE',
            'Only Story 1 is true',
            'Only Story 2 is true',
            'None of them are true',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 2A Note: "All the stories are TRUE."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2B Question 1 (Pages 120–121)',
          question: 'What did Queen Elizabeth II reply when the American tourists asked if she had ever met the queen?',
          choices: [
            'She pointed to her policeman and said, "No, but he has."',
            'She showed them her passport and licence',
            'She asked them for dog biscuits',
            'She ran back to the airport',
          ],
          correctIndex: 0,
          explanation: 'Activity 2A Story 1: She smiled and replied (while pointing to her policeman) "No, but he has."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2B Questions 2 & 3 (Pages 120–121)',
          question: 'Where was she when her father died, and what had to be delivered to the airport?',
          choices: [
            'In Kenya; an all-black outfit / black dress',
            'In Scotland; a red dress',
            'In Wales; a blue suit',
            'At the palace; a silver plate',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 2B #2 & #3: She was travelling in Kenya, and had to wear an all black outfit (black dress) before stepping out of the plane.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2B Questions 4 & 5 (Pages 120–121)',
          question: 'Why was it embarrassing when the nervous priest grabbed a biscuit at the palace?',
          choices: [
            'They were dog biscuits for the queen\'s dogs',
            'They were made of wood',
            'They belonged to the American tourists',
            'They were too spicy to eat',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 2B #4 & #5: The priest was nervous, and the biscuits were for her dogs.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4A & 4B #1 (Pages 121–122)',
          question: 'In the park picture: "Was the man in a red t-shirt eating a pizza?"',
          choices: [
            'Yes, he was',
            'No, he wasn\'t. He was reading a newspaper',
            'No, he wasn\'t. He was cleaning a window',
            'Yes, they were',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 4B #1: Yes, he was.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4A & 4B #2 (Pages 121–122)',
          question: 'In the park picture: "Were the two women drinking water?"',
          choices: [
            'No, they weren\'t. They were drinking coffee',
            'Yes, they were',
            'No, they weren\'t. They were sleeping on a sofa',
            'No, she wasn\'t',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 4B #2: No, they weren\'t. They were drinking coffee.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4A & 4B #3 (Pages 121–122)',
          question: 'In the park picture: "Was the woman in the red dress sitting down?"',
          choices: [
            'No, she wasn\'t. She was sleeping on a sofa',
            'Yes, she was',
            'No, she wasn\'t. She was running after a man',
            'No, she wasn\'t. She was eating a pizza',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 4B #3: No, she wasn\'t. She was sleeping on a sofa.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4A & 4B #5 (Pages 121–122)',
          question: 'In the park picture: "Was the man with sunglasses reading a book?"',
          choices: [
            'No, he wasn\'t. He was reading a newspaper',
            'Yes, he was',
            'No, he wasn\'t. He was playing the violin',
            'No, he wasn\'t. He was drinking coffee',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 4B #5: No, he wasn\'t. He was reading a newspaper.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 5 Bear Story (Page 122)',
          question: 'Who was inside the bear costume playing the violin in the park?',
          choices: [
            'Prince William (son of Queen Elizabeth II)',
            'King George VII',
            'A chef from the palace',
            'An American tourist',
          ],
          correctIndex: 0,
          explanation: 'Activity 5: "It was Prince William – son of Queen Elizabeth II. He said he was playing at a children\'s party later and wanted to practise before the show!"',
        ),
      ],
    ),
    'game_22b_3': const SentenceBuilderGameSpec(
      title: 'Grammar Extension',
      subtitle: 'Unit 22B • Grammar Extension',
      instructions:
          'Build or choose sentences combining Past Continuous (was/were + -ing) and Past Simple (when/while) in fresh stories!',
      completionTitle: 'Grammar Extension Complete!',
      completionSubtitle:
          'You mastered past continuous and interrupting past simple actions!',
      items: [
        SentenceBuilderItem(
          prompt: 'Build a sentence with a longer action interrupted by a phone call:',
          wordTiles: ['We', 'were', 'watching', 'the', 'parade', 'when', 'it', 'started', 'to', 'rain', '.'],
          answerSentence: 'We were watching the parade when it started to rain.',
          explanation: 'were watching (longer background action) + when + started (interrupting action).',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the sentence that follows the comma rule from the Unit 22B Focus Box:',
          choiceOptions: [
            'When the lights went out, the orchestra was playing a waltz.',
            'When the lights went out the orchestra was playing a waltz.',
            'When the lights were going out, the orchestra played a waltz.',
            'While the lights went out, the orchestra was play a waltz.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'When the lights went out, the orchestra was playing a waltz.',
          explanation: 'When the "When..." clause comes first, put a comma after it.',
        ),
        SentenceBuilderItem(
          prompt: 'Build a past continuous question about the palace guards:',
          wordTiles: ['Were', 'the', 'guards', 'standing', 'by', 'the', 'gate', 'at', 'noon', '?'],
          answerSentence: 'Were the guards standing by the gate at noon?',
          explanation: 'Plural "the guards" takes "Were + subject + -ing...?".',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the right short answer to "Was the photographer taking pictures when the queen waved?":',
          choiceOptions: [
            'Yes, he did.',
            'Yes, he was.',
            'Yes, he were.',
            "No, he didn't.",
          ],
          correctChoiceIndex: 1,
          answerSentence: 'Yes, he was.',
          explanation: 'Questions starting with "Was he...?" take "Yes, he was." or "No, he wasn\'t."',
        ),
        SentenceBuilderItem(
          prompt: 'Build a sentence using "while" before the longer action:',
          wordTiles: ['Dara', 'dropped', 'his', 'ticket', 'while', 'he', 'was', 'running', 'for', 'the', 'train', '.'],
          answerSentence: 'Dara dropped his ticket while he was running for the train.',
          explanation: 'dropped (short action) + while + was running (longer action).',
        ),
        SentenceBuilderItem(
          prompt: 'Build a question asking what Sophy was doing when the bell rang:',
          wordTiles: ['What', 'was', 'Sophy', 'doing', 'when', 'the', 'bell', 'rang', '?'],
          answerSentence: 'What was Sophy doing when the bell rang?',
          explanation: 'Wh-word + was + subject + -ing + when + past simple?',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the sentence with accurate singular/plural agreement in Past Continuous:',
          choiceOptions: [
            'The tourists was waiting outside while the guide were buying tickets.',
            'The tourists were waiting outside while the guide was buying tickets.',
            'The tourists were wait outside while the guide bought tickets.',
            'The tourists did waiting outside while the guide was buying tickets.',
          ],
          correctChoiceIndex: 1,
          answerSentence: 'The tourists were waiting outside while the guide was buying tickets.',
          explanation: 'Plural "tourists" -> "were waiting"; singular "guide" -> "was buying".',
        ),
        SentenceBuilderItem(
          prompt: 'Build a negative past continuous sentence about the driver:',
          wordTiles: ['The', 'driver', "wasn't", 'looking', 'at', 'the', 'map', 'when', 'he', 'turned', '.'],
          answerSentence: "The driver wasn't looking at the map when he turned.",
          explanation: 'Negative past continuous: "wasn\'t + -ing".',
        ),
        SentenceBuilderItem(
          prompt: 'Complete the story: "I _______ my bicycle through the gate when a puppy suddenly _______ across the path."',
          choiceOptions: [
            'was riding ... ran',
            'rode ... was running',
            'was ride ... ran',
            'were riding ... run',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'was riding ... ran',
          explanation: '"was riding" (longer action) interrupted by "ran" (sudden past simple action).',
        ),
        SentenceBuilderItem(
          prompt: 'Build a sentence starting with "While":',
          wordTiles: ['While', 'they', 'were', 'having', 'tea,', 'a', 'bird', 'flew', 'into', 'the', 'room', '.'],
          answerSentence: 'While they were having tea, a bird flew into the room.',
          explanation: 'Put a comma after the initial "While + past continuous" clause.',
        ),
      ],
    ),
    'game_22b_4': const WordScrambleGameSpec(
      title: 'Vocabulary Extension',
      subtitle: 'Unit 22B • Vocabulary Extension',
      instructions:
          'Unscramble 10 fresh storytelling, palace, and event words!',
      completionTitle: 'Vocabulary Extension Complete!',
      completionSubtitle:
          'You unscrambled all 10 extended story & event words!',
      items: [
        WordScrambleItem(
          targetWord: 'applause',
          clue: 'The sound of many people clapping their hands after a concert or show',
          meaning: 'Clapping after a show',
          imageAsset: 'assets/starter_images/u22b_2.jpg',
          hint: '8 letters: a p p _ a u _ e',
        ),
        WordScrambleItem(
          targetWord: 'audience',
          clue: 'Group of people gathered together to watch a play, concert, or speech',
          meaning: 'People watching a show',
          imageAsset: 'assets/starter_images/u22b_2.jpg',
          hint: '8 letters: a u _ i e _ c e',
        ),
        WordScrambleItem(
          targetWord: 'disguise',
          clue: 'Clothes, mask, or wig worn so that nobody can recognise who you are',
          meaning: 'Identity-hiding outfit',
          imageAsset: 'assets/starter_images/u22b_2.jpg',
          hint: '8 letters: d i s _ u i _ e',
        ),
        WordScrambleItem(
          targetWord: 'invitation',
          clue: 'Written card asking someone to attend a dinner, party, or royal wedding',
          meaning: 'Polite request to attend',
          imageAsset: 'assets/starter_images/u22b_1.jpg',
          hint: '10 letters: i n v _ t a _ i o n',
        ),
        WordScrambleItem(
          targetWord: 'laughter',
          clue: 'The happy sound people make when something is very funny',
          meaning: 'Sound of laughing',
          imageAsset: 'assets/starter_images/u22b_1.jpg',
          hint: '8 letters: l a u _ h t _ r',
        ),
        WordScrambleItem(
          targetWord: 'pavilion',
          clue: 'Decorated open building or tent in a park used for concerts or shelter',
          meaning: 'Park shelter building',
          imageAsset: 'assets/starter_images/u22b_2.jpg',
          hint: '8 letters: p a v _ l i _ n',
        ),
        WordScrambleItem(
          targetWord: 'orchestra',
          clue: 'Large group of musicians playing violins, horns, and flutes together',
          meaning: 'Symphony music group',
          imageAsset: 'assets/starter_images/u22b_2.jpg',
          hint: '9 letters: o r _ h e s _ r a',
        ),
        WordScrambleItem(
          targetWord: 'uniform',
          clue: 'Special matching clothes worn by palace guards, police, or students',
          meaning: 'Official matching outfit',
          imageAsset: 'assets/starter_images/u22b_1.jpg',
          hint: '7 letters: u n _ f o _ m',
        ),
        WordScrambleItem(
          targetWord: 'carriage',
          clue: 'Four-wheeled vehicle pulled by horses in royal parades',
          meaning: 'Horse-drawn coach',
          imageAsset: 'assets/starter_images/u22b_1.jpg',
          hint: '8 letters: c a r _ i a _ e',
        ),
        WordScrambleItem(
          targetWord: 'witness',
          clue: 'Person who sees an unusual event happen with their own eyes',
          meaning: 'Eyewitness observer',
          imageAsset: 'assets/starter_images/u22b_2.jpg',
          hint: '7 letters: w i _ n e _ s',
        ),
      ],
    ),

    // =========================================================================
    // UNIT 23A GAME SPECS
    // =========================================================================
    'game_23a_1': const SorterGameSpec(
      title: 'Present Passive vs Past Passive Sorter',
      subtitle: 'Unit 23A • Book Pages 123–125 (Activities 2, 3, 4 & 5)',
      instructions:
          'Sort each passive sentence into Present Simple Passive (is/are + V3) or Past Simple Passive (was/were + V3)!',
      completionTitle: 'Passive Tense Sorter Complete!',
      completionSubtitle:
          'You sorted all 12 present and past passive sentences accurately!',
      autoSpeakOnShow: true,
      categories: [
        SorterCategory(
          id: 'present_passive',
          label: 'Present Passive (is / are + V3)',
          colorHex: '#10B981',
          iconName: 'present',
        ),
        SorterCategory(
          id: 'past_passive',
          label: 'Past Passive (was / were + V3)',
          colorHex: '#4F46E5',
          iconName: 'past',
        ),
      ],
      items: [
        SorterItem(
          text: 'The Colosseum was built between 72 and 80 AD.',
          hint: 'was built = Past Simple Passive.',
          correctCategoryId: 'past_passive',
        ),
        SorterItem(
          text: 'Today, the Colosseum is visited by over 4 million tourists.',
          hint: 'is visited = Present Simple Passive.',
          correctCategoryId: 'present_passive',
        ),
        SorterItem(
          text: 'Events are not held inside the Colosseum.',
          hint: 'are not held = Present Simple Passive.',
          correctCategoryId: 'present_passive',
        ),
        SorterItem(
          text: 'Concerts are performed outside it.',
          hint: 'are performed = Present Simple Passive.',
          correctCategoryId: 'present_passive',
        ),
        SorterItem(
          text: 'Some materials were stolen by thieves hundreds of years ago.',
          hint: 'were stolen = Past Simple Passive.',
          correctCategoryId: 'past_passive',
        ),
        SorterItem(
          text: 'It was repaired after the damage.',
          hint: 'was repaired = Past Simple Passive.',
          correctCategoryId: 'past_passive',
        ),
        SorterItem(
          text: 'The Pyramids of Giza were built around 2600 BC.',
          hint: 'were built = Past Simple Passive (Activity 4 #1).',
          correctCategoryId: 'past_passive',
        ),
        SorterItem(
          text: 'The walls were painted with beautiful pictures.',
          hint: 'were painted = Past Simple Passive (Activity 4 #4).',
          correctCategoryId: 'past_passive',
        ),
        SorterItem(
          text: 'Khufu is made of 2.3 million stones.',
          hint: 'is made = Present Simple Passive (Activity 4 #9).',
          correctCategoryId: 'present_passive',
        ),
        SorterItem(
          text: 'The pyramids are visited by almost 15 million people each year.',
          hint: 'are visited = Present Simple Passive (Activity 4 #10).',
          correctCategoryId: 'present_passive',
        ),
        SorterItem(
          text: 'The Taj Mahal is located in Agra, India.',
          hint: 'is located = Present Simple Passive (Activity 5).',
          correctCategoryId: 'present_passive',
        ),
        SorterItem(
          text: 'The Taj Mahal was ordered by a famous king for his wife.',
          hint: 'was ordered = Past Simple Passive (Activity 5).',
          correctCategoryId: 'past_passive',
        ),
      ],
    ),
    'game_23a_2': const QuizDetectiveGameSpec(
      title: 'Ancient Wonders Detective',
      subtitle: 'Unit 23A • Book Pages 123–125 (Activities 2, 3, 4 & 5)',
      instructions:
          'Read each clue about the Colosseum, the Pyramids, the Taj Mahal, and the passive voice.',
      completionTitle: 'Ancient Wonders Detective Complete!',
      completionSubtitle:
          'You mastered all three ancient wonders and passive rules!',
      referenceBannerText:
          'Tip: Passive = to be (is/am/are/was/were) + V3. Use passive when we want to say what happened to the building.',
      items: [
        QuizDetectiveItem(
          clueText: 'Activity 2A & 2B Questions 1–3 (Pages 123–124)',
          question: 'What kind of building is the Colosseum and where is it?',
          choices: [
            'An ancient amphitheatre in Rome, Italy',
            'A pyramid tomb in Giza, Egypt',
            'A white stone palace in Agra, India',
            'A concert hall in Sydney, Australia',
          ],
          correctIndex: 0,
          explanation: 'Activity 2B #1 & #3: The Colosseum is an ancient amphitheatre in Rome, Italy.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2B Questions 4 & 5 (Pages 123–124)',
          question: 'How was the Colosseum damaged many times in the past?',
          choices: [
            'By fires and earthquakes (and thieves stole materials)',
            'By a storm in 2019',
            'By heavy snow and ice',
            'By flooding from a river',
          ],
          correctIndex: 0,
          explanation: 'Activity 2B #5: It was damaged by fires and earthquakes, and materials were stolen by thieves.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3A Look Box & TG Session 2 (Page 124)',
          question: 'Why is "The Colosseum was built between 72 and 80 AD" better than "People built..." here?',
          choices: [
            'Because we want to say something about the Colosseum, not about "people"',
            'Because passive sentences have a completely different meaning',
            'Because we always have to say who did the action in the passive',
            'Because "was built" is in the present tense',
          ],
          correctIndex: 0,
          explanation: 'Look Box #5: Passive is better when we want to focus on what happened to the subject (the Colosseum).',
        ),
        QuizDetectiveItem(
          clueText: 'Passive Voice Rule',
          question: 'Which statement about the passive voice is FALSE?',
          choices: [
            'In a passive sentence, we always have to say who did the action',
            'We make the passive with to be (is, am, are, was, were) + V3',
            'If the active sentence is in the past, the passive is also in the past',
            'Active and passive sentences have the same basic meaning',
          ],
          correctIndex: 0,
          explanation: 'TG Session 2 #5: False — we do NOT always have to say who did the action (e.g., "It was repaired after the damage").',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4 Pyramids of Giza (Page 125)',
          question: 'When were the Pyramids of Giza built, and which pyramid was the tallest building for almost 4,000 years?',
          choices: [
            'Around 2600 BC; the Pyramid of Khufu',
            'Between 72 and 80 AD; the Colosseum',
            'Between 1632 and 1653; the Taj Mahal',
            'In 1889; the Eiffel Tower',
          ],
          correctIndex: 0,
          explanation: 'Activity 4: Built around 2600 BC; the Pyramid of Khufu was the tallest building in the world for almost 4,000 years.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4 Pyramids Vocabulary (TG Page 15)',
          question: 'According to modern researchers, who actually built the pyramids?',
          choices: [
            'Well-paid craftsmen given good food and houses, helped by many normal people',
            'Only unpaid slaves with machines',
            'Roman soldiers from Italy',
            '20,000 tourists each year',
          ],
          correctIndex: 0,
          explanation: 'Activity 4: "We used to think that slaves were used to build them, but now we think that craftsmen were paid well and given good food and houses..."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4 Gaps 9 & 10 (Page 125)',
          question: 'How many stones is Khufu made of, and how many visitors go to the pyramids each year?',
          choices: [
            '2.3 million stones; visited by almost 15 million people each year',
            '20,000 stones; visited by 7 million people each year',
            '4 million stones; visited by 2 million people each year',
            '1,500 stones; visited by 8 million people each year',
          ],
          correctIndex: 0,
          explanation: 'Activity 4: Khufu is made of 2.3 million stones (each >2,000 kg), and the pyramids are visited by almost 15 million people each year.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 5 Taj Mahal (Page 125)',
          question: 'Where is the Taj Mahal located, and how long did it take to build?',
          choices: [
            'Agra, India; built over 21 years (1632–1653)',
            'Rome, Italy; built over 8 years (72–80 AD)',
            'Giza, Egypt; built around 2600 BC',
            'Dubai, UAE; built over 5 years (2004–2009)',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 5: Located in Agra, India; built over 21 years (started in 1632 and finished in 1653).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 5 Taj Mahal (Page 125)',
          question: 'What damaged the Taj Mahal in 2019 before a team of craftsmen repaired it?',
          choices: ['A storm', 'An earthquake', 'A fire', 'Thieves'],
          correctIndex: 0,
          explanation: 'TG Activity 5: "It was damaged in a storm in 2019 and then it was repaired by a team of craftsmen."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 5 Taj Mahal (Page 125)',
          question: 'How many tourists visit the Taj Mahal each year, and can events be held inside?',
          choices: [
            '7 million tourists a year; no events are held inside, though visitors can enter',
            '15 million tourists a year; concerts are held inside',
            '4 million tourists a year; plays are held inside',
            '2 million tourists a year; no visitors can enter',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 5: "It is visited by 7 million tourists a year. No events are held inside the Taj Mahal but tourists can go inside."',
        ),
      ],
    ),
    'game_23a_3': const SentenceBuilderGameSpec(
      title: 'Grammar Extension',
      subtitle: 'Unit 23A • Grammar Extension',
      instructions:
          'Build or choose sentences in the Present Simple Passive (is/are + V3) and Past Simple Passive (was/were + V3) about world landmarks!',
      completionTitle: 'Grammar Extension Complete!',
      completionSubtitle:
          'You mastered present and past passive voice!',
      items: [
        SentenceBuilderItem(
          prompt: 'Transform into Past Simple Passive: "Workers built the Great Wall over many centuries."',
          wordTiles: ['The', 'Great', 'Wall', 'was', 'built', 'over', 'many', 'centuries', '.'],
          answerSentence: 'The Great Wall was built over many centuries.',
          explanation: 'Singular "The Great Wall" + past passive "was built".',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the accurate Present Simple Passive sentence about Angkor Wat:',
          choiceOptions: [
            'Angkor Wat is visited by millions of travellers every year.',
            'Angkor Wat was visited by millions of travellers every year.',
            'Angkor Wat is visit by millions of travellers every year.',
            'Millions of travellers are visited Angkor Wat every year.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'Angkor Wat is visited by millions of travellers every year.',
          explanation: '"every year" is a present habit/fact, so use Present Simple Passive ("is visited by").',
        ),
        SentenceBuilderItem(
          prompt: 'Build a Past Simple Passive sentence with a plural subject:',
          wordTiles: ['The', 'stone', 'statues', 'were', 'carved', 'by', 'skilled', 'artists', '.'],
          answerSentence: 'The stone statues were carved by skilled artists.',
          explanation: 'Plural "statues" takes "were + V3 (carved)".',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the correct passive transformation of "Archaeologists discovered the hidden tomb in 1922.":',
          choiceOptions: [
            'The hidden tomb is discovered by archaeologists in 1922.',
            'The hidden tomb was discovered by archaeologists in 1922.',
            'The hidden tomb were discovered in 1922.',
            'Archaeologists were discovered the hidden tomb in 1922.',
          ],
          correctChoiceIndex: 1,
          answerSentence: 'The hidden tomb was discovered by archaeologists in 1922.',
          explanation: 'Past year "in 1922" + singular "tomb" -> "was discovered".',
        ),
        SentenceBuilderItem(
          prompt: 'Build a negative Present Simple Passive sentence about the temple:',
          wordTiles: ['Cars', 'are', 'not', 'allowed', 'inside', 'the', 'ancient', 'temple', '.'],
          answerSentence: 'Cars are not allowed inside the ancient temple.',
          explanation: 'Present passive negative plural: "are not + V3 (allowed)".',
        ),
        SentenceBuilderItem(
          prompt: 'Build a Present Simple Passive sentence about what the bridge is made of:',
          wordTiles: ['The', 'old', 'bridge', 'is', 'made', 'of', 'grey', 'granite', '.'],
          answerSentence: 'The old bridge is made of grey granite.',
          explanation: 'Use "is made of" to describe a building\'s current material.',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the sentence where the agent ("by...") is rightly omitted because it is unknown:',
          choiceOptions: [
            'My bicycle was stolen outside the museum yesterday.',
            'My bicycle stole outside the museum yesterday.',
            'My bicycle is stolen yesterday by someone.',
            'Someone was stolen my bicycle yesterday.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'My bicycle was stolen outside the museum yesterday.',
          explanation: 'When we don\'t know who did the action, we use passive ("was stolen") without "by...".',
        ),
        SentenceBuilderItem(
          prompt: 'Build a Past Simple Passive sentence about repairing the roof:',
          wordTiles: ['The', 'wooden', 'roof', 'was', 'damaged', 'in', 'a', 'heavy', 'storm', '.'],
          answerSentence: 'The wooden roof was damaged in a heavy storm.',
          explanation: 'Singular "roof" + "was damaged".',
        ),
        SentenceBuilderItem(
          prompt: 'Build a Present Simple Passive sentence about museum tickets:',
          wordTiles: ['Tickets', 'are', 'sold', 'at', 'the', 'main', 'entrance', 'daily', '.'],
          answerSentence: 'Tickets are sold at the main entrance daily.',
          explanation: 'Plural "Tickets" + "are sold" (V3 of sell).',
        ),
        SentenceBuilderItem(
          prompt: 'Fix the error in "The ancient walls was painted with gold leaf.":',
          choiceOptions: [
            'The ancient walls were painted with gold leaf.',
            'The ancient walls are paint with gold leaf.',
            'The ancient walls was paint with gold leaf.',
            'The ancient walls painted with gold leaf.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'The ancient walls were painted with gold leaf.',
          explanation: 'Plural "walls" requires "were painted".',
        ),
      ],
    ),
    'game_23a_4': const WordScrambleGameSpec(
      title: 'Vocabulary Extension',
      subtitle: 'Unit 23A • Vocabulary Extension',
      instructions:
          'Unscramble 10 fresh ancient monument and building-material words!',
      completionTitle: 'Vocabulary Extension Complete!',
      completionSubtitle:
          'You unscrambled all 10 extended ancient wonder words!',
      items: [
        WordScrambleItem(
          targetWord: 'limestone',
          clue: 'Pale sedimentary rock cut into blocks to build ancient pyramids and temples',
          meaning: 'Pyramid building stone',
          imageAsset: 'assets/starter_images/u23a_1.jpg',
          hint: '9 letters: l i m _ s t _ n e',
        ),
        WordScrambleItem(
          targetWord: 'marble',
          clue: 'Smooth, polished white stone used for statues and the Taj Mahal',
          meaning: 'Polished white stone',
          imageAsset: 'assets/starter_images/u23a_1.jpg',
          hint: '6 letters: m a _ b _ e',
        ),
        WordScrambleItem(
          targetWord: 'sandstone',
          clue: 'Red or golden rock carved by ancient Khmer and Indian craftsmen',
          meaning: 'Carved temple rock',
          imageAsset: 'assets/starter_images/u23a_1.jpg',
          hint: '9 letters: s a n _ s t _ n e',
        ),
        WordScrambleItem(
          targetWord: 'pillar',
          clue: 'Tall upright stone column that supports the roof of an ancient building',
          meaning: 'Tall stone column',
          imageAsset: 'assets/starter_images/u23a_2.jpg',
          hint: '6 letters: p i _ l _ r',
        ),
        WordScrambleItem(
          targetWord: 'courtyard',
          clue: 'Open unroofed area surrounded by walls inside a palace or temple',
          meaning: 'Open walled square',
          imageAsset: 'assets/starter_images/u23a_2.jpg',
          hint: '9 letters: c o u _ t y _ r d',
        ),
        WordScrambleItem(
          targetWord: 'carving',
          clue: 'Picture or pattern cut into stone or wood by a skilled craftsman',
          meaning: 'Sculpted stone design',
          imageAsset: 'assets/starter_images/u23a_2.jpg',
          hint: '7 letters: c a r _ i _ g',
        ),
        WordScrambleItem(
          targetWord: 'fortress',
          clue: 'Strong stone castle or military building designed to defend a city',
          meaning: 'Defensive stone castle',
          imageAsset: 'assets/starter_images/u23a_1.jpg',
          hint: '8 letters: f o r _ r e _ s',
        ),
        WordScrambleItem(
          targetWord: 'mosaic',
          clue: 'Picture made by arranging hundreds of tiny coloured stones or tiles',
          meaning: 'Coloured tile picture',
          imageAsset: 'assets/starter_images/u23a_2.jpg',
          hint: '6 letters: m o _ a _ c',
        ),
        WordScrambleItem(
          targetWord: 'archway',
          clue: 'Curved stone structure over an entrance or passage, as in the Colosseum',
          meaning: 'Curved stone entrance',
          imageAsset: 'assets/starter_images/u23a_1.jpg',
          hint: '7 letters: a r _ h w _ y',
        ),
        WordScrambleItem(
          targetWord: 'tomb',
          clue: 'Stone chamber or monument where an ancient king or queen was buried',
          meaning: 'Burial chamber',
          imageAsset: 'assets/starter_images/u23a_1.jpg',
          hint: '4 letters: t _ m b',
        ),
      ],
    ),

    // =========================================================================
    // UNIT 23B GAME SPECS
    // =========================================================================
    'game_23b_1': const SorterGameSpec(
      title: 'Three Modern Wonders Fact Sorter',
      subtitle: 'Unit 23B • Book Pages 126–128 (Activities 1, 2, 3 & 4)',
      instructions:
          'Match each fact to the right modern building: Sydney Opera House, Eiffel Tower, or Burj Khalifa!',
      completionTitle: 'Modern Wonders Sorted!',
      completionSubtitle:
          'You matched all 12 facts to the three modern wonders!',
      autoSpeakOnShow: true,
      categories: [
        SorterCategory(
          id: 'sydney',
          label: 'Sydney Opera House',
          colorHex: '#0EA5E9',
          iconName: 'world',
        ),
        SorterCategory(
          id: 'eiffel',
          label: 'Eiffel Tower',
          colorHex: '#F59E0B',
          iconName: 'place',
        ),
        SorterCategory(
          id: 'burj',
          label: 'Burj Khalifa',
          colorHex: '#4F46E5',
          iconName: 'museum',
        ),
      ],
      items: [
        SorterItem(
          text: 'Located in Australia; strange-looking building for music and concerts.',
          hint: 'Activity 1: Picture 1 (c, 2 & i).',
          correctCategoryId: 'sydney',
        ),
        SorterItem(
          text: 'Designed by an architect from Denmark after a 1955 competition.',
          hint: 'Activity 2A radio programme.',
          correctCategoryId: 'sydney',
        ),
        SorterItem(
          text: 'Expected to take 4 years and \$7M, but took 14 years and cost \$102M.',
          hint: 'Activity 2A #2 (completed in 1973).',
          correctCategoryId: 'sydney',
        ),
        SorterItem(
          text: 'Over 1,500 concerts held annually; visited by over 8 million people a year.',
          hint: 'Activity 2A #3.',
          correctCategoryId: 'sydney',
        ),
        SorterItem(
          text: 'Located in Paris, France; built between 1887 and 1889.',
          hint: 'Activity 1 & 4.',
          correctCategoryId: 'eiffel',
        ),
        SorterItem(
          text: 'Made of iron and 324 metres tall.',
          hint: 'Activity 4 Eiffel Tower notes.',
          correctCategoryId: 'eiffel',
        ),
        SorterItem(
          text: 'Tallest building in the world from 1889 until 1930.',
          hint: 'Activity 4 Eiffel Tower notes.',
          correctCategoryId: 'eiffel',
        ),
        SorterItem(
          text: 'At first, its design was not liked by most educated people; now climbed by 25,000 people a day.',
          hint: 'Activity 4 Eiffel Tower notes.',
          correctCategoryId: 'eiffel',
        ),
        SorterItem(
          text: 'Located in Dubai, UAE; tallest building in the world (in 2019/2020).',
          hint: 'Activity 1 & 3.',
          correctCategoryId: 'burj',
        ),
        SorterItem(
          text: 'Construction began in 2004, completed in 2009, opened in January 2010.',
          hint: 'Activity 3 Burj Khalifa.',
          correctCategoryId: 'burj',
        ),
        SorterItem(
          text: 'Designed by American architect Adrian Smith and cost \$1.5 billion.',
          hint: 'Activity 3 Burj Khalifa.',
          correctCategoryId: 'burj',
        ),
        SorterItem(
          text: 'Visited by almost 2 million visitors annually; has offices, restaurants and apartments.',
          hint: 'Activity 3 Burj Khalifa.',
          correctCategoryId: 'burj',
        ),
      ],
    ),
    'game_23b_2': const QuizDetectiveGameSpec(
      title: 'Modern Buildings & Architecture Detective',
      subtitle: 'Unit 23B • Book Pages 126–127 (Activities 1, 2A–B & 3)',
      instructions:
          'Use the Activity 2B vocabulary shapes, Sydney Opera House radio script, and Burj Khalifa text to solve each clue.',
      completionTitle: 'Unit 23B Detective Complete!',
      completionSubtitle:
          'You mastered modern wonders vocabulary and facts!',
      referenceBannerText:
          'Tip: Check exact dates & figures: Sydney Opera House (1959–1973, \$102M), Burj Khalifa (2004–2009, opened Jan 2010, \$1.5B), Eiffel Tower (1887–1889, 324m).',
      items: [
        QuizDetectiveItem(
          clueText: 'Activity 2B Shape a (Page 127)',
          question: 'Which word means "easy to see what it is"?',
          choices: ['recognisable', 'completed', 'expected', 'annually'],
          correctIndex: 0,
          explanation: 'Activity 2B Example: a. recognisable = easy to see what it is.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2B Shape d & e (Page 127)',
          question: 'Which word is a formal word for "finished", and which means "a place to hold events"?',
          choices: [
            'completed (finished) and venue (place to hold events)',
            'construction (finished) and design (place to hold events)',
            'expected (finished) and competition (place to hold events)',
            'annually (finished) and architect (place to hold events)',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 2B: d. venue; e. completed.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2B Shape h (Page 127)',
          question: 'What years does "the late 1940s" refer to?',
          choices: ['1947–1949', '1940–1942', '1944–1946', '1950–1955'],
          correctIndex: 0,
          explanation: 'Activity 2B Shape h: "the years from 1947 – 1949."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2A Questions 1a–1d (Page 126)',
          question: 'When was construction of the Sydney Opera House started and completed?',
          choices: [
            'Started in 1959 and completed in 1973',
            'Started in 1955 and completed in 1959',
            'Started in 1947 and completed in 1963',
            'Started in 2004 and completed in 2009',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 2A: 1a. late 1940s (planned); 1b. 1955 (competition); 1c. 1959 (started); 1d. 1973 (completed).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2A Question 2 (Page 126)',
          question: 'How long did the Sydney Opera House take to build in the end, and how much did it cost?',
          choices: [
            '14 years and \$102 million (expected: 4 years and \$7 million)',
            '4 years and \$7 million (expected: 14 years and \$102 million)',
            '5 years and \$1.5 billion',
            '2 years and \$20 million',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 2A #2: Expected 4 years and \$7 million; in the end took fourteen (14) years and cost \$102 million.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2A Question 3 (Page 126)',
          question: 'How many people attend the concerts at the Sydney Opera House annually?',
          choices: [
            'Over 1.2 million people (while over 8 million visit the building itself)',
            'Over 25,000 people a day',
            'Almost 2 million people',
            '15 million people',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 2A #3: Over 1,500 concerts held annually, attended by over 1.2 million people; building visited by over 8 million people annually.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3 Burj Khalifa Gaps 5 & 6 (Page 127)',
          question: 'Who designed the Burj Khalifa?',
          choices: [
            'An American architect called Adrian Smith',
            'Gustave Eiffel',
            'An architect from Denmark',
            '20,000 craftsmen',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 3 #5–6: "The building was designed by an architect from America called Adrian Smith."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3 Burj Khalifa Gap 12 (Page 127)',
          question: 'In the 2020 text, which tower in Saudi Arabia was expected to become taller than the Burj Khalifa?',
          choices: [
            'The Jeddah Tower',
            'The Eiffel Tower',
            'The Sydney Tower',
            'The Khufu Tower',
          ],
          correctIndex: 0,
          explanation: 'Activity 3 #12: "an even taller tower in Saudi Arabia called the Jeddah Tower is expected to open".',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 1 TG Note (Page 126)',
          question: 'What country is Dubai a part of?',
          choices: [
            'The United Arab Emirates (UAE)',
            'Saudi Arabia',
            'Australia',
            'Egypt',
          ],
          correctIndex: 0,
          explanation: 'TG Page 16 Note & Activity 3: "Dubai is located in a country called the United Arab Emirates (UAE)."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4 Eiffel Tower (Page 128)',
          question: 'Who designed the Eiffel Tower?',
          choices: [
            'Two architects who worked for Gustave Eiffel\'s company',
            'Adrian Smith from America',
            'An architect from Denmark',
            'King George and his builders',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 4 #2: "It was designed by two architects who worked for Eiffel\'s company."',
        ),
      ],
    ),
    'game_23b_3': const SentenceBuilderGameSpec(
      title: 'Grammar Extension',
      subtitle: 'Unit 23B • Grammar Extension',
      instructions:
          'Build or choose Present and Past Simple Passive questions and answers about modern engineering landmarks!',
      completionTitle: 'Grammar Extension Complete!',
      completionSubtitle:
          'You mastered passive questions and modern landmark facts!',
      items: [
        SentenceBuilderItem(
          prompt: 'Build a Past Simple Passive question about when the bridge was opened:',
          wordTiles: ['When', 'was', 'the', 'suspension', 'bridge', 'opened', '?'],
          answerSentence: 'When was the suspension bridge opened?',
          explanation: 'Wh-word + was + singular subject + V3 (opened)?',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the grammatically accurate passive question with a preposition at the end:',
          choiceOptions: [
            'Who was the glass pyramid designed by?',
            'Who did the glass pyramid designed by?',
            'Who was the glass pyramid design by?',
            'By who the glass pyramid was designed?',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'Who was the glass pyramid designed by?',
          explanation: 'Past passive question: "Who + was + subject + V3 (designed) + by?".',
        ),
        SentenceBuilderItem(
          prompt: 'Build a Present Simple Passive question about where the tower is located:',
          wordTiles: ['Where', 'is', 'the', 'tallest', 'skyscraper', 'located', '?'],
          answerSentence: 'Where is the tallest skyscraper located?',
          explanation: 'Where + is + singular subject + V3 (located)?',
        ),
        SentenceBuilderItem(
          prompt: 'Build a Yes/No Present Simple Passive question about exhibitions:',
          wordTiles: ['Are', 'international', 'exhibitions', 'held', 'in', 'this', 'hall', '?'],
          answerSentence: 'Are international exhibitions held in this hall?',
          explanation: 'Are + plural subject + V3 (held)...?',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the right passive answer: "How many passengers is the airport used by annually?"',
          choiceOptions: [
            'It is used by over thirty million passengers annually.',
            'It was use by over thirty million passengers annually.',
            'Over thirty million passengers are used it annually.',
            'It is using by thirty million passengers annually.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'It is used by over thirty million passengers annually.',
          explanation: 'Present Simple Passive: "It is used by...".',
        ),
        SentenceBuilderItem(
          prompt: 'Build a Past Simple Passive question about how much money was spent:',
          wordTiles: ['How', 'much', 'money', 'was', 'spent', 'on', 'the', 'stadium', '?'],
          answerSentence: 'How much money was spent on the stadium?',
          explanation: 'Uncountable "money" takes singular "was + V3 (spent)".',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the sentence that accurately uses "expected to":',
          choiceOptions: [
            'The new metro line is expected to open next January.',
            'The new metro line expected to open next January.',
            'The new metro line is expect to opening next January.',
            'The new metro line was expected open next January.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'The new metro line is expected to open next January.',
          explanation: 'Use "is expected to + base verb (open)".',
        ),
        SentenceBuilderItem(
          prompt: 'Build a Past Simple Passive question about the competition winner:',
          wordTiles: ['Was', 'the', 'winning', 'design', 'chosen', 'in', '2015', '?'],
          answerSentence: 'Was the winning design chosen in 2015?',
          explanation: 'Was + singular subject + V3 (chosen) + in 2015?',
        ),
        SentenceBuilderItem(
          prompt: 'Build a Present Simple Passive sentence about the observation deck:',
          wordTiles: ['The', 'city', 'skyline', 'is', 'seen', 'from', 'the', 'top', 'floor', '.'],
          answerSentence: 'The city skyline is seen from the top floor.',
          explanation: 'is + V3 (seen).',
        ),
        SentenceBuilderItem(
          prompt: 'Fix the mistake in "What materials were the modern tower constructed from?":',
          choiceOptions: [
            'What materials was the modern tower constructed from?',
            'What materials did the modern tower constructed from?',
            'What materials were the modern tower construct from?',
            'What materials is the modern tower construct from?',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'What materials was the modern tower constructed from?',
          explanation: 'The subject is singular ("the modern tower"), so it requires "was ... constructed".',
        ),
      ],
    ),
    'game_23b_4': const WordScrambleGameSpec(
      title: 'Vocabulary Extension',
      subtitle: 'Unit 23B • Vocabulary Extension',
      instructions:
          'Unscramble 10 fresh modern architecture and construction words!',
      completionTitle: 'Vocabulary Extension Complete!',
      completionSubtitle:
          'You unscrambled all 10 extended modern architecture words!',
      items: [
        WordScrambleItem(
          targetWord: 'skyscraper',
          clue: 'Extremely tall modern city building with many floors of offices or apartments',
          meaning: 'Very tall modern building',
          imageAsset: 'assets/starter_images/u23b_2.jpg',
          hint: '10 letters: s k y _ c r a _ e r',
        ),
        WordScrambleItem(
          targetWord: 'elevator',
          clue: 'Moving lift inside a tall building that carries people up and down between floors',
          meaning: 'Passenger lift',
          imageAsset: 'assets/starter_images/u23b_2.jpg',
          hint: '8 letters: e l _ v a _ o r',
        ),
        WordScrambleItem(
          targetWord: 'blueprint',
          clue: 'Detailed technical drawing or plan that shows how a building will be constructed',
          meaning: 'Architectural plan',
          imageAsset: 'assets/starter_images/u23b_1.jpg',
          hint: '9 letters: b l u _ p r _ n t',
        ),
        WordScrambleItem(
          targetWord: 'landmark',
          clue: 'Famous building or statue that is easy to recognise and helps you know where you are',
          meaning: 'Famous recognisable sight',
          imageAsset: 'assets/starter_images/u23b_1.jpg',
          hint: '8 letters: l a n _ m a _ k',
        ),
        WordScrambleItem(
          targetWord: 'concrete',
          clue: 'Hard grey building material made by mixing cement, sand, gravel, and water',
          meaning: 'Strong building cement mix',
          imageAsset: 'assets/starter_images/u23b_1.jpg',
          hint: '8 letters: c o n _ r e _ e',
        ),
        WordScrambleItem(
          targetWord: 'gallery',
          clue: 'Large room or building where paintings and sculptures are shown to visitors',
          meaning: 'Art exhibition space',
          imageAsset: 'assets/starter_images/u23b_1.jpg',
          hint: '7 letters: g a _ l e _ y',
        ),
        WordScrambleItem(
          targetWord: 'renovation',
          clue: 'Process of repairing, painting, and modernising an old building',
          meaning: 'Building restoration',
          imageAsset: 'assets/starter_images/u23b_2.jpg',
          hint: '10 letters: r e n _ v a _ i o n',
        ),
        WordScrambleItem(
          targetWord: 'foundation',
          clue: 'Strong underground base of stone or concrete that supports a tall tower',
          meaning: 'Underground building base',
          imageAsset: 'assets/starter_images/u23b_2.jpg',
          hint: '10 letters: f o u _ d a _ i o n',
        ),
        WordScrambleItem(
          targetWord: 'balcony',
          clue: 'Platform with a railing on the outside wall of an upper floor',
          meaning: 'Upper-floor outdoor platform',
          imageAsset: 'assets/starter_images/u23b_2.jpg',
          hint: '7 letters: b a _ c o _ y',
        ),
        WordScrambleItem(
          targetWord: 'skylight',
          clue: 'Glass window built into the roof of a modern venue to let sunlight in',
          meaning: 'Roof glass window',
          imageAsset: 'assets/starter_images/u23b_1.jpg',
          hint: '8 letters: s k y _ i g _ t',
        ),
      ],
    ),
  },
  readAlongPassages: [
    // =========================================================================
    // UNIT 21A READ-ALONG PASSAGES
    // =========================================================================
    ReadAlongPassageModel(
      id: 'read_21a_funan',
      unitId: '21A',
      title: 'Unit 21A Reading 1: The Funan Era (Pages 111–112)',
      characterName: 'Funan History',
      passageText:
          'The Funan era began in the first century AD and ended in the sixth century AD. '
          'There are a few records in some Chinese accounts, and some people believe Funan is a Chinese translation of Phnom. '
          'China sent people to Funan by ship because they wanted to find ports in Southeast Asia to buy and sell products. '
          'Queen Soma, also called Neang Neak, married Hun Tean to stop a war. She was a significant queen, the first female leader of Funan, and a powerful military chief. '
          'India\'s cultures had a strong impact on Funan, and some Funanese monks studied both Sanskrit and Buddhism. '
          'Later, after a new trade road was made from Indonesia to China, Funan lost its huge income and the civilisation ended around the sixth century AD.',
      maxPoints: 10,
    ),
    ReadAlongPassageModel(
      id: 'read_21a_voicemail',
      unitId: '21A',
      title: 'Unit 21A Reading 2: Roth\'s Voicemail to Kosal (Page 113)',
      characterName: 'Roth',
      passageText:
          'Hey, Kosal! This is Roth. I learnt about the kingdom of Funan this morning, and I am super interested in it now! '
          'There wasn\'t much information in the textbook, so I\'m going to find other history books to read more. '
          'Anyway, did you know that Neang Neak was actually Queen Soma? I\'ve heard of them, but I didn\'t know they were the same person! '
          'When I was reading in the library this afternoon, I found some interesting facts about Funan. '
          'Firstly, Funanese people were fishermen and farmers. Secondly, Queen Soma didn\'t give the kingdom to Hun Tean at all. '
          'She continued to take care of Funan and made herself the first female ruler!',
      maxPoints: 10,
    ),

    // =========================================================================
    // UNIT 21B READ-ALONG PASSAGES
    // =========================================================================
    ReadAlongPassageModel(
      id: 'read_21b_chenla_1',
      unitId: '21B',
      title: 'Unit 21B Reading 1: King Bhavavarman I & Chenla (Page 115)',
      characterName: 'Kosal & Lynn',
      passageText:
          'Lynn asked Kosal to help her with her history homework about the kingdom of Chenla. '
          'Kosal explained that King Bhavavarman I fought and won the war around the sixth or seventh century AD, and the kingdom crowned him. '
          'Some accounts showed he might have been the grandson of the last king of Funan. '
          'After him, his cousin named Mahendravarman took the throne, and they didn\'t fight for it. '
          'Although Funan believed in Buddhism, the importance of Buddhism meant nothing to King Bhavavarman I. '
          'Instead, he followed Shaivism, which is a part of Hinduism whose god is Siva.',
      maxPoints: 10,
    ),
    ReadAlongPassageModel(
      id: 'read_21b_chenla_2',
      unitId: '21B',
      title: 'Unit 21B Reading 2: Water & Land Chenla (Page 115)',
      characterName: 'Kosal & Lynn',
      passageText:
          'Kosal asked Lynn if her teacher talked about Water and Land Chenla. '
          'Lynn remembered that Chenla was divided into two in the eighth century, around the year 707 AD. '
          'Do you know one of the reasons why it fell? Lynn said it was because they kept fighting each other. '
          'Kosal agreed that the wars from the inside really destroyed the kingdom. '
          'Historical events can feel sad, so Kosal and Lynn thanked each other after finishing their review.',
      maxPoints: 10,
    ),

    // =========================================================================
    // UNIT 22A READ-ALONG PASSAGES
    // =========================================================================
    ReadAlongPassageModel(
      id: 'read_22a_monarchy',
      unitId: '22A',
      title: 'Unit 22A Reading 1: What Is a Monarchy? (Page 117)',
      characterName: 'Monarchy Overview',
      passageText:
          'Monarchy is a system of government that involves kings and queens. '
          'Some countries have kings and queens, like the UK, Cambodia, Thailand and Spain. '
          'Usually, the parents pass on the throne to their children, and this goes on generation after generation. '
          'The king, queen and their children make up a royal family. '
          'When a king dies, he passes on the responsibility to his heir, who continues the work he started. '
          'People are very respectful around royal families and admire their leaders.',
      maxPoints: 10,
    ),
    ReadAlongPassageModel(
      id: 'read_22a_sihanouk_monineath',
      unitId: '22A',
      title: 'Unit 22A Reading 2: King Sihanouk & Queen Monineath (Pages 118–119)',
      characterName: 'Royal Biographies',
      passageText:
          'King Sihanouk was admired by many Cambodians because he cared deeply about his people and was very talented. '
          'He went to French schools in Vietnam and inherited the throne when he was 18 years old. '
          'He learnt to play the saxophone while he was in school, and he produced, directed and wrote many films. '
          'In 1952, he married Queen Norodom Monineath, who was born in Saigon in 1936 and won a beauty contest in 1951. '
          'She went to China with King Sihanouk and her entire family in 1979, and returned to Cambodia in 1991. '
          'In 2013, the government of Cambodia built a huge statue of King Sihanouk near the Independence Monument.',
      maxPoints: 10,
    ),

    // =========================================================================
    // UNIT 22B READ-ALONG PASSAGES
    // =========================================================================
    ReadAlongPassageModel(
      id: 'read_22b_queen_elizabeth',
      unitId: '22B',
      title: 'Unit 22B Reading 1: Queen Elizabeth II Stories (Page 120)',
      characterName: 'Queen Elizabeth II',
      passageText:
          'Queen Elizabeth II was the longest serving monarch in Britain, born in 1926 and queen since 1952. '
          'One day she was having a nice walk in Scotland when she met some American tourists who did not recognise her. '
          'When they asked if she had ever met the queen, she smiled and pointed to her policeman, saying, "No, but he has." '
          'On another occasion, her father died while she was travelling in Kenya, so a black dress was delivered to her at the airport. '
          'Once she was having dinner with some priests at the palace when a nervous priest quickly ate one of her dog biscuits from a silver plate!',
      maxPoints: 10,
    ),
    ReadAlongPassageModel(
      id: 'read_22b_bear_story',
      unitId: '22B',
      title: 'Unit 22B Reading 2: The Bear in the Park (Page 122)',
      characterName: 'Park Witness',
      passageText:
          'I was walking through the park on my way home from town when I saw a large bear standing in front of me. '
          'I got so scared, but then I noticed it was playing the violin. '
          'I was thinking of running when the bear suddenly said, "I\'m not a real bear, you know. This is just a special costume." '
          'Then he took his mask off. I couldn\'t believe it! It was Prince William, son of Queen Elizabeth II. '
          'He said he was playing at a children\'s party later and wanted to practise before the show. I listened for a while. He wasn\'t bad, for a bear!',
      maxPoints: 10,
    ),

    // =========================================================================
    // UNIT 23A READ-ALONG PASSAGES
    // =========================================================================
    ReadAlongPassageModel(
      id: 'read_23a_colosseum',
      unitId: '23A',
      title: 'Unit 23A Reading 1: Factsheet — The Colosseum (Page 123)',
      characterName: 'The Colosseum',
      passageText:
          'The Colosseum is an ancient amphitheatre in Rome, the capital of Italy. '
          'It was built between the years 72 and 80 AD, so it is over 2,000 years old. '
          'It was constructed from wood, stone and other materials, and theatre plays, concerts and sporting events were held there. '
          'It was damaged many times in the past by fires and earthquakes, and some materials were stolen by thieves hundreds of years ago. '
          'It was repaired after the damage, and today the Colosseum is visited by over 4 million tourists every year.',
      maxPoints: 10,
    ),
    ReadAlongPassageModel(
      id: 'read_23a_pyramids_taj',
      unitId: '23A',
      title: 'Unit 23A Reading 2: The Pyramids & Taj Mahal (Page 125)',
      characterName: 'Ancient Wonders',
      passageText:
          'The Pyramids of Giza in Egypt were built around 2600 BC, and the Pyramid of Khufu was the tallest building in the world for almost 4,000 years. '
          'Pharaohs were placed inside pyramids when they died, and Khufu is made of 2.3 million stones. Today the pyramids are visited by almost 15 million people each year. '
          'The Taj Mahal is located in Agra, India. It was started in 1632, finished in 1653, and constructed by around 20,000 craftsmen. '
          'It is made of white stone and gold, and it is visited by 7 million tourists every year.',
      maxPoints: 10,
    ),

    // =========================================================================
    // UNIT 23B READ-ALONG PASSAGES
    // =========================================================================
    ReadAlongPassageModel(
      id: 'read_23b_sydney_opera',
      unitId: '23B',
      title: 'Unit 23B Reading 1: The Sydney Opera House (Page 126)',
      characterName: 'Radio Programme',
      passageText:
          'The Sydney Opera House is located in Sydney, Australia, and it is one of the most recognisable buildings in the world. '
          'In the late 1940s, a concert venue was planned, and in 1955 a competition was won by an architect from Denmark. '
          'Construction was started in 1959. Although it was expected to cost 7 million dollars and take four years, it took 14 years and cost 102 million dollars before it was completed in 1973. '
          'Today, over 1,500 concerts are held there annually, and the building is visited by over 8 million people every year.',
      maxPoints: 10,
    ),
    ReadAlongPassageModel(
      id: 'read_23b_burj_eiffel',
      unitId: '23B',
      title: 'Unit 23B Reading 2: The Burj Khalifa & Eiffel Tower (Pages 127–128)',
      characterName: 'Encyclopedia',
      passageText:
          'The Burj Khalifa is located in Dubai, United Arab Emirates. Construction began in 2004, was completed in 2009, and opened in January 2010. '
          'It was designed by an American architect called Adrian Smith and is visited by almost 2 million visitors annually. '
          'The Eiffel Tower is located in Paris, France, and was built between 1887 and 1889. '
          'It is made of iron, is 324 metres tall, and was named after Gustave Eiffel. '
          'Today the Eiffel Tower is visited by 7 million people annually and climbed by 25,000 people a day.',
      maxPoints: 10,
    ),
  ],
  unitTests: [
    UnitTestModel(
      id: 'test_unit_21_1',
      unitId: '21',
      title: 'Unit 21 — Test 1',
      description: "Covers Unit 21A & 21B (Book Pages 111–116): Funan & Queen Soma, Roth's voicemail, Kosal & Lynn's Chenla conversation, past simple forms, regular vs irregular V2 verbs, and history vocabulary.",
      accessCode: '2121',
      grammarQuestions: [
        TestQuestionItem(
          id: 'g_21_1_1',
          prompt: '1. In Unit 21A Activity 2C (Page 112), what is the structure of a positive, negative, and question sentence in the Past Simple?',
          options: ["Positive: Subject + V1 • Negative: Subject + didn't + V2 • Question: Did + subject + V2?", "Positive: Subject + V2 + object • Negative: Subject + didn't + V1 • Question: Did + subject + V1?", 'Positive: Subject + was + V1 • Negative: Subject + not + V2 • Question: Was + subject + V2?', "Positive: Subject + have + V3 • Negative: Subject + haven't + V3 • Question: Have + subject + V3?"],
          correctAnswer: "Positive: Subject + V2 + object • Negative: Subject + didn't + V1 • Question: Did + subject + V1?",
          correctIndex: 1,
          explanation: "Activity 2C Look Box (Page 112): Positive = Subject + V2; Negative = didn't + V1; Question = did + V1.",
        ),
        TestQuestionItem(
          id: 'g_21_1_2',
          prompt: '2. In Unit 21A Activity 3A, what are the irregular past simple (V2) forms of "begin", "send", "lose", and "pay"?',
          options: ['began, sent, lost, paid', 'begun, sended, losed, payed', 'beginned, sent, lost, paid', 'began, send, lose, pay'],
          correctAnswer: 'began, sent, lost, paid',
          correctIndex: 0,
          explanation: 'Activity 3A (Page 112): begin -> began; send -> sent; lose -> lost; pay -> paid.',
        ),
        TestQuestionItem(
          id: 'g_21_1_3',
          prompt: '3. Complete Roth\'s voicemail in Unit 21A Activity 4B (#1, #2, #3): "This is what _______ (happen) when I _______ (not focus) during history class! Anyway, _______ you _______ (know) that Neang Neak was actually Queen Soma?"',
          options: ["happen ... didn't focused ... did ... knew", 'happened ... not focused ... was ... know', "was happen ... didn't focus ... have ... known", "happened ... didn't focus ... did ... know"],
          correctAnswer: "happened ... didn't focus ... did ... know",
          correctIndex: 3,
          explanation: "Activity 4B #1–3: happened (V2), didn't focus (didn't + V1), did you know (did + subject + V1).",
        ),
        TestQuestionItem(
          id: 'g_21_1_4',
          prompt: '4. Complete Roth\'s voicemail in Unit 21A Activity 4B (#9–12): "Queen Soma _______ (not give) the kingdom to Hun Tean at all. Well, Queen Soma _______ (not agree)! She _______ (continue) to take care of Funan, and _______ (make) herself the first female ruler!"',
          options: ["didn't gave ... didn't agreed ... continue ... maked", "not gave ... wasn't agree ... continued ... made", "didn't give ... didn't agree ... continued ... made", "hasn't given ... didn't agree ... continues ... makes"],
          correctAnswer: "didn't give ... didn't agree ... continued ... made",
          correctIndex: 2,
          explanation: "Activity 4B #9–12: didn't give, didn't agree, continued, made.",
        ),
        TestQuestionItem(
          id: 'g_21_1_5',
          prompt: '5. Complete Roth\'s voicemail in Unit 21A Activity 4B (#13–14): "Also, I don\'t know what they _______ (sell) to the Chinese people, but the economy _______ (improve) a lot after they started trading."',
          options: ['selled ... improve', 'sold ... improved', 'sold ... improving', 'did sold ... improved'],
          correctAnswer: 'sold ... improved',
          correctIndex: 1,
          explanation: 'Activity 4B #13–14: sell -> sold (irregular V2); improve -> improved (regular V2).',
        ),
        TestQuestionItem(
          id: 'g_21_1_6',
          prompt: '6. Complete Kosal & Lynn\'s conversation in Unit 21B Activity 3A (#1–4): "Who _______ (fight) and _______ (take) over Funan?" — "King Bhavavarman I _______ (win) the war and the kingdom _______ (crown) him."',
          options: ['fought ... took / won ... crowned', 'fighted ... taked / winned ... crowned', 'fought ... took / won ... crown', 'did fought ... took / win ... crowned'],
          correctAnswer: 'fought ... took / won ... crowned',
          correctIndex: 0,
          explanation: 'Activity 3A #1–4: fought, took, won, crowned.',
        ),
        TestQuestionItem(
          id: 'g_21_1_7',
          prompt: '7. Complete Unit 21B Activity 3A (#7, #10, #11): "I think they _______ (not fight) for the throne... Funan _______ (believe) in Buddhism, right? _______ Chenla also _______ (agree)? — No, the importance of Buddhism _______ (mean) nothing to him."',
          options: ["didn't fought ... believed ... Did ... agreed ... meaned", 'not fought ... believe ... Was ... agree ... meant', "weren't fight ... believed ... Did ... agree ... meant", "didn't fight ... believed ... Did ... agree ... meant"],
          correctAnswer: "didn't fight ... believed ... Did ... agree ... meant",
          correctIndex: 3,
          explanation: "Activity 3A #7, #10, #11: didn't fight, believed, Did Chenla also agree, meant.",
        ),
        TestQuestionItem(
          id: 'g_21_1_8',
          prompt: '8. Complete Unit 21B Activity 3A (#13–15): "Do you know one of the reasons why it _______ (fall)?" — "It was because they _______ (keep) fighting each other. The wars from the inside really _______ (destroy) the kingdom."',
          options: ['falled ... keeped ... destroyed', 'fell ... kept ... destroy', 'fell ... kept ... destroyed', 'fallen ... kept ... destroying'],
          correctAnswer: 'fell ... kept ... destroyed',
          correctIndex: 2,
          explanation: 'Activity 3A #13–15: fall -> fell; keep -> kept; destroy -> destroyed.',
        ),
        TestQuestionItem(
          id: 'g_21_1_9',
          prompt: '9. In Unit 21B Activity 4 (Page 116), how are the verbs sorted into Regular (-d/-ed/-ied) and Irregular?',
          options: ['Regular: fought, took, won, meant • Irregular: showed, studied, crowned, believed', 'Regular: showed, studied, crowned, believed, destroyed, wanted • Irregular: fought, took, won, meant, fell, kept', 'Regular: fell, kept, meant, won • Irregular: destroyed, wanted, studied', 'All 12 verbs in Activity 4 are irregular'],
          correctAnswer: 'Regular: showed, studied, crowned, believed, destroyed, wanted • Irregular: fought, took, won, meant, fell, kept',
          correctIndex: 1,
          explanation: 'TG Activity 4 (Page 116): 6 regular verbs and 6 irregular verbs.',
        ),
        TestQuestionItem(
          id: 'g_21_1_10',
          prompt: '10. How do regular verbs ending in consonant + y (like "marry" in 21A and "study" in 21B) form the Past Simple?',
          options: ['Change -y to -ied: married, studied', 'Just add -ed after y: marryed, studyed', 'Drop -y and add -d: marrd, studd', 'Keep the verb unchanged: marry, study'],
          correctAnswer: 'Change -y to -ied: married, studied',
          correctIndex: 0,
          explanation: 'Look Box (Page 116): Verbs ending in consonant + y change -y to -ied (married, studied).',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'v_21_1_1',
          prompt: '1. In Unit 21A Activity 1A (Page 111), match "civilisation", "impact", "significant", and "trade" to their definitions:',
          options: ['civilisation = human society with its own culture/way of life; impact = result that changed society; significant = important; trade = act of buying and selling', 'civilisation = army leader; impact = buying and selling; significant = written report; trade = historical period', 'civilisation = important; impact = human society; significant = buying and selling; trade = army leader', 'All four words mean "king or queen"'],
          correctAnswer: 'civilisation = human society with its own culture/way of life; impact = result that changed society; significant = important; trade = act of buying and selling',
          correctIndex: 0,
          explanation: 'Activity 1A #1–4: 1-A, 2-E, 3-G, 4-C.',
        ),
        TestQuestionItem(
          id: 'v_21_1_2',
          prompt: '2. In Unit 21A Activity 1A (#5–7), match "account", "military chief", and "era" to their definitions:',
          options: ['account = money in a bank; military chief = a monk; era = a ship', 'account = army leader; military chief = historical period; era = written report', 'account = buying and selling; military chief = farmer; era = port', 'account = a text or report describing a past event; military chief = a person who leads many soldiers; era = one point in time famous for its development or events'],
          correctAnswer: 'account = a text or report describing a past event; military chief = a person who leads many soldiers; era = one point in time famous for its development or events',
          correctIndex: 3,
          explanation: 'Activity 1A #5–7: 5-B, 6-F, 7-D.',
        ),
        TestQuestionItem(
          id: 'v_21_1_3',
          prompt: '3. According to the Unit 21A reading (Pages 111–112), what do some people believe the name "Funan" comes from, and when did the Funan era begin and end?',
          options: ['An Indian word for "ocean"; it began in the 6th century AD and ended in the 8th century AD.', 'A French word for "port"; it began in 707 AD and ended in 1952.', 'A Chinese translation of the Khmer word "Phnom" (mountain); it began in the 1st century AD and ended in the 6th century AD.', 'A Sanskrit word for "crown"; it lasted only ten years.'],
          correctAnswer: 'A Chinese translation of the Khmer word "Phnom" (mountain); it began in the 1st century AD and ended in the 6th century AD.',
          correctIndex: 2,
          explanation: 'Unit 21A Reading: Chinese translation of "Phnom"; 1st century AD to 6th century AD.',
        ),
        TestQuestionItem(
          id: 'v_21_1_4',
          prompt: '4. In Unit 21A (Page 112 & Activity 4B), who was Queen Soma (also called Neang Neak by Cambodians and Liv Yi by the Chinese), and who did she marry?',
          options: ['She was the sister of King Bhavavarman I; she married Mahendravarman.', 'She was the first female leader of Funan and a powerful military chief; she married an Indian man named Kaundinya (Hun Tean).', 'She was a Chinese sailor; she married a Funanese monk.', 'She was a modern writer; she never married.'],
          correctAnswer: 'She was the first female leader of Funan and a powerful military chief; she married an Indian man named Kaundinya (Hun Tean).',
          correctIndex: 1,
          explanation: 'Unit 21A Reading & Voicemail: First female leader of Funan and military chief; married Kaundinya (Hun Tean).',
        ),
        TestQuestionItem(
          id: 'v_21_1_5',
          prompt: '5. In Unit 21A Activity 2B #4 & #5, what two things did some Funanese monks study, and why did Funan lose its huge trading income around the 6th century AD?',
          options: ['They studied Sanskrit and Buddhism; after a new road was made from Indonesia to China, the Chinese paid less attention to Funan.', 'They studied French and English; a tsunami destroyed all the ships.', 'They studied Shaivism only; Queen Soma closed the ports.', 'They studied mathematics; gold ran out in the mountains.'],
          correctAnswer: 'They studied Sanskrit and Buddhism; after a new road was made from Indonesia to China, the Chinese paid less attention to Funan.',
          correctIndex: 0,
          explanation: 'Activity 2B #4 & #5: Studied Sanskrit and Buddhism; lost huge income after a new trade route was made from Indonesia to China.',
        ),
        TestQuestionItem(
          id: 'v_21_1_6',
          prompt: '6. In Unit 21B Activity 2A (Page 114), match "kingdom", "crown", and "event" to their definitions:',
          options: ['kingdom = a memory; crown = an army; event = a trade ship', 'kingdom = to make someone king; crown = a country; event = money from selling', 'kingdom = a temple; crown = a monk; event = a river', 'kingdom = a country with a king or queen as leader; crown = to make someone a king or queen; event = an important situation that happened in the past'],
          correctAnswer: 'kingdom = a country with a king or queen as leader; crown = to make someone a king or queen; event = an important situation that happened in the past',
          correctIndex: 3,
          explanation: 'Activity 2A Example, #1 & #2: kingdom, crown, event.',
        ),
        TestQuestionItem(
          id: 'v_21_1_7',
          prompt: '7. In Unit 21B Activity 2A (#3–5) and Activity 1, match "historical", "memory", "importance", and "income":',
          options: ['historical = about the past or history; memory = something we remember from the past; importance = something that is important; income = money we get after selling products', 'historical = future plan; memory = a war; importance = a king; income = a crown', 'historical = money earned; memory = about history; importance = a ship; income = a report', 'All four words refer to modern buildings'],
          correctAnswer: 'historical = about the past or history; memory = something we remember from the past; importance = something that is important; income = money we get after selling products',
          correctIndex: 0,
          explanation: 'Activity 1 & 2A #3–5: historical, memory, importance, income.',
        ),
        TestQuestionItem(
          id: 'v_21_1_8',
          prompt: '8. In Unit 21B Activity 3A & 3C (#1–2), who fought with Funan and won, who was he probably related to, and who took the throne after him without fighting?',
          options: ['King Mahendravarman fought Funan; he was the son of Hun Tean; Bhavavarman I took the throne next.', 'Queen Soma fought Chenla; she was the daughter of Siva.', 'King Bhavavarman I fought with Funan and won; he was probably the grandson of the last king of Funan; his cousin Mahendravarman took the throne next.', 'Kosal fought Funan in 707 AD.'],
          correctAnswer: 'King Bhavavarman I fought with Funan and won; he was probably the grandson of the last king of Funan; his cousin Mahendravarman took the throne next.',
          correctIndex: 2,
          explanation: 'TG Activity 3C #1 & #2: King Bhavavarman I won; grandson of the last king of Funan; cousin Mahendravarman succeeded him peacefully.',
        ),
        TestQuestionItem(
          id: 'v_21_1_9',
          prompt: '9. In Unit 21B Activity 3A & 3C (#3), what religion did King Bhavavarman I follow, and who is its god?',
          options: ['Buddhism', 'Shaivism — a part of Hinduism whose god is Siva', 'Islam', 'Christianity'],
          correctAnswer: 'Shaivism — a part of Hinduism whose god is Siva',
          correctIndex: 1,
          explanation: "Activity 3A & 3C #3: He didn't believe in Buddhism; he followed Shaivism (a part of Hinduism, god Siva).",
        ),
        TestQuestionItem(
          id: 'v_21_1_10',
          prompt: '10. In Unit 21B Activity 3A & 3C (#4–5), what two parts was Chenla divided into around 707 AD, and why did the kingdom of Chenla finally fall?',
          options: ['Water Chenla and Land Chenla; it fell because they kept fighting each other (internal wars destroyed the kingdom).', "Water Chenla and Forest Chenla; it fell because it didn't have enough money.", 'North Chenla and South Chenla; it fell because of a drought.', 'East Chenla and West Chenla; it fell because China attacked by ship.'],
          correctAnswer: 'Water Chenla and Land Chenla; it fell because they kept fighting each other (internal wars destroyed the kingdom).',
          correctIndex: 0,
          explanation: 'TG Activity 3C #4 & #5: Divided into Water and Land Chenla (~707 AD); fell because they kept fighting each other.',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'p_21_1_1',
          word: 'civilisation',
          phoneticHint: '/ˌsɪvəlaɪˈzeɪʃn/ • human society with its own culture',
          imagePaths: ['assets/starter_images/u21a_1.jpg'],
        ),
        VocabWord(
          id: 'p_21_1_2',
          word: 'significant',
          phoneticHint: '/sɪɡˈnɪfɪkənt/ • important',
          imagePaths: ['assets/starter_images/u21a_1.jpg'],
        ),
        VocabWord(
          id: 'p_21_1_3',
          word: 'account',
          phoneticHint: '/əˈkaʊnt/ • written text or report of a past event',
          imagePaths: ['assets/starter_images/u21a_2.jpg'],
        ),
        VocabWord(
          id: 'p_21_1_4',
          word: 'kingdom',
          phoneticHint: '/ˈkɪŋdəm/ • country ruled by a king or queen',
          imagePaths: ['assets/starter_images/u21b_1.jpg'],
        ),
        VocabWord(
          id: 'p_21_1_5',
          word: 'historical',
          phoneticHint: '/hɪˈstɒrɪkl/ • connected with history or the past',
          imagePaths: ['assets/starter_images/u21b_1.jpg'],
        ),
      ],
    ),

    UnitTestModel(
      id: 'test_unit_21_2',
      unitId: '21',
      title: 'Unit 21 — Test 2',
      description: 'Extension test for Unit 21: Tests past simple positive/negative/question structures, regular vs irregular V2 verbs, and Unit 21 history vocabulary in 100% fresh contexts.',
      accessCode: '2122',
      grammarQuestions: [
        TestQuestionItem(
          id: 'g_21_2_1',
          prompt: '1. Compare these two past simple questions: (a) "Who _______ the ancient canal?" vs (b) "Who _______ the queen _______ to the port?"',
          options: ['(a) did build / (b) sent', '(a) builded / (b) did ... sent', '(a) was build / (b) was ... send', '(a) built / (b) did ... send'],
          correctAnswer: '(a) built / (b) did ... send',
          correctIndex: 3,
          explanation: '(a) is a subject question ("Who built...?" uses V2 directly); (b) is an object question ("Who did the queen send?" uses did + subject + V1).',
        ),
        TestQuestionItem(
          id: 'g_21_2_2',
          prompt: '2. Choose the sentence where every Past Simple verb (positive and negative) is 100% grammatically accurate:',
          options: ["The traders didn't took the old mountain road; instead, they paid the harbour tax and sold their silk by the river.", "The traders didn't take the old mountain road; instead, they payed the harbour tax and selled their silk.", "The traders didn't take the old mountain road; instead, they paid the harbour tax and sold their silk by the river.", "The traders weren't take the old road, and they paid the tax."],
          correctAnswer: "The traders didn't take the old mountain road; instead, they paid the harbour tax and sold their silk by the river.",
          correctIndex: 2,
          explanation: '"didn\'t take" (didn\'t + V1), "paid" (V2 of pay), and "sold" (V2 of sell).',
        ),
        TestQuestionItem(
          id: 'g_21_2_3',
          prompt: '3. Which group contains ONLY irregular past simple (V2) verbs?',
          options: ['ended, wanted, stayed, married, improved, continued', 'began, sent, fought, took, won, meant, fell, kept', 'showed, studied, crowned, believed, destroyed, wanted', 'began, ended, fought, crowned, fell, destroyed'],
          correctAnswer: 'began, sent, fought, took, won, meant, fell, kept',
          correctIndex: 1,
          explanation: 'All 8 verbs in the correct group change their stem rather than adding -d/-ed/-ied.',
        ),
        TestQuestionItem(
          id: 'g_21_2_4',
          prompt: '4. Complete the dialogue about a museum visit: "_______ the stone inscriptions clear enough to read?" — "No, they _______, so the guide _______ their meaning to us."',
          options: ["Were ... weren't ... explained", "Did ... didn't ... explained", "Was ... wasn't ... explain", "Were ... didn't ... explaining"],
          correctAnswer: "Were ... weren't ... explained",
          correctIndex: 0,
          explanation: 'With the adjective "clear", use "Were ... / weren\'t"; for the action verb, use V2 "explained".',
        ),
        TestQuestionItem(
          id: 'g_21_2_5',
          prompt: '5. Which regular verb changes "-y" to "-ied" in the Past Simple (unlike "stayed", "played", and "destroyed")?',
          options: ['destroy -> destroied', 'stay -> staied', 'enjoy -> enjoied', 'marry -> married (and study -> studied)'],
          correctAnswer: 'marry -> married (and study -> studied)',
          correctIndex: 3,
          explanation: 'Verbs ending in a CONSONANT + y (marry, study, carry) change -y to -ied; vowel + y (stay, destroy) simply add -ed.',
        ),
        TestQuestionItem(
          id: 'g_21_2_6',
          prompt: '6. "Why _______ the kingdom _______ its main trading port in the sixth century?" — "Because foreign ships _______ stopping there."',
          options: ['did ... lost / stopped', 'was ... lose / stop', 'did ... lose / stopped', 'did ... lose / stoped'],
          correctAnswer: 'did ... lose / stopped',
          correctIndex: 2,
          explanation: 'Question: "Why did + subject + V1 (lose)?"; Answer: CVC regular verb "stop" doubles the p -> "stopped".',
        ),
        TestQuestionItem(
          id: 'g_21_2_7',
          prompt: '7. Spot and fix the grammar error: "The two cousins didn\'t fought for the crown when the old king died."',
          options: ["The two cousins didn't fighting for the crown when the old king died.", "The two cousins didn't fight for the crown when the old king died.", "The two cousins weren't fight for the crown when the old king died.", "The two cousins didn't fight for the crown when the old king die."],
          correctAnswer: "The two cousins didn't fight for the crown when the old king died.",
          correctIndex: 1,
          explanation: 'After "didn\'t", use the base form V1 ("fight", not V2 "fought").',
        ),
        TestQuestionItem(
          id: 'g_21_2_8',
          prompt: '8. Complete with the irregular V2 of "mean", "keep", and "fall": "The treaty _______ peace for thirty years, but later the princes _______ arguing and the alliance _______ apart."',
          options: ['meant ... kept ... fell', 'meaned ... keeped ... falled', 'meant ... keep ... fall', 'meaning ... kept ... fallen'],
          correctAnswer: 'meant ... kept ... fell',
          correctIndex: 0,
          explanation: 'mean -> meant; keep -> kept; fall -> fell.',
        ),
        TestQuestionItem(
          id: 'g_21_2_9',
          prompt: '9. "_______ the ancient monks _______ Sanskrit at the monastery?" — "Yes, they _______."',
          options: ['Were ... study / were', 'Did ... studied / did', 'Had ... study / had', 'Did ... study / did'],
          correctAnswer: 'Did ... study / did',
          correctIndex: 3,
          explanation: 'Use "Did + subject + V1 (study)?" and short answer "Yes, they did."',
        ),
        TestQuestionItem(
          id: 'g_21_2_10',
          prompt: '10. Choose the sentence that accurately describes a completed historical period:',
          options: ['The Funan era has lasted from the first century to the sixth century AD.', 'The Funan era is lasting from the first century to the sixth century AD.', 'The Funan era lasted from the first century to the sixth century AD.', "The Funan era didn't lasted until the eighth century AD."],
          correctAnswer: 'The Funan era lasted from the first century to the sixth century AD.',
          correctIndex: 2,
          explanation: 'Use Past Simple ("lasted") for a completely finished historical period in the past.',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'v_21_2_1',
          prompt: "1. Archaeologists discovered a Chinese traveler's written _______ from the third century that described the busy markets and walled towns of the region.",
          options: ['income', 'account', 'crown', 'military chief'],
          correctAnswer: 'account',
          correctIndex: 1,
          explanation: 'Unit 21A vocabulary: "account" = a written text or report describing past events.',
        ),
        TestQuestionItem(
          id: 'v_21_2_2',
          prompt: '2. Sea _______ between Southeast Asian ports, India, and China brought gold, glass beads, and spices into the kingdom and created a huge _______.',
          options: ['trade ... income', 'memory ... era', 'crown ... event', 'impact ... account'],
          correctAnswer: 'trade ... income',
          correctIndex: 0,
          explanation: 'Unit 21A/21B vocabulary: "trade" (buying and selling) and "income" (money earned from selling products).',
        ),
        TestQuestionItem(
          id: 'v_21_2_3',
          prompt: '3. Indian art, writing systems, and religious ideas had a lasting _______ on the early _______ of Southeast Asia.',
          options: ['account ... military chief', 'income ... crown', 'memory ... trade', 'impact ... civilisation'],
          correctAnswer: 'impact ... civilisation',
          correctIndex: 3,
          explanation: 'Unit 21A vocabulary: "have a strong impact on a civilisation".',
        ),
        TestQuestionItem(
          id: 'v_21_2_4',
          prompt: '4. In 802 AD, a solemn ceremony was held on Mount Mahendraparvata to _______ Jayavarman II as the supreme king.',
          options: ['destroy', 'divide', 'crown', 'sell'],
          correctAnswer: 'crown',
          correctIndex: 2,
          explanation: 'Unit 21B vocabulary: "crown" (v) = to make someone a king or queen.',
        ),
        TestQuestionItem(
          id: 'v_21_2_5',
          prompt: '5. A brave _______ led the royal soldiers to defend the river border against foreign invaders.',
          options: ['fisherman', 'military chief', 'merchant', 'monk'],
          correctAnswer: 'military chief',
          correctIndex: 1,
          explanation: 'Unit 21A vocabulary: "military chief" = a person who leads many soldiers.',
        ),
        TestQuestionItem(
          id: 'v_21_2_6',
          prompt: '6. Building the great reservoirs at Angkor was a _______ achievement that helped farmers grow rice all year round.',
          options: ['significant', 'divided', 'forgotten', 'ordinary'],
          correctAnswer: 'significant',
          correctIndex: 0,
          explanation: 'Unit 21A vocabulary: "significant" = very important.',
        ),
        TestQuestionItem(
          id: 'v_21_2_7',
          prompt: '7. Our class visited the national museum to look at _______ objects such as seventh-century stone statues and bronze bells.',
          options: ['modern', 'future', 'spoken', 'historical'],
          correctAnswer: 'historical',
          correctIndex: 3,
          explanation: 'Unit 21B vocabulary: "historical" (adj) = connected with history and the past.',
        ),
        TestQuestionItem(
          id: 'v_21_2_8',
          prompt: '8. Every November, the town holds a festival in _______ of the ancestors who founded the community.',
          options: ['income', 'trade', 'memory', 'account'],
          correctAnswer: 'memory',
          correctIndex: 2,
          explanation: 'Unit 21B vocabulary: "memory" = something remembered from the past.',
        ),
        TestQuestionItem(
          id: 'v_21_2_9',
          prompt: '9. Our history teacher explained the _______ of preserving ancient temple inscriptions so future generations can learn from them.',
          options: ['era', 'importance', 'event', 'kingdom'],
          correctAnswer: 'importance',
          correctIndex: 1,
          explanation: 'Unit 21B vocabulary: "importance" (n) = the quality of being important.',
        ),
        TestQuestionItem(
          id: 'v_21_2_10',
          prompt: '10. The Angkor _______ lasted for several centuries and is famous for its remarkable stone architecture and water engineering.',
          options: ['era', 'account', 'income', 'memory'],
          correctAnswer: 'era',
          correctIndex: 0,
          explanation: 'Unit 21A vocabulary: "era" = a period of time in history famous for its developments or events.',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'p_21_2_1',
          word: 'impact',
          phoneticHint: '/ˈɪmpækt/ • strong effect or change on society',
          imagePaths: ['assets/starter_images/u21a_1.jpg'],
        ),
        VocabWord(
          id: 'p_21_2_2',
          word: 'trade',
          phoneticHint: '/treɪd/ • the act of buying and selling goods',
          imagePaths: ['assets/starter_images/u21a_2.jpg'],
        ),
        VocabWord(
          id: 'p_21_2_3',
          word: 'memory',
          phoneticHint: '/ˈmeməri/ • something we remember from the past',
          imagePaths: ['assets/starter_images/u21b_1.jpg'],
        ),
        VocabWord(
          id: 'p_21_2_4',
          word: 'importance',
          phoneticHint: '/ɪmˈpɔːtns/ • noun form of important',
          imagePaths: ['assets/starter_images/u21b_2.jpg'],
        ),
        VocabWord(
          id: 'p_21_2_5',
          word: 'crown',
          phoneticHint: '/kraʊn/ • make someone a king or queen',
          imagePaths: ['assets/starter_images/u21b_2.jpg'],
        ),
      ],
    ),

    UnitTestModel(
      id: 'test_unit_22_1',
      unitId: '22',
      title: 'Unit 22 — Test 1',
      description: "Covers Unit 22A & 22B (Book Pages 117–122): Monarchy vocabulary, King Norodom Sihanouk & Queen Mother Monineath biographies, Queen Elizabeth II's true stories, Past Continuous + Past Simple interruptions, and Prince William's bear story.",
      accessCode: '2221',
      grammarQuestions: [
        TestQuestionItem(
          id: 'g_22_1_1',
          prompt: '1. In Unit 22A Activity 3 (Page 118), how are the past simple verbs sorted into Regular (R) and Irregular (IR)?',
          options: ['Regular: went, became, built • Irregular: cared, admired, produced', 'Regular: held, wrote, had • Irregular: cared, produced', 'All 9 verbs in Activity 3 are regular', 'Regular: cared, admired, produced • Irregular: went, became, had, built, held, wrote'],
          correctAnswer: 'Regular: cared, admired, produced • Irregular: went, became, had, built, held, wrote',
          correctIndex: 3,
          explanation: 'TG Activity 3B (Page 118): cared, admired, produced are Regular (R); went, became, had, built, held, wrote are Irregular (IR).',
        ),
        TestQuestionItem(
          id: 'g_22_1_2',
          prompt: '2. Complete Unit 22A Activity 4A (#1–3 & #5): "King Sihanouk _______ to French schools in Vietnam. His eldest son _______ a co-prime minister in 1993. He _______ to play the saxophone... The government _______ a statue of him in 2013."',
          options: ['goed ... become ... learn ... builded', 'went ... became ... learning ... build', 'went ... became ... learnt ... built', 'gone ... became ... learnt ... built'],
          correctAnswer: 'went ... became ... learnt ... built',
          correctIndex: 2,
          explanation: 'Activity 4A: 1. went; 2. became; 3. learnt; 5. built.',
        ),
        TestQuestionItem(
          id: 'g_22_1_3',
          prompt: '3. Complete Queen Mother Monineath\'s timeline in Unit 22A Activity 5A (Page 119): "1936: _______ in Saigon • 1951: _______ a beauty contest • 1952: _______ King Sihanouk • 1979: _______ to China • 1991: _______ to Cambodia."',
          options: ['borned ... winned ... marryed ... goed ... return', 'was born ... won ... married ... went ... returned', 'was born ... won ... married ... gone ... returning', 'is born ... wins ... marries ... goes ... returns'],
          correctAnswer: 'was born ... won ... married ... went ... returned',
          correctIndex: 1,
          explanation: 'TG Activity 5A: was born (1936), won (1951), married (1952), went (1979), returned (1991).',
        ),
        TestQuestionItem(
          id: 'g_22_1_4',
          prompt: '4. According to the Unit 22B Look Box (Page 121), how do we use the Past Continuous and the Simple Past together in one sentence?',
          options: ['We use Past Continuous (was/were + verb-ing) for a longer action, and Simple Past (V2) for an action that interrupted it.', 'We use Simple Past for the longer action, and Past Continuous for the short interrupting action.', 'We use Past Continuous for future plans.', 'Both actions must always use was/were + verb-ing.'],
          correctAnswer: 'We use Past Continuous (was/were + verb-ing) for a longer action, and Simple Past (V2) for an action that interrupted it.',
          correctIndex: 0,
          explanation: 'Look Box (Page 121): Past continuous = longer action in the past; combined with simple past when one action interrupts another.',
        ),
        TestQuestionItem(
          id: 'g_22_1_5',
          prompt: '5. Complete Unit 22B Activity 3 (#1–3, Page 121): "(1) She _______ some tourists while she _______ a walk. (2) Her father _______ while she _______ in Kenya. (3) She _______ dinner with some priests when one of the workers _______ biscuits."',
          options: ['(1) was meeting ... had / (2) was dying ... travelled / (3) had ... was bringing', '(1) meet ... was have / (2) died ... were travelling / (3) were having ... bring', '(1) met ... had / (2) died ... travelled / (3) had ... brought', '(1) met ... was having / (2) died ... was travelling / (3) was having ... brought'],
          correctAnswer: '(1) met ... was having / (2) died ... was travelling / (3) was having ... brought',
          correctIndex: 3,
          explanation: 'TG Activity 3 #1–3: 1. met / was having; 2. died / was travelling; 3. was having / brought.',
        ),
        TestQuestionItem(
          id: 'g_22_1_6',
          prompt: '6. According to the TG Focus Box on Page 121, which sentence uses the comma rule with "When" or "While" accurately?',
          options: ['I was doing my homework, when my computer broke.', 'When, my computer broke I was doing my homework.', 'When my computer broke, I was doing my homework. (Comma after the When-clause when it comes first)', 'When my computer broke I was doing, my homework.'],
          correctAnswer: 'When my computer broke, I was doing my homework. (Comma after the When-clause when it comes first)',
          correctIndex: 2,
          explanation: 'TG Page 121 Focus Box: Put a comma at the end of the "When..." clause when it comes at the start of the sentence.',
        ),
        TestQuestionItem(
          id: 'g_22_1_7',
          prompt: '7. In Unit 22B Activity 4A & 4B (#1–3, Pages 121–122), choose the right past continuous questions and answers for the park picture:',
          options: ['#1 Were the man eating a pizza? — Yes, he did. • #2 Was the two women drinking water? — Yes, they were.', "#1 Was the man in a red t-shirt eating a pizza? — Yes, he was. • #2 Were the two women drinking water? — No, they weren't. They were drinking coffee.", "#1 Did the man eating a pizza? — No, he wasn't. • #2 Were the two women drink water? — No, they didn't.", '#1 Was the man eat a pizza? — Yes, he was.'],
          correctAnswer: "#1 Was the man in a red t-shirt eating a pizza? — Yes, he was. • #2 Were the two women drinking water? — No, they weren't. They were drinking coffee.",
          correctIndex: 1,
          explanation: "TG Activity 4A/4B #1 & #2: Was the man... Yes, he was; Were the two women... No, they weren't. They were drinking coffee.",
        ),
        TestQuestionItem(
          id: 'g_22_1_8',
          prompt: '8. In Unit 22B Activity 4A & 4B (#3–5), what are the accurate answers for (3) the woman in the red dress, (4) the chef, and (5) the man with sunglasses?',
          options: ["#3 No, she wasn't. She was sleeping on a sofa. • #4 Yes, he was (running after a man). • #5 No, he wasn't. He was reading a newspaper.", "#3 Yes, she was sitting down. • #4 No, he wasn't. • #5 Yes, he was reading a book.", '#3 She was drinking coffee. • #4 He was sleeping. • #5 He was eating pizza.', "#3 No, she didn't. • #4 Yes, he did. • #5 No, he didn't."],
          correctAnswer: "#3 No, she wasn't. She was sleeping on a sofa. • #4 Yes, he was (running after a man). • #5 No, he wasn't. He was reading a newspaper.",
          correctIndex: 0,
          explanation: 'TG Activity 4B #3–5: 3. sleeping on a sofa; 4. Yes, he was; 5. reading a newspaper.',
        ),
        TestQuestionItem(
          id: 'g_22_1_9',
          prompt: '9. Complete the bear story in Unit 22B Activity 5 (#1–4, Page 122): "A few months ago, I _______ through the park when I _______ a large bear... I _______ so scared but then I noticed it _______ the violin."',
          options: ['walked ... was seeing ... was getting ... played', 'were walking ... saw ... got ... playing', 'was walking ... see ... get ... was play', 'was walking ... saw ... got ... was playing'],
          correctAnswer: 'was walking ... saw ... got ... was playing',
          correctIndex: 3,
          explanation: 'TG Activity 5 #1–4: 1. was walking; 2. saw; 3. got; 4. was playing.',
        ),
        TestQuestionItem(
          id: 'g_22_1_10',
          prompt: '10. Complete the rest of the bear story in Unit 22B Activity 5 (#5–10): "I _______ of running when the bear suddenly _______... Then he _______ his mask off... He said he _______ at a children\'s party later and _______ to practise before the show! I _______ my eyes!"',
          options: ["thought ... was saying ... was taking ... played ... was wanting ... didn't believed", "was thinking ... say ... take ... playing ... wanted ... can't believe", "was thinking ... said ... took ... was playing ... wanted ... couldn't believe", "were thinking ... said ... took ... was playing ... want ... couldn't believed"],
          correctAnswer: "was thinking ... said ... took ... was playing ... wanted ... couldn't believe",
          correctIndex: 2,
          explanation: "TG Activity 5 #5–10: 5. was thinking; 6. said; 7. took; 8. was playing; 9. wanted; 10. couldn't believe.",
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'v_22_1_1',
          prompt: '1. In Unit 22A Activity 2A (Page 117), match "monarchy", "heir", "throne", and "royal family" to their meanings:',
          options: ['monarchy = system of having a king or queen; heir = someone who continues the work of an important person who died; throne = being a ruler; royal family = the king, queen, and their family members', 'monarchy = a palace; heir = a film director; throne = a beauty contest; royal family = a group of soldiers', 'monarchy = being a ruler; heir = system of having a king; throne = next successor; royal family = an election', 'All four terms mean "a prime minister"'],
          correctAnswer: 'monarchy = system of having a king or queen; heir = someone who continues the work of an important person who died; throne = being a ruler; royal family = the king, queen, and their family members',
          correctIndex: 0,
          explanation: 'TG Activity 2A: 1-c, 2-d, 3-a, 4-b.',
        ),
        TestQuestionItem(
          id: 'v_22_1_2',
          prompt: '2. In the Unit 22A Activity 2B listening, what happens to the throne when a king or queen dies, and how do people behave around the royal family?',
          options: ['A new king is chosen in a beauty contest; people shout loudly.', 'Their eldest child or closest relative inherits the throne; people are very respectful (they bow and stay quiet).', 'The prime minister becomes king; people ask for autographs.', 'The throne is sold; people ignore them.'],
          correctAnswer: 'Their eldest child or closest relative inherits the throne; people are very respectful (they bow and stay quiet).',
          correctIndex: 1,
          explanation: 'Activity 2B Audioscript: The eldest child or closest relative inherits the throne; people bow and stay quiet out of respect.',
        ),
        TestQuestionItem(
          id: 'v_22_1_3',
          prompt: '3. In Unit 22A Activity 4 (Page 118), how old was King Sihanouk when he inherited the throne, and where did he attend French schools?',
          options: ['He was 18 years old when he inherited the throne, and he went to French schools in Vietnam.', 'He was 6 years old, and he went to school in London.', 'He was 25 years old, and he went to school in Beijing.', 'He was 15 years old, and he went to school in Paris.'],
          correctAnswer: 'He was 18 years old when he inherited the throne, and he went to French schools in Vietnam.',
          correctIndex: 0,
          explanation: 'Activity 4A #1 & 4B #1: Inherited the throne at 18; went to French schools in Vietnam.',
        ),
        TestQuestionItem(
          id: 'v_22_1_4',
          prompt: "4. In Unit 22A Activity 4, who were the two co-prime ministers after Cambodia's first democratic election in 1993, and who is the current king of Cambodia mentioned in the audio?",
          options: ['King Sihanouk and Queen Monineath; the current king is Prince William.', 'King Bhavavarman I and Mahendravarman.', 'Kosal and Somnang.', 'Prince Norodom Ranariddh and Prime Minister Hun Sen; the current king is King Norodom Sihamoni.'],
          correctAnswer: 'Prince Norodom Ranariddh and Prime Minister Hun Sen; the current king is King Norodom Sihamoni.',
          correctIndex: 3,
          explanation: 'Activity 4 Audioscript & 4B #2–3: Norodom Ranariddh and Prime Minister Hun Sen (co-prime ministers in 1993); King Norodom Sihamoni.',
        ),
        TestQuestionItem(
          id: 'v_22_1_5',
          prompt: '5. In Unit 22A Activity 4, what musical instrument did King Sihanouk learn at school, how did he entertain guests in important meetings, and what was built in 2013?',
          options: ['He learnt the violin; he cooked dinner for his guests; a bridge was built in 2013.', 'He learnt the piano; he sang opera; a stadium was built in 2013.', 'He learnt the saxophone; he showed his guests the films he produced/directed/wrote; a huge statue of him was built near the Independence Monument in 2013.', 'He learnt the drums; he played football; a school was built in 2013.'],
          correctAnswer: 'He learnt the saxophone; he showed his guests the films he produced/directed/wrote; a huge statue of him was built near the Independence Monument in 2013.',
          correctIndex: 2,
          explanation: 'Activity 4A #3, #5 & 4B #4–5: Saxophone; showed his films; a huge statue built in 2013.',
        ),
        TestQuestionItem(
          id: 'v_22_1_6',
          prompt: '6. In Unit 22B Activity 1B (Page 120), when was Queen Elizabeth II born, when did she become queen, who gave her a home at age 6, and which football team is she a fan of?',
          options: ['Born in 1936, became queen in 1951, given a home by Scotland, and is a fan of Liverpool.', 'Born in 1926, became queen in 1952, given her first home at age 6 by the people of Wales, and is a fan of Arsenal.', 'Born in 1952, became queen in 1991, given a home by Kenya, and is a fan of Chelsea.', 'Born in 1920, became queen in 1940, and is a fan of Manchester United.'],
          correctAnswer: 'Born in 1926, became queen in 1952, given her first home at age 6 by the people of Wales, and is a fan of Arsenal.',
          correctIndex: 1,
          explanation: 'Activity 1B (Page 120): Born 1926, queen in 1952, first home at age 6 from the people of Wales, Arsenal fan, drives without a licence.',
        ),
        TestQuestionItem(
          id: 'v_22_1_7',
          prompt: "7. In Unit 22B Activity 2A Story 1, why didn't the American tourists in Scotland recognise Queen Elizabeth II, and what did she reply when they asked if she had ever met the queen?",
          options: ['She was wearing normal clothes (a headscarf); she pointed to her policeman and said, "No, but he has."', 'She was wearing a bear costume; she said, "Yes, I am the queen!"', 'She was wearing a crown; she ran away.', "It was dark at night; she didn't speak English."],
          correctAnswer: 'She was wearing normal clothes (a headscarf); she pointed to her policeman and said, "No, but he has."',
          correctIndex: 0,
          explanation: 'Activity 2A Story 1: She was dressed in normal walking clothes; she pointed to her policeman and joked, "No, but he has."',
        ),
        TestQuestionItem(
          id: 'v_22_1_8',
          prompt: '8. In Unit 22B Activity 2A Story 2, where was Queen Elizabeth II travelling when her father King George VII died, and why did she have to wait on the plane at the airport?',
          options: ['She was travelling in Scotland; she lost her passport.', 'She was travelling in Australia; the plane door was stuck.', 'She was travelling in Wales; it was raining heavily.', 'She was travelling in Kenya; she had to wait for someone to deliver a black dress (all-black outfit) before stepping out of the plane.'],
          correctAnswer: 'She was travelling in Kenya; she had to wait for someone to deliver a black dress (all-black outfit) before stepping out of the plane.',
          correctIndex: 3,
          explanation: 'Activity 2A Story 2 & 2B #2–3: In Kenya; royal members must wear an all-black outfit when someone in the family dies.',
        ),
        TestQuestionItem(
          id: 'v_22_1_9',
          prompt: '9. In Unit 22B Activity 2A Story 3, why did the priest grab a biscuit from the silver plate at the palace, and who were those biscuits actually for?',
          options: ['He was very angry; the biscuits were for the palace guards.', 'He wanted to feed his horse; the biscuits were made of chocolate.', 'He was very nervous sitting next to the queen; the biscuits were actually dog biscuits for her dogs!', 'The queen told him to eat all of them.'],
          correctAnswer: 'He was very nervous sitting next to the queen; the biscuits were actually dog biscuits for her dogs!',
          correctIndex: 2,
          explanation: "Activity 2A Story 3 & 2B #4–5: The priest felt nervous; the biscuits were for the queen's dogs.",
        ),
        TestQuestionItem(
          id: 'v_22_1_10',
          prompt: '10. In Unit 22B Activity 5 (Page 122), why was Prince William wearing a bear costume and playing the violin in the park?',
          options: ['He lost a bet with his brother.', "He was playing at a children's party later and wanted to practise before the show without anyone recognising him!", 'He was filming a movie with King Sihanouk.', 'He was hiding from American tourists.'],
          correctAnswer: "He was playing at a children's party later and wanted to practise before the show without anyone recognising him!",
          correctIndex: 1,
          explanation: "Activity 5 (Page 122): He was playing at a children's party later and wanted to practise before the show.",
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'p_22_1_1',
          word: 'monarchy',
          phoneticHint: '/ˈmɒnəki/ • system of having a king or queen',
          imagePaths: ['assets/starter_images/u22a_1.jpg'],
        ),
        VocabWord(
          id: 'p_22_1_2',
          word: 'heir',
          phoneticHint: '/eə(r)/ • silent h! Next person to inherit the throne',
          imagePaths: ['assets/starter_images/u22a_1.jpg'],
        ),
        VocabWord(
          id: 'p_22_1_3',
          word: 'throne',
          phoneticHint: '/θrəʊn/ • position of being a royal ruler',
          imagePaths: ['assets/starter_images/u22a_1.jpg'],
        ),
        VocabWord(
          id: 'p_22_1_4',
          word: 'recognise',
          phoneticHint: '/ˈrekəɡnaɪz/ • know who someone is when you see them',
          imagePaths: ['assets/starter_images/u22b_1.jpg'],
        ),
        VocabWord(
          id: 'p_22_1_5',
          word: 'violin',
          phoneticHint: '/ˌvaɪəˈlɪn/ • string instrument played with a bow',
          imagePaths: ['assets/starter_images/u22b_2.jpg'],
        ),
      ],
    ),

    UnitTestModel(
      id: 'test_unit_22_2',
      unitId: '22',
      title: 'Unit 22 — Test 2',
      description: 'Extension test for Unit 22: Tests Past Continuous vs Past Simple interruptions, when/while clauses, comma rules, and monarchy/storytelling vocabulary in 100% fresh contexts.',
      accessCode: '2222',
      grammarQuestions: [
        TestQuestionItem(
          id: 'g_22_2_1',
          prompt: '1. Complete the narrative: "While the royal carriage _______ slowly down the avenue, a little boy _______ out from the crowd and _______ a bouquet of flowers to the queen."',
          options: ['was moving ... stepped ... handed', 'moved ... was stepping ... was handing', 'were moving ... stepped ... handed', 'was move ... step ... handed'],
          correctAnswer: 'was moving ... stepped ... handed',
          correctIndex: 0,
          explanation: '"was moving" is the longer background action after "While"; "stepped" and "handed" are the short past simple actions.',
        ),
        TestQuestionItem(
          id: 'g_22_2_2',
          prompt: '2. Which sentence is punctuated and structured with 100% accuracy according to Unit 22B rules?',
          options: ['When the palace clock was striking midnight the guests danced in the hall.', 'The guests were still dancing in the hall, when the palace clock struck midnight.', 'While the palace clock struck midnight, the guests were dance in the hall.', 'When the palace clock struck midnight, the guests were still dancing in the hall.'],
          correctAnswer: 'When the palace clock struck midnight, the guests were still dancing in the hall.',
          correctIndex: 3,
          explanation: 'Put a comma after the initial "When + past simple" clause, followed by the main "were dancing" clause (and no comma when "when" is in the middle).',
        ),
        TestQuestionItem(
          id: 'g_22_2_3',
          prompt: '3. "_______ the musicians _______ their instruments when the king _______ the concert hall?" — "Yes, they _______."',
          options: ['Was ... tuning ... entered / was', 'Did ... tune ... was entering / did', 'Were ... tuning ... entered / were', 'Were ... tune ... entered / were'],
          correctAnswer: 'Were ... tuning ... entered / were',
          correctIndex: 2,
          explanation: 'Plural "the musicians" takes "Were ... tuning" + "when the king entered", and short answer "Yes, they were."',
        ),
        TestQuestionItem(
          id: 'g_22_2_4',
          prompt: '4. Choose the sentence where TWO longer actions were happening at the exact same time in the past:',
          options: ['When the king greeted the ambassadors, the queen opened the letter.', 'While the king was greeting the ambassadors, the queen was speaking with the doctors.', 'The king was greeting the ambassadors when the phone rang.', 'Did the king greet the ambassadors while he was in Paris?'],
          correctAnswer: 'While the king was greeting the ambassadors, the queen was speaking with the doctors.',
          correctIndex: 1,
          explanation: 'Two simultaneous background actions in the past both use Past Continuous ("was greeting ... while ... was speaking").',
        ),
        TestQuestionItem(
          id: 'g_22_2_5',
          prompt: '5. Complete the biography excerpt: "Princess Bopha _______ in 1943, _______ traditional royal ballet as a child, and _______ Cambodia\'s culture across the world."',
          options: ['was born ... learnt ... represented', 'borned ... learn ... represent', 'was born ... was learning ... was representing', 'were born ... learnt ... represented'],
          correctAnswer: 'was born ... learnt ... represented',
          correctIndex: 0,
          explanation: 'Completed biographical milestones use "was born" + Past Simple V2 ("learnt", "represented").',
        ),
        TestQuestionItem(
          id: 'g_22_2_6',
          prompt: '6. "What _______ the palace chef _______ when the kitchen alarm _______ off?" — "He _______ a birthday cake for the prince!"',
          options: ['were ... baking ... went / decorated', 'did ... bake ... was going / was decorating', 'was ... bake ... went / decorated', 'was ... baking ... went / was decorating'],
          correctAnswer: 'was ... baking ... went / was decorating',
          correctIndex: 3,
          explanation: 'Question: "What was the chef baking when the alarm went off?" -> Answer: "He was decorating...".',
        ),
        TestQuestionItem(
          id: 'g_22_2_7',
          prompt: '7. Look at the park scene: "Was the elderly gentleman feeding the pigeons?" — "No, he _______. He _______ on a wooden bench and _______ a magazine."',
          options: ["didn't ... sat ... read", "weren't ... was sitting ... read", "wasn't ... was sitting ... reading", "wasn't ... is sitting ... reading"],
          correctAnswer: "wasn't ... was sitting ... reading",
          correctIndex: 2,
          explanation: '"No, he wasn\'t. He was sitting ... and (was) reading a magazine."',
        ),
        TestQuestionItem(
          id: 'g_22_2_8',
          prompt: '8. Why is "While I walked through the palace garden, I was finding an old silver coin" wrong?',
          options: ['Because "while" can only be used with future tense', 'Because walking is the longer background action ("was walking") and finding the coin is the short interrupting action ("found")', 'Because "found" is a regular verb', 'Because "palace" is plural'],
          correctAnswer: 'Because walking is the longer background action ("was walking") and finding the coin is the short interrupting action ("found")',
          correctIndex: 1,
          explanation: 'The longer background action takes Past Continuous ("was walking"), and the sudden discovery takes Past Simple ("found").',
        ),
        TestQuestionItem(
          id: 'g_22_2_9',
          prompt: '9. Which group contains ONLY irregular Past Simple (V2) verbs from Unit 22?',
          options: ['went, became, built, held, wrote, won, met, brought, saw, took', 'cared, admired, produced, married, returned, noticed, wanted, played', 'went, cared, became, admired, built, produced', 'walked, cooked, arrived, travelled,died, smiled'],
          correctAnswer: 'went, became, built, held, wrote, won, met, brought, saw, took',
          correctIndex: 0,
          explanation: 'Every verb in that group forms its past simple irregularly without adding -d/-ed.',
        ),
        TestQuestionItem(
          id: 'g_22_2_10',
          prompt: '10. "Nobody _______ the prince at the bookshop because he _______ dark sunglasses and an ordinary raincoat."',
          options: ['was recognising ... wore', 'recognise ... was wearing', 'recognised ... were wearing', 'recognised ... was wearing'],
          correctAnswer: 'recognised ... was wearing',
          correctIndex: 3,
          explanation: '"Nobody recognised" (completed past fact) + "because he was wearing..." (ongoing state/background during the visit).',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'v_22_2_1',
          prompt: '1. In a constitutional _______, the king or queen serves as the ceremonial head of state while an elected parliament makes the laws.',
          options: ['statue', 'costume', 'monarchy', 'ceremony'],
          correctAnswer: 'monarchy',
          correctIndex: 2,
          explanation: 'Unit 22A vocabulary: "monarchy" = a system of government with a king or queen.',
        ),
        TestQuestionItem(
          id: 'v_22_2_2',
          prompt: '2. As the eldest child of the king, the crown prince is the official _______ to the _______.',
          options: ['monarch ... saxophone', 'heir ... throne', 'priest ... palace', 'tourist ... licence'],
          correctAnswer: 'heir ... throne',
          correctIndex: 1,
          explanation: 'Unit 22A vocabulary: "heir" (next successor) and "throne" (position of ruler).',
        ),
        TestQuestionItem(
          id: 'v_22_2_3',
          prompt: '3. Even though my childhood friend had grown a beard, I managed to _______ his voice immediately when he spoke.',
          options: ['recognise', 'inherit', 'entertain', 'produce'],
          correctAnswer: 'recognise',
          correctIndex: 0,
          explanation: 'Unit 22B vocabulary: "recognise" = know who someone is when you see or hear them.',
        ),
        TestQuestionItem(
          id: 'v_22_2_4',
          prompt: '4. The young pianist felt very _______ before walking onto the stage in front of the queen, and his hands were shaking.',
          options: ['respectful', 'royal', 'democratic', 'nervous'],
          correctAnswer: 'nervous',
          correctIndex: 3,
          explanation: 'Unit 22B vocabulary: "nervous" = worried or slightly frightened before an important event.',
        ),
        TestQuestionItem(
          id: 'v_22_2_5',
          prompt: '5. For the school drama festival, all the actors wore colourful animal _______ and masks on stage.',
          options: ['thrones', 'statues', 'costumes', 'licences'],
          correctAnswer: 'costumes',
          correctIndex: 2,
          explanation: 'Unit 22B vocabulary: "costume" (like Prince William\'s bear costume).',
        ),
        TestQuestionItem(
          id: 'v_22_2_6',
          prompt: '6. A bronze _______ of the late king was erected in the public park to honour his lifelong service to the nation.',
          options: ['saxophone', 'statue', 'violin', 'biscuit'],
          correctAnswer: 'statue',
          correctIndex: 1,
          explanation: 'Unit 22A vocabulary: "statue".',
        ),
        TestQuestionItem(
          id: 'v_22_2_7',
          prompt: '7. Which two musical instruments are featured in Unit 22 (one played by King Sihanouk at school, and one played by Prince William in the park)?',
          options: ['The saxophone and the violin', 'The piano and the drums', 'The guitar and the flute', 'The trumpet and the harp'],
          correctAnswer: 'The saxophone and the violin',
          correctIndex: 0,
          explanation: 'Unit 22A: King Sihanouk learnt the saxophone; Unit 22B: Prince William played the violin.',
        ),
        TestQuestionItem(
          id: 'v_22_2_8',
          prompt: '8. Visitors to the Royal Palace should dress neatly and behave in a _______ way by speaking quietly.',
          options: ['nervous', 'scared', 'sudden', 'respectful'],
          correctAnswer: 'respectful',
          correctIndex: 3,
          explanation: 'Unit 22A listening vocabulary: "respectful" (bowing and staying quiet around the royal family).',
        ),
        TestQuestionItem(
          id: 'v_22_2_9',
          prompt: '9. Before you are allowed to drive a car on public roads in most countries, you must pass a test to get a driving _______.',
          options: ['throne', 'ceremony', 'licence', 'contest'],
          correctAnswer: 'licence',
          correctIndex: 2,
          explanation: 'Unit 22B Activity 1B vocabulary: "drive without a licence".',
        ),
        TestQuestionItem(
          id: 'v_22_2_10',
          prompt: '10. The royal wedding was held in a quiet, private _______ attended only by close members of the _______.',
          options: ['contest ... monarchy', 'ceremony ... royal family', 'election ... throne', 'licence ... heir'],
          correctAnswer: 'ceremony ... royal family',
          correctIndex: 1,
          explanation: 'Unit 22A vocabulary: "private ceremony" and "royal family".',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'p_22_2_1',
          word: 'saxophone',
          phoneticHint: '/ˈsæksəfəʊn/ • musical instrument King Sihanouk played',
          imagePaths: ['assets/starter_images/u22a_2.jpg'],
        ),
        VocabWord(
          id: 'p_22_2_2',
          word: 'statue',
          phoneticHint: '/ˈstætʃuː/ • sculpted monument built in 2013',
          imagePaths: ['assets/starter_images/u22a_2.jpg'],
        ),
        VocabWord(
          id: 'p_22_2_3',
          word: 'monarch',
          phoneticHint: '/ˈmɒnək/ • a king or queen',
          imagePaths: ['assets/starter_images/u22b_1.jpg'],
        ),
        VocabWord(
          id: 'p_22_2_4',
          word: 'nervous',
          phoneticHint: '/ˈnɜːvəs/ • feeling anxious or worried',
          imagePaths: ['assets/starter_images/u22b_1.jpg'],
        ),
        VocabWord(
          id: 'p_22_2_5',
          word: 'costume',
          phoneticHint: '/ˈkɒstjuːm/ • bear outfit worn in the park',
          imagePaths: ['assets/starter_images/u22b_2.jpg'],
        ),
      ],
    ),

    UnitTestModel(
      id: 'test_unit_23_1',
      unitId: '23',
      title: 'Unit 23 — Test 1',
      description: 'Covers Unit 23A & 23B (Book Pages 123–128): Colosseum, Pyramids of Giza, Taj Mahal, Sydney Opera House, Eiffel Tower, Burj Khalifa, architecture vocabulary, and Present/Past Simple Passive statements & questions.',
      accessCode: '2321',
      grammarQuestions: [
        TestQuestionItem(
          id: 'g_23_1_1',
          prompt: '1. According to the Unit 23A Look Box & TG Session 2 (Page 124), how do we form the passive voice, and why do we use it?',
          options: ["Form: to be (is/am/are/was/were) + past participle (V3); we use it when the focus is on what happens to the subject (and we don't always need to say who did it).", 'Form: have/has + V1; we use it only when we want to name the person who did the action first.', 'Form: did + V2; active and passive sentences have opposite meanings.', 'Form: was/were + verb-ing; it is only used for future buildings.'],
          correctAnswer: "Form: to be (is/am/are/was/were) + past participle (V3); we use it when the focus is on what happens to the subject (and we don't always need to say who did it).",
          correctIndex: 0,
          explanation: 'Look Box & TG Page 124: Passive = to be + V3; focuses on the building/recipient of the action.',
        ),
        TestQuestionItem(
          id: 'g_23_1_2',
          prompt: '2. In Unit 23A Activity 3B (#1, #4, #6, Page 124), rewrite these active sentences about the Colosseum in the passive: (1) "People don\'t hold events inside the Colosseum." / (4) "People held plays, concerts and sporting events there." / (6) "They perform concerts outside it."',
          options: ['(1) Events were not held inside it. / (4) Plays are held there. / (6) Concerts were performed outside it.', "(1) Events don't held inside it. / (4) Plays held there. / (6) Concerts perform outside it.", '(1) Events is not held. / (4) Plays was held. / (6) Concerts is performed.', '(1) Events are not held inside the Colosseum. / (4) Plays, concerts and sporting events were held there. / (6) Concerts are performed outside it.'],
          correctAnswer: '(1) Events are not held inside the Colosseum. / (4) Plays, concerts and sporting events were held there. / (6) Concerts are performed outside it.',
          correctIndex: 3,
          explanation: 'TG Activity 3B: #1 are not held (present); #4 were held (past); #6 are performed (present).',
        ),
        TestQuestionItem(
          id: 'g_23_1_3',
          prompt: '3. Complete the Pyramids of Giza text in Unit 23A Activity 4 (#1–5, Page 125): "The Pyramids _______ around 2600 BC. The Pharaohs _______ inside... jewellery, food and gold _______ inside... The walls _______ with beautiful pictures. Nobody knows how the pyramids _______ without machines."',
          options: ['are built ... are placed ... were put ... painted ... constructed', 'was built ... was placed ... was put ... was painted ... was constructed', 'were built ... were placed ... were put ... were painted ... were constructed', 'built ... placed ... put ... painted ... constructed'],
          correctAnswer: 'were built ... were placed ... were put ... were painted ... were constructed',
          correctIndex: 2,
          explanation: 'TG Activity 4 #1–5: All five verbs are plural past passive (were built, were placed, were put, were painted, were constructed).',
        ),
        TestQuestionItem(
          id: 'g_23_1_4',
          prompt: '4. Complete the Pyramids text in Unit 23A Activity 4 (#6–10): "We used to think that slaves _______ to build them, but now we think that craftsmen _______ well and _______ good food... Khufu _______ of 2.3 million stones... The pyramids _______ by almost 15 million people each year."',
          options: ['used ... paid ... gave ... was made ... were visited', 'were used ... were paid ... were given ... is made ... are visited', 'are used ... are paid ... are given ... is made ... were visited', 'was used ... was paid ... was given ... are made ... is visited'],
          correctAnswer: 'were used ... were paid ... were given ... is made ... are visited',
          correctIndex: 1,
          explanation: 'TG Activity 4 #6–10: #6–8 past passive (were used, were paid, were given); #9–10 present passive (is made, are visited).',
        ),
        TestQuestionItem(
          id: 'g_23_1_5',
          prompt: '5. Complete the Taj Mahal text in Unit 23A Activity 5 (Page 125): "The Taj Mahal _______ in Agra, India. It _______ in 1632 and _______ in 1653. It _______ by a famous king for his wife... It _______ by around 20,000 craftsmen."',
          options: ['is located ... was started ... was finished ... was ordered ... was constructed', 'was located ... is started ... is finished ... is ordered ... is constructed', 'located ... started ... finished ... ordered ... constructed', 'is locate ... was start ... was finish ... was order ... was construct'],
          correctAnswer: 'is located ... was started ... was finished ... was ordered ... was constructed',
          correctIndex: 0,
          explanation: 'TG Activity 5: is located (present), was started, was finished, was ordered, was constructed (past).',
        ),
        TestQuestionItem(
          id: 'g_23_1_6',
          prompt: '6. Complete the Burj Khalifa encyclopedia text in Unit 23B Activity 3 (#1–6, Page 127): "The Burj Khalifa is the tallest _______ in the world, and is _______ in Dubai. _______ began in 2004 and was _______ in 2009. The building was _______ in January, 2010... designed by an _______ from America called Adrian Smith."',
          options: ['1. venue, 2. completed, 3. Architect, 4. located, 5. expected, 6. construction', '1. building, 2. opened, 3. Competition, 4. designed, 5. completed, 6. annually', '1. architect, 2. located, 3. Design, 4. opened, 5. completed, 6. venue', '1. building, 2. located, 3. Construction, 4. completed, 5. opened, 6. architect'],
          correctAnswer: '1. building, 2. located, 3. Construction, 4. completed, 5. opened, 6. architect',
          correctIndex: 3,
          explanation: 'TG Activity 3 #1–6: 1. building; 2. located; 3. Construction; 4. completed; 5. opened; 6. architect.',
        ),
        TestQuestionItem(
          id: 'g_23_1_7',
          prompt: '7. Complete the Burj Khalifa text in Unit 23B Activity 3 (#7–12, Page 127): "The Burj Khalifa is _______ by almost 2 million visitors _______. Many offices, restaurants and apartments are _______ inside. The building is also a _______ for concerts... It _______ \$1.5 billion to build. In 2020, ... the Jeddah Tower is _______ to open."',
          options: ['7. located, 8. completed, 9. visited, 10. architect, 11. cost, 12. designed', '7. expected, 8. annually, 9. opened, 10. building, 11. paid, 12. completed', '7. visited, 8. annually, 9. located, 10. venue, 11. cost, 12. expected', '7. visited, 8. expected, 9. located, 10. construction, 11. cost, 12. annually'],
          correctAnswer: '7. visited, 8. annually, 9. located, 10. venue, 11. cost, 12. expected',
          correctIndex: 2,
          explanation: 'TG Activity 3 #7–12: 7. visited; 8. annually; 9. located; 10. venue; 11. cost; 12. expected.',
        ),
        TestQuestionItem(
          id: 'g_23_1_8',
          prompt: '8. Complete the Eiffel Tower passive Q&As in Unit 23B Activity 4 (#1–4, Page 128): "(1) Who _______ the Eiffel Tower _______ after? (2) Who _______ it _______ by? (3) When _______ it _______? (4) What _______ it _______ of?"',
          options: ['(1) is ... named / (2) is ... designed / (3) is ... built / (4) was ... made', '(1) was ... named / (2) was ... designed / (3) was ... built / (4) is ... made', '(1) did ... name / (2) did ... design / (3) did ... build / (4) does ... make', '(1) were ... named / (2) were ... designed / (3) were ... built / (4) are ... made'],
          correctAnswer: '(1) was ... named / (2) was ... designed / (3) was ... built / (4) is ... made',
          correctIndex: 1,
          explanation: 'TG Activity 4 #1–4: #1–3 past passive (was named, was designed, was built); #4 present passive (What is the Eiffel Tower made of? — It is made of iron).',
        ),
        TestQuestionItem(
          id: 'g_23_1_9',
          prompt: '9. Complete the Eiffel Tower passive Q&As in Unit 23B Activity 4 (#7–9, Page 128): "(7) _______ the Eiffel Tower loved today? — Yes, it is loved by millions. (8) _______ it liked at first? — No, at first the design _______ not liked... (9) _______ concerts held at the Eiffel Tower?"',
          options: ['(7) Is / (8) Was ... was / (9) Are', '(7) Was / (8) Is ... is / (9) Were', '(7) Does / (8) Did ... did / (9) Do', '(7) Are / (8) Were ... were / (9) Is'],
          correctAnswer: '(7) Is / (8) Was ... was / (9) Are',
          correctIndex: 0,
          explanation: 'TG Activity 4 #7–9: #7 Is (present); #8 Was ... was (past); #9 Are (present plural "concerts").',
        ),
        TestQuestionItem(
          id: 'g_23_1_10',
          prompt: '10. Complete Unit 23B Activity 4 (#10–11, Page 128): "(10) How many people _______ it _______ by annually? — It is visited by 7 million people annually. (11) How many people _______ it _______ by a day? — It is climbed by 25,000 people a day."',
          options: ['(10) was ... visited / (11) was ... climbed', '(10) are ... visited / (11) are ... climbed', '(10) does ... visit / (11) does ... climb', '(10) is ... visited / (11) is ... climbed'],
          correctAnswer: '(10) is ... visited / (11) is ... climbed',
          correctIndex: 3,
          explanation: 'TG Activity 4 #10–11: Both are present simple passive ("is it visited by", "is it climbed by").',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'v_23_1_1',
          prompt: '1. According to the Unit 23A Colosseum fact sheet (Page 123), what kind of building is the Colosseum, where is it, when was it built, and what materials was it constructed from?',
          options: ['A marble tomb in Agra, India; built between 1632 and 1653; made of white stone and gold.', 'A stone pyramid in Giza, Egypt; built around 2600 BC; made of 2.3 million stones.', 'An ancient amphitheatre in Rome, Italy; built between 72 and 80 AD; constructed from wood, stone, and other materials.', 'An iron tower in Paris, France; built between 1887 and 1889.'],
          correctAnswer: 'An ancient amphitheatre in Rome, Italy; built between 72 and 80 AD; constructed from wood, stone, and other materials.',
          correctIndex: 2,
          explanation: 'Activity 2A & 2B (Pages 123–124): Amphitheatre in Rome, Italy; 72–80 AD; wood, stone, and other materials.',
        ),
        TestQuestionItem(
          id: 'v_23_1_2',
          prompt: '2. According to the Colosseum fact sheet (Page 123), how many people could sit inside it in the past, what damaged it, and how many tourists visit it every year today?',
          options: ['15 million people; damaged by a storm in 2019; visited by 7 million tourists.', '50,000–80,000 people; damaged by fires and earthquakes (and thieves stole materials); visited by over 4 million tourists every year.', '20,000 people; damaged by a flood; visited by 2 million tourists.', '1,500 people; never damaged; visited by 8 million tourists.'],
          correctAnswer: '50,000–80,000 people; damaged by fires and earthquakes (and thieves stole materials); visited by over 4 million tourists every year.',
          correctIndex: 1,
          explanation: 'Activity 2A (Page 123): 50,000–80,000 spectators; damaged by fires and earthquakes; over 4 million tourists a year.',
        ),
        TestQuestionItem(
          id: 'v_23_1_3',
          prompt: '3. In Unit 23A Activity 4 (TG Page 15), what do the words "BC", "Pharaoh", "slaves", and "craftsmen" mean?',
          options: ['BC = Before Christ (years before 0); Pharaoh = king/queen of Ancient Egypt; slaves = people owned by others and forced to work for no money; craftsmen = people very good at making things with their hands', 'BC = British Columbia; Pharaoh = Roman soldier; slaves = rich tourists; craftsmen = modern architects', 'BC = after 2000 AD; Pharaoh = Indian emperor; slaves = paid builders; craftsmen = kings', 'All four words mean "ancient stones"'],
          correctAnswer: 'BC = Before Christ (years before 0); Pharaoh = king/queen of Ancient Egypt; slaves = people owned by others and forced to work for no money; craftsmen = people very good at making things with their hands',
          correctIndex: 0,
          explanation: 'TG Page 15 Vocabulary Note: Exact definitions for BC, Pharaoh, slaves, and craftsmen.',
        ),
        TestQuestionItem(
          id: 'v_23_1_4',
          prompt: '4. In Unit 23A Activity 4 (Page 125), which pyramid was the tallest building in the world for almost 4,000 years, how many stones is it made of, and how heavy is each stone?',
          options: ['The Pyramid of Khufu; made of 2.3 million stones, and each stone weighs over 2,000 kg.', 'The Colosseum; made of 20,000 stones, each weighing 100 kg.', 'The Taj Mahal; made of 7 million stones, each weighing 500 kg.', 'The Eiffel Tower; made of 15 million iron blocks.'],
          correctAnswer: 'The Pyramid of Khufu; made of 2.3 million stones, and each stone weighs over 2,000 kg.',
          correctIndex: 0,
          explanation: 'Activity 4 (Page 125): Pyramid of Khufu = tallest for almost 4,000 years; 2.3 million stones; over 2,000 kg each.',
        ),
        TestQuestionItem(
          id: 'v_23_1_5',
          prompt: '5. In Unit 23A Activity 5 (Page 125), what is the Taj Mahal made of, what damaged it in 2019, and how many tourists visit it each year?',
          options: ['Made of wood and iron; damaged by an earthquake in 2004; visited by 4 million tourists a year.', 'Made of red brick; damaged by fire in 1973; visited by 15 million tourists a year.', 'Made of glass; never damaged; visited by 25,000 tourists a year.', 'Made of white stone and gold; damaged in a storm in 2019 (and repaired by craftsmen); visited by 7 million tourists a year.'],
          correctAnswer: 'Made of white stone and gold; damaged in a storm in 2019 (and repaired by craftsmen); visited by 7 million tourists a year.',
          correctIndex: 3,
          explanation: 'TG Activity 5 (Page 125): White stone and gold; damaged in a storm in 2019; 7 million tourists a year.',
        ),
        TestQuestionItem(
          id: 'v_23_1_6',
          prompt: '6. In Unit 23B Activity 2B (Page 127), match "recognisable", "design", "annually", "venue", and "completed" to their meanings:',
          options: ['recognisable = every year; design = finished; annually = easy to see; venue = a person; completed = draw a building', 'recognisable = hidden; design = destroy; annually = every day; venue = a competition; completed = started', 'recognisable = easy to see what it is; design = draw how a building will look; annually = every year; venue = a place to hold events; completed = a formal word for "finished"', 'All five words are names of cities'],
          correctAnswer: 'recognisable = easy to see what it is; design = draw how a building will look; annually = every year; venue = a place to hold events; completed = a formal word for "finished"',
          correctIndex: 2,
          explanation: 'TG Activity 2B (Page 127): a. recognisable; b. design; c. annually; d. venue; e. completed.',
        ),
        TestQuestionItem(
          id: 'v_23_1_7',
          prompt: '7. In Unit 23B Activity 2B (Page 127), match "competition", "construction", "the late 1940s", "architect", and "expected" to their meanings:',
          options: ['competition = building process; construction = a contest; the late 1940s = 1940–1942; architect = a stone; expected = finished', 'competition = event where you try to win against others; construction = process of building something; the late 1940s = 1947–1949; architect = person who designs buildings; expected = thought something would happen', 'competition = a concert; construction = a singer; the late 1940s = 1955; architect = a tourist; expected = forgotten', 'All five words describe ancient Egypt'],
          correctAnswer: 'competition = event where you try to win against others; construction = process of building something; the late 1940s = 1947–1949; architect = person who designs buildings; expected = thought something would happen',
          correctIndex: 1,
          explanation: 'TG Activity 2B (Page 127): f. competition; g. construction; h. the late 1940s (1947–1949); i. architect; j. expected.',
        ),
        TestQuestionItem(
          id: 'v_23_1_8',
          prompt: '8. In the Unit 23B Activity 2A radio programme about the Sydney Opera House, when was the competition held, who won it, when did construction start/finish, and what was the final time and cost?',
          options: ['Competition in 1955, won by an architect from Denmark; built 1959–1973; expected to take 4 years / \$7M, but took 14 years and cost \$102 million.', 'Competition in 2004, won by Adrian Smith from America; built 2004–2009; cost \$1.5 billion.', 'Competition in 1887, won by Gustave Eiffel; took 2 years and cost \$7 million.', 'Competition in 1632, won by 20,000 craftsmen; took 21 years.'],
          correctAnswer: 'Competition in 1955, won by an architect from Denmark; built 1959–1973; expected to take 4 years / \$7M, but took 14 years and cost \$102 million.',
          correctIndex: 0,
          explanation: 'TG Activity 2A #1–2: 1955 competition, Danish architect, started 1959, completed 1973, 14 years and \$102 million.',
        ),
        TestQuestionItem(
          id: 'v_23_1_9',
          prompt: '9. According to the Sydney Opera House radio programme (Activity 2A #3), how many concerts are held there annually, how many people attend them, and how many visit the building?',
          options: ['500 concerts annually, attended by 25,000 people; visited by 2 million people.', '7,000 concerts annually; visited by 15 million people.', 'No concerts are held inside; visited by 4 million people.', 'Over 1,500 concerts held annually, attended by over 1.2 million people; the building is visited by over 8 million people annually.'],
          correctAnswer: 'Over 1,500 concerts held annually, attended by over 1.2 million people; the building is visited by over 8 million people annually.',
          correctIndex: 3,
          explanation: 'TG Activity 2A #3: Over 1,500 concerts, >1.2 million attendees, >8 million visitors annually.',
        ),
        TestQuestionItem(
          id: 'v_23_1_10',
          prompt: "10. According to the Eiffel Tower notes in Unit 23B Activity 4 (Page 128), when was it built, how tall is it, when was it the world's tallest building, and who designed it?",
          options: ['Built between 1959 and 1973; 828 metres tall; tallest until 2020; designed by Adrian Smith.', 'Built between 72 and 80 AD; 150 metres tall; designed by Roman emperors.', 'Built between 1887 and 1889; 324 metres tall; tallest in the world from 1889 until 1930; named after Gustave Eiffel and designed by two architects who worked for his company.', 'Built in 2004; 500 metres tall; designed by a Danish architect.'],
          correctAnswer: 'Built between 1887 and 1889; 324 metres tall; tallest in the world from 1889 until 1930; named after Gustave Eiffel and designed by two architects who worked for his company.',
          correctIndex: 2,
          explanation: 'Activity 4 (Page 128): 1887–1889, 324 m tall, tallest 1889–1930, named after Gustave Eiffel, designed by two architects in his company.',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'p_23_1_1',
          word: 'Colosseum',
          phoneticHint: '/ˌkɒləˈsiːəm/ • ancient amphitheatre in Rome',
          imagePaths: ['assets/starter_images/u23a_1.jpg'],
        ),
        VocabWord(
          id: 'p_23_1_2',
          word: 'amphitheatre',
          phoneticHint: '/ˈæmfɪθɪətə(r)/ • round arena for plays and sports',
          imagePaths: ['assets/starter_images/u23a_2.jpg'],
        ),
        VocabWord(
          id: 'p_23_1_3',
          word: 'pharaoh',
          phoneticHint: '/ˈfeərəʊ/ • ruler of Ancient Egypt',
          imagePaths: ['assets/starter_images/u23a_1.jpg'],
        ),
        VocabWord(
          id: 'p_23_1_4',
          word: 'recognisable',
          phoneticHint: '/ˌrekəɡˈnaɪzəbl/ • easy to see what it is',
          imagePaths: ['assets/starter_images/u23b_1.jpg'],
        ),
        VocabWord(
          id: 'p_23_1_5',
          word: 'architect',
          phoneticHint: '/ˈɑːkɪtekt/ • person who designs buildings',
          imagePaths: ['assets/starter_images/u23b_1.jpg'],
        ),
      ],
    ),

    UnitTestModel(
      id: 'test_unit_23_2',
      unitId: '23',
      title: 'Unit 23 — Test 2',
      description: 'Extension test for Unit 23: Tests Present & Past Simple Passive statements, active-to-passive transformations, passive questions, and architecture/wonder vocabulary in 100% fresh contexts.',
      accessCode: '2322',
      grammarQuestions: [
        TestQuestionItem(
          id: 'g_23_2_1',
          prompt: '1. Transform this active sentence into the Past Simple Passive: "Did a French engineer design the iron bridge in 1895?"',
          options: ['Were the iron bridge designed by a French engineer in 1895?', 'Was the iron bridge designed by a French engineer in 1895?', 'Is the iron bridge designed by a French engineer in 1895?', 'Did the iron bridge designed by a French engineer in 1895?'],
          correctAnswer: 'Was the iron bridge designed by a French engineer in 1895?',
          correctIndex: 1,
          explanation: 'Past passive singular question: "Was + subject + V3 (designed) + by ...?".',
        ),
        TestQuestionItem(
          id: 'g_23_2_2',
          prompt: '2. Complete the landmark description: "The Golden Gate Bridge _______ in San Francisco. It _______ between 1933 and 1937, and today it _______ by more than 100,000 vehicles every day."',
          options: ['is located ... was built ... is crossed', 'was located ... is built ... was crossed', 'is locate ... built ... crosses', 'are located ... were built ... are crossed'],
          correctAnswer: 'is located ... was built ... is crossed',
          correctIndex: 0,
          explanation: '"is located" (current place), "was built" (1933–1937 in the past), and "is crossed" ("every day" in the present).',
        ),
        TestQuestionItem(
          id: 'g_23_2_3',
          prompt: '3. Choose the passive sentence that is 100% grammatically accurate:',
          options: ['Thousands of stone blocks was carried up the mountain by ropes.', 'Thousands of stone blocks were carry up the mountain.', 'Thousands of stone blocks are carried up the mountain in 2500 BC.', 'Thousands of stone blocks were carried up the mountain without modern machines.'],
          correctAnswer: 'Thousands of stone blocks were carried up the mountain without modern machines.',
          correctIndex: 3,
          explanation: 'Plural "Thousands of stone blocks" + past action -> "were carried" (V3 of carry).',
        ),
        TestQuestionItem(
          id: 'g_23_2_4',
          prompt: '4. "_______ the ancient frescoes _______ during the volcanic eruption, or _______ they _______ later by archaeologists?"',
          options: ['Was ... destroyed / was ... discovered', 'Are ... destroyed / are ... discovered', 'Were ... destroyed / were ... discovered', 'Did ... destroy / did ... discover'],
          correctAnswer: 'Were ... destroyed / were ... discovered',
          correctIndex: 2,
          explanation: 'Plural noun "frescoes" in the past requires "Were ... destroyed" and "were ... discovered".',
        ),
        TestQuestionItem(
          id: 'g_23_2_5',
          prompt: '5. Complete the passive question and answer: "What _______ the roof of the royal pagoda _______ of?" — "It _______ covered with golden tiles."',
          options: ['was ... make / was', 'is ... made / is', 'are ... made / are', 'does ... make / is'],
          correctAnswer: 'is ... made / is',
          correctIndex: 1,
          explanation: 'Singular "the roof" in the present: "What is the roof ... made of?" — "It is covered...".',
        ),
        TestQuestionItem(
          id: 'g_23_2_6',
          prompt: '6. Why do historians write "The temple walls were repaired in 2018" instead of "People repaired the temple walls in 2018"?',
          options: ['Because the topic of the text is the temple walls, and what happened to them is more important than saying "people"', 'Because "were repaired" is in the present tense', 'Because active sentences are grammatically wrong in English', 'Because the temple walls repaired themselves'],
          correctAnswer: 'Because the topic of the text is the temple walls, and what happened to them is more important than saying "people"',
          correctIndex: 0,
          explanation: 'We use the passive when we want to focus on the building/object receiving the action.',
        ),
        TestQuestionItem(
          id: 'g_23_2_7',
          prompt: '7. Choose the correct passive rewrite of: "Tourists don\'t use the north gate during the rainy season."',
          options: ["The north gate wasn't used by tourists during the rainy season.", "The north gate don't used by tourists during the rainy season.", "Tourists aren't used the north gate during the rainy season.", "The north gate isn't used by tourists during the rainy season."],
          correctAnswer: "The north gate isn't used by tourists during the rainy season.",
          correctIndex: 3,
          explanation: 'Present Simple negative active ("don\'t use") -> Present Simple Passive negative ("isn\'t used").',
        ),
        TestQuestionItem(
          id: 'g_23_2_8',
          prompt: '8. "Who _______ the National Museum in Phnom Penh _______ by, and when _______ it officially _______?"',
          options: ['is ... design / is ... open', 'were ... designed / were ... opened', 'was ... designed / was ... opened', 'did ... design / did ... open'],
          correctAnswer: 'was ... designed / was ... opened',
          correctIndex: 2,
          explanation: 'Both questions ask about past historical events with a singular subject ("was ... designed", "was ... opened").',
        ),
        TestQuestionItem(
          id: 'g_23_2_9',
          prompt: '9. Which group contains the accurate past participles (V3) of "steal", "hold", "give", and "build" used in the passive voice?',
          options: ['stoled, holded, gave, builded', 'stolen, held, given, built', 'stole, held, given, built', 'stolen, hold, gave, build'],
          correctAnswer: 'stolen, held, given, built',
          correctIndex: 1,
          explanation: 'steal -> stolen; hold -> held; give -> given; build -> built.',
        ),
        TestQuestionItem(
          id: 'g_23_2_10',
          prompt: '10. "How many visitors _______ the new skywalk _______ to attract _______?"',
          options: ['is ... expected ... annually', 'was ... expect ... annual', 'are ... expected ... annually', 'does ... expected ... annually'],
          correctAnswer: 'is ... expected ... annually',
          correctIndex: 0,
          explanation: 'Singular "the new skywalk" takes "is ... expected to attract" + adverb "annually".',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'v_23_2_1',
          prompt: '1. Because of its unique sail-shaped roof shells on the harbour, the Sydney Opera House is one of the most _______ buildings on Earth.',
          options: ['ancient', 'hidden', 'expected', 'recognisable'],
          correctAnswer: 'recognisable',
          correctIndex: 3,
          explanation: 'Unit 23B vocabulary: "recognisable" = easy to know or identify when you see it.',
        ),
        TestQuestionItem(
          id: 'v_23_2_2',
          prompt: '2. The city council held an international _______ in which over two hundred _______ submitted their drawings for the new concert hall.',
          options: ['construction ... slaves', 'venue ... pharaohs', 'competition ... architects', 'amphitheatre ... thieves'],
          correctAnswer: 'competition ... architects',
          correctIndex: 2,
          explanation: 'Unit 23B vocabulary: "competition" and "architects".',
        ),
        TestQuestionItem(
          id: 'v_23_2_3',
          prompt: '3. Skilled stone _______ spent twenty-one years carving delicate flowers into the white marble walls of the monument.',
          options: ['pharaohs', 'craftsmen', 'spectators', 'tourists'],
          correctAnswer: 'craftsmen',
          correctIndex: 1,
          explanation: 'Unit 23A vocabulary: "craftsmen" = skilled people who make beautiful things by hand.',
        ),
        TestQuestionItem(
          id: 'v_23_2_4',
          prompt: '4. Heavy rain delayed the _______ of the new river bridge, so it was finally _______ six months later than planned.',
          options: ['construction ... completed', 'competition ... designed', 'venue ... located', 'architect ... expected'],
          correctAnswer: 'construction ... completed',
          correctIndex: 0,
          explanation: 'Unit 23B vocabulary: "construction" (building process) and "completed" (formally finished).',
        ),
        TestQuestionItem(
          id: 'v_23_2_5',
          prompt: '5. The new riverside theatre is a popular _______ where more than three hundred music concerts and plays are held _______.',
          options: ['amphitheatre ... rarely', 'pyramid ... daily', 'tomb ... weekly', 'venue ... annually'],
          correctAnswer: 'venue ... annually',
          correctIndex: 3,
          explanation: 'Unit 23B vocabulary: "venue" (place to hold events) and "annually" (every year).',
        ),
        TestQuestionItem(
          id: 'v_23_2_6',
          prompt: '6. In Ancient Rome, fifty thousand spectators sat in the round stone _______ to watch plays and gladiators.',
          options: ['skyscraper', 'pyramid', 'amphitheatre', 'opera house'],
          correctAnswer: 'amphitheatre',
          correctIndex: 2,
          explanation: 'Unit 23A vocabulary: "amphitheatre" (like the Colosseum).',
        ),
        TestQuestionItem(
          id: 'v_23_2_7',
          prompt: '7. Unlike unpaid _______ who were forced to work without freedom, the pyramid builders were actually paid workers who received good food and houses.',
          options: ['architects', 'slaves', 'pharaohs', 'tourists'],
          correctAnswer: 'slaves',
          correctIndex: 1,
          explanation: 'Unit 23A vocabulary: "slaves" vs paid craftsmen.',
        ),
        TestQuestionItem(
          id: 'v_23_2_8',
          prompt: '8. In Ancient Egypt, each _______ ordered a giant stone pyramid to be built as a royal tomb filled with gold and _______.',
          options: ['pharaoh ... jewellery', 'architect ... iron', 'craftsman ... wood', 'emperor ... glass'],
          correctAnswer: 'pharaoh ... jewellery',
          correctIndex: 0,
          explanation: 'Unit 23A Activity 4 vocabulary: "Pharaoh" and "jewellery".',
        ),
        TestQuestionItem(
          id: 'v_23_2_9',
          prompt: '9. What time period does the phrase "the late 1990s" refer to?',
          options: ['The years from 1990 to 1992', 'The year 1899', 'The years from 2000 to 2005', 'The years from 1997 to 1999'],
          correctAnswer: 'The years from 1997 to 1999',
          correctIndex: 3,
          explanation: 'Just like "the late 1940s" = 1947–1949 in Unit 23B Activity 2B, "the late 1990s" = 1997–1999.',
        ),
        TestQuestionItem(
          id: 'v_23_2_10',
          prompt: '10. When engineers first started building the tower, it was _______ to cost \$10 million, but the final price was much higher.',
          options: ['recognisable', 'stolen', 'expected', 'climbed'],
          correctAnswer: 'expected',
          correctIndex: 2,
          explanation: 'Unit 23B vocabulary: "expected" = thought or predicted that something would happen.',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'p_23_2_1',
          word: 'craftsmen',
          phoneticHint: '/ˈkrɑːftsmən/ • skilled makers who build by hand',
          imagePaths: ['assets/starter_images/u23a_1.jpg'],
        ),
        VocabWord(
          id: 'p_23_2_2',
          word: 'jewellery',
          phoneticHint: '/ˈdʒuːəlri/ • gold and precious ornaments',
          imagePaths: ['assets/starter_images/u23a_2.jpg'],
        ),
        VocabWord(
          id: 'p_23_2_3',
          word: 'construction',
          phoneticHint: '/kənˈstrʌkʃn/ • the process of building something',
          imagePaths: ['assets/starter_images/u23b_1.jpg'],
        ),
        VocabWord(
          id: 'p_23_2_4',
          word: 'venue',
          phoneticHint: '/ˈvenjuː/ • a place where concerts or events are held',
          imagePaths: ['assets/starter_images/u23b_2.jpg'],
        ),
        VocabWord(
          id: 'p_23_2_5',
          word: 'annually',
          phoneticHint: '/ˈænjuəli/ • once every year',
          imagePaths: ['assets/starter_images/u23b_2.jpg'],
        ),
      ],
    ),
  ],
);
