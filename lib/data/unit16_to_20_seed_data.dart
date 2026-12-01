import 'package:flutter/material.dart';
import '../models/unit_seed_bundle.dart';
import '../models/vocab_models.dart';
import '../screens/unit_games_screens.dart';

/// Complete seed bundle for:
/// - Unit 16A (Book Pages 87–89): "ADVENTURE"
/// - Unit 16B (Book Pages 90–92): "ADVENTURE"
/// - Unit 17A (Book Pages 93–95): "HIKING IN THE FOREST"
/// - Unit 17B (Book Pages 96–98): "HIKING IN THE FOREST"
/// - Unit 18  (Book Pages 99–102): "REVIEW" (Units 13–17)
/// - Unit 19  (Book Pages 103–106): "CONSOLIDATION"
/// - Unit 20  (Book Pages 107–110): "CONSOLIDATION"
final UnitSeedBundle kUnit16To20SeedBundle = UnitSeedBundle(
  units: [
    BookUnitConfig(
      unitId: '16A',
      title: 'Unit 16A — Adventure',
      subtitle:
          'Lesson A (Book Pages 87–89): Adventure experiences (scuba diving, skydiving, camel riding), irregular past participles (V3), "Two Truths and a Lie" (Tim, Channy, Lynn, Kosal), and present perfect with never and ever.',
      pdfPageRange: 'Book Pages 87–89',
      coverImagePath: 'assets/starter_images/unit16a_cover.jpg',
      aims: [
        'Discuss experiences and adventure activities (become a scuba diver, ride a camel, go skydiving, go skiing, fight a bear, eat a live octopus, meet a king, see a ghost, get lost).',
        'Form present perfect sentences and questions using irregular past participles (V3) with never and ever.',
        'Distinguish between been (visited and returned) and gone (still there), and spot double-negative or V2/V3 errors.',
      ],
    ),
    BookUnitConfig(
      unitId: '16B',
      title: 'Unit 16B — Adventure',
      subtitle:
          'Lesson B (Book Pages 90–92): Outdoor adventures (catching fish, swimming across a river, spotting the giant ibis), present perfect with already and yet, and interviewing friends about experiences.',
      pdfPageRange: 'Book Pages 90–92',
      coverImagePath: 'assets/starter_images/unit16b_cover.jpg',
      aims: [
        'Use present perfect sentences with already (between have/has and the main verb in positive sentences).',
        'Use yet at the end of negative present perfect sentences and questions.',
        'Interview and answer classmates about life experiences using ever, never, already, and yet.',
      ],
    ),
    BookUnitConfig(
      unitId: '17A',
      title: 'Unit 17A — Hiking In The Forest',
      subtitle:
          'Lesson A (Book Pages 93–95): Mondulkiri-hike.org packing guide, 10 essential hiking items (water bottle, sunhat, sunscreen, compass, GPS, first-aid kit, etc.), Richard\'s checklist, and surprised negative questions.',
      pdfPageRange: 'Book Pages 93–95',
      coverImagePath: 'assets/starter_images/unit17a_cover.jpg',
      aims: [
        'Name 10 essential items people take on a hiking trip in Mondulkiri.',
        'Track who has completed pre-hike tasks on Richard\'s checklist using present perfect.',
        'Use negative present perfect questions ("Haven\'t you...?") to show surprise or annoyance.',
      ],
    ),
    BookUnitConfig(
      unitId: '17B',
      title: 'Unit 17B — Hiking In The Forest',
      subtitle:
          'Lesson B (Book Pages 96–98): Getting lost in Mondulkiri forest, phone and rescue phrases (lose signal, run out of battery, send your location, rescue), and present perfect continuous ("How long...?") with for and since.',
      pdfPageRange: 'Book Pages 96–98',
      coverImagePath: 'assets/starter_images/unit17b_cover.jpg',
      aims: [
        'Ask and answer "How long...?" questions using present perfect continuous (have/has + been + -ing) with for and since.',
        'Use vocabulary connected to getting lost and using a phone to get help (lose signal, can\'t get through, use the GPS, send your location, locate, survive, rescue).',
        'Make a phone call to explain what has happened and ask for help.',
      ],
    ),
    BookUnitConfig(
      unitId: '18',
      title: 'Unit 18 — Review (Units 13–17)',
      subtitle:
          'Review Unit (Book Pages 99–102): Geographical features & large numbers in words, present simple & future "will" decisions, Channy & Lynn\'s camping checklists, "have got", and Race Against Time across Units 13–17.',
      pdfPageRange: 'Book Pages 99–102',
      coverImagePath: 'assets/starter_images/unit18_cover.jpg',
      aims: [
        'Name geographical features (volcanoes, earthquake, star, ocean, glaciers, mountain) and write large numbers in words.',
        'Use present perfect with already, yet, never, ever, for, and since, plus future "will" for promises and spontaneous decisions.',
        'Ask and answer about camping gear with "have got" and recall key facts from Units 13–17.',
      ],
    ),
    BookUnitConfig(
      unitId: '19',
      title: 'Unit 19 — Consolidation',
      subtitle:
          'Consolidation Unit (Book Pages 103–106): Tongue twisters, classifying disasters, town places & natural places, beetle/frog/butterfly life cycles, modal verbs, comparatives/superlatives, large numbers, and syllable odd-one-out.',
      pdfPageRange: 'Book Pages 103–106',
      coverImagePath: 'assets/starter_images/unit19_cover.jpg',
      aims: [
        'Practise vocabulary from Units 1–17 across disasters, places in a town, and natural places.',
        'Use modal verbs (must, should, have to, can) and comparative/superlative and -ed/-ing adjectives.',
        'Write large numbers in words and identify the number of syllables in words.',
      ],
    ),
    BookUnitConfig(
      unitId: '20',
      title: 'Unit 20 — Consolidation',
      subtitle:
          'Consolidation Unit (Book Pages 107–110): Holiday memories, V2 vs V3 verb sorting, Tim\'s U.K. & Mondulkiri story (past simple vs present perfect), reported speech drought interview, "will" offers, and word stress.',
      pdfPageRange: 'Book Pages 107–110',
      coverImagePath: 'assets/starter_images/unit20_cover.jpg',
      aims: [
        'Differentiate between V2 (past simple), V3 (present perfect with have/has), and verbs used in both.',
        'Choose accurately between past simple and present perfect, and use for, since, already, yet, ever, and never.',
        'Rewrite interview statements into reported speech, offer help with "will", and identify odd-one-out words and word stress.',
      ],
    ),
  ],
  categories: [
    // =========================================================================
    // UNIT 16A VOCABULARY CATEGORIES
    // =========================================================================
    VocabCategory(
      id: 'cat-16a-experiences',
      name: '16A: Adventure Experiences',
      bookName: 'Unit 16A',
      description:
          'Unit 16A (Pages 87–89): Adventure phrases from Activity 1 and Activity 5.',
      coverImagePath: 'assets/starter_images/u16a_1.jpg',
      accessCode: '1601',
      words: [
        VocabWord(
          id: 'w-16a-1',
          word: 'scuba diver',
          phoneticHint: 'become a scuba diver — swim underwater with breathing equipment',
          imagePaths: ['assets/starter_images/u16a_1.jpg'],
        ),
        VocabWord(
          id: 'w-16a-2',
          word: 'ride a camel',
          phoneticHint: 'Travel on a desert animal with humps (Activity 1)',
          imagePaths: ['assets/starter_images/u16a_1.jpg'],
        ),
        VocabWord(
          id: 'w-16a-3',
          word: 'go skiing',
          phoneticHint: 'Slide over snow on long skis (Activity 1)',
          imagePaths: ['assets/starter_images/u16a_1.jpg'],
        ),
        VocabWord(
          id: 'w-16a-4',
          word: 'go skydiving',
          phoneticHint: 'Jump from an airplane with a parachute (Activity 1)',
          imagePaths: ['assets/starter_images/u16a_1.jpg'],
        ),
        VocabWord(
          id: 'w-16a-5',
          word: 'fight a bear',
          phoneticHint: 'Tim has never fought a bear (Activity 1 & 3B)',
          imagePaths: ['assets/starter_images/u16a_1.jpg'],
        ),
        VocabWord(
          id: 'w-16a-6',
          word: 'eat a live octopus',
          phoneticHint: 'Taste raw sea creature with eight arms (Activity 1)',
          imagePaths: ['assets/starter_images/u16a_1.jpg'],
        ),
        VocabWord(
          id: 'w-16a-7',
          word: 'see a ghost',
          phoneticHint: 'Tim lied about this — he has never seen a ghost (Activity 1 & 3A)',
          imagePaths: ['assets/starter_images/u16a_1.jpg'],
        ),
        VocabWord(
          id: 'w-16a-8',
          word: 'meet a king',
          phoneticHint: 'Come face to face with a royal ruler (Activity 1)',
          imagePaths: ['assets/starter_images/unit16a_cover.jpg'],
        ),
      ],
    ),
    VocabCategory(
      id: 'cat-16a-participles',
      name: '16A: Irregular V3 & Forest Skills',
      bookName: 'Unit 16A',
      description:
          'Unit 16A (Pages 87–89): Irregular past participles (V3) and outdoor phrases from Activities 2–5.',
      coverImagePath: 'assets/starter_images/u16a_2.jpg',
      accessCode: '1602',
      words: [
        VocabWord(
          id: 'w-16a-9',
          word: 'get lost',
          phoneticHint: 'Not know where you are (get -> V3: got)',
          imagePaths: ['assets/starter_images/u16a_2.jpg'],
        ),
        VocabWord(
          id: 'w-16a-10',
          word: 'build a den',
          phoneticHint: 'Make a small shelter or hideout (Lynn has built a den)',
          imagePaths: ['assets/starter_images/u16a_2.jpg'],
        ),
        VocabWord(
          id: 'w-16a-11',
          word: 'star gazing',
          phoneticHint: 'Looking up at the stars at night (Lynn has never gone star gazing)',
          imagePaths: ['assets/starter_images/u16a_2.jpg'],
        ),
        VocabWord(
          id: 'w-16a-12',
          word: 'make a fire',
          phoneticHint: 'Start a campfire (Kosal has learned how to make a fire)',
          imagePaths: ['assets/starter_images/u16a_2.jpg'],
        ),
        VocabWord(
          id: 'w-16a-13',
          word: 'been vs gone',
          phoneticHint: 'been = went and returned; gone = went and is still there',
          imagePaths: ['assets/starter_images/u16a_2.jpg'],
        ),
        VocabWord(
          id: 'w-16a-14',
          word: 'crocodile meat',
          phoneticHint: 'Neither Tim nor Channy has ever eaten this (Activity 3A)',
          imagePaths: ['assets/starter_images/unit16a_cover.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 16B VOCABULARY CATEGORIES
    // =========================================================================
    VocabCategory(
      id: 'cat-16b-already-yet',
      name: '16B: Already, Yet & Dialogues',
      bookName: 'Unit 16B',
      description:
          'Unit 16B (Pages 90–91): Key words from Tim, Kosal, Lynn, Vicki, Somnang & Channy\'s camping conversations.',
      coverImagePath: 'assets/starter_images/u16b_1.jpg',
      accessCode: '1611',
      words: [
        VocabWord(
          id: 'w-16b-1',
          word: 'already',
          phoneticHint: 'Used in positive sentences between have/has and V3 (I\'ve already caught three fish)',
          imagePaths: ['assets/starter_images/u16b_1.jpg'],
        ),
        VocabWord(
          id: 'w-16b-2',
          word: 'yet',
          phoneticHint: 'Used at the end of negative sentences and questions (Haven\'t you eaten lunch yet?)',
          imagePaths: ['assets/starter_images/u16b_1.jpg'],
        ),
        VocabWord(
          id: 'w-16b-3',
          word: 'giant ibis',
          phoneticHint: 'Cambodia\'s national bird spotted by Lynn after sitting nearly an hour',
          imagePaths: ['assets/starter_images/u16b_1.jpg'],
        ),
        VocabWord(
          id: 'w-16b-4',
          word: 'catch fish',
          phoneticHint: 'Tim has already caught three fish; Kosal hasn\'t learned how to fish yet',
          imagePaths: ['assets/starter_images/u16b_1.jpg'],
        ),
        VocabWord(
          id: 'w-16b-5',
          word: 'feel full',
          phoneticHint: 'Not hungry anymore (Camping food has never made Lynn feel full)',
          imagePaths: ['assets/starter_images/u16b_1.jpg'],
        ),
        VocabWord(
          id: 'w-16b-6',
          word: 'spot birds',
          phoneticHint: 'See and notice wild birds (Have you spotted any birds yet?)',
          imagePaths: ['assets/starter_images/unit16b_cover.jpg'],
        ),
      ],
    ),
    VocabCategory(
      id: 'cat-16b-outdoor-life',
      name: '16B: Wild & Outdoor Experiences',
      bookName: 'Unit 16B',
      description:
          'Unit 16B (Pages 91–92): Outdoor adventure words from Activities 3, 4, 5 & 6.',
      coverImagePath: 'assets/starter_images/u16b_2.jpg',
      accessCode: '1612',
      words: [
        VocabWord(
          id: 'w-16b-7',
          word: 'cave',
          phoneticHint: 'Large natural hole in rock (We have never slept in a cave)',
          imagePaths: ['assets/starter_images/u16b_2.jpg'],
        ),
        VocabWord(
          id: 'w-16b-8',
          word: 'sunset',
          phoneticHint: 'Evening sky when the sun goes down (Have you ever seen such a beautiful sunset?)',
          imagePaths: ['assets/starter_images/u16b_2.jpg'],
        ),
        VocabWord(
          id: 'w-16b-9',
          word: 'water skiing',
          phoneticHint: 'Skiing across water pulled by a boat (John has already gone water skiing)',
          imagePaths: ['assets/starter_images/u16b_2.jpg'],
        ),
        VocabWord(
          id: 'w-16b-10',
          word: 'cricket',
          phoneticHint: 'Small jumping insect (Have you ever eaten a cricket?)',
          imagePaths: ['assets/starter_images/u16b_2.jpg'],
        ),
        VocabWord(
          id: 'w-16b-11',
          word: 'mountain biking',
          phoneticHint: 'Riding a bicycle on rough mountain trails (Activity 5)',
          imagePaths: ['assets/starter_images/u16b_2.jpg'],
        ),
        VocabWord(
          id: 'w-16b-12',
          word: 'beehive',
          phoneticHint: 'Home where bees live and make honey (Activity 5)',
          imagePaths: ['assets/starter_images/unit16b_cover.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 17A VOCABULARY CATEGORIES
    // =========================================================================
    VocabCategory(
      id: 'cat-17a-hiking-gear',
      name: '17A: 10 Essential Hiking Items',
      bookName: 'Unit 17A',
      description:
          'Unit 17A (Pages 93–94): The 10 hiking items from Mondulkiri-hike.org and Activity 2B.',
      coverImagePath: 'assets/starter_images/u17a_1.jpg',
      accessCode: '1701',
      words: [
        VocabWord(
          id: 'w-17a-1',
          word: 'water bottle',
          phoneticHint: 'Picture 1: Most important thing in your backpack on hot days',
          imagePaths: ['assets/starter_images/u17a_1.jpg'],
        ),
        VocabWord(
          id: 'w-17a-2',
          word: 'jacket',
          phoneticHint: 'Picture 2: Warm coat because forests get cold in the evening',
          imagePaths: ['assets/starter_images/u17a_1.jpg'],
        ),
        VocabWord(
          id: 'w-17a-3',
          word: 'small backpack',
          phoneticHint: 'Picture 3: Bag worn on your back so your arms stay free',
          imagePaths: ['assets/starter_images/u17a_1.jpg'],
        ),
        VocabWord(
          id: 'w-17a-4',
          word: 'compass',
          phoneticHint: 'Picture 4: Tool that shows north so you know which direction you are walking',
          imagePaths: ['assets/starter_images/u17a_1.jpg'],
        ),
        VocabWord(
          id: 'w-17a-5',
          word: 'GPS device',
          phoneticHint: 'Picture 5: Electronic map tool such as a phone with Google Maps',
          imagePaths: ['assets/starter_images/u17a_1.jpg'],
        ),
        VocabWord(
          id: 'w-17a-6',
          word: 'paper map',
          phoneticHint: 'Picture 6: Needed when there is no phone service in the forest',
          imagePaths: ['assets/starter_images/u17a_1.jpg'],
        ),
        VocabWord(
          id: 'w-17a-7',
          word: 'sunhat',
          phoneticHint: 'Picture 7: Protects your head from dangerous sun',
          imagePaths: ['assets/starter_images/u17a_1.jpg'],
        ),
        VocabWord(
          id: 'w-17a-8',
          word: 'first-aid kit',
          phoneticHint: 'Picture 8: Basic medicine and bandages if you hurt yourself',
          imagePaths: ['assets/starter_images/unit17a_cover.jpg'],
        ),
      ],
    ),
    VocabCategory(
      id: 'cat-17a-trail-prep',
      name: '17A: Trail Prep & Checklist Actions',
      bookName: 'Unit 17A',
      description:
          'Unit 17A (Pages 93–95): Remaining hiking gear and Richard\'s checklist verbs from Activity 4.',
      coverImagePath: 'assets/starter_images/u17a_2.jpg',
      accessCode: '1702',
      words: [
        VocabWord(
          id: 'w-17a-9',
          word: 'snack bar',
          phoneticHint: 'Picture 9: Quick energy food to eat if you get hungry in the forest',
          imagePaths: ['assets/starter_images/u17a_2.jpg'],
        ),
        VocabWord(
          id: 'w-17a-10',
          word: 'sunscreen',
          phoneticHint: 'Picture 10: Lotion put on your face and skin to prevent sunburn',
          imagePaths: ['assets/starter_images/u17a_2.jpg'],
        ),
        VocabWord(
          id: 'w-17a-11',
          word: 'walking boots',
          phoneticHint: 'Must be worn for Mondulkiri hiking; other shoes are not strong enough',
          imagePaths: ['assets/starter_images/u17a_2.jpg'],
        ),
        VocabWord(
          id: 'w-17a-12',
          word: 'set off',
          phoneticHint: 'Begin a journey or hike ("So, are we ready to set off soon?")',
          imagePaths: ['assets/starter_images/u17a_2.jpg'],
        ),
        VocabWord(
          id: 'w-17a-13',
          word: 'turn on the GPS',
          phoneticHint: 'Checklist #5: Nobody has turned on the GPS yet',
          imagePaths: ['assets/starter_images/u17a_2.jpg'],
        ),
        VocabWord(
          id: 'w-17a-14',
          word: 'pack the backpacks',
          phoneticHint: 'Checklist #10: Nobody has packed the backpacks yet',
          imagePaths: ['assets/starter_images/unit17a_cover.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 17B VOCABULARY CATEGORIES
    // =========================================================================
    VocabCategory(
      id: 'cat-17b-phone-rescue',
      name: '17B: Phone Problems & Rescue',
      bookName: 'Unit 17B',
      description:
          'Unit 17B (Pages 96–97): Phone troubleshooting and forest rescue vocabulary from Activity 3.',
      coverImagePath: 'assets/starter_images/u17b_1.jpg',
      accessCode: '1711',
      words: [
        VocabWord(
          id: 'w-17b-1',
          word: 'run out of battery',
          phoneticHint: 'Picture 1: Phone power drops to zero (Somnang\'s phone ran out of battery)',
          imagePaths: ['assets/starter_images/u17b_1.jpg'],
        ),
        VocabWord(
          id: 'w-17b-2',
          word: 'locate the road',
          phoneticHint: 'Picture 2: Find the nearest road on Google Maps',
          imagePaths: ['assets/starter_images/u17b_1.jpg'],
        ),
        VocabWord(
          id: 'w-17b-3',
          word: 'use the GPS',
          phoneticHint: 'Picture 3: Check your position using satellite navigation on your phone',
          imagePaths: ['assets/starter_images/u17b_1.jpg'],
        ),
        VocabWord(
          id: 'w-17b-4',
          word: 'lose signal',
          phoneticHint: 'Picture 4: Phone has no network bars far from town (Richard\'s phone lost signal)',
          imagePaths: ['assets/starter_images/u17b_1.jpg'],
        ),
        VocabWord(
          id: 'w-17b-5',
          word: 'can\'t get through',
          phoneticHint: 'Picture 5: Unable to connect a phone call (Leakhana can\'t get through to Somnang)',
          imagePaths: ['assets/starter_images/u17b_1.jpg'],
        ),
        VocabWord(
          id: 'w-17b-6',
          word: 'send your location',
          phoneticHint: 'Picture 6: Share your map pin so someone can come and collect you',
          imagePaths: ['assets/starter_images/unit17b_cover.jpg'],
        ),
      ],
    ),
    VocabCategory(
      id: 'cat-17b-how-long',
      name: '17B: Rescue Verbs & Time Expressions',
      bookName: 'Unit 17B',
      description:
          'Unit 17B (Pages 96–98): Activity 3C rescue definitions and "for / since" expressions.',
      coverImagePath: 'assets/starter_images/u17b_2.jpg',
      accessCode: '1712',
      words: [
        VocabWord(
          id: 'w-17b-7',
          word: 'be stuck',
          phoneticHint: 'When you can\'t move, or you don\'t know what to do (Activity 3C)',
          imagePaths: ['assets/starter_images/u17b_2.jpg'],
        ),
        VocabWord(
          id: 'w-17b-8',
          word: 'survive',
          phoneticHint: 'Live through a dangerous situation, don\'t die (Activity 3C)',
          imagePaths: ['assets/starter_images/u17b_2.jpg'],
        ),
        VocabWord(
          id: 'w-17b-9',
          word: 'rescue',
          phoneticHint: 'Save somebody who is in danger (Activity 3C)',
          imagePaths: ['assets/starter_images/u17b_2.jpg'],
        ),
        VocabWord(
          id: 'w-17b-10',
          word: 'locate somebody',
          phoneticHint: 'Find exactly where somebody or something is (Activity 3C)',
          imagePaths: ['assets/starter_images/u17b_2.jpg'],
        ),
        VocabWord(
          id: 'w-17b-11',
          word: 'for (duration)',
          phoneticHint: 'Shows the amount of time (for almost ten hours, for thirty years, for ages)',
          imagePaths: ['assets/starter_images/u17b_2.jpg'],
        ),
        VocabWord(
          id: 'w-17b-12',
          word: 'since (start point)',
          phoneticHint: 'Shows when something began (since dinner time, since he was a little boy)',
          imagePaths: ['assets/starter_images/unit17b_cover.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 18 VOCABULARY CATEGORIES (REVIEW UNITS 13–17)
    // =========================================================================
    VocabCategory(
      id: 'cat-18-earth-numbers',
      name: '18: Earth Features & Numbers',
      bookName: 'Unit 18',
      description:
          'Unit 18 (Pages 99 & 102): Geographical features and large numbers from Activity 1 and Activity 8.',
      coverImagePath: 'assets/starter_images/u18_1.jpg',
      accessCode: '1801',
      words: [
        VocabWord(
          id: 'w-18-1',
          word: 'volcanoes',
          phoneticHint: 'The Ring of Fire has over 450 volcanoes (Activity 1A)',
          imagePaths: ['assets/starter_images/u18_1.jpg'],
        ),
        VocabWord(
          id: 'w-18-2',
          word: 'earthquake',
          phoneticHint: 'The earthquake in Haiti hurt as many as 300,000 people (Activity 1A)',
          imagePaths: ['assets/starter_images/u18_1.jpg'],
        ),
        VocabWord(
          id: 'w-18-3',
          word: 'star',
          phoneticHint: 'Alpha Centauri A is a star around 5,517 °C (Activity 1A)',
          imagePaths: ['assets/starter_images/u18_1.jpg'],
        ),
        VocabWord(
          id: 'w-18-4',
          word: 'ocean',
          phoneticHint: 'Deepest part of the ocean is Challenger Deep at 36,200 feet (Activity 1A)',
          imagePaths: ['assets/starter_images/u18_1.jpg'],
        ),
        VocabWord(
          id: 'w-18-5',
          word: 'glaciers',
          phoneticHint: 'Huge ice sheets that covered most of the land during the last ice age (Activity 1A)',
          imagePaths: ['assets/starter_images/u18_1.jpg'],
        ),
        VocabWord(
          id: 'w-18-6',
          word: 'mountain',
          phoneticHint: 'Phnom Oral is Cambodia\'s highest mountain at 1,813 metres (Activity 1A)',
          imagePaths: ['assets/starter_images/unit18_cover.jpg'],
        ),
      ],
    ),
    VocabCategory(
      id: 'cat-18-camping-review',
      name: '18: Camping & Review Actions',
      bookName: 'Unit 18',
      description:
          'Unit 18 (Pages 99–102): Camping actions, equipment, and story details from Activities 2–8.',
      coverImagePath: 'assets/starter_images/u18_2.jpg',
      accessCode: '1802',
      words: [
        VocabWord(
          id: 'w-18-7',
          word: 'fill the car up',
          phoneticHint: 'Put fuel in your car before beginning a trip (Activity 2)',
          imagePaths: ['assets/starter_images/u18_2.jpg'],
        ),
        VocabWord(
          id: 'w-18-8',
          word: 'plan the route',
          phoneticHint: 'Choose the travel path on a map (Tim planned the route in Unit 14)',
          imagePaths: ['assets/starter_images/u18_2.jpg'],
        ),
        VocabWord(
          id: 'w-18-9',
          word: 'book the campsite',
          phoneticHint: 'Reserve a camping spot ahead of time (Activity 2 & 4)',
          imagePaths: ['assets/starter_images/u18_2.jpg'],
        ),
        VocabWord(
          id: 'w-18-10',
          word: 'sunburn',
          phoneticHint: 'Painful red skin from sun exposure ("Put sunscreen on! You will get sunburn!")',
          imagePaths: ['assets/starter_images/u18_2.jpg'],
        ),
        VocabWord(
          id: 'w-18-11',
          word: 'mushrooms',
          phoneticHint: 'Fungi Tim and Kosal wanted to find near the waterfall (Activity 7)',
          imagePaths: ['assets/starter_images/u18_2.jpg'],
        ),
        VocabWord(
          id: 'w-18-12',
          word: 'follow a compass',
          phoneticHint: 'Walk in the direction shown by a compass needle (Activity 4)',
          imagePaths: ['assets/starter_images/unit18_cover.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 19 VOCABULARY CATEGORIES (CONSOLIDATION)
    // =========================================================================
    VocabCategory(
      id: 'cat-19-places-disasters',
      name: '19: Disasters, Town & Nature',
      bookName: 'Unit 19',
      description:
          'Unit 19 (Pages 103 & 106): Categorised places and disasters from Activity 2A and Activity 7.',
      coverImagePath: 'assets/starter_images/u19_1.jpg',
      accessCode: '1901',
      words: [
        VocabWord(
          id: 'w-19-1',
          word: 'drought',
          phoneticHint: 'Disaster: Long period with no rain (Activity 2A)',
          imagePaths: ['assets/starter_images/u19_1.jpg'],
        ),
        VocabWord(
          id: 'w-19-2',
          word: 'forest fires',
          phoneticHint: 'Disaster: Uncontrolled flames burning trees in a forest (Activity 2A)',
          imagePaths: ['assets/starter_images/u19_1.jpg'],
        ),
        VocabWord(
          id: 'w-19-3',
          word: 'bus station',
          phoneticHint: 'Place in a town: Where buses pick up and drop off passengers (Activity 2A)',
          imagePaths: ['assets/starter_images/u19_1.jpg'],
        ),
        VocabWord(
          id: 'w-19-4',
          word: 'post office',
          phoneticHint: 'Place in a town: Where letters and parcels are sent (Activity 2A)',
          imagePaths: ['assets/starter_images/u19_1.jpg'],
        ),
        VocabWord(
          id: 'w-19-5',
          word: 'museum',
          phoneticHint: 'Place in a town: Building displaying historical objects (3 syllables: mu-SE-um)',
          imagePaths: ['assets/starter_images/u19_1.jpg'],
        ),
        VocabWord(
          id: 'w-19-6',
          word: 'desert',
          phoneticHint: 'Natural place: Very dry sandy region (2 syllables: DES-ert)',
          imagePaths: ['assets/starter_images/unit19_cover.jpg'],
        ),
      ],
    ),
    VocabCategory(
      id: 'cat-19-life-adjectives',
      name: '19: Life Cycles & Adjectives',
      bookName: 'Unit 19',
      description:
          'Unit 19 (Pages 104–106): Animal life cycles, world records, and -ed / -ing adjectives.',
      coverImagePath: 'assets/starter_images/u19_2.jpg',
      accessCode: '1902',
      words: [
        VocabWord(
          id: 'w-19-7',
          word: 'caterpillar',
          phoneticHint: 'The larva stage of a butterfly (Activity 3A)',
          imagePaths: ['assets/starter_images/u19_2.jpg'],
        ),
        VocabWord(
          id: 'w-19-8',
          word: 'tadpole',
          phoneticHint: 'Young frog that only has a head and a tail (Activity 3B)',
          imagePaths: ['assets/starter_images/u19_2.jpg'],
        ),
        VocabWord(
          id: 'w-19-9',
          word: 'cheetah',
          phoneticHint: 'The fastest land animal at about 120 km/h (Activity 5A)',
          imagePaths: ['assets/starter_images/u19_2.jpg'],
        ),
        VocabWord(
          id: 'w-19-10',
          word: 'blue whale',
          phoneticHint: 'The largest animal in water, weighing up to 150 tons (Activity 5A)',
          imagePaths: ['assets/starter_images/u19_2.jpg'],
        ),
        VocabWord(
          id: 'w-19-11',
          word: 'exhausting',
          phoneticHint: 'Describes an activity: Climbing the highest mountain (8,488 m) is exhausting',
          imagePaths: ['assets/starter_images/u19_2.jpg'],
        ),
        VocabWord(
          id: 'w-19-12',
          word: 'deforestation',
          phoneticHint: 'Cutting down forests — "really worrying" (Activity 6)',
          imagePaths: ['assets/starter_images/unit19_cover.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 20 VOCABULARY CATEGORIES (CONSOLIDATION)
    // =========================================================================
    VocabCategory(
      id: 'cat-20-verb-forms',
      name: '20: V2 vs V3 & Holiday Story',
      bookName: 'Unit 20',
      description:
          'Unit 20 (Pages 107–108): Holiday memories, V2/V3 irregular verbs, and Tim\'s adventure story.',
      coverImagePath: 'assets/starter_images/u20_1.jpg',
      accessCode: '2001',
      words: [
        VocabWord(
          id: 'w-20-1',
          word: 'swam vs swum',
          phoneticHint: 'swam = past simple (V2); swum = present perfect with have/has (V3)',
          imagePaths: ['assets/starter_images/u20_1.jpg'],
        ),
        VocabWord(
          id: 'w-20-2',
          word: 'saw vs seen',
          phoneticHint: 'saw = past simple (V2); seen = present perfect with have/has (V3)',
          imagePaths: ['assets/starter_images/u20_1.jpg'],
        ),
        VocabWord(
          id: 'w-20-3',
          word: 'chosen',
          phoneticHint: 'V3 past participle of choose (used with have/has)',
          imagePaths: ['assets/starter_images/u20_1.jpg'],
        ),
        VocabWord(
          id: 'w-20-4',
          word: 'ridden',
          phoneticHint: 'V3 past participle of ride (used with have/has)',
          imagePaths: ['assets/starter_images/u20_1.jpg'],
        ),
        VocabWord(
          id: 'w-20-5',
          word: 'crab market',
          phoneticHint: 'Where Kosal and Channy went on their holiday in Kep (Activity 1)',
          imagePaths: ['assets/starter_images/u20_1.jpg'],
        ),
        VocabWord(
          id: 'w-20-6',
          word: 'Children\'s Museum',
          phoneticHint: 'Where Tim\'s uncle took Tim and Lynn to see the best show in London (Activity 3)',
          imagePaths: ['assets/starter_images/unit20_cover.jpg'],
        ),
      ],
    ),
    VocabCategory(
      id: 'cat-20-consolidation-words',
      name: '20: Drought Report & Word Groups',
      bookName: 'Unit 20',
      description:
          'Unit 20 (Pages 108–110): Drought interview vocabulary, odd-one-out words, and word stress.',
      coverImagePath: 'assets/starter_images/u20_2.jpg',
      accessCode: '2002',
      words: [
        VocabWord(
          id: 'w-20-7',
          word: 'villagers',
          phoneticHint: 'About 350 families in the village praying for rain (Activity 4)',
          imagePaths: ['assets/starter_images/u20_2.jpg'],
        ),
        VocabWord(
          id: 'w-20-8',
          word: 'news reporter',
          phoneticHint: 'Interviewer from Cambodia News Radio Network (Activity 4)',
          imagePaths: ['assets/starter_images/u20_2.jpg'],
        ),
        VocabWord(
          id: 'w-20-9',
          word: 'geography',
          phoneticHint: 'School subject — odd one out among leisure activities; stress: ge-OG-ra-phy',
          imagePaths: ['assets/starter_images/u20_2.jpg'],
        ),
        VocabWord(
          id: 'w-20-10',
          word: 'turtle',
          phoneticHint: 'Non-dangerous/non-venomous odd one out vs alligator, scorpion, cheetah; stress: TUR-tle',
          imagePaths: ['assets/starter_images/u20_2.jpg'],
        ),
        VocabWord(
          id: 'w-20-11',
          word: 'interested',
          phoneticHint: 'Positive feeling — odd one out vs embarrassed, frightened, worried; stress: IN-ter-est-ed',
          imagePaths: ['assets/starter_images/u20_2.jpg'],
        ),
        VocabWord(
          id: 'w-20-12',
          word: 'recycling',
          phoneticHint: 'Positive eco-action — odd one out vs deforestation, water pollution, overfishing; stress: re-CY-cling',
          imagePaths: ['assets/starter_images/unit20_cover.jpg'],
        ),
      ],
    ),
  ],
  games: [
    // =========================================================================
    // UNIT 16A GAMES
    // =========================================================================
    const UnitGameDefinition(
      id: 'game_16a_1',
      unitId: '16A',
      gameNumber: 1,
      title: 'Game 16A-1: Present Perfect Experience Sorter (Done vs Never vs Ever)',
      pdfReference: 'Unit 16A • Book Pages 87–88, Activities 2 & 3',
      description:
          'Sort Unit 16A statements into Done / True Experience, Never (Negative), or Ever (Question)!',
      icon: Icons.view_column_rounded,
      cardColor: Color(0xFFEFF6FF),
    ),
    const UnitGameDefinition(
      id: 'game_16a_2',
      unitId: '16A',
      gameNumber: 2,
      title: 'Game 16A-2: Adventure & Two Truths Detective',
      pdfReference: 'Unit 16A • Book Pages 87–88, Activities 1, 2 & 3',
      description:
          'Match adventure phrases, irregular V3 verbs, "been vs gone", and Two Truths & a Lie!',
      icon: Icons.explore_rounded,
      cardColor: Color(0xFFF0FDF4),
    ),
    const UnitGameDefinition(
      id: 'game_16a_3',
      unitId: '16A',
      gameNumber: 3,
      title: 'Game 16A-3: Grammar Extension',
      pdfReference: 'Unit 16A • Grammar Extension',
      description:
          'Present perfect (ever, never, been vs gone, V3) with brand-new sentences!',
      icon: Icons.build_rounded,
      cardColor: Color(0xFFFEF3C7),
    ),
    const UnitGameDefinition(
      id: 'game_16a_4',
      unitId: '16A',
      gameNumber: 4,
      title: 'Game 16A-4: Vocabulary Extension',
      pdfReference: 'Unit 16A • Vocabulary Extension',
      description:
          'Unscramble 10 fresh extended adventure & exploration words!',
      icon: Icons.spellcheck_rounded,
      cardColor: Color(0xFFFAF5FF),
    ),
    const UnitGameDefinition(
      id: 'game_16a_5',
      unitId: '16A',
      gameNumber: 5,
      title: 'Game 16A-5: Read-Along Voice Accuracy (Two Truths & a Lie)',
      pdfReference: 'Unit 16A • Book Page 88, Activity 3A (2 Passages • Accuracy % + pts)',
      description:
          'Read Tim, Channy, Lynn & Kosal\'s Two Truths and a Lie conversation and rules aloud!',
      icon: Icons.record_voice_over_rounded,
      cardColor: Color(0xFFFFF1F2),
    ),

    // =========================================================================
    // UNIT 16B GAMES
    // =========================================================================
    const UnitGameDefinition(
      id: 'game_16b_1',
      unitId: '16B',
      gameNumber: 1,
      title: 'Game 16B-1: Already vs Yet Sorter',
      pdfReference: 'Unit 16B • Book Pages 90–91, Activities 2 & 3',
      description:
          'Sort present perfect sentences into ALREADY (done before now) or YET (negative/question)!',
      icon: Icons.view_column_rounded,
      cardColor: Color(0xFFEFF6FF),
    ),
    const UnitGameDefinition(
      id: 'game_16b_2',
      unitId: '16B',
      gameNumber: 2,
      title: 'Game 16B-2: Giant Ibis & Already/Yet Detective',
      pdfReference: 'Unit 16B • Book Pages 90–91, Activities 1, 2 & 3A',
      description:
          'Check Tim, Lynn, Richard & Channy\'s camp stories and spot why underlined words are wrong!',
      icon: Icons.search_rounded,
      cardColor: Color(0xFFF0FDF4),
    ),
    const UnitGameDefinition(
      id: 'game_16b_3',
      unitId: '16B',
      gameNumber: 3,
      title: 'Game 16B-3: Grammar Extension',
      pdfReference: 'Unit 16B • Grammar Extension',
      description:
          'Already, yet, ever & never in brand-new outdoor & daily-life sentences!',
      icon: Icons.build_rounded,
      cardColor: Color(0xFFFEF3C7),
    ),
    const UnitGameDefinition(
      id: 'game_16b_4',
      unitId: '16B',
      gameNumber: 4,
      title: 'Game 16B-4: Vocabulary Extension',
      pdfReference: 'Unit 16B • Vocabulary Extension',
      description:
          'Unscramble 10 fresh nature, camping, and wildlife words!',
      icon: Icons.spellcheck_rounded,
      cardColor: Color(0xFFFAF5FF),
    ),
    const UnitGameDefinition(
      id: 'game_16b_5',
      unitId: '16B',
      gameNumber: 5,
      title: 'Game 16B-5: Read-Along Voice Accuracy (Camp & Giant Ibis)',
      pdfReference: 'Unit 16B • Book Pages 90–92 (2 Passages • Accuracy % + pts)',
      description:
          'Read the Unit 16B camping dialogues and bird-spotting passage aloud!',
      icon: Icons.record_voice_over_rounded,
      cardColor: Color(0xFFFFF1F2),
    ),

    // =========================================================================
    // UNIT 17A GAMES
    // =========================================================================
    const UnitGameDefinition(
      id: 'game_17a_1',
      unitId: '17A',
      gameNumber: 1,
      title: 'Game 17A-1: Richard\'s Pre-Hike Checklist Sorter',
      pdfReference: 'Unit 17A • Book Page 95, Activity 4A',
      description:
          'Sort all 10 checklist tasks by who did them: Tim or Kosal, Somnang or Richard, Everybody, or Nobody!',
      icon: Icons.view_column_rounded,
      cardColor: Color(0xFFEFF6FF),
    ),
    const UnitGameDefinition(
      id: 'game_17a_2',
      unitId: '17A',
      gameNumber: 2,
      title: 'Game 17A-2: Mondulkiri Hiking Guide Detective',
      pdfReference: 'Unit 17A • Book Pages 93–94, Activities 2A, 2B & 3',
      description:
          'Match all 10 hiking items from Mondulkiri-hike.org and understand negative questions!',
      icon: Icons.hiking_rounded,
      cardColor: Color(0xFFF0FDF4),
    ),
    const UnitGameDefinition(
      id: 'game_17a_3',
      unitId: '17A',
      gameNumber: 3,
      title: 'Game 17A-3: Grammar Extension',
      pdfReference: 'Unit 17A • Grammar Extension',
      description:
          'Surprised negative questions ("Haven\'t you...?", "Hasn\'t she...?") in fresh scenarios!',
      icon: Icons.build_rounded,
      cardColor: Color(0xFFFEF3C7),
    ),
    const UnitGameDefinition(
      id: 'game_17a_4',
      unitId: '17A',
      gameNumber: 4,
      title: 'Game 17A-4: Vocabulary Extension',
      pdfReference: 'Unit 17A • Vocabulary Extension',
      description:
          'Unscramble 10 fresh hiking gear & outdoor safety words!',
      icon: Icons.spellcheck_rounded,
      cardColor: Color(0xFFFAF5FF),
    ),
    const UnitGameDefinition(
      id: 'game_17a_5',
      unitId: '17A',
      gameNumber: 5,
      title: 'Game 17A-5: Read-Along Voice Accuracy (Mondulkiri-hike.org)',
      pdfReference: 'Unit 17A • Book Pages 93 & 95 (2 Passages • Accuracy % + pts)',
      description:
          'Read the Mondulkiri-hike.org safety guide and Richard\'s checklist dialogue aloud!',
      icon: Icons.record_voice_over_rounded,
      cardColor: Color(0xFFFFF1F2),
    ),

    // =========================================================================
    // UNIT 17B GAMES
    // =========================================================================
    const UnitGameDefinition(
      id: 'game_17b_1',
      unitId: '17B',
      gameNumber: 1,
      title: 'Game 17B-1: For vs Since Time Phrase Sorter',
      pdfReference: 'Unit 17B • Book Pages 96–98, Activities 2, 4 & 5',
      description:
          'Sort all 12 time expressions into FOR (amount of time) or SINCE (when it began)!',
      icon: Icons.view_column_rounded,
      cardColor: Color(0xFFEFF6FF),
    ),
    const UnitGameDefinition(
      id: 'game_17b_2',
      unitId: '17B',
      gameNumber: 2,
      title: 'Game 17B-2: Lost in the Forest Rescue Detective',
      pdfReference: 'Unit 17B • Book Pages 96–97, Activities 2, 3 & 4A',
      description:
          'Answer listening questions (1–7), match phone phrases, and check rescue definitions!',
      icon: Icons.phone_in_talk_rounded,
      cardColor: Color(0xFFF0FDF4),
    ),
    const UnitGameDefinition(
      id: 'game_17b_3',
      unitId: '17B',
      gameNumber: 3,
      title: 'Game 17B-3: Grammar Extension',
      pdfReference: 'Unit 17B • Grammar Extension',
      description:
          'Present perfect continuous ("How long...?", for vs since) with brand-new sentences!',
      icon: Icons.build_rounded,
      cardColor: Color(0xFFFEF3C7),
    ),
    const UnitGameDefinition(
      id: 'game_17b_4',
      unitId: '17B',
      gameNumber: 4,
      title: 'Game 17B-4: Vocabulary Extension',
      pdfReference: 'Unit 17B • Vocabulary Extension',
      description:
          'Unscramble 10 fresh phone, rescue & trail-safety words!',
      icon: Icons.spellcheck_rounded,
      cardColor: Color(0xFFFAF5FF),
    ),
    const UnitGameDefinition(
      id: 'game_17b_5',
      unitId: '17B',
      gameNumber: 5,
      title: 'Game 17B-5: Read-Along Voice Accuracy (Forest Rescue Call)',
      pdfReference: 'Unit 17B • Book Pages 96–97, Activity 2 (2 Passages • Accuracy % + pts)',
      description:
          'Read Leakhana, Vicki & Richard\'s forest phone rescue conversation aloud!',
      icon: Icons.record_voice_over_rounded,
      cardColor: Color(0xFFFFF1F2),
    ),

    // =========================================================================
    // UNIT 18 GAMES (REVIEW UNITS 13–17)
    // =========================================================================
    const UnitGameDefinition(
      id: 'game_18_1',
      unitId: '18',
      gameNumber: 1,
      title: 'Game 18-1: Channy & Lynn\'s Checklist Sorter (Already vs Not Yet)',
      pdfReference: 'Unit 18 • Book Page 100, Activity 5',
      description:
          'Sort all 10 Channy & Lynn picture tasks into Already Done (✓) or Not Done Yet (✗)!',
      icon: Icons.view_column_rounded,
      cardColor: Color(0xFFEFF6FF),
    ),
    const UnitGameDefinition(
      id: 'game_18_2',
      unitId: '18',
      gameNumber: 2,
      title: 'Game 18-2: Earth Facts, Dialogues & Race Against Time Detective',
      pdfReference: 'Unit 18 • Book Pages 99–102, Activities 1, 7 & 8',
      description:
          'Master Activity 1 Earth numbers, Activity 7 conversations, and Activity 8 Race Against Time!',
      icon: Icons.public_rounded,
      cardColor: Color(0xFFF0FDF4),
    ),
    const UnitGameDefinition(
      id: 'game_18_3',
      unitId: '18',
      gameNumber: 3,
      title: 'Game 18-3: Grammar Extension',
      pdfReference: 'Unit 18 • Grammar Extension',
      description:
          'Future "will" decisions/promises and present perfect questions in brand-new sentences!',
      icon: Icons.build_rounded,
      cardColor: Color(0xFFFEF3C7),
    ),
    const UnitGameDefinition(
      id: 'game_18_4',
      unitId: '18',
      gameNumber: 4,
      title: 'Game 18-4: Vocabulary Extension',
      pdfReference: 'Unit 18 • Vocabulary Extension',
      description:
          'Unscramble 10 fresh Earth geography & outdoor-review words!',
      icon: Icons.spellcheck_rounded,
      cardColor: Color(0xFFFAF5FF),
    ),
    const UnitGameDefinition(
      id: 'game_18_5',
      unitId: '18',
      gameNumber: 5,
      title: 'Game 18-5: Read-Along Voice Accuracy (Camp Conversations & Facts)',
      pdfReference: 'Unit 18 • Book Pages 99 & 102 (2 Passages • Accuracy % + pts)',
      description:
          'Read Unit 18\'s camping conversations and world geography facts aloud!',
      icon: Icons.record_voice_over_rounded,
      cardColor: Color(0xFFFFF1F2),
    ),

    // =========================================================================
    // UNIT 19 GAMES (CONSOLIDATION)
    // =========================================================================
    const UnitGameDefinition(
      id: 'game_19_1',
      unitId: '19',
      gameNumber: 1,
      title: 'Game 19-1: Disasters, Town Places & Natural Places Sorter',
      pdfReference: 'Unit 19 • Book Page 103, Activity 2A',
      description:
          'Sort all 15 words from Activity 2A into Disasters, Places in a Town, or Natural Places!',
      icon: Icons.view_column_rounded,
      cardColor: Color(0xFFEFF6FF),
    ),
    const UnitGameDefinition(
      id: 'game_19_2',
      unitId: '19',
      gameNumber: 2,
      title: 'Game 19-2: Life Cycles, World Records & Syllables Detective',
      pdfReference: 'Unit 19 • Book Pages 104–106, Activities 3, 5 & 7',
      description:
          'Check life cycle True/False facts, superlatives/-ed/-ing adjectives, and syllable odd-one-out!',
      icon: Icons.biotech_rounded,
      cardColor: Color(0xFFF0FDF4),
    ),
    const UnitGameDefinition(
      id: 'game_19_3',
      unitId: '19',
      gameNumber: 3,
      title: 'Game 19-3: Grammar Extension',
      pdfReference: 'Unit 19 • Grammar Extension',
      description:
          'Modals (must, shouldn\'t, don\'t have to), comparatives/superlatives & -ed/-ing adjectives in fresh sentences!',
      icon: Icons.build_rounded,
      cardColor: Color(0xFFFEF3C7),
    ),
    const UnitGameDefinition(
      id: 'game_19_4',
      unitId: '19',
      gameNumber: 4,
      title: 'Game 19-4: Vocabulary Extension',
      pdfReference: 'Unit 19 • Vocabulary Extension',
      description:
          'Unscramble 10 fresh town, nature & life-cycle words!',
      icon: Icons.spellcheck_rounded,
      cardColor: Color(0xFFFAF5FF),
    ),
    const UnitGameDefinition(
      id: 'game_19_5',
      unitId: '19',
      gameNumber: 5,
      title: 'Game 19-5: Read-Along Voice Accuracy (Tongue Twisters & Records)',
      pdfReference: 'Unit 19 • Book Pages 103 & 105 (2 Passages • Accuracy % + pts)',
      description:
          'Read Unit 19\'s three tongue twisters and animal/volcano world records aloud!',
      icon: Icons.record_voice_over_rounded,
      cardColor: Color(0xFFFFF1F2),
    ),

    // =========================================================================
    // UNIT 20 GAMES (CONSOLIDATION)
    // =========================================================================
    const UnitGameDefinition(
      id: 'game_20_1',
      unitId: '20',
      gameNumber: 1,
      title: 'Game 20-1: Verb Cloud Sorter (Past Simple V2 vs Present Perfect V3 vs Both)',
      pdfReference: 'Unit 20 • Book Page 107, Activity 2',
      description:
          'Sort the Activity 2 verbs into Past Simple (V2), Have/Has Present Perfect (V3), or Both!',
      icon: Icons.view_column_rounded,
      cardColor: Color(0xFFEFF6FF),
    ),
    const UnitGameDefinition(
      id: 'game_20_2',
      unitId: '20',
      gameNumber: 2,
      title: 'Game 20-2: Tim\'s Adventure & Odd-One-Out Detective',
      pdfReference: 'Unit 20 • Book Pages 107–110, Activities 1, 3, 5 & 8',
      description:
          'Choose Past Simple vs Present Perfect in Tim\'s story, master for/since/already/yet/ever/never, and spot odd-one-out words!',
      icon: Icons.auto_stories_rounded,
      cardColor: Color(0xFFF0FDF4),
    ),
    const UnitGameDefinition(
      id: 'game_20_3',
      unitId: '20',
      gameNumber: 3,
      title: 'Game 20-3: Grammar Extension',
      pdfReference: 'Unit 20 • Grammar Extension',
      description:
          'Past simple vs present perfect, reported speech & "I\'ll" offers in brand-new sentences!',
      icon: Icons.build_rounded,
      cardColor: Color(0xFFFEF3C7),
    ),
    const UnitGameDefinition(
      id: 'game_20_4',
      unitId: '20',
      gameNumber: 4,
      title: 'Game 20-4: Vocabulary Extension',
      pdfReference: 'Unit 20 • Vocabulary Extension',
      description:
          'Unscramble 10 fresh weather, news & travel words!',
      icon: Icons.spellcheck_rounded,
      cardColor: Color(0xFFFAF5FF),
    ),
    const UnitGameDefinition(
      id: 'game_20_5',
      unitId: '20',
      gameNumber: 5,
      title: 'Game 20-5: Read-Along Voice Accuracy (Tim\'s Story & Drought Report)',
      pdfReference: 'Unit 20 • Book Pages 108–109, Activities 3 & 4 (2 Passages • Accuracy % + pts)',
      description:
          'Read Tim\'s U.K. & Mondulkiri adventure story and the drought news interview aloud!',
      icon: Icons.record_voice_over_rounded,
      cardColor: Color(0xFFFFF1F2),
    ),
  ],
  gameSpecsById: {
    // =========================================================================
    // UNIT 16A GAME SPECS
    // =========================================================================
    'game_16a_1': const SorterGameSpec(
      title: 'Present Perfect Experience Sorter',
      subtitle: 'Unit 16A • Book Pages 87–88 (Activities 2, 3 & Focus Box)',
      instructions:
          'Sort each Unit 16A sentence into Done / True Experience, Never (hasn\'t happened), or Ever (experience question).',
      completionTitle: 'Experiences Sorted!',
      completionSubtitle:
          'You sorted positive, never, and ever present perfect sentences from Unit 16A!',
      autoSpeakOnShow: true,
      categories: [
        SorterCategory(
          id: 'done',
          label: 'Done / True Experience',
          colorHex: '#10B981',
          iconName: 'check',
        ),
        SorterCategory(
          id: 'never',
          label: 'Never (Hasn\'t Happened)',
          colorHex: '#EF4444',
          iconName: 'block',
        ),
        SorterCategory(
          id: 'ever',
          label: 'Ever (Experience Question)',
          colorHex: '#4F46E5',
          iconName: 'help',
        ),
      ],
      items: [
        SorterItem(
          text: 'Channy has been scuba diving.',
          hint: 'Activity 3A #3: True! She went scuba diving last December.',
          correctCategoryId: 'done',
        ),
        SorterItem(
          text: 'Tim has never seen a ghost.',
          hint: 'Activity 3A #1: Tim lied — he has never seen one.',
          correctCategoryId: 'never',
        ),
        SorterItem(
          text: 'Have Kosal and Channy ever built a wooden house?',
          hint: 'Activity 3B #4: Question with "ever" about any time in the past.',
          correctCategoryId: 'ever',
        ),
        SorterItem(
          text: 'Lynn has ridden a horse.',
          hint: 'Activity 3B #5: True experience from Two Truths and a Lie.',
          correctCategoryId: 'done',
        ),
        SorterItem(
          text: 'Tim has never fought a bear.',
          hint: 'Activity 3B #1: Negative experience using "never".',
          correctCategoryId: 'never',
        ),
        SorterItem(
          text: 'Have you ever eaten crocodile meat?',
          hint: 'Audioscript: Tim asks Channy about any time in the past.',
          correctCategoryId: 'ever',
        ),
        SorterItem(
          text: 'Lynn has built a den.',
          hint: 'Activity 3A #4: True! She built a den.',
          correctCategoryId: 'done',
        ),
        SorterItem(
          text: 'Channy has never swum across a lake.',
          hint: 'Activity 3B #3: She is not a strong enough swimmer.',
          correctCategoryId: 'never',
        ),
        SorterItem(
          text: 'Have you ever caught a wild animal?',
          hint: 'Activity 4 #3 (corrected): "ever" in a present perfect question.',
          correctCategoryId: 'ever',
        ),
        SorterItem(
          text: 'Kosal has played water volleyball.',
          hint: 'Activity 3A #7: True! What was false was the boat racing competition.',
          correctCategoryId: 'done',
        ),
      ],
    ),
    'game_16a_2': const QuizDetectiveGameSpec(
      title: 'Adventure & Two Truths Detective',
      subtitle: 'Unit 16A • Book Pages 87–88 (Activities 1, 2 & 3)',
      instructions:
          'Use Unit 16A\'s pictures, V3 table, and Two Truths & a Lie audioscript to pick the right answer.',
      completionTitle: 'Unit 16A Detective Complete!',
      completionSubtitle:
          'You mastered Unit 16A adventure phrases, irregular V3 verbs, and been vs gone!',
      referenceBannerText:
          'Focus: "been" = went and returned ("I\'ve been scuba diving"). "gone" = went and is still there.',
      items: [
        QuizDetectiveItem(
          clueText: 'Activity 1: Combine verbs (become, ride, go, fight, get, see, eat, meet) with the nouns.',
          question: 'Which verb in Activity 1 is used TWO times?',
          choices: [
            'go (go skiing & go skydiving)',
            'eat (eat a camel & eat a ghost)',
            'ride (ride a bear & ride lost)',
            'meet (meet lost & meet skiing)',
          ],
          correctIndex: 0,
          explanation: 'Activity 1 TG: "go skiing" and "go skydiving" both use "go".',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2A: Find the past participle (V3) of irregular verbs.',
          question: 'What is the past participle (V3) of "ride" and "fight"?',
          choices: [
            'ridden and fought',
            'rode and fighted',
            'rided and fought',
            'ridden and fighted',
          ],
          correctIndex: 0,
          explanation: 'Activity 2A Answers: ride -> ridden; fight -> fought.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2B: Write the base forms (V1) of the other past participles.',
          question: 'Which V3 -> V1 pair is 100% accurate?',
          choices: [
            'caught -> catch; chosen -> choose',
            'caught -> caught; chosen -> chose',
            'swum -> swam; told -> telled',
            'built -> builded; won -> winned',
          ],
          correctIndex: 0,
          explanation: 'Activity 2B Answers: 4. caught: catch; 5. chosen: choose.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3A Audioscript: Tim says "I\'ve seen a ghost. I\'ve never fought a bear. I\'ve never eaten crocodile meat."',
          question: 'Which sentence was Tim\'s LIE?',
          choices: [
            'Tim has seen a ghost. (FALSE — he has never seen a ghost)',
            'Tim has never fought a bear.',
            'Tim has never eaten crocodile meat.',
            'Tim likes playing Two Truths and a Lie.',
          ],
          correctIndex: 0,
          explanation: 'Activity 3A #1: FALSE — He has never seen a ghost.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3A Audioscript: Lynn tells her 3 sentences and Channy/Kosal/Tim guess.',
          question: 'What did Lynn say was TRUE vs FALSE?',
          choices: [
            'She has built a den (TRUE), but has never gone star gazing (TRUE).',
            'She has never built a den, and has gone star gazing.',
            'She has never ridden a horse.',
            'She has won a boat racing competition.',
          ],
          correctIndex: 0,
          explanation: 'Activity 3A #4 & #5: 4. F She has built a den; 5. T Lynn has never gone star gazing.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3A #6 & #7: Kosal says he won a boat racing competition, played water volleyball, and learned how to make a fire.',
          question: 'Which statement about Kosal is TRUE?',
          choices: [
            'He has never won a boat racing competition, and he HAS played water volleyball.',
            'He has won a boat racing competition twice.',
            'He has never played water volleyball.',
            'He didn\'t know how to make the fire.',
          ],
          correctIndex: 0,
          explanation: 'Activity 3A #6 & #7: 6. F He has never won; 7. F He has played water volleyball.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3C Question 1: Why do we use "never"?',
          question: 'Choose the right meaning of "never" in present perfect:',
          choices: [
            'to show something hasn\'t happened or you haven\'t done it',
            'to show that something happened yesterday at 5 p.m.',
            'to show that something has happened many times',
            'to ask a polite request',
          ],
          correctIndex: 0,
          explanation: 'Activity 3C #1: b. to show something hasn\'t happened or you haven\'t done it.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3C Question 2: Why do we use "ever"?',
          question: 'Choose the right meaning of "ever" in present perfect:',
          choices: [
            'to show that something can happen at any time in the past',
            'to show an exact time in the past',
            'to make a double negative with "not"',
            'to describe a future plan next month',
          ],
          correctIndex: 0,
          explanation: 'Activity 3C #2: a. to show that something can happen at any time in the past.',
        ),
        QuizDetectiveItem(
          clueText: 'Focus on been or gone (Page 87 TG): "If you have gone somewhere and have returned..."',
          question: 'Which sentence means "I visited for scuba diving and I am back home now"?',
          choices: [
            'I\'ve been scuba diving.',
            'I\'ve gone scuba diving.',
            'I\'ve never scuba diving.',
            'I\'m gone scuba diving.',
          ],
          correctIndex: 0,
          explanation: 'Focus Box: "been" = gone somewhere and returned; "gone" = still there.',
        ),
        QuizDetectiveItem(
          clueText: 'Focus on the use of never (Page 88 TG): "Never is not + ever."',
          question: 'Why is "I haven\'t never fought a bear" wrong?',
          choices: [
            'We don\'t use not + never because it creates a double negative.',
            'Because "fought" should be "fighted".',
            'Because "never" only goes at the end of a sentence.',
            'Because "haven\'t" cannot be used with "I".',
          ],
          correctIndex: 0,
          explanation: 'Focus Box: We don\'t use not + never because the sentence will have a double negative meaning.',
        ),
      ],
    ),
    'game_16a_3': const SentenceBuilderGameSpec(
      title: 'Grammar Extension',
      subtitle: 'Unit 16A • Grammar Extension',
      instructions:
          'Build or choose the accurate sentence using present perfect (ever, never, been vs gone, and V3) with brand-new sentences!',
      completionTitle: 'Grammar Extension Complete!',
      completionSubtitle:
          'You mastered present perfect experiences!',
      items: [
        SentenceBuilderItem(
          prompt: 'Build an experience question with "ever" + "travel":',
          wordTiles: ['Have', 'you', 'ever', 'travelled', 'by', 'night', 'train?'],
          answerSentence: 'Have you ever travelled by night train?',
          explanation: 'Use "Have + subject + ever + V3" to ask about any time in the past.',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the sentence with NO double-negative mistake:',
          choiceOptions: [
            'Sophy has never flown in a helicopter.',
            'Sophy hasn\'t never flown in a helicopter.',
            'Sophy has never flew in a helicopter.',
            'Sophy have never flown in a helicopter.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'Sophy has never flown in a helicopter.',
          explanation: 'Never = not ever, so use "has never + V3 (flown)" without "not".',
        ),
        SentenceBuilderItem(
          prompt: 'Dara went to Battambang yesterday and is still there now. Choose the right verb:',
          choiceOptions: [
            'Dara has been to Battambang, so he is in class today.',
            'Dara has gone to Battambang, so he isn\'t here today.',
            'Dara has went to Battambang this morning.',
            'Dara is gone to Battambang yesterday.',
          ],
          correctChoiceIndex: 1,
          answerSentence: 'Dara has gone to Battambang, so he isn\'t here today.',
          explanation: 'Use "has gone" when someone went somewhere and has not returned yet.',
        ),
        SentenceBuilderItem(
          prompt: 'Build a sentence showing Bora visited Siem Reap and returned home:',
          wordTiles: ['Bora', 'has', 'been', 'to', 'the', 'museum', 'twice.'],
          answerSentence: 'Bora has been to the museum twice.',
          explanation: 'Use "has been" when someone visited a place and came back.',
        ),
        SentenceBuilderItem(
          prompt: 'Fix the V2/V3 error in "My cousin has never drove a boat.":',
          choiceOptions: [
            'My cousin has never drive a boat.',
            'My cousin hasn\'t never driven a boat.',
            'My cousin has never driven a boat.',
            'My cousin have never driven a boat.',
          ],
          correctChoiceIndex: 2,
          answerSentence: 'My cousin has never driven a boat.',
          explanation: 'drive -> drove (V2) -> driven (V3). Singular subject takes "has".',
        ),
        SentenceBuilderItem(
          prompt: 'Build a question asking if Maya has broken a bone:',
          wordTiles: ['Has', 'Maya', 'ever', 'broken', 'her', 'arm?'],
          answerSentence: 'Has Maya ever broken her arm?',
          explanation: 'break -> broke -> broken (V3). Use "Has + singular subject + ever + V3".',
        ),
        SentenceBuilderItem(
          prompt: 'Fix the mistake in "Have your parents ever sang on stage?":',
          choiceOptions: [
            'Has your parents ever sung on stage?',
            'Have your parents ever sing on stage?',
            'Have your parents never sang on stage?',
            'Have your parents ever sung on stage?',
          ],
          correctChoiceIndex: 3,
          answerSentence: 'Have your parents ever sung on stage?',
          explanation: 'sing -> sang (V2) -> sung (V3). Plural "parents" takes "Have".',
        ),
        SentenceBuilderItem(
          prompt: 'Build a "never" sentence with the V3 of "wear":',
          wordTiles: ['Nary', 'has', 'never', 'worn', 'hiking', 'boots.'],
          answerSentence: 'Nary has never worn hiking boots.',
          explanation: 'wear -> wore (V2) -> worn (V3).',
        ),
        SentenceBuilderItem(
          prompt: 'Build a sentence using the V3 of "write":',
          wordTiles: ['Leo', 'has', 'written', 'three', 'travel', 'stories.'],
          answerSentence: 'Leo has written three travel stories.',
          explanation: 'write -> wrote (V2) -> written (V3).',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the accurate sentence about visiting an island:',
          choiceOptions: [
            'We have never swam in a cold ocean before.',
            'We have never swum in a deep canyon river.',
            'We haven\'t never swum in a canyon river.',
            'We has never swum in a canyon river.',
          ],
          correctChoiceIndex: 1,
          answerSentence: 'We have never swum in a deep canyon river.',
          explanation: 'swim -> swam (V2) -> swum (V3), and "we" takes "have never".',
        ),
      ],
    ),
    'game_16a_4': const WordScrambleGameSpec(
      title: 'Vocabulary Extension',
      subtitle: 'Unit 16A • Vocabulary Extension',
      instructions:
          'Unscramble 10 fresh adventure and exploration words!',
      completionTitle: 'Vocabulary Extension Complete!',
      completionSubtitle:
          'You unscrambled all 10 extended adventure words!',
      items: [
        WordScrambleItem(
          targetWord: 'snorkel',
          clue: 'Tube used to breathe while swimming face-down in shallow sea water',
          meaning: 'breathing tube for swimming',
          iconName: 'trip',
        ),
        WordScrambleItem(
          targetWord: 'kayak',
          clue: 'Small narrow boat moved with a double paddle on a river or lake',
          meaning: 'narrow river boat',
          iconName: 'trip',
        ),
        WordScrambleItem(
          targetWord: 'canyon',
          clue: 'Deep valley with steep rock walls and often a river at the bottom',
          meaning: 'deep rocky gorge',
          iconName: 'map',
        ),
        WordScrambleItem(
          targetWord: 'voyage',
          clue: 'Long journey across the sea or to a distant place',
          meaning: 'long sea journey',
          iconName: 'globe',
        ),
        WordScrambleItem(
          targetWord: 'explorer',
          clue: 'Person who travels to unknown places to discover new things',
          meaning: 'adventurous traveller',
          iconName: 'person',
        ),
        WordScrambleItem(
          targetWord: 'campfire',
          clue: 'Outdoor fire built at a camp for cooking or keeping warm',
          meaning: 'outdoor camp blaze',
          iconName: 'star',
        ),
        WordScrambleItem(
          targetWord: 'sailor',
          clue: 'Person who works on a ship or sails a boat',
          meaning: 'boat crew member',
          iconName: 'person',
        ),
        WordScrambleItem(
          targetWord: 'passport',
          clue: 'Official travel booklet needed to visit another country',
          meaning: 'international travel ID',
          iconName: 'trip',
        ),
        WordScrambleItem(
          targetWord: 'souvenir',
          clue: 'Small gift or object bought on a trip to remember a place',
          meaning: 'travel keepsake',
          iconName: 'star',
        ),
        WordScrambleItem(
          targetWord: 'parachute',
          clue: 'Large cloth canopy that slows you down safely when jumping from a plane',
          meaning: 'skydiving canopy',
          iconName: 'trip',
        ),
      ],
    ),

    // =========================================================================
    // UNIT 16B GAME SPECS
    // =========================================================================
    'game_16b_1': const SorterGameSpec(
      title: 'Already vs Yet Sorter',
      subtitle: 'Unit 16B • Book Pages 90–91 (Look Box & Activities 2–4)',
      instructions:
          'Tap whether each sentence uses ALREADY (positive, happened before now) or YET (negative or question).',
      completionTitle: 'Already & Yet Mastered!',
      completionSubtitle:
          'You sorted all 10 Unit 16B sentences between already and yet!',
      autoSpeakOnShow: true,
      categories: [
        SorterCategory(
          id: 'already',
          label: 'Already (Positive)',
          colorHex: '#10B981',
          iconName: 'check',
        ),
        SorterCategory(
          id: 'yet',
          label: 'Yet (Negative / Question)',
          colorHex: '#F59E0B',
          iconName: 'help',
        ),
      ],
      items: [
        SorterItem(
          text: 'I\'ve already caught three fish!',
          hint: 'Tim (Activity 2A #1): Positive sentence, between have and caught.',
          correctCategoryId: 'already',
        ),
        SorterItem(
          text: 'I haven\'t learned how to fish yet.',
          hint: 'Kosal (Activity 2A #3): Negative sentence, at the end.',
          correctCategoryId: 'yet',
        ),
        SorterItem(
          text: 'Haven\'t you eaten lunch yet?',
          hint: 'Vicki (Activity 2A #4): Question, at the end.',
          correctCategoryId: 'yet',
        ),
        SorterItem(
          text: 'You have already seen our national bird!',
          hint: 'Channy (Activity 2A #7): Positive sentence about Lynn seeing a giant ibis.',
          correctCategoryId: 'already',
        ),
        SorterItem(
          text: 'Why haven\'t you two changed your clothes yet?',
          hint: 'Leakhana (Activity 2A #5): Negative question, at the end.',
          correctCategoryId: 'yet',
        ),
        SorterItem(
          text: 'Have you spotted any birds yet?',
          hint: 'Channy (Activity 2A #6): Question, at the end.',
          correctCategoryId: 'yet',
        ),
        SorterItem(
          text: 'I have already been skiing.',
          hint: 'Activity 3B #1: Corrected positive sentence with already.',
          correctCategoryId: 'already',
        ),
        SorterItem(
          text: 'She hasn\'t caught a rabbit yet.',
          hint: 'Activity 3B #2: Corrected negative sentence with yet.',
          correctCategoryId: 'yet',
        ),
        SorterItem(
          text: 'They have already had breakfast.',
          hint: 'Activity 3B #3: Corrected positive sentence with already.',
          correctCategoryId: 'already',
        ),
        SorterItem(
          text: 'You\'re too late. John has already gone water skiing.',
          hint: 'Activity 4 #4: Positive sentence with already.',
          correctCategoryId: 'already',
        ),
      ],
    ),
    'game_16b_2': const QuizDetectiveGameSpec(
      title: 'Giant Ibis & Already/Yet Detective',
      subtitle: 'Unit 16B • Book Pages 90–91 (Activities 1, 2 & 3A)',
      instructions:
          'Check the Unit 16B listening conversations and Look Box rules to choose the best answer.',
      completionTitle: 'Unit 16B Detective Complete!',
      completionSubtitle:
          'You nailed every listening detail and Look Box rule in Unit 16B!',
      referenceBannerText:
          'Look Box: Put "already" between have/has and the main verb in positive sentences; put "yet" at the end of negatives and questions.',
      items: [
        QuizDetectiveItem(
          clueText: 'Activity 2A Audioscript: Tim and Kosal are talking about fishing.',
          question: 'Who has already caught three fish?',
          choices: [
            'Tim has already caught three fish.',
            'Kosal has already caught three fish.',
            'Lynn has already caught three fish.',
            'Richard has already caught three fish.',
          ],
          correctIndex: 0,
          explanation: 'Activity 2B #1: Tim has already caught three fish.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2A Audioscript: Lynn says "Mum, I\'m hungry."',
          question: 'What hasn\'t made Lynn feel full?',
          choices: [
            'Camping food has never made Lynn feel full.',
            'Three fish haven\'t made Lynn feel full.',
            'Dinner hasn\'t made Lynn feel full.',
            'Fruit hasn\'t made Lynn feel full.',
          ],
          correctIndex: 0,
          explanation: 'Activity 2B #2: Camping food has never made Lynn feel full.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2A Audioscript: Leakhana asks why Somnang and Richard haven\'t changed their wet clothes.',
          question: 'Who hasn\'t swum across a river yet?',
          choices: [
            'Richard hasn\'t swum across a river yet.',
            'Somnang hasn\'t swum across a river yet.',
            'Channy hasn\'t swum across a river yet.',
            'Tim hasn\'t swum across a river yet.',
          ],
          correctIndex: 0,
          explanation: 'Activity 2B #3: Richard hasn\'t swum across a river yet.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2A Audioscript: Channy says "You\'ve sat here for almost an hour."',
          question: 'Who has sat for nearly an hour, and what national bird did she see?',
          choices: [
            'Lynn has sat for nearly an hour, and she saw a giant ibis.',
            'Channy has sat for nearly an hour, and she saw a peacock.',
            'Kosal has sat for nearly an hour, and he saw an eagle.',
            'Vicki has sat for nearly an hour, and she saw a parrot.',
          ],
          correctIndex: 0,
          explanation: 'Activity 2B #4 & Audioscript: Lynn sat for nearly an hour and saw a giant ibis (Cambodia\'s national bird).',
        ),
        QuizDetectiveItem(
          clueText: 'Look Box (Page 91): Complete "We put already between ___ and the main verb."',
          question: 'Where does "already" go in a positive present perfect sentence?',
          choices: [
            'between have/has and the main verb (V3)',
            'at the very end of a negative sentence',
            'before the subject at the start',
            'only inside questions',
          ],
          correctIndex: 0,
          explanation: 'Look Box: "We put already between have/has and the main verb. For example, I\'ve already caught three fish!"',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3A #1: "I have yet been skiing." (underlined: yet)',
          question: 'Why is "yet" wrong in "I have yet been skiing."?',
          choices: [
            '"yet" is used in negative sentences and questions, not positive sentences (use "already").',
            '"yet" must go before "have".',
            '"been" should be "gone".',
            '"skiing" is not a sport.',
          ],
          correctIndex: 0,
          explanation: 'Activity 3A TG: "yet" is used in negative sentences and questions, not positive sentences where the action happened.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3A #2: "She hasn\'t caught already a rabbit." (underlined: already)',
          question: 'Why is "already" wrong in "She hasn\'t caught already a rabbit."?',
          choices: [
            '"already" is for positive sentences; negative sentences need "yet" at the end.',
            '"hasn\'t" should be "haven\'t".',
            '"already" goes before "She".',
            '"caught" should be "catch".',
          ],
          correctIndex: 0,
          explanation: 'Activity 3A TG: "already" is used in a positive sentence after have/has; negative uses "yet" at the end.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3A #5 & #6: "Have they yet eaten dinner?" / "I yet haven\'t made a fire."',
          question: 'Where must "yet" be placed in sentences #5 and #6?',
          choices: [
            'at the end of the sentence or question',
            'before "have" or "haven\'t"',
            'right after the subject',
            'between "haven\'t" and "made"',
          ],
          correctIndex: 0,
          explanation: 'Activity 3A TG: "5 and 6: yet stays at the end of the sentence or question."',
        ),
      ],
    ),
    'game_16b_3': const SentenceBuilderGameSpec(
      title: 'Grammar Extension',
      subtitle: 'Unit 16B • Grammar Extension',
      instructions:
          'Build or choose the accurate sentence using already, yet, ever & never in brand-new situations!',
      completionTitle: 'Grammar Extension Complete!',
      completionSubtitle:
          'You placed already, yet, ever & never accurately!',
      items: [
        SentenceBuilderItem(
          prompt: 'Build a positive sentence saying Rith finished setting up his tent earlier than expected:',
          wordTiles: ['Rith', 'has', 'already', 'put', 'up', 'his', 'tent.'],
          answerSentence: 'Rith has already put up his tent.',
          explanation: 'Put "already" between "has" and the past participle "put".',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the right negative sentence with "yet":',
          choiceOptions: [
            'The tour guide hasn\'t arrived yet at the gate.',
            'The tour guide hasn\'t arrived at the gate yet.',
            'The tour guide hasn\'t already arrived at the gate.',
            'The tour guide yet hasn\'t arrived at the gate.',
          ],
          correctChoiceIndex: 1,
          answerSentence: 'The tour guide hasn\'t arrived at the gate yet.',
          explanation: 'In negative present perfect sentences, "yet" goes at the end.',
        ),
        SentenceBuilderItem(
          prompt: 'Ask if Hana has packed her raincoat before the hike:',
          wordTiles: ['Has', 'Hana', 'packed', 'her', 'raincoat', 'yet?'],
          answerSentence: 'Has Hana packed her raincoat yet?',
          explanation: 'In questions, "yet" goes at the end: "Has + subject + V3 ... yet?"',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the sentence that correctly contrasts "already" and "yet":',
          choiceOptions: [
            'I\'ve already washed the bowls, but I haven\'t dried them yet.',
            'I\'ve yet washed the bowls, but I haven\'t dried them already.',
            'I\'ve washed already the bowls, but I haven\'t dried them yet.',
            'I\'ve already washed the bowls, but I didn\'t dried them yet.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'I\'ve already washed the bowls, but I haven\'t dried them yet.',
          explanation: 'Positive uses "already" after have/\'ve; negative uses "yet" at the end.',
        ),
        SentenceBuilderItem(
          prompt: 'Build a sentence saying Ken has never paddled a canoe:',
          wordTiles: ['Ken', 'has', 'never', 'paddled', 'a', 'wooden', 'canoe.'],
          answerSentence: 'Ken has never paddled a wooden canoe.',
          explanation: 'Use "has never + V3" (no "not" before "never").',
        ),
        SentenceBuilderItem(
          prompt: 'Build a surprised negative question asking why they haven\'t left:',
          wordTiles: ['Why', 'haven\'t', 'they', 'bought', 'the', 'tickets', 'yet?'],
          answerSentence: 'Why haven\'t they bought the tickets yet?',
          explanation: 'Wh-word + haven\'t + subject + V3 + ... + yet?',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the correct reply to "Have you seen the waterfall?":',
          choiceOptions: [
            'Yes, we\'ve seen it yet this morning.',
            'Yes, we\'ve seen already it.',
            'Yes, we\'ve already seen it twice!',
            'No, we\'ve already seen it.',
          ],
          correctChoiceIndex: 2,
          answerSentence: 'Yes, we\'ve already seen it twice!',
          explanation: 'Positive reply uses "have/\'ve + already + V3".',
        ),
        SentenceBuilderItem(
          prompt: 'Build an "ever" question about spotting an eagle:',
          wordTiles: ['Have', 'you', 'ever', 'spotted', 'a', 'wild', 'eagle?'],
          answerSentence: 'Have you ever spotted a wild eagle?',
          explanation: 'Use "ever" in questions about life experiences.',
        ),
        SentenceBuilderItem(
          prompt: 'Fix the word order in "The campers have cooked dinner already not.":',
          choiceOptions: [
            'The campers haven\'t cooked dinner yet.',
            'The campers haven\'t cooked yet dinner.',
            'The campers have not already cooked dinner.',
            'The campers yet haven\'t cooked dinner.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'The campers haven\'t cooked dinner yet.',
          explanation: 'Negative sentences use "haven\'t + V3 ... yet" at the end.',
        ),
        SentenceBuilderItem(
          prompt: 'Build a positive sentence with "already" + V3 of "choose":',
          wordTiles: ['Maya', 'has', 'already', 'chosen', 'a', 'quiet', 'campsite.'],
          answerSentence: 'Maya has already chosen a quiet campsite.',
          explanation: 'choose -> chosen (V3), with "already" between "has" and "chosen".',
        ),
      ],
    ),
    'game_16b_4': const WordScrambleGameSpec(
      title: 'Vocabulary Extension',
      subtitle: 'Unit 16B • Vocabulary Extension',
      instructions:
          'Unscramble 10 fresh nature, camping & wildlife words!',
      completionTitle: 'Vocabulary Extension Complete!',
      completionSubtitle:
          'You unscrambled all 10 extended outdoor & wildlife words!',
      items: [
        WordScrambleItem(
          targetWord: 'binoculars',
          clue: 'Two-lens optical tool held to your eyes to watch distant birds or animals',
          meaning: 'bird-watching glasses',
          iconName: 'star',
        ),
        WordScrambleItem(
          targetWord: 'waterfall',
          clue: 'Place where a river drops steeply over rocks into a pool below',
          meaning: 'falling river cascade',
          iconName: 'globe',
        ),
        WordScrambleItem(
          targetWord: 'stream',
          clue: 'Small narrow river of clear flowing water in a forest',
          meaning: 'small forest river',
          iconName: 'map',
        ),
        WordScrambleItem(
          targetWord: 'wildlife',
          clue: 'Wild animals, birds, and insects living freely in nature',
          meaning: 'wild animals in nature',
          iconName: 'star',
        ),
        WordScrambleItem(
          targetWord: 'feather',
          clue: 'Light soft covering on a bird\'s wing or body',
          meaning: 'bird wing covering',
          iconName: 'star',
        ),
        WordScrambleItem(
          targetWord: 'lantern',
          clue: 'Portable lamp with a handle used to light up a tent at night',
          meaning: 'hanging camp light',
          iconName: 'trip',
        ),
        WordScrambleItem(
          targetWord: 'hammock',
          clue: 'Hanging cloth bed tied between two trees for resting',
          meaning: 'swinging tree bed',
          iconName: 'trip',
        ),
        WordScrambleItem(
          targetWord: 'trail',
          clue: 'Narrow walking path through a forest or mountain area',
          meaning: 'forest walking path',
          iconName: 'map',
        ),
        WordScrambleItem(
          targetWord: 'meadow',
          clue: 'Open green field of grass and wildflowers near a wood',
          meaning: 'grassy open field',
          iconName: 'globe',
        ),
        WordScrambleItem(
          targetWord: 'eagle',
          clue: 'Large strong bird of prey with sharp eyes and wide wings',
          meaning: 'large hunting bird',
          iconName: 'star',
        ),
      ],
    ),

    // =========================================================================
    // UNIT 17A GAME SPECS
    // =========================================================================
    'game_17a_1': const SorterGameSpec(
      title: 'Richard\'s Pre-Hike Checklist Sorter',
      subtitle: 'Unit 17A • Book Page 95 (Activity 4A Audioscript)',
      instructions:
          'Sort all 10 tasks from Richard\'s checklist by who did them: Tim or Kosal, Somnang or Richard, Everybody, or Nobody!',
      completionTitle: 'Checklist 100% Verified!',
      completionSubtitle:
          'You sorted all 10 pre-hike tasks from Richard\'s Mondulkiri checklist!',
      autoSpeakOnShow: true,
      categories: [
        SorterCategory(
          id: 'tim_kosal',
          label: 'Tim or Kosal',
          colorHex: '#2563EB',
          iconName: 'person',
        ),
        SorterCategory(
          id: 'somnang_richard',
          label: 'Somnang or Richard',
          colorHex: '#059669',
          iconName: 'check',
        ),
        SorterCategory(
          id: 'everybody',
          label: 'Everybody',
          colorHex: '#D97706',
          iconName: 'star',
        ),
        SorterCategory(
          id: 'nobody',
          label: 'Nobody (Not Done Yet)',
          colorHex: '#DC2626',
          iconName: 'warning',
        ),
      ],
      items: [
        SorterItem(
          text: '1. fill the water bottles',
          hint: 'Tim says: "Yes, I\'ve already done that."',
          correctCategoryId: 'tim_kosal',
        ),
        SorterItem(
          text: '2. buy snack bars',
          hint: 'Tim went to the market this morning and bought snack bars.',
          correctCategoryId: 'tim_kosal',
        ),
        SorterItem(
          text: '3. look at the map',
          hint: 'Kosal looked at the map and already planned a route.',
          correctCategoryId: 'tim_kosal',
        ),
        SorterItem(
          text: '4. find the compass',
          hint: 'Somnang found the compass in their tent.',
          correctCategoryId: 'somnang_richard',
        ),
        SorterItem(
          text: '5. turn on the GPS on the phone',
          hint: 'Somnang asks and Richard, Kosal & Tim all answer "No."',
          correctCategoryId: 'nobody',
        ),
        SorterItem(
          text: '6. check the first-aid kit',
          hint: 'Audioscript & TG key 1: Richard says "Well, I\'ve checked the first-aid kit and that\'s OK."',
          correctCategoryId: 'somnang_richard',
        ),
        SorterItem(
          text: '7. get a sunhat',
          hint: 'Kosal went to the market with Tim and bought a sunhat.',
          correctCategoryId: 'tim_kosal',
        ),
        SorterItem(
          text: '8. put on sunscreen',
          hint: 'Richard, Kosal, Tim & Somnang have all put on sunscreen.',
          correctCategoryId: 'everybody',
        ),
        SorterItem(
          text: '9. bring a jacket',
          hint: 'Somnang, Kosal, Richard & Tim have all brought jackets.',
          correctCategoryId: 'everybody',
        ),
        SorterItem(
          text: '10. pack the backpacks',
          hint: 'Richard says: "We haven\'t turned on the GPS or packed the backpacks yet."',
          correctCategoryId: 'nobody',
        ),
      ],
    ),
    'game_17a_2': const QuizDetectiveGameSpec(
      title: 'Mondulkiri Hiking Guide Detective',
      subtitle: 'Unit 17A • Book Pages 93–94 (Activities 2A, 2B & 3)',
      instructions:
          'Use the Mondulkiri-hike.org website and Activity 2B pictures to answer each question.',
      completionTitle: 'Hiking Guide Complete!',
      completionSubtitle:
          'You mastered every Mondulkiri hiking item and negative question rule!',
      referenceBannerText:
          'Focus: Positive question = normal ("Have you bought a sunhat?"). Negative question = surprised/annoyed ("Haven\'t you bought a sunhat?").',
      items: [
        QuizDetectiveItem(
          clueText: 'Mondulkiri-hike.org Paragraph 2: "You must wear real walking boots."',
          question: 'Why must hikers wear real walking boots in Mondulkiri?',
          choices: [
            'Because other shoes are not strong enough.',
            'Because walking boots keep your arms free.',
            'Because they include a compass.',
            'Because they protect you from mosquitoes.',
          ],
          correctIndex: 0,
          explanation: 'Page 93: "You must wear real walking boots. Other shoes are not strong enough."',
        ),
        QuizDetectiveItem(
          clueText: 'Mondulkiri-hike.org Paragraph 2: "make sure you bring a small backpack."',
          question: 'Why is a small backpack better than other bags?',
          choices: [
            'Other bags are difficult to carry and you need to have your arms free.',
            'Small backpacks have built-in water bottles.',
            'Other bags are too colourful for the forest.',
            'Small backpacks keep your head cool.',
          ],
          correctIndex: 0,
          explanation: 'Page 93: "Other bags are difficult to carry and you need to have your arms free."',
        ),
        QuizDetectiveItem(
          clueText: 'Mondulkiri-hike.org Paragraph 3: "Always bring a GPS device, such as phone with Google Maps."',
          question: 'Why do you STILL need a paper map and a compass even if you have a GPS phone?',
          choices: [
            'Because in some places there is no phone service.',
            'Because a compass charges your phone.',
            'Because Google Maps only works at night.',
            'Because paper maps are warmer than jackets.',
          ],
          correctIndex: 0,
          explanation: 'Page 93: "In some places there is no phone service, so you\'ll need a paper map and a compass..."',
        ),
        QuizDetectiveItem(
          clueText: 'Mondulkiri-hike.org Paragraph 4: "Last but not least, don\'t forget to bring a jacket."',
          question: 'Why should you pack a jacket even on a very hot day?',
          choices: [
            'Because it can get cold in the forest in the evening.',
            'Because jackets protect you if you fall down.',
            'Because you need a jacket to carry snack bars.',
            'Because the sun on your head is dangerous.',
          ],
          correctIndex: 0,
          explanation: 'Page 93: "Many people forget that it can get cold in the forest in the evening, even when it\'s a very hot day."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2B Pictures 1–10 (Page 94): Match the picture numbers to items.',
          question: 'Which list correctly matches Pictures 1, 4, 7, and 8?',
          choices: [
            '1. water bottle, 4. compass, 7. sunhat, 8. first-aid kit',
            '1. sunscreen, 4. map, 7. jacket, 8. snack bar',
            '1. backpack, 4. GPS device, 7. water bottle, 8. compass',
            '1. first-aid kit, 4. sunhat, 7. snack bar, 8. sunscreen',
          ],
          correctIndex: 0,
          explanation: 'TG 2B Answers: 1. a water bottle; 2. a jacket; 3. a small backpack; 4. a compass; 5. a GPS device; 6. a map; 7. a sunhat; 8. a first-aid kit; 9. a snack bar; 10. sunscreen.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3 #2: "I\'ve fallen down and hurt my leg."',
          question: 'Which surprised negative question fits this problem?',
          choices: [
            'Haven\'t you got a first-aid kit?',
            'Haven\'t you got a compass?',
            'Haven\'t you got a sunhat?',
            'Haven\'t you got a snack bar?',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 3 #2: "Haven\'t you got a first-aid kit?"',
        ),
        QuizDetectiveItem(
          clueText: 'Focus Box (Page 94 TG): Comparing "Have you bought a sunhat?" vs "Haven\'t you bought a sunhat?"',
          question: 'Why do we use a negative question like "Haven\'t you bought a sunhat?"?',
          choices: [
            'We are surprised or annoyed because we expected the person to have done it.',
            'We want to say "no" politely.',
            'We are asking a normal question when we have no idea.',
            'We are talking about last year.',
          ],
          correctIndex: 0,
          explanation: 'TG Focus Box: Negative questions sound surprised or annoyed because we expect them to have done it.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4A Audioscript: Richard asks who is going hiking.',
          question: 'Who is going hiking for the day, and who is staying to relax at the campsite?',
          choices: [
            'The boys (Richard, Somnang, Tim, Kosal) are hiking; the girls are relaxing and swimming in the river.',
            'Everyone is hiking up the mountain together.',
            'Only Richard and Vicki are hiking.',
            'The girls are hiking while the boys stay at the campsite.',
          ],
          correctIndex: 0,
          explanation: 'Audioscript: "The boys are all going hiking for the day and the girls are going to relax at the campsite and swim in the river."',
        ),
      ],
    ),
    'game_17a_3': const SentenceBuilderGameSpec(
      title: 'Grammar Extension',
      subtitle: 'Unit 17A • Grammar Extension',
      instructions:
          'Build or choose surprised negative present perfect questions ("Haven\'t you...?", "Hasn\'t she...?") and checklist replies in brand-new situations!',
      completionTitle: 'Grammar Extension Complete!',
      completionSubtitle:
          'You mastered negative present perfect questions!',
      items: [
        SentenceBuilderItem(
          prompt: 'Your friend is shivering in the rain. Show surprise about a raincoat:',
          wordTiles: ['Haven\'t', 'you', 'brought', 'a', 'raincoat?'],
          answerSentence: 'Haven\'t you brought a raincoat?',
          explanation: 'Use "Haven\'t you + V3" when you expected someone to do something.',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the surprised negative question for "Sophy is still hungry before the hike!":',
          choiceOptions: [
            'Hasn\'t Sophy eaten breakfast yet?',
            'Didn\'t Sophy eaten breakfast yet?',
            'Haven\'t Sophy eaten breakfast yet?',
            'Hasn\'t Sophy eat breakfast yet?',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'Hasn\'t Sophy eaten breakfast yet?',
          explanation: 'Singular "Sophy" takes "Hasn\'t + subject + V3 (eaten) ... yet?".',
        ),
        SentenceBuilderItem(
          prompt: 'The bus leaves in 5 minutes and Dara\'s bag is empty! Ask him:',
          wordTiles: ['Haven\'t', 'you', 'packed', 'your', 'luggage', 'yet?'],
          answerSentence: 'Haven\'t you packed your luggage yet?',
          explanation: 'Negative question + "yet" at the end shows surprise or annoyance.',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the natural reply when you forgot to charge your headlamp:',
          choiceOptions: [
            'Yes, I\'ve already charged it yesterday.',
            'No, I haven\'t charged it yet.',
            'No, I haven\'t already charged it.',
            'Yes, I haven\'t charged it yet.',
          ],
          correctChoiceIndex: 1,
          answerSentence: 'No, I haven\'t charged it yet.',
          explanation: 'Use "No, I haven\'t + V3 ... yet" when a task is still unfinished.',
        ),
        SentenceBuilderItem(
          prompt: 'Build a "Who\'s" (= Who has) checklist question about booking the guide:',
          wordTiles: ['Who\'s', 'called', 'the', 'mountain', 'guide?'],
          answerSentence: 'Who\'s called the mountain guide?',
          explanation: '"Who\'s + V3" asks which person has completed an action.',
        ),
        SentenceBuilderItem(
          prompt: 'Your teammate doesn\'t have a whistle for the trail. Ask in surprise:',
          wordTiles: ['Haven\'t', 'you', 'got', 'an', 'emergency', 'whistle?'],
          answerSentence: 'Haven\'t you got an emergency whistle?',
          explanation: '"Haven\'t you got...?" expresses surprise that someone lacks an item.',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the sentence where "Hasn\'t" is used accurately with a singular noun:',
          choiceOptions: [
            'Hasn\'t the ranger opened the trail gate yet?',
            'Haven\'t the ranger opened the trail gate yet?',
            'Hasn\'t the rangers opened the trail gate yet?',
            'Hasn\'t the ranger open the trail gate yet?',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'Hasn\'t the ranger opened the trail gate yet?',
          explanation: 'Singular "the ranger" requires "Hasn\'t + opened".',
        ),
        SentenceBuilderItem(
          prompt: 'Build a positive reply saying Bora has already checked the weather:',
          wordTiles: ['Bora', 'has', 'already', 'checked', 'the', 'forecast.'],
          answerSentence: 'Bora has already checked the forecast.',
          explanation: 'Use "has + already + V3" for a completed checklist item.',
        ),
        SentenceBuilderItem(
          prompt: 'Your sister is squinting in bright sunlight. Ask about sunglasses:',
          wordTiles: ['Haven\'t', 'you', 'got', 'any', 'sunglasses?'],
          answerSentence: 'Haven\'t you got any sunglasses?',
          explanation: 'Use "any" with plural nouns like "sunglasses" in questions.',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the question that sounds SURPRISED (not neutral):',
          choiceOptions: [
            'Have you ever visited Kampot?',
            'Did you buy a ticket yesterday?',
            'Haven\'t you downloaded the offline map yet?',
            'Are you wearing walking boots today?',
          ],
          correctChoiceIndex: 2,
          answerSentence: 'Haven\'t you downloaded the offline map yet?',
          explanation: 'Negative present perfect questions ("Haven\'t you...?") show surprise.',
        ),
      ],
    ),
    'game_17a_4': const WordScrambleGameSpec(
      title: 'Vocabulary Extension',
      subtitle: 'Unit 17A • Vocabulary Extension',
      instructions:
          'Unscramble 10 fresh hiking gear and outdoor safety words!',
      completionTitle: 'Vocabulary Extension Complete!',
      completionSubtitle:
          'You unscrambled all 10 extended hiking safety words!',
      items: [
        WordScrambleItem(
          targetWord: 'headlamp',
          clue: 'Light worn on a strap around your forehead so your hands stay free',
          meaning: 'hands-free head light',
          iconName: 'trip',
        ),
        WordScrambleItem(
          targetWord: 'raincoat',
          clue: 'Waterproof coat worn to keep your clothes dry in a storm',
          meaning: 'waterproof jacket',
          iconName: 'shield',
        ),
        WordScrambleItem(
          targetWord: 'whistle',
          clue: 'Small tool you blow to make a loud sound for help in the woods',
          meaning: 'loud signal tool',
          iconName: 'warning',
        ),
        WordScrambleItem(
          targetWord: 'bandage',
          clue: 'Clean cloth strip wrapped around a cut or hurt ankle',
          meaning: 'wound wrapping cloth',
          iconName: 'shield',
        ),
        WordScrambleItem(
          targetWord: 'thermos',
          clue: 'Insulated bottle that keeps tea or water hot or cold for hours',
          meaning: 'heat-keeping flask',
          iconName: 'food',
        ),
        WordScrambleItem(
          targetWord: 'footwear',
          clue: 'General word for boots, trainers, or shoes worn on a walk',
          meaning: 'shoes or boots',
          iconName: 'trip',
        ),
        WordScrambleItem(
          targetWord: 'helmet',
          clue: 'Hard protective hat worn when climbing or cycling on rocky paths',
          meaning: 'hard safety hat',
          iconName: 'shield',
        ),
        WordScrambleItem(
          targetWord: 'canteen',
          clue: 'Strong metal or plastic water container clipped to a hiking belt',
          meaning: 'field water bottle',
          iconName: 'food',
        ),
        WordScrambleItem(
          targetWord: 'poncho',
          clue: 'Loose waterproof sheet with a hood worn over both you and your bag',
          meaning: 'hooded rain cover',
          iconName: 'trip',
        ),
        WordScrambleItem(
          targetWord: 'trailhead',
          clue: 'Starting point where a forest walking path begins',
          meaning: 'start of a path',
          iconName: 'map',
        ),
      ],
    ),

    // =========================================================================
    // UNIT 17B GAME SPECS
    // =========================================================================
    'game_17b_1': const SorterGameSpec(
      title: 'For vs Since Time Phrase Sorter',
      subtitle: 'Unit 17B • Book Pages 96–98 (Activities 2, 4 & 5)',
      instructions:
          'Sort each time phrase into FOR (amount of time / duration) or SINCE (the time when it started)!',
      completionTitle: 'For & Since Sorted!',
      completionSubtitle:
          'You sorted all 12 duration and starting-point phrases from Unit 17B!',
      autoSpeakOnShow: true,
      categories: [
        SorterCategory(
          id: 'for',
          label: 'FOR (Amount of Time)',
          colorHex: '#2563EB',
          iconName: 'clock',
        ),
        SorterCategory(
          id: 'since',
          label: 'SINCE (When It Started)',
          colorHex: '#059669',
          iconName: 'history',
        ),
      ],
      items: [
        SorterItem(
          text: 'for almost ten hours',
          hint: 'Activity 2 #1: Amount of time the boys have been walking.',
          correctCategoryId: 'for',
        ),
        SorterItem(
          text: 'since dinner time',
          hint: 'Activity 2 #5: Point in time when the women started expecting them.',
          correctCategoryId: 'since',
        ),
        SorterItem(
          text: 'for thirty years',
          hint: 'Activity 2 #4: Amount of time Richard has been using maps & compasses.',
          correctCategoryId: 'for',
        ),
        SorterItem(
          text: 'since he was a little boy',
          hint: 'Activity 2 #3: Starting point of Richard hiking in the forest.',
          correctCategoryId: 'since',
        ),
        SorterItem(
          text: 'for over an hour',
          hint: 'Activity 2 #2: Amount of time Leakhana has been trying to call.',
          correctCategoryId: 'for',
        ),
        SorterItem(
          text: 'since they got lost',
          hint: 'Activity 2 #6: Starting event when Kosal started trying to get a signal.',
          correctCategoryId: 'since',
        ),
        SorterItem(
          text: 'for ages',
          hint: 'Activity 2 #7: Duration the boys have been searching for the road.',
          correctCategoryId: 'for',
        ),
        SorterItem(
          text: 'since early this morning',
          hint: 'Activity 5 cloud: Starting time earlier today.',
          correctCategoryId: 'since',
        ),
        SorterItem(
          text: 'for about half an hour',
          hint: 'Activity 5 Example: Amount of time (~30 minutes).',
          correctCategoryId: 'for',
        ),
        SorterItem(
          text: 'since it got dark',
          hint: 'Activity 5 cloud: Starting event at sunset/nightfall.',
          correctCategoryId: 'since',
        ),
        SorterItem(
          text: 'for a couple of hours',
          hint: 'Activity 5 cloud: Amount of time (~2 hours).',
          correctCategoryId: 'for',
        ),
        SorterItem(
          text: 'since last year',
          hint: 'Activity 5 cloud: Starting point in the past.',
          correctCategoryId: 'since',
        ),
      ],
    ),
    'game_17b_2': const QuizDetectiveGameSpec(
      title: 'Lost in the Forest Rescue Detective',
      subtitle: 'Unit 17B • Book Pages 96–97 (Activities 2, 3 & 4A)',
      instructions:
          'Read each clue from Unit 17B\'s rescue phone call and vocabulary activities.',
      completionTitle: 'Forest Rescue Complete!',
      completionSubtitle:
          'You mastered Unit 17B\'s phone vocabulary, definitions, and present perfect continuous rules!',
      referenceBannerText:
          'Present Perfect Continuous: have/has + been + -ing (shows how long an action has been happening up to now).',
      items: [
        QuizDetectiveItem(
          clueText: 'Activity 2 Audioscript: Three phones, three different problems!',
          question: 'Whose phone is working at the end so Richard can call Vicki?',
          choices: [
            'Kosal\'s phone (Richard\'s lost signal; Somnang\'s ran out of battery).',
            'Somnang\'s phone (full battery and strong signal).',
            'Richard\'s phone (never lost signal).',
            'Tim\'s phone (already at the campsite).',
          ],
          correctIndex: 0,
          explanation: 'Audioscript: "My phone\'s lost signal and Somnang\'s has run out of battery. Kosal\'s phone has just started working."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2 #1 & #2: Answer using the Activity 2 box.',
          question: 'How long has Leakhana been trying to call Somnang?',
          choices: [
            'for over an hour',
            'for thirty years',
            'since he was a little boy',
            'for almost ten hours',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 2 Answers: 1. for almost ten hours; 2. for over an hour.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3B #1: "Leakhana\'s been trying to call Somnang for ages but she ___."',
          question: 'Which Activity 3 phrase completes #1?',
          choices: [
            'can\'t get through',
            'uses the GPS',
            'sends your location',
            'locates the road on the map',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 3B #1: can\'t get through.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3B #2 & #3: Phone problems far from town or without charging.',
          question: 'Which pair completes #2 and #3 correctly?',
          choices: [
            '#2 loses signal; #3 run out of battery',
            '#2 runs out of battery; #3 send your location',
            '#2 locates the road; #3 can\'t get through',
            '#2 uses the GPS; #3 loses signal',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 3B: 2. loses signal; 3. run out of battery.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3C: Match the words with the meanings.',
          question: 'What does "be stuck" mean in Activity 3C?',
          choices: [
            'when you can\'t move, or you don\'t know what to do',
            'save somebody who is in danger',
            'find exactly where somebody or something is',
            'live through a dangerous situation, don\'t die',
          ],
          correctIndex: 0,
          explanation: 'TG 3C: 1. be stuck = b; 2. survive = d; 3. rescue = a; 4. locate somebody = c.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3C #2 & #3: "survive" and "rescue".',
          question: 'How far away from the road are the boys when Vicki checks their location?',
          choices: [
            'ten minutes\' walk away from the road',
            'thirty kilometres from the road',
            'ten hours away from the road',
            'already inside the car',
          ],
          correctIndex: 0,
          explanation: 'Audioscript: Vicki laughs: "You are ten minutes\' walk away from the road! I\'m sure you will survive!"',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4A #2: Verb form of present perfect continuous.',
          question: 'What is the structure of the present perfect continuous?',
          choices: [
            'have / has + been + -ing form',
            'have / has + V3 only',
            'am / is / are + -ing form',
            'was / were + been + V1',
          ],
          correctIndex: 0,
          explanation: 'Activity 4A #2: c. have + been + -ing form.',
        ),
        QuizDetectiveItem(
          clueText: 'TG Tip (Page 98): Action verbs vs State verbs in present perfect continuous.',
          question: 'Which sentence is CORRECT with a state verb like "know"?',
          choices: [
            'I\'ve known your brother for five years.',
            'I\'ve been knowing your brother for five years.',
            'I\'m knowing your brother since five years.',
            'I knowed your brother for five years.',
          ],
          correctIndex: 0,
          explanation: 'TG Page 98 Tip: State verbs (know, like) are not used in continuous forms; use present perfect simple ("I\'ve known...").',
        ),
      ],
    ),
    'game_17b_3': const SentenceBuilderGameSpec(
      title: 'Grammar Extension',
      subtitle: 'Unit 17B • Grammar Extension',
      instructions:
          'Build or choose sentences with Present Perfect Continuous ("How long...?", for vs since) and state verbs in fresh contexts!',
      completionTitle: 'Grammar Extension Complete!',
      completionSubtitle:
          'You mastered present perfect continuous and for/since!',
      items: [
        SentenceBuilderItem(
          prompt: 'Ask how long the hikers have been waiting at the bus stop:',
          wordTiles: ['How', 'long', 'have', 'they', 'been', 'waiting', 'here?'],
          answerSentence: 'How long have they been waiting here?',
          explanation: 'Use "How long + have/has + subject + been + -ing?" for ongoing duration.',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the right sentence with "for" vs "since":',
          choiceOptions: [
            'We have been following this river for two hours.',
            'We have been following this river since two hours.',
            'We have following this river for two hours.',
            'We have been follow this river for two hours.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'We have been following this river for two hours.',
          explanation: 'Use "for" + duration ("two hours") and "have been + -ing".',
        ),
        SentenceBuilderItem(
          prompt: 'Build a sentence using "since" + a starting clock time:',
          wordTiles: ['Hana', 'has', 'been', 'charging', 'her', 'phone', 'since', 'eight', 'o\'clock.'],
          answerSentence: 'Hana has been charging her phone since eight o\'clock.',
          explanation: 'Use "since" + exact starting point ("eight o\'clock").',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the sentence that correctly handles the state verb "believe" / "like":',
          choiceOptions: [
            'I\'ve been liking mountain hiking since childhood.',
            'I\'ve liked mountain hiking since I was ten.',
            'I\'m liking mountain hiking since ten years.',
            'I\'ve been liked mountain hiking for years.',
          ],
          correctChoiceIndex: 1,
          answerSentence: 'I\'ve liked mountain hiking since I was ten.',
          explanation: 'State verbs (like, know, want) use Present Perfect Simple, not continuous.',
        ),
        SentenceBuilderItem(
          prompt: 'Ask how long Leo has been trying to send his location:',
          wordTiles: ['How', 'long', 'has', 'Leo', 'been', 'trying', 'to', 'send', 'a', 'message?'],
          answerSentence: 'How long has Leo been trying to send a message?',
          explanation: 'Singular "Leo" takes "has ... been trying".',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the correct "since" clause (starting event in past simple):',
          choiceOptions: [
            'It has been raining heavily for the sun went down.',
            'It has been raining heavily since the storm began.',
            'It has been rain heavily since the storm began.',
            'It is raining heavily since two hours ago.',
          ],
          correctChoiceIndex: 1,
          answerSentence: 'It has been raining heavily since the storm began.',
          explanation: 'Use "since" + past simple clause ("the storm began") to show when it started.',
        ),
        SentenceBuilderItem(
          prompt: 'Build a sentence about looking for a landmark:',
          wordTiles: ['The', 'guides', 'have', 'been', 'watching', 'the', 'sky', 'for', 'twenty', 'minutes.'],
          answerSentence: 'The guides have been watching the sky for twenty minutes.',
          explanation: 'Plural "The guides" takes "have been watching" + "for twenty minutes".',
        ),
        SentenceBuilderItem(
          prompt: 'Fix the tense error in "Sophy has been owning that compass for five years.":',
          choiceOptions: [
            'Sophy has owned that compass for five years.',
            'Sophy has been owned that compass for five years.',
            'Sophy has owning that compass since five years.',
            'Sophy has owned that compass since five years.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'Sophy has owned that compass for five years.',
          explanation: '"own" is a state verb, so use "has owned" + "for five years".',
        ),
        SentenceBuilderItem(
          prompt: 'Build a negative present perfect continuous sentence:',
          wordTiles: ['My', 'phone', 'hasn\'t', 'been', 'working', 'well', 'since', 'Monday.'],
          answerSentence: 'My phone hasn\'t been working well since Monday.',
          explanation: 'Negative: "hasn\'t been + -ing" + "since Monday".',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the best answer to "How long have you been sitting in the shelter?":',
          choiceOptions: [
            'Since forty-five minutes.',
            'For half past four.',
            'Since the rain started at noon.',
            'For yesterday afternoon.',
          ],
          correctChoiceIndex: 2,
          answerSentence: 'Since the rain started at noon.',
          explanation: '"Since" goes with a starting point ("the rain started at noon"), not a length of time.',
        ),
      ],
    ),
    'game_17b_4': const WordScrambleGameSpec(
      title: 'Vocabulary Extension',
      subtitle: 'Unit 17B • Vocabulary Extension',
      instructions:
          'Unscramble 10 fresh phone, rescue & trail-safety words!',
      completionTitle: 'Vocabulary Extension Complete!',
      completionSubtitle:
          'You unscrambled all 10 extended rescue & communication words!',
      items: [
        WordScrambleItem(
          targetWord: 'charger',
          clue: 'Cable and plug or power bank used to refill a dead phone battery',
          meaning: 'battery power device',
          iconName: 'trip',
        ),
        WordScrambleItem(
          targetWord: 'network',
          clue: 'Mobile phone system that lets calls and messages connect',
          meaning: 'mobile service system',
          iconName: 'warning',
        ),
        WordScrambleItem(
          targetWord: 'shelter',
          clue: 'Safe covered place out of the rain, wind, or danger',
          meaning: 'protective cover',
          iconName: 'shield',
        ),
        WordScrambleItem(
          targetWord: 'flashlight',
          clue: 'Hand-held electric light for walking in the dark woods',
          meaning: 'hand torch',
          iconName: 'trip',
        ),
        WordScrambleItem(
          targetWord: 'reception',
          clue: 'Strength of the mobile phone signal in a place',
          meaning: 'signal strength',
          iconName: 'warning',
        ),
        WordScrambleItem(
          targetWord: 'pathway',
          clue: 'Clear narrow track through trees that hikers can follow safely',
          meaning: 'walking track',
          iconName: 'map',
        ),
        WordScrambleItem(
          targetWord: 'valley',
          clue: 'Low area of land lying between two hills or mountains',
          meaning: 'lowland between hills',
          iconName: 'globe',
        ),
        WordScrambleItem(
          targetWord: 'ranger',
          clue: 'Trained officer who protects a national park and helps lost visitors',
          meaning: 'forest park officer',
          iconName: 'person',
        ),
        WordScrambleItem(
          targetWord: 'beacon',
          clue: 'Bright light or radio signal used to guide rescuers to you',
          meaning: 'guiding signal',
          iconName: 'shield',
        ),
        WordScrambleItem(
          targetWord: 'helpline',
          clue: 'Special phone number you call when you need urgent advice or help',
          meaning: 'support phone line',
          iconName: 'warning',
        ),
      ],
    ),
    // =========================================================================
    // UNIT 18 GAME SPECS (REVIEW UNITS 13–17)
    // =========================================================================
    'game_18_1': const SorterGameSpec(
      title: 'Channy & Lynn\'s Checklist Sorter',
      subtitle: 'Unit 18 • Book Page 100 (Activity 5)',
      instructions:
          'Sort all 10 Channy & Lynn sentences from Activity 5 into Already Done (✓) or Not Done Yet (✗).',
      completionTitle: 'Checklists Sorted!',
      completionSubtitle:
          'You sorted all 10 tasks for Channy and Lynn in Unit 18!',
      autoSpeakOnShow: true,
      categories: [
        SorterCategory(
          id: 'done',
          label: 'Already Done (✓)',
          colorHex: '#10B981',
          iconName: 'check',
        ),
        SorterCategory(
          id: 'not_yet',
          label: 'Not Done Yet (✗)',
          colorHex: '#EF4444',
          iconName: 'block',
        ),
      ],
      items: [
        SorterItem(
          text: 'Channy has made a fire.',
          hint: 'Activity 5 Example (✓): Smoke rising from her campfire.',
          correctCategoryId: 'done',
        ),
        SorterItem(
          text: 'Channy hasn\'t gone fishing yet.',
          hint: 'Activity 5 Channy #2 (✗): Fishing rod picture has an X.',
          correctCategoryId: 'not_yet',
        ),
        SorterItem(
          text: 'Channy hasn\'t sprayed mosquito repellent yet.',
          hint: 'Activity 5 Channy #3 (✗): Repellent spray has an X.',
          correctCategoryId: 'not_yet',
        ),
        SorterItem(
          text: 'Channy has put up the tent.',
          hint: 'Activity 5 Channy #4 (✓): Green tent picture has a checkmark.',
          correctCategoryId: 'done',
        ),
        SorterItem(
          text: 'Channy has prepared lunch.',
          hint: 'Activity 5 Channy #5 (✓): Cooking lunch on a mat has a checkmark.',
          correctCategoryId: 'done',
        ),
        SorterItem(
          text: 'Lynn has bought a pair of walking boots.',
          hint: 'Activity 5 Lynn #1 (✓): TG Answer key.',
          correctCategoryId: 'done',
        ),
        SorterItem(
          text: 'Lynn hasn\'t built a den yet.',
          hint: 'Activity 5 Lynn #2 (✗): TG Answer key.',
          correctCategoryId: 'not_yet',
        ),
        SorterItem(
          text: 'Lynn has put a pocket knife and some batteries in the bag.',
          hint: 'Activity 5 Lynn #3 (✓): TG Answer key.',
          correctCategoryId: 'done',
        ),
        SorterItem(
          text: 'Lynn has closed the windows.',
          hint: 'Activity 5 Lynn #4 (✓): TG Answer key.',
          correctCategoryId: 'done',
        ),
        SorterItem(
          text: 'Lynn hasn\'t charged the phones.',
          hint: 'Activity 5 Lynn #5 (✗): TG Answer key.',
          correctCategoryId: 'not_yet',
        ),
      ],
    ),
    'game_18_2': const QuizDetectiveGameSpec(
      title: 'Earth Facts, Dialogues & Race Against Time Detective',
      subtitle: 'Unit 18 • Book Pages 99–102 (Activities 1, 7 & 8)',
      instructions:
          'Read each clue from Unit 18 and pick the accurate answer from the Teacher\'s Guide.',
      completionTitle: 'Units 13–17 Review Complete!',
      completionSubtitle:
          'You conquered Unit 18\'s Earth facts, conversations, and Race Against Time!',
      referenceBannerText:
          'Review Tip: Use "for" + duration ("almost an hour"), "since" + start time ("grade 11", "this morning"), and "will" for instant decisions.',
      items: [
        QuizDetectiveItem(
          clueText: 'Activity 1A: "The Ring of Fire has over 450 ___." / "The ___ in Haiti hurt as many as 300,000 people."',
          question: 'Which pair completes Activity 1A #1 and #2?',
          choices: [
            'volcanoes and earthquake',
            'glaciers and ocean',
            'mountain and star',
            'earthquake and volcanoes',
          ],
          correctIndex: 0,
          explanation: 'TG 1A: 1. volcanoes; 2. earthquake.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 1A #3–6: Alpha Centauri A (5,517 °C), Challenger Deep (36,200 ft), ice age (122 m), Phnom Oral (1,813 m).',
          question: 'Which words complete #3, #4, #5, and #6 in order?',
          choices: [
            'star, ocean, glaciers, mountain',
            'ocean, star, mountain, glaciers',
            'glaciers, mountain, star, ocean',
            'mountain, glaciers, ocean, star',
          ],
          correctIndex: 0,
          explanation: 'TG 1A: 3. star; 4. ocean; 5. glaciers; 6. mountain.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 1B: Write the numbers from Activity 1A in words.',
          question: 'How do you write 36,200 and 1,813 in words?',
          choices: [
            'Thirty-six thousand two hundred; One thousand eight hundred and thirteen',
            'Three hundred sixty thousand two hundred; Eighteen hundred thirteen',
            'Thirty-six hundred two hundred; One thousand eighty-three',
            'Three thousand six hundred twenty; One hundred eighty-three',
          ],
          correctIndex: 0,
          explanation: 'TG 1B: 4. 36,200: Thirty-six thousand two hundred; 6. 1,813: One thousand eight hundred and thirteen.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 7 Conversation 1: Pisey asks Channy about Theary and camping.',
          question: 'Choose the right options for "Have you told Theary ___?" and "We haven\'t been camping ___ grade 11."',
          choices: [
            'yet ... since',
            'already ... for',
            'yet ... for',
            'already ... since',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 7: 1. yet; 6. since.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 7 Conversation 2: Leakhana says "I haven\'t seen the boys ___ almost an hour!" Somnang says "I ___ and look for them."',
          question: 'Which pair completes #10 and #11?',
          choices: [
            'for ... will go',
            'since ... have gone',
            'for ... have gone',
            'since ... will go',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 7: 10. for; 11. will go.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 7 Conversation 3: Kosal asks "Have you ___ built a den?" Leakhana replies "No, I have ___ built one."',
          question: 'Which pair completes #13 and #14?',
          choices: [
            'ever ... never',
            'never ... ever',
            'yet ... already',
            'already ... yet',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 7: 13. ever; 14. never.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 8 Race Against Time #1 & #2 (looking back at Units 13 & 14):',
          question: 'What is the height of Mount Everest, and who planned the route for the camping trip?',
          choices: [
            '8,848 metres; Tim has planned a route for the camping trip.',
            '1,813 metres; Richard has planned a route.',
            '36,200 feet; Somnang has planned a route.',
            '5,517 metres; Kosal has planned a route.',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 8: 1. The height of Mount Everest is 8,848 metres. 2. Tim has planned a route for the camping trip.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 8 Race Against Time #3, #4 & #5 (Units 15, 16 & 17):',
          question: 'Who will pass Kosal two bottles of water, who built a den, and why wear real walking boots in Mondulkiri?',
          choices: [
            'Leakhana will pass water; Lynn built a den; other shoes are not strong enough.',
            'Vicki will pass water; Channy built a den; boots are warmer.',
            'Tim will pass water; Kosal built a den; boots have GPS.',
            'Somnang will pass water; Tim built a den; boots keep mosquitoes away.',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 8 #3–5: Leakhana will pass Kosal two bottles of water; Lynn has built a den; other shoes are not strong enough.',
        ),
      ],
    ),
    'game_18_3': const SentenceBuilderGameSpec(
      title: 'Grammar Extension',
      subtitle: 'Unit 18 • Grammar Extension',
      instructions:
          'Build or choose sentences using future "will" decisions/promises and present perfect (already, yet, ever, never, for, since)!',
      completionTitle: 'Grammar Extension Complete!',
      completionSubtitle:
          'You mastered future will and present perfect review!',
      items: [
        SentenceBuilderItem(
          prompt: 'Your friend forgot his umbrella and it is starting to rain. Make an instant "will" offer/decision:',
          wordTiles: ['I', 'will', 'share', 'my', 'umbrella', 'with', 'you.'],
          answerSentence: 'I will share my umbrella with you.',
          explanation: 'Use "will + base verb" for a spontaneous decision or offer made at the moment of speaking.',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the sentence that correctly uses "will" for a promise:',
          choiceOptions: [
            'Sophy will calls her parents when she reaches the campsite.',
            'Sophy will call her parents as soon as she arrives.',
            'Sophy has called her parents tomorrow.',
            'Sophy will calling her parents tonight.',
          ],
          correctChoiceIndex: 1,
          answerSentence: 'Sophy will call her parents as soon as she arrives.',
          explanation: 'Use "will + base verb (call)" for a future promise.',
        ),
        SentenceBuilderItem(
          prompt: 'Build a present perfect question with "ever" about exploring a cave:',
          wordTiles: ['Have', 'you', 'ever', 'explored', 'a', 'limestone', 'cave?'],
          answerSentence: 'Have you ever explored a limestone cave?',
          explanation: 'Use "Have + you + ever + V3" to ask about life experiences.',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the sentence that accurately combines "since" with a past starting point:',
          choiceOptions: [
            'The scientists have studied this glacier for 2018.',
            'The scientists have studied this glacier since 2018.',
            'The scientists studied this glacier since six years.',
            'The scientists are studying this glacier since 2018.',
          ],
          correctChoiceIndex: 1,
          answerSentence: 'The scientists have studied this glacier since 2018.',
          explanation: 'Use present perfect ("have studied") + "since" + starting year ("2018").',
        ),
        SentenceBuilderItem(
          prompt: 'Build a sentence with "already" about checking the tires before a road trip:',
          wordTiles: ['Bora', 'has', 'already', 'checked', 'the', 'bicycle', 'tires.'],
          answerSentence: 'Bora has already checked the bicycle tires.',
          explanation: 'Put "already" between "has" and the V3 verb "checked".',
        ),
        SentenceBuilderItem(
          prompt: 'Build a negative sentence with "yet" about booking the boat:',
          wordTiles: ['We', 'haven\'t', 'booked', 'the', 'river', 'boat', 'yet.'],
          answerSentence: 'We haven\'t booked the river boat yet.',
          explanation: 'Put "yet" at the end of a negative present perfect sentence.',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the right "for" vs "since" completion: "Maya hasn\'t visited the coast ___ three months."',
          choiceOptions: [
            'since',
            'for',
            'already',
            'yet',
          ],
          correctChoiceIndex: 1,
          answerSentence: 'for',
          explanation: 'Use "for" with a period of time ("three months").',
        ),
        SentenceBuilderItem(
          prompt: 'Build a question with "have got" about a sleeping bag:',
          wordTiles: ['Have', 'you', 'got', 'a', 'warm', 'sleeping', 'bag?'],
          answerSentence: 'Have you got a warm sleeping bag?',
          explanation: '"Have you got...?" asks about possession.',
        ),
        SentenceBuilderItem(
          prompt: 'The campfire wood is wet. Make a spontaneous decision with "will":',
          wordTiles: ['We', 'will', 'collect', 'some', 'dry', 'branches', 'now.'],
          answerSentence: 'We will collect some dry branches now.',
          explanation: 'Use "will + base verb" for a decision made right now.',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the sentence with NO grammar mistake:',
          choiceOptions: [
            'Leo has never saw an active volcano.',
            'Have Leo ever seen an active volcano?',
            'Leo has never seen an active volcano.',
            'Leo hasn\'t never seen an active volcano.',
          ],
          correctChoiceIndex: 2,
          answerSentence: 'Leo has never seen an active volcano.',
          explanation: 'Singular "Leo" takes "has never + V3 (seen)" without "not".',
        ),
      ],
    ),
    'game_18_4': const WordScrambleGameSpec(
      title: 'Vocabulary Extension',
      subtitle: 'Unit 18 • Vocabulary Extension',
      instructions:
          'Unscramble 10 fresh Earth geography and outdoor review words!',
      completionTitle: 'Vocabulary Extension Complete!',
      completionSubtitle:
          'You unscrambled all 10 extended geography & outdoor words!',
      items: [
        WordScrambleItem(
          targetWord: 'continent',
          clue: 'One of Earth\'s seven huge main areas of land, such as Asia or Africa',
          meaning: 'massive landmass',
          iconName: 'globe',
        ),
        WordScrambleItem(
          targetWord: 'crater',
          clue: 'Bowl-shaped opening at the top of a volcano',
          meaning: 'volcano mouth',
          iconName: 'warning',
        ),
        WordScrambleItem(
          targetWord: 'equator',
          clue: 'Imaginary line around the middle of the Earth where the climate is hot',
          meaning: 'Earth\'s middle line',
          iconName: 'globe',
        ),
        WordScrambleItem(
          targetWord: 'summit',
          clue: 'The very highest point or peak at the top of a mountain',
          meaning: 'mountain top',
          iconName: 'map',
        ),
        WordScrambleItem(
          targetWord: 'iceberg',
          clue: 'Giant block of freshwater ice floating in the cold sea',
          meaning: 'floating sea ice',
          iconName: 'globe',
        ),
        WordScrambleItem(
          targetWord: 'coastline',
          clue: 'Where the land meets the sea along the edge of a country',
          meaning: 'seashore boundary',
          iconName: 'map',
        ),
        WordScrambleItem(
          targetWord: 'plateau',
          clue: 'Large flat area of land that is high above sea level',
          meaning: 'high flat land',
          iconName: 'map',
        ),
        WordScrambleItem(
          targetWord: 'peninsula',
          clue: 'Piece of land almost completely surrounded by water on three sides',
          meaning: 'land jutting into sea',
          iconName: 'globe',
        ),
        WordScrambleItem(
          targetWord: 'trench',
          clue: 'Very long, narrow, and extremely deep valley on the ocean floor',
          meaning: 'deep ocean valley',
          iconName: 'globe',
        ),
        WordScrambleItem(
          targetWord: 'climate',
          clue: 'Usual weather conditions of a region over many years',
          meaning: 'long-term weather pattern',
          iconName: 'globe',
        ),
      ],
    ),
    // =========================================================================
    // UNIT 19 GAME SPECS (CONSOLIDATION)
    // =========================================================================
    'game_19_1': const SorterGameSpec(
      title: 'Disasters, Town Places & Natural Places Sorter',
      subtitle: 'Unit 19 • Book Page 103 (Activity 2A)',
      instructions:
          'Sort all 15 words from Activity 2A into Disasters, Places in a Town, or Natural Places!',
      completionTitle: 'All 15 Words Classified!',
      completionSubtitle:
          'You sorted every single word from Unit 19 Activity 2A accurately!',
      autoSpeakOnShow: true,
      categories: [
        SorterCategory(
          id: 'disasters',
          label: 'Disasters',
          colorHex: '#DC2626',
          iconName: 'warning',
        ),
        SorterCategory(
          id: 'town',
          label: 'Places in a Town',
          colorHex: '#2563EB',
          iconName: 'school',
        ),
        SorterCategory(
          id: 'natural',
          label: 'Natural Places',
          colorHex: '#059669',
          iconName: 'globe',
        ),
      ],
      items: [
        SorterItem(text: 'earthquake', hint: 'Activity 2A Example', correctCategoryId: 'disasters'),
        SorterItem(text: 'drought', hint: 'Long dry period with no rain', correctCategoryId: 'disasters'),
        SorterItem(text: 'flood', hint: 'Overflow of water onto land', correctCategoryId: 'disasters'),
        SorterItem(text: 'forest fires', hint: 'Fires burning through woodlands', correctCategoryId: 'disasters'),
        SorterItem(text: 'supermarket', hint: 'Large shop for food & groceries', correctCategoryId: 'town'),
        SorterItem(text: 'bus station', hint: 'Where buses depart and arrive', correctCategoryId: 'town'),
        SorterItem(text: 'post office', hint: 'Where you send mail and packages', correctCategoryId: 'town'),
        SorterItem(text: 'hospital', hint: 'Place where doctors treat sick people', correctCategoryId: 'town'),
        SorterItem(text: 'museum', hint: 'Building with historical exhibits', correctCategoryId: 'town'),
        SorterItem(text: 'lake', hint: 'Large body of fresh water surrounded by land', correctCategoryId: 'natural'),
        SorterItem(text: 'forest', hint: 'Large area covered with trees', correctCategoryId: 'natural'),
        SorterItem(text: 'river', hint: 'Flowing stream of water', correctCategoryId: 'natural'),
        SorterItem(text: 'mountain', hint: 'Very high natural landform', correctCategoryId: 'natural'),
        SorterItem(text: 'volcano', hint: 'Natural opening in Earth\'s crust (TG: natural places)', correctCategoryId: 'natural'),
        SorterItem(text: 'desert', hint: 'Very dry sandy landscape', correctCategoryId: 'natural'),
      ],
    ),
    'game_19_2': const QuizDetectiveGameSpec(
      title: 'Life Cycles, World Records & Syllables Detective',
      subtitle: 'Unit 19 • Book Pages 104–106 (Activities 3, 5 & 7)',
      instructions:
          'Check life cycles (Activity 3), world-record numbers (Activity 5B), and syllable odd-one-out (Activity 7)!',
      completionTitle: 'Unit 19 Detective Complete!',
      completionSubtitle:
          'You mastered life cycles, superlatives, large numbers, and syllable counts!',
      referenceBannerText:
          'Life Cycles: Beetle (4 stages, 2nd stage = larva) • Frog (5 stages, tadpole = head & tail) • Butterfly (larva = caterpillar).',
      items: [
        QuizDetectiveItem(
          clueText: 'Activity 3A #1 & #2: Life cycles of a beetle, frog, and butterfly.',
          question: 'Which statement about the start and butterfly larva is TRUE?',
          choices: [
            'All three life cycles start with "eggs", and a butterfly larva is called a "caterpillar".',
            'Only frogs start with eggs.',
            'A butterfly larva is called a tadpole.',
            'A beetle has five stages in its life cycle.',
          ],
          correctIndex: 0,
          explanation: 'TG 3A/3B: #1 True (all start with eggs); #2 True (butterfly larva = caterpillar).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3A #3: "The third stage in the life cycle of a beetle is called larva..."',
          question: 'Why is statement #3 FALSE?',
          choices: [
            'Larva is the 2nd stage in a beetle\'s life cycle (not the 3rd).',
            'A beetle has no larva stage.',
            'A beetle\'s head and legs are easy to see as a larva.',
            'A beetle starts as a pupa.',
          ],
          correctIndex: 0,
          explanation: 'TG 3B #3: "false - The 2nd stage in the life cycle of a beetle is called larva..."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3A #4 & #5: Frog life cycle facts.',
          question: 'Why are #4 and #5 FALSE in Activity 3?',
          choices: [
            'A frog has 5 stages (not 4), and a tadpole (not a froglet) only has a head and a tail.',
            'A frog has 3 stages, and a froglet has no legs.',
            'A frog starts as a caterpillar.',
            'A tadpole already has four legs and no tail.',
          ],
          correctIndex: 0,
          explanation: 'TG 3B #4 & #5: There are 5 stages in the life cycle of a frog; a tadpole only has a head and a tail.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 5B: Write the numbers from 5A in words.',
          question: 'How is "8,488 metres" written in words in TG Activity 5B?',
          choices: [
            'eight thousand four hundred and eighty eight',
            'eighty-four thousand eighty-eight',
            'eight hundred forty-eight',
            'eighteen thousand four hundred eight',
          ],
          correctIndex: 0,
          explanation: 'TG 5B #6: "8,488 metres - eight thousand four hundred and eighty eight".',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 7 #1: visited — played — touched — went',
          question: 'Which word is the Odd One Out (different number of syllables)?',
          choices: [
            'visited (3 syllables vs 1 syllable for played, touched, went)',
            'played (2 syllables)',
            'touched (2 syllables)',
            'went (2 syllables)',
          ],
          correctIndex: 0,
          explanation: 'TG 7 #1: visited (vis-it-ed = 3 syllables; played, touched, went = 1 syllable each).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 7 #2: earthquake — pollution — litter — desert',
          question: 'Which word has a different number of syllables?',
          choices: [
            'pollution (3 syllables vs 2 syllables for earthquake, litter, desert)',
            'earthquake',
            'litter',
            'desert',
          ],
          correctIndex: 0,
          explanation: 'TG 7 #2: pollution (pol-lu-tion = 3 syllables; earthquake, litter, desert = 2 syllables each).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 7 #3: hospital — pagoda — river — tsunami',
          question: 'Which word has a different number of syllables?',
          choices: [
            'river (2 syllables vs 3 syllables for hospital, pagoda, tsunami)',
            'hospital',
            'pagoda',
            'tsunami',
          ],
          correctIndex: 0,
          explanation: 'TG 7 #3: river (riv-er = 2 syllables; hos-pi-tal, pa-go-da, tsu-na-mi = 3 syllables each).',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 7 #4 & #5: (4) crocodile, butterfly, mosquito, cockroach; (5) pleased, worried, inspired, amazed.',
          question: 'Which pair are the Odd Ones Out for #4 and #5?',
          choices: [
            'cockroach (2 syllables vs 3) and pleased (1 syllable vs 2)',
            'mosquito and amazed',
            'butterfly and worried',
            'crocodile and inspired',
          ],
          correctIndex: 0,
          explanation: 'TG 7 #4 & #5: 4. cockroach (2 syllables vs 3); 5. pleased (1 syllable vs 2).',
        ),
      ],
    ),
    'game_19_3': const SentenceBuilderGameSpec(
      title: 'Grammar Extension',
      subtitle: 'Unit 19 • Grammar Extension',
      instructions:
          'Build or choose sentences using modals (must, mustn\'t, should, don\'t have to), comparatives/superlatives, and -ed/-ing adjectives!',
      completionTitle: 'Grammar Extension Complete!',
      completionSubtitle:
          'You mastered modals, comparisons, and -ed/-ing adjectives!',
      items: [
        SentenceBuilderItem(
          prompt: 'Choose the sentence that correctly contrasts -ed (feeling) and -ing (cause):',
          choiceOptions: [
            'The documentary about deep oceans was fascinating, and we felt amazed.',
            'The documentary about deep oceans was fascinated, and we felt amazing.',
            'The documentary about deep oceans was fascinate, and we felt amaze.',
            'The documentary about deep oceans was fascinating, and we felt amazing.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'The documentary about deep oceans was fascinating, and we felt amazed.',
          explanation: 'Use -ing ("fascinating") for the thing causing the feeling, and -ed ("amazed") for how people feel.',
        ),
        SentenceBuilderItem(
          prompt: 'Build a comparative sentence comparing city streets and country roads:',
          wordTiles: ['City', 'streets', 'are', 'noisier', 'than', 'country', 'roads.'],
          answerSentence: 'City streets are noisier than country roads.',
          explanation: 'noisy (consonant + y) changes -y to -ier: noisier than.',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the right modal for a strict safety prohibition near a wild animal:',
          choiceOptions: [
            'Visitors don\'t have to feed the wild monkeys.',
            'Visitors mustn\'t feed the wild monkeys.',
            'Visitors should to feed the wild monkeys.',
            'Visitors can feeding the wild monkeys.',
          ],
          correctChoiceIndex: 1,
          answerSentence: 'Visitors mustn\'t feed the wild monkeys.',
          explanation: 'Use "mustn\'t + base verb" when an action is forbidden or dangerous.',
        ),
        SentenceBuilderItem(
          prompt: 'Build a sentence showing something is NOT necessary on Sunday:',
          wordTiles: ['Students', 'don\'t', 'have', 'to', 'wear', 'uniforms', 'on', 'Sunday.'],
          answerSentence: 'Students don\'t have to wear uniforms on Sunday.',
          explanation: 'Use "don\'t have to + base verb" when there is no obligation.',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the accurate superlative + comparative pair:',
          choiceOptions: [
            'Jupiter is the largest planet, and it is heavier than Saturn.',
            'Jupiter is the larger planet, and it is heaviest than Saturn.',
            'Jupiter is the most large planet, and it is more heavy than Saturn.',
            'Jupiter is largest planet, and it is heavier from Saturn.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'Jupiter is the largest planet, and it is heavier than Saturn.',
          explanation: 'Superlative = "the largest"; comparative = "heavier than".',
        ),
        SentenceBuilderItem(
          prompt: 'Build a polite advice sentence using "should":',
          wordTiles: ['You', 'should', 'carry', 'extra', 'water', 'during', 'a', 'heatwave.'],
          answerSentence: 'You should carry extra water during a heatwave.',
          explanation: 'Use "should + base verb" to give helpful advice.',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the sentence with the irregular comparative of "bad":',
          choiceOptions: [
            'The traffic during the storm was badder than yesterday.',
            'The traffic during the storm was more bad than yesterday.',
            'The traffic during the storm was worse than yesterday.',
            'The traffic during the storm was worst than yesterday.',
          ],
          correctChoiceIndex: 2,
          answerSentence: 'The traffic during the storm was worse than yesterday.',
          explanation: 'The comparative of "bad" is "worse" (bad -> worse -> the worst).',
        ),
        SentenceBuilderItem(
          prompt: 'Build a sentence with "-ed" adjective "exhausted" after a long climb:',
          wordTiles: ['The', 'climbers', 'were', 'exhausted', 'after', 'the', 'steep', 'walk.'],
          answerSentence: 'The climbers were exhausted after the steep walk.',
          explanation: 'People feel "exhausted" (-ed); the walk itself is "exhausting" (-ing).',
        ),
        SentenceBuilderItem(
          prompt: 'Build a superlative sentence about the public library:',
          wordTiles: ['The', 'library', 'is', 'the', 'quietest', 'place', 'in', 'our', 'town.'],
          answerSentence: 'The library is the quietest place in our town.',
          explanation: 'Superlative: "the quietest place in...".',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the correct modal obligation for drivers at a red light:',
          choiceOptions: [
            'Drivers don\'t have to stop at a red traffic light.',
            'Drivers must stop at a red traffic light.',
            'Drivers mustn\'t stop at a red traffic light.',
            'Drivers should stopping at a red traffic light.',
          ],
          correctChoiceIndex: 1,
          answerSentence: 'Drivers must stop at a red traffic light.',
          explanation: 'Use "must + base verb" for a strong rule or law.',
        ),
      ],
    ),
    'game_19_4': const WordScrambleGameSpec(
      title: 'Vocabulary Extension',
      subtitle: 'Unit 19 • Vocabulary Extension',
      instructions:
          'Unscramble 10 fresh town, disaster, and life-cycle words!',
      completionTitle: 'Vocabulary Extension Complete!',
      completionSubtitle:
          'You unscrambled all 10 extended consolidation words!',
      items: [
        WordScrambleItem(
          targetWord: 'chrysalis',
          clue: 'Hard protective shell stage where a caterpillar transforms into a butterfly',
          meaning: 'butterfly pupa case',
          iconName: 'star',
        ),
        WordScrambleItem(
          targetWord: 'amphibian',
          clue: 'Cold-blooded animal like a frog that lives both in water and on land',
          meaning: 'frog or toad group',
          iconName: 'star',
        ),
        WordScrambleItem(
          targetWord: 'habitat',
          clue: 'The natural home or environment where an animal or plant lives',
          meaning: 'natural animal home',
          iconName: 'globe',
        ),
        WordScrambleItem(
          targetWord: 'harbour',
          clue: 'Sheltered port on the coast where boats and ships park safely',
          meaning: 'coastal boat port',
          iconName: 'map',
        ),
        WordScrambleItem(
          targetWord: 'library',
          clue: 'Quiet public building in town where people borrow books and study',
          meaning: 'public book building',
          iconName: 'school',
        ),
        WordScrambleItem(
          targetWord: 'stadium',
          clue: 'Large sports arena with rows of seats for thousands of fans',
          meaning: 'sports arena',
          iconName: 'star',
        ),
        WordScrambleItem(
          targetWord: 'landslide',
          clue: 'Disaster when heavy rain causes mud and rocks to slide down a hillside',
          meaning: 'falling hillside rock/mud',
          iconName: 'warning',
        ),
        WordScrambleItem(
          targetWord: 'wildfire',
          clue: 'Fast-spreading fire burning across dry woods or grassland',
          meaning: 'uncontrolled forest blaze',
          iconName: 'warning',
        ),
        WordScrambleItem(
          targetWord: 'pharmacy',
          clue: 'Town shop where a chemist prepares and sells medicine',
          meaning: 'medicine shop',
          iconName: 'shield',
        ),
        WordScrambleItem(
          targetWord: 'fountain',
          clue: 'Decorative water feature in a town square or park that sprays water into the air',
          meaning: 'park water jet',
          iconName: 'globe',
        ),
      ],
    ),

    // =========================================================================
    // UNIT 20 GAME SPECS (CONSOLIDATION)
    // =========================================================================
    'game_20_1': const SorterGameSpec(
      title: 'Verb Cloud Sorter (V2 vs V3 vs Both)',
      subtitle: 'Unit 20 • Book Page 107 (Activity 2)',
      instructions:
          'Sort the Activity 2 verb cloud into Past Simple ONLY (V2), Have/Has Present Perfect ONLY (V3), or Both (V2 = V3)!',
      completionTitle: 'Verb Cloud Sorted!',
      completionSubtitle:
          'You classified all 18 Activity 2 verbs by V2, V3, and Both!',
      autoSpeakOnShow: true,
      categories: [
        SorterCategory(
          id: 'past_simple',
          label: 'With Past Simple (V2 only)',
          colorHex: '#2563EB',
          iconName: 'history',
        ),
        SorterCategory(
          id: 'present_perfect',
          label: 'With Have/Has (V3 only)',
          colorHex: '#059669',
          iconName: 'check',
        ),
        SorterCategory(
          id: 'both',
          label: 'With Both (V2 = V3)',
          colorHex: '#7C3AED',
          iconName: 'star',
        ),
      ],
      items: [
        SorterItem(text: 'saw', hint: 'Activity 2 Example: see -> saw (V2) / seen (V3)', correctCategoryId: 'past_simple'),
        SorterItem(text: 'swam', hint: 'swim -> swam (V2) / swum (V3)', correctCategoryId: 'past_simple'),
        SorterItem(text: 'did', hint: 'do -> did (V2) / done (V3)', correctCategoryId: 'past_simple'),
        SorterItem(text: 'took', hint: 'take -> took (V2) / taken (V3)', correctCategoryId: 'past_simple'),
        SorterItem(text: 'chosen', hint: 'Activity 2 Example: choose -> chose / chosen (V3)', correctCategoryId: 'present_perfect'),
        SorterItem(text: 'eaten', hint: 'eat -> ate / eaten (V3)', correctCategoryId: 'present_perfect'),
        SorterItem(text: 'swum', hint: 'swim -> swam / swum (V3)', correctCategoryId: 'present_perfect'),
        SorterItem(text: 'seen', hint: 'see -> saw / seen (V3)', correctCategoryId: 'present_perfect'),
        SorterItem(text: 'ridden', hint: 'ride -> rode / ridden (V3)', correctCategoryId: 'present_perfect'),
        SorterItem(text: 'built', hint: 'Activity 2 Example: build -> built / built', correctCategoryId: 'both'),
        SorterItem(text: 'fought', hint: 'fight -> fought / fought', correctCategoryId: 'both'),
        SorterItem(text: 'got', hint: 'get -> got / got', correctCategoryId: 'both'),
        SorterItem(text: 'visited', hint: 'Regular verb: visit -> visited / visited', correctCategoryId: 'both'),
        SorterItem(text: 'stayed', hint: 'Regular verb: stay -> stayed / stayed', correctCategoryId: 'both'),
        SorterItem(text: 'told', hint: 'tell -> told / told', correctCategoryId: 'both'),
        SorterItem(text: 'wanted', hint: 'Regular verb: want -> wanted / wanted', correctCategoryId: 'both'),
        SorterItem(text: 'spent', hint: 'spend -> spent / spent', correctCategoryId: 'both'),
        SorterItem(text: 'met', hint: 'meet -> met / met', correctCategoryId: 'both'),
      ],
    ),
    'game_20_2': const QuizDetectiveGameSpec(
      title: 'Tim\'s Adventure & Odd-One-Out Detective',
      subtitle: 'Unit 20 • Book Pages 107–110 (Activities 1, 3, 5 & 8)',
      instructions:
          'Check holiday memories, Tim\'s story tenses, Activity 5 adverbs, and Activity 8A odd-one-out!',
      completionTitle: 'Unit 20 Detective Complete!',
      completionSubtitle:
          'You mastered every consolidation rule across Unit 20!',
      referenceBannerText:
          'Tip: Past simple describes finished past trips ("Last August I went..."); present perfect links past experiences to now ("It is the best show I have seen!").',
      items: [
        QuizDetectiveItem(
          clueText: 'Activity 1 TG Answers: Holiday in London (Vicki) & Holiday in Kep (Kosal and Channy).',
          question: 'What did Vicki do in London, and what did Kosal & Channy do in Kep?',
          choices: [
            'Vicki met old friends and Richard\'s brother; Kosal & Channy went to crab market, bought seafood, went to the beach, and swam.',
            'Vicki went scuba diving; Kosal & Channy set up tents in Mondulkiri.',
            'Vicki swam at the nearby beach; Kosal & Channy met Richard\'s brother.',
            'Vicki climbed Phnom Oral; Kosal & Channy went skiing.',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 1: 1. Vicki (London): met old friends; met Richard\'s brother. 2. Kosal & Channy (Kep): went to crab market; bought seafood; went to the beach; swam.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3A #6 & #9: "It is the best show I ___ (see) in my life!" / "Since we moved to Cambodia, our family ___ (hear) only great things about Mondulkiri."',
          question: 'Which pair of verb forms completes #6 and #9?',
          choices: [
            'have seen ... has heard',
            'saw ... heard',
            'has seen ... have heard',
            'am seeing ... hears',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 3A: 6. have seen; 9. has heard.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3A #10 & #14: "I ___ (go) on camping trips before..." / "I ___ (never be) lost in a forest before, so I didn\'t really know what to do."',
          question: 'Which pair completes #10 and #14 in the TG key?',
          choices: [
            'have gone ... have never been',
            'went ... was never',
            'have went ... have never was',
            'has gone ... has never been',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 3A: 10. have gone; 14. have never been.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 3B #1–3: Tim\'s U.K. trip last August.',
          question: 'How long did Tim\'s family stay in the U.K., and where did they see the show in London?',
          choices: [
            'They stayed for two weeks, and saw the show at the Children\'s Museum.',
            'They stayed for two months, and saw the show at a pagoda.',
            'They stayed for two days, and saw the show in Mondulkiri.',
            'They stayed for one week, and saw the show at the crab market.',
          ],
          correctIndex: 0,
          explanation: 'TG 3B #1 & #3: They stayed in the U.K. for two weeks; they saw the show at the Children\'s Museum.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 5 #1–4: (for, since, already, yet, ever, never — used twice each including example).',
          question: 'Which words complete #1 ("I have ___ packed some food"), #2 ("Kosal has ___ been to any English-speaking countries"), #3 ("finished ___?"), and #4 ("___ 2012")?',
          choices: [
            '1. already, 2. never, 3. yet, 4. since',
            '1. yet, 2. ever, 3. already, 4. for',
            '1. already, 2. ever, 3. yet, 4. for',
            '1. since, 2. never, 3. already, 4. yet',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 5: 1. already; 2. never; 3. yet; 4. since.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 5 #8–10: "8. We have ___ seen our city this polluted." / "9. ...remained almost the same ___ 2010." / "10. ...___ almost [an] hour..."',
          question: 'Which words complete #8, #9, and #10?',
          choices: [
            '8. never, 9. since, 10. for',
            '8. ever, 9. for, 10. since',
            '8. already, 9. since, 10. yet',
            '8. yet, 9. for, 10. already',
          ],
          correctIndex: 0,
          explanation: 'TG Activity 5: 8. never; 9. since; 10. for.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 8A #1–4: (1) swimming-geography-playing games-watching T.V; (2) desert-river-lake-ocean; (3) alligator-turtle-scorpion-cheetah; (4) mosquito-frog-beetle-butterfly.',
          question: 'Which 4 words are the Odd Ones Out in #1–4?',
          choices: [
            'geography, desert, turtle, frog',
            'swimming, river, cheetah, mosquito',
            'watching T.V, ocean, scorpion, beetle',
            'playing games, lake, alligator, butterfly',
          ],
          correctIndex: 0,
          explanation: 'TG 8A: 1. geography; 2. desert; 3. turtle; 4. frog.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 8A #5–8: (5) interested-embarrassed-frightened-worried; (6) tent-skiing-sleeping bag-camping; (7) earthquake-tsunami-rain-tornado; (8) deforestation-water pollution-overfishing-recycling.',
          question: 'Which 4 words are the Odd Ones Out in #5–8?',
          choices: [
            'interested, skiing, rain, recycling',
            'worried, tent, tornado, overfishing',
            'embarrassed, camping, tsunami, deforestation',
            'frightened, sleeping bag, earthquake, water pollution',
          ],
          correctIndex: 0,
          explanation: 'TG 8A: 5. interested; 6. skiing; 7. rain; 8. recycling.',
        ),
      ],
    ),
    'game_20_3': const SentenceBuilderGameSpec(
      title: 'Grammar Extension',
      subtitle: 'Unit 20 • Grammar Extension',
      instructions:
          'Build or choose sentences using Past Simple vs Present Perfect, Reported Speech, and "I\'ll" offers in brand-new situations!',
      completionTitle: 'Grammar Extension Complete!',
      completionSubtitle:
          'You mastered tenses, reported speech, and offers!',
      items: [
        SentenceBuilderItem(
          prompt: 'Farmer: "The river is rising quickly." -> Rewrite in reported speech:',
          wordTiles: ['He', 'said', 'the', 'river', 'was', 'rising', 'quickly.'],
          answerSentence: 'He said the river was rising quickly.',
          explanation: 'In reported speech, present continuous ("is rising") shifts to past continuous ("was rising").',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the accurate reported speech for: Nurse: "We need clean water here."',
          choiceOptions: [
            'She said they needed clean water there.',
            'She said we need clean water here.',
            'She said they are needing clean water there.',
            'She told they needed clean water here.',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'She said they needed clean water there.',
          explanation: '"We" -> "they", "need" -> "needed", and "here" -> "there".',
        ),
        SentenceBuilderItem(
          prompt: 'Teacher: "Our school collects books every term." -> Report it:',
          wordTiles: ['She', 'said', 'their', 'school', 'collected', 'books', 'every', 'term.'],
          answerSentence: 'She said their school collected books every term.',
          explanation: '"Our" -> "their", and present simple "collects" -> past simple "collected".',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the sentence that correctly contrasts Past Simple and Present Perfect:',
          choiceOptions: [
            'I have visited Kampot last July, and I went there three times.',
            'I visited Kampot last July, and I have been there three times.',
            'I have visited Kampot last July, and I have been there three times.',
            'I visited Kampot since July, and I went there three times.',
          ],
          correctChoiceIndex: 1,
          answerSentence: 'I visited Kampot last July, and I have been there three times.',
          explanation: 'Use Past Simple ("visited") with a finished past time ("last July") and Present Perfect ("have been") for life experience.',
        ),
        SentenceBuilderItem(
          prompt: 'Your classmate says: "This suitcase is too heavy for me to lift." Make an "I\'ll" offer:',
          wordTiles: ['I\'ll', 'carry', 'it', 'for', 'you.'],
          answerSentence: 'I\'ll carry it for you.',
          explanation: 'Use "I\'ll + base verb" to offer help.',
        ),
        SentenceBuilderItem(
          prompt: 'Your grandma says: "The room is very dark and I can\'t read." Make an "I\'ll" offer:',
          wordTiles: ['I\'ll', 'turn', 'on', 'the', 'light.'],
          answerSentence: 'I\'ll turn on the light.',
          explanation: 'Use "I\'ll + base verb" for a helpful spontaneous offer.',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the right reported speech for: Guide: "The bus leaves at dawn."',
          choiceOptions: [
            'He said the bus leave at dawn.',
            'He said the bus has left at dawn.',
            'He said the bus left at dawn.',
            'He said the bus is leaving at dawn.',
          ],
          correctChoiceIndex: 2,
          answerSentence: 'He said the bus left at dawn.',
          explanation: 'Present simple "leaves" shifts back to past simple "left".',
        ),
        SentenceBuilderItem(
          prompt: 'Build a present perfect sentence with "since" + past simple clause:',
          wordTiles: ['We', 'have', 'planted', 'fifty', 'trees', 'since', 'April.'],
          answerSentence: 'We have planted fifty trees since April.',
          explanation: 'Use "have + V3" with "since" + starting month.',
        ),
        SentenceBuilderItem(
          prompt: 'Build a reported speech sentence for: Mayor: "Many volunteers are helping us."',
          wordTiles: ['He', 'said', 'many', 'volunteers', 'were', 'helping', 'them.'],
          answerSentence: 'He said many volunteers were helping them.',
          explanation: '"are helping" -> "were helping", and "us" -> "them".',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the sentence where the verb form matches "have/has" (V3):',
          choiceOptions: [
            'Has Bora ever rode a horse on the beach?',
            'Has Bora ever ridden a horse on the beach?',
            'Did Bora ever ridden a horse on the beach?',
            'Has Bora ever ride a horse on the beach?',
          ],
          correctChoiceIndex: 1,
          answerSentence: 'Has Bora ever ridden a horse on the beach?',
          explanation: 'With "Has", always use the past participle V3 ("ridden").',
        ),
      ],
    ),
    'game_20_4': const WordScrambleGameSpec(
      title: 'Vocabulary Extension',
      subtitle: 'Unit 20 • Vocabulary Extension',
      instructions:
          'Unscramble 10 fresh weather, news & travel words!',
      completionTitle: 'Vocabulary Extension Complete!',
      completionSubtitle:
          'You unscrambled all 10 extended consolidation words!',
      items: [
        WordScrambleItem(
          targetWord: 'forecast',
          clue: 'Radio or TV prediction of what the weather will be like tomorrow',
          meaning: 'weather prediction',
          iconName: 'globe',
        ),
        WordScrambleItem(
          targetWord: 'shortage',
          clue: 'Situation when there is not enough water or food for everyone',
          meaning: 'lack of supply',
          iconName: 'warning',
        ),
        WordScrambleItem(
          targetWord: 'harvest',
          clue: 'The time of year when farmers gather ripe crops from the fields',
          meaning: 'crop gathering season',
          iconName: 'food',
        ),
        WordScrambleItem(
          targetWord: 'luggage',
          clue: 'Suitcases and bags that a traveller takes on a journey',
          meaning: 'travel bags',
          iconName: 'trip',
        ),
        WordScrambleItem(
          targetWord: 'passenger',
          clue: 'Person travelling in a bus, train, boat, or plane who is not driving',
          meaning: 'traveller on transport',
          iconName: 'person',
        ),
        WordScrambleItem(
          targetWord: 'irrigation',
          clue: 'Supplying dry farmland with water through pipes or canals',
          meaning: 'watering farm crops',
          iconName: 'globe',
        ),
        WordScrambleItem(
          targetWord: 'rainfall',
          clue: 'The total amount of rain that falls in a place during a month or year',
          meaning: 'amount of rain',
          iconName: 'globe',
        ),
        WordScrambleItem(
          targetWord: 'headline',
          clue: 'The main title printed in large letters at the top of a news report',
          meaning: 'news title',
          iconName: 'school',
        ),
        WordScrambleItem(
          targetWord: 'broadcast',
          clue: 'Programme sent out on radio or television for people to hear or watch',
          meaning: 'radio or TV show',
          iconName: 'star',
        ),
        WordScrambleItem(
          targetWord: 'donation',
          clue: 'Food, water, or money given to help people in need',
          meaning: 'helpful gift to charity',
          iconName: 'shield',
        ),
      ],
    ),
  },
  readAlongPassages: [
    // =========================================================================
    // UNIT 16A READ-ALONG PASSAGES
    // =========================================================================
    ReadAlongPassageModel(
      id: 'read_16a_two_truths',
      unitId: '16A',
      title: 'Unit 16A Reading 1: Two Truths and a Lie (Page 88)',
      characterName: 'Tim, Channy, Lynn & Kosal',
      passageText:
          'Tim, Channy, Lynn, and Kosal are playing Two Truths and a Lie. '
          'Tim says he has seen a ghost, has never fought a bear, and has never eaten crocodile meat. Kosal and Lynn guess right: Tim has never seen a ghost! '
          'Channy says she has been scuba diving, has been camping with friends, and has swum across a lake. That last one is her lie because she has never swum across a lake. '
          'Lynn has ridden a horse and has built a den, but she has never gone star gazing. '
          'Kosal has played water volleyball and learned how to make a fire, but he has never won a boat racing competition.',
      maxPoints: 10,
    ),
    ReadAlongPassageModel(
      id: 'read_16a_rules',
      unitId: '16A',
      title: 'Unit 16A Reading 2: Been vs Gone & Never vs Ever (Pages 87–88)',
      characterName: 'Unit 16A Grammar Guide',
      passageText:
          'When talking about leaving for somewhere in the past, we use been if you have gone somewhere and returned, such as "I\'ve been scuba diving." '
          'If you have gone somewhere and haven\'t returned yet, we use gone. '
          'In present perfect, we use never to show something hasn\'t happened, as in "Tim has never fought a bear." '
          'Because never means not ever, we never write not plus never together. '
          'We use ever in questions like "Have Kosal and Channy ever built a wooden house?" to ask about any time in the past.',
      maxPoints: 10,
    ),

    // =========================================================================
    // UNIT 16B READ-ALONG PASSAGES
    // =========================================================================
    ReadAlongPassageModel(
      id: 'read_16b_conversations',
      unitId: '16B',
      title: 'Unit 16B Reading 1: Fishing & Swimming at Camp (Page 90)',
      characterName: 'Tim, Kosal, Lynn, Vicki & Somnang',
      passageText:
          'Kosal asks Tim if he has caught some fish yet. Tim replies, "Yes, I\'ve already caught three fish! I\'ve done it so many times, so it\'s easy." Kosal says he hasn\'t learned how to fish yet. '
          'Meanwhile, Lynn tells her mum Vicki that she is hungry. Vicki asks, "Haven\'t you eaten lunch yet?" Lynn says camping food has never made her feel full. '
          'Next, Leakhana asks Somnang and Richard why they haven\'t changed their wet clothes yet. Somnang explains that Richard hasn\'t swum across a river yet, so they were trying to do it.',
      maxPoints: 10,
    ),
    ReadAlongPassageModel(
      id: 'read_16b_ibis_rules',
      unitId: '16B',
      title: 'Unit 16B Reading 2: Giant Ibis & Already/Yet Rules (Pages 90–91)',
      characterName: 'Channy & Lynn',
      passageText:
          'Channy says to Lynn, "You\'ve sat here for almost an hour. Have you spotted any birds yet?" '
          'Lynn excitedly answers, "I saw a giant ibis! Here\'s the picture!" Channy says, "Wow! You have already seen our national bird!" '
          'Remember the Look Box rule: in present perfect, we use already between have or has and the main verb in positive sentences. '
          'We use yet at the end of negative sentences and questions, such as "I haven\'t learned how to fish yet" and "Have they eaten dinner yet?"',
      maxPoints: 10,
    ),

    // =========================================================================
    // UNIT 17A READ-ALONG PASSAGES
    // =========================================================================
    ReadAlongPassageModel(
      id: 'read_17a_website',
      unitId: '17A',
      title: 'Unit 17A Reading 1: Mondulkiri-hike.org Packing Guide (Page 93)',
      characterName: 'Mondulkiri-hike.org',
      passageText:
          'At Mondulkiri-hike.org, we want you to enjoy hiking safely in the forests around Mondulkiri. '
          'You must wear real walking boots because other shoes are not strong enough. Bring a small backpack so your arms stay free, and carry a water bottle because it can be hot and sunny. '
          'Always wear a sunhat and put sunscreen on your face and skin. '
          'Because some places have no phone service, bring both a GPS device and a paper map with a compass. '
          'Finally, pack a simple first-aid kit, some snack bars, and a jacket because it can get cold in the evening.',
      maxPoints: 10,
    ),
    ReadAlongPassageModel(
      id: 'read_17a_checklist_chat',
      unitId: '17A',
      title: 'Unit 17A Reading 2: Richard\'s Pre-Hike Checklist (Page 95)',
      characterName: 'Richard, Tim, Kosal & Somnang',
      passageText:
          'Before setting off on their hike, Richard checks the list with Tim, Kosal, and Somnang. '
          'Tim has already filled the water bottles and bought snack bars at the market this morning. '
          'Kosal has looked at the map, planned a route for their hike, and bought a sunhat. '
          'Somnang has found the compass in their tent, and Richard has checked the first-aid kit. '
          'Everybody has put on sunscreen and brought a jacket. Nobody has turned on the GPS or packed the backpacks yet, so they do those things right before setting off.',
      maxPoints: 10,
    ),

    // =========================================================================
    // UNIT 17B READ-ALONG PASSAGES
    // =========================================================================
    ReadAlongPassageModel(
      id: 'read_17b_worried_call',
      unitId: '17B',
      title: 'Unit 17B Reading 1: Waiting at the Campsite (Page 96)',
      characterName: 'Leakhana & Vicki',
      passageText:
          'Leakhana is getting worried about the boys because they set off early this morning and have been hiking in the forest for almost ten hours. '
          'She has been calling Somnang for over an hour, but she can\'t get through, and she has been trying Richard\'s phone too. '
          'Vicki tells her not to worry too much because Richard has been hiking in the forest since he was a little boy. '
          'He has been reading maps and using compasses for thirty years, because he used to go hiking a lot in England.',
      maxPoints: 10,
    ),
    ReadAlongPassageModel(
      id: 'read_17b_rescue_call',
      unitId: '17B',
      title: 'Unit 17B Reading 2: Locating the Road (Pages 96–97)',
      characterName: 'Richard & Vicki',
      passageText:
          'Finally the phone rings, and Richard calls Vicki using Kosal\'s phone. '
          'Richard\'s phone lost signal and Somnang\'s ran out of battery, while Kosal\'s phone has just started working. '
          'Vicki says they have been expecting the boys back since dinner time. '
          'Richard explains they got lost about two hours ago and lost the compass, and Kosal has been trying to get a signal since they got lost. '
          'They have been searching for the road for ages, so Richard sends their location on Google Maps. Vicki laughs because they are only ten minutes\' walk from the road!',
      maxPoints: 10,
    ),

    // =========================================================================
    // UNIT 18 READ-ALONG PASSAGES (REVIEW UNITS 13–17)
    // =========================================================================
    ReadAlongPassageModel(
      id: 'read_18_earth_facts',
      unitId: '18',
      title: 'Unit 18 Reading 1: Earth Features & Numbers (Page 99 & 102)',
      characterName: 'Unit 18 Review Guide',
      passageText:
          'The Ring of Fire has over four hundred and fifty volcanoes. '
          'The earthquake in Haiti hurt as many as three hundred thousand people. '
          'The temperature of a star called Alpha Centauri A is around five thousand five hundred and seventeen degrees Celsius. '
          'The deepest part of the ocean is Challenger Deep at thirty-six thousand two hundred feet. '
          'During the last ice age, glaciers covered most of the land and the sea level was one hundred and twenty-two metres lower. '
          'Phnom Oral is Cambodia\'s highest mountain at one thousand eight hundred and thirteen metres, while Mount Everest is eight thousand eight hundred and forty-eight metres high.',
      maxPoints: 10,
    ),
    ReadAlongPassageModel(
      id: 'read_18_conversations',
      unitId: '18',
      title: 'Unit 18 Reading 2: Camping Conversations (Page 102)',
      characterName: 'Pisey, Channy, Vicki, Richard, Somnang & Kosal',
      passageText:
          'Pisey asks Channy, "Have you told Theary about our trip yet?" Channy answers, "Don\'t worry. I have let her know already. We haven\'t been camping since grade eleven." '
          'At camp, Vicki asks Richard if he has seen Tim since this morning. Leakhana hasn\'t seen the boys for almost an hour, so Somnang says he will go and look for them near the waterfall. '
          'Later, Kosal asks his mum if she has ever built a den. Leakhana says she has never built one, and reminds Kosal to put sunscreen on now or he will get sunburn.',
      maxPoints: 10,
    ),

    // =========================================================================
    // UNIT 19 READ-ALONG PASSAGES (CONSOLIDATION)
    // =========================================================================
    ReadAlongPassageModel(
      id: 'read_19_tongue_twisters',
      unitId: '19',
      title: 'Unit 19 Reading 1: Tongue Twisters & Life Cycles (Pages 103–104)',
      characterName: 'Unit 19 Pronunciation & Science',
      passageText:
          'A tricky, frisky snake with sixty super scally stripes. '
          'Kitty caught the kitten in the kitchen. '
          'The big bug bit the little beetle, but the little beetle bit the big bug back. '
          'In nature, the life cycles of a beetle, frog, and butterfly all start with eggs. '
          'A butterfly\'s larva is called a caterpillar. In a beetle\'s four-stage life cycle, the second stage is the larva. '
          'A frog has five stages in its life cycle, and a tadpole is a young frog with only a head and a tail.',
      maxPoints: 10,
    ),
    ReadAlongPassageModel(
      id: 'read_19_world_records',
      unitId: '19',
      title: 'Unit 19 Reading 2: Amazing Animals & Volcanoes (Page 105)',
      characterName: 'Unit 19 World Records',
      passageText:
          'The fastest land animal is the cheetah. It is faster than a lion or even a giraffe, with a record speed of about one hundred and twenty kilometres per hour. '
          'The blue whale is the largest animal in water, weighing up to one hundred and fifty tons or one hundred and thirty-six thousand and seventy-eight kilograms. '
          'According to experts, the most dangerous volcano is Mount Vesuvius in Italy, which has erupted eight times over the last seventeen thousand years. '
          'Yeak Loam lake is more interesting, cleaner, and smaller than Tonle Sap lake, at only eight hundred metres in diameter.',
      maxPoints: 10,
    ),

    // =========================================================================
    // UNIT 20 READ-ALONG PASSAGES (CONSOLIDATION)
    // =========================================================================
    ReadAlongPassageModel(
      id: 'read_20_tim_story',
      unitId: '20',
      title: 'Unit 20 Reading 1: Tim\'s Holiday & Adventure Story (Page 108)',
      characterName: 'Tim',
      passageText:
          'Good morning everyone. Last August, I went to see my grandparents and uncle in the U.K. We stayed there for two weeks and the weather was lovely. '
          'My sister and I did fun things like swimming, riding bicycles, and eating seafood. Then we visited our uncle in London, and he took us to the Children\'s Museum to see the best show I have seen in my life! '
          'In the last few weeks, our family went camping in Mondulkiri. We went hiking and got lost for hours with hardly any phone signal. '
          'I have never been lost in a forest before, but luckily Kosal finally got a signal on his phone to use Google Maps and we found the nearest road.',
      maxPoints: 10,
    ),
    ReadAlongPassageModel(
      id: 'read_20_drought_report',
      unitId: '20',
      title: 'Unit 20 Reading 2: Drought News Interview & Report (Pages 108–109)',
      characterName: 'Reporter & Villager',
      passageText:
          'The interviewer said he was a news reporter from Cambodia News Radio Network and asked about the drought in the village. '
          'The villager said the drought happened every year in their village and usually lasted for about two months, though now it had lasted over three months. '
          'He said their animals and trees were dying and there were about three hundred and fifty families there. '
          'They had received some help, but food and water were not enough. He said all the villagers were praying for the rain to come soon.',
      maxPoints: 10,
    ),
  ],
  unitTests: [
    UnitTestModel(
      id: 'test_unit_16_1',
      unitId: '16',
      title: 'Unit 16 — Test 1',
      description: 'Covers Unit 16A & 16B (Book Pages 87–92): Present perfect with never, ever, already, and yet, been vs gone, irregular V3 verbs, and textbook adventure activities.',
      accessCode: '1621',
      grammarQuestions: [
        TestQuestionItem(
          id: 'g_16_1_1',
          prompt: '1. In Unit 16A Activity 2A, what are the past participles (V3) of "become", "see", and "eat"?',
          options: ['became, saw, ate', 'become, seen, eaten', 'becomed, seed, eated', 'become, saw, eaten'],
          correctAnswer: 'become, seen, eaten',
          correctIndex: 1,
          explanation: 'Activity 2A: become -> become; see -> seen; eat -> eaten.',
        ),
        TestQuestionItem(
          id: 'g_16_1_2',
          prompt: '2. Complete Activity 3B #1: "Tim _______ (never / fight) a bear."',
          options: ['has never fought', "hasn't never fought", 'have never fought', 'has never fighted'],
          correctAnswer: 'has never fought',
          correctIndex: 0,
          explanation: 'Activity 3B #1: "Tim has never fought a bear."',
        ),
        TestQuestionItem(
          id: 'g_16_1_3',
          prompt: '3. Complete Activity 3B #2: "This is the second time Channy _______ (go) camping."',
          options: ['have gone', 'has went', 'went', 'has gone'],
          correctAnswer: 'has gone',
          correctIndex: 3,
          explanation: 'Activity 3B #2: "This is the second time Channy has gone camping."',
        ),
        TestQuestionItem(
          id: 'g_16_1_4',
          prompt: '4. In Unit 16A Activity 4 #1 & #7, which option correctly fixes BOTH "She\'s never sleep in a tent" and "Have Nary tell you about her secret?"?',
          options: ["She's never sleeped in a tent. / Have Nary told you about her secret?", "She hasn't never slept in a tent. / Has Nary tell you about her secret?", "She's never slept in a tent. / Has Nary told you about her secret?", "She's never slept in a tent. / Did Nary told you about her secret?"],
          correctAnswer: "She's never slept in a tent. / Has Nary told you about her secret?",
          correctIndex: 2,
          explanation: 'Activity 4 #1 & #7: sleep -> slept (V3); Have Nary tell -> Has Nary told.',
        ),
        TestQuestionItem(
          id: 'g_16_1_5',
          prompt: '5. According to the Unit 16A Focus Box, what is the difference between "I\'ve been scuba diving" and "He\'s gone scuba diving"?',
          options: ['"been" means still in the water; "gone" means returned last year', '"been" means visited and returned; "gone" means went and hasn\'t returned yet', '"been" is only for negative sentences; "gone" is only for questions', 'There is no difference between "been" and "gone"'],
          correctAnswer: '"been" means visited and returned; "gone" means went and hasn\'t returned yet',
          correctIndex: 1,
          explanation: 'Focus Box (Page 87): "been" = gone somewhere and returned; "gone" = still there.',
        ),
        TestQuestionItem(
          id: 'g_16_1_6',
          prompt: '6. According to the Unit 16B Look Box (Page 91), where do we place "already" and "yet"?',
          options: ['"already" goes between have/has and V3 in positive sentences; "yet" goes at the end of negatives and questions', '"already" goes at the end of questions; "yet" goes between have/has and V3', 'Both "already" and "yet" go before the subject', '"already" is for negatives only; "yet" is for positive statements only'],
          correctAnswer: '"already" goes between have/has and V3 in positive sentences; "yet" goes at the end of negatives and questions',
          correctIndex: 0,
          explanation: 'Look Box (Page 91): Put "already" between have/has and the main verb; put "yet" at the end of negatives and questions.',
        ),
        TestQuestionItem(
          id: 'g_16_1_7',
          prompt: '7. Correct the Unit 16B Activity 3A mistakes: "I have yet been skiing." and "She hasn\'t caught already a rabbit."',
          options: ['I have been skiing yet. / She has already not caught a rabbit.', "I already have been skiing yet. / She hasn't yet caught a rabbit.", "I haven't already been skiing. / She has caught a rabbit yet.", "I have already been skiing. / She hasn't caught a rabbit yet."],
          correctAnswer: "I have already been skiing. / She hasn't caught a rabbit yet.",
          correctIndex: 3,
          explanation: 'Activity 3B #1 & #2: Positive uses "already" after have; negative uses "yet" at the end.',
        ),
        TestQuestionItem(
          id: 'g_16_1_8',
          prompt: '8. Complete Unit 16B Activity 4 #1 & #2: "We _______ (sleep / never) in a cave." / "_______ you _______ (see / ever) such a beautiful sunset?"',
          options: ["haven't never slept / Has ... ever saw", 'have slept never / Have ... never seen', 'have never slept / Have ... ever seen', 'has never slept / Did ... ever see'],
          correctAnswer: 'have never slept / Have ... ever seen',
          correctIndex: 2,
          explanation: 'Activity 4 #1 & #2: "We have never slept in a cave." / "Have you ever seen such a beautiful sunset?"',
        ),
        TestQuestionItem(
          id: 'g_16_1_9',
          prompt: '9. Complete Unit 16B Activity 4 #3: "Why _______ you _______ a fire _______? It\'s almost dark!"',
          options: ["haven't ... make ... already", "haven't ... made ... yet", "didn't ... made ... yet", "hasn't ... made ... yet"],
          correctAnswer: "haven't ... made ... yet",
          correctIndex: 1,
          explanation: 'Activity 4 #3: "Why haven\'t you made a fire yet? It\'s almost dark!"',
        ),
        TestQuestionItem(
          id: 'g_16_1_10',
          prompt: '10. Complete Unit 16B Activity 4 #4 & #5: "You\'re too late. John _______ water skiing." / "Lin _______ a picnic in the forest _______."',
          options: ["has already gone / hasn't had ... yet", "has gone already / haven't had ... yet", "have already gone / hasn't have ... already", 'has yet gone / has already not had'],
          correctAnswer: "has already gone / hasn't had ... yet",
          correctIndex: 0,
          explanation: 'Activity 4 #4 & #5: "John has already gone water skiing." / "Lin hasn\'t had a picnic in the forest yet."',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'v_16_1_1',
          prompt: '1. In Unit 16A Activity 1, which phrases match the verbs "become", "eat", and "meet"?',
          options: ['become a camel, eat a ghost, meet skydiving', 'become lost, eat skiing, meet a bear', 'become a king, eat a camel, meet scuba diving', 'become a scuba diver, eat a live octopus, meet a king'],
          correctAnswer: 'become a scuba diver, eat a live octopus, meet a king',
          correctIndex: 3,
          explanation: 'Activity 1 (Page 87): become a scuba diver; eat a live octopus; meet a king.',
        ),
        TestQuestionItem(
          id: 'v_16_1_2',
          prompt: '2. In Unit 16A Activity 1, which verbs complete "_______ a camel", "_______ a bear", and "_______ lost"?',
          options: ['go a camel, see a bear, become lost', 'meet a camel, eat a bear, ride lost', 'ride a camel, fight a bear, get lost', 'fight a camel, ride a bear, go lost'],
          correctAnswer: 'ride a camel, fight a bear, get lost',
          correctIndex: 2,
          explanation: 'Activity 1 (Page 87): ride a camel; fight a bear; get lost.',
        ),
        TestQuestionItem(
          id: 'v_16_1_3',
          prompt: "3. In Unit 16A Two Truths and a Lie (Activity 3A), what was Channy's LIE?",
          options: ['She said she had been scuba diving last December.', 'She said she had swum across a lake, but she has never swum across a lake.', 'She said she had been camping with friends.', 'She said she had ridden a horse.'],
          correctAnswer: 'She said she had swum across a lake, but she has never swum across a lake.',
          correctIndex: 1,
          explanation: 'Activity 3A #2 & #3: Channy has been scuba diving and camping, but she has NEVER swum across a lake.',
        ),
        TestQuestionItem(
          id: 'v_16_1_4',
          prompt: '4. In Unit 16A Activity 3A, what has Kosal done, and what has he NEVER done?',
          options: ['He has played water volleyball and learned to make a fire, but he has never won a boat racing competition.', 'He has won a boat racing competition, but he has never played water volleyball.', 'He has built a den, but he has never gone star gazing.', 'He has seen a ghost, but he has never eaten crocodile meat.'],
          correctAnswer: 'He has played water volleyball and learned to make a fire, but he has never won a boat racing competition.',
          correctIndex: 0,
          explanation: 'Activity 3A #6 & #7: Kosal has played water volleyball and learned to make a fire, but never won a boat racing competition.',
        ),
        TestQuestionItem(
          id: 'v_16_1_5',
          prompt: '5. In Unit 16A Activity 5, which outdoor activity means "looking at the stars in the night sky"?',
          options: ['go skydiving', 'go water skiing', 'build a den', 'go star gazing'],
          correctAnswer: 'go star gazing',
          correctIndex: 3,
          explanation: 'Activity 3A & 5: go star gazing.',
        ),
        TestQuestionItem(
          id: 'v_16_1_6',
          prompt: '6. In Unit 16B Activity 2A, why is Tim confident about fishing while Kosal is not?',
          options: ["Kosal has already caught three fish, while Tim hasn't caught any yet.", 'Both Tim and Kosal have never seen a fishing rod.', "Tim has already caught three fish and done it many times, while Kosal hasn't learned how to fish yet.", 'Tim bought three fish at the market.'],
          correctAnswer: "Tim has already caught three fish and done it many times, while Kosal hasn't learned how to fish yet.",
          correctIndex: 2,
          explanation: "Activity 2A Conversation 1: Tim has already caught three fish; Kosal hasn't learned how to fish yet.",
        ),
        TestQuestionItem(
          id: 'v_16_1_7',
          prompt: '7. In Unit 16B Activity 2A, why are Somnang and Richard wearing wet clothes?',
          options: ['They fell out of a boat during a boat race.', "Richard hasn't swum across a river yet, so they were trying to swim across the river.", 'They were caught in a heavy rainstorm.', 'They were washing dishes in the lake.'],
          correctAnswer: "Richard hasn't swum across a river yet, so they were trying to swim across the river.",
          correctIndex: 1,
          explanation: "Activity 2A Conversation 3: Richard hasn't swum across a river yet, so Somnang was helping him try.",
        ),
        TestQuestionItem(
          id: 'v_16_1_8',
          prompt: '8. In Unit 16B Activity 2A, what bird did Lynn take a picture of after sitting for nearly an hour?',
          options: ["A giant ibis — Cambodia's national bird", 'A wild peacock', 'A mountain eagle', 'A white swan'],
          correctAnswer: "A giant ibis — Cambodia's national bird",
          correctIndex: 0,
          explanation: "Activity 2A Conversation 4: Lynn saw a giant ibis, Cambodia's national bird.",
        ),
        TestQuestionItem(
          id: 'v_16_1_9',
          prompt: '9. In Unit 16B Activity 5 (Page 91), which four experiences are shown in Pictures 1–4?',
          options: ['eat an octopus, ride a camel, go skiing, and see a ghost', 'build a wooden house, catch a rabbit, make a fire, and sleep in a cave', 'go scuba diving, go skydiving, fight a bear, and meet a king', 'eat a cricket, go bee-hunting, ride an elephant, and run a marathon in a forest'],
          correctAnswer: 'eat a cricket, go bee-hunting, ride an elephant, and run a marathon in a forest',
          correctIndex: 3,
          explanation: 'Activity 5 (Page 91): 1. eat a cricket; 2. go bee-hunting; 3. ride an elephant; 4. run a marathon in a forest.',
        ),
        TestQuestionItem(
          id: 'v_16_1_10',
          prompt: "10. In Unit 16B Activity 6 (Page 92), why hasn't the speaker ever run away from a spider?",
          options: ['Because the speaker has never seen a spider', 'Because spiders only live in caves', 'Because the speaker is not scared of them', 'Because the speaker cannot run fast'],
          correctAnswer: 'Because the speaker is not scared of them',
          correctIndex: 2,
          explanation: 'Activity 6 Example (Page 92): "No, I haven\'t. I\'m not scared of them!"',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'p_16_1_1',
          word: 'adventure',
          phoneticHint: '/ədˈventʃə(r)/ • Unit 16 topic word',
          imagePaths: ['assets/starter_images/u16a_1.jpg'],
        ),
        VocabWord(
          id: 'p_16_1_2',
          word: 'octopus',
          phoneticHint: '/ˈɒktəpəs/ • "eat a live octopus"',
          imagePaths: ['assets/starter_images/u16a_1.jpg'],
        ),
        VocabWord(
          id: 'p_16_1_3',
          word: 'skydiving',
          phoneticHint: '/ˈskaɪdaɪvɪŋ/ • "go skydiving"',
          imagePaths: ['assets/starter_images/u16a_2.jpg'],
        ),
        VocabWord(
          id: 'p_16_1_4',
          word: 'already',
          phoneticHint: '/ɔːlˈredi/ • positive present perfect adverb',
          imagePaths: ['assets/starter_images/u16b_1.jpg'],
        ),
        VocabWord(
          id: 'p_16_1_5',
          word: 'ibis',
          phoneticHint: '/ˈaɪbɪs/ • "giant ibis" (national bird)',
          imagePaths: ['assets/starter_images/u16b_2.jpg'],
        ),
      ],
    ),

    UnitTestModel(
      id: 'test_unit_16_2',
      unitId: '16',
      title: 'Unit 16 — Test 2',
      description: 'Extension test for Unit 16: Tests present perfect (ever, never, already, yet, been vs gone, irregular V3s) and adventure vocabulary in 100% fresh contexts.',
      accessCode: '1622',
      grammarQuestions: [
        TestQuestionItem(
          id: 'g_16_2_1',
          prompt: '1. "Where are Sophea and Rith?" — "They _______ to the kayak rental shop, and they\'ll be back in twenty minutes."',
          options: ['have been', 'have gone', 'went already', 'are been'],
          correctAnswer: 'have gone',
          correctIndex: 1,
          explanation: 'Use "have gone" because they are still at the shop and haven\'t returned yet.',
        ),
        TestQuestionItem(
          id: 'g_16_2_2',
          prompt: '2. "You don\'t need to explain the rules to Dara — he _______ this board game several times."',
          options: ['has already played', 'has yet played', "hasn't played already", 'already has play'],
          correctAnswer: 'has already played',
          correctIndex: 0,
          explanation: 'Put "already" between "has" and the V3 verb ("played") in a positive sentence.',
        ),
        TestQuestionItem(
          id: 'g_16_2_3',
          prompt: '3. Choose the sentence that is 100% grammatically accurate:',
          options: ["I haven't never ridden a zip-line across a canyon.", 'Have your brother ever swum in the sea at night?', 'We have already saw the waterfall twice this week.', "Malis has never swum in a mountain river, and she hasn't tried kayaking yet."],
          correctAnswer: "Malis has never swum in a mountain river, and she hasn't tried kayaking yet.",
          correctIndex: 3,
          explanation: 'The accurate sentence uses "has never swum" (V3, no double negative) and "hasn\'t tried ... yet" (yet at the end).',
        ),
        TestQuestionItem(
          id: 'g_16_2_4',
          prompt: '4. "_______ the new nature reserve in Koh Kong _______?" — "No, we plan to go next month."',
          options: ['Have you already visited ... yet', 'Did you visited ... ever', 'Have you visited ... yet', 'Have you never visit ... yet'],
          correctAnswer: 'Have you visited ... yet',
          correctIndex: 2,
          explanation: 'Use "Have you + V3 ... yet?" at the end of a present perfect question.',
        ),
        TestQuestionItem(
          id: 'g_16_2_5',
          prompt: '5. Complete the dialogue: "_______ any wild gibbons on this trail?" — "No, I\'ve _______ heard their calls, but I haven\'t seen one _______."',
          options: ['Did you ever see / yet / already', 'Have you ever seen / already / yet', 'Have you never seen / yet / already', 'Has you ever seen / already / never'],
          correctAnswer: 'Have you ever seen / already / yet',
          correctIndex: 1,
          explanation: '"Have you ever seen...?" (question) -> "I\'ve already heard..." (positive) -> "...haven\'t seen one yet" (negative).',
        ),
        TestQuestionItem(
          id: 'g_16_2_6',
          prompt: '6. Which sentence uses the past participle (V3) of "choose" and "catch" accurately?',
          options: ['Our leader has chosen the safest path, but nobody has caught any fish yet.', 'Our leader has chose the safest path and has catched two crabs.', 'Our leader chosen the safest path and caught two fish yet.', 'Has our leader ever chose a path or caught a crab?'],
          correctAnswer: 'Our leader has chosen the safest path, but nobody has caught any fish yet.',
          correctIndex: 0,
          explanation: 'choose -> chosen (V3); catch -> caught (V3).',
        ),
        TestQuestionItem(
          id: 'g_16_2_7',
          prompt: '7. "My uncle _______ to three continents, so he knows how to pack lightly."',
          options: ['has gone', 'have been', 'is gone', 'has been'],
          correctAnswer: 'has been',
          correctIndex: 3,
          explanation: 'Use "has been" for life experience of visiting places and returning.',
        ),
        TestQuestionItem(
          id: 'g_16_2_8',
          prompt: '8. Why is "They haven\'t never slept in a hammock" incorrect in standard English?',
          options: ['Because "slept" is the past simple V2, not V3', 'Because "never" must always go at the very end of the sentence', 'Because "haven\'t" (not) + "never" creates an incorrect double negative', 'Because "they" requires "hasn\'t"'],
          correctAnswer: 'Because "haven\'t" (not) + "never" creates an incorrect double negative',
          correctIndex: 2,
          explanation: '"Never" already means "not ever", so combining "haven\'t" and "never" is a double negative.',
        ),
        TestQuestionItem(
          id: 'g_16_2_9',
          prompt: '9. Complete with the right irregular V3 forms: "Have you ever _______ (ride) a camel or _______ (eat) raw seafood?"',
          options: ['rode ... ate', 'ridden ... eaten', 'rided ... eaten', 'ridden ... ate'],
          correctAnswer: 'ridden ... eaten',
          correctIndex: 1,
          explanation: 'ride -> ridden (V3); eat -> eaten (V3).',
        ),
        TestQuestionItem(
          id: 'g_16_2_10',
          prompt: '10. "Don\'t wake Bona up — he has _______ fallen asleep, and the sun hasn\'t risen _______."',
          options: ['already ... yet', 'yet ... already', 'never ... ever', 'ever ... already'],
          correctAnswer: 'already ... yet',
          correctIndex: 0,
          explanation: '"has already fallen asleep" (positive) and "hasn\'t risen yet" (negative).',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'v_16_2_1',
          prompt: '1. Before diving deep underwater to look at coral reefs, divers must train to _______ a certified scuba diver.',
          options: ['get', 'fight', 'ride', 'become'],
          correctAnswer: 'become',
          correctIndex: 3,
          explanation: 'Unit 16 collocation: "become a scuba diver".',
        ),
        TestQuestionItem(
          id: 'v_16_2_2',
          prompt: '2. On clear nights far from city lights, campers lie on blankets to _______ and spot constellations.',
          options: ['go bee-hunting', 'go water skiing', 'go star gazing', 'play water volleyball'],
          correctAnswer: 'go star gazing',
          correctIndex: 2,
          explanation: '"go star gazing" means looking at the stars in the night sky.',
        ),
        TestQuestionItem(
          id: 'v_16_2_3',
          prompt: '3. The children collected fallen branches and big leaves in the woods to _______ a secret _______ where they could hide from the rain.',
          options: ['fight ... bear', 'build ... den', 'catch ... rabbit', 'ride ... camel'],
          correctAnswer: 'build ... den',
          correctIndex: 1,
          explanation: 'Unit 16 collocation: "build a den" (a small outdoor shelter).',
        ),
        TestQuestionItem(
          id: 'v_16_2_4',
          prompt: '4. If you walk off the marked forest trail without a guide, it is very easy to _______.',
          options: ['get lost', 'meet a king', 'win a competition', 'spot a bird'],
          correctAnswer: 'get lost',
          correctIndex: 0,
          explanation: 'Unit 16 collocation: "get lost".',
        ),
        TestQuestionItem(
          id: 'v_16_2_5',
          prompt: '5. Jumping from an aeroplane at 4,000 metres with a parachute is called _______.',
          options: ['water skiing', 'scuba diving', 'bird-watching', 'skydiving'],
          correctAnswer: 'skydiving',
          correctIndex: 3,
          explanation: '"skydiving" is jumping from an aircraft with a parachute.',
        ),
        TestQuestionItem(
          id: 'v_16_2_6',
          prompt: '6. In coastal provinces, villagers sometimes climb tall forest trees with smoke torches to _______ and collect wild honey.',
          options: ['go skiing', 'play water volleyball', 'go bee-hunting', 'ride a horse'],
          correctAnswer: 'go bee-hunting',
          correctIndex: 2,
          explanation: 'Unit 16B vocabulary: "go bee-hunting" (collecting honey from wild bees in the forest).',
        ),
        TestQuestionItem(
          id: 'v_16_2_7',
          prompt: '7. A _______ is a forty-two-kilometre long-distance running race that requires months of training.',
          options: ['picnic', 'marathon', 'campsite', 'den'],
          correctAnswer: 'marathon',
          correctIndex: 1,
          explanation: 'Unit 16B vocabulary: "run a marathon".',
        ),
        TestQuestionItem(
          id: 'v_16_2_8',
          prompt: '8. Which creature has eight tentacles and lives on the ocean floor?',
          options: ['An octopus', 'A cricket', 'A giant ibis', 'A scorpion'],
          correctAnswer: 'An octopus',
          correctIndex: 0,
          explanation: 'Unit 16A vocabulary: "octopus".',
        ),
        TestQuestionItem(
          id: 'v_16_2_9',
          prompt: '9. When we reached the top of the hill at 6:00 p.m., we took photos of the orange _______ over the lake.',
          options: ['cave', 'ghost', 'secret', 'sunset'],
          correctAnswer: 'sunset',
          correctIndex: 3,
          explanation: 'Unit 16B vocabulary: "sunset" (when the sun goes down in the evening).',
        ),
        TestQuestionItem(
          id: 'v_16_2_10',
          prompt: '10. Quietly walking through the wetlands with binoculars to identify rare species like the giant ibis is called _______.',
          options: ['water skiing', 'boat racing', 'bird-watching', 'skydiving'],
          correctAnswer: 'bird-watching',
          correctIndex: 2,
          explanation: 'Unit 16B vocabulary: "bird-watching" (spotting and observing wild birds).',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'p_16_2_1',
          word: 'crocodile',
          phoneticHint: '/ˈkrɒkədaɪl/ • large river reptile',
          imagePaths: ['assets/starter_images/u16a_1.jpg'],
        ),
        VocabWord(
          id: 'p_16_2_2',
          word: 'fought',
          phoneticHint: '/fɔːt/ • past participle (V3) of fight',
          imagePaths: ['assets/starter_images/u16a_2.jpg'],
        ),
        VocabWord(
          id: 'p_16_2_3',
          word: 'sunset',
          phoneticHint: '/ˈsʌnset/ • evening sky when the sun goes down',
          imagePaths: ['assets/starter_images/u16b_1.jpg'],
        ),
        VocabWord(
          id: 'p_16_2_4',
          word: 'cricket',
          phoneticHint: '/ˈkrɪkɪt/ • jumping insect',
          imagePaths: ['assets/starter_images/u16b_2.jpg'],
        ),
        VocabWord(
          id: 'p_16_2_5',
          word: 'elephant',
          phoneticHint: '/ˈelɪfənt/ • large wild mammal with a trunk',
          imagePaths: ['assets/starter_images/u16b_2.jpg'],
        ),
      ],
    ),

    UnitTestModel(
      id: 'test_unit_17_1',
      unitId: '17',
      title: 'Unit 17 — Test 1',
      description: "Covers Unit 17A & 17B (Book Pages 93–98): Mondulkiri-hike.org packing guide, Richard's checklist, surprised negative questions, phone rescue phrases, and present perfect continuous with for and since.",
      accessCode: '1721',
      grammarQuestions: [
        TestQuestionItem(
          id: 'g_17_1_1',
          prompt: '1. According to the Unit 17A Focus Box (Page 94), why do we use a negative question like "Haven\'t you bought a sunhat?"?',
          options: ['To ask a polite question about last year', 'To show surprise or annoyance when we expected the person to have done it', 'To talk about an action that is happening right now', 'To refuse an offer politely'],
          correctAnswer: 'To show surprise or annoyance when we expected the person to have done it',
          correctIndex: 1,
          explanation: 'Focus Box (Page 94): Negative questions show surprise or annoyance when we expected something to be done.',
        ),
        TestQuestionItem(
          id: 'g_17_1_2',
          prompt: '2. Match the Unit 17A Activity 3 problems to the surprised questions: (a) "The sun is burning my skin." / (b) "I\'ve fallen down and hurt my leg."',
          options: ["(a) Haven't you got any sunscreen? / (b) Haven't you got a first-aid kit?", "(a) Haven't you got a compass? / (b) Haven't you got a snack bar?", "(a) Have you never got a jacket? / (b) Haven't you got a map?", "(a) Haven't you got walking boots? / (b) Haven't you got a water bottle?"],
          correctAnswer: "(a) Haven't you got any sunscreen? / (b) Haven't you got a first-aid kit?",
          correctIndex: 0,
          explanation: 'Activity 3 Example & #2: burning skin -> sunscreen; hurt leg -> first-aid kit.',
        ),
        TestQuestionItem(
          id: 'g_17_1_3',
          prompt: '3. In Unit 17A Activity 4B, what does "Who\'s" stand for in "Who\'s filled the water bottles?" — "Tim\'s filled the water bottles."?',
          options: ['Who is / Tim is', 'Who was / Tim was', "Whose / Tim's", 'Who has / Tim has'],
          correctAnswer: 'Who has / Tim has',
          correctIndex: 3,
          explanation: 'Activity 4B: Before a past participle V3 ("filled"), "\'s" stands for "has".',
        ),
        TestQuestionItem(
          id: 'g_17_1_4',
          prompt: '4. Complete Unit 17A Activity 5: "_______ you _______ on the GPS yet?" — "No, I _______ done that yet."',
          options: ["Have ... turn / didn't", "Hasn't ... turned / haven't", "Haven't ... turned / haven't", "Didn't ... turned / hasn't"],
          correctAnswer: "Haven't ... turned / haven't",
          correctIndex: 2,
          explanation: 'Activity 5 (Page 95): "Haven\'t you turned on the GPS yet?" — "No, I haven\'t done that yet."',
        ),
        TestQuestionItem(
          id: 'g_17_1_5',
          prompt: '5. Which question is a neutral/normal question rather than a surprised negative question?',
          options: ["Haven't you bought a sunhat?", 'Have you bought a sunhat?', "Haven't you packed your backpack yet?", "Why haven't you put on sunscreen?"],
          correctAnswer: 'Have you bought a sunhat?',
          correctIndex: 1,
          explanation: 'Focus Box (Page 94): "Have you bought a sunhat?" is a normal positive question.',
        ),
        TestQuestionItem(
          id: 'g_17_1_6',
          prompt: '6. What is the structure of the Present Perfect Continuous in Unit 17B Activity 4A?',
          options: ['have / has + been + -ing form', 'have / has + past participle (V3) only', 'was / were + -ing form', 'am / is / are + been + V1'],
          correctAnswer: 'have / has + been + -ing form',
          correctIndex: 0,
          explanation: 'Activity 4A #2 (Page 97): have/has + been + -ing form.',
        ),
        TestQuestionItem(
          id: 'g_17_1_7',
          prompt: '7. In Unit 17B Activity 4A #3 & #4, how do we use "for" and "since"?',
          options: ['We use "for" for the starting time, and "since" for the amount of time.', 'We only use "for" in questions and "since" in negatives.', 'Both "for" and "since" mean "tomorrow".', 'We use "for" to show an amount of time, and "since" to show the time when an action started.'],
          correctAnswer: 'We use "for" to show an amount of time, and "since" to show the time when an action started.',
          correctIndex: 3,
          explanation: 'Activity 4A #3 & #4: "for" = amount of time; "since" = when the action started.',
        ),
        TestQuestionItem(
          id: 'g_17_1_8',
          prompt: '8. Complete Unit 17B Activity 4B #1 & #2: "I _______ (try) to call him _______ over an hour." / "Richard _______ (hike) in the forest _______ he was a little boy."',
          options: ["'ve been trying ... since / has been hiking ... for", 'have trying ... for / has hiking ... since', "'ve been trying ... for / has been hiking ... since", 'tried ... for / hiked ... since'],
          correctAnswer: "'ve been trying ... for / has been hiking ... since",
          correctIndex: 2,
          explanation: "Activity 4B #1 & #2: 've been trying ... for over an hour; has been hiking ... since he was a little boy.",
        ),
        TestQuestionItem(
          id: 'g_17_1_9',
          prompt: '9. Complete Unit 17B Activity 4B #4 & #6: "We _______ (expect) you to come back _______ dinner time." / "How long _______ (you / worry) about being stuck there?"',
          options: ["'ve been expecting ... for / has you been worrying", "'ve been expecting ... since / have you been worrying", 'are expecting ... since / did you worrying', "'ve expected ... for / were you worrying"],
          correctAnswer: "'ve been expecting ... since / have you been worrying",
          correctIndex: 1,
          explanation: "Activity 4B #4 & #6: We've been expecting ... since dinner time; How long have you been worrying...?",
        ),
        TestQuestionItem(
          id: 'g_17_1_10',
          prompt: '10. According to the TG Tip on Page 98, why do we say "I\'ve known your brother for five years" instead of "I\'ve been knowing..."?',
          options: ['Because "know" is a state verb, and state verbs are not used in continuous forms', 'Because "know" is a regular verb', 'Because "for five years" can only be used with past simple', 'Because "brother" is singular'],
          correctAnswer: 'Because "know" is a state verb, and state verbs are not used in continuous forms',
          correctIndex: 0,
          explanation: 'TG Page 98 Tip: State verbs like "know" and "like" use Present Perfect Simple, not continuous.',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'v_17_1_1',
          prompt: '1. According to Mondulkiri-hike.org (Unit 17A Page 93), why must you wear real walking boots and carry a small backpack?',
          options: ['Walking boots are cheaper, and a small backpack keeps you warm at night.', 'Walking boots have a built-in GPS, and backpacks block the sun.', 'Other shoes are too heavy, and a backpack replaces a water bottle.', 'Other shoes are not strong enough, and a small backpack keeps your arms free.'],
          correctAnswer: 'Other shoes are not strong enough, and a small backpack keeps your arms free.',
          correctIndex: 3,
          explanation: 'Page 93: Other shoes are not strong enough; other bags are difficult to carry and you need your arms free.',
        ),
        TestQuestionItem(
          id: 'v_17_1_2',
          prompt: '2. According to Mondulkiri-hike.org, why do you need a paper map and a compass even if you bring a phone with Google Maps?',
          options: ['Because Google Maps only shows rivers', 'Because phones are not allowed in Mondulkiri', 'Because in some places in the forest there is no phone service', 'Because a paper map keeps the rain off your head'],
          correctAnswer: 'Because in some places in the forest there is no phone service',
          correctIndex: 2,
          explanation: 'Page 93: "In some places there is no phone service, so you\'ll need a paper map and a compass..."',
        ),
        TestQuestionItem(
          id: 'v_17_1_3',
          prompt: '3. What does Mondulkiri-hike.org say is inside a simple first-aid kit, and why should you pack a jacket on a hot day?',
          options: ['Snack bars and sunscreen; because jackets protect against mosquitoes', 'Some bandages and basic medicine; because it can get cold in the forest in the evening', 'A compass and a map; because it rains every morning', 'Walking boots and a sunhat; because the wind is strong at noon'],
          correctAnswer: 'Some bandages and basic medicine; because it can get cold in the forest in the evening',
          correctIndex: 1,
          explanation: 'Page 93: A simple first-aid kit has bandages and basic medicine; it can get cold in the forest in the evening.',
        ),
        TestQuestionItem(
          id: 'v_17_1_4',
          prompt: "4. On Richard's checklist (Unit 17A Activity 4A), which tasks have Tim and Kosal done?",
          options: ['Tim filled the water bottles and bought snack bars; Kosal looked at the map, planned a route, and got a sunhat.', 'Tim found the compass; Kosal checked the first-aid kit.', 'Tim turned on the GPS; Kosal packed the backpacks.', 'Neither Tim nor Kosal has done anything on the checklist yet.'],
          correctAnswer: 'Tim filled the water bottles and bought snack bars; Kosal looked at the map, planned a route, and got a sunhat.',
          correctIndex: 0,
          explanation: 'Activity 4A Audioscript: Tim did #1 and #2; Kosal did #3 and #7.',
        ),
        TestQuestionItem(
          id: 'v_17_1_5',
          prompt: "5. On Richard's checklist (Activity 4A), which TWO tasks has NOBODY done yet before they set off?",
          options: ['Put on sunscreen (#8) and bring a jacket (#9)', 'Find the compass (#4) and check the first-aid kit (#6)', 'Fill the water bottles (#1) and buy snack bars (#2)', 'Turn on the GPS on the phone (#5) and pack the backpacks (#10)'],
          correctAnswer: 'Turn on the GPS on the phone (#5) and pack the backpacks (#10)',
          correctIndex: 3,
          explanation: 'Activity 4A Audioscript: Everyone put on sunscreen and brought a jacket, but nobody has turned on the GPS or packed the backpacks yet.',
        ),
        TestQuestionItem(
          id: 'v_17_1_6',
          prompt: '6. In Unit 17B Activity 2, how long have the boys been walking in the forest, and how long has Richard been using maps and compasses?',
          options: ['They have been walking for over an hour; Richard has been using maps for two hours.', 'They have been walking since dinner time; Richard has been using maps since this morning.', 'They have been walking for almost ten hours; Richard has been using maps and compasses for thirty years.', 'They have been walking for thirty years; Richard has been using maps for ten hours.'],
          correctAnswer: 'They have been walking for almost ten hours; Richard has been using maps and compasses for thirty years.',
          correctIndex: 2,
          explanation: 'Activity 2 #1 & #4: for almost ten hours; for thirty years.',
        ),
        TestQuestionItem(
          id: 'v_17_1_7',
          prompt: "7. In Unit 17B Activity 2, what happened to Richard's phone, Somnang's phone, and Kosal's phone?",
          options: ["Richard's phone lost signal, Somnang's ran out of battery, and Kosal's phone has just started working.", "Richard's phone ran out of battery, Somnang's worked fine, and Kosal lost his phone.", 'All three phones ran out of battery at the same time.', "Kosal's phone fell into the river."],
          correctAnswer: "Richard's phone lost signal, Somnang's ran out of battery, and Kosal's phone has just started working.",
          correctIndex: 0,
          explanation: 'Activity 2 Audioscript: "My phone\'s lost signal and Somnang\'s has run out of battery. Kosal\'s phone has just started working."',
        ),
        TestQuestionItem(
          id: 'v_17_1_8',
          prompt: '8. Complete Unit 17B Activity 3B #1 & #4: "Leakhana\'s been trying to call Somnang for ages but she _______." / "Please _______ so that I know where you are."',
          options: ['loses signal / run out of battery', "can't get through / send your location", 'uses the GPS / be stuck', 'locates the road / survive'],
          correctAnswer: "can't get through / send your location",
          correctIndex: 1,
          explanation: "Activity 3B #1 & #4: can't get through; send your location.",
        ),
        TestQuestionItem(
          id: 'v_17_1_9',
          prompt: '9. In Unit 17B Activity 3C, what are the exact meanings of "survive", "rescue", and "locate somebody"?',
          options: ['survive = live through a dangerous situation; rescue = save somebody in danger; locate = find exactly where somebody is', 'survive = save somebody; rescue = cannot move; locate = run out of battery', 'survive = find a road; rescue = lose signal; locate = live through danger', 'survive = call a friend; rescue = pack a bag; locate = wear boots'],
          correctAnswer: 'survive = live through a dangerous situation; rescue = save somebody in danger; locate = find exactly where somebody is',
          correctIndex: 0,
          explanation: 'Activity 3C: 1. be stuck = b; 2. survive = d; 3. rescue = a; 4. locate somebody = c.',
        ),
        TestQuestionItem(
          id: 'v_17_1_10',
          prompt: '10. Why does Vicki laugh at the end of the Unit 17B phone call when she checks their location on Google Maps?',
          options: ['Because the boys are already sitting at the campsite.', 'Because Richard is holding the map upside down.', 'Because Somnang bought a new compass.', "Because the boys are only ten minutes' walk away from the road!"],
          correctAnswer: "Because the boys are only ten minutes' walk away from the road!",
          correctIndex: 3,
          explanation: 'Activity 2 Audioscript: "You are ten minutes\' walk away from the road! I\'m sure you will survive!"',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'p_17_1_1',
          word: 'backpack',
          phoneticHint: '/ˈbækpæk/ • small bag carried on your back',
          imagePaths: ['assets/starter_images/u17a_1.jpg'],
        ),
        VocabWord(
          id: 'p_17_1_2',
          word: 'compass',
          phoneticHint: '/ˈkʌmpəs/ • tool that points north',
          imagePaths: ['assets/starter_images/u17a_2.jpg'],
        ),
        VocabWord(
          id: 'p_17_1_3',
          word: 'sunscreen',
          phoneticHint: '/ˈsʌnskriːn/ • lotion that protects skin from sunburn',
          imagePaths: ['assets/starter_images/u17a_2.jpg'],
        ),
        VocabWord(
          id: 'p_17_1_4',
          word: 'signal',
          phoneticHint: '/ˈsɪɡnəl/ • "lose signal"',
          imagePaths: ['assets/starter_images/u17b_1.jpg'],
        ),
        VocabWord(
          id: 'p_17_1_5',
          word: 'battery',
          phoneticHint: '/ˈbætəri/ • "run out of battery"',
          imagePaths: ['assets/starter_images/u17b_1.jpg'],
        ),
      ],
    ),

    UnitTestModel(
      id: 'test_unit_17_2',
      unitId: '17',
      title: 'Unit 17 — Test 2',
      description: 'Extension test for Unit 17: Tests negative present perfect questions, present perfect continuous vs simple, for/since, and hiking/rescue vocabulary in 100% fresh contexts.',
      accessCode: '1722',
      grammarQuestions: [
        TestQuestionItem(
          id: 'g_17_2_1',
          prompt: "1. It is 5:30 p.m. and the hikers still haven't reached the valley camp. Which question shows the ranger's surprise?",
          options: ['Have they arrived at the valley camp?', 'Did they reach the valley camp yesterday?', "Haven't they reached the valley camp yet?", "Why they haven't reached the valley camp?"],
          correctAnswer: "Haven't they reached the valley camp yet?",
          correctIndex: 2,
          explanation: 'Use a negative present perfect question ("Haven\'t they reached ... yet?") to express surprise that an expected action hasn\'t happened.',
        ),
        TestQuestionItem(
          id: 'g_17_2_2',
          prompt: '2. "Your ankle is bleeding! _______ a bandage in your first-aid kit?"',
          options: ['Have you never', "Haven't you got", "Didn't you had", "Aren't you got"],
          correctAnswer: "Haven't you got",
          correctIndex: 1,
          explanation: '"Haven\'t you got...?" expresses surprise that someone doesn\'t have an essential item ready.',
        ),
        TestQuestionItem(
          id: 'g_17_2_3',
          prompt: '3. Complete the sentence: "The rescue team _______ for the missing climbers _______ dawn, and they won\'t stop until they locate them."',
          options: ['has been searching ... since', 'have been searching ... for', 'is searching ... since', 'has searched ... for'],
          correctAnswer: 'has been searching ... since',
          correctIndex: 0,
          explanation: 'Collective singular "The rescue team" takes "has been searching" + "since dawn" (starting point).',
        ),
        TestQuestionItem(
          id: 'g_17_2_4',
          prompt: '4. Choose the sentence that is 100% grammatically correct:',
          options: ["We've been knowing the park ranger since three years.", "We've known the park ranger since three years, and he's guiding us for Monday.", "We've been knowing the park ranger for three years.", "We've known the park ranger for three years, and he's been guiding us since Monday."],
          correctAnswer: "We've known the park ranger for three years, and he's been guiding us since Monday.",
          correctIndex: 3,
          explanation: '"know" is a state verb (Present Perfect Simple "have known" + "for three years"), while "guide" is an action verb ("has been guiding" + "since Monday").',
        ),
        TestQuestionItem(
          id: 'g_17_2_5',
          prompt: '5. "How long _______ your phone _______ for a network signal?" — "_______ we walked into this deep canyon."',
          options: ['have ... been searching / For', 'has ... searching / Since', 'has ... been searching / Since', 'did ... search / For'],
          correctAnswer: 'has ... been searching / Since',
          correctIndex: 2,
          explanation: 'Singular "your phone" -> "has ... been searching"; a past simple clause ("we walked...") requires "Since".',
        ),
        TestQuestionItem(
          id: 'g_17_2_6',
          prompt: '6. Look at the contracted form "\'s" in: "Who\'s checked the compass? Dara\'s checked it, and he\'s waiting outside." What do the three "\'s" contractions stand for?',
          options: ['is, is, has', 'has, has, is', 'has, is, is', 'has, has, has'],
          correctAnswer: 'has, has, is',
          correctIndex: 1,
          explanation: 'Before V3 ("checked"), "\'s" = "has"; before "-ing" ("waiting"), "\'s" = "is".',
        ),
        TestQuestionItem(
          id: 'g_17_2_7',
          prompt: '7. Which time expression can ONLY follow "for" (and NEVER "since")?',
          options: ['nearly four hours', 'last Tuesday morning', 'the sun went down', "eight o'clock"],
          correctAnswer: 'nearly four hours',
          correctIndex: 0,
          explanation: '"nearly four hours" is a length/duration of time, so it takes "for".',
        ),
        TestQuestionItem(
          id: 'g_17_2_8',
          prompt: '8. "Why are your shoulders so red?" — "I _______ in the hot sun _______ noon, and I forgot to put on sunscreen!"',
          options: ['have walked ... for', 'was walking ... since', 'am walking ... for', 'have been walking ... since'],
          correctAnswer: 'have been walking ... since',
          correctIndex: 3,
          explanation: 'Present perfect continuous ("have been walking") explains a present result ("red shoulders"), with "since noon".',
        ),
        TestQuestionItem(
          id: 'g_17_2_9',
          prompt: '9. Spot and fix the error: "How long have Sophy been trying to get through to her mum?"',
          options: ['How long have Sophy trying to get through to her mum?', 'How long did Sophy been trying to get through to her mum?', 'How long has Sophy been trying to get through to her mum?', 'How long has Sophy been try to get through to her mum?'],
          correctAnswer: 'How long has Sophy been trying to get through to her mum?',
          correctIndex: 2,
          explanation: 'Singular subject "Sophy" requires "has ... been trying".',
        ),
        TestQuestionItem(
          id: 'g_17_2_10',
          prompt: '10. "_______ the hikers _______ their water bottles yet?" — "Yes, they\'ve _______ filled them at the spring."',
          options: ['Have ... fill / yet', "Haven't ... filled / already", "Haven't ... filled / yet", "Didn't ... fill / already"],
          correctAnswer: "Haven't ... filled / already",
          correctIndex: 1,
          explanation: 'Negative question "Haven\'t ... filled ... yet?" + positive answer with "already".',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'v_17_2_1',
          prompt: "1. I dialled the emergency number three times, but the line was busy and I couldn't _______.",
          options: ['get through', 'run out', 'set off', 'put on'],
          correctAnswer: 'get through',
          correctIndex: 0,
          explanation: 'Unit 17B phrase: "get through" = connect by phone to the person you are calling.',
        ),
        TestQuestionItem(
          id: 'v_17_2_2',
          prompt: '2. If your phone battery drops to 2% in the forest, you should immediately _______ on a map app before the screen dies.',
          options: ['lose your compass', 'pack your backpack', 'buy snack bars', 'send your location'],
          correctAnswer: 'send your location',
          correctIndex: 3,
          explanation: 'Unit 17B phrase: "send your location".',
        ),
        TestQuestionItem(
          id: 'v_17_2_3',
          prompt: "3. Our jeep's wheels sank into deep mud on the forest track, so we were completely _______ for two hours.",
          options: ['rescued', 'located', 'stuck', 'prepared'],
          correctAnswer: 'stuck',
          correctIndex: 2,
          explanation: 'Unit 17B vocabulary: "be stuck" = unable to move.',
        ),
        TestQuestionItem(
          id: 'v_17_2_4',
          prompt: "4. When hikers don't have cell service, they use a magnetic _______ together with a paper map to see which way north is.",
          options: ['sunhat', 'compass', 'snack bar', 'first-aid kit'],
          correctAnswer: 'compass',
          correctIndex: 1,
          explanation: 'Unit 17A vocabulary: "compass".',
        ),
        TestQuestionItem(
          id: 'v_17_2_5',
          prompt: '5. Even when the afternoon temperature is 34 °C, experienced trekkers pack a warm _______ because mountain forests cool down quickly after dark.',
          options: ['jacket', 'sunscreen', 'water bottle', 'GPS device'],
          correctAnswer: 'jacket',
          correctIndex: 0,
          explanation: 'Unit 17A vocabulary: "jacket".',
        ),
        TestQuestionItem(
          id: 'v_17_2_6',
          prompt: "6. Thanks to the pilot's quick thinking, all twelve passengers managed to _______ the helicopter crash in the mountains.",
          options: ['locate', 'expect', 'search', 'survive'],
          correctAnswer: 'survive',
          correctIndex: 3,
          explanation: 'Unit 17B vocabulary: "survive" = stay alive through a dangerous situation.',
        ),
        TestQuestionItem(
          id: 'v_17_2_7',
          prompt: '7. Before we _______ on our morning hike, our leader ticked off all ten items on the safety _______.',
          options: ['got through ... battery', 'ran out ... signal', 'set off ... checklist', 'fell down ... medicine'],
          correctAnswer: 'set off ... checklist',
          correctIndex: 2,
          explanation: 'Unit 17A vocabulary: "set off" (start a journey) and "checklist".',
        ),
        TestQuestionItem(
          id: 'v_17_2_8',
          prompt: '8. Which pair of items from Unit 17A protects you specifically from the hot sun?',
          options: ['A compass and a paper map', 'A sunhat and sunscreen', 'Walking boots and a first-aid kit', 'A jacket and snack bars'],
          correctAnswer: 'A sunhat and sunscreen',
          correctIndex: 1,
          explanation: 'Unit 17A: A sunhat protects your head and sunscreen protects your face and skin from the sun.',
        ),
        TestQuestionItem(
          id: 'v_17_2_9',
          prompt: '9. Using satellite signals, a _______ can _______ your exact position anywhere on Earth.',
          options: ['GPS device ... locate', 'first-aid kit ... rescue', 'snack bar ... survive', 'water bottle ... expect'],
          correctAnswer: 'GPS device ... locate',
          correctIndex: 0,
          explanation: 'Unit 17A/17B vocabulary: "GPS device" and "locate" (find the exact position).',
        ),
        TestQuestionItem(
          id: 'v_17_2_10',
          prompt: '10. If a hiker twists an ankle on a steep trail, a helicopter crew may be sent to _______ them from the mountain.',
          options: ['lose', 'worry', 'charge', 'rescue'],
          correctAnswer: 'rescue',
          correctIndex: 3,
          explanation: 'Unit 17B vocabulary: "rescue" = save someone from a dangerous situation.',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'p_17_2_1',
          word: 'jacket',
          phoneticHint: '/ˈdʒækɪt/ • warm coat for cool forest evenings',
          imagePaths: ['assets/starter_images/u17a_1.jpg'],
        ),
        VocabWord(
          id: 'p_17_2_2',
          word: 'medicine',
          phoneticHint: '/ˈmedɪsɪn/ • inside a first-aid kit',
          imagePaths: ['assets/starter_images/u17a_2.jpg'],
        ),
        VocabWord(
          id: 'p_17_2_3',
          word: 'location',
          phoneticHint: '/ləʊˈkeɪʃn/ • "send your location"',
          imagePaths: ['assets/starter_images/u17b_2.jpg'],
        ),
        VocabWord(
          id: 'p_17_2_4',
          word: 'survive',
          phoneticHint: '/səˈvaɪv/ • live through a dangerous situation',
          imagePaths: ['assets/starter_images/u17b_2.jpg'],
        ),
        VocabWord(
          id: 'p_17_2_5',
          word: 'rescue',
          phoneticHint: '/ˈreskjuː/ • save somebody who is in danger',
          imagePaths: ['assets/starter_images/u17b_2.jpg'],
        ),
      ],
    ),

    UnitTestModel(
      id: 'test_unit_18_1',
      unitId: '18',
      title: 'Unit 18 — Test 1',
      description: 'Covers Unit 18 (Book Pages 99–102): Geographical features, large numbers in words, future "will" decisions/promises, Channy & Lynn\'s checklists, "have got", and Race Against Time.',
      accessCode: '1821',
      grammarQuestions: [
        TestQuestionItem(
          id: 'g_18_1_1',
          prompt: '1. In Unit 18 Activity 3 #1 & #5, which future "will" sentences match (a) Dara\'s stuff is everywhere before his trip tomorrow, and (b) Tim\'s friend fell into the river?',
          options: ['He packs his bags yesterday. / Tim has rescued his friend tomorrow.', 'He will packed his bags soon. / Tim will rescuing his friend.', 'He will pack his bags soon. / Tim will rescue his friend.', 'He is pack his bags. / Tim rescued his friend soon.'],
          correctAnswer: 'He will pack his bags soon. / Tim will rescue his friend.',
          correctIndex: 2,
          explanation: 'Activity 3 #1 & #5: "He will pack his bags soon." / "Tim will rescue his friend."',
        ),
        TestQuestionItem(
          id: 'g_18_1_2',
          prompt: '2. In Unit 18 Activity 4A #2 & #5, how do we form present perfect questions from "ever / see / volcanoes" and "ever / borrow / a cooking pot / from / other campers"?',
          options: ['Did you ever saw volcanoes? / Have you ever borrow a cooking pot?', 'Have you ever seen volcanoes? / Have you ever borrowed a cooking pot from other campers?', 'Has you ever seen volcanoes? / Had you ever borrowed a cooking pot?', 'Have you never seen volcanoes? / Do you ever borrowed a cooking pot?'],
          correctAnswer: 'Have you ever seen volcanoes? / Have you ever borrowed a cooking pot from other campers?',
          correctIndex: 1,
          explanation: 'Activity 4A #2 & #5: "Have you ever seen volcanoes?" / "Have you ever borrowed a cooking pot from other campers?"',
        ),
        TestQuestionItem(
          id: 'g_18_1_3',
          prompt: "3. In Unit 18 Activity 5 (Page 100), which sentence accurately describes Channy's checklist (✗ on mosquito repellent, ✓ on tent)?",
          options: ["Channy hasn't sprayed mosquito repellent yet, but she has put up the tent.", "Channy has already sprayed mosquito repellent, but she hasn't put up the tent yet.", "Channy didn't sprayed mosquito repellent yet.", "Channy haven't sprayed mosquito repellent yet."],
          correctAnswer: "Channy hasn't sprayed mosquito repellent yet, but she has put up the tent.",
          correctIndex: 0,
          explanation: "Activity 5: Channy hasn't sprayed mosquito repellent yet (✗); Channy has put up the tent (✓).",
        ),
        TestQuestionItem(
          id: 'g_18_1_4',
          prompt: "4. In Unit 18 Activity 5 (Page 100), which sentence accurately describes Lynn's checklist (✓ on walking boots, ✗ on charging phones)?",
          options: ["Lynn hasn't bought walking boots yet, and she has charged the phones.", 'Lynn has build a den and charged the phones.', 'Lynn have bought walking boots.', "Lynn has bought a pair of walking boots, but she hasn't charged the phones."],
          correctAnswer: "Lynn has bought a pair of walking boots, but she hasn't charged the phones.",
          correctIndex: 3,
          explanation: "Activity 5: Lynn has bought a pair of walking boots (✓); Lynn hasn't charged the phones (✗).",
        ),
        TestQuestionItem(
          id: 'g_18_1_5',
          prompt: '5. Complete Unit 18 Activity 7 Conversation 1 (#1–3): "Have you told Theary about our trip _______?" — "Don\'t worry. I _______ her know _______."',
          options: ['already / let / yet', 'ever / have let / never', 'yet / have let / already', 'since / will let / for'],
          correctAnswer: 'yet / have let / already',
          correctIndex: 2,
          explanation: 'Activity 7 #1–3: 1. yet; 2. have let; 3. already.',
        ),
        TestQuestionItem(
          id: 'g_18_1_6',
          prompt: '6. Complete Unit 18 Activity 7 Conversation 1 (#4–6): "I\'m _______ excited! How long _______ it been?" — "We haven\'t been camping _______ grade 11."',
          options: ['such / have / for', 'so / has / since', 'very / is / for', 'too / was / since'],
          correctAnswer: 'so / has / since',
          correctIndex: 1,
          explanation: 'Activity 7 #4–6: 4. so; 5. has; 6. since.',
        ),
        TestQuestionItem(
          id: 'g_18_1_7',
          prompt: '7. Complete Unit 18 Activity 7 Conversation 2 (#7–9): "Have you seen Tim? I haven\'t seen him _______ this morning." — "Yes, he and Kosal _______ to the waterfall to find some mushrooms."',
          options: ['since / have gone', 'for / have been', 'already / went', 'yet / will go'],
          correctAnswer: 'since / have gone',
          correctIndex: 0,
          explanation: 'Activity 7 #7–9: 7. Have you seen; 8. since; 9. have gone (they are still at the waterfall).',
        ),
        TestQuestionItem(
          id: 'g_18_1_8',
          prompt: '8. Complete Unit 18 Activity 7 Conversation 2 (#10–12): "I haven\'t seen the boys _______ almost an hour!" — "Don\'t worry! I _______ and look for them. They _______ fine!"',
          options: ['since / have gone / are', 'for / went / were', 'yet / will going / will', 'for / will go / will be'],
          correctAnswer: 'for / will go / will be',
          correctIndex: 3,
          explanation: 'Activity 7 #10–12: 10. for; 11. will go; 12. will be.',
        ),
        TestQuestionItem(
          id: 'g_18_1_9',
          prompt: '9. Complete Unit 18 Activity 7 Conversation 3 (#13–14): "Mum, have you _______ built a den?" — "No, I have _______ built one."',
          options: ['never / ever', 'already / yet', 'ever / never', 'yet / already'],
          correctAnswer: 'ever / never',
          correctIndex: 2,
          explanation: 'Activity 7 #13–14: 13. ever; 14. never.',
        ),
        TestQuestionItem(
          id: 'g_18_1_10',
          prompt: '10. Complete Unit 18 Activity 7 Conversation 3 (#15–17): "Have you applied any sunscreen _______?" — "No, I _______." — "Put some on now! You _______ sunburn!"',
          options: ["already / didn't / have got", "yet / haven't / will get", "ever / hasn't / get", "yet / don't / got"],
          correctAnswer: "yet / haven't / will get",
          correctIndex: 1,
          explanation: "Activity 7 #15–17: 15. yet; 16. haven't; 17. will get.",
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'v_18_1_1',
          prompt: '1. In Unit 18 Activity 1A #1 & #2, how many volcanoes are in the Ring of Fire, and what hurt 300,000 people in Haiti?',
          options: ['Over 450 volcanoes; an earthquake in Haiti', 'Over 122 volcanoes; a glacier in Haiti', 'Over 1,813 volcanoes; a star in Haiti', 'Over 5,517 volcanoes; a mountain in Haiti'],
          correctAnswer: 'Over 450 volcanoes; an earthquake in Haiti',
          correctIndex: 0,
          explanation: 'Activity 1A #1 & #2: Over 450 volcanoes; the earthquake in Haiti hurt as many as 300,000 people.',
        ),
        TestQuestionItem(
          id: 'v_18_1_2',
          prompt: '2. In Unit 18 Activity 1A #3 & #4, what is Alpha Centauri A (5,517 °C), and what is Challenger Deep (36,200 feet)?',
          options: ['Alpha Centauri A is a volcano; Challenger Deep is a glacier.', 'Alpha Centauri A is an ocean; Challenger Deep is a mountain.', 'Alpha Centauri A is a desert; Challenger Deep is a river.', 'Alpha Centauri A is a star; Challenger Deep is the deepest part of the ocean.'],
          correctAnswer: 'Alpha Centauri A is a star; Challenger Deep is the deepest part of the ocean.',
          correctIndex: 3,
          explanation: 'Activity 1A #3 & #4: 3. star; 4. ocean.',
        ),
        TestQuestionItem(
          id: 'v_18_1_3',
          prompt: '3. In Unit 18 Activity 1A #5 & #6, what covered most of the land during the last ice age (when sea level was 122 m lower), and what is Phnom Oral (1,813 m)?',
          options: ['Volcanoes covered the land; Phnom Oral is the deepest ocean.', 'Oceans covered the land; Phnom Oral is a star.', 'Glaciers covered the land; Phnom Oral is the highest mountain in Cambodia.', 'Forests covered the land; Phnom Oral is a glacier.'],
          correctAnswer: 'Glaciers covered the land; Phnom Oral is the highest mountain in Cambodia.',
          correctIndex: 2,
          explanation: 'Activity 1A #5 & #6: 5. glaciers; 6. mountain.',
        ),
        TestQuestionItem(
          id: 'v_18_1_4',
          prompt: '4. In Unit 18 Activity 1B, how do you write the numbers 450 and 300,000 in words?',
          options: ['Forty-five hundred; Thirty thousand', 'Four hundred and fifty; Three hundred thousand', 'Four thousand fifty; Three million', 'Four hundred fifteen; Three hundred and thousand'],
          correctAnswer: 'Four hundred and fifty; Three hundred thousand',
          correctIndex: 1,
          explanation: 'TG Activity 1B: 1. 450 = Four hundred and fifty; 2. 300,000 = Three hundred thousand.',
        ),
        TestQuestionItem(
          id: 'v_18_1_5',
          prompt: '5. In Unit 18 Activity 1B, how do you write 5,517 and 122 in words?',
          options: ['Five thousand five hundred and seventeen; One hundred and twenty-two', 'Fifty-five thousand seventeen; Twelve hundred and two', 'Five hundred fifty-seven; One hundred twenty', 'Five thousand five hundred seventy; One thousand twenty-two'],
          correctAnswer: 'Five thousand five hundred and seventeen; One hundred and twenty-two',
          correctIndex: 0,
          explanation: 'TG Activity 1B: 3. 5,517 = Five thousand five hundred and seventeen; 5. 122 = One hundred and twenty-two.',
        ),
        TestQuestionItem(
          id: 'v_18_1_6',
          prompt: '6. In Unit 18 Activity 2 Example ("It\'s when you put fuel in your car"), what phrase is being defined?',
          options: ['put up a tent', 'run out of battery', 'set off', 'fill up'],
          correctAnswer: 'fill up',
          correctIndex: 3,
          explanation: 'Activity 2 Example (Page 99): "fill up" = put fuel in your car.',
        ),
        TestQuestionItem(
          id: 'v_18_1_7',
          prompt: '7. In Unit 18 Activity 5, what two small items has Lynn put in her bag (#3), and what has Channy prepared (#5)?',
          options: ['Lynn has put a sunhat and sunscreen in the bag; Channy has caught three fish.', 'Lynn has put a map and a compass in the bag; Channy has built a den.', 'Lynn has put a pocket knife and some batteries in the bag; Channy has prepared lunch.', 'Lynn has put a first-aid kit in the bag; Channy has charged the phones.'],
          correctAnswer: 'Lynn has put a pocket knife and some batteries in the bag; Channy has prepared lunch.',
          correctIndex: 2,
          explanation: 'TG Activity 5: Lynn #3 = a pocket knife and some batteries; Channy #5 = prepared lunch.',
        ),
        TestQuestionItem(
          id: 'v_18_1_8',
          prompt: '8. In Unit 18 Activity 6 ("Have you got...?"), which camping items are pictured in the grid on Page 101?',
          options: ['a surfboard, skis, a parachute, a bicycle, and a piano', 'matches, a compass, a map, a sleeping bag, a cooking pot, walking boots, a first-aid kit, and a backpack', 'a television, a sofa, a refrigerator, and a washing machine', 'a crown, a throne, a sword, and a shield'],
          correctAnswer: 'matches, a compass, a map, a sleeping bag, a cooking pot, walking boots, a first-aid kit, and a backpack',
          correctIndex: 1,
          explanation: 'Activity 6 (Page 101): Camping gear grid used with "I\'ve got..." / "Have you got...?".',
        ),
        TestQuestionItem(
          id: 'v_18_1_9',
          prompt: '9. In Unit 18 Activity 8 (Race Against Time #1–3), what is the height of Mount Everest, who planned the camping route, and who will pass Kosal two bottles of water?',
          options: ['8,848 metres; Tim planned the route; Leakhana will pass Kosal two bottles of water.', '1,813 metres; Richard planned the route; Vicki will pass Kosal water.', '36,200 feet; Kosal planned the route; Channy will pass water.', '5,517 metres; Somnang planned the route; Lynn will pass water.'],
          correctAnswer: '8,848 metres; Tim planned the route; Leakhana will pass Kosal two bottles of water.',
          correctIndex: 0,
          explanation: 'TG Activity 8 #1–3: 8,848 metres; Tim; Leakhana.',
        ),
        TestQuestionItem(
          id: 'v_18_1_10',
          prompt: '10. In Unit 18 Activity 8 (Race Against Time #4–5), who has built a den, and why must you wear real walking boots when hiking in Mondulkiri?',
          options: ['Channy has built a den; because walking boots are waterproof.', 'Tim has built a den; because there are snakes on the road.', 'Kosal has built a den; because boots are lighter than sandals.', 'Lynn has built a den; because other shoes are not strong enough.'],
          correctAnswer: 'Lynn has built a den; because other shoes are not strong enough.',
          correctIndex: 3,
          explanation: 'TG Activity 8 #4–5: Lynn has built a den; because other shoes are not strong enough.',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'p_18_1_1',
          word: 'volcanoes',
          phoneticHint: '/vɒlˈkeɪnəʊz/ • Ring of Fire has over 450 volcanoes',
          imagePaths: ['assets/starter_images/u18_1.jpg'],
        ),
        VocabWord(
          id: 'p_18_1_2',
          word: 'earthquake',
          phoneticHint: '/ˈɜːθkweɪk/ • sudden ground shaking disaster',
          imagePaths: ['assets/starter_images/u18_1.jpg'],
        ),
        VocabWord(
          id: 'p_18_1_3',
          word: 'glaciers',
          phoneticHint: '/ˈɡlæsiəz/ • huge sheets of ice',
          imagePaths: ['assets/starter_images/u18_1.jpg'],
        ),
        VocabWord(
          id: 'p_18_1_4',
          word: 'mountain',
          phoneticHint: "/ˈmaʊntən/ • Phnom Oral is Cambodia's highest mountain",
          imagePaths: ['assets/starter_images/u18_2.jpg'],
        ),
        VocabWord(
          id: 'p_18_1_5',
          word: 'sunburn',
          phoneticHint: '/ˈsʌnbɜːn/ • red painful skin from the sun',
          imagePaths: ['assets/starter_images/u18_2.jpg'],
        ),
      ],
    ),

    UnitTestModel(
      id: 'test_unit_18_2',
      unitId: '18',
      title: 'Unit 18 — Test 2',
      description: 'Extension test for Unit 18: Tests future "will", present perfect (already, yet, ever, never, for, since), "have got", large numbers, and geography/camping vocabulary in fresh contexts.',
      accessCode: '1822',
      grammarQuestions: [
        TestQuestionItem(
          id: 'g_18_2_1',
          prompt: '1. "Oh no, our torch has just stopped working!" — "Don\'t worry, I _______ some spare batteries in my jacket pocket; I _______ them in for you now."',
          options: ['will have ... have put', 'had got ... put', 'have got ... will put', 'have got ... have put'],
          correctAnswer: 'have got ... will put',
          correctIndex: 2,
          explanation: 'Use "have got" for current possession and "will put" for a spontaneous offer/decision made right now.',
        ),
        TestQuestionItem(
          id: 'g_18_2_2',
          prompt: '2. Complete the dialogue: "_______ you _______ the weather forecast for our island trip _______?" — "Yes, I\'ve _______ checked it, and it _______ sunny all weekend!"',
          options: ['Did ... check ... already / yet / is', 'Have ... checked ... yet / already / will be', 'Have ... check ... yet / already / will be', "Haven't ... checked ... already / yet / was"],
          correctAnswer: 'Have ... checked ... yet / already / will be',
          correctIndex: 1,
          explanation: '"Have you checked ... yet?" -> "I\'ve already checked it" -> prediction "it will be sunny".',
        ),
        TestQuestionItem(
          id: 'g_18_2_3',
          prompt: '3. Choose the sentence that uses "since" and "for" with 100% accuracy:',
          options: ["We haven't camped by the ocean for three years, and we have been here since Friday afternoon.", "We haven't camped by the ocean since three years, and it has rained since two days.", "We didn't camp by the ocean since Friday, and we are here for three years.", 'We have camped here since three hours and for Friday afternoon.'],
          correctAnswer: "We haven't camped by the ocean for three years, and we have been here since Friday afternoon.",
          correctIndex: 0,
          explanation: '"for three years" (duration) + "since Friday afternoon" (starting point).',
        ),
        TestQuestionItem(
          id: 'g_18_2_4',
          prompt: '4. "Where is Nary?" — "She _______ to the spring to fill the water bottles, and she _______ back in five minutes."',
          options: ['has been ... is', 'went ... has been', 'has gone ... was', 'has gone ... will be'],
          correctAnswer: 'has gone ... will be',
          correctIndex: 3,
          explanation: 'She is still at the spring ("has gone") and will return soon ("will be").',
        ),
        TestQuestionItem(
          id: 'g_18_2_5',
          prompt: '5. How is the number "42,609" written accurately in words?',
          options: ['Four hundred twenty-six thousand and nine', 'Forty-two thousand sixty-nine', 'Forty-two thousand six hundred and nine', 'Four thousand two hundred and sixty-nine'],
          correctAnswer: 'Forty-two thousand six hundred and nine',
          correctIndex: 2,
          explanation: '42,000 = forty-two thousand; 609 = six hundred and nine.',
        ),
        TestQuestionItem(
          id: 'g_18_2_6',
          prompt: '6. Which sentence expresses a future PROMISE using "will"?',
          options: ["I've never forgotten my compass before.", 'I promise I will plan the mountain route carefully and share our location tonight.', 'Have you ever planned a route with a paper map?', 'We have already packed the gas stove.'],
          correctAnswer: 'I promise I will plan the mountain route carefully and share our location tonight.',
          correctIndex: 1,
          explanation: '"I promise I will plan..." uses "will + base verb" for a promise.',
        ),
        TestQuestionItem(
          id: 'g_18_2_7',
          prompt: '7. Choose the correct negative response to "Has Bora put up the green tent yet?":',
          options: ["No, he hasn't put it up yet, but he will do it before sunset.", "No, he hasn't already put it up, so he did it tomorrow.", "No, he didn't put it up yet, and he has done it soon.", "No, he haven't put it up yet."],
          correctAnswer: "No, he hasn't put it up yet, but he will do it before sunset.",
          correctIndex: 0,
          explanation: '"hasn\'t put it up yet" + future promise "he will do it before sunset".',
        ),
        TestQuestionItem(
          id: 'g_18_2_8',
          prompt: '8. Complete: "_______ your team ever _______ a glacier?" — "No, we have _______ seen one in real life."',
          options: ['Have ... visited / ever', 'Has ... visit / never', 'Did ... visited / yet', 'Has ... visited / never'],
          correctAnswer: 'Has ... visited / never',
          correctIndex: 3,
          explanation: 'Collective singular "your team" takes "Has ... visited", and the negative experience answer uses "never".',
        ),
        TestQuestionItem(
          id: 'g_18_2_9',
          prompt: '9. Why is "I haven\'t seen my cousin for last August" wrong?',
          options: ['"haven\'t seen" should be "didn\'t saw"', '"last August" requires "already"', '"last August" is a specific point in time in the past, so it requires "since last August"', '"cousin" must be plural'],
          correctAnswer: '"last August" is a specific point in time in the past, so it requires "since last August"',
          correctIndex: 2,
          explanation: 'Use "since" with a specific starting point ("since last August") and "for" with a length of time ("for eight months").',
        ),
        TestQuestionItem(
          id: 'g_18_2_10',
          prompt: '10. Choose the question that correctly asks about a classmate\'s camping equipment using "have got":',
          options: ['Have your brother got a pocket knife in his backpack?', 'Has your brother got a pocket knife and spare batteries in his backpack?', 'Does your brother has got a pocket knife?', 'Did your brother got a pocket knife yet?'],
          correctAnswer: 'Has your brother got a pocket knife and spare batteries in his backpack?',
          correctIndex: 1,
          explanation: 'Singular "your brother" takes "Has ... got ...?".',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'v_18_2_1',
          prompt: "1. Before driving four hours into the mountains, we stopped at a petrol station to _______ the car's tank.",
          options: ['fill up', 'put up', 'get through', 'run out'],
          correctAnswer: 'fill up',
          correctIndex: 0,
          explanation: 'Unit 18 review vocabulary: "fill up" = put fuel in a car.',
        ),
        TestQuestionItem(
          id: 'v_18_2_2',
          prompt: '2. To avoid itchy insect bites near the river at dusk, campers should spray _______ on their arms and ankles.',
          options: ['sunscreen lotion', 'drinking water', 'cooking oil', 'mosquito repellent'],
          correctAnswer: 'mosquito repellent',
          correctIndex: 3,
          explanation: 'Unit 18 review vocabulary: "spray mosquito repellent".',
        ),
        TestQuestionItem(
          id: 'v_18_2_3',
          prompt: '3. If you forget to bring a gas stove to the campsite, you can gather dry twigs and _______ using matches.',
          options: ['charge a phone', 'book a hotel', 'make a fire', 'climb a glacier'],
          correctAnswer: 'make a fire',
          correctIndex: 2,
          explanation: 'Unit 18 review vocabulary: "make a fire".',
        ),
        TestQuestionItem(
          id: 'v_18_2_4',
          prompt: '4. A _______ is a small folding tool with a blade that campers use for cutting rope or peeling fruit.',
          options: ['sleeping bag', 'pocket knife', 'first-aid kit', 'water bottle'],
          correctAnswer: 'pocket knife',
          correctIndex: 1,
          explanation: 'Unit 18 Activity 5 vocabulary: "pocket knife".',
        ),
        TestQuestionItem(
          id: 'v_18_2_5',
          prompt: '5. When huge _______ melted at the end of the last ice age, water flowed into the sea and raised the global sea level.',
          options: ['glaciers', 'stars', 'volcanoes', 'earthquakes'],
          correctAnswer: 'glaciers',
          correctIndex: 0,
          explanation: 'Unit 18 Activity 1A vocabulary: "glaciers" (massive sheets of ice).',
        ),
        TestQuestionItem(
          id: 'v_18_2_6',
          prompt: '6. If you stay out on the beach at midday without a hat or SPF 50+ cream, your skin will turn red with _______.',
          options: ['mushrooms', 'glaciers', 'batteries', 'sunburn'],
          correctAnswer: 'sunburn',
          correctIndex: 3,
          explanation: 'Unit 18 Activity 7 vocabulary: "get sunburn".',
        ),
        TestQuestionItem(
          id: 'v_18_2_7',
          prompt: '7. The Pacific "Ring of Fire" is famous because hundreds of active _______ erupt along the edges of the ocean.',
          options: ['forests', 'waterfalls', 'volcanoes', 'campsites'],
          correctAnswer: 'volcanoes',
          correctIndex: 2,
          explanation: 'Unit 18 Activity 1A vocabulary: "volcanoes".',
        ),
        TestQuestionItem(
          id: 'v_18_2_8',
          prompt: '8. Our tent poles were bent in the wind, so it took us twenty minutes to _______ the tent on the flat ground.',
          options: ['fill up', 'put up', 'turn on', 'run out'],
          correctAnswer: 'put up',
          correctIndex: 1,
          explanation: 'Unit 18 Activity 5 vocabulary: "put up the tent".',
        ),
        TestQuestionItem(
          id: 'v_18_2_9',
          prompt: '9. Which number matches "Eight thousand eight hundred and forty-eight" (the height of Mount Everest in metres)?',
          options: ['8,848', '8,488', '88,408', '1,813'],
          correctAnswer: '8,848',
          correctIndex: 0,
          explanation: 'Unit 18 Activity 8 #1: Mount Everest is 8,848 metres high.',
        ),
        TestQuestionItem(
          id: 'v_18_2_10',
          prompt: '10. After picking wild _______ near the damp waterfall, the boys asked an adult to check if they were safe to cook.',
          options: ['batteries', 'glaciers', 'volcanoes', 'mushrooms'],
          correctAnswer: 'mushrooms',
          correctIndex: 3,
          explanation: 'Unit 18 Activity 7 Conversation 2 vocabulary: "find some mushrooms".',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'p_18_2_1',
          word: 'ocean',
          phoneticHint: '/ˈəʊʃn/ • Challenger Deep is in the ocean',
          imagePaths: ['assets/starter_images/u18_1.jpg'],
        ),
        VocabWord(
          id: 'p_18_2_2',
          word: 'repellent',
          phoneticHint: '/rɪˈpelənt/ • "mosquito repellent"',
          imagePaths: ['assets/starter_images/u18_2.jpg'],
        ),
        VocabWord(
          id: 'p_18_2_3',
          word: 'mushrooms',
          phoneticHint: '/ˈmʌʃrʊmz/ • forest fungi near the waterfall',
          imagePaths: ['assets/starter_images/u18_2.jpg'],
        ),
        VocabWord(
          id: 'p_18_2_4',
          word: 'campsite',
          phoneticHint: '/ˈkæmpsaɪt/ • place to pitch tents',
          imagePaths: ['assets/starter_images/u18_2.jpg'],
        ),
        VocabWord(
          id: 'p_18_2_5',
          word: 'waterfall',
          phoneticHint: '/ˈwɔːtəfɔːl/ • cascading river water',
          imagePaths: ['assets/starter_images/unit18_cover.jpg'],
        ),
      ],
    ),

    UnitTestModel(
      id: 'test_unit_19_1',
      unitId: '19',
      title: 'Unit 19 — Test 1',
      description: 'Covers Unit 19 (Book Pages 103–106): Disasters, town places & natural places, life cycles (beetle, frog, butterfly), modal verbs, comparatives/superlatives, -ed/-ing adjectives, large numbers, and syllable counts.',
      accessCode: '1921',
      grammarQuestions: [
        TestQuestionItem(
          id: 'g_19_1_1',
          prompt: '1. Complete Unit 19 Activity 5A #1: "The _______ land animal is the cheetah. It\'s _______ than a lion or even a giraffe!"',
          options: ['faster ... fastest', 'most fast ... more fast', 'fastest ... faster', 'fast ... faster'],
          correctAnswer: 'fastest ... faster',
          correctIndex: 2,
          explanation: 'Activity 5A #1: "The fastest land animal is the cheetah. It\'s faster than a lion..."',
        ),
        TestQuestionItem(
          id: 'g_19_1_2',
          prompt: '2. Complete Unit 19 Activity 5A #2: "The blue whale is the _______ animal in water... I am really _______ by how big they can be."',
          options: ['larger ... amazing', 'largest ... amazed', 'most large ... amazed', 'largest ... amazing'],
          correctAnswer: 'largest ... amazed',
          correctIndex: 1,
          explanation: 'Activity 5A #2: largest (superlative) and amazed (-ed for how a person feels).',
        ),
        TestQuestionItem(
          id: 'g_19_1_3',
          prompt: '3. Complete Unit 19 Activity 5A #3: "Mount Vesuvius is the _______ volcano in the world. It\'s even _______ than Mount Pinatubo... These volcanoes are sometimes _______."',
          options: ['most dangerous ... more dangerous ... frightening', 'more dangerous ... most dangerous ... frightened', 'dangerousest ... dangerouser ... frightening', 'most dangerous ... more dangerous ... frightened'],
          correctAnswer: 'most dangerous ... more dangerous ... frightening',
          correctIndex: 0,
          explanation: 'Activity 5A #3: most dangerous, more dangerous, frightening (-ing describes the volcanoes).',
        ),
        TestQuestionItem(
          id: 'g_19_1_4',
          prompt: '4. Complete Unit 19 Activity 5A #4: "I think Yeak Loam lake is _______ and _______ than Tonle Sap lake. It is _______, however."',
          options: ['most interesting, cleanest ... smallest', 'interested, cleaner ... more small', 'more interesting, more clean ... smaller', 'more interesting, cleaner ... smaller'],
          correctAnswer: 'more interesting, cleaner ... smaller',
          correctIndex: 3,
          explanation: 'Activity 5A #4: more interesting, cleaner, smaller.',
        ),
        TestQuestionItem(
          id: 'g_19_1_5',
          prompt: '5. Complete Unit 19 Activity 5A #5: "Climbing the _______ mountain in the world - 8,488 metres tall - is _______!"',
          options: ['higher ... exhausted', 'most high ... exhausting', 'highest ... exhausting', 'highest ... exhausted'],
          correctAnswer: 'highest ... exhausting',
          correctIndex: 2,
          explanation: 'Activity 5A #5: highest (superlative) and exhausting (-ing describes climbing).',
        ),
        TestQuestionItem(
          id: 'g_19_1_6',
          prompt: '6. Complete Unit 19 Activity 6 Example (Page 105): "I think deforestation is really _______, but water pollution is even _______ if you live near the sea."',
          options: ['worried ... badder', 'worrying ... worse', 'worrying ... worst', 'worried ... worse'],
          correctAnswer: 'worrying ... worse',
          correctIndex: 1,
          explanation: 'Activity 6 Example: worrying (-ing) and worse (comparative of bad).',
        ),
        TestQuestionItem(
          id: 'g_19_1_7',
          prompt: '7. Complete TG Unit 19 Activity 6 #1 & #3: "Bus stations in Cambodia are _______ than railway stations, but railway stations are _______." / "Some museums are _______ than pagodas, but pagodas are _______."',
          options: ['busier ... cleaner / bigger ... more fascinating', 'busiest ... cleanest / biggest ... most fascinating', 'more busy ... cleaner / biger ... fascinated', 'busier ... more clean / bigger ... fascinatinger'],
          correctAnswer: 'busier ... cleaner / bigger ... more fascinating',
          correctIndex: 0,
          explanation: 'TG Activity 6 #1 & #3: busier, cleaner; bigger, more fascinating.',
        ),
        TestQuestionItem(
          id: 'g_19_1_8',
          prompt: '8. In Unit 19 Activity 4 (Page 104), which modal verb structure fits "something you don\'t have to do when you\'re at a park"?',
          options: ["You mustn't breathe fresh air in the park.", 'You should littering on the grass.', 'You have to paying for every bench.', "You don't have to buy a ticket to walk in a free public park."],
          correctAnswer: "You don't have to buy a ticket to walk in a free public park.",
          correctIndex: 3,
          explanation: 'Activity 4: "don\'t have to + base verb" expresses that something is not necessary.',
        ),
        TestQuestionItem(
          id: 'g_19_1_9',
          prompt: "9. In Unit 19 Activity 4, which pair of sentences accurately gives (a) what you MUST do in a flood and (b) what you SHOULDN'T do at a birthday party?",
          options: ["(a) You don't have to move to higher ground. / (b) You must be rude to the guests.", "(a) You mustn't go to higher ground. / (b) You should to be rude.", "(a) You must move to higher ground. / (b) You shouldn't be rude to the guests.", "(a) You can swimming in deep floodwater. / (b) You shouldn't bring a smile."],
          correctAnswer: "(a) You must move to higher ground. / (b) You shouldn't be rude to the guests.",
          correctIndex: 2,
          explanation: 'Activity 4: "must" for strong safety obligation; "shouldn\'t" for advice against bad behaviour.',
        ),
        TestQuestionItem(
          id: 'g_19_1_10',
          prompt: '10. In Unit 19 Activity 8 Example (Page 106), which yes/no question is used by Speaker B to guess the secret word "museum"?',
          options: ['Did you went to the new museum in town?', 'Have you been to the new museum in town?', 'Has you ever go to the museum?', 'Are you been to the museum yesterday?'],
          correctAnswer: 'Have you been to the new museum in town?',
          correctIndex: 1,
          explanation: 'Activity 8 Example: "Have you been to the new museum in town?"',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'v_19_1_1',
          prompt: '1. In Unit 19 Activity 2A (Page 103), how are the 15 words sorted into Disasters, Places in a Town, and Natural Places?',
          options: ['Disasters: earthquake, drought, flood, forest fires • Town: supermarket, bus station, post office, hospital, museum • Natural: lake, forest, river, mountain, volcano, desert', 'Disasters: volcano, desert, river • Town: lake, forest, flood • Natural: museum, hospital, post office', 'Disasters: hospital, museum, flood • Town: drought, earthquake • Natural: supermarket, bus station', 'All 15 words are natural places'],
          correctAnswer: 'Disasters: earthquake, drought, flood, forest fires • Town: supermarket, bus station, post office, hospital, museum • Natural: lake, forest, river, mountain, volcano, desert',
          correctIndex: 0,
          explanation: 'TG Activity 2A: 4 disasters, 5 town places, and 6 natural places (including volcano).',
        ),
        TestQuestionItem(
          id: 'v_19_1_2',
          prompt: "2. In Unit 19 Activity 3A/3B #1 & #2 (Page 104), what do the life cycles of a beetle, frog, and butterfly all start with, and what is a butterfly's larva called?",
          options: ["They all start with pupa, and a butterfly's larva is called a tadpole.", "They all start with froglets, and a butterfly's larva is called a beetle.", 'Only butterflies start with eggs, and their larva is called a mealworm.', "They all start with eggs, and a butterfly's larva is called a caterpillar."],
          correctAnswer: "They all start with eggs, and a butterfly's larva is called a caterpillar.",
          correctIndex: 3,
          explanation: 'TG Activity 3B #1 & #2: Both statements are True (eggs; caterpillar).',
        ),
        TestQuestionItem(
          id: 'v_19_1_3',
          prompt: '3. In Unit 19 Activity 3B #3, why is "The third stage in the life cycle of a beetle is called larva" FALSE?',
          options: ['Because a beetle has no larva stage.', 'Because larva is the fourth stage of a frog.', 'Because larva is the SECOND (2nd) stage in the life cycle of a beetle (after eggs, before pupa and adult).', 'Because a beetle has seven stages.'],
          correctAnswer: 'Because larva is the SECOND (2nd) stage in the life cycle of a beetle (after eggs, before pupa and adult).',
          correctIndex: 2,
          explanation: 'TG Activity 3B #3: False — The 2nd stage in the life cycle of a beetle is called larva.',
        ),
        TestQuestionItem(
          id: 'v_19_1_4',
          prompt: '4. In Unit 19 Activity 3B #4 & #5, how many stages are in the life cycle of a frog, and what is the young frog that only has a head and a tail?',
          options: ["There are 4 stages in a frog's life cycle, and a froglet has no legs.", "There are 5 stages in a frog's life cycle, and a tadpole (not a froglet) only has a head and a tail.", "There are 3 stages in a frog's life cycle, and a caterpillar has a tail.", 'There are 6 stages, and an adult frog has a tail.'],
          correctAnswer: "There are 5 stages in a frog's life cycle, and a tadpole (not a froglet) only has a head and a tail.",
          correctIndex: 1,
          explanation: 'TG Activity 3B #4 & #5: 5 stages (eggs -> tadpole -> tadpole with legs -> froglet -> adult frog); a tadpole only has a head and a tail.',
        ),
        TestQuestionItem(
          id: 'v_19_1_5',
          prompt: '5. In Unit 19 Activity 5B, how do you write "120" (cheetah\'s speed in km/h) and "800" (Yeak Loam\'s diameter in metres) in words?',
          options: ['one hundred and twenty; eight hundred', 'twelve hundred; eighty hundred', 'one thousand twenty; eight thousand', 'one hundred two; eighty'],
          correctAnswer: 'one hundred and twenty; eight hundred',
          correctIndex: 0,
          explanation: 'TG Activity 5B #1 & #5: one hundred and twenty; eight hundred.',
        ),
        TestQuestionItem(
          id: 'v_19_1_6',
          prompt: '6. In Unit 19 Activity 5B, how do you write "136,078" (blue whale\'s weight in kg) and "17,000" (years in Mount Vesuvius\'s history) in words?',
          options: ['thirteen thousand six hundred seventy-eight; seventy thousand', 'one million thirty-six thousand; one thousand seven hundred', 'one hundred thirty-six hundred; seventeen hundred', 'one hundred and thirty-six thousand and seventy-eight; seventeen thousand'],
          correctAnswer: 'one hundred and thirty-six thousand and seventy-eight; seventeen thousand',
          correctIndex: 3,
          explanation: 'TG Activity 5B #3 & #4: one hundred and thirty-six thousand and seventy-eight; seventeen thousand.',
        ),
        TestQuestionItem(
          id: 'v_19_1_7',
          prompt: '7. In Unit 19 Activity 7 #1 ("visited — played — touched — went"), which word is the Odd One Out and why?',
          options: ['"went" — it has 3 syllables.', '"touched" — it has 2 syllables.', '"visited" — it has 3 syllables (vis-it-ed), while played, touched, and went each have 1 syllable.', '"played" — it has 2 syllables.'],
          correctAnswer: '"visited" — it has 3 syllables (vis-it-ed), while played, touched, and went each have 1 syllable.',
          correctIndex: 2,
          explanation: 'TG Activity 7 #1: visited (3 syllables vs 1 syllable).',
        ),
        TestQuestionItem(
          id: 'v_19_1_8',
          prompt: '8. In Unit 19 Activity 7 #2 ("earthquake — pollution — litter — desert"), which word is the Odd One Out and why?',
          options: ['"earthquake" — it has 4 syllables.', '"pollution" — it has 3 syllables (pol-lu-tion), while earthquake, litter, and desert each have 2 syllables.', '"desert" — it has 1 syllable.', '"litter" — it has 3 syllables.'],
          correctAnswer: '"pollution" — it has 3 syllables (pol-lu-tion), while earthquake, litter, and desert each have 2 syllables.',
          correctIndex: 1,
          explanation: 'TG Activity 7 #2: pollution (3 syllables vs 2 syllables).',
        ),
        TestQuestionItem(
          id: 'v_19_1_9',
          prompt: '9. In Unit 19 Activity 7 #3 ("hospital — pagoda — river — tsunami"), which word is the Odd One Out and why?',
          options: ['"river" — it has 2 syllables (riv-er), while hospital, pagoda, and tsunami each have 3 syllables.', '"tsunami" — it has 4 syllables.', '"pagoda" — it has 2 syllables.', '"hospital" — it has 1 syllable.'],
          correctAnswer: '"river" — it has 2 syllables (riv-er), while hospital, pagoda, and tsunami each have 3 syllables.',
          correctIndex: 0,
          explanation: 'TG Activity 7 #3: river (2 syllables vs 3 syllables).',
        ),
        TestQuestionItem(
          id: 'v_19_1_10',
          prompt: '10. In Unit 19 Activity 7 #4 & #5, why are "cockroach" and "pleased" the Odd Ones Out?',
          options: ['"cockroach" has 4 syllables and "pleased" has 3 syllables.', 'Both words are nouns.', 'Both words start with a vowel.', '"cockroach" has 2 syllables (vs 3 in crocodile, butterfly, mosquito) and "pleased" has 1 syllable (vs 2 in worried, inspired, amazed).'],
          correctAnswer: '"cockroach" has 2 syllables (vs 3 in crocodile, butterfly, mosquito) and "pleased" has 1 syllable (vs 2 in worried, inspired, amazed).',
          correctIndex: 3,
          explanation: 'TG Activity 7 #4 & #5: cockroach (2 vs 3 syllables); pleased (1 vs 2 syllables).',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'p_19_1_1',
          word: 'visited',
          phoneticHint: '/ˈvɪzɪtɪd/ • 3 syllables: vis-it-ed',
          imagePaths: ['assets/starter_images/u19_1.jpg'],
        ),
        VocabWord(
          id: 'p_19_1_2',
          word: 'pollution',
          phoneticHint: '/pəˈluːʃn/ • 3 syllables: pol-lu-tion',
          imagePaths: ['assets/starter_images/u19_1.jpg'],
        ),
        VocabWord(
          id: 'p_19_1_3',
          word: 'river',
          phoneticHint: '/ˈrɪvə(r)/ • 2 syllables: riv-er',
          imagePaths: ['assets/starter_images/u19_1.jpg'],
        ),
        VocabWord(
          id: 'p_19_1_4',
          word: 'cockroach',
          phoneticHint: '/ˈkɒkrəʊtʃ/ • 2 syllables: cock-roach',
          imagePaths: ['assets/starter_images/u19_2.jpg'],
        ),
        VocabWord(
          id: 'p_19_1_5',
          word: 'pleased',
          phoneticHint: '/pliːzd/ • 1 syllable: pleased',
          imagePaths: ['assets/starter_images/u19_2.jpg'],
        ),
      ],
    ),

    UnitTestModel(
      id: 'test_unit_19_2',
      unitId: '19',
      title: 'Unit 19 — Test 2',
      description: "Extension test for Unit 19: Tests modals (must, mustn't, should, don't have to), comparatives/superlatives, -ed/-ing adjectives, syllables, and consolidation vocabulary in fresh contexts.",
      accessCode: '1922',
      grammarQuestions: [
        TestQuestionItem(
          id: 'g_19_2_1',
          prompt: '1. Choose the sentence that uses "-ed" and "-ing" adjectives with 100% accuracy:',
          options: ['The news about the forest fire was really worried, and the villagers felt very worrying.', 'The villagers were frightening by the frightened tsunami waves.', 'The news about the forest fire was really worrying, and the villagers felt very worried.', 'Climbing the volcano was exhausted, so the hikers felt exhausting.'],
          correctAnswer: 'The news about the forest fire was really worrying, and the villagers felt very worried.',
          correctIndex: 2,
          explanation: 'Use -ing ("worrying") to describe the cause/thing, and -ed ("worried") to describe how people feel.',
        ),
        TestQuestionItem(
          id: 'g_19_2_2',
          prompt: '2. What is the difference in meaning between "You mustn\'t enter the volcano crater" and "You don\'t have to enter the museum"?',
          options: ['"mustn\'t" means it is optional; "don\'t have to" means it is strictly forbidden.', '"mustn\'t" means it is forbidden/dangerous; "don\'t have to" means it is not necessary (optional).', 'Both mean it is compulsory.', 'Both are only used for the past tense.'],
          correctAnswer: '"mustn\'t" means it is forbidden/dangerous; "don\'t have to" means it is not necessary (optional).',
          correctIndex: 1,
          explanation: '"mustn\'t" = prohibition (do not do it!); "don\'t have to" = lack of necessity.',
        ),
        TestQuestionItem(
          id: 'g_19_2_3',
          prompt: '3. Complete the comparison: "A drought is bad for crops, but a sudden flood can be even _______ for riverside homes — in fact, 2020 was the _______ flood year in a decade."',
          options: ['worse ... worst', 'badder ... baddest', 'more bad ... most bad', 'worst ... worse'],
          correctAnswer: 'worse ... worst',
          correctIndex: 0,
          explanation: 'Irregular adjective "bad": comparative = "worse", superlative = "the worst".',
        ),
        TestQuestionItem(
          id: 'g_19_2_4',
          prompt: '4. "You _______ drink water straight from a muddy river; you _______ boil it first so you don\'t get sick."',
          options: ["don't have to ... mustn't", "should ... mustn't", "can ... don't have to", "mustn't ... should"],
          correctAnswer: "mustn't ... should",
          correctIndex: 3,
          explanation: '"mustn\'t" warns against drinking dirty water; "should" gives good health advice.',
        ),
        TestQuestionItem(
          id: 'g_19_2_5',
          prompt: '5. Which sentence forms the comparative and superlative of a two-syllable "-y" adjective and a long adjective accurately?',
          options: ['The central supermarket is more busy than the corner shop, and the National Museum is the fascinatingest building.', 'The central supermarket is busiest than the corner shop, and the museum is more fascinatingest.', 'The central supermarket is busier than the corner shop, and the National Museum is the most fascinating building in the city.', 'The central supermarket is busyer than the corner shop.'],
          correctAnswer: 'The central supermarket is busier than the corner shop, and the National Museum is the most fascinating building in the city.',
          correctIndex: 2,
          explanation: 'busy -> busier than; fascinating -> the most fascinating.',
        ),
        TestQuestionItem(
          id: 'g_19_2_6',
          prompt: '6. "We were _______ when the guide told us that a tiny frog can jump twenty times its own body length — what an _______ fact!"',
          options: ['amazing ... amazed', 'amazed ... amazing', 'amaze ... amazed', 'amazed ... amaze'],
          correctAnswer: 'amazed ... amazing',
          correctIndex: 1,
          explanation: '"we were amazed" (-ed feeling) and "an amazing fact" (-ing thing).',
        ),
        TestQuestionItem(
          id: 'g_19_2_7',
          prompt: '7. How is the number "205,490" written accurately in words?',
          options: ['two hundred and five thousand four hundred and ninety', 'twenty-five thousand four hundred and nineteen', 'two hundred and fifty thousand four hundred and ninety', 'two million five thousand four hundred and ninety'],
          correctAnswer: 'two hundred and five thousand four hundred and ninety',
          correctIndex: 0,
          explanation: '205,000 = two hundred and five thousand; 490 = four hundred and ninety.',
        ),
        TestQuestionItem(
          id: 'g_19_2_8',
          prompt: '8. Complete the modal advice for visiting a pagoda: "Visitors _______ dress respectfully and take off their shoes, and they _______ speak loudly inside the hall."',
          options: ["mustn't ... should", "don't have to ... must", "shouldn't ... don't have to", "must ... shouldn't"],
          correctAnswer: "must ... shouldn't",
          correctIndex: 3,
          explanation: 'Use "must" for important rules and "shouldn\'t" for behaviour to avoid.',
        ),
        TestQuestionItem(
          id: 'g_19_2_9',
          prompt: '9. Which comparison means that a lion is NOT as fast as a cheetah?',
          options: ['A lion is faster than a cheetah.', 'A lion is the fastest land animal.', 'A cheetah is faster than a lion.', 'A cheetah is slower than a lion.'],
          correctAnswer: 'A cheetah is faster than a lion.',
          correctIndex: 2,
          explanation: 'If a cheetah is faster than a lion (120 km/h), then a lion is slower / not as fast.',
        ),
        TestQuestionItem(
          id: 'g_19_2_10',
          prompt: '10. Choose the sentence that has NO grammar mistake:',
          options: ["Entry to the town park is free, so you mustn't to pay anything.", "Entry to the town park is free, so you don't have to pay anything.", "Entry to the town park is free, so you doesn't have to pay.", "Entry to the town park is free, so you shouldn't paid anything."],
          correctAnswer: "Entry to the town park is free, so you don't have to pay anything.",
          correctIndex: 1,
          explanation: '"you don\'t have to + base verb (pay)" is the correct structure.',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'v_19_2_1',
          prompt: '1. In the life cycle of a butterfly, the hungry _______ eats leaves before forming a hard _______ (pupa) and finally emerging as an adult butterfly.',
          options: ['caterpillar ... chrysalis', 'tadpole ... froglet', 'beetle ... egg', 'mosquito ... cockroach'],
          correctAnswer: 'caterpillar ... chrysalis',
          correctIndex: 0,
          explanation: 'Butterfly life cycle: egg -> larva (caterpillar) -> pupa (chrysalis) -> adult butterfly.',
        ),
        TestQuestionItem(
          id: 'v_19_2_2',
          prompt: '2. When a young frog hatches from frogspawn in a pond, it is first a legless _______ that swims with a tail before growing legs and becoming a _______.',
          options: ['caterpillar ... pupa', 'larva ... beetle', 'cheetah ... lion', 'tadpole ... froglet'],
          correctAnswer: 'tadpole ... froglet',
          correctIndex: 3,
          explanation: 'Frog life cycle: eggs -> tadpole -> tadpole with legs -> froglet -> adult frog.',
        ),
        TestQuestionItem(
          id: 'v_19_2_3',
          prompt: '3. Where in a town do you go to send a parcel or buy stamps, and where do you go to catch a coach to another province?',
          options: ['The museum and the hospital', 'The supermarket and the pagoda', 'The post office and the bus station', 'The desert and the volcano'],
          correctAnswer: 'The post office and the bus station',
          correctIndex: 2,
          explanation: 'Unit 19 town places: post office (mail) and bus station (buses/coaches).',
        ),
        TestQuestionItem(
          id: 'v_19_2_4',
          prompt: '4. After six months with zero rainfall, the severe _______ dried up the village river, whereas heavy monsoon rains the next year caused a _______.',
          options: ['earthquake ... tsunami', 'drought ... flood', 'volcano ... desert', 'forest fire ... litter'],
          correctAnswer: 'drought ... flood',
          correctIndex: 1,
          explanation: 'Unit 19 disasters: drought = no rain for a long time; flood = overflow of water.',
        ),
        TestQuestionItem(
          id: 'v_19_2_5',
          prompt: '5. Count the syllables in these four past verbs: "started — needed — waited — walked". Which word is the Odd One Out?',
          options: ['"walked" (1 syllable: /wɔːkt/, while started, needed, and waited each have 2 syllables)', '"started" (3 syllables)', '"needed" (1 syllable)', '"waited" (3 syllables)'],
          correctAnswer: '"walked" (1 syllable: /wɔːkt/, while started, needed, and waited each have 2 syllables)',
          correctIndex: 0,
          explanation: 'Verbs ending in /t/ or /d/ add an extra syllable /-ɪd/ (start-ed, need-ed, wait-ed = 2 syllables), while "walked" /wɔːkt/ has 1 syllable.',
        ),
        TestQuestionItem(
          id: 'v_19_2_6',
          prompt: '6. Count the syllables in these four nature words: "mountain — desert — forest — volcano". Which word is the Odd One Out?',
          options: ['"mountain" (3 syllables)', '"desert" (1 syllable)', '"forest" (3 syllables)', '"volcano" (3 syllables: vol-ca-no, while mountain, desert, and forest each have 2 syllables)'],
          correctAnswer: '"volcano" (3 syllables: vol-ca-no, while mountain, desert, and forest each have 2 syllables)',
          correctIndex: 3,
          explanation: 'moun-tain (2), des-ert (2), for-est (2), vol-ca-no (3).',
        ),
        TestQuestionItem(
          id: 'v_19_2_7',
          prompt: '7. Cutting down thousands of trees in a forest is called _______, and throwing plastic bottles on the ground is called dropping _______.',
          options: ['pollution ... tsunami', 'drought ... flood', 'deforestation ... litter', 'larva ... pupa'],
          correctAnswer: 'deforestation ... litter',
          correctIndex: 2,
          explanation: 'Unit 19 consolidation vocabulary (Activities 6 & 7): deforestation and litter.',
        ),
        TestQuestionItem(
          id: 'v_19_2_8',
          prompt: '8. Which disaster is a giant ocean wave usually triggered by an underwater earthquake?',
          options: ['A drought', 'A tsunami', 'A forest fire', 'A tornado'],
          correctAnswer: 'A tsunami',
          correctIndex: 1,
          explanation: 'Unit 19 vocabulary: "tsunami".',
        ),
        TestQuestionItem(
          id: 'v_19_2_9',
          prompt: '9. Yeak Loam in Ratanakiri is a circular volcanic crater _______ that is famous for its clear, clean water.',
          options: ['lake', 'desert', 'supermarket', 'bus station'],
          correctAnswer: 'lake',
          correctIndex: 0,
          explanation: 'Unit 19 Activity 5A #4: Yeak Loam lake.',
        ),
        TestQuestionItem(
          id: 'v_19_2_10',
          prompt: '10. Count the syllables in these four adjectives: "amazed — worried — inspired — frightened". Which word is NOT 2 syllables?',
          options: ['None — all four words (a-mazed, wor-ried, in-spired, fright-ened) have 2 syllables!', '"frightened" has 4 syllables', '"amazed" has 1 syllable', '"inspired" has 4 syllables'],
          correctAnswer: 'None — all four words (a-mazed, wor-ried, in-spired, fright-ened) have 2 syllables!',
          correctIndex: 0,
          explanation: 'All four -ed adjectives here have 2 syllables (unlike 1-syllable "pleased" in Activity 7 #5).',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'p_19_2_1',
          word: 'cheetah',
          phoneticHint: '/ˈtʃiːtə/ • fastest land animal (120 km/h)',
          imagePaths: ['assets/starter_images/u19_2.jpg'],
        ),
        VocabWord(
          id: 'p_19_2_2',
          word: 'caterpillar',
          phoneticHint: '/ˈkætəpɪlə(r)/ • 4 syllables: cat-er-pil-lar',
          imagePaths: ['assets/starter_images/u19_2.jpg'],
        ),
        VocabWord(
          id: 'p_19_2_3',
          word: 'tadpole',
          phoneticHint: '/ˈtædpəʊl/ • young frog with head and tail',
          imagePaths: ['assets/starter_images/u19_2.jpg'],
        ),
        VocabWord(
          id: 'p_19_2_4',
          word: 'tsunami',
          phoneticHint: '/tsuːˈnɑːmi/ • 3 syllables: tsu-na-mi',
          imagePaths: ['assets/starter_images/u19_1.jpg'],
        ),
        VocabWord(
          id: 'p_19_2_5',
          word: 'pagoda',
          phoneticHint: '/pəˈɡəʊdə/ • 3 syllables: pa-go-da',
          imagePaths: ['assets/starter_images/unit19_cover.jpg'],
        ),
      ],
    ),

    UnitTestModel(
      id: 'test_unit_20_1',
      unitId: '20',
      title: 'Unit 20 — Test 1',
      description: 'Covers Unit 20 (Book Pages 107–110): V2 vs V3 verb cloud, Past Simple vs Present Perfect in Tim\'s story, Reported Speech drought interview, "will" offers, Odd-One-Out, and word stress.',
      accessCode: '2021',
      grammarQuestions: [
        TestQuestionItem(
          id: 'g_20_1_1',
          prompt: '1. In Unit 20 Activity 2 (Page 107), how are the verbs sorted into "With Past Simple (V2 only)", "With Have/Has (V3 only)", and "With Both (V2 = V3)"?',
          options: ['V2 only: chosen, eaten, swum • V3 only: saw, swam, did, took • Both: seen, ridden', 'V2 only: built, fought, met • V3 only: visited, stayed, wanted • Both: saw, chosen', 'All 18 verbs can be used with both Past Simple and Present Perfect', 'V2 only: saw, swam, did, took • V3 only: chosen, eaten, swum, seen, ridden • Both: built, fought, got, visited, stayed, told, wanted, spent, met'],
          correctAnswer: 'V2 only: saw, swam, did, took • V3 only: chosen, eaten, swum, seen, ridden • Both: built, fought, got, visited, stayed, told, wanted, spent, met',
          correctIndex: 3,
          explanation: 'TG Activity 2: 4 V2-only forms, 5 V3-only forms, and 9 forms where V2 and V3 are identical.',
        ),
        TestQuestionItem(
          id: 'g_20_1_2',
          prompt: '2. Complete Tim\'s story in Unit 20 Activity 3A (#1, #2, #6): "Last August, I _______ (go) to see my grandparents... We _______ (stay) there for two weeks... It is the best show I _______ (see) in my life!"',
          options: ['have gone ... have stayed ... saw', 'went ... stayed ... saw', 'went ... stayed ... have seen', 'gone ... stayed ... have saw'],
          correctAnswer: 'went ... stayed ... have seen',
          correctIndex: 2,
          explanation: 'TG Activity 3A: 1. went (Last August = finished past); 2. stayed; 6. have seen ("in my life" = experience up to now).',
        ),
        TestQuestionItem(
          id: 'g_20_1_3',
          prompt: '3. Complete Tim\'s story in Unit 20 Activity 3A (#9, #10, #14): "Since we moved to Cambodia, our family _______ (hear) only great things about Mondulkiri. I _______ (go) on camping trips before... I _______ (never be) lost in a forest before..."',
          options: ['heard ... went ... was never', 'has heard ... have gone ... have never been', 'have heard ... has gone ... never was', 'hears ... go ... am never'],
          correctAnswer: 'has heard ... have gone ... have never been',
          correctIndex: 1,
          explanation: 'TG Activity 3A: 9. has heard; 10. have gone; 14. have never been.',
        ),
        TestQuestionItem(
          id: 'g_20_1_4',
          prompt: '4. In Unit 20 Activity 4 (#1 & #2), how do you report the villager\'s statements: "The drought happens every year in our village. It lasts for about 2 months."?',
          options: ['He said the drought happened every year in their village, and he said it lasted for about 2 months.', 'He said the drought happens every year in our village, and it lasts for about 2 months.', 'He told the drought is happening every year, and it was lasting for 2 months.', 'He said the drought will happen every year in their village.'],
          correctAnswer: 'He said the drought happened every year in their village, and he said it lasted for about 2 months.',
          correctIndex: 0,
          explanation: 'TG Activity 4 #1 & #2: happens -> happened, our -> their; lasts -> lasted.',
        ),
        TestQuestionItem(
          id: 'g_20_1_5',
          prompt: '5. In Unit 20 Activity 4 (#3, #4, #5), how do you report: "Our animals and trees are dying. There are about 350 families here. All the villagers are praying for the rain to come soon."?',
          options: ['He said our animals and trees are dying, there are 350 families here, and villagers prayed.', 'He said their animals died, there was 350 families here, and villagers are praying.', 'He told their animals were dying and there are 350 families there.', 'He said their animals and trees were dying, there were about 350 families there, and all the villagers were praying for the rain to come soon.'],
          correctAnswer: 'He said their animals and trees were dying, there were about 350 families there, and all the villagers were praying for the rain to come soon.',
          correctIndex: 3,
          explanation: 'TG Activity 4 #3–5: Our -> their, are dying -> were dying; are -> were, here -> there; are praying -> were praying.',
        ),
        TestQuestionItem(
          id: 'g_20_1_6',
          prompt: '6. Complete Unit 20 Activity 5 (#1–4): "(1) I have _______ packed some food... (2) Kosal has _______ been to any English-speaking countries. (3) Have you finished your homework _______? (4) Pisey has studied English _______ 2012."',
          options: ['1. yet, 2. ever, 3. already, 4. for', '1. already, 2. ever, 3. yet, 4. for', '1. already, 2. never, 3. yet, 4. since', '1. since, 2. never, 3. already, 4. yet'],
          correctAnswer: '1. already, 2. never, 3. yet, 4. since',
          correctIndex: 2,
          explanation: 'TG Activity 5: 1. already; 2. never; 3. yet; 4. since.',
        ),
        TestQuestionItem(
          id: 'g_20_1_7',
          prompt: '7. Complete Unit 20 Activity 5 (#5–7): "(5) Have you _______ been to Japan before? (6) I have _______ seen the new movie, so I don\'t want to see it again. (7) Have you _______ given directions to any foreigners in English?"',
          options: ['5. never, 6. yet, 7. never', '5. ever, 6. already, 7. ever', '5. yet, 6. already, 7. since', '5. ever, 6. never, 7. yet'],
          correctAnswer: '5. ever, 6. already, 7. ever',
          correctIndex: 1,
          explanation: 'TG Activity 5: 5. ever; 6. already; 7. ever.',
        ),
        TestQuestionItem(
          id: 'g_20_1_8',
          prompt: '8. Complete Unit 20 Activity 5 (#8–11): "(8) We have _______ seen our city this polluted. (9) The number of elephants... has remained almost the same _______ 2010. (10) She tried to put the tent up _______ almost [an] hour, and she hasn\'t finished putting it up (11) _______."',
          options: ['8. never, 9. since, 10. for, 11. yet', '8. ever, 9. for, 10. since, 11. already', '8. already, 9. since, 10. for, 11. never', '8. yet, 9. for, 10. since, 11. yet'],
          correctAnswer: '8. never, 9. since, 10. for, 11. yet',
          correctIndex: 0,
          explanation: 'TG Activity 5: 8. never; 9. since; 10. for; 11. yet.',
        ),
        TestQuestionItem(
          id: 'g_20_1_9',
          prompt: '9. Match the problems in Unit 20 Activity 6A (#1–3) to the "will" offers: (1) "I don\'t know how to set up this program." / (2) "My phone runs out of battery and I need to call my mum." / (3) "I need a dictionary..."',
          options: ["(1) I'll eat it. / (2) I'll fix your bike. / (3) I'll call your mum.", '(1) I showed you. / (2) I lent you my phone. / (3) I gave you one.', "(1) I'm showing you. / (2) I have lent you. / (3) I give you.", "(1) I'll show you. / (2) I'll lend you my phone. / (3) I'll give you one."],
          correctAnswer: "(1) I'll show you. / (2) I'll lend you my phone. / (3) I'll give you one.",
          correctIndex: 3,
          explanation: "TG Activity 6A #1–3: 1. I'll show you; 2. I'll lend you my phone; 3. I'll give you one.",
        ),
        TestQuestionItem(
          id: 'g_20_1_10',
          prompt: '10. Match the problems in Unit 20 Activity 6A (#4–5) to the "will" offers: (4) "I\'m both hungry and thirsty." / (5) "I\'m not sure how to fix my bicycle."',
          options: ["(4) I'll lend you my phone. / (5) I'll give you a dictionary.", '(4) I got you food. / (5) I helped you.', "(4) I'll get you some food and drink. / (5) I'll help you.", "(4) I'll show you. / (5) I'll buy a car."],
          correctAnswer: "(4) I'll get you some food and drink. / (5) I'll help you.",
          correctIndex: 2,
          explanation: "TG Activity 6A #4–5: 4. I'll get you some food and drink; 5. I'll help you.",
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'v_20_1_1',
          prompt: '1. In Unit 20 Activity 1 (Page 107), what did Vicki do on her holiday in London, and what did Kosal & Channy do on their holiday in Kep?',
          options: ['Vicki went skiing in London; Kosal & Channy climbed a mountain in Kep.', "Vicki met old friends and Richard's brother; Kosal & Channy went to the crab market, bought seafood, went to the beach, and swam.", "Vicki visited the crab market; Kosal & Channy met Richard's brother.", 'Both Vicki and Kosal stayed home.'],
          correctAnswer: "Vicki met old friends and Richard's brother; Kosal & Channy went to the crab market, bought seafood, went to the beach, and swam.",
          correctIndex: 1,
          explanation: "TG Activity 1: London = met old friends, met Richard's brother; Kep = crab market, bought seafood, beach, swam.",
        ),
        TestQuestionItem(
          id: 'v_20_1_2',
          prompt: "2. In Unit 20 Activity 3B #1–3 (Page 108), how long did Tim's family stay in the U.K., what fun things did he do with his sister, and where did they see the show in London?",
          options: ["They stayed for two weeks; they went swimming, rode bicycles, and ate seafood; they saw the show at the Children's Museum.", 'They stayed for two months; they went skiing; they saw the show at Buckingham Palace.', 'They stayed for one week; they played football; they saw the show at a cinema.', 'They stayed for three days; they went fishing; they saw the show at school.'],
          correctAnswer: "They stayed for two weeks; they went swimming, rode bicycles, and ate seafood; they saw the show at the Children's Museum.",
          correctIndex: 0,
          explanation: "TG Activity 3B #1–3: two weeks; swimming, riding bicycles, eating seafood; the Children's Museum.",
        ),
        TestQuestionItem(
          id: 'v_20_1_3',
          prompt: "3. In Unit 20 Activity 3B #4–5, why did Tim's family want to visit Mondulkiri, and how did they finally find the nearest road when lost?",
          options: ['They wanted to buy seafood; they followed a dog to the road.', 'They wanted to see snow; a helicopter rescued them.', 'They lived there; they used a paper map only.', 'They had heard only great things about Mondulkiri; Kosal finally got a signal on his phone to use Google Maps.'],
          correctAnswer: 'They had heard only great things about Mondulkiri; Kosal finally got a signal on his phone to use Google Maps.',
          correctIndex: 3,
          explanation: 'TG Activity 3B #4–5: They had heard great things about Mondulkiri; Kosal got a phone signal and used Google Maps.',
        ),
        TestQuestionItem(
          id: 'v_20_1_4',
          prompt: '4. In Unit 20 Activity 4 (Page 108), how long has the current drought lasted in the village, and why is the villager still worried after getting some help?',
          options: ['It has lasted 2 days, and they have too much water.', 'It has lasted 10 years, and nobody lives in the village anymore.', 'It has lasted over 3 months (usually 2 months), and the food and water they got are not enough for the ~350 families.', 'It has lasted 1 week, and all the trees are green.'],
          correctAnswer: 'It has lasted over 3 months (usually 2 months), and the food and water they got are not enough for the ~350 families.',
          correctIndex: 2,
          explanation: 'Activity 4 text: Usually lasts ~2 months, now >3 months; 350 families; food and water are not enough.',
        ),
        TestQuestionItem(
          id: 'v_20_1_5',
          prompt: '5. In Unit 20 Activity 8A #1 & #2 (Page 110), why are "geography" and "desert" the Odd Ones Out?',
          options: ['Both words start with a vowel.', '"geography" is a school subject (not a hobby/free-time activity), and "desert" is dry land (not a body of water like river, lake, ocean).', 'Both words have 5 syllables.', '"geography" is a sport and "desert" is a town building.'],
          correctAnswer: '"geography" is a school subject (not a hobby/free-time activity), and "desert" is dry land (not a body of water like river, lake, ocean).',
          correctIndex: 1,
          explanation: 'TG Activity 8A #1 & #2: 1. geography; 2. desert.',
        ),
        TestQuestionItem(
          id: 'v_20_1_6',
          prompt: '6. In Unit 20 Activity 8A #3 & #4, why are "turtle" and "frog" the Odd Ones Out in their groups?',
          options: ['#3 turtle (non-dangerous/slow shelled reptile vs dangerous alligator, scorpion, cheetah); #4 frog (amphibian vs insects mosquito, beetle, butterfly).', '#3 turtle is a bird; #4 frog is a mammal.', 'Both live only in the desert.', 'Both have 4 syllables.'],
          correctAnswer: '#3 turtle (non-dangerous/slow shelled reptile vs dangerous alligator, scorpion, cheetah); #4 frog (amphibian vs insects mosquito, beetle, butterfly).',
          correctIndex: 0,
          explanation: 'TG Activity 8A #3 & #4: 3. turtle; 4. frog.',
        ),
        TestQuestionItem(
          id: 'v_20_1_7',
          prompt: '7. In Unit 20 Activity 8A #5 & #6, why are "interested" and "skiing" the Odd Ones Out?',
          options: ['#5 "interested" is a verb; #6 "skiing" is a summer beach item.', 'Both have 1 syllable.', 'Both are natural disasters.', '#5 "interested" is a positive feeling (vs negative embarrassed, frightened, worried); #6 "skiing" is a winter snow sport (vs camping items tent, sleeping bag, camping).'],
          correctAnswer: '#5 "interested" is a positive feeling (vs negative embarrassed, frightened, worried); #6 "skiing" is a winter snow sport (vs camping items tent, sleeping bag, camping).',
          correctIndex: 3,
          explanation: 'TG Activity 8A #5 & #6: 5. interested; 6. skiing.',
        ),
        TestQuestionItem(
          id: 'v_20_1_8',
          prompt: '8. In Unit 20 Activity 8A #7 & #8, why are "rain" and "recycling" the Odd Ones Out?',
          options: ['#7 "rain" is a disaster; #8 "recycling" harms the ocean.', 'Both are 4-syllable words.', '#7 "rain" is normal weather (vs disasters earthquake, tsunami, tornado); #8 "recycling" helps the environment (vs problems deforestation, water pollution, overfishing).', 'Both are places in a town.'],
          correctAnswer: '#7 "rain" is normal weather (vs disasters earthquake, tsunami, tornado); #8 "recycling" helps the environment (vs problems deforestation, water pollution, overfishing).',
          correctIndex: 2,
          explanation: 'TG Activity 8A #7 & #8: 7. rain; 8. recycling.',
        ),
        TestQuestionItem(
          id: 'v_20_1_9',
          prompt: '9. In Unit 20 Activity 8B, which syllable is stressed in the 4-syllable word "geography" and the 3-syllable word "recycling"?',
          options: ['The 1st syllable in both: GE-og-ra-phy and RE-cy-cling', 'The 2nd syllable in both: ge-OG-ra-phy and re-CY-cling', 'The last syllable in both: ge-og-ra-PHY and re-cy-CLING', 'They have no stressed syllable'],
          correctAnswer: 'The 2nd syllable in both: ge-OG-ra-phy and re-CY-cling',
          correctIndex: 1,
          explanation: 'TG Activity 8B: ge-OG-ra-phy (2nd syllable) and re-CY-cling (2nd syllable).',
        ),
        TestQuestionItem(
          id: 'v_20_1_10',
          prompt: '10. In Unit 20 Activity 8B, which syllable is stressed in "desert", "turtle", "interested", and "skiing"?',
          options: ['The 1st syllable in all four: DES-ert, TUR-tle, IN-ter-est-ed, SKI-ing', 'The 2nd syllable in all four', 'The last syllable in all four', 'None of them are stressed on the 1st syllable'],
          correctAnswer: 'The 1st syllable in all four: DES-ert, TUR-tle, IN-ter-est-ed, SKI-ing',
          correctIndex: 0,
          explanation: 'TG Activity 8B: DES-ert, TUR-tle, IN-ter-est-ed, SKI-ing all have 1st-syllable stress.',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'p_20_1_1',
          word: 'geography',
          phoneticHint: '/dʒiˈɒɡrəfi/ • stress on 2nd syllable: ge-OG-ra-phy',
          imagePaths: ['assets/starter_images/u20_1.jpg'],
        ),
        VocabWord(
          id: 'p_20_1_2',
          word: 'desert',
          phoneticHint: '/ˈdezət/ • stress on 1st syllable: DES-ert',
          imagePaths: ['assets/starter_images/u20_1.jpg'],
        ),
        VocabWord(
          id: 'p_20_1_3',
          word: 'turtle',
          phoneticHint: '/ˈtɜːtl/ • stress on 1st syllable: TUR-tle',
          imagePaths: ['assets/starter_images/u20_2.jpg'],
        ),
        VocabWord(
          id: 'p_20_1_4',
          word: 'interested',
          phoneticHint: '/ˈɪntrəstɪd/ • stress on 1st syllable: IN-ter-est-ed',
          imagePaths: ['assets/starter_images/u20_2.jpg'],
        ),
        VocabWord(
          id: 'p_20_1_5',
          word: 'recycling',
          phoneticHint: '/ˌriːˈsaɪklɪŋ/ • stress on 2nd syllable: re-CY-cling',
          imagePaths: ['assets/starter_images/unit20_cover.jpg'],
        ),
      ],
    ),

    UnitTestModel(
      id: 'test_unit_20_2',
      unitId: '20',
      title: 'Unit 20 — Test 2',
      description: 'Extension test for Unit 20: Tests V2 vs V3, Past Simple vs Present Perfect, Reported Speech, "I\'ll" offers, Odd-One-Out reasoning, and word stress in fresh contexts.',
      accessCode: '2022',
      grammarQuestions: [
        TestQuestionItem(
          id: 'g_20_2_1',
          prompt: '1. Which group of irregular verb forms can ONLY be used after "have / has" (Present Perfect V3) and NEVER as a Past Simple V2 verb?',
          options: ['chosen, eaten, swum, seen, ridden', 'built, fought, told, spent, met', 'saw, swam, did, took, went', 'visited, stayed, wanted, played, looked'],
          correctAnswer: 'chosen, eaten, swum, seen, ridden',
          correctIndex: 0,
          explanation: 'chosen, eaten, swum, seen, and ridden are strictly V3 past participles (their V2 forms are chose, ate, swam, saw, rode).',
        ),
        TestQuestionItem(
          id: 'g_20_2_2',
          prompt: '2. Choose the sentence that uses Past Simple and Present Perfect with 100% accuracy:',
          options: ['My aunt lived in Kep since 2019, and we have visited her crab stall last Saturday.', 'My aunt has lived in Kep in 2019, and we visited her since last Saturday.', 'My aunt lived in Kep for five years now, and we have visited her yesterday.', 'My aunt has lived in Kep since 2019, and we visited her crab stall last Saturday.'],
          correctAnswer: 'My aunt has lived in Kep since 2019, and we visited her crab stall last Saturday.',
          correctIndex: 3,
          explanation: 'Unfinished state up to now = Present Perfect ("has lived ... since 2019"); finished past time ("last Saturday") = Past Simple ("visited").',
        ),
        TestQuestionItem(
          id: 'g_20_2_3',
          prompt: '3. Doctor: "The clinic needs more clean bandages here today." -> How do we report the doctor\'s statement later?',
          options: ['She said the clinic needs more clean bandages here today.', 'She told the clinic was needing more clean bandages here.', 'She said the clinic needed more clean bandages there that day.', 'She said the clinic has needed more clean bandages there.'],
          correctAnswer: 'She said the clinic needed more clean bandages there that day.',
          correctIndex: 2,
          explanation: 'In reported speech: needs -> needed, here -> there, today -> that day.',
        ),
        TestQuestionItem(
          id: 'g_20_2_4',
          prompt: '4. Park Ranger: "Our elephants are moving to higher ground because the river is rising." -> Report this statement:',
          options: ['He said our elephants are moving to higher ground because the river is rising.', 'He said their elephants were moving to higher ground because the river was rising.', 'He said their elephants moved to higher ground because the river rises.', 'He told that their elephants were moving because the river is rising.'],
          correctAnswer: 'He said their elephants were moving to higher ground because the river was rising.',
          correctIndex: 1,
          explanation: 'Our -> their; are moving -> were moving; is rising -> was rising.',
        ),
        TestQuestionItem(
          id: 'g_20_2_5',
          prompt: '5. Complete the dialogue: "I\'ve left my glasses at home and I can\'t read the menu." — "Don\'t worry, _______ it aloud for you!"',
          options: ["I'll read", 'I read', "I've read", "I'm reading yesterday"],
          correctAnswer: "I'll read",
          correctIndex: 0,
          explanation: 'Use "I\'ll + base verb" for a spontaneous offer to help.',
        ),
        TestQuestionItem(
          id: 'g_20_2_6',
          prompt: '6. "Have you _______ tried crab curry in Kep?" — "Yes, I\'ve _______ eaten it twice, but my little brother hasn\'t tasted it _______."',
          options: ['already / yet / never', 'never / ever / already', 'yet / already / ever', 'ever / already / yet'],
          correctAnswer: 'ever / already / yet',
          correctIndex: 3,
          explanation: 'Question = "ever"; positive = "already"; negative = "yet".',
        ),
        TestQuestionItem(
          id: 'g_20_2_7',
          prompt: '7. Choose the sentence where the verb form after "have/has" is grammatically CORRECT:',
          options: ['We have took the ferry across the river three times.', 'Has your cousin ever swam at Kep beach?', 'The villagers have built a new water tank and have chosen a committee.', "She hasn't ate her seafood lunch yet."],
          correctAnswer: 'The villagers have built a new water tank and have chosen a committee.',
          correctIndex: 2,
          explanation: '"have built" (V3 of build) and "have chosen" (V3 of choose) are both accurate V3 forms.',
        ),
        TestQuestionItem(
          id: 'g_20_2_8',
          prompt: '8. Villager: "There are two hundred families in our community, and we are waiting for the rain." -> Report this statement:',
          options: ['She said there are two hundred families in our community, and we were waiting for the rain.', 'She said there were two hundred families in their community, and they were waiting for the rain.', 'She said there was two hundred families in their community, and they waited.', 'She told there were two hundred families and they are waiting.'],
          correctAnswer: 'She said there were two hundred families in their community, and they were waiting for the rain.',
          correctIndex: 1,
          explanation: 'are -> were; our -> their; we are waiting -> they were waiting.',
        ),
        TestQuestionItem(
          id: 'g_20_2_9',
          prompt: '9. "How long _______ the farmers _______ for the monsoon rain?" — "_______ early April — the fields have been dry _______ almost three months!"',
          options: ['have ... been waiting / Since ... for', 'has ... waited / For ... since', 'did ... wait / Since ... since', 'are ... waiting / For ... for'],
          correctAnswer: 'have ... been waiting / Since ... for',
          correctIndex: 0,
          explanation: '"Since early April" (starting point) and "for almost three months" (duration).',
        ),
        TestQuestionItem(
          id: 'g_20_2_10',
          prompt: '10. Your classmate says: "My laptop battery is dead and I need to email my teacher." Which reply is a natural "will" offer?',
          options: ['I lent you my charger yesterday.', 'I have never lent a charger.', "Why haven't you charged it?", "I'll lend you my charger right now."],
          correctAnswer: "I'll lend you my charger right now.",
          correctIndex: 3,
          explanation: '"I\'ll lend you my charger right now" offers immediate help using "I\'ll + V1".',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'v_20_2_1',
          prompt: '1. Look at these four environmental terms: "deforestation — overfishing — water pollution — planting trees". Which one is the Odd One Out and why?',
          options: ['"overfishing" — it happens in the desert', '"deforestation" — it cleans the air', '"planting trees" — it helps protect nature, while the other three harm the environment', '"water pollution" — it is a hobby'],
          correctAnswer: '"planting trees" — it helps protect nature, while the other three harm the environment',
          correctIndex: 2,
          explanation: 'Just like "recycling" in Activity 8A #8, "planting trees" is a positive eco-action while the other three are environmental problems.',
        ),
        TestQuestionItem(
          id: 'v_20_2_2',
          prompt: '2. Look at these four feelings: "frightened — embarrassed — worried — delighted". Which word is the Odd One Out?',
          options: ['"frightened" — it is a noun', '"delighted" — it is a happy, positive feeling, whereas frightened, embarrassed, and worried are negative feelings', '"worried" — it has 4 syllables', '"embarrassed" — it is a positive feeling'],
          correctAnswer: '"delighted" — it is a happy, positive feeling, whereas frightened, embarrassed, and worried are negative feelings',
          correctIndex: 1,
          explanation: 'Just like "interested" in Activity 8A #5, "delighted" is positive while the other three are negative emotions.',
        ),
        TestQuestionItem(
          id: 'v_20_2_3',
          prompt: '3. Look at these four weather words: "tsunami — tornado — earthquake — breeze". Which one is the Odd One Out?',
          options: ['"breeze" — it is a gentle, pleasant wind, while tsunami, tornado, and earthquake are dangerous natural disasters', '"tornado" — it happens underwater', '"tsunami" — it is normal daily weather', '"earthquake" — it is a type of rain'],
          correctAnswer: '"breeze" — it is a gentle, pleasant wind, while tsunami, tornado, and earthquake are dangerous natural disasters',
          correctIndex: 0,
          explanation: 'Just like "rain" in Activity 8A #7, a "breeze" is normal pleasant weather rather than a disaster.',
        ),
        TestQuestionItem(
          id: 'v_20_2_4',
          prompt: '4. In Kep, visitors love walking to the famous crab market to buy fresh _______ such as crabs, prawns, and squid.',
          options: ['glaciers', 'compasses', 'dictionaries', 'seafood'],
          correctAnswer: 'seafood',
          correctIndex: 3,
          explanation: 'Unit 20 Activity 1 & 3A vocabulary: "buy/eat seafood".',
        ),
        TestQuestionItem(
          id: 'v_20_2_5',
          prompt: '5. When too many fish are caught from the sea faster than they can reproduce, the problem is called _______.',
          options: ['deforestation', 'recycling', 'overfishing', 'geography'],
          correctAnswer: 'overfishing',
          correctIndex: 2,
          explanation: 'Unit 20 Activity 8A #8 vocabulary: "overfishing".',
        ),
        TestQuestionItem(
          id: 'v_20_2_6',
          prompt: '6. Which word has its main stress on the SECOND syllable (o-O-o), just like "re-CY-cling"?',
          options: ['TUR-tle', 'pol-LU-tion', 'DES-ert', 'SKI-ing'],
          correctAnswer: 'pol-LU-tion',
          correctIndex: 1,
          explanation: 'pol-LU-tion is stressed on the 2nd syllable, whereas TUR-tle, DES-ert, and SKI-ing are stressed on the 1st syllable.',
        ),
        TestQuestionItem(
          id: 'v_20_2_7',
          prompt: '7. A violent rotating column of wind that touches the ground during a severe storm is called a _______.',
          options: ['tornado', 'drought', 'glacier', 'museum'],
          correctAnswer: 'tornado',
          correctIndex: 0,
          explanation: 'Unit 20 Activity 8A #7 vocabulary: "tornado".',
        ),
        TestQuestionItem(
          id: 'v_20_2_8',
          prompt: '8. Which desert arachnid has a venomous sting at the end of its curved tail?',
          options: ['A turtle', 'A frog', 'A beetle', 'A scorpion'],
          correctAnswer: 'A scorpion',
          correctIndex: 3,
          explanation: 'Unit 20 Activity 8A #3 vocabulary: "scorpion".',
        ),
        TestQuestionItem(
          id: 'v_20_2_9',
          prompt: '9. When you cannot _______ to buy a new English dictionary, you can borrow one from the school library for free.',
          options: ['rescue', 'locate', 'afford', 'pray'],
          correctAnswer: 'afford',
          correctIndex: 2,
          explanation: 'Unit 20 Activity 6A #3 vocabulary: "I need a dictionary but I cannot afford to buy one now."',
        ),
        TestQuestionItem(
          id: 'v_20_2_10',
          prompt: '10. A person who works for a radio or television station and interviews villagers about events like a drought is a _______.',
          options: ['scuba diver', 'news reporter', 'park ranger', 'tour guide'],
          correctAnswer: 'news reporter',
          correctIndex: 1,
          explanation: 'Unit 20 Activity 4 vocabulary: "news reporter from Cambodia News Radio Network".',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'p_20_2_1',
          word: 'drought',
          phoneticHint: '/draʊt/ • 1 syllable: long dry period without rain',
          imagePaths: ['assets/starter_images/u20_2.jpg'],
        ),
        VocabWord(
          id: 'p_20_2_2',
          word: 'villagers',
          phoneticHint: '/ˈvɪlɪdʒəz/ • stress on 1st syllable: VIL-la-gers',
          imagePaths: ['assets/starter_images/u20_2.jpg'],
        ),
        VocabWord(
          id: 'p_20_2_3',
          word: 'seafood',
          phoneticHint: '/ˈsiːfuːd/ • stress on 1st syllable: SEA-food',
          imagePaths: ['assets/starter_images/u20_1.jpg'],
        ),
        VocabWord(
          id: 'p_20_2_4',
          word: 'scorpion',
          phoneticHint: '/ˈskɔːpiən/ • stress on 1st syllable: SCOR-pi-on',
          imagePaths: ['assets/starter_images/u20_2.jpg'],
        ),
        VocabWord(
          id: 'p_20_2_5',
          word: 'tornado',
          phoneticHint: '/tɔːˈneɪdəʊ/ • stress on 2nd syllable: tor-NA-do',
          imagePaths: ['assets/starter_images/unit20_cover.jpg'],
        ),
      ],
    ),
  ],
);
