import 'package:flutter/material.dart';
import '../models/unit_seed_bundle.dart';
import '../models/vocab_models.dart';
import '../screens/unit_games_screens.dart';

/// Complete seed bundle for Units 11A, 11B, 12 (Review), 13A, and 13B:
/// - Unit 11A (Book Pages 59–61, PDF Pages 53–55): STAY CALM!
/// - Unit 11B (Book Pages 62–64, PDF Pages 56–58): STAY CALM!
/// - Unit 12  (Book Pages 65–68, PDF Pages 59–62): REVIEW (UNITS 7–11)
/// - Unit 13A (Book Pages 69–71, PDF Pages 63–65): THE WORLD TODAY
/// - Unit 13B (Book Pages 72–74, PDF Pages 66–68): THE WORLD TODAY
final UnitSeedBundle kUnit11To13SeedBundle = UnitSeedBundle(
  units: [
    BookUnitConfig(
      unitId: '11A',
      title: 'Unit 11A — Stay Calm!',
      subtitle:
          'Lesson A (PDF Pages 53–55, Book Pages 59–61): Fire drill safety steps, dangerous situations & disasters, and positive imperative sentences for commands, instructions, and warnings.',
      pdfPageRange: 'PDF Pages 53–55',
      coverImagePath: 'assets/starter_images/unit11a_cover.jpg',
      aims: [
        'Use fire drill and emergency vocabulary such as crawl, firefighter, smoke, inhale, permission, and emergency exit.',
        'Order fire drill instructions and explain the safety reason behind each step.',
        'Give clear commands, instructions, and warnings using positive imperative sentences without a subject.',
      ],
    ),
    BookUnitConfig(
      unitId: '11B',
      title: 'Unit 11B — Stay Calm!',
      subtitle:
          'Lesson B (PDF Pages 56–58, Book Pages 62–64): Natural disasters (blizzard, hurricane, landslide, thunderstorm, volcanic eruption, electrical fire) and negative imperatives with always, never, and ever.',
      pdfPageRange: 'PDF Pages 56–58',
      coverImagePath: 'assets/starter_images/unit11b_cover.jpg',
      aims: [
        'Identify natural disasters and safety locations (blizzard, hurricane, landslide, thunderstorm, volcanic eruption, electrical fire, indoors, outdoors).',
        'Use positive and negative imperative sentences with always, never, and don\'t ever.',
        'Give clear safety instructions and warnings for natural disasters and emergencies.',
      ],
    ),
    BookUnitConfig(
      unitId: '12',
      title: 'Unit 12 — Review (Units 7–11)',
      subtitle:
          'Review Unit (PDF Pages 59–62, Book Pages 65–68): Describing animals and natural places, butterfly & frog life cycles, -ed/-ing adjectives, reported speech news, and comparing Australia and New Zealand.',
      pdfPageRange: 'PDF Pages 59–62',
      coverImagePath: 'assets/starter_images/unit12_cover.jpg',
      aims: [
        'Describe and compare wild animals, habitats, and countries such as Australia and New Zealand.',
        'Distinguish -ed feelings adjectives from -ing adjectives that describe things or events.',
        'Sequence life cycles (beetle, frog, butterfly) and report what people said in news stories.',
      ],
    ),
    BookUnitConfig(
      unitId: '13A',
      title: 'Unit 13A — The World Today',
      subtitle:
          'Lesson A (PDF Pages 63–65, Book Pages 69–71): Reading and saying large numbers into the millions, fun facts about Cambodia (geography, government, climate, currency), and town facts.',
      pdfPageRange: 'PDF Pages 63–65',
      coverImagePath: 'assets/starter_images/unit13a_cover.jpg',
      aims: [
        'Read, write, and order large numbers from hundreds and thousands up to millions.',
        'Share key facts about Cambodia, including its neighbours, government, largest province, climate, and currency.',
        'Ask and answer number-based questions about towns, lakes, and everyday life.',
      ],
    ),
    BookUnitConfig(
      unitId: '13B',
      title: 'Unit 13B — The World Today',
      subtitle:
          'Lesson B (PDF Pages 66–68, Book Pages 72–74): Earth features (glaciers, ocean, mountain, earthquakes, volcanoes), the Pacific Ring of Fire, and present simple tense for scientific facts and truths.',
      pdfPageRange: 'PDF Pages 66–68',
      coverImagePath: 'assets/starter_images/unit13b_cover.jpg',
      aims: [
        'Describe major Earth features including glaciers, oceans, mountains, volcanoes, and earthquakes.',
        'Match global statistics (70% water, 8,848 m Mount Everest, 150 million km to the sun, Ring of Fire) to their meanings.',
        'Use the present simple tense accurately to state scientific facts and things that are always true.',
      ],
    ),
  ],
  categories: [
    // =========================================================================
    // UNIT 11A VOCABULARY CATEGORIES
    // =========================================================================
    VocabCategory(
      id: 'cat-11a-fire-drill',
      name: '11A: Fire Drill & Safety',
      bookName: 'Unit 11A',
      description:
          'Unit 11A (Pages 59–60): Core emergency and fire drill words from Activities 2 & 3.',
      coverImagePath: 'assets/starter_images/u11a_1.jpg',
      accessCode: '1111',
      words: [
        VocabWord(
          id: 'w-11a-1',
          word: 'calm',
          phoneticHint: 'Knowing what to do and not showing nervousness',
          imagePaths: ['assets/starter_images/u11a_1.jpg'],
        ),
        VocabWord(
          id: 'w-11a-2',
          word: 'command',
          phoneticHint: 'To give an order that people must do',
          imagePaths: ['assets/starter_images/u11a_1.jpg'],
        ),
        VocabWord(
          id: 'w-11a-3',
          word: 'crawl',
          phoneticHint: 'To move low on your hands and knees under smoke',
          imagePaths: ['assets/starter_images/u11a_1.jpg'],
        ),
        VocabWord(
          id: 'w-11a-4',
          word: 'emergency exit',
          phoneticHint: 'A safe way for people to escape in a dangerous situation',
          imagePaths: ['assets/starter_images/u11a_1.jpg'],
        ),
        VocabWord(
          id: 'w-11a-5',
          word: 'firefighter',
          phoneticHint: 'A person whose job is to put out fires',
          imagePaths: ['assets/starter_images/u11a_1.jpg'],
        ),
        VocabWord(
          id: 'w-11a-6',
          word: 'inhale',
          phoneticHint: 'To breathe in (stay low so you do not inhale smoke)',
          imagePaths: ['assets/starter_images/u11a_1.jpg'],
        ),
        VocabWord(
          id: 'w-11a-7',
          word: 'permission',
          phoneticHint: 'The action to allow someone to do something (wait for firefighters)',
          imagePaths: ['assets/starter_images/u11a_1.jpg'],
        ),
        VocabWord(
          id: 'w-11a-8',
          word: 'fire drill',
          phoneticHint: 'A practice to teach people what to do in case of fire',
          imagePaths: ['assets/starter_images/u11a_1.jpg'],
        ),
      ],
    ),
    VocabCategory(
      id: 'cat-11a-disasters',
      name: '11A: Disasters & Warnings',
      bookName: 'Unit 11A',
      description:
          'Unit 11A (Pages 59–61): Dangerous situations, fire words, and emergency warning vocabulary.',
      coverImagePath: 'assets/starter_images/u11a_2.jpg',
      accessCode: '1112',
      words: [
        VocabWord(
          id: 'w-11a-9',
          word: 'smoke',
          phoneticHint: 'Grey or black gas that you can see when something burns',
          imagePaths: ['assets/starter_images/u11a_2.jpg'],
        ),
        VocabWord(
          id: 'w-11a-10',
          word: 'flood',
          phoneticHint: 'Deep water covering roads and houses after heavy rain',
          imagePaths: ['assets/starter_images/u11a_2.jpg'],
        ),
        VocabWord(
          id: 'w-11a-11',
          word: 'drought',
          phoneticHint: 'Long period with no rain leaving dry, cracked ground',
          imagePaths: ['assets/starter_images/u11a_2.jpg'],
        ),
        VocabWord(
          id: 'w-11a-12',
          word: 'forest fire',
          phoneticHint: 'Dangerous uncontrolled fire burning through trees',
          imagePaths: ['assets/starter_images/u11a_2.jpg'],
        ),
        VocabWord(
          id: 'w-11a-13',
          word: 'tsunami',
          phoneticHint: 'Giant ocean wave crashing onto coastal towns and boats',
          imagePaths: ['assets/starter_images/u11a_2.jpg'],
        ),
        VocabWord(
          id: 'w-11a-14',
          word: 'oxygen',
          phoneticHint: 'Gas in the air; closing doors stops oxygen from feeding a fire',
          imagePaths: ['assets/starter_images/u11a_2.jpg'],
        ),
        VocabWord(
          id: 'w-11a-15',
          word: 'handle',
          phoneticHint: 'Watch out for hot door handles before opening any door',
          imagePaths: ['assets/starter_images/u11a_2.jpg'],
        ),
        VocabWord(
          id: 'w-11a-16',
          word: 'higher ground',
          phoneticHint: 'Safe raised area to run to during a flood or tsunami',
          imagePaths: ['assets/starter_images/u11a_2.jpg'],
        ),
      ],
    ),
    // =========================================================================
    // UNIT 11B VOCABULARY CATEGORIES
    // =========================================================================
    VocabCategory(
      id: 'cat-11b-disasters',
      name: '11B: Natural Disasters',
      bookName: 'Unit 11B',
      description:
          'Unit 11B (Pages 62–63): Natural disasters and hazards from Activities 1A & 4.',
      coverImagePath: 'assets/starter_images/u11b_1.jpg',
      accessCode: '1121',
      words: [
        VocabWord(
          id: 'w-11b-1',
          word: 'blizzard',
          phoneticHint: 'Severe snowstorm with freezing winds (stay indoors and dress warmly)',
          imagePaths: ['assets/starter_images/u11b_1.jpg'],
        ),
        VocabWord(
          id: 'w-11b-2',
          word: 'hurricane',
          phoneticHint: 'Powerful rotating storm with violent wind and rain',
          imagePaths: ['assets/starter_images/u11b_1.jpg'],
        ),
        VocabWord(
          id: 'w-11b-3',
          word: 'electrical fire',
          phoneticHint: 'Fire caused by electricity; never use water to put it out',
          imagePaths: ['assets/starter_images/u11b_1.jpg'],
        ),
        VocabWord(
          id: 'w-11b-4',
          word: 'landslide',
          phoneticHint: 'Rocks and earth sliding down a hill onto roads or houses',
          imagePaths: ['assets/starter_images/u11b_1.jpg'],
        ),
        VocabWord(
          id: 'w-11b-5',
          word: 'thunderstorm',
          phoneticHint: 'Heavy storm with thunder and lightning flashes',
          imagePaths: ['assets/starter_images/u11b_1.jpg'],
        ),
        VocabWord(
          id: 'w-11b-6',
          word: 'volcanic eruption',
          phoneticHint: 'Volcano exploding with lava, smoke, and falling ash',
          imagePaths: ['assets/starter_images/u11b_1.jpg'],
        ),
        VocabWord(
          id: 'w-11b-7',
          word: 'lightning',
          phoneticHint: 'Bright electric flash in the sky (turn off your phone)',
          imagePaths: ['assets/starter_images/u11b_1.jpg'],
        ),
        VocabWord(
          id: 'w-11b-8',
          word: 'ash',
          phoneticHint: 'Grey powder falling from a volcano; protect yourself from it',
          imagePaths: ['assets/starter_images/u11b_1.jpg'],
        ),
      ],
    ),
    VocabCategory(
      id: 'cat-11b-safety',
      name: '11B: Safety Locations & Actions',
      bookName: 'Unit 11B',
      description:
          'Unit 11B (Pages 62–64): Indoor/outdoor safety and key disaster-response verbs.',
      coverImagePath: 'assets/starter_images/u11b_2.jpg',
      accessCode: '1122',
      words: [
        VocabWord(
          id: 'w-11b-9',
          word: 'outdoors',
          phoneticHint: 'Outside in the open air, away from buildings',
          imagePaths: ['assets/starter_images/u11b_2.jpg'],
        ),
        VocabWord(
          id: 'w-11b-10',
          word: 'indoors',
          phoneticHint: 'Inside a house or building for shelter',
          imagePaths: ['assets/starter_images/u11b_2.jpg'],
        ),
        VocabWord(
          id: 'w-11b-11',
          word: 'panic',
          phoneticHint: 'Lose control from sudden fear (Don\'t panic!)',
          imagePaths: ['assets/starter_images/u11b_2.jpg'],
        ),
        VocabWord(
          id: 'w-11b-12',
          word: 're-enter',
          phoneticHint: 'Go back inside a building (never without permission)',
          imagePaths: ['assets/starter_images/u11b_2.jpg'],
        ),
        VocabWord(
          id: 'w-11b-13',
          word: 'avoid',
          phoneticHint: 'Stay away from danger such as rocks or windows',
          imagePaths: ['assets/starter_images/u11b_2.jpg'],
        ),
        VocabWord(
          id: 'w-11b-14',
          word: 'protect',
          phoneticHint: 'Keep someone or yourself safe from falling ash or harm',
          imagePaths: ['assets/starter_images/u11b_2.jpg'],
        ),
        VocabWord(
          id: 'w-11b-15',
          word: 'cautious',
          phoneticHint: 'Careful to avoid danger (Be cautious when driving!)',
          imagePaths: ['assets/starter_images/u11b_2.jpg'],
        ),
        VocabWord(
          id: 'w-11b-16',
          word: 'drop',
          phoneticHint: 'Get down low quickly during an earthquake or fire',
          imagePaths: ['assets/starter_images/u11b_2.jpg'],
        ),
      ],
    ),
    // =========================================================================
    // UNIT 12 VOCABULARY CATEGORIES
    // =========================================================================
    VocabCategory(
      id: 'cat-12-nature-animals',
      name: '12: Animals, Places & Life Cycles',
      bookName: 'Unit 12',
      description:
          'Unit 12 (Pages 65–67): Review of wild animals, natural habitats, and insect/amphibian life cycles.',
      coverImagePath: 'assets/starter_images/u12_1.jpg',
      accessCode: '1211',
      words: [
        VocabWord(
          id: 'w-12-1',
          word: 'scorpion',
          phoneticHint: 'Dangerous eight-legged creature smaller than a rabbit',
          imagePaths: ['assets/starter_images/u12_1.jpg'],
        ),
        VocabWord(
          id: 'w-12-2',
          word: 'hippopotamus',
          phoneticHint: 'Huge African river animal spotted in a Cambodian news story',
          imagePaths: ['assets/starter_images/u12_1.jpg'],
        ),
        VocabWord(
          id: 'w-12-3',
          word: 'desert',
          phoneticHint: 'Driest place in the world with sand, camels, and very little rain',
          imagePaths: ['assets/starter_images/u12_1.jpg'],
        ),
        VocabWord(
          id: 'w-12-4',
          word: 'ocean',
          phoneticHint: 'Salty water covering most of the world, deeper than rivers and lakes',
          imagePaths: ['assets/starter_images/u12_1.jpg'],
        ),
        VocabWord(
          id: 'w-12-5',
          word: 'caterpillar',
          phoneticHint: 'Special name for the larva stage of a butterfly',
          imagePaths: ['assets/starter_images/u12_1.jpg'],
        ),
        VocabWord(
          id: 'w-12-6',
          word: 'tadpole',
          phoneticHint: 'Young water stage of a frog before it grows legs',
          imagePaths: ['assets/starter_images/u12_1.jpg'],
        ),
        VocabWord(
          id: 'w-12-7',
          word: 'pupa',
          phoneticHint: 'Resting stage between larva and adult beetle or butterfly',
          imagePaths: ['assets/starter_images/u12_1.jpg'],
        ),
        VocabWord(
          id: 'w-12-8',
          word: 'froglet',
          phoneticHint: 'Stage after tadpole with legs, turning into an adult frog',
          imagePaths: ['assets/starter_images/u12_1.jpg'],
        ),
      ],
    ),
    VocabCategory(
      id: 'cat-12-feelings-news',
      name: '12: Feelings (-ed/-ing) & World Data',
      bookName: 'Unit 12',
      description:
          'Unit 12 (Pages 67–68): Participle adjectives (-ed / -ing) and Australia vs. New Zealand comparison vocabulary.',
      coverImagePath: 'assets/starter_images/u12_2.jpg',
      accessCode: '1212',
      words: [
        VocabWord(
          id: 'w-12-9',
          word: 'worrying',
          phoneticHint: 'Causing concern (plastic in the ocean is really worrying)',
          imagePaths: ['assets/starter_images/u12_2.jpg'],
        ),
        VocabWord(
          id: 'w-12-10',
          word: 'inspired',
          phoneticHint: 'Filled with motivation to do good work after seeing something great',
          imagePaths: ['assets/starter_images/u12_2.jpg'],
        ),
        VocabWord(
          id: 'w-12-11',
          word: 'interested',
          phoneticHint: 'Wanting to learn more (very interested in the environment)',
          imagePaths: ['assets/starter_images/u12_2.jpg'],
        ),
        VocabWord(
          id: 'w-12-12',
          word: 'frustrating',
          phoneticHint: 'Annoying when people never listen to recycling advice',
          imagePaths: ['assets/starter_images/u12_2.jpg'],
        ),
        VocabWord(
          id: 'w-12-13',
          word: 'embarrassed',
          phoneticHint: 'Feeling foolish after forgetting someone\'s house was flooded',
          imagePaths: ['assets/starter_images/u12_2.jpg'],
        ),
        VocabWord(
          id: 'w-12-14',
          word: 'exhausting',
          phoneticHint: 'Making you feel completely tired (climbing a mountain all day)',
          imagePaths: ['assets/starter_images/u12_2.jpg'],
        ),
        VocabWord(
          id: 'w-12-15',
          word: 'population',
          phoneticHint: 'Total number of people living in a country (25M vs 4.8M)',
          imagePaths: ['assets/starter_images/u12_2.jpg'],
        ),
        VocabWord(
          id: 'w-12-16',
          word: 'yearly rainfall',
          phoneticHint: 'Amount of rain per year (400mm in Australia vs 1,600mm in NZ)',
          imagePaths: ['assets/starter_images/u12_2.jpg'],
        ),
      ],
    ),
    // =========================================================================
    // UNIT 13A VOCABULARY CATEGORIES
    // =========================================================================
    VocabCategory(
      id: 'cat-13a-cambodia-facts',
      name: '13A: Cambodia Facts & Government',
      bookName: 'Unit 13A',
      description:
          'Unit 13A (Pages 69–70): Geography, government, and society vocabulary from Activity 4.',
      coverImagePath: 'assets/starter_images/u13a_1.jpg',
      accessCode: '1311',
      words: [
        VocabWord(
          id: 'w-13a-1',
          word: 'constitutional monarchy',
          phoneticHint: 'System of government where a King is head of state',
          imagePaths: ['assets/starter_images/u13a_1.jpg'],
        ),
        VocabWord(
          id: 'w-13a-2',
          word: 'head of state',
          phoneticHint: 'Official leader of the nation (the King in Cambodia)',
          imagePaths: ['assets/starter_images/u13a_1.jpg'],
        ),
        VocabWord(
          id: 'w-13a-3',
          word: 'Prime Minister',
          phoneticHint: 'Leader who serves as the head of the government',
          imagePaths: ['assets/starter_images/u13a_1.jpg'],
        ),
        VocabWord(
          id: 'w-13a-4',
          word: 'National Assembly',
          phoneticHint: 'Lawmaking body consisting of 120 representatives',
          imagePaths: ['assets/starter_images/u13a_1.jpg'],
        ),
        VocabWord(
          id: 'w-13a-5',
          word: 'representative',
          phoneticHint: 'Elected member who speaks for citizens in the assembly',
          imagePaths: ['assets/starter_images/u13a_1.jpg'],
        ),
        VocabWord(
          id: 'w-13a-6',
          word: 'Buddhist',
          phoneticHint: 'Main religion in Cambodia (95% of Cambodians)',
          imagePaths: ['assets/starter_images/u13a_1.jpg'],
        ),
        VocabWord(
          id: 'w-13a-7',
          word: 'province',
          phoneticHint: 'Administrative region; Mondulkiri is the biggest in area',
          imagePaths: ['assets/starter_images/u13a_1.jpg'],
        ),
        VocabWord(
          id: 'w-13a-8',
          word: 'surrounded by',
          phoneticHint: 'Bordered on all sides (Thailand, Laos, and Vietnam)',
          imagePaths: ['assets/starter_images/u13a_1.jpg'],
        ),
      ],
    ),
    VocabCategory(
      id: 'cat-13a-numbers-measure',
      name: '13A: Large Numbers & Measures',
      bookName: 'Unit 13A',
      description:
          'Unit 13A (Pages 69–71): Number words and measurement units from Activities 2–7.',
      coverImagePath: 'assets/starter_images/u13a_2.jpg',
      accessCode: '1312',
      words: [
        VocabWord(
          id: 'w-13a-9',
          word: 'hundred',
          phoneticHint: '100 — e.g. five hundred and sixty (560)',
          imagePaths: ['assets/starter_images/u13a_2.jpg'],
        ),
        VocabWord(
          id: 'w-13a-10',
          word: 'thousand',
          phoneticHint: '1,000 — e.g. ten thousand (10,000)',
          imagePaths: ['assets/starter_images/u13a_2.jpg'],
        ),
        VocabWord(
          id: 'w-13a-11',
          word: 'million',
          phoneticHint: '1,000,000 — e.g. one hundred and twenty million',
          imagePaths: ['assets/starter_images/u13a_2.jpg'],
        ),
        VocabWord(
          id: 'w-13a-12',
          word: 'kilometre',
          phoneticHint: 'Unit of distance or area (Mondulkiri is 14,288 km²)',
          imagePaths: ['assets/starter_images/u13a_2.jpg'],
        ),
        VocabWord(
          id: 'w-13a-13',
          word: 'degrees Celsius',
          phoneticHint: 'Temperature scale (up to 40°C in Cambodian summer)',
          imagePaths: ['assets/starter_images/u13a_2.jpg'],
        ),
        VocabWord(
          id: 'w-13a-14',
          word: 'area',
          phoneticHint: 'Total surface size of a province, lake, or town',
          imagePaths: ['assets/starter_images/u13a_2.jpg'],
        ),
        VocabWord(
          id: 'w-13a-15',
          word: 'percent',
          phoneticHint: 'Parts out of 100 (95% of Cambodians are Buddhist)',
          imagePaths: ['assets/starter_images/u13a_2.jpg'],
        ),
        VocabWord(
          id: 'w-13a-16',
          word: 'multiple',
          phoneticHint: 'Number divisible evenly (Bingo uses multiples of 10: 350, 460)',
          imagePaths: ['assets/starter_images/u13a_2.jpg'],
        ),
      ],
    ),
    // =========================================================================
    // UNIT 13B VOCABULARY CATEGORIES
    // =========================================================================
    VocabCategory(
      id: 'cat-13b-earth-features',
      name: '13B: Earth Features & Ring of Fire',
      bookName: 'Unit 13B',
      description:
          'Unit 13B (Pages 72–73): Geographical features and natural forces from Activities 1 & 2.',
      coverImagePath: 'assets/starter_images/u13b_1.jpg',
      accessCode: '1321',
      words: [
        VocabWord(
          id: 'w-13b-1',
          word: 'glaciers',
          phoneticHint: 'Huge slow-moving masses of ice trapping Earth\'s fresh water',
          imagePaths: ['assets/starter_images/u13b_1.jpg'],
        ),
        VocabWord(
          id: 'w-13b-2',
          word: 'ocean',
          phoneticHint: 'The Pacific is the largest, covering 1/3 of Earth\'s surface',
          imagePaths: ['assets/starter_images/u13b_1.jpg'],
        ),
        VocabWord(
          id: 'w-13b-3',
          word: 'mountain',
          phoneticHint: 'Mount Everest is the highest at 8,848 metres',
          imagePaths: ['assets/starter_images/u13b_1.jpg'],
        ),
        VocabWord(
          id: 'w-13b-4',
          word: 'earthquakes',
          phoneticHint: 'Sudden shaking of the ground (90% occur along the ring of fire)',
          imagePaths: ['assets/starter_images/u13b_1.jpg'],
        ),
        VocabWord(
          id: 'w-13b-5',
          word: 'volcanoes',
          phoneticHint: 'Mountains that erupt; over 450 sit along the ring of fire',
          imagePaths: ['assets/starter_images/u13b_1.jpg'],
        ),
        VocabWord(
          id: 'w-13b-6',
          word: 'snowfields',
          phoneticHint: 'Wide areas of permanent snow holding fresh water with glaciers',
          imagePaths: ['assets/starter_images/u13b_1.jpg'],
        ),
        VocabWord(
          id: 'w-13b-7',
          word: 'ring of fire',
          phoneticHint: '40,000 km path around the Pacific with volcanoes and earthquakes',
          imagePaths: ['assets/starter_images/u13b_1.jpg'],
        ),
        VocabWord(
          id: 'w-13b-8',
          word: 'fresh water',
          phoneticHint: 'Clean non-salty water (only 2.5% of Earth\'s water)',
          imagePaths: ['assets/starter_images/u13b_1.jpg'],
        ),
      ],
    ),
    VocabCategory(
      id: 'cat-13b-science-facts',
      name: '13B: Space & Amazing Facts',
      bookName: 'Unit 13B',
      description:
          'Unit 13B (Pages 72–74): Science, space, and nature fact words from Activities 2–5.',
      coverImagePath: 'assets/starter_images/u13b_2.jpg',
      accessCode: '1322',
      words: [
        VocabWord(
          id: 'w-13b-9',
          word: 'planet',
          phoneticHint: 'Earth is 70% water and 4.5 billion years old',
          imagePaths: ['assets/starter_images/u13b_2.jpg'],
        ),
        VocabWord(
          id: 'w-13b-10',
          word: 'twinkle',
          phoneticHint: 'Shine with flickering light (distant stars twinkle at night)',
          imagePaths: ['assets/starter_images/u13b_2.jpg'],
        ),
        VocabWord(
          id: 'w-13b-11',
          word: 'surface',
          phoneticHint: 'Outer layer of the Earth (Pacific Ocean covers 1/3 of it)',
          imagePaths: ['assets/starter_images/u13b_2.jpg'],
        ),
        VocabWord(
          id: 'w-13b-12',
          word: 'billion',
          phoneticHint: '1,000,000,000 (Earth is 4.5 billion years old)',
          imagePaths: ['assets/starter_images/u13b_2.jpg'],
        ),
        VocabWord(
          id: 'w-13b-13',
          word: 'oxygen',
          phoneticHint: 'Essential gas in air (hidden code message: PLANTS MAKE OXYGEN)',
          imagePaths: ['assets/starter_images/u13b_2.jpg'],
        ),
        VocabWord(
          id: 'w-13b-14',
          word: 'Himalayas',
          phoneticHint: 'Mountain range between Tibet and Nepal containing Mount Everest',
          imagePaths: ['assets/starter_images/u13b_2.jpg'],
        ),
        VocabWord(
          id: 'w-13b-15',
          word: 'Nile',
          phoneticHint: 'Longest river in the world, running through 11 countries in Africa',
          imagePaths: ['assets/starter_images/u13b_2.jpg'],
        ),
        VocabWord(
          id: 'w-13b-16',
          word: 'Pando',
          phoneticHint: 'Oldest tree in the world, about 80,000 years old',
          imagePaths: ['assets/starter_images/u13b_2.jpg'],
        ),
      ],
    ),
  ],
  games: [
    // =========================================================================
    // UNIT 11A GAMES (5)
    // =========================================================================
    const UnitGameDefinition(
      id: 'game_11a_1',
      unitId: '11A',
      gameNumber: 1,
      title: 'Game 11A-1: Command vs. Reason Sorter',
      pdfReference: 'Unit 11A • PDF Pages 53–54, Activities 3A, 3B & 3D',
      description:
          'Sort each card into an Imperative Command/Warning or a Safety Reason/Description!',
      icon: Icons.view_column_rounded,
      cardColor: Color(0xFFEFF6FF),
    ),
    const UnitGameDefinition(
      id: 'game_11a_2',
      unitId: '11A',
      gameNumber: 2,
      title: 'Game 11A-2: Fire Drill & Safety Detective',
      pdfReference: 'Unit 11A • PDF Pages 53–55, Activities 2, 3B & 5',
      description:
          'Match emergency words to definitions and pair fire drill steps with their reasons!',
      icon: Icons.local_fire_department_rounded,
      cardColor: Color(0xFFFEF2F2),
    ),
    const UnitGameDefinition(
      id: 'game_11a_3',
      unitId: '11A',
      gameNumber: 3,
      title: 'Game 11A-3: Grammar Extension',
      pdfReference: 'Grammar Extension (Unit 11A: Positive Imperatives)',
      description:
          'Build and fix fresh imperative commands for school, road, and home safety!',
      icon: Icons.construction_rounded,
      cardColor: Color(0xFFFEF3C7),
    ),
    const UnitGameDefinition(
      id: 'game_11a_4',
      unitId: '11A',
      gameNumber: 4,
      title: 'Game 11A-4: Vocabulary Extension',
      pdfReference: 'Vocabulary Extension (Unit 11A: Safety Gear & Alerts)',
      description:
          'Unscramble 8 fresh words for alarms, helmets, escapes, and fire safety!',
      icon: Icons.spellcheck_rounded,
      cardColor: Color(0xFFF3E8FF),
    ),
    const UnitGameDefinition(
      id: 'game_11a_5',
      unitId: '11A',
      gameNumber: 5,
      title: 'Game 11A-5: Read-Along Fire Drill & Warnings',
      pdfReference: 'Unit 11A • PDF Pages 53–55, Reading & Listening',
      description:
          'Read the Unit 11A fire drill rules and flood warnings aloud for accuracy stars!',
      icon: Icons.record_voice_over_rounded,
      cardColor: Color(0xFFECFEFF),
    ),
    // =========================================================================
    // UNIT 11B GAMES (5)
    // =========================================================================
    const UnitGameDefinition(
      id: 'game_11b_1',
      unitId: '11B',
      gameNumber: 1,
      title: 'Game 11B-1: Positive vs. Negative Imperatives',
      pdfReference: 'Unit 11B • PDF Pages 56–57, Activities 2, 3 & 4',
      description:
          'Sort each disaster instruction into Positive (Always / Base Verb) or Negative (Don\'t / Never)!',
      icon: Icons.view_column_rounded,
      cardColor: Color(0xFFEFF6FF),
    ),
    const UnitGameDefinition(
      id: 'game_11b_2',
      unitId: '11B',
      gameNumber: 2,
      title: 'Game 11B-2: Natural Disasters Safety Detective',
      pdfReference: 'Unit 11B • PDF Pages 56–57, Activities 1A, 2A & 4',
      description:
          'Identify natural disasters and choose the safest warning for each emergency!',
      icon: Icons.thunderstorm_rounded,
      cardColor: Color(0xFFF0FDF4),
    ),
    const UnitGameDefinition(
      id: 'game_11b_3',
      unitId: '11B',
      gameNumber: 3,
      title: 'Game 11B-3: Grammar Extension',
      pdfReference: 'Grammar Extension (Unit 11B: Always, Never & Don\'t Ever)',
      description:
          'Build and fix fresh positive and negative imperative rules for storms and roads!',
      icon: Icons.build_rounded,
      cardColor: Color(0xFFFEF3C7),
    ),
    const UnitGameDefinition(
      id: 'game_11b_4',
      unitId: '11B',
      gameNumber: 4,
      title: 'Game 11B-4: Vocabulary Extension',
      pdfReference: 'Vocabulary Extension (Unit 11B: Storm Survival & First Aid)',
      description:
          'Unscramble 8 fresh storm survival and first-aid vocabulary words!',
      icon: Icons.spellcheck_rounded,
      cardColor: Color(0xFFF3E8FF),
    ),
    const UnitGameDefinition(
      id: 'game_11b_5',
      unitId: '11B',
      gameNumber: 5,
      title: 'Game 11B-5: Read-Along Disaster Rules',
      pdfReference: 'Unit 11B • PDF Pages 56–58, Activities 2A & 4',
      description:
          'Read Somnang\'s fire drill instructions and disaster warnings aloud!',
      icon: Icons.record_voice_over_rounded,
      cardColor: Color(0xFFECFEFF),
    ),
    // =========================================================================
    // UNIT 12 GAMES (5)
    // =========================================================================
    const UnitGameDefinition(
      id: 'game_12_1',
      unitId: '12',
      gameNumber: 1,
      title: 'Game 12-1: -ed Feelings vs. -ing Describing',
      pdfReference: 'Unit 12 • PDF Page 61, Activities 4 & 5A',
      description:
          'Sort each sentence into -ed (How someone feels) or -ing (What causes the feeling)!',
      icon: Icons.psychology_rounded,
      cardColor: Color(0xFFEFF6FF),
    ),
    const UnitGameDefinition(
      id: 'game_12_2',
      unitId: '12',
      gameNumber: 2,
      title: 'Game 12-2: Review Units 7–11 Detective',
      pdfReference: 'Unit 12 • PDF Pages 59–62, Activities 1, 2, 5 & 6',
      description:
          'Solve animal riddles, match places, link news headlines, and compare Australia & New Zealand!',
      icon: Icons.travel_explore_rounded,
      cardColor: Color(0xFFF0FDF4),
    ),
    const UnitGameDefinition(
      id: 'game_12_3',
      unitId: '12',
      gameNumber: 3,
      title: 'Game 12-3: Grammar Extension',
      pdfReference: 'Grammar Extension (Unit 12: Comparatives, -ed/-ing & Reported Speech)',
      description:
          'Build and fix fresh comparisons, -ed/-ing sentences, and reported statements!',
      icon: Icons.compare_arrows_rounded,
      cardColor: Color(0xFFFEF3C7),
    ),
    const UnitGameDefinition(
      id: 'game_12_4',
      unitId: '12',
      gameNumber: 4,
      title: 'Game 12-4: Vocabulary Extension',
      pdfReference: 'Vocabulary Extension (Unit 12: Wildlife, Habitats & Nature)',
      description:
          'Unscramble 8 fresh words for animals, landscapes, and nature!',
      icon: Icons.spellcheck_rounded,
      cardColor: Color(0xFFF3E8FF),
    ),
    const UnitGameDefinition(
      id: 'game_12_5',
      unitId: '12',
      gameNumber: 5,
      title: 'Game 12-5: Read-Along Review Passages',
      pdfReference: 'Unit 12 • PDF Pages 60–62, Activities 2A & 6',
      description:
          'Read the natural places descriptions and Australia vs. New Zealand comparison aloud!',
      icon: Icons.record_voice_over_rounded,
      cardColor: Color(0xFFECFEFF),
    ),
    // =========================================================================
    // UNIT 13A GAMES (5)
    // =========================================================================
    const UnitGameDefinition(
      id: 'game_13a_1',
      unitId: '13A',
      gameNumber: 1,
      title: 'Game 13A-1: Hundreds, Thousands & Millions Sorter',
      pdfReference: 'Unit 13A • PDF Pages 64–65, Activities 3, 4, 5 & 7',
      description:
          'Sort large numbers from Unit 13A into Under 1,000, Thousands, or Millions!',
      icon: Icons.calculate_rounded,
      cardColor: Color(0xFFEFF6FF),
    ),
    const UnitGameDefinition(
      id: 'game_13a_2',
      unitId: '13A',
      gameNumber: 2,
      title: 'Game 13A-2: Cambodia & Big Numbers Detective',
      pdfReference: 'Unit 13A • PDF Pages 63–65, Activities 2, 3, 4 & 5',
      description:
          'Match numbers to words and uncover key facts about Cambodia from Page 70!',
      icon: Icons.public_rounded,
      cardColor: Color(0xFFF0FDF4),
    ),
    const UnitGameDefinition(
      id: 'game_13a_3',
      unitId: '13A',
      gameNumber: 3,
      title: 'Game 13A-3: Grammar Extension',
      pdfReference: 'Grammar Extension (Unit 13A: Large Numbers & Country Facts)',
      description:
          'Build and fix fresh sentences with large numbers and Asian country facts!',
      icon: Icons.location_city_rounded,
      cardColor: Color(0xFFFEF3C7),
    ),
    const UnitGameDefinition(
      id: 'game_13a_4',
      unitId: '13A',
      gameNumber: 4,
      title: 'Game 13A-4: Vocabulary Extension',
      pdfReference: 'Vocabulary Extension (Unit 13A: Borders, Cities & Nations)',
      description:
          'Unscramble 8 fresh words about capitals, borders, currencies, and numbers!',
      icon: Icons.spellcheck_rounded,
      cardColor: Color(0xFFF3E8FF),
    ),
    const UnitGameDefinition(
      id: 'game_13a_5',
      unitId: '13A',
      gameNumber: 5,
      title: 'Game 13A-5: Read-Along Facts About Cambodia',
      pdfReference: 'Unit 13A • PDF Pages 64–65, Activity 4 & 6',
      description:
          'Read the Page 70 text about Cambodia and large numbers aloud for accuracy points!',
      icon: Icons.record_voice_over_rounded,
      cardColor: Color(0xFFECFEFF),
    ),
    // =========================================================================
    // UNIT 13B GAMES (5)
    // =========================================================================
    const UnitGameDefinition(
      id: 'game_13b_1',
      unitId: '13B',
      gameNumber: 1,
      title: 'Game 13B-1: Present Simple Facts Sorter',
      pdfReference: 'Unit 13B • PDF Page 67, Activities 3 & 4A',
      description:
          'Sort science facts into Singular Subject (-s / is / has) or Plural Subject (base / are / have)!',
      icon: Icons.science_rounded,
      cardColor: Color(0xFFEFF6FF),
    ),
    const UnitGameDefinition(
      id: 'game_13b_2',
      unitId: '13B',
      gameNumber: 2,
      title: 'Game 13B-2: The World We Live In Detective',
      pdfReference: 'Unit 13B • PDF Pages 66–68, Activities 1, 2 & 5',
      description:
          'Complete Earth facts, match world statistics, and decode the secret message!',
      icon: Icons.volcano_rounded,
      cardColor: Color(0xFFF0FDF4),
    ),
    const UnitGameDefinition(
      id: 'game_13b_3',
      unitId: '13B',
      gameNumber: 3,
      title: 'Game 13B-3: Grammar Extension',
      pdfReference: 'Grammar Extension (Unit 13B: Present Simple Science Facts)',
      description:
          'Build and fix fresh present simple sentences about nature, water, and space!',
      icon: Icons.edit_note_rounded,
      cardColor: Color(0xFFFEF3C7),
    ),
    const UnitGameDefinition(
      id: 'game_13b_4',
      unitId: '13B',
      gameNumber: 4,
      title: 'Game 13B-4: Vocabulary Extension',
      pdfReference: 'Vocabulary Extension (Unit 13B: Planet Earth & Space)',
      description:
          'Unscramble 8 fresh Earth and space science vocabulary words!',
      icon: Icons.spellcheck_rounded,
      cardColor: Color(0xFFF3E8FF),
    ),
    const UnitGameDefinition(
      id: 'game_13b_5',
      unitId: '13B',
      gameNumber: 5,
      title: 'Game 13B-5: Read-Along The World We Live In',
      pdfReference: 'Unit 13B • PDF Pages 66–67, Activities 2A & 4A',
      description:
          'Read "The world we live in" and amazing Earth facts aloud for pronunciation stars!',
      icon: Icons.record_voice_over_rounded,
      cardColor: Color(0xFFECFEFF),
    ),
  ],
  gameSpecsById: {
    // =========================================================================
    // UNIT 11A DATA-DRIVEN GAME SPECS (Games 1–4)
    // =========================================================================
    'game_11a_1': const SorterGameSpec(
      title: 'Command vs. Reason Sorter',
      subtitle: 'Unit 11A • Activities 3A, 3B & 3D',
      instructions:
          'Decide whether each card is an Imperative Command/Warning (no subject, starts with a base verb) or a Safety Reason/Description.',
      completionTitle: 'Unit 11A Imperative Expert!',
      completionSubtitle:
          'You sorted all 10 commands and safety reasons accurately!',
      categories: [
        SorterCategory(
          id: 'command',
          label: 'Imperative Command',
          colorHex: '#DC2626',
          iconName: 'warning',
        ),
        SorterCategory(
          id: 'reason',
          label: 'Safety Reason / Fact',
          colorHex: '#2563EB',
          iconName: 'shield',
        ),
      ],
      items: [
        SorterItem(
          text: 'Stay calm!',
          hint: 'Step 1 of the fire drill: starts directly with base verb "Stay".',
          correctCategoryId: 'command',
        ),
        SorterItem(
          text: 'Leave the building immediately!',
          hint: 'Direct instruction with no subject.',
          correctCategoryId: 'command',
        ),
        SorterItem(
          text: 'Stay low on the floor and crawl!',
          hint: 'Imperative command telling someone near you what to do.',
          correctCategoryId: 'command',
        ),
        SorterItem(
          text: 'Watch out for hot handles!',
          hint: 'Emergency warning using a base verb.',
          correctCategoryId: 'command',
        ),
        SorterItem(
          text: 'Run to higher ground!',
          hint: 'Activity 3D warning for floods and tsunamis.',
          correctCategoryId: 'command',
        ),
        SorterItem(
          text: 'You\'ll have more oxygen and a clearer view.',
          hint: 'Explains WHY we stay low and crawl (has subject "You").',
          correctCategoryId: 'reason',
        ),
        SorterItem(
          text: 'It helps slow the fire down by stopping oxygen.',
          hint: 'Explains WHY we close the door.',
          correctCategoryId: 'reason',
        ),
        SorterItem(
          text: 'When firefighters arrive, it helps them see the room better.',
          hint: 'Explains WHY we leave the lights on.',
          correctCategoryId: 'reason',
        ),
        SorterItem(
          text: 'People might block the firefighters from doing their job.',
          hint: 'Explains WHY we move away from the building.',
          correctCategoryId: 'reason',
        ),
        SorterItem(
          text: 'The water covers many roads around my house.',
          hint: 'Activity 5 description of a flood situation.',
          correctCategoryId: 'reason',
        ),
      ],
    ),
    'game_11a_2': const QuizDetectiveGameSpec(
      title: 'Fire Drill & Safety Detective',
      subtitle: 'Unit 11A • Activities 2, 3B & 5',
      instructions:
          'Match the vocabulary words to their Activity 2 definitions and link each fire drill rule to its reason!',
      completionTitle: 'Fire Drill Detective Pro!',
      completionSubtitle:
          'You mastered every fire drill definition and safety reason in Unit 11A!',
      items: [
        QuizDetectiveItem(
          clueText: 'Activity 2 #1 (Page 59)',
          question: 'Which word means "to move on your hands and knees"?',
          choices: ['crawl', 'inhale', 'command', 'calm'],
          correctIndex: 0,
          explanation: 'Activity 2 #1: crawl = to move on your hands and knees.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2 #2 (Page 59)',
          question: 'Which person\'s job is it to put out fires?',
          choices: ['firefighter', 'police officer', 'driver', 'teacher'],
          correctIndex: 0,
          explanation: 'Activity 2 #2: firefighter = a person whose job is to put out fires.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2 #3 & #4 (Page 59)',
          question: 'What is "grey or black gas that you can see when something burns"?',
          choices: ['smoke', 'flood', 'permission', 'fire drill'],
          correctIndex: 0,
          explanation: 'Activity 2 #3: smoke = grey or black gas when something burns (and inhale = to breathe in).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2 #9 (Page 59)',
          question: 'What is "a safe way for people to escape in a dangerous situation"?',
          choices: ['emergency exit', 'fire drill', 'command', 'higher ground'],
          correctIndex: 0,
          explanation: 'Activity 2 #9: emergency exit = a safe way for people to escape.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3B #1 (Page 60)',
          question: '"_______ You\'ll have more oxygen and a clearer view." Which imperative fits?',
          choices: [
            'Stay low on the floor and crawl!',
            'Leave the lights on!',
            'Wait for permission!',
            'Close the door!',
          ],
          correctIndex: 0,
          explanation: 'Smoke rises, so crawling low gives you more oxygen and a clearer view.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3B #2 (Page 60)',
          question: '"_______ You should not enter the building unless the firefighters say it\'s safe."',
          choices: [
            'Wait for permission!',
            'Move away from the building!',
            'Stay calm!',
            'Watch out for hot handles!',
          ],
          correctIndex: 0,
          explanation: 'Wait for permission before re-entering the building.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3B #4 (Page 60)',
          question: '"_______ It helps slow the fire down by stopping oxygen from moving round the building easily."',
          choices: [
            'Close the door!',
            'Leave the lights on!',
            'Stay calm!',
            'Leave the building immediately!',
          ],
          correctIndex: 0,
          explanation: 'Closing the door blocks oxygen and slows down the fire.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3B #6 (Page 60)',
          question: '"_______ Before opening any door, check for smoke and touch the handle or door first."',
          choices: [
            'Watch out for hot handles!',
            'Stay low on the floor and crawl!',
            'Move away from the building!',
            'Wait for permission!',
          ],
          correctIndex: 0,
          explanation: 'A hot handle warns you that fire may be behind the door.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3B #7 (Page 60)',
          question: '"_______ When the firefighters arrive, it helps them see the room better."',
          choices: [
            'Leave the lights on!',
            'Close the door!',
            'Stay calm!',
            'Watch out for hot handles!',
          ],
          correctIndex: 0,
          explanation: 'Leaving the lights on helps firefighters see inside smoky rooms.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3D Look Box (Page 60)',
          question: 'Why don\'t we add a subject (like "You") in imperative sentences?',
          choices: [
            'Because we say them directly to people near us',
            'Because imperatives only talk about the past',
            'Because imperatives are always questions',
            'Because we never use verbs in imperatives',
          ],
          correctIndex: 0,
          explanation: 'Activity 3D Look Box: Imperatives don\'t need a subject because we say them to someone near us.',
        ),
      ],
    ),
    'game_11a_3': const SentenceBuilderGameSpec(
      title: 'Grammar Extension',
      subtitle: 'Unit 11A • Positive Imperatives & Safety Rules',
      instructions:
          'Put the word tiles in order or fix the sentence to build clear imperative instructions!',
      completionTitle: 'Grammar Extension Complete!',
      completionSubtitle:
          'You mastered all 8 imperative commands for Unit 11A!',
      items: [
        SentenceBuilderItem(
          prompt: '1. Road safety command before riding a motorbike:',
          wordTiles: ['Wear', 'a', 'helmet', 'before', 'riding', 'your', 'motorbike!'],
          answerSentence: 'Wear a helmet before riding your motorbike!',
          explanation: 'Positive imperatives begin directly with the base verb ("Wear").',
        ),
        SentenceBuilderItem(
          prompt: '2. Street-crossing instruction for students:',
          wordTiles: ['Check', 'both', 'sides', 'before', 'you', 'cross', 'the', 'road!'],
          answerSentence: 'Check both sides before you cross the road!',
          explanation: 'Base verb "Check" gives a clear safety instruction.',
        ),
        SentenceBuilderItem(
          prompt: '3. Kitchen fire-prevention command:',
          wordTiles: ['Turn', 'off', 'the', 'gas', 'after', 'cooking', 'dinner!'],
          answerSentence: 'Turn off the gas after cooking dinner!',
          explanation: 'Start with the base phrasal verb "Turn off".',
        ),
        SentenceBuilderItem(
          prompt: '4. Swimming pool safety instruction:',
          wordTiles: ['Follow', 'the', 'lifeguard\'s', 'rules', 'near', 'the', 'pool!'],
          answerSentence: 'Follow the lifeguard\'s rules near the pool!',
          explanation: 'Imperative sentences have no subject and start with the base verb ("Follow").',
        ),
        SentenceBuilderItem(
          prompt: '5. Stairway safety command on a rainy day:',
          wordTiles: ['Hold', 'the', 'handrail', 'on', 'the', 'wet', 'stairs!'],
          answerSentence: 'Hold the handrail on the wet stairs!',
          explanation: '"Hold" is the base imperative verb.',
        ),
        SentenceBuilderItem(
          prompt: '6. Choose a similar imperative for "Assist the injured passenger immediately!":',
          choiceOptions: [
            'Help the injured passenger immediately!',
            'You helping the injured passenger immediately!',
            'Helped the injured passenger immediately!',
            'The passenger helps immediately!',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'Help the injured passenger immediately!',
          explanation: '"Help" is a natural synonym for "Assist" in imperative form.',
        ),
        SentenceBuilderItem(
          prompt: '7. Fix the mistake: "Keeping the classroom doorway clear of bags!"',
          choiceOptions: [
            'Keep the classroom doorway clear of bags!',
            'You keeps the classroom doorway clear of bags!',
            'To keep the classroom doorway clear of bags!',
            'Kept the classroom doorway clear of bags!',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'Keep the classroom doorway clear of bags!',
          explanation: 'Imperatives use the base verb ("Keep"), not the -ing form.',
        ),
        SentenceBuilderItem(
          prompt: '8. Choose the correct imperative warning for a wet hallway floor:',
          choiceOptions: [
            'Walk slowly and wipe up the spilled water!',
            'Walking slowly and wiping up the spilled water!',
            'You walks slowly and wipe up the spilled water!',
            'Walked slowly and wiped up the spilled water!',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'Walk slowly and wipe up the spilled water!',
          explanation: 'Compound imperatives join two base verbs ("Walk ... and wipe...").',
        ),
      ],
    ),
    'game_11a_4': const WordScrambleGameSpec(
      title: 'Vocabulary Extension',
      subtitle: 'Unit 11A • Safety Gear & Fire Prevention',
      instructions:
          'Unscramble 8 fresh safety and emergency words!',
      completionTitle: 'Vocabulary Extension Complete!',
      completionSubtitle:
          'You unscrambled all 8 safety words for Unit 11A!',
      items: [
        WordScrambleItem(
          targetWord: 'alarm',
          clue: 'Loud bell or siren that rings to warn everyone of a fire.',
          meaning: 'Warning bell or sound',
          imageAsset: 'assets/starter_images/u11a_1.jpg',
          iconName: 'warning',
          hint: '5 letters: a _ a _ m',
        ),
        WordScrambleItem(
          targetWord: 'helmet',
          clue: 'Hard protective hat worn by firefighters and motorbike riders.',
          meaning: 'Protective head gear',
          imageAsset: 'assets/starter_images/u11a_1.jpg',
          iconName: 'shield',
          hint: '6 letters: h _ l _ e t',
        ),
        WordScrambleItem(
          targetWord: 'escape',
          clue: 'To get out safely from a dangerous building or room.',
          meaning: 'Get away safely',
          imageAsset: 'assets/starter_images/u11a_1.jpg',
          iconName: 'shield',
          hint: '6 letters: e _ c _ p e',
        ),
        WordScrambleItem(
          targetWord: 'stairway',
          clue: 'Safe steps inside a building that you must use instead of a lift during a fire.',
          meaning: 'Indoor flight of stairs',
          imageAsset: 'assets/starter_images/u11a_1.jpg',
          iconName: 'map',
          hint: '8 letters: s _ a _ r _ a y',
        ),
        WordScrambleItem(
          targetWord: 'danger',
          clue: 'Possibility that someone may get hurt or killed.',
          meaning: 'Risk or peril',
          imageAsset: 'assets/starter_images/u11a_2.jpg',
          iconName: 'warning',
          hint: '6 letters: d _ n _ e r',
        ),
        WordScrambleItem(
          targetWord: 'whistle',
          clue: 'Small metal or plastic tube you blow to make a sharp sound for help.',
          meaning: 'High-pitched signaling tool',
          imageAsset: 'assets/starter_images/unit11a_cover.jpg',
          iconName: 'volume',
          hint: '7 letters: w _ i _ t _ e',
        ),
        WordScrambleItem(
          targetWord: 'alert',
          clue: 'Quick to notice danger and ready to act right away.',
          meaning: 'Watchful and ready',
          imageAsset: 'assets/starter_images/u11a_2.jpg',
          iconName: 'shield',
          hint: '5 letters: a _ e _ t',
        ),
        WordScrambleItem(
          targetWord: 'hydrant',
          clue: 'Street water pipe that firefighters connect their hoses to.',
          meaning: 'Outdoor fire water pipe',
          imageAsset: 'assets/starter_images/u11a_1.jpg',
          iconName: 'shield',
          hint: '7 letters: h _ d _ a _ t',
        ),
      ],
    ),

    // =========================================================================
    // UNIT 11B DATA-DRIVEN GAME SPECS (Games 1–4)
    // =========================================================================
    'game_11b_1': const SorterGameSpec(
      title: 'Positive vs. Negative Imperatives',
      subtitle: 'Unit 11B • Activities 2, 3 & 4',
      instructions:
          'Sort each imperative sentence into Positive Imperative (do this!) or Negative Imperative (don\'t / never do this!).',
      completionTitle: 'Imperative Polarity Pro!',
      completionSubtitle:
          'You sorted all 10 positive and negative disaster rules!',
      categories: [
        SorterCategory(
          id: 'positive',
          label: 'Positive Imperative',
          colorHex: '#059669',
          iconName: 'check',
        ),
        SorterCategory(
          id: 'negative',
          label: 'Negative Imperative',
          colorHex: '#DC2626',
          iconName: 'block',
        ),
      ],
      items: [
        SorterItem(
          text: 'Always wait for permission.',
          hint: 'Starts with "Always" + base verb: tells you what TO do.',
          correctCategoryId: 'positive',
        ),
        SorterItem(
          text: 'Call the police officers.',
          hint: 'Activity 3 #5: Positive base-verb command.',
          correctCategoryId: 'positive',
        ),
        SorterItem(
          text: 'Stay indoors and dress warmly.',
          hint: 'Activity 4 #7: Positive advice for a blizzard.',
          correctCategoryId: 'positive',
        ),
        SorterItem(
          text: 'Always protect yourself from falling ash.',
          hint: 'Activity 4 #5: Positive instruction during an eruption.',
          correctCategoryId: 'positive',
        ),
        SorterItem(
          text: 'Always stay close to the wall.',
          hint: 'Activity 4 #8: Positive instruction so firefighters can find you.',
          correctCategoryId: 'positive',
        ),
        SorterItem(
          text: 'Don\'t panic.',
          hint: 'Activity 2B: Negative imperative (similar meaning to "Stay calm").',
          correctCategoryId: 'negative',
        ),
        SorterItem(
          text: 'Never leave the building.',
          hint: 'Activity 3 #2: Uses "Never" + base verb.',
          correctCategoryId: 'negative',
        ),
        SorterItem(
          text: 'Don\'t ever stay outdoors.',
          hint: 'Activity 3 #1: Strong negative warning with "Don\'t ever".',
          correctCategoryId: 'negative',
        ),
        SorterItem(
          text: 'Never drive over rocks.',
          hint: 'Activity 3 #6: Negative warning for landslides.',
          correctCategoryId: 'negative',
        ),
        SorterItem(
          text: 'Don\'t ever use water to put out an electrical fire.',
          hint: 'Activity 4 #4: Strong negative warning.',
          correctCategoryId: 'negative',
        ),
      ],
    ),
    'game_11b_2': const QuizDetectiveGameSpec(
      title: 'Natural Disasters Safety Detective',
      subtitle: 'Unit 11B • Activities 1A, 2 & 4',
      instructions:
          'Identify each natural disaster from Activity 1A and pick the right safety rule for every situation!',
      completionTitle: 'Disaster Safety Detective!',
      completionSubtitle:
          'You matched all 9 natural disasters and safety rules!',
      items: [
        QuizDetectiveItem(
          clueText: 'Activity 1A Picture 2 (Page 62)',
          question: 'When mud and rocks slide down a mountain onto a house, what disaster is it?',
          choices: ['landslide', 'blizzard', 'thunderstorm', 'electrical fire'],
          correctIndex: 0,
          explanation: 'Activity 1A: A landslide happens when earth and rocks slide down a slope.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 1A Picture 4 (Page 62)',
          question: 'What do we call a severe winter storm with heavy snow and freezing winds?',
          choices: ['blizzard', 'hurricane', 'drought', 'volcanic eruption'],
          correctIndex: 0,
          explanation: 'Activity 1A: A blizzard is a heavy snowstorm.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 1A Picture 5 (Page 62)',
          question: 'What happens when lava, smoke, and ash explode out of a mountain?',
          choices: ['volcanic eruption', 'thunderstorm', 'landslide', 'flood'],
          correctIndex: 0,
          explanation: 'Activity 1A: A volcanic eruption throws out lava and falling ash.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 1A Picture 8 (Page 62)',
          question: 'A television catches fire from a broken plug. What kind of fire is this?',
          choices: ['electrical fire', 'forest fire', 'blizzard', 'volcanic eruption'],
          correctIndex: 0,
          explanation: 'Activity 1A & 4 #4: Never use water to put out an electrical fire!',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 1A Pictures 1 & 6 (Page 62)',
          question: 'Which word means "inside a house or building"?',
          choices: ['indoors', 'outdoors', 'on the roof', 'by the river'],
          correctIndex: 0,
          explanation: 'Activity 1A: indoors = inside; outdoors = outside.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2B Note (Page 63)',
          question: 'Which positive imperative has a similar meaning to the negative imperative "Don\'t panic"?',
          choices: ['Stay calm!', 'Don\'t stay!', 'Never drive!', 'Turn off your phone!'],
          correctIndex: 0,
          explanation: 'Activity 2B Note: "Don\'t panic" (negative) and "Stay calm" (positive) have similar meaning.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4 #2 (Page 63)',
          question: 'What should you NOT do when there is a drought?',
          choices: [
            'Don\'t waste water when there is a drought.',
            'Don\'t drink clean water.',
            'Don\'t stay indoors.',
            'Don\'t call firefighters.',
          ],
          correctIndex: 0,
          explanation: 'Activity 4 #2: Don\'t waste water when there is a drought.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4 #3 (Page 63)',
          question: 'What should you always remember to do when there is lightning?',
          choices: [
            'Turn off your phone',
            'Use water on the roof',
            'Stand under a tall tree',
            'Go near the windows',
          ],
          correctIndex: 0,
          explanation: 'Activity 4 #3: Always remember to turn off your phone when there is lightning.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4 #8 (Page 63)',
          question: 'Why should you always stay close to the wall during a fire?',
          choices: [
            'Because it is easier for the firefighters to find you',
            'Because the wall stops lightning',
            'Because you can open all the windows',
            'Because you can drive over rocks',
          ],
          correctIndex: 0,
          explanation: 'Activity 4 #8: Always stay close to the wall because it is easier for the firefighters to find you.',
        ),
      ],
    ),
    'game_11b_3': const SentenceBuilderGameSpec(
      title: 'Grammar Extension',
      subtitle: 'Unit 11B • Always, Never & Don\'t Ever Rules',
      instructions:
          'Rearrange the word tiles or fix the sentence to build positive and negative imperatives!',
      completionTitle: 'Grammar Extension Complete!',
      completionSubtitle:
          'You mastered all 8 imperative rules for Unit 11B!',
      items: [
        SentenceBuilderItem(
          prompt: '1. Negative storm rule about tall trees:',
          wordTiles: ['Never', 'stand', 'under', 'tall', 'trees', 'during', 'a', 'storm.'],
          answerSentence: 'Never stand under tall trees during a storm.',
          explanation: '"Never" + base verb ("stand") forms a strong negative imperative.',
        ),
        SentenceBuilderItem(
          prompt: '2. Strong negative warning about fallen electric wires:',
          wordTiles: ['Don\'t', 'ever', 'touch', 'broken', 'power', 'lines', 'outside.'],
          answerSentence: 'Don\'t ever touch broken power lines outside.',
          explanation: '"Don\'t ever" + base verb ("touch") gives an urgent warning.',
        ),
        SentenceBuilderItem(
          prompt: '3. Positive preparation rule for night emergencies:',
          wordTiles: ['Always', 'keep', 'a', 'small', 'lantern', 'near', 'your', 'bed.'],
          answerSentence: 'Always keep a small lantern near your bed.',
          explanation: '"Always" + base verb ("keep") emphasizes a good safety habit.',
        ),
        SentenceBuilderItem(
          prompt: '4. Negative river safety rule after heavy rain:',
          wordTiles: ['Don\'t', 'swim', 'in', 'fast', 'rivers', 'after', 'heavy', 'rain.'],
          answerSentence: 'Don\'t swim in fast rivers after heavy rain.',
          explanation: '"Don\'t" + base verb ("swim") warns against a dangerous action.',
        ),
        SentenceBuilderItem(
          prompt: '5. School hallway safety rule:',
          wordTiles: ['Never', 'block', 'fire', 'doors', 'with', 'desks', 'or', 'chairs.'],
          answerSentence: 'Never block fire doors with desks or chairs.',
          explanation: '"Never" + base verb ("block").',
        ),
        SentenceBuilderItem(
          prompt: '6. Choose the grammatically correct negative imperative:',
          choiceOptions: [
            'Never speed around sharp corners on a wet road.',
            'Never speeding around sharp corners on a wet road.',
            'Don\'t never speed around sharp corners on a wet road.',
            'Never speeds around sharp corners on a wet road.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'Never speed around sharp corners on a wet road.',
          explanation: 'Use "Never" + base verb ("speed"), without double negatives.',
        ),
        SentenceBuilderItem(
          prompt: '7. Fix the mistake: "Don\'t ever using the lift when the fire bell rings!"',
          choiceOptions: [
            'Don\'t ever use the lift when the fire bell rings!',
            'Don\'t ever used the lift when the fire bell rings!',
            'Never using the lift when the fire bell rings!',
            'Don\'t ever to use the lift when the fire bell rings!',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'Don\'t ever use the lift when the fire bell rings!',
          explanation: 'After "Don\'t ever", always use the base verb ("use").',
        ),
        SentenceBuilderItem(
          prompt: '8. Which positive imperative has a similar meaning to "Don\'t leave the camp without water!"?',
          choiceOptions: [
            'Always bring water when you leave the camp!',
            'Never bring water when you leave the camp!',
            'Don\'t ever drink water at the camp!',
            'You bringing water to the camp!',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'Always bring water when you leave the camp!',
          explanation: '"Always bring water..." expresses the same safety advice positively.',
        ),
      ],
    ),
    'game_11b_4': const WordScrambleGameSpec(
      title: 'Vocabulary Extension',
      subtitle: 'Unit 11B • Storm Survival & First Aid',
      instructions:
          'Unscramble 8 fresh words for storm survival and emergency care!',
      completionTitle: 'Vocabulary Extension Complete!',
      completionSubtitle:
          'You unscrambled all 8 survival words for Unit 11B!',
      items: [
        WordScrambleItem(
          targetWord: 'bandage',
          clue: 'Clean strip of cloth wrapped around a cut or hurt arm.',
          meaning: 'First-aid cloth wrap',
          imageAsset: 'assets/starter_images/u11b_2.jpg',
          iconName: 'shield',
          hint: '7 letters: b _ n _ a _ e',
        ),
        WordScrambleItem(
          targetWord: 'lantern',
          clue: 'Portable lamp with a handle used when the power goes out.',
          meaning: 'Hand-held emergency lamp',
          imageAsset: 'assets/starter_images/u11b_2.jpg',
          iconName: 'bolt',
          hint: '7 letters: l _ n _ e _ n',
        ),
        WordScrambleItem(
          targetWord: 'basement',
          clue: 'Room below ground level under a house where people hide from storms.',
          meaning: 'Underground room',
          imageAsset: 'assets/starter_images/u11b_2.jpg',
          iconName: 'shield',
          hint: '8 letters: b _ s _ m _ n t',
        ),
        WordScrambleItem(
          targetWord: 'cyclone',
          clue: 'Powerful spinning tropical storm with fierce winds and heavy rain.',
          meaning: 'Tropical windstorm',
          imageAsset: 'assets/starter_images/u11b_1.jpg',
          iconName: 'warning',
          hint: '7 letters: c _ c _ o _ e',
        ),
        WordScrambleItem(
          targetWord: 'mudslide',
          clue: 'Fast river of wet mud and soil rushing down a steep hill after rain.',
          meaning: 'Sliding wet earth',
          imageAsset: 'assets/starter_images/u11b_1.jpg',
          iconName: 'warning',
          hint: '8 letters: m _ d _ l _ d e',
        ),
        WordScrambleItem(
          targetWord: 'raincoat',
          clue: 'Waterproof jacket worn outdoors to stay dry in a storm.',
          meaning: 'Waterproof outer coat',
          imageAsset: 'assets/starter_images/u11b_2.jpg',
          iconName: 'shield',
          hint: '8 letters: r _ i _ c _ a t',
        ),
        WordScrambleItem(
          targetWord: 'prevent',
          clue: 'To stop a fire or accident from happening before it starts.',
          meaning: 'Stop something bad from occurring',
          imageAsset: 'assets/starter_images/unit11b_cover.jpg',
          iconName: 'check',
          hint: '7 letters: p _ e _ e _ t',
        ),
        WordScrambleItem(
          targetWord: 'signal',
          clue: 'Light flash, wave, or sound made to show rescuers where you are.',
          meaning: 'Sign or message for help',
          imageAsset: 'assets/starter_images/u11b_2.jpg',
          iconName: 'volume',
          hint: '6 letters: s _ g _ a l',
        ),
      ],
    ),

    // =========================================================================
    // UNIT 12 DATA-DRIVEN GAME SPECS (Games 1–4)
    // =========================================================================
    'game_12_1': const SorterGameSpec(
      title: '-ed Feelings vs. -ing Describing Sorter',
      subtitle: 'Unit 12 • Activities 4 & 5A (Page 67–68)',
      instructions:
          'Sort each sentence by whether it uses an -ed adjective (how someone feels) or an -ing adjective (describing a thing or situation)!',
      completionTitle: 'Participle Adjective Star!',
      completionSubtitle:
          'You sorted all 10 -ed and -ing sentences cleanly!',
      categories: [
        SorterCategory(
          id: 'ed',
          label: '-ed (How You Feel)',
          colorHex: '#7C3AED',
          iconName: 'person',
        ),
        SorterCategory(
          id: 'ing',
          label: '-ing (Describing Things)',
          colorHex: '#0284C7',
          iconName: 'star',
        ),
      ],
      items: [
        SorterItem(
          text: 'I\'m so tired after climbing that mountain all day!',
          hint: 'Describes how "I" feel (-ed).',
          correctCategoryId: 'ed',
        ),
        SorterItem(
          text: 'I felt so inspired by the man who made a forest.',
          hint: 'Activity 4 #2: How the speaker felt.',
          correctCategoryId: 'ed',
        ),
        SorterItem(
          text: 'I\'m very interested in the environment.',
          hint: 'Activity 4 #3: How the speaker feels about the topic.',
          correctCategoryId: 'ed',
        ),
        SorterItem(
          text: 'Oh my goodness, I\'m so embarrassed!',
          hint: 'Activity 4 #6: Feeling stupid/shy after a mistake.',
          correctCategoryId: 'ed',
        ),
        SorterItem(
          text: 'I am completely amazed about the hippopotamus!',
          hint: 'Activity 5A bubble d: How the speaker feels.',
          correctCategoryId: 'ed',
        ),
        SorterItem(
          text: 'It was fun, but it was exhausting!',
          hint: 'Activity 4 example: Describes the mountain climb (-ing).',
          correctCategoryId: 'ing',
        ),
        SorterItem(
          text: 'All the plastic in the ocean is really worrying.',
          hint: 'Activity 4 #1: Describes the plastic problem.',
          correctCategoryId: 'ing',
        ),
        SorterItem(
          text: 'My family never listens to me—it\'s very frustrating!',
          hint: 'Activity 4 #5: Describes the situation.',
          correctCategoryId: 'ing',
        ),
        SorterItem(
          text: 'The houses collapsed—it\'s very depressing and frightening!',
          hint: 'Activity 5A bubble c: Describes the earthquake situation.',
          correctCategoryId: 'ing',
        ),
        SorterItem(
          text: 'I think all this tree-planting is amazing!',
          hint: 'Activity 5A bubble a: Describes the tree-planting event.',
          correctCategoryId: 'ing',
        ),
      ],
    ),
    'game_12_2': const QuizDetectiveGameSpec(
      title: 'Review Units 7–11 Detective',
      subtitle: 'Unit 12 • Activities 1, 2, 3, 5 & 6',
      instructions:
          'Solve animal & place riddles, match news bubbles to headlines, and check Australia vs. New Zealand facts!',
      completionTitle: 'Units 7–11 Review Champion!',
      completionSubtitle:
          'You aced all 10 review detective challenges!',
      items: [
        QuizDetectiveItem(
          clueText: 'Activity 1B #1 (Page 65)',
          question: '"It\'s not fluffy, it\'s smaller than a rabbit, it\'s got eight legs, and it\'s dangerous." Which animal is it?',
          choices: ['a scorpion', 'a frog', 'a gecko', 'a panda'],
          correctIndex: 0,
          explanation: 'Activity 1B #1: "Is it a scorpion? Yes, it is!"',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2A (Page 66)',
          question: 'Which place is "the driest place in the world", with sand, camels, and cold nights?',
          choices: ['desert', 'ocean', 'mountain', 'forest'],
          correctIndex: 0,
          explanation: 'Activity 2A (2–a): A desert is the driest place in the world.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2B (Page 66)',
          question: '"It\'s wider than a river, not as long, and not as salty as the ocean. It\'s a good place to swim." What is it?',
          choices: ['a lake', 'a volcano', 'a waterfall', 'a hill'],
          correctIndex: 0,
          explanation: 'Activity 2B Example: It\'s a lake!',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3B Note (Page 67)',
          question: 'What is the special name for the larva stage of a butterfly?',
          choices: ['caterpillar', 'tadpole', 'froglet', 'pupa'],
          correctIndex: 0,
          explanation: 'Activity 3B Note: "The larva stage of a butterfly has a special name. It\'s called a caterpillar."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 5A Headline 1 (Page 67–68)',
          question: '"Earthquake and tsunami in Japan! Hundreds of houses collapse." Which speech bubble matches?',
          choices: [
            'c: It\'s very depressing and frightening! Houses collapsed under two metres of water.',
            'a: I feel very inspired by all the children\'s hard work.',
            'b: Bees and butterflies help the flowers and plants to grow.',
            'd: These animals live in Africa and nobody knows why it is in Cambodia!',
          ],
          correctIndex: 0,
          explanation: 'Headline 1 matches speech bubble c.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 5A Headline 2 (Page 67–68)',
          question: '"Farmer finds hippopotamus in river in Cambodia." Which speech bubble matches?',
          choices: [
            'd: I am completely amazed because these animals live in Africa!',
            'a: I hope to see more tree-planting in other provinces.',
            'b: We need bees and butterflies to grow the food that we eat.',
            'c: Everything is under two metres of water.',
          ],
          correctIndex: 0,
          explanation: 'Headline 2 matches speech bubble d.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 5A Headline 3 (Page 67–68)',
          question: '"Tree-planting day in Mundulkiri! Local school children plant thousands of trees." Which speech bubble matches?',
          choices: [
            'a: I\'m a primary school teacher. I feel very inspired by the children\'s work.',
            'b: Bees and butterflies help plants to grow.',
            'c: The houses in our town have all collapsed.',
            'd: Nobody knows why it is in Cambodia!',
          ],
          correctIndex: 0,
          explanation: 'Headline 3 matches speech bubble a.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 6 Table (Page 68)',
          question: 'According to the table, which country has more yearly rainfall?',
          choices: [
            'New Zealand (1600mm, quite high)',
            'Australia (400mm, very low)',
            'Both have 100mm',
            'Neither has any rain',
          ],
          correctIndex: 0,
          explanation: 'Activity 6: New Zealand gets 1600mm yearly rainfall, while Australia gets 400mm.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 6 Table (Page 68)',
          question: 'How many active volcanoes does Australia have compared to New Zealand?',
          choices: [
            'Australia has none (no), and New Zealand has 12',
            'Australia has 12, and New Zealand has none',
            'Both have 25 volcanoes',
            'Australia has 100 volcanoes',
          ],
          correctIndex: 0,
          explanation: 'Activity 6 Table: Active volcanoes -> Australia: no; New Zealand: 12.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 7 #5 (Page 68)',
          question: 'In a fire, what should you do with the doors and the lights inside the building?',
          choices: [
            'Close the doors and leave the lights on',
            'Open the doors and turn off the lights',
            'Break the doors and close the windows',
            'Lock the doors and turn off the lights',
          ],
          correctIndex: 0,
          explanation: 'Unit 11 review (Activity 7 #5): Close the doors to stop oxygen and leave the lights on for firefighters.',
        ),
      ],
    ),
    'game_12_3': const SentenceBuilderGameSpec(
      title: 'Grammar Extension',
      subtitle: 'Unit 12 • Comparatives, -ed/-ing & Reported Speech',
      instructions:
          'Put the word tiles in order or fix the sentence to practise Units 7–11 grammar in fresh contexts!',
      completionTitle: 'Grammar Extension Complete!',
      completionSubtitle:
          'You mastered all 8 review grammar items for Unit 12!',
      items: [
        SentenceBuilderItem(
          prompt: '1. Compare the Mekong River and a city canal:',
          wordTiles: ['The', 'Mekong', 'River', 'is', 'much', 'longer', 'than', 'a', 'canal.'],
          answerSentence: 'The Mekong River is much longer than a canal.',
          explanation: 'Use "much + comparative (-er) + than" to compare two things.',
        ),
        SentenceBuilderItem(
          prompt: '2. Compare a mountain village and a capital city using "not as ... as":',
          wordTiles: ['A', 'village', 'is', 'not', 'as', 'noisy', 'as', 'a', 'busy', 'capital.'],
          answerSentence: 'A village is not as noisy as a busy capital.',
          explanation: '"not as + adjective + as" shows that one place is quieter.',
        ),
        SentenceBuilderItem(
          prompt: '3. Build an -ed sentence about seeing river dolphins in Kratie:',
          wordTiles: ['Tourists', 'felt', 'amazed', 'when', 'they', 'saw', 'river', 'dolphins.'],
          answerSentence: 'Tourists felt amazed when they saw river dolphins.',
          explanation: 'Use "amazed" (-ed) for how the tourists felt.',
        ),
        SentenceBuilderItem(
          prompt: '4. Build an -ing sentence about a nature museum display:',
          wordTiles: ['The', 'nature', 'museum', 'had', 'an', 'exciting', 'display', 'on', 'frogs.'],
          answerSentence: 'The nature museum had an exciting display on frogs.',
          explanation: 'Use "exciting" (-ing) to describe the display.',
        ),
        SentenceBuilderItem(
          prompt: '5. Report what the park guide said ("The waterfall looks wonderful"):',
          wordTiles: ['The', 'guide', 'said', 'that', 'the', 'waterfall', 'looked', 'wonderful.'],
          answerSentence: 'The guide said that the waterfall looked wonderful.',
          explanation: 'Present simple "looks" shifts back to "looked" in reported speech.',
        ),
        SentenceBuilderItem(
          prompt: '6. Choose the correct comparison with an uncountable noun:',
          choiceOptions: [
            'The southern valley gets much more sunshine than the northern hills.',
            'The southern valley gets many more sunshine than the northern hills.',
            'The southern valley gets much sunshiner than the northern hills.',
            'The southern valley gets as more sunshine than the northern hills.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'The southern valley gets much more sunshine than the northern hills.',
          explanation: 'With uncountable "sunshine", we use "much more ... than".',
        ),
        SentenceBuilderItem(
          prompt: '7. Fix the mistake: "Walking through the dark cave was really frightened for the children."',
          choiceOptions: [
            'Walking through the dark cave was really frightening for the children.',
            'Walking through the dark cave felt really frightened for the children.',
            'Walking through the dark cave was really frighten for the children.',
            'The children were really frightening in the dark cave.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'Walking through the dark cave was really frightening for the children.',
          explanation: 'The activity (walking through the dark cave) caused fear, so it was "frightening" (-ing).',
        ),
        SentenceBuilderItem(
          prompt: '8. Report what Sothea said: "Our class visits the botanical garden every spring."',
          choiceOptions: [
            'Sothea said that their class visited the botanical garden every spring.',
            'Sothea said that our class visits the botanical garden every spring.',
            'Sothea said that their class visiting the botanical garden every spring.',
            'Sothea told that their class visited the botanical garden every spring.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'Sothea said that their class visited the botanical garden every spring.',
          explanation: '"Our class visits" shifts to "their class visited".',
        ),
      ],
    ),
    'game_12_4': const WordScrambleGameSpec(
      title: 'Vocabulary Extension',
      subtitle: 'Unit 12 • Wildlife, Habitats & Nature',
      instructions:
          'Unscramble 8 fresh words for wild animals, landscapes, and life cycles!',
      completionTitle: 'Vocabulary Extension Complete!',
      completionSubtitle:
          'You unscrambled all 8 nature words for Unit 12!',
      items: [
        WordScrambleItem(
          targetWord: 'valley',
          clue: 'Low green land that lies between two hills or mountains.',
          meaning: 'Lowland between hills',
          imageAsset: 'assets/starter_images/u12_1.jpg',
          iconName: 'globe',
          hint: '6 letters: v _ l _ e y',
        ),
        WordScrambleItem(
          targetWord: 'wetland',
          clue: 'Marshy area of shallow water and tall grass where frogs and birds live.',
          meaning: 'Swampy natural habitat',
          imageAsset: 'assets/starter_images/u12_1.jpg',
          iconName: 'globe',
          hint: '7 letters: w _ t _ a _ d',
        ),
        WordScrambleItem(
          targetWord: 'island',
          clue: 'Piece of land completely surrounded by sea or river water.',
          meaning: 'Land surrounded by water',
          imageAsset: 'assets/starter_images/unit12_cover.jpg',
          iconName: 'map',
          hint: '6 letters: i _ l _ n d',
        ),
        WordScrambleItem(
          targetWord: 'tortoise',
          clue: 'Slow four-legged land reptile that carries a hard round shell.',
          meaning: 'Land reptile with a shell',
          imageAsset: 'assets/starter_images/u12_1.jpg',
          iconName: 'star',
          hint: '8 letters: t _ r _ o _ s e',
        ),
        WordScrambleItem(
          targetWord: 'hatch',
          clue: 'When a baby chick, turtle, or insect breaks out of its egg.',
          meaning: 'Come out of an egg',
          imageAsset: 'assets/starter_images/u12_1.jpg',
          iconName: 'star',
          hint: '5 letters: h _ t _ h',
        ),
        WordScrambleItem(
          targetWord: 'climate',
          clue: 'The normal weather conditions and temperatures of a region over the year.',
          meaning: 'Long-term weather pattern',
          imageAsset: 'assets/starter_images/u12_2.jpg',
          iconName: 'globe',
          hint: '7 letters: c _ i _ a _ e',
        ),
        WordScrambleItem(
          targetWord: 'dolphin',
          clue: 'Intelligent swimming mammal found in the ocean and in the Mekong River.',
          meaning: 'Smart aquatic mammal',
          imageAsset: 'assets/starter_images/u12_1.jpg',
          iconName: 'star',
          hint: '7 letters: d _ l _ h _ n',
        ),
        WordScrambleItem(
          targetWord: 'meadow',
          clue: 'Open field of green grass and wildflowers where bees and butterflies feed.',
          meaning: 'Grassy wildflower field',
          imageAsset: 'assets/starter_images/u12_2.jpg',
          iconName: 'globe',
          hint: '6 letters: m _ a _ o w',
        ),
      ],
    ),

    // =========================================================================
    // UNIT 13A DATA-DRIVEN GAME SPECS (Games 1–4)
    // =========================================================================
    'game_13a_1': const SorterGameSpec(
      title: 'Hundreds, Thousands & Millions Sorter',
      subtitle: 'Unit 13A • Activities 3, 4, 5 & 7',
      instructions:
          'Sort each number from Unit 13A into Under 1,000 (Hundreds), Thousands, or Millions!',
      completionTitle: 'Big Number Master!',
      completionSubtitle:
          'You sorted all 10 Unit 13A numbers by size!',
      categories: [
        SorterCategory(
          id: 'hundreds',
          label: 'Under 1,000',
          colorHex: '#059669',
          iconName: 'school',
        ),
        SorterCategory(
          id: 'thousands',
          label: 'Thousands',
          colorHex: '#2563EB',
          iconName: 'map',
        ),
        SorterCategory(
          id: 'millions',
          label: 'Millions',
          colorHex: '#7C3AED',
          iconName: 'globe',
        ),
      ],
      items: [
        SorterItem(
          text: '73 (seventy-three)',
          hint: 'Activity 3 #5: Less than 100.',
          correctCategoryId: 'hundreds',
        ),
        SorterItem(
          text: '439 (four hundred and thirty-nine)',
          hint: 'Activity 3 #4: Three-digit number under 1,000.',
          correctCategoryId: 'hundreds',
        ),
        SorterItem(
          text: '560 (five hundred and sixty)',
          hint: 'Activity 3 #1: Three-digit number under 1,000.',
          correctCategoryId: 'hundreds',
        ),
        SorterItem(
          text: '591 (five hundred and ninety-one)',
          hint: 'Activity 5A #4 & 5B: Smallest number in Activity 5A.',
          correctCategoryId: 'hundreds',
        ),
        SorterItem(
          text: '2,500 (two thousand five hundred)',
          hint: 'Activity 5A #2: Four-digit number in the thousands.',
          correctCategoryId: 'thousands',
        ),
        SorterItem(
          text: '10,000 (ten thousand)',
          hint: 'Activity 2C & 3 #2: Wet-season size of Tonle Sap in km².',
          correctCategoryId: 'thousands',
        ),
        SorterItem(
          text: '14,288 (Mondulkiri area in km)',
          hint: 'Activity 4: Total area of Mondulkiri province.',
          correctCategoryId: 'thousands',
        ),
        SorterItem(
          text: '273,939 (two hundred seventy-three thousand...)',
          hint: 'Activity 5A #1: Six-digit number in the thousands.',
          correctCategoryId: 'thousands',
        ),
        SorterItem(
          text: '1,200,701 (one million two hundred thousand...)',
          hint: 'Activity 5A #5: Biggest number in Activity 5A.',
          correctCategoryId: 'millions',
        ),
        SorterItem(
          text: '120,000,000 (one hundred and twenty million)',
          hint: 'Activity 3 #3: Nine-digit number in the millions.',
          correctCategoryId: 'millions',
        ),
      ],
    ),
    'game_13a_2': const QuizDetectiveGameSpec(
      title: 'Cambodia & Big Numbers Detective',
      subtitle: 'Unit 13A • Activities 2, 3, 4 & 5',
      instructions:
          'Match numbers with words and test your knowledge of the Activity 4 Cambodia reading text!',
      completionTitle: 'Cambodia Facts Champion!',
      completionSubtitle:
          'You mastered all 10 number and Cambodia fact questions!',
      items: [
        QuizDetectiveItem(
          clueText: 'Activity 3 #1 (Page 70)',
          question: 'How do you write 560 in words?',
          choices: [
            'five hundred and sixty',
            'five thousand and sixty',
            'fifty-six hundred',
            'four hundred and thirty-nine',
          ],
          correctIndex: 0,
          explanation: 'Activity 3 #1 matches 560 to "a. five hundred and sixty".',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3 #3 (Page 70)',
          question: 'Which number is "one hundred and twenty million"?',
          choices: ['120,000,000', '12,000,000', '120,000', '1,200,701'],
          correctIndex: 0,
          explanation: 'Activity 3 #3 matches 120,000,000 to "e. one hundred and twenty million".',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4 Reading (Page 70)',
          question: 'Which three countries surround Cambodia?',
          choices: [
            'Thailand, Laos, Vietnam',
            'Thailand, Myanmar, Malaysia',
            'Laos, China, Japan',
            'Vietnam, Indonesia, Philippines',
          ],
          correctIndex: 0,
          explanation: 'Activity 4: "Cambodia is a country that is surrounded by three other countries – Thailand, Laos, Vietnam."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4 Reading (Page 70)',
          question: 'Under a constitutional monarchy in Cambodia, who is the head of state?',
          choices: [
            'the King',
            'the Mayor',
            'the Governor',
            'the Police Chief',
          ],
          correctIndex: 0,
          explanation: 'Activity 4: "This means the King is the head of state, and the Prime Minister is the head of the government."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4 Reading (Page 70)',
          question: 'How many representatives does Cambodia\'s National Assembly consist of?',
          choices: ['120', '25', '95', '400'],
          correctIndex: 0,
          explanation: 'Activity 4: "Its National Assembly consists of 120 representatives."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4 Reading (Page 70)',
          question: 'Which is the biggest province in Cambodia, with a total area of 14,288 km?',
          choices: ['Mondulkiri', 'Kep', 'Kampot', 'Takeo'],
          correctIndex: 0,
          explanation: 'Activity 4: "The biggest province in Cambodia is Mondulkiri with a total area of 14, 288 kilometres."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2C Listening #2 & #3 (Page 69)',
          question: 'How many provinces are in Cambodia, and how big is the smallest province, Kep?',
          choices: [
            '25 provinces; Kep is 336 km²',
            '120 provinces; Kep is 4,000 km²',
            '48 provinces; Kep is 2,800 km²',
            '12 provinces; Kep is 560 km²',
          ],
          correctIndex: 0,
          explanation: 'Activity 2C Listening: Cambodia has 25 provinces; Mondulkiri is the largest and Kep is the smallest at 336 km².',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4 Reading (Page 70)',
          question: 'According to the text, one US dollar is about how many Khmer riels?',
          choices: ['4,000 Khmer riels', '120 Khmer riels', '560 Khmer riels', '10,000 Khmer riels'],
          correctIndex: 0,
          explanation: 'Activity 4: "One US dollar is about 4000 Khmer riels."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2C Example (Page 69)',
          question: 'How big is the Tonle Sap lake in the wet season?',
          choices: ['10,000 km²', '300 km²', '5,948 km²', '25 km²'],
          correctIndex: 0,
          explanation: 'Activity 2C Example: "How big is the Tonle Sap lake in the wet season? 10,000 km²"',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 5B (Page 70)',
          question: 'Which order arranges the Activity 5A numbers from smallest to biggest?',
          choices: [
            '591 -> 2,500 -> 273,939 -> 632,127 -> 1,200,701',
            '2,500 -> 591 -> 632,127 -> 273,939 -> 1,200,701',
            '1,200,701 -> 632,127 -> 273,939 -> 2,500 -> 591',
            '591 -> 273,939 -> 2,500 -> 1,200,701 -> 632,127',
          ],
          correctIndex: 0,
          explanation: 'Activity 5B: 591 is smallest and 1,200,701 is biggest.',
        ),
      ],
    ),
    'game_13a_3': const SentenceBuilderGameSpec(
      title: 'Grammar Extension',
      subtitle: 'Unit 13A • Large Numbers & Country Facts',
      instructions:
          'Arrange the tiles or fix the sentence to write accurate numbers and country facts!',
      completionTitle: 'Grammar Extension Complete!',
      completionSubtitle:
          'You mastered all 8 number and country sentences for Unit 13A!',
      items: [
        SentenceBuilderItem(
          prompt: '1. Island geography fact about Japan:',
          wordTiles: ['Japan', 'consists', 'of', 'four', 'main', 'islands', 'and', 'many', 'smaller', 'ones.'],
          answerSentence: 'Japan consists of four main islands and many smaller ones.',
          explanation: 'Singular "Japan" takes "consists of".',
        ),
        SentenceBuilderItem(
          prompt: '2. Population fact using "There are" and millions:',
          wordTiles: ['There', 'are', 'over', 'eight', 'million', 'people', 'living', 'in', 'Bangkok.'],
          answerSentence: 'There are over eight million people living in Bangkok.',
          explanation: 'Use "There are" with plural "people", and keep "million" singular after a number.',
        ),
        SentenceBuilderItem(
          prompt: '3. Climate fact about Singapore:',
          wordTiles: ['Singapore', 'lies', 'near', 'the', 'equator', 'and', 'stays', 'warm', 'all', 'year.'],
          answerSentence: 'Singapore lies near the equator and stays warm all year.',
          explanation: 'Singular country subject takes -s verbs ("lies", "stays").',
        ),
        SentenceBuilderItem(
          prompt: '4. Daily bridge traffic with thousands:',
          wordTiles: ['Four', 'thousand', 'three', 'hundred', 'cars', 'cross', 'the', 'bridge', 'daily.'],
          answerSentence: 'Four thousand three hundred cars cross the bridge daily.',
          explanation: 'Exact numbers like "Four thousand three hundred" do not add plural -s.',
        ),
        SentenceBuilderItem(
          prompt: '5. Coastline fact about Vietnam:',
          wordTiles: ['Vietnam', 'borders', 'the', 'sea', 'along', 'its', 'long', 'eastern', 'coast.'],
          answerSentence: 'Vietnam borders the sea along its long eastern coast.',
          explanation: 'Present simple "borders" states a geographical fact.',
        ),
        SentenceBuilderItem(
          prompt: '6. Choose the correct way to write the number 6,409 in words:',
          choiceOptions: [
            'six thousand four hundred and nine',
            'six thousands four hundreds and nine',
            'sixty-four hundred and nine',
            'six million four hundred and nine',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'six thousand four hundred and nine',
          explanation: 'Keep "thousand" and "hundred" singular and add "and" before the tens/ones.',
        ),
        SentenceBuilderItem(
          prompt: '7. Fix the mistake: "There is more than seventy million people in Thailand."',
          choiceOptions: [
            'There are more than seventy million people in Thailand.',
            'There are more than seventy millions people in Thailand.',
            'There has more than seventy million people in Thailand.',
            'There is more than seventy millions peoples in Thailand.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'There are more than seventy million people in Thailand.',
          explanation: 'Plural "seventy million people" requires "There are" (and singular "million").',
        ),
        SentenceBuilderItem(
          prompt: '8. Choose the grammatically correct country fact:',
          choiceOptions: [
            'Laos has no ocean coast and shares borders with five countries.',
            'Laos have no ocean coast and share borders with five countries.',
            'Laos is having no ocean coast and sharing borders with five countries.',
            'Laos has no ocean coast and sharing borders with five countries.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'Laos has no ocean coast and shares borders with five countries.',
          explanation: '"Laos" is a singular country name (not plural), so it takes "has" and "shares".',
        ),
      ],
    ),
    'game_13a_4': const WordScrambleGameSpec(
      title: 'Vocabulary Extension',
      subtitle: 'Unit 13A • Geography, Borders & Nations',
      instructions:
          'Unscramble 8 fresh words about countries, cities, and large numbers!',
      completionTitle: 'Vocabulary Extension Complete!',
      completionSubtitle:
          'You unscrambled all 8 country and number words for Unit 13A!',
      items: [
        WordScrambleItem(
          targetWord: 'capital',
          clue: 'The main city of a country where the national government works, like Phnom Penh.',
          meaning: 'Chief government city',
          imageAsset: 'assets/starter_images/u13a_1.jpg',
          iconName: 'map',
          hint: '7 letters: c _ p _ t _ l',
        ),
        WordScrambleItem(
          targetWord: 'border',
          clue: 'The dividing line where one country meets a neighbouring country.',
          meaning: 'Boundary between countries',
          imageAsset: 'assets/starter_images/u13a_1.jpg',
          iconName: 'map',
          hint: '6 letters: b _ r _ e r',
        ),
        WordScrambleItem(
          targetWord: 'currency',
          clue: 'The official money used in a country, such as the Khmer riel or US dollar.',
          meaning: 'System of money',
          imageAsset: 'assets/starter_images/u13a_2.jpg',
          iconName: 'star',
          hint: '8 letters: c _ r _ e _ c y',
        ),
        WordScrambleItem(
          targetWord: 'republic',
          clue: 'A country governed by elected leaders and a president rather than a king.',
          meaning: 'State with an elected president',
          imageAsset: 'assets/starter_images/u13a_1.jpg',
          iconName: 'globe',
          hint: '8 letters: r _ p _ b _ i c',
        ),
        WordScrambleItem(
          targetWord: 'citizen',
          clue: 'A person who legally belongs to a country and has rights there.',
          meaning: 'Legal member of a nation',
          imageAsset: 'assets/starter_images/unit13a_cover.jpg',
          iconName: 'person',
          hint: '7 letters: c _ t _ z _ n',
        ),
        WordScrambleItem(
          targetWord: 'region',
          clue: 'A large area or part of a country or continent.',
          meaning: 'Geographical area',
          imageAsset: 'assets/starter_images/u13a_1.jpg',
          iconName: 'globe',
          hint: '6 letters: r _ g _ o n',
        ),
        WordScrambleItem(
          targetWord: 'billion',
          clue: 'The huge number equal to one thousand million (1,000,000,000).',
          meaning: '1,000,000,000',
          imageAsset: 'assets/starter_images/u13a_2.jpg',
          iconName: 'school',
          hint: '7 letters: b _ l _ i _ n',
        ),
        WordScrambleItem(
          targetWord: 'district',
          clue: 'An administrative area inside a province or city.',
          meaning: 'Local division of a province',
          imageAsset: 'assets/starter_images/u13a_1.jpg',
          iconName: 'map',
          hint: '8 letters: d _ s _ r _ c t',
        ),
      ],
    ),

    // =========================================================================
    // UNIT 13B DATA-DRIVEN GAME SPECS (Games 1–4)
    // =========================================================================
    'game_13b_1': const SorterGameSpec(
      title: 'Present Simple Facts Sorter',
      subtitle: 'Unit 13B • Activities 3 & 4A (Page 73)',
      instructions:
          'Sort each Earth fact by whether its subject takes a Singular verb (-s / is / has) or a Plural verb (base verb / are / have)!',
      completionTitle: 'Present Simple Facts Master!',
      completionSubtitle:
          'You sorted all 10 Earth facts by subject-verb agreement!',
      categories: [
        SorterCategory(
          id: 'singular',
          label: 'Singular (-s / is / has)',
          colorHex: '#2563EB',
          iconName: 'person',
        ),
        SorterCategory(
          id: 'plural',
          label: 'Plural (base / are / have)',
          colorHex: '#059669',
          iconName: 'globe',
        ),
      ],
      items: [
        SorterItem(
          text: 'The Earth goes around the sun.',
          hint: '"The Earth" is singular -> verb + -es (goes).',
          correctCategoryId: 'singular',
        ),
        SorterItem(
          text: 'The world\'s largest ocean has a deep and dark secret.',
          hint: 'Activity 3 #1: "ocean" is singular -> has.',
          correctCategoryId: 'singular',
        ),
        SorterItem(
          text: 'The Pando tree is about 80,000 years old.',
          hint: 'Activity 4A #3: "It" is singular -> is.',
          correctCategoryId: 'singular',
        ),
        SorterItem(
          text: 'The Nile runs through 11 countries in Africa.',
          hint: 'Activity 4A #5: "The Nile" is singular -> runs.',
          correctCategoryId: 'singular',
        ),
        SorterItem(
          text: 'Mount Everest is 8,848 metres high.',
          hint: 'Activity 2A: Singular mountain -> is.',
          correctCategoryId: 'singular',
        ),
        SorterItem(
          text: 'The other stars are much further away.',
          hint: 'Activity 3 #2: "stars" is plural -> are.',
          correctCategoryId: 'plural',
        ),
        SorterItem(
          text: 'Scientists believe the Earth is 4.5 billion years old.',
          hint: 'Activity 4A #1: "Scientists" is plural -> believe.',
          correctCategoryId: 'plural',
        ),
        SorterItem(
          text: 'More than 1 billion people speak Mandarin Chinese.',
          hint: 'Activity 4A #2: "people" is plural -> speak (fact!).',
          correctCategoryId: 'plural',
        ),
        SorterItem(
          text: '90% of earthquakes occur along the ring of fire.',
          hint: 'Activity 2A: "earthquakes" is plural -> occur.',
          correctCategoryId: 'plural',
        ),
        SorterItem(
          text: 'Plants make oxygen.',
          hint: 'Activity 5 hidden message: "Plants" is plural -> make.',
          correctCategoryId: 'plural',
        ),
      ],
    ),
    'game_13b_2': const QuizDetectiveGameSpec(
      title: 'The World We Live In Detective',
      subtitle: 'Unit 13B • Activities 1, 2 & 5 (Pages 72–74)',
      instructions:
          'Complete "The world we live in" reading gaps, match statistics, and decode the Activity 5 message!',
      completionTitle: 'World Facts Detective!',
      completionSubtitle:
          'You solved all 10 Unit 13B geography and science clues!',
      items: [
        QuizDetectiveItem(
          clueText: 'Activity 2A #1: Water everywhere? (Page 72)',
          question: 'Only 2.5% of Earth\'s water is fresh water and a lot of it is trapped in _______ and snowfields.',
          choices: ['glaciers', 'volcanoes', 'earthquakes', 'mountains'],
          correctIndex: 0,
          explanation: 'Activity 2A #1: Fresh water is trapped in glaciers and snowfields.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2A #2: The highest mountain (Page 72)',
          question: 'The highest _______ in the world is Mount Everest – it\'s 8,848 metres.',
          choices: ['mountain', 'ocean', 'glacier', 'volcano'],
          correctIndex: 0,
          explanation: 'Activity 2A #2: Mount Everest is the highest mountain in the world.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2A #3: The ring of fire (Page 72)',
          question: 'The world\'s largest _______, the Pacific, covers 1/3 of the Earth\'s surface.',
          choices: ['ocean', 'mountain', 'glacier', 'earthquake'],
          correctIndex: 0,
          explanation: 'Activity 2A #3: The Pacific is the world\'s largest ocean.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2A #4 & #5: The ring of fire (Page 72)',
          question: 'The ring of fire has more than 450 _______ and 90% of _______ occur along its path.',
          choices: [
            'volcanoes / earthquakes',
            'glaciers / mountains',
            'oceans / stars',
            'trees / rivers',
          ],
          correctIndex: 0,
          explanation: 'Activity 2A #4–5: more than 450 volcanoes and 90% of earthquakes.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2B #1 (Page 73)',
          question: 'What does 70% refer to in the text?',
          choices: [
            'the percentage of water on Earth',
            'the distance to the sun',
            'how high Mount Everest is',
            'the number of volcanoes',
          ],
          correctIndex: 0,
          explanation: 'Activity 2B (1–f): 70% = the percentage of water on Earth.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2B #4 (Page 73)',
          question: 'What does "about 150 million kilometres" refer to?',
          choices: [
            'the distance between the Earth and the sun',
            'the length of the Nile river',
            'how much of Earth the Pacific covers',
            'the age of the Pando tree',
          ],
          correctIndex: 0,
          explanation: 'Activity 2B (4–e): The sun is about 150 million kilometres away.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2A: A star like no other (Page 72)',
          question: 'Why doesn\'t the sun twinkle at night like other stars?',
          choices: [
            'Because it is the closest star to us',
            'Because it is smaller than Earth',
            'Because it is made of fresh water',
            'Because it sits in the Pacific Ocean',
          ],
          correctIndex: 0,
          explanation: 'Activity 2A: The sun doesn\'t twinkle like distant stars because it is the closest star to us.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2A: The highest mountain (Page 72)',
          question: 'Which two places is Mount Everest between?',
          choices: [
            'Tibet and Nepal',
            'Japan and Indonesia',
            'Cambodia and Laos',
            'Thailand and Vietnam',
          ],
          correctIndex: 0,
          explanation: 'Activity 2A: "Mount Everest is between Tibet and Nepal."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3 Look Box (Page 73)',
          question: 'When do we use the present simple tense in Unit 13B?',
          choices: [
            'To talk about facts or things that are always true',
            'Only to give emergency commands',
            'Only to talk about yesterday\'s weather',
            'To make polite requests with "can"',
          ],
          correctIndex: 0,
          explanation: 'Activity 3 Look Box: "We use the present simple tense to talk about facts or things that are always true."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 5 Hidden Code (Page 74)',
          question: 'Decode 790-521-101-631-830-800  676-101-590-280  639-966-937-400-280-631 using the table on Page 74:',
          choices: [
            'Plants make oxygen',
            'Oceans make glaciers',
            'Earth has volcanoes',
            'Stars shine bright',
          ],
          correctIndex: 0,
          explanation: 'Activity 5 code: 790=P, 521=L, 101=A, 631=N, 830=T, 800=S; 676=M, 101=A, 590=K, 280=E; 639=O, 966=X, 937=Y, 400=G, 280=E, 631=N -> Plants make oxygen.',
        ),
      ],
    ),
    'game_13b_3': const SentenceBuilderGameSpec(
      title: 'Grammar Extension',
      subtitle: 'Unit 13B • Present Simple for Science Facts',
      instructions:
          'Put the word tiles in order or fix the verb mistake to state true scientific facts!',
      completionTitle: 'Grammar Extension Complete!',
      completionSubtitle:
          'You mastered all 8 present simple science facts for Unit 13B!',
      items: [
        SentenceBuilderItem(
          prompt: '1. Water temperature fact:',
          wordTiles: ['Water', 'freezes', 'at', 'zero', 'degrees', 'and', 'boils', 'at', 'one', 'hundred.'],
          answerSentence: 'Water freezes at zero degrees and boils at one hundred.',
          explanation: 'Uncountable singular "Water" takes -s verbs ("freezes", "boils").',
        ),
        SentenceBuilderItem(
          prompt: '2. Fact about the moon\'s orbit:',
          wordTiles: ['The', 'moon', 'travels', 'around', 'Earth', 'in', 'twenty-eight', 'days.'],
          answerSentence: 'The moon travels around Earth in twenty-eight days.',
          explanation: 'Singular "The moon" takes "travels".',
        ),
        SentenceBuilderItem(
          prompt: '3. Weather science fact about warm air:',
          wordTiles: ['Warm', 'air', 'rises', 'above', 'cool', 'air', 'on', 'sunny', 'days.'],
          answerSentence: 'Warm air rises above cool air on sunny days.',
          explanation: 'Uncountable "Warm air" takes singular "rises".',
        ),
        SentenceBuilderItem(
          prompt: '4. Biology fact about green leaves:',
          wordTiles: ['Green', 'leaves', 'use', 'sunlight', 'and', 'water', 'to', 'make', 'food.'],
          answerSentence: 'Green leaves use sunlight and water to make food.',
          explanation: 'Plural "Green leaves" takes the base verb "use".',
        ),
        SentenceBuilderItem(
          prompt: '5. Fact about sound and light during a storm:',
          wordTiles: ['Light', 'travels', 'much', 'faster', 'than', 'sound', 'in', 'the', 'air.'],
          answerSentence: 'Light travels much faster than sound in the air.',
          explanation: 'Singular "Light" takes "travels".',
        ),
        SentenceBuilderItem(
          prompt: '6. Fix the mistake: "A camel store fat in its hump for long desert trips."',
          choiceOptions: [
            'A camel stores fat in its hump for long desert trips.',
            'A camel storing fat in its hump for long desert trips.',
            'A camel are store fat in its hump for long desert trips.',
            'A camel stored fat in its hump yesterday only.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'A camel stores fat in its hump for long desert trips.',
          explanation: 'Singular "A camel" requires third-person singular "-s" ("stores").',
        ),
        SentenceBuilderItem(
          prompt: '7. Fix the mistake: "Why does penguins swim so well in icy water?"',
          choiceOptions: [
            'Why do penguins swim so well in icy water?',
            'Why does penguins swims so well in icy water?',
            'Why are penguins swim so well in icy water?',
            'Why do penguins swimming so well in icy water?',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'Why do penguins swim so well in icy water?',
          explanation: 'Plural "penguins" takes auxiliary "do" + base verb "swim".',
        ),
        SentenceBuilderItem(
          prompt: '8. Choose the grammatically correct negative science fact:',
          choiceOptions: [
            'Sound does not travel through empty space.',
            'Sound do not travel through empty space.',
            'Sound does not travels through empty space.',
            'Sound is not travel through empty space.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'Sound does not travel through empty space.',
          explanation: 'Singular "Sound" uses "does not" + base verb "travel".',
        ),
      ],
    ),
    'game_13b_4': const WordScrambleGameSpec(
      title: 'Vocabulary Extension',
      subtitle: 'Unit 13B • Planet Earth & Space',
      instructions:
          'Unscramble 8 fresh Earth and space science words!',
      completionTitle: 'Vocabulary Extension Complete!',
      completionSubtitle:
          'You unscrambled all 8 Earth and space words for Unit 13B!',
      items: [
        WordScrambleItem(
          targetWord: 'planet',
          clue: 'Large round world in space, like Earth or Mars, that moves around the sun.',
          meaning: 'World orbiting a star',
          imageAsset: 'assets/starter_images/unit13b_cover.jpg',
          iconName: 'globe',
          hint: '6 letters: p _ a _ e t',
        ),
        WordScrambleItem(
          targetWord: 'gravity',
          clue: 'Invisible force that pulls objects toward the ground and keeps us on Earth.',
          meaning: 'Earth\'s pulling force',
          imageAsset: 'assets/starter_images/u13b_2.jpg',
          iconName: 'globe',
          hint: '7 letters: g _ a _ i _ y',
        ),
        WordScrambleItem(
          targetWord: 'equator',
          clue: 'Imaginary line drawn around the middle of the Earth where the climate is hot.',
          meaning: 'Line around Earth\'s middle',
          imageAsset: 'assets/starter_images/unit13b_cover.jpg',
          iconName: 'map',
          hint: '7 letters: e _ u _ t _ r',
        ),
        WordScrambleItem(
          targetWord: 'surface',
          clue: 'The outside top layer of the Earth or the ocean.',
          meaning: 'Outer layer',
          imageAsset: 'assets/starter_images/u13b_1.jpg',
          iconName: 'globe',
          hint: '7 letters: s _ r _ a _ e',
        ),
        WordScrambleItem(
          targetWord: 'orbit',
          clue: 'The curved path that the Earth follows as it goes around the sun.',
          meaning: 'Curved path in space',
          imageAsset: 'assets/starter_images/u13b_2.jpg',
          iconName: 'star',
          hint: '5 letters: o _ b _ t',
        ),
        WordScrambleItem(
          targetWord: 'crater',
          clue: 'Round bowl-shaped opening at the top of a volcano or on the moon.',
          meaning: 'Volcanic or lunar hollow',
          imageAsset: 'assets/starter_images/u13b_1.jpg',
          iconName: 'warning',
          hint: '6 letters: c _ a _ e r',
        ),
        WordScrambleItem(
          targetWord: 'mineral',
          clue: 'Natural solid material found inside rocks and mountain soil.',
          meaning: 'Natural rock substance',
          imageAsset: 'assets/starter_images/u13b_1.jpg',
          iconName: 'star',
          hint: '7 letters: m _ n _ r _ l',
        ),
        WordScrambleItem(
          targetWord: 'horizon',
          clue: 'The distant line where the ocean or flat land appears to meet the sky.',
          meaning: 'Where sky meets land/sea',
          imageAsset: 'assets/starter_images/u13b_2.jpg',
          iconName: 'map',
          hint: '7 letters: h _ r _ z _ n',
        ),
      ],
    ),
  },
  readAlongPassages: [
    // Unit 11A Read-Along
    ReadAlongPassageModel(
      id: 'read_11a_fire_drill',
      unitId: '11A',
      title: 'Unit 11A Reading 1: Fire Drill Instructions (Pages 59–60)',
      characterName: 'Fire Safety Drill',
      passageText:
          'Stay calm! It is very important to take the alarm seriously. '
          'Leave the building immediately! When you hear the alarm, walk to the emergency exit. '
          'Watch out for hot handles! Before opening any door, check for smoke and touch the handle or door first. '
          'Stay low on the floor and crawl! You will have more oxygen and a clearer view. '
          'Leave the lights on! When the firefighters arrive, it helps them see the room better. '
          'Close the door! It helps slow the fire down by stopping oxygen from moving round the building easily.',
      maxPoints: 10,
    ),
    ReadAlongPassageModel(
      id: 'read_11a_warnings',
      unitId: '11A',
      title: 'Unit 11A Reading 2: Move Away & Flood Warnings (Pages 60–61)',
      characterName: 'Emergency Guide',
      passageText:
          'Move away from the building! People might block the firefighters from doing their job. '
          'Wait for permission! You should not enter the building unless the firefighters say it is safe. '
          'We use imperative sentences to give out commands, instructions, or warnings. '
          'For example: Get out! Open the door! Run to higher ground! Contact the police officers! '
          'When a flood covers many roads near your house, leave to a safer area or stay on the second floor!',
      maxPoints: 10,
    ),
    // Unit 11B Read-Along
    ReadAlongPassageModel(
      id: 'read_11b_somnang',
      unitId: '11B',
      title: 'Unit 11B Reading 1: Somnang\'s Fire Drill Reminders (Pages 62–63)',
      characterName: 'Somnang',
      passageText:
          'Don\'t panic! Don\'t stay in the building. '
          'Don\'t walk across the room when it\'s full of smoke. '
          'Always leave the lights on, and don\'t ever open the door without checking. '
          'Always close the door after you exit to cut off the oxygen. '
          'Don\'t ever crowd in front of the building, and never re-enter without permission from the firefighters. '
          'Always stay close to the wall because it is easier for the firefighters to find you.',
      maxPoints: 10,
    ),
    ReadAlongPassageModel(
      id: 'read_11b_disasters',
      unitId: '11B',
      title: 'Unit 11B Reading 2: Natural Disaster Safety Warnings (Pages 63–64)',
      characterName: 'Safety Warnings',
      passageText:
          'Don\'t ever walk straight through fire. '
          'Don\'t waste water when there is a drought. '
          'Always remember to turn off your phone when there is lightning. '
          'Don\'t ever use water to put out an electrical fire. '
          'Always protect yourself from falling ash, and never go near the areas of an eruption. '
          'During a blizzard, stay indoors and dress warmly. Never drive over rocks after a landslide, and be cautious when driving!',
      maxPoints: 10,
    ),
    // Unit 12 Read-Along
    ReadAlongPassageModel(
      id: 'read_12_places',
      unitId: '12',
      title: 'Unit 12 Reading 1: Describing Natural Places (Page 66)',
      characterName: 'Geography Review',
      passageText:
          'The desert is the driest place in the world. There is a lot of sand and there are camels there. It very rarely rains. '
          'The ocean covers most of the world and consists of salty water. It is deeper than all the rivers and lakes. '
          'A mountain is much higher than a hill and is made of rock. The weather is much colder at the top than at the bottom. '
          'A forest is very green and has a lot of trees, plants, animals, and insects. '
          'A lake has a lot of water. It is wider than a river, but it is not as long or as salty as the ocean.',
      maxPoints: 10,
    ),
    ReadAlongPassageModel(
      id: 'read_12_aus_nz',
      unitId: '12',
      title: 'Unit 12 Reading 2: Australia, New Zealand & Life Cycles (Pages 67–68)',
      characterName: 'Review Reporter',
      passageText:
          'Australia is much drier than New Zealand. It rains much more in New Zealand than in Australia. '
          'New Zealand has much less desert than Australia. New Zealand has only 100 square kilometres of desert, but Australia has over a million square kilometres! '
          'Australia has 25 million people, a warm temperature, and no active volcanoes. '
          'New Zealand has 4.8 million people, 12 active volcanoes, and very often experiences earthquakes. '
          'Remember from our life cycle review: the larva stage of a butterfly has a special name. It is called a caterpillar!',
      maxPoints: 10,
    ),
    // Unit 13A Read-Along
    ReadAlongPassageModel(
      id: 'read_13a_cambodia',
      unitId: '13A',
      title: 'Unit 13A Reading 1: Facts About Cambodia (Page 70)',
      characterName: 'Cambodia Profile',
      passageText:
          'Cambodia is a country that is surrounded by three other countries: Thailand, Laos, and Vietnam. '
          'The government of Cambodia is set up under a constitutional monarchy. '
          'This means the King is the head of state, and the Prime Minister is the head of the government. '
          'Its National Assembly consists of 120 representatives. '
          'There are two seasons in Cambodia, the wet and dry season. The temperature can go as high as 40 degrees Celsius in the summer. '
          'The biggest province in Cambodia is Mondulkiri with a total area of 14,288 kilometres. '
          '95 percent of Cambodians are Buddhist. Cambodians use US dollars too. One US dollar is about 4,000 Khmer riels.',
      maxPoints: 10,
    ),
    ReadAlongPassageModel(
      id: 'read_13a_numbers',
      unitId: '13A',
      title: 'Unit 13A Reading 2: Saying Large Numbers (Pages 69–71)',
      characterName: 'Number Practice',
      passageText:
          'How big is the Tonle Sap lake? It grows to 10,000 square kilometres in the wet season and shrinks to 2,800 square kilometres in the dry season, with around 300 kinds of fish! '
          'Cambodia has 25 provinces, from Mondulkiri to Kep at 336 square kilometres, and its highest mountain in Kampong Speu rises 5,948 feet. '
          'Asia has 48 countries, and only 1 country has a building, Angkor Wat, on its flag! '
          'Let us practise saying large numbers aloud: seventy-three, four hundred and thirty-nine, five hundred and sixty, and five hundred and ninety-one. '
          'Two thousand five hundred, three thousand six hundred and twelve, and thirty-five thousand two hundred and fifty-six. '
          'Two hundred and seventy-three thousand nine hundred and thirty-nine, one million two hundred thousand seven hundred and one, and one hundred and twenty million!',
      maxPoints: 10,
    ),
    // Unit 13B Read-Along
    ReadAlongPassageModel(
      id: 'read_13b_world',
      unitId: '13B',
      title: 'Unit 13B Reading 1: The World We Live In (Page 72)',
      characterName: 'Earth Explorer',
      passageText:
          'The world we live in is fascinating! The Earth is 70 percent water, but we cannot drink most of it. '
          'Only 2.5 percent of it is fresh water and a lot of it is trapped in glaciers and snowfields. '
          'Do you know that the sun is a star? It does not twinkle at night just like other stars because it is the closest star to us, only about 150 million kilometres away. '
          'The highest mountain in the world is Mount Everest. It is 8,848 metres high and sits in the Himalayas between Tibet and Nepal. '
          'The world\'s largest ocean, the Pacific, covers one third of the Earth\'s surface. '
          'The ring of fire has more than 450 volcanoes, and 90 percent of earthquakes occur along its path.',
      maxPoints: 10,
    ),
    ReadAlongPassageModel(
      id: 'read_13b_facts',
      unitId: '13B',
      title: 'Unit 13B Reading 2: Amazing Earth Facts (Page 73)',
      characterName: 'Science Reporter',
      passageText:
          'We use the present simple tense to talk about facts or things that are always true. '
          'The Earth goes around the sun once every 365.25 days. '
          'Scientists believe the Earth is 4.5 billion years old. '
          'The most widely spoken language in the world is Mandarin Chinese, and more than 1 billion people speak it. '
          'The oldest tree in the world is the Pando. It is about 80,000 years old. '
          'Queen bees can lay up to 2,500 eggs per day, and the longest river, the Nile, runs through 11 countries in Africa.',
      maxPoints: 10,
    ),
  ],
  unitTests: [
    // =========================================================================
    // UNIT 11 — TEST 1
    // =========================================================================
    UnitTestModel(
      id: 'test_unit_11_1',
      unitId: '11',
      title: 'Unit 11 — Test 1',
      description:
          'Covers Unit 11A & 11B (Book Pages 59–64): Positive & negative imperative sentences (always, never, don\'t ever), fire drill steps & reasons, and natural disaster safety rules.',
      accessCode: '1101',
      grammarQuestions: [
        TestQuestionItem(
          id: 'u11_t1_g1',
          prompt: '1. When do we use imperative sentences? (Unit 11A Activity 3D Look Box)',
          options: [
            'To give commands, instructions, or warnings',
            'To describe habits in the past',
            'To compare two cities',
            'To ask about someone\'s birthday',
          ],
          correctAnswer: 'To give commands, instructions, or warnings',
          correctIndex: 0,
          explanation: 'Unit 11A Activity 3D Look Box: "We use imperative sentences to give out commands, instructions or warnings."',
        ),
        TestQuestionItem(
          id: 'u11_t1_g2',
          prompt: '2. Why don\'t imperative sentences need a subject? (Unit 11A Activity 3D)',
          options: [
            'Because we say them directly to someone near us',
            'Because they never have a verb',
            'Because they always end in a question mark',
            'Because they describe animals',
          ],
          correctAnswer: 'Because we say them directly to someone near us',
          correctIndex: 0,
          explanation: 'Unit 11A Activity 3D Look Box: Imperatives don\'t need a subject because we say them to people near us.',
        ),
        TestQuestionItem(
          id: 'u11_t1_g3',
          prompt: '3. _______ low on the floor and crawl! (Unit 11A Activity 3A)',
          options: ['Stay', 'Stays', 'Staying', 'Stayed'],
          correctAnswer: 'Stay',
          correctIndex: 0,
          explanation: 'Positive imperative sentences start with the base form of the verb ("Stay").',
        ),
        TestQuestionItem(
          id: 'u11_t1_g4',
          prompt: '4. Choose a similar imperative for "Shut the door!" (Unit 11A Activity 3D #1):',
          options: ['Close the door!', 'Break the door!', 'Closing the door!', 'Open the door!'],
          correctAnswer: 'Close the door!',
          correctIndex: 0,
          explanation: 'Unit 11A Activity 3D #1: "Shut the door" -> "Close the door".',
        ),
        TestQuestionItem(
          id: 'u11_t1_g5',
          prompt: '5. Choose a similar imperative for "Contact the police officers!" (Unit 11A Activity 3D #5):',
          options: [
            'Call the police officers!',
            'Hide from the police officers!',
            'Called the police officers!',
            'The police officers call!',
          ],
          correctAnswer: 'Call the police officers!',
          correctIndex: 0,
          explanation: 'Unit 11A Activity 3D #5: "Contact" can be replaced with "Call".',
        ),
        TestQuestionItem(
          id: 'u11_t1_g6',
          prompt: '6. Which positive imperative has a similar meaning to "Don\'t panic"? (Unit 11B Activity 2B)',
          options: ['Stay calm.', 'Leave quickly.', 'Never run.', 'Don\'t stay.'],
          correctAnswer: 'Stay calm.',
          correctIndex: 0,
          explanation: 'Unit 11B Activity 2B Note: "Don\'t panic" (negative) and "Stay calm" (positive) have similar meaning.',
        ),
        TestQuestionItem(
          id: 'u11_t1_g7',
          prompt: '7. _______ re-enter without permission from the firefighters. (Unit 11B Activity 2A #8)',
          options: ['Never', 'Always', 'Please', 'Must'],
          correctAnswer: 'Never',
          correctIndex: 0,
          explanation: 'Unit 11B Activity 2A #8: Never re-enter without permission.',
        ),
        TestQuestionItem(
          id: 'u11_t1_g8',
          prompt: '8. _______ ever use water to put out an electrical fire. (Unit 11B Activity 4 #4)',
          options: ['Don\'t', 'Always', 'Do', 'Never'],
          correctAnswer: 'Don\'t',
          correctIndex: 0,
          explanation: 'Unit 11B Activity 4 #4: "Don\'t ever use water to put out an electrical fire."',
        ),
        TestQuestionItem(
          id: 'u11_t1_g9',
          prompt: '9. Rearrange (Unit 11B Activity 4 #1): walk / through / don\'t / ever / fire. / straight',
          options: [
            'Don\'t ever walk straight through fire.',
            'Ever don\'t walk straight through fire.',
            'Walk don\'t ever straight through fire.',
            'Don\'t walk through ever straight fire.',
          ],
          correctAnswer: 'Don\'t ever walk straight through fire.',
          correctIndex: 0,
          explanation: 'Unit 11B Activity 4 #1: Don\'t + ever + base verb ("walk").',
        ),
        TestQuestionItem(
          id: 'u11_t1_g10',
          prompt: '10. Always stay close to the wall because it is easier for the firefighters _______ you. (Unit 11B Activity 4 #8)',
          options: ['to find', 'finding', 'found', 'finds'],
          correctAnswer: 'to find',
          correctIndex: 0,
          explanation: 'Unit 11B Activity 4 #8: "...easier for the firefighters to find you."',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'u11_t1_v1',
          prompt: '1. Unit 11A Activity 2 #1: Which word means "to move on your hands and knees"?',
          options: ['crawl', 'inhale', 'calm', 'command'],
          correctAnswer: 'crawl',
          correctIndex: 0,
          explanation: 'Unit 11A Activity 2 #1: crawl = to move on your hands and knees.',
        ),
        TestQuestionItem(
          id: 'u11_t1_v2',
          prompt: '2. Unit 11A Activity 2 #4: What does "inhale" mean?',
          options: ['to breathe in', 'to run outside', 'to lock a door', 'to turn on lights'],
          correctAnswer: 'to breathe in',
          correctIndex: 0,
          explanation: 'Unit 11A Activity 2 #4: inhale = to breathe in.',
        ),
        TestQuestionItem(
          id: 'u11_t1_v3',
          prompt: '3. Unit 11A Activity 2 #7: A practice to teach people what to do in case of fire is a _______.',
          options: ['fire drill', 'flood', 'tsunami', 'drought'],
          correctAnswer: 'fire drill',
          correctIndex: 0,
          explanation: 'Unit 11A Activity 2 #7: fire drill.',
        ),
        TestQuestionItem(
          id: 'u11_t1_v4',
          prompt: '4. Unit 11A Activity 2 #9: A safe way for people to escape in a dangerous situation is an _______.',
          options: ['emergency exit', 'hot handle', 'open fire', 'air pocket'],
          correctAnswer: 'emergency exit',
          correctIndex: 0,
          explanation: 'Unit 11A Activity 2 #9: emergency exit.',
        ),
        TestQuestionItem(
          id: 'u11_t1_v5',
          prompt: '5. Why should you close the door when leaving a burning building? (Unit 11A Activity 3B #4)',
          options: [
            'To slow the fire down by stopping oxygen from moving round',
            'To make the room darker for firefighters',
            'To lock everyone inside the building',
            'To make the handle hotter',
          ],
          correctAnswer: 'To slow the fire down by stopping oxygen from moving round',
          correctIndex: 0,
          explanation: 'Unit 11A Activity 3B #4: Closing the door stops oxygen from moving around easily.',
        ),
        TestQuestionItem(
          id: 'u11_t1_v6',
          prompt: '6. Which word describes a severe snowstorm with heavy snow and cold wind? (Unit 11B Activity 1A)',
          options: ['blizzard', 'hurricane', 'landslide', 'drought'],
          correctAnswer: 'blizzard',
          correctIndex: 0,
          explanation: 'Unit 11B Activity 1A: blizzard = severe snowstorm.',
        ),
        TestQuestionItem(
          id: 'u11_t1_v7',
          prompt: '7. Rocks and mud sliding down a hill onto a house is a _______. (Unit 11B Activity 1A)',
          options: ['landslide', 'thunderstorm', 'blizzard', 'volcano'],
          correctAnswer: 'landslide',
          correctIndex: 0,
          explanation: 'Unit 11B Activity 1A: landslide.',
        ),
        TestQuestionItem(
          id: 'u11_t1_v8',
          prompt: '8. When a volcano explodes with lava and falling ash, it is a _______. (Unit 11B Activity 1A)',
          options: ['volcanic eruption', 'electrical fire', 'blizzard', 'flood'],
          correctAnswer: 'volcanic eruption',
          correctIndex: 0,
          explanation: 'Unit 11B Activity 1A: volcanic eruption.',
        ),
        TestQuestionItem(
          id: 'u11_t1_v9',
          prompt: '9. During a thunderstorm, always remember to turn off your phone when there is _______. (Unit 11B Activity 4 #3)',
          options: ['lightning', 'ash', 'snow', 'drought'],
          correctAnswer: 'lightning',
          correctIndex: 0,
          explanation: 'Unit 11B Activity 4 #3: turn off your phone when there is lightning.',
        ),
        TestQuestionItem(
          id: 'u11_t1_v10',
          prompt: '10. During a volcanic eruption, you should always protect yourself from falling _______. (Unit 11B Activity 4 #5)',
          options: ['ash', 'water', 'leaves', 'snow'],
          correctAnswer: 'ash',
          correctIndex: 0,
          explanation: 'Unit 11B Activity 4 #5: Always protect yourself from falling ash.',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'u11_t1_p1',
          word: 'firefighter',
          phoneticHint: '4 syllables: FIRE-figh-ter',
          imagePaths: ['assets/starter_images/u11a_1.jpg'],
        ),
        VocabWord(
          id: 'u11_t1_p2',
          word: 'permission',
          phoneticHint: '3 syllables: per-MIS-sion',
          imagePaths: ['assets/starter_images/unit11a_cover.jpg'],
        ),
        VocabWord(
          id: 'u11_t1_p3',
          word: 'blizzard',
          phoneticHint: '2 syllables: BLIZ-zard',
          imagePaths: ['assets/starter_images/u11b_1.jpg'],
        ),
        VocabWord(
          id: 'u11_t1_p4',
          word: 'hurricane',
          phoneticHint: '3 syllables: HUR-ri-cane',
          imagePaths: ['assets/starter_images/u11b_1.jpg'],
        ),
        VocabWord(
          id: 'u11_t1_p5',
          word: 'thunderstorm',
          phoneticHint: '3 syllables: THUN-der-storm',
          imagePaths: ['assets/starter_images/unit11b_cover.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 11 — TEST 2
    // =========================================================================
    UnitTestModel(
      id: 'test_unit_11_2',
      unitId: '11',
      title: 'Unit 11 — Test 2',
      description:
          'Extension test for Unit 11: tests positive & negative imperatives (Always, Never, Don\'t ever, conditional clauses with before/when/unless) and emergency vocabulary in 100% fresh scenarios.',
      accessCode: '1102',
      grammarQuestions: [
        TestQuestionItem(
          id: 'u11_t2_g1',
          prompt: '1. Which imperative sentence is grammatically CORRECT for a science laboratory rule?',
          options: [
            'Always wear safety glasses and never touch hot glass with bare hands.',
            'You always wears safety glasses and never touching hot glass.',
            'Always wearing safety glasses and don\'t never touch hot glass.',
            'To wear safety glasses and never touches hot glass.',
          ],
          correctAnswer: 'Always wear safety glasses and never touch hot glass with bare hands.',
          correctIndex: 0,
          explanation: 'Both "Always wear" and "never touch" use the base form of the verb without a subject.',
        ),
        TestQuestionItem(
          id: 'u11_t2_g2',
          prompt: '2. Why is "Don\'t never open the window during a dust storm!" grammatically wrong?',
          options: [
            'Because "Don\'t" and "never" create a double negative; use "Never open..." or "Don\'t ever open..."',
            'Because imperative sentences must start with the subject "You"',
            'Because "open" should be in the past tense "opened"',
            'Because "Always" cannot be replaced by a negative word',
          ],
          correctAnswer: 'Because "Don\'t" and "never" create a double negative; use "Never open..." or "Don\'t ever open..."',
          correctIndex: 0,
          explanation: 'We say "Never open..." or "Don\'t ever open...", not "Don\'t never...".',
        ),
        TestQuestionItem(
          id: 'u11_t2_g3',
          prompt: '3. Complete the two-part emergency instruction: "_______ the main power switch first, and _______ the wet wires!"',
          options: [
            'Turn off / don\'t touch',
            'Turning off / not touching',
            'Turns off / doesn\'t touch',
            'Turned off / never touched',
          ],
          correctAnswer: 'Turn off / don\'t touch',
          correctIndex: 0,
          explanation: 'A positive imperative ("Turn off") paired with a negative imperative ("don\'t touch").',
        ),
        TestQuestionItem(
          id: 'u11_t2_g4',
          prompt: '4. Rewrite "Never swim alone at night!" using "ever" without changing the meaning:',
          options: [
            'Don\'t ever swim alone at night!',
            'Always ever swim alone at night!',
            'Ever don\'t swimming alone at night!',
            'Do ever swim alone at night!',
          ],
          correctAnswer: 'Don\'t ever swim alone at night!',
          correctIndex: 0,
          explanation: '"Never + base verb" has the same strong negative warning meaning as "Don\'t ever + base verb".',
        ),
        TestQuestionItem(
          id: 'u11_t2_g5',
          prompt: '5. Before you _______ any closed door in a smoky hallway, _______ the metal handle with the back of your hand.',
          options: [
            'open / check',
            'opening / checking',
            'opened / checked',
            'opens / checks',
          ],
          correctAnswer: 'open / check',
          correctIndex: 0,
          explanation: 'The time clause ("Before you open...") takes present simple, and the main clause ("check...") is an imperative.',
        ),
        TestQuestionItem(
          id: 'u11_t2_g6',
          prompt: '6. Which negative imperative has the closest meaning to the positive command "Stay indoors until the hurricane passes!"?',
          options: [
            'Don\'t go outdoors before the hurricane ends!',
            'Never stay inside your house during a hurricane!',
            'Don\'t ever close the windows when it rains!',
            'Always walk outside in strong hurricane winds!',
          ],
          correctAnswer: 'Don\'t go outdoors before the hurricane ends!',
          correctIndex: 0,
          explanation: '"Stay indoors..." and "Don\'t go outdoors..." give the same safety instruction.',
        ),
        TestQuestionItem(
          id: 'u11_t2_g7',
          prompt: '7. Choose the correct word order for an urgent flood warning:',
          options: [
            'Don\'t ever drive a car across a flooded bridge.',
            'Ever don\'t drive a car across a flooded bridge.',
            'Don\'t drive ever a car across a flooded bridge.',
            'Drive don\'t ever a car across a flooded bridge.',
          ],
          correctAnswer: 'Don\'t ever drive a car across a flooded bridge.',
          correctIndex: 0,
          explanation: 'Word order: Don\'t + ever + base verb ("drive").',
        ),
        TestQuestionItem(
          id: 'u11_t2_g8',
          prompt: '8. _______ cautious when walking down steep steps, and _______ your phone while going downstairs.',
          options: [
            'Be / never read',
            'Are / don\'t reading',
            'Being / never reads',
            'Been / not read',
          ],
          correctAnswer: 'Be / never read',
          correctIndex: 0,
          explanation: 'With adjectives like "cautious" or "calm", the imperative uses the base verb "Be" ("Be cautious").',
        ),
        TestQuestionItem(
          id: 'u11_t2_g9',
          prompt: '9. Which sentence is an imperative COMMAND rather than a statement of fact?',
          options: [
            'Cover your nose and mouth with a damp cloth!',
            'Smoke rises toward the ceiling in a burning room.',
            'The firefighters arrived at the school in five minutes.',
            'Water conducts electricity very easily.',
          ],
          correctAnswer: 'Cover your nose and mouth with a damp cloth!',
          correctIndex: 0,
          explanation: '"Cover your nose..." starts with a base verb and has no stated subject, making it an imperative command.',
        ),
        TestQuestionItem(
          id: 'u11_t2_g10',
          prompt: '10. Choose the best imperative response when a classmate says: "The toaster in the school kitchen just caught fire!"',
          options: [
            'Unplug it if safe, call the teacher, and don\'t throw water on it!',
            'Pour a bucket of water over the electric plug right now!',
            'Hide under the kitchen table and wait for lunch!',
            'Open all the windows so more oxygen feeds the flames!',
          ],
          correctAnswer: 'Unplug it if safe, call the teacher, and don\'t throw water on it!',
          correctIndex: 0,
          explanation: 'A toaster fire is an electrical fire—never put water on it.',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'u11_t2_v1',
          prompt: '1. Why do firefighters tell people to crawl low on their hands and knees when escaping a room filled with smoke?',
          options: [
            'Because toxic smoke rises, leaving cleaner air and more oxygen near the floor',
            'Because the floor is always warmer than the ceiling',
            'Because crawling makes more noise than running',
            'Because doors can only be unlocked from the floor',
          ],
          correctAnswer: 'Because toxic smoke rises, leaving cleaner air and more oxygen near the floor',
          correctIndex: 0,
          explanation: 'Hot smoke rises, so the air close to the floor has more oxygen and is safer to breathe instead of inhaling smoke.',
        ),
        TestQuestionItem(
          id: 'u11_t2_v2',
          prompt: '2. Why is it dangerous to use water on an electrical fire?',
          options: [
            'Because water conducts electricity and can give you a severe electric shock',
            'Because water turns into volcanic ash immediately',
            'Because electrical fires only happen during blizzards',
            'Because water freezes the wires',
          ],
          correctAnswer: 'Because water conducts electricity and can give you a severe electric shock',
          correctIndex: 0,
          explanation: 'Water conducts electricity, making an electrical fire much more dangerous.',
        ),
        TestQuestionItem(
          id: 'u11_t2_v3',
          prompt: '3. After three days of non-stop rain in the mountains, loose rocks and mud slid across the highway in a _______.',
          options: ['landslide', 'blizzard', 'drought', 'fire drill'],
          correctAnswer: 'landslide',
          correctIndex: 0,
          explanation: 'Heavy rain loosens mountain soil and rocks, causing a landslide.',
        ),
        TestQuestionItem(
          id: 'u11_t2_v4',
          prompt: '4. When a building fire alarm rings, why shouldn\'t crowds stand right in front of the entrance outside?',
          options: [
            'Because they might block the firefighters and fire trucks from doing their job',
            'Because the lights inside the building are turned off',
            'Because the firefighters need to ask students for permission',
            'Because snowstorms always follow a fire drill',
          ],
          correctAnswer: 'Because they might block the firefighters and fire trucks from doing their job',
          correctIndex: 0,
          explanation: 'Crowding in front of the building blocks emergency responders.',
        ),
        TestQuestionItem(
          id: 'u11_t2_v5',
          prompt: '5. If you see bright flashes of lightning and hear loud thunder while playing football in an open field, where should you go?',
          options: [
            'Go indoors immediately and stay away from tall isolated trees',
            'Stand outdoors under the tallest tree in the field',
            'Swim across the nearest lake until the storm stops',
            'Climb onto a metal roof to watch the clouds',
          ],
          correctAnswer: 'Go indoors immediately and stay away from tall isolated trees',
          correctIndex: 0,
          explanation: 'During a thunderstorm with lightning, going indoors is the safest choice.',
        ),
        TestQuestionItem(
          id: 'u11_t2_v6',
          prompt: '6. Nobody is allowed to go back inside the school after a fire alarm until the fire chief gives official _______.',
          options: ['permission', 'smoke', 'eruption', 'panic'],
          correctAnswer: 'permission',
          correctIndex: 0,
          explanation: 'Wait for official "permission" from the firefighters before re-entering.',
        ),
        TestQuestionItem(
          id: 'u11_t2_v7',
          prompt: '7. When grey volcanic ash falls from the sky after an eruption, what should residents do to avoid inhaling it?',
          options: [
            'Stay indoors, close windows, and wear a mask or cloth over the nose and mouth',
            'Run outdoors and breathe deeply without a mask',
            'Open all house doors and fans to blow ash inside',
            'Drive straight toward the crater of the volcano',
          ],
          correctAnswer: 'Stay indoors, close windows, and wear a mask or cloth over the nose and mouth',
          correctIndex: 0,
          explanation: 'Protecting your eyes, nose, and lungs prevents inhaling harmful volcanic ash.',
        ),
        TestQuestionItem(
          id: 'u11_t2_v8',
          prompt: '8. When ice and snow make winter roads slippery, drivers must be extra _______ and keep a safe distance.',
          options: ['cautious', 'noisy', 'careless', 'impatient'],
          correctAnswer: 'cautious',
          correctIndex: 0,
          explanation: '"Cautious" means very careful to avoid danger or accidents.',
        ),
        TestQuestionItem(
          id: 'u11_t2_v9',
          prompt: '9. Why do schools practise a fire drill several times a year even when there is no real fire?',
          options: [
            'So students stay calm and know the exact emergency exit route in a real emergency',
            'So firefighters can test how hot the classroom door handles are',
            'To waste electricity by leaving all the lights on',
            'To teach students how to start a campfire indoors',
          ],
          correctAnswer: 'So students stay calm and know the exact emergency exit route in a real emergency',
          correctIndex: 0,
          explanation: 'Fire drills train everyone to evacuate calmly and safely without panicking.',
        ),
        TestQuestionItem(
          id: 'u11_t2_v10',
          prompt: '10. Which green sign above a hallway door shows the safest way out of a cinema or hospital during an emergency?',
          options: ['Emergency Exit', 'No Parking', 'Wet Floor', 'Staff Only'],
          correctAnswer: 'Emergency Exit',
          correctIndex: 0,
          explanation: 'An "Emergency Exit" sign marks the safe escape route.',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'u11_t2_p1',
          word: 'emergency',
          phoneticHint: '4 syllables: e-MER-gen-cy',
          imagePaths: ['assets/starter_images/u11a_1.jpg'],
        ),
        VocabWord(
          id: 'u11_t2_p2',
          word: 'inhale',
          phoneticHint: '2 syllables: in-HALE',
          imagePaths: ['assets/starter_images/u11a_1.jpg'],
        ),
        VocabWord(
          id: 'u11_t2_p3',
          word: 'landslide',
          phoneticHint: '2 syllables: LAND-slide',
          imagePaths: ['assets/starter_images/u11b_1.jpg'],
        ),
        VocabWord(
          id: 'u11_t2_p4',
          word: 'cautious',
          phoneticHint: '2 syllables: CAU-tious',
          imagePaths: ['assets/starter_images/u11b_2.jpg'],
        ),
        VocabWord(
          id: 'u11_t2_p5',
          word: 'eruption',
          phoneticHint: '3 syllables: e-RUP-tion',
          imagePaths: ['assets/starter_images/u11b_1.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 12 — TEST 1
    // =========================================================================
    UnitTestModel(
      id: 'test_unit_12_1',
      unitId: '12',
      title: 'Unit 12 — Test 1',
      description:
          'Covers Unit 12 (Book Pages 65–68): Comparatives, -ed/-ing adjectives, reported speech, animal & place descriptions, life cycles, and Australia vs. New Zealand comparison.',
      accessCode: '1201',
      grammarQuestions: [
        TestQuestionItem(
          id: 'u12_t1_g1',
          prompt: '1. I think that all the plastic in the ocean is really _______. (Unit 12 Activity 4 #1)',
          options: ['worrying', 'worried', 'worry', 'worries'],
          correctAnswer: 'worrying',
          correctIndex: 0,
          explanation: 'Activity 4 #1: Describes the problem ("the plastic"), so use -ing: worrying.',
        ),
        TestQuestionItem(
          id: 'u12_t1_g2',
          prompt: '2. I saw a TV programme about a man who made a forest. I felt so _______. (Unit 12 Activity 4 #2)',
          options: ['inspired', 'inspiring', 'inspire', 'inspires'],
          correctAnswer: 'inspired',
          correctIndex: 0,
          explanation: 'Activity 4 #2: Describes how the person felt ("I felt"), so use -ed: inspired.',
        ),
        TestQuestionItem(
          id: 'u12_t1_g3',
          prompt: '3. I\'m very _______ in the environment. (Unit 12 Activity 4 #3)',
          options: ['interested', 'interesting', 'interest', 'interests'],
          correctAnswer: 'interested',
          correctIndex: 0,
          explanation: 'Activity 4 #3: Describes the person\'s feeling ("I\'m very interested in...").',
        ),
        TestQuestionItem(
          id: 'u12_t1_g4',
          prompt: '4. My family never listens when I tell them to recycle. It\'s very _______. (Unit 12 Activity 4 #5)',
          options: ['frustrating', 'frustrated', 'frustrate', 'frustrates'],
          correctAnswer: 'frustrating',
          correctIndex: 0,
          explanation: 'Activity 4 #5: Describes the situation ("It\'s"), so use -ing: frustrating.',
        ),
        TestQuestionItem(
          id: 'u12_t1_g5',
          prompt: '5. Oh my goodness, I\'m so _______! I forgot her house was damaged in the flood. (Unit 12 Activity 4 #6)',
          options: ['embarrassed', 'embarrassing', 'embarrass', 'embarrasses'],
          correctAnswer: 'embarrassed',
          correctIndex: 0,
          explanation: 'Activity 4 #6: Describes how "I" feel, so use -ed: embarrassed.',
        ),
        TestQuestionItem(
          id: 'u12_t1_g6',
          prompt: '6. It\'s _______ adorable than a frog, and it\'s got long ears. (Unit 12 Activity 1B #2)',
          options: ['more', 'most', 'mucher', 'as'],
          correctAnswer: 'more',
          correctIndex: 0,
          explanation: 'Activity 1B #2: Long adjective "adorable" uses "more adorable than".',
        ),
        TestQuestionItem(
          id: 'u12_t1_g7',
          prompt: '7. A lake is _______ than a river, but it isn\'t as long. (Unit 12 Activity 2B)',
          options: ['wider', 'widest', 'more wide', 'wide'],
          correctAnswer: 'wider',
          correctIndex: 0,
          explanation: 'Activity 2B Example: "It\'s wider than a river but it isn\'t as long."',
        ),
        TestQuestionItem(
          id: 'u12_t1_g8',
          prompt: '8. Australia is much _______ than New Zealand. (Unit 12 Activity 6)',
          options: ['drier', 'driest', 'more dry', 'dry'],
          correctAnswer: 'drier',
          correctIndex: 0,
          explanation: 'Activity 6 Example: "Australia is much drier than New Zealand."',
        ),
        TestQuestionItem(
          id: 'u12_t1_g9',
          prompt: '9. Direct: "People only use them once." -> Reported: She said people only _______ them once. (Unit 12 Activity 5B)',
          options: ['used', 'use', 'using', 'uses'],
          correctAnswer: 'used',
          correctIndex: 0,
          explanation: 'Activity 5B Example: Present simple "use" shifts back to past simple "used".',
        ),
        TestQuestionItem(
          id: 'u12_t1_g10',
          prompt: '10. New Zealand has much _______ desert than Australia. (Unit 12 Activity 6)',
          options: ['less', 'fewer', 'smaller', 'driest'],
          correctAnswer: 'less',
          correctIndex: 0,
          explanation: 'Activity 6 Example: "New Zealand has much less desert than Australia."',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'u12_t1_v1',
          prompt: '1. Activity 1B #1: Not fluffy, smaller than a rabbit, eight legs, dangerous — what animal is it?',
          options: ['scorpion', 'rabbit', 'hippopotamus', 'panda'],
          correctAnswer: 'scorpion',
          correctIndex: 0,
          explanation: 'Activity 1B #1: "Is it a scorpion? Yes, it is!"',
        ),
        TestQuestionItem(
          id: 'u12_t1_v2',
          prompt: '2. Activity 1B #2: Fluffy, long ears, moves by jumping — what animal is it?',
          options: ['rabbit', 'crocodile', 'turtle', 'snake'],
          correctAnswer: 'rabbit',
          correctIndex: 0,
          explanation: 'Activity 1B #2: "Is it a rabbit? Yes, it is!"',
        ),
        TestQuestionItem(
          id: 'u12_t1_v3',
          prompt: '3. Activity 2A (a): Which place is the driest in the world, with sand and camels?',
          options: ['desert', 'ocean', 'mountain', 'forest'],
          correctAnswer: 'desert',
          correctIndex: 0,
          explanation: 'Activity 2A (a): desert.',
        ),
        TestQuestionItem(
          id: 'u12_t1_v4',
          prompt: '4. Activity 2A (b): Which place covers most of the world and consists of salty water?',
          options: ['ocean', 'desert', 'lake', 'waterfall'],
          correctAnswer: 'ocean',
          correctIndex: 0,
          explanation: 'Activity 2A (b): ocean.',
        ),
        TestQuestionItem(
          id: 'u12_t1_v5',
          prompt: '5. Activity 2A (c): Which place is much higher than a hill, made of rock, and often has snow at the top?',
          options: ['mountain', 'forest', 'river', 'desert'],
          correctAnswer: 'mountain',
          correctIndex: 0,
          explanation: 'Activity 2A (c): mountain.',
        ),
        TestQuestionItem(
          id: 'u12_t1_v6',
          prompt: '6. Activity 3B Note: What is the special name for the larva stage of a butterfly?',
          options: ['caterpillar', 'tadpole', 'froglet', 'beetle'],
          correctAnswer: 'caterpillar',
          correctIndex: 0,
          explanation: 'Activity 3B Note: "It\'s called a caterpillar."',
        ),
        TestQuestionItem(
          id: 'u12_t1_v7',
          prompt: '7. Activity 3A: Which animal life cycle includes eggs, tadpole, tadpole with legs, froglet, and adult?',
          options: ['frog', 'beetle', 'butterfly', 'scorpion'],
          correctAnswer: 'frog',
          correctIndex: 0,
          explanation: 'Activity 3A: Frog life cycle includes tadpole and froglet.',
        ),
        TestQuestionItem(
          id: 'u12_t1_v8',
          prompt: '8. Activity 5A Headline 2: A farmer found which African animal in a river in Cambodia?',
          options: ['hippopotamus', 'polar bear', 'cheetah', 'penguin'],
          correctAnswer: 'hippopotamus',
          correctIndex: 0,
          explanation: 'Activity 5A Headline 2: "Farmer finds hippopotamus in river in Cambodia."',
        ),
        TestQuestionItem(
          id: 'u12_t1_v9',
          prompt: '9. Activity 5A Headline 3: Where did local school children plant thousands of trees in one day?',
          options: ['Mundulkiri', 'Tokyo', 'Sydney', 'London'],
          correctAnswer: 'Mundulkiri',
          correctIndex: 0,
          explanation: 'Activity 5A Headline 3: "Tree-planting day in Mundulkiri!"',
        ),
        TestQuestionItem(
          id: 'u12_t1_v10',
          prompt: '10. Activity 6 Table: Which country has a population of 25 million and warm average temperature?',
          options: ['Australia', 'New Zealand', 'Japan', 'Cambodia'],
          correctAnswer: 'Australia',
          correctIndex: 0,
          explanation: 'Activity 6 Table: Australia has 25 million people and a warm average temperature.',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'u12_t1_p1',
          word: 'hippopotamus',
          phoneticHint: '5 syllables: hip-po-POT-a-mus',
          imagePaths: ['assets/starter_images/u12_1.jpg'],
        ),
        VocabWord(
          id: 'u12_t1_p2',
          word: 'caterpillar',
          phoneticHint: '4 syllables: CAT-er-pil-lar',
          imagePaths: ['assets/starter_images/u12_1.jpg'],
        ),
        VocabWord(
          id: 'u12_t1_p3',
          word: 'frustrating',
          phoneticHint: '3 syllables: FRUS-tra-ting',
          imagePaths: ['assets/starter_images/u12_2.jpg'],
        ),
        VocabWord(
          id: 'u12_t1_p4',
          word: 'embarrassed',
          phoneticHint: '3 syllables: em-BAR-rassed',
          imagePaths: ['assets/starter_images/u12_2.jpg'],
        ),
        VocabWord(
          id: 'u12_t1_p5',
          word: 'earthquake',
          phoneticHint: '2 syllables: EARTH-quake',
          imagePaths: ['assets/starter_images/unit12_cover.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 12 — TEST 2
    // =========================================================================
    UnitTestModel(
      id: 'test_unit_12_2',
      unitId: '12',
      title: 'Unit 12 — Test 2',
      description:
          'Extension test for Unit 12: reviews Units 7–11 grammar (comparatives, not as...as, less vs fewer, -ed/-ing adjectives, reported speech, imperatives) and wildlife/geography vocabulary in 100% fresh scenarios.',
      accessCode: '1202',
      grammarQuestions: [
        TestQuestionItem(
          id: 'u12_t2_g1',
          prompt: '1. Compare two habitats: "A tropical forest is _______ than a rocky desert, and it has _______ species of insects."',
          options: [
            'wetter / many more',
            'more wet / much less',
            'wettest / fewer',
            'as wet / more',
          ],
          correctAnswer: 'wetter / many more',
          correctIndex: 0,
          explanation: 'Short adjective "wet" becomes "wetter", and plural countable "species" takes "many more".',
        ),
        TestQuestionItem(
          id: 'u12_t2_g2',
          prompt: '2. Choose the sentence that means the exact same thing as: "A hill is lower than a mountain."',
          options: [
            'A hill is not as high as a mountain.',
            'A hill is much higher than a mountain.',
            'A mountain is not as high as a hill.',
            'A hill is the highest mountain.',
          ],
          correctAnswer: 'A hill is not as high as a mountain.',
          correctIndex: 0,
          explanation: '"not as high as" expresses the same comparison as "lower than".',
        ),
        TestQuestionItem(
          id: 'u12_t2_g3',
          prompt: '3. Why do we say "New Zealand has fewer active cities, but Australia has less rainwater"?',
          options: [
            'Because "cities" is countable plural (fewer) and "rainwater" is uncountable (less)',
            'Because "fewer" is only used with singular nouns',
            'Because "less" is the past tense of "fewer"',
            'Because "rainwater" is a plural noun',
          ],
          correctAnswer: 'Because "cities" is countable plural (fewer) and "rainwater" is uncountable (less)',
          correctIndex: 0,
          explanation: 'Use "fewer" with plural countable nouns and "less" with uncountable nouns.',
        ),
        TestQuestionItem(
          id: 'u12_t2_g4',
          prompt: '4. The documentary about baby sea turtles hatching on the sand was _______, and my little brother was completely _______.',
          options: [
            'fascinating / fascinated',
            'fascinated / fascinating',
            'fascinating / exhausting',
            'fascinated / worrying',
          ],
          correctAnswer: 'fascinating / fascinated',
          correctIndex: 0,
          explanation: 'The documentary (thing) was "fascinating" (-ing); my brother (person) was "fascinated" (-ed).',
        ),
        TestQuestionItem(
          id: 'u12_t2_g5',
          prompt: '5. Direct: "Bees and butterflies help our fruit trees to grow," the biologist said. -> Reported:',
          options: [
            'The biologist said that bees and butterflies helped their fruit trees to grow.',
            'The biologist said that bees and butterflies helps our fruit trees to grow.',
            'The biologist said that bees and butterflies helping their fruit trees to grow.',
            'The biologist told that bees and butterflies helped their fruit trees to grow.',
          ],
          correctAnswer: 'The biologist said that bees and butterflies helped their fruit trees to grow.',
          correctIndex: 0,
          explanation: '"help our" shifts back to "helped their" in reported speech.',
        ),
        TestQuestionItem(
          id: 'u12_t2_g6',
          prompt: '6. Direct: "I am really worried because the river is rising," the farmer told his wife. -> Reported:',
          options: [
            'The farmer told his wife that he was really worried because the river was rising.',
            'The farmer told his wife that I am really worried because the river is rising.',
            'The farmer said his wife that he was really worried because the river was rising.',
            'The farmer told his wife that he were really worried because the river were rising.',
          ],
          correctAnswer: 'The farmer told his wife that he was really worried because the river was rising.',
          correctIndex: 0,
          explanation: '"I am ... is rising" shifts back to "he was ... was rising".',
        ),
        TestQuestionItem(
          id: 'u12_t2_g7',
          prompt: '7. Complete the life-cycle sequence using sequencing words: "_______, the female frog lays eggs in water. _______, tiny tadpoles hatch and swim."',
          options: [
            'First / Next',
            'Finally / First',
            'Because / Unless',
            'Yet / Already',
          ],
          correctAnswer: 'First / Next',
          correctIndex: 0,
          explanation: '"First" introduces step 1 of a life cycle, and "Next" introduces the following stage.',
        ),
        TestQuestionItem(
          id: 'u12_t2_g8',
          prompt: '8. Which sentence combines a negative imperative and a reason accurately?',
          options: [
            'Never touch a wild scorpion because its tail sting is dangerous!',
            'Don\'t touching a wild scorpion because its tail sting is dangerous!',
            'Never touches a wild scorpion because its tail sting is dangerous!',
            'You never touch a wild scorpion because its tail sting was dangerous!',
          ],
          correctAnswer: 'Never touch a wild scorpion because its tail sting is dangerous!',
          correctIndex: 0,
          explanation: '"Never + base verb (touch)" forms a correct negative imperative.',
        ),
        TestQuestionItem(
          id: 'u12_t2_g9',
          prompt: '9. A cheetah is much _______ than a tortoise, and a polar bear is _______ than a gecko.',
          options: [
            'faster / heavier',
            'more fast / more heavy',
            'fastest / heaviest',
            'fast / heavy',
          ],
          correctAnswer: 'faster / heavier',
          correctIndex: 0,
          explanation: '"fast" -> "faster", and two-syllable "heavy" ending in -y -> "heavier".',
        ),
        TestQuestionItem(
          id: 'u12_t2_g10',
          prompt: '10. Choose the sentence that has NO grammar mistakes:',
          options: [
            'She said that she felt inspired after watching the students plant trees.',
            'She said that she felt inspiring after watching the students plant trees.',
            'She told that she felt inspired after watching the students plant trees.',
            'She said that she feels inspired yesterday after watching the students.',
          ],
          correctAnswer: 'She said that she felt inspired after watching the students plant trees.',
          correctIndex: 0,
          explanation: 'Reported speech ("said that she felt") + -ed feeling adjective ("inspired").',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'u12_t2_v1',
          prompt: '1. In the life cycle of a frog, what do we call the young stage after the tadpole grows legs and before it becomes an adult frog?',
          options: ['a froglet', 'a caterpillar', 'a pupa', 'a beetle'],
          correctAnswer: 'a froglet',
          correctIndex: 0,
          explanation: 'The frog life cycle goes: eggs -> tadpole -> tadpole with legs -> froglet -> adult frog.',
        ),
        TestQuestionItem(
          id: 'u12_t2_v2',
          prompt: '2. In the life cycle of a butterfly or beetle, what is the resting stage between the larva (caterpillar) and the adult insect?',
          options: ['pupa', 'tadpole', 'froglet', 'scorpion'],
          correctAnswer: 'pupa',
          correctIndex: 0,
          explanation: 'Insects like butterflies and beetles go through: egg -> larva -> pupa -> adult.',
        ),
        TestQuestionItem(
          id: 'u12_t2_v3',
          prompt: '3. Why are bees and butterflies so important for farmers and human food supplies?',
          options: [
            'They pollinate flowers and help food plants and fruit trees grow',
            'They eat plastic bags in the ocean',
            'They cause earthquakes along the Ring of Fire',
            'They live only in dry deserts with camels',
          ],
          correctAnswer: 'They pollinate flowers and help food plants and fruit trees grow',
          correctIndex: 0,
          explanation: 'As reviewed in Unit 12 Activity 5A (b), bees and butterflies help flowers and food plants grow.',
        ),
        TestQuestionItem(
          id: 'u12_t2_v4',
          prompt: '4. Which natural place is wider than a river, filled with fresh water surrounded by land, and great for swimming?',
          options: ['a lake', 'an ocean', 'a desert', 'a volcano'],
          correctAnswer: 'a lake',
          correctIndex: 0,
          explanation: 'A lake is wider than a river and does not have salty water like the ocean.',
        ),
        TestQuestionItem(
          id: 'u12_t2_v5',
          prompt: '5. Which adjective describes a soft, furry animal like a rabbit or a kitten?',
          options: ['fluffy', 'salty', 'rocky', 'collapsed'],
          correctAnswer: 'fluffy',
          correctIndex: 0,
          explanation: '"Fluffy" means covered in soft fur or feathers.',
        ),
        TestQuestionItem(
          id: 'u12_t2_v6',
          prompt: '6. A coastal country with 12 active _______ and frequent earthquakes must teach families emergency safety rules.',
          options: [
            'volcanoes',
            'deserts',
            'caterpillars',
            'rivers',
          ],
          correctAnswer: 'volcanoes',
          correctIndex: 0,
          explanation: 'Active volcanoes and earthquakes often occur together along tectonic zones.',
        ),
        TestQuestionItem(
          id: 'u12_t2_v7',
          prompt: '7. Why is the top of a high mountain much colder than the bottom, even in summer?',
          options: [
            'Because air temperature drops as altitude (height above sea level) increases',
            'Because oceans are on top of mountains',
            'Because camels live at the top of snowy mountains',
            'Because trees block all the snow at the bottom',
          ],
          correctAnswer: 'Because air temperature drops as altitude (height above sea level) increases',
          correctIndex: 0,
          explanation: 'High mountain peaks are cold and often snow-covered because high-altitude air is much colder.',
        ),
        TestQuestionItem(
          id: 'u12_t2_v8',
          prompt: '8. When shops give away millions of single-use plastic bags that people use only once, why do environmentalists feel worried?',
          options: [
            'Because those bags end up polluting rivers, oceans, and wildlife habitats',
            'Because plastic bags turn into trees in the forest',
            'Because reusable bags are illegal in supermarkets',
            'Because single-use bags save electricity during Earth Hour',
          ],
          correctAnswer: 'Because those bags end up polluting rivers, oceans, and wildlife habitats',
          correctIndex: 0,
          explanation: 'Single-use plastic bags create long-lasting water and land pollution.',
        ),
        TestQuestionItem(
          id: 'u12_t2_v9',
          prompt: '9. Which animal riddle describes a frog?',
          options: [
            'It starts life as a swimming tadpole, has smooth wet skin, and jumps with strong back legs.',
            'It has eight legs, a curved stinging tail, and lives in dry sand.',
            'It has soft white fur, long ears, and eats carrots in a garden.',
            'It is a giant African river mammal that weighs over a thousand kilograms.',
          ],
          correctAnswer: 'It starts life as a swimming tadpole, has smooth wet skin, and jumps with strong back legs.',
          correctIndex: 0,
          explanation: 'A frog develops from a tadpole and jumps with strong hind legs.',
        ),
        TestQuestionItem(
          id: 'u12_t2_v10',
          prompt: '10. After climbing to the rocky top of the mountain for six hours, the hikers felt tired, which means the climb was _______.',
          options: ['exhausting', 'exhausted', 'embarrassed', 'inspired'],
          correctAnswer: 'exhausting',
          correctIndex: 0,
          explanation: 'The climb caused their tiredness, so the climb was "exhausting" (-ing).',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'u12_t2_p1',
          word: 'scorpion',
          phoneticHint: '3 syllables: SCOR-pi-on',
          imagePaths: ['assets/starter_images/u12_1.jpg'],
        ),
        VocabWord(
          id: 'u12_t2_p2',
          word: 'tadpole',
          phoneticHint: '2 syllables: TAD-pole',
          imagePaths: ['assets/starter_images/u12_1.jpg'],
        ),
        VocabWord(
          id: 'u12_t2_p3',
          word: 'adorable',
          phoneticHint: '4 syllables: a-DOR-a-ble',
          imagePaths: ['assets/starter_images/u12_1.jpg'],
        ),
        VocabWord(
          id: 'u12_t2_p4',
          word: 'temperature',
          phoneticHint: '3–4 syllables: TEM-per-a-ture',
          imagePaths: ['assets/starter_images/u12_2.jpg'],
        ),
        VocabWord(
          id: 'u12_t2_p5',
          word: 'population',
          phoneticHint: '4 syllables: pop-u-LA-tion',
          imagePaths: ['assets/starter_images/unit12_cover.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 13 — TEST 1
    // =========================================================================
    UnitTestModel(
      id: 'test_unit_13_1',
      unitId: '13',
      title: 'Unit 13 — Test 1',
      description:
          'Covers Unit 13A & 13B (Book Pages 69–74): Reading and ordering large numbers up to millions, Cambodia facts, Earth features & statistics, and Present Simple for scientific facts.',
      accessCode: '1301',
      grammarQuestions: [
        TestQuestionItem(
          id: 'u13_t1_g1',
          prompt: '1. How do you write 3,612 in words? (Unit 13A Activity 3 Example)',
          options: [
            'three thousand six hundred and twelve',
            'thirty-six hundred and twelve',
            'three hundred and sixty-one two',
            'three million six hundred and twelve',
          ],
          correctAnswer: 'three thousand six hundred and twelve',
          correctIndex: 0,
          explanation: 'Unit 13A Activity 3 Example: 3,612 = three thousand six hundred and twelve.',
        ),
        TestQuestionItem(
          id: 'u13_t1_g2',
          prompt: '2. Which is the BIGGEST number in Unit 13A Activity 5A? (591, 2,500, 273,939, 632,127, 1,200,701)',
          options: ['1,200,701', '632,127', '273,939', '2,500'],
          correctAnswer: '1,200,701',
          correctIndex: 0,
          explanation: 'Unit 13A Activity 5B: 1,200,701 (one million two hundred thousand seven hundred and one) is largest.',
        ),
        TestQuestionItem(
          id: 'u13_t1_g3',
          prompt: '3. Its National Assembly _______ of 120 representatives. (Unit 13A Activity 4)',
          options: ['consists', 'consisting', 'are consist', 'consist'],
          correctAnswer: 'consists',
          correctIndex: 0,
          explanation: 'Unit 13A Activity 4: Singular "Its National Assembly" takes "consists of".',
        ),
        TestQuestionItem(
          id: 'u13_t1_g4',
          prompt: '4. Monika _______ 3 kilometres away, and Dara _______ 12 pencils. (Unit 13A Activity 1B)',
          options: ['lives / has', 'live / have', 'living / having', 'is live / are has'],
          correctAnswer: 'lives / has',
          correctIndex: 0,
          explanation: 'Unit 13A Activity 1B: "Dara has 12 pencils." / "Monika lives 3 kilometres away."',
        ),
        TestQuestionItem(
          id: 'u13_t1_g5',
          prompt: '5. Which pair of numbers can you write on the Unit 13A Activity 7 Bingo grid (multiples of 10 between 300 and 500)?',
          options: ['350 and 460', '290 and 510', '355 and 462', '120 and 600'],
          correctAnswer: '350 and 460',
          correctIndex: 0,
          explanation: 'Unit 13A Activity 7: Write numbers between 300–500 that are multiples of 10 only (e.g. 350, 460).',
        ),
        TestQuestionItem(
          id: 'u13_t1_g6',
          prompt: '6. Why do we use the present simple tense in Unit 13B? (Activity 3 Look Box)',
          options: [
            'To talk about facts or things that are always true',
            'To talk about finished events yesterday',
            'To give negative fire commands',
            'To describe future holiday plans',
          ],
          correctAnswer: 'To talk about facts or things that are always true',
          correctIndex: 0,
          explanation: 'Unit 13B Activity 3 Look Box: "We use the present simple tense to talk about facts or things that are always true."',
        ),
        TestQuestionItem(
          id: 'u13_t1_g7',
          prompt: '7. The Earth _______ around the sun once every 365.25 days. (Unit 13B Activity 4A Example)',
          options: ['goes', 'go', 'going', 'went'],
          correctAnswer: 'goes',
          correctIndex: 0,
          explanation: 'Unit 13B Activity 4A Example: Singular "The Earth" takes "goes".',
        ),
        TestQuestionItem(
          id: 'u13_t1_g8',
          prompt: '8. Scientists _______ the Earth is 4.5 billion years old. (Unit 13B Activity 4A #1)',
          options: ['believe', 'believes', 'believing', 'is believe'],
          correctAnswer: 'believe',
          correctIndex: 0,
          explanation: 'Unit 13B Activity 4A #1: Plural "Scientists" takes base verb "believe".',
        ),
        TestQuestionItem(
          id: 'u13_t1_g9',
          prompt: '9. Queen bees _______ lay up to 2,500 eggs per day. (Unit 13B Activity 4A #4)',
          options: ['can', 'cans', 'canning', 'to can'],
          correctAnswer: 'can',
          correctIndex: 0,
          explanation: 'Unit 13B Activity 4A #4: Modal verb "can" never takes -s.',
        ),
        TestQuestionItem(
          id: 'u13_t1_g10',
          prompt: '10. The longest river, the Nile, _______ through 11 countries in Africa. (Unit 13B Activity 4A #5)',
          options: ['runs', 'run', 'running', 'are run'],
          correctAnswer: 'runs',
          correctIndex: 0,
          explanation: 'Unit 13B Activity 4A #5: Singular "The Nile" takes "runs".',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'u13_t1_v1',
          prompt: '1. Unit 13A Activity 4: What type of government does Cambodia have, with the King as head of state?',
          options: ['constitutional monarchy', 'empire', 'direct democracy only', 'military state'],
          correctAnswer: 'constitutional monarchy',
          correctIndex: 0,
          explanation: 'Unit 13A Activity 4: "The government of Cambodia is set up under a constitutional monarchy."',
        ),
        TestQuestionItem(
          id: 'u13_t1_v2',
          prompt: '2. Unit 13A Activity 4: Which three countries surround Cambodia?',
          options: [
            'Thailand, Laos, Vietnam',
            'Thailand, Cambodia, China',
            'Laos, Myanmar, India',
            'Vietnam, Malaysia, Singapore',
          ],
          correctAnswer: 'Thailand, Laos, Vietnam',
          correctIndex: 0,
          explanation: 'Unit 13A Activity 4: Thailand, Laos, Vietnam.',
        ),
        TestQuestionItem(
          id: 'u13_t1_v3',
          prompt: '3. Unit 13A Activity 4: What is the biggest province in Cambodia (14,288 km)?',
          options: ['Mondulkiri', 'Kep', 'Kandal', 'Prey Veng'],
          correctAnswer: 'Mondulkiri',
          correctIndex: 0,
          explanation: 'Unit 13A Activity 4: "The biggest province in Cambodia is Mondulkiri with a total area of 14,288 kilometres."',
        ),
        TestQuestionItem(
          id: 'u13_t1_v4',
          prompt: '4. Unit 13A Activity 4: About how many Khmer riels equal one US dollar?',
          options: ['4,000 Khmer riels', '400 Khmer riels', '120 Khmer riels', '40,000 Khmer riels'],
          correctAnswer: '4,000 Khmer riels',
          correctIndex: 0,
          explanation: 'Unit 13A Activity 4: "One US dollar is about 4000 Khmer riels."',
        ),
        TestQuestionItem(
          id: 'u13_t1_v5',
          prompt: '5. Unit 13A Activity 2C Example: How big is the Tonle Sap lake in the wet season?',
          options: ['10,000 km²', '2,500 km²', '560 km²', '120 km²'],
          correctAnswer: '10,000 km²',
          correctIndex: 0,
          explanation: 'Unit 13A Activity 2C Example: 10,000 km².',
        ),
        TestQuestionItem(
          id: 'u13_t1_v6',
          prompt: '6. Unit 13B Activity 2A #1: Only 2.5% of Earth\'s water is fresh water and much of it is trapped in _______ and snowfields.',
          options: ['glaciers', 'volcanoes', 'earthquakes', 'deserts'],
          correctAnswer: 'glaciers',
          correctIndex: 0,
          explanation: 'Unit 13B Activity 2A #1: glaciers and snowfields.',
        ),
        TestQuestionItem(
          id: 'u13_t1_v7',
          prompt: '7. Unit 13B Activity 2A #3: The world\'s largest _______, the Pacific, covers 1/3 of the Earth\'s surface.',
          options: ['ocean', 'lake', 'glacier', 'volcano'],
          correctAnswer: 'ocean',
          correctIndex: 0,
          explanation: 'Unit 13B Activity 2A #3: ocean.',
        ),
        TestQuestionItem(
          id: 'u13_t1_v8',
          prompt: '8. Unit 13B Activity 2B #4: How far away is the sun from the Earth?',
          options: [
            'about 150 million kilometres',
            'about 40,000 kilometres',
            '8,848 metres',
            '4.5 billion kilometres',
          ],
          correctAnswer: 'about 150 million kilometres',
          correctIndex: 0,
          explanation: 'Unit 13B Activity 2A & 2B (4–e): about 150 million kilometres.',
        ),
        TestQuestionItem(
          id: 'u13_t1_v9',
          prompt: '9. Unit 13B Activity 2A: Mount Everest (8,848 m) is part of which mountain group between Tibet and Nepal?',
          options: ['the Himalayas', 'the Nile', 'the Pando', 'the Pacific'],
          correctAnswer: 'the Himalayas',
          correctIndex: 0,
          explanation: 'Unit 13B Activity 2A: "It\'s part of a group: the Himalayas."',
        ),
        TestQuestionItem(
          id: 'u13_t1_v10',
          prompt: '10. Unit 13B Activity 5: What is the hidden message decoded from the number table on Page 74?',
          options: [
            'PLANTS MAKE OXYGEN',
            'STARS MAKE WATER',
            'GLACIERS MAKE RIVERS',
            'BEES MAKE HONEY',
          ],
          correctAnswer: 'PLANTS MAKE OXYGEN',
          correctIndex: 0,
          explanation: 'Unit 13B Activity 5 code spells: PLANTS MAKE OXYGEN.',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'u13_t1_p1',
          word: 'monarchy',
          phoneticHint: '3 syllables: MON-ar-chy',
          imagePaths: ['assets/starter_images/u13a_1.jpg'],
        ),
        VocabWord(
          id: 'u13_t1_p2',
          word: 'kilometre',
          phoneticHint: '4 syllables: ki-LOM-e-tre',
          imagePaths: ['assets/starter_images/u13a_2.jpg'],
        ),
        VocabWord(
          id: 'u13_t1_p3',
          word: 'glaciers',
          phoneticHint: '2 syllables: GLA-ciers',
          imagePaths: ['assets/starter_images/u13b_1.jpg'],
        ),
        VocabWord(
          id: 'u13_t1_p4',
          word: 'volcanoes',
          phoneticHint: '3 syllables: vol-CA-noes',
          imagePaths: ['assets/starter_images/u13b_1.jpg'],
        ),
        VocabWord(
          id: 'u13_t1_p5',
          word: 'Himalayas',
          phoneticHint: '4 syllables: Him-a-LAY-as',
          imagePaths: ['assets/starter_images/unit13b_cover.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 13 — TEST 2
    // =========================================================================
    UnitTestModel(
      id: 'test_unit_13_2',
      unitId: '13',
      title: 'Unit 13 — Test 2',
      description:
          'Extension test for Unit 13: tests reading/writing multi-digit numbers, singular vs plural Present Simple agreement in scientific & geographical facts, and world vocabulary in 100% fresh scenarios.',
      accessCode: '1302',
      grammarQuestions: [
        TestQuestionItem(
          id: 'u13_t2_g1',
          prompt: '1. How is the number 405,080 written accurately in words?',
          options: [
            'four hundred and five thousand and eighty',
            'four hundred five thousands and eighty',
            'forty-five thousand and eight hundred',
            'four million five thousand and eighty',
          ],
          correctAnswer: 'four hundred and five thousand and eighty',
          correctIndex: 0,
          explanation: '405,080 = four hundred and five thousand (405,000) and eighty (80).',
        ),
        TestQuestionItem(
          id: 'u13_t2_g2',
          prompt: '2. Why is "There are five millions people in that country" grammatically incorrect?',
          options: [
            'Because number words like "hundred", "thousand", and "million" do NOT take plural -s after a specific number',
            'Because "people" is a singular noun that requires "There is"',
            'Because "five" must be followed by "of millions"',
            'Because countries cannot have five million people',
          ],
          correctAnswer: 'Because number words like "hundred", "thousand", and "million" do NOT take plural -s after a specific number',
          correctIndex: 0,
          explanation: 'After a number ("five"), we say "five million people", never "five millions people".',
        ),
        TestQuestionItem(
          id: 'u13_t2_g3',
          prompt: '3. Complete the scientific fact: "The moon _______ produce its own light; it _______ light from the sun."',
          options: [
            'doesn\'t / reflects',
            'don\'t / reflect',
            'isn\'t / reflecting',
            'doesn\'t / reflect',
          ],
          correctAnswer: 'doesn\'t / reflects',
          correctIndex: 0,
          explanation: 'Singular "The moon" takes "doesn\'t + base verb (produce)" and affirmative third-person "-s (reflects)".',
        ),
        TestQuestionItem(
          id: 'u13_t2_g4',
          prompt: '4. Each province in Cambodia _______ its own capital town, and all 25 provinces _______ unique traditions.',
          options: [
            'has / share',
            'have / shares',
            'has / shares',
            'having / sharing',
          ],
          correctAnswer: 'has / share',
          correctIndex: 0,
          explanation: '"Each province" is singular ("has"), while "all 25 provinces" is plural ("share").',
        ),
        TestQuestionItem(
          id: 'u13_t2_g5',
          prompt: '5. Which question is grammatically correct in the Present Simple for asking about a geographical fact?',
          options: [
            'How many countries does the Mekong River flow through?',
            'How many countries do the Mekong River flows through?',
            'How many countries is the Mekong River flow through?',
            'How many countries does the Mekong River flowing through?',
          ],
          correctAnswer: 'How many countries does the Mekong River flow through?',
          correctIndex: 0,
          explanation: 'Singular subject "the Mekong River" uses auxiliary "does" + base verb "flow".',
        ),
        TestQuestionItem(
          id: 'u13_t2_g6',
          prompt: '6. Arrange these four numbers from SMALLEST to BIGGEST: 89,400 • 809,040 • 8,940 • 8,009,400',
          options: [
            '8,940 -> 89,400 -> 809,040 -> 8,009,400',
            '8,940 -> 809,040 -> 89,400 -> 8,009,400',
            '8,009,400 -> 809,040 -> 89,400 -> 8,940',
            '89,400 -> 8,940 -> 809,040 -> 8,009,400',
          ],
          correctAnswer: '8,940 -> 89,400 -> 809,040 -> 8,009,400',
          correctIndex: 0,
          explanation: '8,940 (4 digits) < 89,400 (5 digits) < 809,040 (6 digits) < 8,009,400 (7 digits).',
        ),
        TestQuestionItem(
          id: 'u13_t2_g7',
          prompt: '7. Complete the fact: "Almost three quarters of the Earth\'s surface _______ covered by water, and most marine animals _______ in salty oceans."',
          options: [
            'is / live',
            'are / lives',
            'be / living',
            'was / lived',
          ],
          correctAnswer: 'is / live',
          correctIndex: 0,
          explanation: 'Singular "surface" takes "is", and plural "marine animals" takes base verb "live".',
        ),
        TestQuestionItem(
          id: 'u13_t2_g8',
          prompt: '8. Spot the sentence with a Present Simple grammar mistake:',
          options: [
            'Bamboo grows very quickly in warm wet seasons.',
            'Polar bears does not live in Antarctica.',
            'The sun rises in the east and sets in the west.',
            'Clouds consist of tiny drops of water or ice.',
          ],
          correctAnswer: 'Polar bears does not live in Antarctica.',
          correctIndex: 1,
          explanation: 'Plural "Polar bears" requires "do not live", not "does not live".',
        ),
        TestQuestionItem(
          id: 'u13_t2_g9',
          prompt: '9. Which digits match "two million fifty thousand three hundred and seven"?',
          options: [
            '2,050,307',
            '2,500,307',
            '2,050,370',
            '20,050,307',
          ],
          correctAnswer: '2,050,307',
          correctIndex: 0,
          explanation: 'two million (2,000,000) + fifty thousand (50,000) + three hundred and seven (307) = 2,050,307.',
        ),
        TestQuestionItem(
          id: 'u13_t2_g10',
          prompt: '10. Why does "The United States has 50 states, and the Philippines consists of thousands of islands" use singular verbs ("has", "consists")?',
          options: [
            'Because each country name refers to one single nation, even if its name ends in -s',
            'Because plural nouns always take -s verbs in English',
            'Because "has" and "consists" are past simple verbs',
            'Because islands and states are uncountable nouns',
          ],
          correctAnswer: 'Because each country name refers to one single nation, even if its name ends in -s',
          correctIndex: 0,
          explanation: 'Country names (like Laos, the Philippines, the United States) are treated as singular subjects.',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'u13_t2_v1',
          prompt: '1. In a constitutional _______, a King or Queen serves as head of state while an elected Prime Minister leads the government.',
          options: ['monarchy', 'province', 'glacier', 'volcano'],
          correctAnswer: 'monarchy',
          correctIndex: 0,
          explanation: 'A constitutional monarchy has a monarch as head of state and an elected government.',
        ),
        TestQuestionItem(
          id: 'u13_t2_v2',
          prompt: '2. When a country has a wet season and a dry season, how does a large freshwater lake usually change between April and October?',
          options: [
            'It shrinks in the dry season and expands greatly during heavy wet-season rains',
            'It turns into salty ocean water in October',
            'It freezes into solid glaciers during the dry season',
            'It stays the exact same size every single day',
          ],
          correctAnswer: 'It shrinks in the dry season and expands greatly during heavy wet-season rains',
          correctIndex: 0,
          explanation: 'Seasonal monsoon rainfall causes freshwater lakes and rivers to expand in the wet season and shrink in the dry season.',
        ),
        TestQuestionItem(
          id: 'u13_t2_v3',
          prompt: '3. Even though most of the Earth\'s surface is covered by water, why can\'t humans drink seawater directly?',
          options: [
            'Because ocean water is salty, while most fresh water is frozen in glaciers and ice caps',
            'Because seawater contains 95% oxygen gas',
            'Because rivers only flow inside deep volcanoes',
            'Because fresh water only exists on distant stars',
          ],
          correctAnswer: 'Because ocean water is salty, while most fresh water is frozen in glaciers and ice caps',
          correctIndex: 0,
          explanation: 'Oceans hold salty water; only a small fraction of Earth\'s water is fresh, and much of that is trapped in glaciers.',
        ),
        TestQuestionItem(
          id: 'u13_t2_v4',
          prompt: '4. Huge, slow-moving rivers of ice in cold mountains and polar regions are called _______.',
          options: ['glaciers', 'oceans', 'earthquakes', 'kilometres'],
          correctAnswer: 'glaciers',
          correctIndex: 0,
          explanation: 'Glaciers are thick masses of ice that store most of the planet\'s fresh water.',
        ),
        TestQuestionItem(
          id: 'u13_t2_v5',
          prompt: '5. If a tourist buys a train ticket for 5 US dollars (when 1 dollar ≈ 4,000 riels), about how many Khmer riels does it cost?',
          options: [
            'about 20,000 Khmer riels',
            'about 2,000 Khmer riels',
            'about 9,000 Khmer riels',
            'about 200,000 Khmer riels',
          ],
          correctAnswer: 'about 20,000 Khmer riels',
          correctIndex: 0,
          explanation: '5 × 4,000 Khmer riels = 20,000 Khmer riels.',
        ),
        TestQuestionItem(
          id: 'u13_t2_v6',
          prompt: '6. A mountain that has an opening at the top from which hot melted rock and ash can erupt is a _______.',
          options: ['volcano', 'glacier', 'pagoda', 'province'],
          correctAnswer: 'volcano',
          correctIndex: 0,
          explanation: 'A volcano erupts lava, gas, and ash from beneath the Earth\'s surface.',
        ),
        TestQuestionItem(
          id: 'u13_t2_v7',
          prompt: '7. Which unit of distance is equal to 1,000 metres and is used to measure the distance between cities or provinces?',
          options: ['kilometre', 'percent', 'degree Celsius', 'currency'],
          correctAnswer: 'kilometre',
          correctIndex: 0,
          explanation: '1 kilometre = 1,000 metres.',
        ),
        TestQuestionItem(
          id: 'u13_t2_v8',
          prompt: '8. When we say "75 _______ of the students walk to school", which word means "out of every hundred"?',
          options: ['percent', 'thousand', 'million', 'area'],
          correctAnswer: 'percent',
          correctIndex: 0,
          explanation: '"Percent" (%) means out of 100.',
        ),
        TestQuestionItem(
          id: 'u13_t2_v9',
          prompt: '9. Why does a distant star twinkle at night while our own star, the sun, appears huge and bright in the daytime?',
          options: [
            'Because the sun is much closer to Earth than any other star in space',
            'Because the sun is made of cold ocean water',
            'Because distant stars are smaller than mountains',
            'Because the sun only shines during the wet season',
          ],
          correctAnswer: 'Because the sun is much closer to Earth than any other star in space',
          correctIndex: 0,
          explanation: 'The sun is a star, and it looks huge and steady because it is the closest star to Earth.',
        ),
        TestQuestionItem(
          id: 'u13_t2_v10',
          prompt: '10. Elected people who speak and vote for citizens inside a national assembly or parliament are called _______.',
          options: ['representatives', 'glaciers', 'volcanoes', 'earthquakes'],
          correctAnswer: 'representatives',
          correctIndex: 0,
          explanation: 'Representatives are elected members of a national assembly.',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'u13_t2_p1',
          word: 'representative',
          phoneticHint: '5 syllables: rep-re-SEN-ta-tive',
          imagePaths: ['assets/starter_images/u13a_1.jpg'],
        ),
        VocabWord(
          id: 'u13_t2_p2',
          word: 'thousand',
          phoneticHint: '2 syllables: THOU-sand',
          imagePaths: ['assets/starter_images/u13a_2.jpg'],
        ),
        VocabWord(
          id: 'u13_t2_p3',
          word: 'million',
          phoneticHint: '2 syllables: MIL-lion',
          imagePaths: ['assets/starter_images/unit13a_cover.jpg'],
        ),
        VocabWord(
          id: 'u13_t2_p4',
          word: 'earthquakes',
          phoneticHint: '2 syllables: EARTH-quakes',
          imagePaths: ['assets/starter_images/u13b_1.jpg'],
        ),
        VocabWord(
          id: 'u13_t2_p5',
          word: 'oxygen',
          phoneticHint: '3 syllables: OX-y-gen',
          imagePaths: ['assets/starter_images/u13b_2.jpg'],
        ),
      ],
    ),
  ],
);
