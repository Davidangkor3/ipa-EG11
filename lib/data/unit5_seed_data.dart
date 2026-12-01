import 'package:flutter/material.dart';
import '../models/unit_seed_bundle.dart';
import '../models/vocab_models.dart';
import '../screens/unit_games_screens.dart';

/// Complete seed bundle for Unit 5A (PDF Pages 19–21, Book Pages 25–27)
/// and Unit 5B (PDF Pages 22–24, Book Pages 28–30): "CUSTOMS".
final UnitSeedBundle kUnit5SeedBundle = UnitSeedBundle(
  units: [
    BookUnitConfig(
      unitId: '5A',
      title: 'Unit 5A — Customs',
      subtitle:
          'Lesson A (PDF Pages 19–21, Book Pages 25–27): Visiting Angkor Wat & the Royal Palace, functions of "can" (ability, permission, requests), and can/can\'t rules.',
      pdfPageRange: 'PDF Pages 19–21',
      coverImagePath: 'assets/starter_images/unit5a_cover.jpg',
      aims: [
        'Make polite requests and ask for permission using "can".',
        'Distinguish the three functions of "can": ability, permission, and requests.',
        'Talk about what people can and can\'t do when visiting places of interest such as Angkor Wat and the Royal Palace.',
      ],
    ),
    BookUnitConfig(
      unitId: '5B',
      title: 'Unit 5B — Customs',
      subtitle:
          'Lesson B (PDF Pages 22–24, Book Pages 28–30): Pagodas in Cambodia (Khmer New Year & Pchum Ben), giving advice with "should" and "shouldn\'t", and world etiquette.',
      pdfPageRange: 'PDF Pages 22–24',
      coverImagePath: 'assets/starter_images/unit5b_cover.jpg',
      aims: [
        'Describe Cambodian pagoda traditions and festivals such as Khmer New Year and Pchum Ben.',
        'Give advice about traditions and how we normally do things using "should" and "shouldn\'t".',
        'Compare polite customs and etiquette in Cambodia, Korea, the UK, Germany, the Philippines, and Japan.',
      ],
    ),
  ],
  categories: [
    VocabCategory(
      id: 'cat-5a-angkor-palace',
      name: '5A: Angkor Wat & Royal Palace',
      bookName: 'Unit 5A',
      description:
          'Unit 5A (Pages 25–27): Places of interest, field trip notes, and rules at Angkor Wat and the Royal Palace.',
      coverImagePath: 'assets/starter_images/u5_angkor.jpg',
      accessCode: '5111',
      words: [
        VocabWord(
          id: 'w-5a-1',
          word: 'Angkor Wat',
          phoneticHint: 'Famous Cambodian temple visited by Panha and Tim',
          imagePaths: ['assets/starter_images/u5_angkor.jpg'],
        ),
        VocabWord(
          id: 'w-5a-2',
          word: 'temple',
          phoneticHint: 'Ancient religious building (cannot climb on your own)',
          imagePaths: ['assets/starter_images/u5_angkor.jpg'],
        ),
        VocabWord(
          id: 'w-5a-3',
          word: 'Royal Palace',
          phoneticHint: 'Famous Phnom Penh landmark with dress & photo rules',
          imagePaths: ['assets/starter_images/unit5a_cover.jpg'],
        ),
        VocabWord(
          id: 'w-5a-4',
          word: 'green light',
          phoneticHint: 'Traffic signal meaning "go"',
          imagePaths: ['assets/starter_images/u5_can_requests.jpg'],
        ),
        VocabWord(
          id: 'w-5a-5',
          word: 'shorts',
          phoneticHint: 'Clothing you can\'t wear at the Royal Palace',
          imagePaths: ['assets/starter_images/unit5a_cover.jpg'],
        ),
        VocabWord(
          id: 'w-5a-6',
          word: 'notes',
          phoneticHint: 'Written details (you can make notes with your phones)',
          imagePaths: ['assets/starter_images/u5_can_requests.jpg'],
        ),
        VocabWord(
          id: 'w-5a-7',
          word: 'climb',
          phoneticHint: 'Go up steep steps (can\'t climb temples on your own)',
          imagePaths: ['assets/starter_images/u5_angkor.jpg'],
        ),
        VocabWord(
          id: 'w-5a-8',
          word: 'touch',
          phoneticHint: 'Put your hands on old temple carvings or palace items',
          imagePaths: ['assets/starter_images/u5_angkor.jpg'],
        ),
      ],
    ),
    VocabCategory(
      id: 'cat-5a-can-functions',
      name: '5A: Functions of Can',
      bookName: 'Unit 5A',
      description:
          'Unit 5A (Pages 25–26): Key vocabulary for ability, permission, polite requests, and everyday rules.',
      coverImagePath: 'assets/starter_images/u5_can_requests.jpg',
      accessCode: '5112',
      words: [
        VocabWord(
          id: 'w-5a-9',
          word: 'ability',
          phoneticHint: 'What someone is able to do (e.g. Can your father cook?)',
          imagePaths: ['assets/starter_images/u5_can_requests.jpg'],
        ),
        VocabWord(
          id: 'w-5a-10',
          word: 'permission',
          phoneticHint: 'Being allowed to do something (e.g. Can I go to the toilet?)',
          imagePaths: ['assets/starter_images/u5_can_requests.jpg'],
        ),
        VocabWord(
          id: 'w-5a-11',
          word: 'request',
          phoneticHint: 'Polite asking for help (e.g. Can you speak more slowly?)',
          imagePaths: ['assets/starter_images/u5_can_requests.jpg'],
        ),
        VocabWord(
          id: 'w-5a-12',
          word: 'loudly',
          phoneticHint: 'With a strong voice (Can you talk loudly in class? No!)',
          imagePaths: ['assets/starter_images/u5_can_requests.jpg'],
        ),
        VocabWord(
          id: 'w-5a-13',
          word: 'slowly',
          phoneticHint: 'Not fast (Can you speak more slowly, please?)',
          imagePaths: ['assets/starter_images/u5_can_requests.jpg'],
        ),
        VocabWord(
          id: 'w-5a-14',
          word: 'remember',
          phoneticHint: 'Keep in mind (I can\'t remember your name)',
          imagePaths: ['assets/starter_images/unit5a_cover.jpg'],
        ),
        VocabWord(
          id: 'w-5a-15',
          word: 'dress',
          phoneticHint: 'Can we wear a dress to school? No, only school uniform.',
          imagePaths: ['assets/starter_images/unit5a_cover.jpg'],
        ),
        VocabWord(
          id: 'w-5a-16',
          word: 'cross',
          phoneticHint: 'Walk across the street safely at the zebra crossing',
          imagePaths: ['assets/starter_images/u5_can_requests.jpg'],
        ),
      ],
    ),
    VocabCategory(
      id: 'cat-5b-pagoda',
      name: '5B: Pagodas in Cambodia',
      bookName: 'Unit 5B',
      description:
          'Unit 5B (Pages 28–29): Pagoda features, Cambodian festivals, and respectful temple customs.',
      coverImagePath: 'assets/starter_images/u5_pagoda.jpg',
      accessCode: '5211',
      words: [
        VocabWord(
          id: 'w-5b-1',
          word: 'carvings',
          phoneticHint: 'Stone wall art telling how people lived long ago',
          imagePaths: ['assets/starter_images/u5_pagoda.jpg'],
        ),
        VocabWord(
          id: 'w-5b-2',
          word: 'jar',
          phoneticHint: 'Container where you put rice for the monks',
          imagePaths: ['assets/starter_images/u5_pagoda.jpg'],
        ),
        VocabWord(
          id: 'w-5b-3',
          word: 'pray',
          phoneticHint: 'Be quiet inside the pagoda while people pray',
          imagePaths: ['assets/starter_images/u5_pagoda.jpg'],
        ),
        VocabWord(
          id: 'w-5b-4',
          word: 'monk',
          phoneticHint: 'Offer food with both hands; never shake hands',
          imagePaths: ['assets/starter_images/u5_pagoda.jpg'],
        ),
        VocabWord(
          id: 'w-5b-5',
          word: 'pagoda',
          phoneticHint: 'Cambodian Buddhist temple (about 5,000 nationwide)',
          imagePaths: ['assets/starter_images/unit5b_cover.jpg'],
        ),
        VocabWord(
          id: 'w-5b-6',
          word: 'shoes',
          phoneticHint: 'Take your shoes off and leave them by the door',
          imagePaths: ['assets/starter_images/u5_pagoda.jpg'],
        ),
        VocabWord(
          id: 'w-5b-7',
          word: 'Khmer New Year',
          phoneticHint: 'Major Cambodian festival when families visit pagodas',
          imagePaths: ['assets/starter_images/unit5b_cover.jpg'],
        ),
        VocabWord(
          id: 'w-5b-8',
          word: 'Pchum Ben',
          phoneticHint: 'Festival when people bring food and rice to monks',
          imagePaths: ['assets/starter_images/u5_pagoda.jpg'],
        ),
        VocabWord(
          id: 'w-5b-9',
          word: 'both hands',
          phoneticHint: 'Respectful way to hand rice jars to the monks',
          imagePaths: ['assets/starter_images/u5_pagoda.jpg'],
        ),
      ],
    ),
    VocabCategory(
      id: 'cat-5b-world-etiquette',
      name: '5B: World Customs & Etiquette',
      bookName: 'Unit 5B',
      description:
          'Unit 5B (Page 30): Social customs and polite manners in Cambodia, Korea, the UK, Germany, the Philippines, and Japan.',
      coverImagePath: 'assets/starter_images/u5_world_customs.jpg',
      accessCode: '5212',
      words: [
        VocabWord(
          id: 'w-5b-10',
          word: 'red ink',
          phoneticHint: 'Korea: shouldn\'t write someone\'s name with red ink',
          imagePaths: ['assets/starter_images/u5_world_customs.jpg'],
        ),
        VocabWord(
          id: 'w-5b-11',
          word: 'chopsticks',
          phoneticHint: 'Cambodia: leave together on top of the bowl after meals',
          imagePaths: ['assets/starter_images/u5_world_customs.jpg'],
        ),
        VocabWord(
          id: 'w-5b-12',
          word: 'soup',
          phoneticHint: 'UK: shouldn\'t make a noise when eating soup',
          imagePaths: ['assets/starter_images/u5_world_customs.jpg'],
        ),
        VocabWord(
          id: 'w-5b-13',
          word: 'family name',
          phoneticHint: 'Germany: call your co-workers by their family name',
          imagePaths: ['assets/starter_images/u5_world_customs.jpg'],
        ),
        VocabWord(
          id: 'w-5b-14',
          word: 'bill',
          phoneticHint: 'Philippines: pay the bill when you invite friends for dinner',
          imagePaths: ['assets/starter_images/u5_world_customs.jpg'],
        ),
        VocabWord(
          id: 'w-5b-15',
          word: 'shake hands',
          phoneticHint: 'Cambodia: you shouldn\'t shake hands with a monk',
          imagePaths: ['assets/starter_images/u5_world_customs.jpg'],
        ),
        VocabWord(
          id: 'w-5b-16',
          word: 'wedding',
          phoneticHint: 'Celebration where guests dress nicely and bring gifts',
          imagePaths: ['assets/starter_images/unit5b_cover.jpg'],
        ),
        VocabWord(
          id: 'w-5b-17',
          word: 'newborn baby',
          phoneticHint: 'Custom: speak softly and wish the new family well',
          imagePaths: ['assets/starter_images/unit5b_cover.jpg'],
        ),
      ],
    ),
  ],
  games: [
    const UnitGameDefinition(
      id: 'game_5a_1',
      unitId: '5A',
      gameNumber: 1,
      title: 'Game 5A-1: Functions of "Can" Sorter',
      pdfReference: 'Unit 5A • PDF Pages 19–20, Activities 3 & 4B',
      description:
          'Sort each "can" sentence into Ability, Permission, or Request!',
      icon: Icons.view_column_rounded,
      cardColor: Color(0xFFEFF6FF),
    ),
    const UnitGameDefinition(
      id: 'game_5a_2',
      unitId: '5A',
      gameNumber: 2,
      title: 'Game 5A-2: Angkor Wat & Royal Palace Detective',
      pdfReference: 'Unit 5A • PDF Pages 19–21, Activities 2B, 4A, 5 & 6',
      description:
          'Match Activity 4A questions & answers, complete Panha & Tim\'s Angkor Wat trip notes, and check Royal Palace & street rules!',
      icon: Icons.temple_buddhist_rounded,
      cardColor: Color(0xFFF0FDF4),
    ),
    const UnitGameDefinition(
      id: 'game_5a_3',
      unitId: '5A',
      gameNumber: 3,
      title: 'Game 5A-3: Grammar Extension (Can & Requests)',
      pdfReference: 'Unit 5A • Grammar Extension',
      description:
          'Build fresh polite requests, permission questions, and ability sentences using can and can\'t!',
      icon: Icons.handshake_rounded,
      cardColor: Color(0xFFFEF3C7),
    ),
    const UnitGameDefinition(
      id: 'game_5a_4',
      unitId: '5A',
      gameNumber: 4,
      title: 'Game 5A-4: Vocabulary Extension (Heritage Sites)',
      pdfReference: 'Unit 5A • Vocabulary Extension',
      description:
          'Unscramble 8 new temple and monument architecture words!',
      icon: Icons.spellcheck_rounded,
      cardColor: Color(0xFFFAF5FF),
    ),
    const UnitGameDefinition(
      id: 'game_5a_5',
      unitId: '5A',
      gameNumber: 5,
      title: 'Game 5A-5: Read-Along Voice Accuracy (Angkor Wat & Royal Palace)',
      pdfReference: 'Unit 5A • PDF Pages 19 & 21 (2 Readings • Accuracy % + pts)',
      description:
          'Read aloud about Panha & Tim\'s Angkor Wat trip and visiting the Royal Palace to earn voice accuracy points!',
      icon: Icons.record_voice_over_rounded,
      cardColor: Color(0xFFFFF1F2),
    ),
    const UnitGameDefinition(
      id: 'game_5b_1',
      unitId: '5B',
      gameNumber: 1,
      title: 'Game 5B-1: Pagoda & Customs Sorter (Should vs Shouldn\'t)',
      pdfReference: 'Unit 5B • PDF Pages 23–24, Activities 3B, 4 & 6',
      description:
          'Sort Cambodian pagoda and cultural customs into Should Do or Shouldn\'t Do!',
      icon: Icons.rule_rounded,
      cardColor: Color(0xFFEFF6FF),
    ),
    const UnitGameDefinition(
      id: 'game_5b_2',
      unitId: '5B',
      gameNumber: 2,
      title: 'Game 5B-2: Pagoda Rules & World Etiquette Quiz',
      pdfReference: 'Unit 5B • PDF Pages 23–24, Activities 3B, 4 & 6',
      description:
          'Practice should and shouldn\'t pagoda rules and solve World Customs etiquette clues!',
      icon: Icons.public_rounded,
      cardColor: Color(0xFFF0FDF4),
    ),
    const UnitGameDefinition(
      id: 'game_5b_3',
      unitId: '5B',
      gameNumber: 3,
      title: 'Game 5B-3: Grammar Extension (Cultural Advice)',
      pdfReference: 'Unit 5B • Grammar Extension',
      description:
          'Build fresh cultural etiquette and festival advice sentences with should and shouldn\'t!',
      icon: Icons.build_rounded,
      cardColor: Color(0xFFFEF3C7),
    ),
    const UnitGameDefinition(
      id: 'game_5b_4',
      unitId: '5B',
      gameNumber: 4,
      title: 'Game 5B-4: Vocabulary Extension (Etiquette)',
      pdfReference: 'Unit 5B • Vocabulary Extension',
      description:
          'Unscramble 8 new ceremony, custom, and etiquette words!',
      icon: Icons.spellcheck_rounded,
      cardColor: Color(0xFFFAF5FF),
    ),
    const UnitGameDefinition(
      id: 'game_5b_5',
      unitId: '5B',
      gameNumber: 5,
      title: 'Game 5B-5: Read-Along Voice Accuracy (Pagodas in Cambodia)',
      pdfReference: 'Unit 5B • PDF Page 23, Activity 3A (2 Passages • Accuracy % + pts)',
      description:
          'Read the authentic "Pagodas in Cambodia" passages aloud with voice recognition verification!',
      icon: Icons.record_voice_over_rounded,
      cardColor: Color(0xFFFFF1F2),
    ),
  ],
  gameSpecsById: {
    'game_5a_1': const SorterGameSpec(
      title: 'Functions of "Can" Sorter',
      subtitle: 'Unit 5A • PDF Pages 19–20 (Activities 3 & 4B)',
      instructions:
          'Tap Ability, Permission, or Request for each sentence using "can".',
      completionTitle: 'Functions of "Can" Mastered!',
      completionSubtitle:
          'You sorted all 12 Ability, Permission, and Request sentences.',
      autoSpeakOnShow: true,
      categories: [
        SorterCategory(
          id: 'ability',
          label: 'Ability',
          colorHex: '#0EA5E9',
          iconName: 'ability',
        ),
        SorterCategory(
          id: 'permission',
          label: 'Permission',
          colorHex: '#10B981',
          iconName: 'permission',
        ),
        SorterCategory(
          id: 'request',
          label: 'Request',
          colorHex: '#F59E0B',
          iconName: 'request',
        ),
      ],
      items: [
        SorterItem(
          text: 'I can count from one to one hundred in English.',
          hint: 'Tells what you are able to do (Activity 3 #2).',
          correctCategoryId: 'ability',
        ),
        SorterItem(
          text: 'Can your father cook?',
          hint: 'Asks if your father has the skill to cook (Activity 4A #5).',
          correctCategoryId: 'ability',
        ),
        SorterItem(
          text: 'Panha can speak Khmer and English very well.',
          hint: 'Describes a language skill.',
          correctCategoryId: 'ability',
        ),
        SorterItem(
          text: 'Can I go to the toilet, please?',
          hint: 'Asking if you are allowed to leave (Activity 3 #1).',
          correctCategoryId: 'permission',
          alternateCategoryIds: ['request'],
        ),
        SorterItem(
          text: 'You can make notes with your phones.',
          hint: 'Teacher gives students permission (Activity 3 #3).',
          correctCategoryId: 'permission',
        ),
        SorterItem(
          text: 'Can we wear a dress to school?',
          hint: 'Asking about school dress rules (Activity 4A #7).',
          correctCategoryId: 'permission',
        ),
        SorterItem(
          text: 'Can you drive when the green light is on?',
          hint: 'Asking if traffic rules allow you to go (Activity 4A #6).',
          correctCategoryId: 'permission',
        ),
        SorterItem(
          text: 'Can you talk loudly in class?',
          hint: 'Asking if classroom rules allow talking loudly (Activity 4A #3).',
          correctCategoryId: 'permission',
        ),
        SorterItem(
          text: 'Can you watch TV until 11 PM?',
          hint: 'Asking if parents allow watching TV late (Activity 4A #4).',
          correctCategoryId: 'permission',
        ),
        SorterItem(
          text: 'Can you speak more slowly, please?',
          hint: 'Polite request because you cannot understand (Activity 4A #1).',
          correctCategoryId: 'request',
        ),
        SorterItem(
          text: 'Can you tell me your name again?',
          hint: 'Polite request because you cannot remember it (Activity 4A #2).',
          correctCategoryId: 'request',
        ),
        SorterItem(
          text: 'Can you help me carry these notes, please?',
          hint: 'Politely asking someone to do something for you.',
          correctCategoryId: 'request',
        ),
      ],
    ),
    'game_5a_2': const QuizDetectiveGameSpec(
      title: 'Angkor Wat & Royal Palace Detective',
      subtitle: 'Unit 5A • PDF Pages 19–21 (Activities 2B, 4A, 5 & 6)',
      instructions:
          'Match the "can" questions and answers, complete Angkor Wat trip notes, and choose the right Royal Palace rules.',
      completionTitle: 'Unit 5A Case Solved!',
      completionSubtitle:
          'Great work with Activity 4A, Angkor Wat, and Royal Palace customs!',
      referenceBannerText:
          'Remember: "Can" expresses ability (Yes, he can), permission (No, you can only wear your school uniform), and polite requests (Can you speak more slowly, please?).',
      items: [
        QuizDetectiveItem(
          clueText: 'Activity 4A #1: Polite Request',
          question: '1. "Can you speak more slowly, please?" — Match the reply:',
          choices: [
            'd. I can\'t understand you.',
            'g. Yes, he can.',
            'a. I can\'t remember it.',
            'f. No. You can only wear your school uniform.',
          ],
          correctIndex: 0,
          explanation: 'Activity 4A Example (1–d): "Can you speak more slowly, please?" -> "I can\'t understand you."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4A #2: Polite Request',
          question: '2. "Can you tell me your name again?" — Match the reply:',
          choices: [
            'c. No, you can\'t.',
            'a. I can\'t remember it.',
            'e. Yes, you can. It means \'go\'.',
            'b. No, I can\'t. My mum gets mad.',
          ],
          correctIndex: 1,
          explanation: 'Activity 4A (2–a): You ask for a name again because "I can\'t remember it."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4A #3: Classroom Permission',
          question: '3. "Can you talk loudly in class?" — Match the reply:',
          choices: [
            'g. Yes, he can.',
            'e. Yes, you can. It means \'go\'.',
            'c. No, you can\'t.',
            'd. I can\'t understand you.',
          ],
          correctIndex: 2,
          explanation: 'Activity 4A (3–c): Students must be quiet in class -> "No, you can\'t."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4A #4: Home Permission',
          question: '4. "Can you watch TV until 11 PM?" — Match the reply:',
          choices: [
            'b. No, I can\'t. My mum gets mad.',
            'f. No. You can only wear your school uniform.',
            'a. I can\'t remember it.',
            'g. Yes, he can.',
          ],
          correctIndex: 0,
          explanation: 'Activity 4A (4–b): "No, I can\'t. My mum gets mad."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4A #5: Family Ability',
          question: '5. "Can your father cook?" — Match the reply:',
          choices: [
            'c. No, you can\'t.',
            'e. Yes, you can. It means \'go\'.',
            'g. Yes, he can.',
            'd. I can\'t understand you.',
          ],
          correctIndex: 2,
          explanation: 'Activity 4A (5–g): "Can your father cook?" -> "Yes, he can."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4A #6: Traffic Light Permission',
          question:
              '6. "Can you drive when the green light is on?" — Match the reply:',
          choices: [
            'b. No, I can\'t. My mum gets mad.',
            'e. Yes, you can. It means \'go\'.',
            'a. I can\'t remember it.',
            'f. No. You can only wear your school uniform.',
          ],
          correctIndex: 1,
          explanation: 'Activity 4A (6–e): Green light means "go" -> "Yes, you can. It means \'go\'."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4A #7: School Uniform Permission',
          question: '7. "Can we wear a dress to school?" — Match the reply:',
          choices: [
            'f. No. You can only wear your school uniform.',
            'g. Yes, he can.',
            'c. No, you can\'t.',
            'e. Yes, you can. It means \'go\'.',
          ],
          correctIndex: 0,
          explanation: 'Activity 4A (7–f): "No. You can only wear your school uniform."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2B: Panha & Tim\'s Angkor Wat Trip',
          question: '8. Fill the gap: "They can use their _____ to take pictures."',
          choices: ['phones', 'uniforms', 'shorts', 'toilets'],
          correctIndex: 0,
          explanation: 'Activity 2B #1 & Activity 3 #3: Students can use their phones to take pictures and make notes.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2B: Panha & Tim\'s Angkor Wat Trip',
          question: '9. Fill the gap: "They can\'t _____ the temples on their own."',
          choices: ['count', 'go around', 'speak', 'remember'],
          correctIndex: 1,
          explanation: 'Activity 2B #2: Mrs. Sok says, "You can\'t go around the temples on your own. Stay with the group."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 2B: Panha & Tim\'s Trip Bus',
          question: '10. Fill the gap: "The bus has a _____."',
          choices: ['dress', 'green light', 'toilet', 'carving'],
          correctIndex: 2,
          explanation: 'Activity 2B #5 & Activity 3 #1: The bus has a toilet ("Can I go to the toilet, please?").',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 6: Royal Palace Rules (Phnom Penh)',
          question: '11. Which rule is TRUE when visiting the Royal Palace?',
          choices: [
            'You can\'t wear shorts at the Royal Palace.',
            'You can climb onto the palace roof.',
            'You can write your name on the palace walls.',
            'You can talk loudly inside the Throne Hall.',
          ],
          correctIndex: 0,
          explanation: 'Activity 6 Example: "You can\'t wear shorts at the Royal Palace." Visitors must dress respectfully.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 5: Picture Rules with "can"',
          question:
              '12. You see a "No Left Turn" sign on the street. Which sentence is correct?',
          choices: [
            'You can turn left here.',
            'You can\'t turn left here.',
            'You can wear shorts here.',
            'You can count to one hundred here.',
          ],
          correctIndex: 1,
          explanation: 'Activity 5 bottom-right picture: A red circle slash over a left-turn arrow means "You can\'t turn left here."',
        ),
      ],
    ),
    'game_5a_3': const SentenceBuilderGameSpec(
      title: 'Game 5A-3: Grammar Extension',
      subtitle: 'Unit 5A • Extension Practice',
      instructions:
          'Tap the word tiles in order or choose the correct function of "can" in these brand-new heritage and everyday scenarios!',
      completionTitle: 'Can & Requests Extension Complete!',
      completionSubtitle:
          'You mastered ability, permission, and polite requests with "can"!',
      items: [
        SentenceBuilderItem(
          prompt: 'Build a polite request asking a guide to repeat a word:',
          wordTiles: ['Can', 'you', 'repeat', 'that', 'word', 'more', 'clearly,', 'please?'],
          answerSentence: 'Can you repeat that word more clearly, please?',
          explanation: 'Use "Can you + base verb ..., please?" to make a polite request.',
        ),
        SentenceBuilderItem(
          prompt: 'Build a permission question about bringing water bottles:',
          wordTiles: ['Can', 'visitors', 'bring', 'water', 'bottles', 'into', 'the', 'courtyard?'],
          answerSentence: 'Can visitors bring water bottles into the courtyard?',
          explanation: 'Use "Can + subject + base verb...?" to ask about permission.',
        ),
        SentenceBuilderItem(
          prompt: 'Build an ability sentence about reading ancient stone writing:',
          wordTiles: ['My', 'grandfather', 'can', 'read', 'ancient', 'Khmer', 'script.'],
          answerSentence: 'My grandfather can read ancient Khmer script.',
          explanation: '"can + base verb" expresses a skill or ability.',
        ),
        SentenceBuilderItem(
          prompt: 'Build a rule about climbing steep stone railings:',
          wordTiles: ['Tourists', 'can\'t', 'sit', 'on', 'the', 'ancient', 'stone', 'railings.'],
          answerSentence: 'Tourists can\'t sit on the ancient stone railings.',
          explanation: 'Use "can\'t + base verb" to state what is not allowed.',
        ),
        SentenceBuilderItem(
          prompt: 'Build a polite request for a photo in front of the monument:',
          wordTiles: ['Can', 'you', 'take', 'a', 'photo', 'of', 'our', 'group,', 'please?'],
          answerSentence: 'Can you take a photo of our group, please?',
          explanation: '"Can you take a photo ..., please?" is a polite request for help.',
        ),
        SentenceBuilderItem(
          prompt: 'Identify the function of "can" in: "Can I borrow your umbrella for ten minutes?"',
          choiceOptions: ['ability', 'permission', 'past habit', 'obligation'],
          correctChoiceIndex: 1,
          answerSentence: 'permission',
          explanation: '"Can I borrow...?" asks for permission to use someone\'s item.',
        ),
        SentenceBuilderItem(
          prompt: 'Identify the function of "can" in: "Sopheak can play three traditional musical instruments."',
          choiceOptions: ['request', 'permission', 'ability', 'prohibition'],
          correctChoiceIndex: 2,
          answerSentence: 'ability',
          explanation: 'Playing three instruments describes a personal skill (ability).',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the grammatically correct sentence:',
          choiceOptions: [
            'Our guide can speaks four languages fluently.',
            'Our guide can to speak four languages fluently.',
            'Our guide can speak four languages fluently.',
            'Our guide cans speak four languages fluently.',
          ],
          correctChoiceIndex: 2,
          answerSentence: 'Our guide can speak four languages fluently.',
          explanation: 'Modal "can" never adds -s and is followed directly by the base verb ("speak").',
        ),
      ],
    ),
    'game_5a_4': const WordScrambleGameSpec(
      title: 'Game 5A-4: Vocabulary Extension',
      subtitle: 'Unit 5A • Extension Practice',
      instructions:
          'Unscramble 8 brand-new temple and monument architecture words!',
      completionTitle: 'Heritage Vocabulary Winner!',
      completionSubtitle:
          'You spelled all 8 extended heritage and monument words!',
      items: [
        WordScrambleItem(
          targetWord: 'courtyard',
          clue: 'An open square area surrounded by walls or temple buildings.',
          meaning: 'Open space enclosed by buildings or walls',
          imageAsset: 'assets/starter_images/u5_angkor.jpg',
          iconName: 'temple',
          hint: '9 letters: c _ u _ t _ a _ d',
        ),
        WordScrambleItem(
          targetWord: 'entrance',
          clue: 'The main gate or doorway where visitors walk into a palace or temple.',
          meaning: 'Door or gate used for entering a place',
          imageAsset: 'assets/starter_images/unit5a_cover.jpg',
          iconName: 'museum',
          hint: '8 letters: e _ t _ a _ c e',
        ),
        WordScrambleItem(
          targetWord: 'fountain',
          clue: 'An ornamental water feature in a palace garden that sprays water into the air.',
          meaning: 'Decorative water feature in a garden',
          imageAsset: 'assets/starter_images/unit5a_cover.jpg',
          iconName: 'star',
          hint: '8 letters: f _ u _ t _ i n',
        ),
        WordScrambleItem(
          targetWord: 'monument',
          clue: 'A famous historic building or statue built to honour important history.',
          meaning: 'Historic structure or statue',
          imageAsset: 'assets/starter_images/u5_angkor.jpg',
          iconName: 'temple',
          hint: '8 letters: m _ n _ m _ n t',
        ),
        WordScrambleItem(
          targetWord: 'pavilion',
          clue: 'An open-sided traditional building with a roof in a palace garden.',
          meaning: 'Decorative open building in a park or palace',
          imageAsset: 'assets/starter_images/unit5a_cover.jpg',
          iconName: 'museum',
          hint: '8 letters: p _ v _ l _ o n',
        ),
        WordScrambleItem(
          targetWord: 'pillar',
          clue: 'A tall stone column that holds up the roof of a temple hall.',
          meaning: 'Tall vertical stone support column',
          imageAsset: 'assets/starter_images/u5_angkor.jpg',
          iconName: 'temple',
          hint: '6 letters: p _ l _ a r',
        ),
        WordScrambleItem(
          targetWord: 'staircase',
          clue: 'A set of steps leading up to a high temple tower.',
          meaning: 'Flight of steps and its handrail',
          imageAsset: 'assets/starter_images/u5_angkor.jpg',
          iconName: 'warning',
          hint: '9 letters: s _ a _ r _ a _ e',
        ),
        WordScrambleItem(
          targetWord: 'terrace',
          clue: 'A wide, flat stone platform outside a royal hall or temple.',
          meaning: 'Raised flat stone platform',
          imageAsset: 'assets/starter_images/u5_angkor.jpg',
          iconName: 'temple',
          hint: '7 letters: t _ r _ a _ e',
        ),
      ],
    ),
    'game_5b_1': const SorterGameSpec(
      title: 'Pagoda & Customs Sorter (Should vs Shouldn\'t)',
      subtitle: 'Unit 5B • PDF Pages 23–24 (Activities 3B, 4 & 6)',
      instructions:
          'Sort each action into "Should Do" (polite & respectful) or "Shouldn\'t Do" (impolite or against custom).',
      completionTitle: 'Cultural Etiquette Pro!',
      completionSubtitle:
          'You sorted all 12 pagoda and cultural customs correctly!',
      autoSpeakOnShow: true,
      categories: [
        SorterCategory(
          id: 'should',
          label: 'Should Do',
          colorHex: '#10B981',
          iconName: 'should',
        ),
        SorterCategory(
          id: 'shouldnt',
          label: 'Shouldn\'t Do',
          colorHex: '#EF4444',
          iconName: 'shouldnt',
        ),
      ],
      items: [
        SorterItem(
          text: 'Take your shoes off and leave them by the pagoda door.',
          hint: 'Pagoda custom (PDF Page 23).',
          correctCategoryId: 'should',
        ),
        SorterItem(
          text: 'Wear shorts inside a pagoda.',
          hint: 'It is important to dress appropriately.',
          correctCategoryId: 'shouldnt',
        ),
        SorterItem(
          text: 'Take your hat off inside a pagoda.',
          hint: 'A sign of respect inside the temple.',
          correctCategoryId: 'should',
        ),
        SorterItem(
          text: 'Bring food to the monks during Pchum Ben.',
          hint: 'Important Cambodian festival tradition.',
          correctCategoryId: 'should',
        ),
        SorterItem(
          text: 'Offer food and rice jars to the monks with both hands.',
          hint: 'Use both hands, not just one.',
          correctCategoryId: 'should',
        ),
        SorterItem(
          text: 'Talk loudly or be noisy while people are praying.',
          hint: 'Remember to be quiet inside a pagoda.',
          correctCategoryId: 'shouldnt',
        ),
        SorterItem(
          text: 'Shake hands with a monk in Cambodia.',
          hint: 'Activity 6 Example: "In Cambodia, you shouldn\'t shake hands with a monk."',
          correctCategoryId: 'shouldnt',
        ),
        SorterItem(
          text: 'Leave your chopsticks together on top of the bowl after meals.',
          hint: 'Activity 6 #5: Polite Cambodian table custom.',
          correctCategoryId: 'should',
        ),
        SorterItem(
          text: 'Write someone\'s name with red ink in Korea.',
          hint: 'Activity 6 #1: Considered bad luck in Korea.',
          correctCategoryId: 'shouldnt',
        ),
        SorterItem(
          text: 'Make a noise when eating soup in the UK.',
          hint: 'Activity 6 #2: Polite UK table manners.',
          correctCategoryId: 'shouldnt',
        ),
        SorterItem(
          text: 'Take off your shoes before you enter a house in Japan.',
          hint: 'Activity 6 #6: Standard Japanese home custom.',
          correctCategoryId: 'should',
        ),
        SorterItem(
          text: 'Pay the bill when you invite your friends for dinner in the Philippines.',
          hint: 'Activity 6 #4: Expected host custom in the Philippines.',
          correctCategoryId: 'should',
        ),
      ],
    ),
    'game_5b_2': const QuizDetectiveGameSpec(
      title: 'Pagoda Rules & World Etiquette Quiz',
      subtitle: 'Unit 5B • Should / Shouldn\'t & World Etiquette',
      instructions:
          'Use should and shouldn\'t for pagoda etiquette and complete the World Customs clues.',
      completionTitle: 'World Customs Detective!',
      completionSubtitle:
          'You mastered should / shouldn\'t pagoda rules and international etiquette!',
      referenceBannerText:
          'Pagodas in Cambodia: Take off your shoes and hat, dress appropriately, bring food during Pchum Ben, use both hands, and stay quiet while people pray.',
      items: [
        QuizDetectiveItem(
          clueText: 'Pagoda Rule #1 (should / shouldn\'t)',
          question: '1. You _______ wear your hat inside a pagoda.',
          choices: ['shouldn\'t', 'should'],
          correctIndex: 0,
          explanation: 'Take your hat and shoes off before entering a pagoda.',
        ),
        QuizDetectiveItem(
          clueText: 'Pagoda Rule #2 (should / shouldn\'t)',
          question: '2. You _______ put some rice in the monks\' jars.',
          choices: ['should', 'shouldn\'t'],
          correctIndex: 0,
          explanation: 'During Pchum Ben, visitors offer rice by placing it into the monks\' jars.',
        ),
        QuizDetectiveItem(
          clueText: 'Pagoda Rule #3 (should / shouldn\'t)',
          question: '3. You _______ talk loudly inside a pagoda.',
          choices: ['shouldn\'t', 'should'],
          correctIndex: 0,
          explanation: 'Pagodas are quiet places where people pray, so speak softly.',
        ),
        QuizDetectiveItem(
          clueText: 'Pagoda Rule #4 (should / shouldn\'t)',
          question: '4. You _______ offer food to the monks with both hands.',
          choices: ['should', 'shouldn\'t'],
          correctIndex: 0,
          explanation: 'Using both hands shows politeness and respect when offering food to monks.',
        ),
        QuizDetectiveItem(
          clueText: 'Pagoda Rule #5 (should / shouldn\'t)',
          question: '5. Visitors _______ take off their shoes before entering a temple.',
          choices: ['should', 'shouldn\'t'],
          correctIndex: 0,
          explanation: 'Always remove your shoes before stepping inside a temple or pagoda hall.',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 6 #1: Korea',
          question: '6. In Korea, you _______ someone\'s name with red ink.',
          choices: [
            'shouldn\'t write',
            'should write',
            'should call',
            'should take off',
          ],
          correctIndex: 0,
          explanation: 'Activity 6 #1: "In Korea, you shouldn\'t write someone\'s name with red ink."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 6 #2: The UK',
          question: '7. In the UK, you _______ a noise when eating soup.',
          choices: [
            'should pay',
            'shouldn\'t make',
            'should leave',
            'should make',
          ],
          correctIndex: 1,
          explanation: 'Activity 6 #2: "In the UK, you shouldn\'t make a noise when eating soup."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 6 #3: Germany',
          question: '8. In Germany, you _______ your co-workers by their family name.',
          choices: [
            'should call',
            'shouldn\'t shake hands',
            'should take off',
            'shouldn\'t write',
          ],
          correctIndex: 0,
          explanation: 'Activity 6 #3: "In Germany, you should call your co-workers by their family name."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 6 #4: The Philippines',
          question:
              '9. In the Philippines, you _______ the bill when you invite your friends for dinner.',
          choices: [
            'shouldn\'t make',
            'should leave',
            'should pay',
            'should call',
          ],
          correctIndex: 2,
          explanation: 'Activity 6 #4: "In the Philippines, you should pay the bill when you invite your friends for dinner."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 6 #5: Cambodia',
          question:
              '10. In Cambodia, you _______ your chopsticks together on top of the bowl after meals.',
          choices: [
            'should leave',
            'shouldn\'t write',
            'should pay',
            'should take off',
          ],
          correctIndex: 0,
          explanation: 'Activity 6 #5: "In Cambodia, you should leave your chopsticks together on top of the bowl after meals."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 6 #6: Japan',
          question: '11. In Japan, you _______ your shoes before you enter a house.',
          choices: [
            'shouldn\'t make',
            'should call',
            'should take off',
            'should pay',
          ],
          correctIndex: 2,
          explanation: 'Activity 6 #6: "In Japan, you should take off your shoes before you enter a house."',
        ),
        QuizDetectiveItem(
          clueText: 'Activity 4 Grammar Rule',
          question:
              '12. Why do we use "should" and "shouldn\'t" in Unit 5B?',
          choices: [
            'To give advice about our traditions and how we normally do things',
            'Only to talk about past holidays',
            'Only with "he" and "she"',
            'To count numbers from 1 to 100',
          ],
          correctIndex: 0,
          explanation: 'Activity 4 Rule Box: "We use should or shouldn\'t to give advice about our traditions and how we normally do things."',
        ),
      ],
    ),
    'game_5b_3': const SentenceBuilderGameSpec(
      title: 'Game 5B-3: Grammar Extension',
      subtitle: 'Unit 5B • Extension Practice',
      instructions:
          'Arrange the tiles or choose the right form to build cultural etiquette advice with should and shouldn\'t!',
      completionTitle: 'Cultural Advice Expert!',
      completionSubtitle:
          'You mastered cultural advice using "should" and "shouldn\'t"!',
      items: [
        SentenceBuilderItem(
          prompt: 'Build advice about greeting elders in Cambodia:',
          wordTiles: ['You', 'should', 'bow', 'politely', 'when', 'you', 'greet', 'elders.'],
          answerSentence: 'You should bow politely when you greet elders.',
          explanation: 'Use "should + base verb" to recommend polite traditional behaviour.',
        ),
        SentenceBuilderItem(
          prompt: 'Build advice about sitting inside a temple hall:',
          wordTiles: ['Visitors', 'shouldn\'t', 'point', 'their', 'feet', 'toward', 'the', 'altar.'],
          answerSentence: 'Visitors shouldn\'t point their feet toward the altar.',
          explanation: 'In Cambodian pagoda custom, you should tuck your feet politely behind you.',
        ),
        SentenceBuilderItem(
          prompt: 'Build advice about visiting a family with a newborn baby:',
          wordTiles: ['Guests', 'should', 'wash', 'their', 'hands', 'before', 'holding', 'the', 'baby.'],
          answerSentence: 'Guests should wash their hands before holding the baby.',
          explanation: 'Use "should + base verb" for helpful advice.',
        ),
        SentenceBuilderItem(
          prompt: 'Build advice about attending a formal wedding:',
          wordTiles: ['You', 'shouldn\'t', 'arrive', 'late', 'for', 'the', 'wedding', 'ceremony.'],
          answerSentence: 'You shouldn\'t arrive late for the wedding ceremony.',
          explanation: 'Being punctual shows respect for the bride, groom, and hosts.',
        ),
        SentenceBuilderItem(
          prompt: 'Build a question asking about table manners in another country:',
          wordTiles: ['Should', 'we', 'wait', 'for', 'the', 'host', 'before', 'we', 'eat?'],
          answerSentence: 'Should we wait for the host before we eat?',
          explanation: 'Yes/No advice question: Should + subject + base verb.',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the accurate advice sentence:',
          choiceOptions: [
            'When someone gives you a gift, you should opening it carefully.',
            'When someone gives you a gift, you should to open it carefully.',
            'When someone gives you a gift, you should open it carefully.',
            'When someone gives you a gift, you should opens it carefully.',
          ],
          correctChoiceIndex: 2,
          answerSentence: 'When someone gives you a gift, you should open it carefully.',
          explanation: 'Modal "should" is followed by the base verb ("open").',
        ),
        SentenceBuilderItem(
          prompt: 'Choose the correct question asking for cultural advice:',
          choiceOptions: [
            'What kind of clothes I should wear to the ceremony?',
            'What kind of clothes should I wear to the ceremony?',
            'What kind of clothes do I should wear to the ceremony?',
            'Should what kind of clothes I wear to the ceremony?',
          ],
          correctChoiceIndex: 1,
          answerSentence: 'What kind of clothes should I wear to the ceremony?',
          explanation: 'In Wh-questions, "should" comes before the subject ("should I wear").',
        ),
        SentenceBuilderItem(
          prompt: 'Complete the etiquette advice: "When speaking to older relatives, young people _______ sunglasses or headphones."',
          choiceOptions: [
            'shouldn\'t wear',
            'not should wear',
            'shouldn\'t wearing',
            'don\'t should wear',
          ],
          correctChoiceIndex: 0,
          answerSentence: 'When speaking to older relatives, young people shouldn\'t wear sunglasses or headphones.',
          explanation: 'Taking off sunglasses and headphones shows respect when speaking to elders.',
        ),
      ],
    ),
    'game_5b_4': const WordScrambleGameSpec(
      title: 'Game 5B-4: Vocabulary Extension',
      subtitle: 'Unit 5B • Extension Practice',
      instructions:
          'Unscramble 8 brand-new customs, ceremony, and etiquette words!',
      completionTitle: 'Etiquette Vocabulary Star!',
      completionSubtitle:
          'You unscrambled all 8 extended customs and etiquette words!',
      items: [
        WordScrambleItem(
          targetWord: 'ancestors',
          clue: 'Family members who lived generations ago and are honoured during Pchum Ben.',
          meaning: 'Forefathers and relatives from past generations',
          imageAsset: 'assets/starter_images/u5_pagoda.jpg',
          iconName: 'person',
          hint: '9 letters: a _ c _ s _ o _ s',
        ),
        WordScrambleItem(
          targetWord: 'blessing',
          clue: 'A monk\'s prayer or wish for good health, peace, and happiness.',
          meaning: 'Prayer asking for protection and good fortune',
          imageAsset: 'assets/starter_images/u5_pagoda.jpg',
          iconName: 'pagoda',
          hint: '8 letters: b _ e _ s _ n g',
        ),
        WordScrambleItem(
          targetWord: 'ceremony',
          clue: 'A formal religious or traditional event such as a wedding.',
          meaning: 'Formal traditional event',
          imageAsset: 'assets/starter_images/u5_world_customs.jpg',
          iconName: 'star',
          hint: '8 letters: c _ r _ m _ n y',
        ),
        WordScrambleItem(
          targetWord: 'courtesy',
          clue: 'Polite behaviour and good manners shown toward other people.',
          meaning: 'Politeness and respectful manners',
          imageAsset: 'assets/starter_images/u5_world_customs.jpg',
          iconName: 'thumb_up',
          hint: '8 letters: c _ u _ t _ s y',
        ),
        WordScrambleItem(
          targetWord: 'customary',
          clue: 'Usually done according to the traditions of a country or family.',
          meaning: 'According to usual custom or tradition',
          imageAsset: 'assets/starter_images/u5_world_customs.jpg',
          iconName: 'globe',
          hint: '9 letters: c _ s _ o _ a _ y',
        ),
        WordScrambleItem(
          targetWord: 'incense',
          clue: 'Fragrant sticks burned at a pagoda altar that produce sweet-smelling smoke.',
          meaning: 'Aromatic sticks burned during prayer',
          imageAsset: 'assets/starter_images/u5_pagoda.jpg',
          iconName: 'temple',
          hint: '7 letters: i _ c _ n _ e',
        ),
        WordScrambleItem(
          targetWord: 'offering',
          clue: 'Food, lotus flowers, or fruit respectfully given at a temple.',
          meaning: 'Gift presented at a temple or pagoda',
          imageAsset: 'assets/starter_images/u5_pagoda.jpg',
          iconName: 'food',
          hint: '8 letters: o _ f _ r _ n g',
        ),
        WordScrambleItem(
          targetWord: 'tradition',
          clue: 'A belief or custom passed down from parents to children over many years.',
          meaning: 'Long-established cultural custom',
          imageAsset: 'assets/starter_images/unit5b_cover.jpg',
          iconName: 'holiday',
          hint: '9 letters: t _ a _ i _ i _ n',
        ),
      ],
    ),
  },
  readAlongPassages: [
    ReadAlongPassageModel(
      id: 'read_5a_angkor',
      unitId: '5A',
      title: 'Unit 5A Reading 1: Panha & Tim at Angkor Wat (Page 25)',
      characterName: 'Panha & Tim',
      passageText:
          'Tim is excited about going to Angkor Wat with the whole class, while Panha thinks it will be boring at first. '
          'On the bus, their teacher Mrs. Sok wants them to make notes of everything they learn. '
          'They can use their phones to take pictures and make notes. '
          'However, they can\'t go around the temples on their own, and they can\'t write anything on the stones. '
          'Tim asks, "Can I go to the toilet, please?" and Mrs. Sok tells him the bus has a toilet at the back.',
      maxPoints: 10,
    ),
    ReadAlongPassageModel(
      id: 'read_5a_palace',
      unitId: '5A',
      title: 'Unit 5A Reading 2: Visiting the Royal Palace (Page 27)',
      characterName: 'Royal Palace Guide',
      passageText:
          'When you visit the Royal Palace in Phnom Penh, there are clear rules to follow. '
          'You can walk around the gardens and take photos outside the buildings. '
          'However, you can\'t wear shorts at the Royal Palace. '
          'You can\'t touch the royal objects, and you can\'t speak loudly inside the halls. '
          'If you do not understand a guide, you can politely ask, "Can you speak more slowly, please?"',
      maxPoints: 10,
    ),
    ReadAlongPassageModel(
      id: 'read_5b_pagodas_1',
      unitId: '5B',
      title: 'Unit 5B Reading 1: Pagodas in Cambodia — Part 1 (Page 29)',
      characterName: 'Pagoda History',
      passageText:
          'Cambodia has a lot of temples, or pagodas. Cambodians visit them regularly, '
          'but more during important festivals such as Khmer New Year and Pchum Ben. '
          'There are about 5,000 pagodas around the country. These temples are really important. '
          'A lot of these temples were built by famous kings and queens in the past. '
          'Some also have carvings on the walls that tell us how people lived a long time ago.',
      maxPoints: 10,
    ),
    ReadAlongPassageModel(
      id: 'read_5b_pagodas_2',
      unitId: '5B',
      title: 'Unit 5B Reading 2: Pagodas in Cambodia — Part 2 (Page 29)',
      characterName: 'Pagoda Etiquette',
      passageText:
          'When you visit a pagoda, you should take your shoes off and leave them by the door. '
          'It\'s also important to dress appropriately. For example, you shouldn\'t wear shorts. '
          'Also, it\'s a good idea to take your hat off when you are inside a pagoda. '
          'During important festivals such as Pchum Ben, you must bring food to the monks. '
          'You should put some rice in their jars. When you hand them to the monks, you should do so with both hands, not just one. '
          'Finally, if you go with your friends or family, remember to be quiet. You shouldn\'t be too noisy as people will be praying.',
      maxPoints: 10,
    ),
  ],
  unitTests: [
    // =========================================================================
    // UNIT 5 — TEST 1
    // =========================================================================
    UnitTestModel(
      id: 'test_unit_5_1',
      unitId: '5',
      title: 'Unit 5 — Test 1',
      description:
          'Covers Unit 5A & 5B textbook pages (Pages 25–30): Functions of "can" (ability, permission, requests), Angkor Wat & Royal Palace rules, Pagodas in Cambodia reading, should/shouldn\'t advice, and World Etiquette.',
      accessCode: '5011',
      grammarQuestions: [
        TestQuestionItem(
          id: 'g_5_1_1',
          prompt: '1. In Unit 5A Activity 3 #2, what is the function of "can" in: "I can count from one to one hundred in English."?',
          options: ['ability', 'permission', 'request', 'advice'],
          correctAnswer: 'ability',
          correctIndex: 0,
          explanation: 'Counting to 100 in English describes an ability.',
        ),
        TestQuestionItem(
          id: 'g_5_1_2',
          prompt: '2. In Unit 5A Activity 3 #1, what is the function of "can" in: "Can I go to the toilet, please?"?',
          options: ['ability', 'permission', 'request', 'command'],
          correctAnswer: 'permission',
          correctIndex: 1,
          explanation: '"Can I ...?" asks for permission.',
        ),
        TestQuestionItem(
          id: 'g_5_1_3',
          prompt: '3. In Unit 5A Activity 4B Example, what is the function of "can" in: "Can you speak more slowly, please?"?',
          options: ['ability', 'permission', 'request', 'obligation'],
          correctAnswer: 'request',
          correctIndex: 2,
          explanation: '"Can you speak more slowly, please?" is a polite request.',
        ),
        TestQuestionItem(
          id: 'g_5_1_4',
          prompt: '4. Complete Unit 5A Activity 4A (5–g): "Can your father cook?" — "Yes, he _______."',
          options: ['can', 'can\'t', 'is', 'does'],
          correctAnswer: 'can',
          correctIndex: 0,
          explanation: 'Positive short answer to "Can your father cook?" is "Yes, he can."',
        ),
        TestQuestionItem(
          id: 'g_5_1_5',
          prompt: '5. Complete Unit 5A Activity 6B Example: "You _______ wear shorts at the Royal Palace."',
          options: ['can', 'can\'t', 'are', 'does'],
          correctAnswer: 'can\'t',
          correctIndex: 1,
          explanation: '"You can\'t wear shorts at the Royal Palace."',
        ),
        TestQuestionItem(
          id: 'g_5_1_6',
          prompt: '6. Complete Unit 5B Activity 4 #1: "You _______ wear a hat inside a pagoda."',
          options: ['shouldn\'t', 'should', 'can', 'are'],
          correctAnswer: 'shouldn\'t',
          correctIndex: 0,
          explanation: 'Activity 4 #1: "You shouldn\'t wear a hat inside a pagoda."',
        ),
        TestQuestionItem(
          id: 'g_5_1_7',
          prompt: '7. Complete Unit 5B Activity 4 #3: "If you offer food to a monk, you _______ do so with both hands."',
          options: ['shouldn\'t', 'should', 'can\'t', 'mustn\'t'],
          correctAnswer: 'should',
          correctIndex: 1,
          explanation: 'Activity 4 #3: "If you offer food to a monk, you should do so with both hands."',
        ),
        TestQuestionItem(
          id: 'g_5_1_8',
          prompt: '8. According to the Unit 5B Activity 4 Rule Box, which subjects can we use with "should / shouldn\'t"?',
          options: [
            'Only I and you',
            'Only he and she',
            'All subjects: I, you, he, she, it, we, they',
            'Only we and they',
          ],
          correctAnswer: 'All subjects: I, you, he, she, it, we, they',
          correctIndex: 2,
          explanation: 'Activity 4 Rule Box: "We can use should / shouldn\'t with he / she / I / you / we / they."',
        ),
        TestQuestionItem(
          id: 'g_5_1_9',
          prompt: '9. Complete Unit 5B Activity 6 Example: "In Cambodia, you _______ shake hands with a monk."',
          options: ['shouldn\'t', 'should', 'does', 'has'],
          correctAnswer: 'shouldn\'t',
          correctIndex: 0,
          explanation: 'Activity 6 Example: "In Cambodia, you shouldn\'t shake hands with a monk."',
        ),
        TestQuestionItem(
          id: 'g_5_1_10',
          prompt: '10. Complete Unit 5B Activity 6 #6: "In Japan, you _______ take off your shoes before you enter a house."',
          options: ['shouldn\'t', 'can\'t', 'should', 'mustn\'t'],
          correctAnswer: 'should',
          correctIndex: 2,
          explanation: 'Activity 6 #6: "In Japan, you should take off your shoes before you enter a house."',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'v_5_1_1',
          prompt: '1. At Angkor Wat (Unit 5A), students can use their phones to make _______ and take pictures.',
          options: ['notes', 'shorts', 'dresses', 'lights'],
          correctAnswer: 'notes',
          correctIndex: 0,
          explanation: 'Unit 5A Activity 2B Example & Activity 3 #3: "You can make notes with your phones."',
        ),
        TestQuestionItem(
          id: 'v_5_1_2',
          prompt: '2. At Angkor Wat, Mrs. Sok tells the class they can\'t write anything on the _______.',
          options: ['buses', 'stones', 'phones', 'toilets'],
          correctAnswer: 'stones',
          correctIndex: 1,
          explanation: 'Unit 5A Activity 2B #3: "They can\'t write on the stones."',
        ),
        TestQuestionItem(
          id: 'v_5_1_3',
          prompt: '3. In Unit 5A Activity 4A #6, what does a green traffic light mean?',
          options: ['stop', 'turn around', 'go', 'park'],
          correctAnswer: 'go',
          correctIndex: 2,
          explanation: 'Activity 4A (6–e): "Yes, you can. It means \'go\'."',
        ),
        TestQuestionItem(
          id: 'v_5_1_4',
          prompt: '4. Complete Unit 5A Activity 4A #1: "Can you speak more _______, please? I can\'t understand you."',
          options: ['loudly', 'quickly', 'early', 'slowly'],
          correctAnswer: 'slowly',
          correctIndex: 3,
          explanation: 'Activity 4A #1: "Can you speak more slowly, please?"',
        ),
        TestQuestionItem(
          id: 'v_5_1_5',
          prompt: '5. On Panha and Tim\'s trip to Angkor Wat, what special facility does the bus have at the back?',
          options: ['a toilet', 'a temple', 'a uniform', 'a green light'],
          correctAnswer: 'a toilet',
          correctIndex: 0,
          explanation: 'Activity 2B #5: "The bus has a toilet."',
        ),
        TestQuestionItem(
          id: 'v_5_1_6',
          prompt: '6. In Unit 5B Activity 3A, what are the stone pictures on pagoda walls called?',
          options: ['jars', 'carvings', 'chopsticks', 'shoes'],
          correctAnswer: 'carvings',
          correctIndex: 1,
          explanation: 'Activity 3A picture d & reading: "...carvings on the walls that tell us how people lived a long time ago."',
        ),
        TestQuestionItem(
          id: 'v_5_1_7',
          prompt: '7. During Pchum Ben (Unit 5B), you should put some rice in the monks\' _______.',
          options: ['shoes', 'hats', 'jars', 'bills'],
          correctAnswer: 'jars',
          correctIndex: 2,
          explanation: 'Activity 3A picture b & reading: "You should put some rice in their jars."',
        ),
        TestQuestionItem(
          id: 'v_5_1_8',
          prompt: '8. Which two important Cambodian festivals are named in the "Pagodas in Cambodia" reading?',
          options: [
            'Khmer New Year and Pchum Ben',
            'Mother\'s Day and New Year\'s Eve',
            'Halloween and Thanksgiving',
            'Christmas and Easter',
          ],
          correctAnswer: 'Khmer New Year and Pchum Ben',
          correctIndex: 0,
          explanation: 'Page 29 Reading: "...important festivals such as Khmer New Year and Pchum Ben."',
        ),
        TestQuestionItem(
          id: 'v_5_1_9',
          prompt: '9. In Unit 5B Activity 6 #5, where should you leave your chopsticks after meals in Cambodia?',
          options: [
            'Inside the soup bowl',
            'Together on top of the bowl',
            'On the floor by the door',
            'Standing upright in the rice',
          ],
          correctAnswer: 'Together on top of the bowl',
          correctIndex: 1,
          explanation: 'Activity 6 #5: "In Cambodia, you should leave your chopsticks together on top of the bowl after meals."',
        ),
        TestQuestionItem(
          id: 'v_5_1_10',
          prompt: '10. In Unit 5B Activity 6 #1, which colour ink should you NOT use to write someone\'s name in Korea?',
          options: ['blue ink', 'black ink', 'red ink', 'green ink'],
          correctAnswer: 'red ink',
          correctIndex: 2,
          explanation: 'Activity 6 #1: "In Korea, you shouldn\'t write someone\'s name with red ink."',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'p_5_1_1',
          word: 'temple',
          phoneticHint: '2 syllables: TEM-ple',
          imagePaths: ['assets/starter_images/u5_angkor.jpg'],
        ),
        VocabWord(
          id: 'p_5_1_2',
          word: 'permission',
          phoneticHint: '3 syllables: per-MIS-sion',
          imagePaths: ['assets/starter_images/u5_can_requests.jpg'],
        ),
        VocabWord(
          id: 'p_5_1_3',
          word: 'request',
          phoneticHint: '2 syllables: re-QUEST',
          imagePaths: ['assets/starter_images/u5_can_requests.jpg'],
        ),
        VocabWord(
          id: 'p_5_1_4',
          word: 'pagoda',
          phoneticHint: '3 syllables: pa-GO-da',
          imagePaths: ['assets/starter_images/unit5b_cover.jpg'],
        ),
        VocabWord(
          id: 'p_5_1_5',
          word: 'chopsticks',
          phoneticHint: '2 syllables: CHOP-sticks',
          imagePaths: ['assets/starter_images/u5_world_customs.jpg'],
        ),
      ],
    ),

    // =========================================================================
    // UNIT 5 — TEST 2
    // =========================================================================
    UnitTestModel(
      id: 'test_unit_5_2',
      unitId: '5',
      title: 'Unit 5 — Test 2',
      description:
          'Extension test for Unit 5: Distinguishing ability, permission, and polite requests with "can" in new contexts, giving cultural advice with "should / shouldn\'t", and Unit 5 vocabulary in fresh scenarios.',
      accessCode: '5021',
      grammarQuestions: [
        TestQuestionItem(
          id: 'g_5_2_1',
          prompt: '1. In which sentence does "can" express a POLITE REQUEST (asking someone to do something for you)?',
          options: [
            'My grandmother can weave traditional silk scarves.',
            'Can you hold the door open while I carry these trays, please?',
            'You can leave your sandals on the rack outside the hall.',
            'Can I sit at this table near the window?',
          ],
          correctAnswer: 'Can you hold the door open while I carry these trays, please?',
          correctIndex: 1,
          explanation:
              '"Can you hold ..., please?" asks another person to help you (a polite request).',
        ),
        TestQuestionItem(
          id: 'g_5_2_2',
          prompt: '2. In which sentence does "can" express PERMISSION (what the rules allow)?',
          options: [
            'Can your little brother ride a bicycle without training wheels?',
            'Can you pass me the salt and pepper, please?',
            'Visitors can take photographs in the outer gardens, but not inside the shrine.',
            'Nary can swim across the fifty-metre pool in one minute.',
          ],
          correctAnswer: 'Visitors can take photographs in the outer gardens, but not inside the shrine.',
          correctIndex: 2,
          explanation:
              'Here "can" explains what visitors are allowed to do according to the site rules.',
        ),
        TestQuestionItem(
          id: 'g_5_2_3',
          prompt: '3. Choose the sentence that is 100% grammatically CORRECT:',
          options: [
            'Foreign visitors should to dress modestly when entering a pagoda.',
            'Foreign visitors should dresses modestly when entering a pagoda.',
            'Foreign visitors should dress modestly when entering a pagoda.',
            'Foreign visitors should dressing modestly when entering a pagoda.',
          ],
          correctAnswer: 'Foreign visitors should dress modestly when entering a pagoda.',
          correctIndex: 2,
          explanation:
              '"should" is followed directly by the base verb ("dress") without "to", "-es", or "-ing".',
        ),
        TestQuestionItem(
          id: 'g_5_2_4',
          prompt: '4. "Can Bora\'s sister speak Japanese?" — "No, she _______, but she _______ read a little Korean."',
          options: [
            'can\'t / can',
            'doesn\'t / can',
            'can\'t / cans',
            'isn\'t / can',
          ],
          correctAnswer: 'can\'t / can',
          correctIndex: 0,
          explanation:
              'Short answers and ability clauses with "can" use "can\'t" and "can" (never "cans").',
        ),
        TestQuestionItem(
          id: 'g_5_2_5',
          prompt: '5. When you are invited to a formal family dinner, what _______ you bring for the host?',
          options: [
            'you should',
            'should you',
            'do you should',
            'should you to',
          ],
          correctAnswer: 'should you',
          correctIndex: 1,
          explanation:
              'Question word order with modals: Wh-word + should + subject + base verb ("what should you bring?").',
        ),
        TestQuestionItem(
          id: 'g_5_2_6',
          prompt: '6. You _______ step over people who are sitting on the floor in Cambodia; instead, you _______ walk around them politely.',
          options: [
            'should / shouldn\'t',
            'can / can\'t',
            'shouldn\'t / should',
            'shouldn\'t / shouldn\'t',
          ],
          correctAnswer: 'shouldn\'t / should',
          correctIndex: 2,
          explanation:
              'Stepping over seated people is impolite ("shouldn\'t"), whereas walking around them is polite ("should").',
        ),
        TestQuestionItem(
          id: 'g_5_2_7',
          prompt: '7. "Can we climb to the top tower of this temple today?" — "No, you _______. It is closed for repairs."',
          options: [
            'shouldn\'t to',
            'don\'t',
            'aren\'t',
            'can\'t',
          ],
          correctAnswer: 'can\'t',
          correctIndex: 3,
          explanation:
              'A permission question starting with "Can we...?" takes the short answer "No, you can\'t."',
        ),
        TestQuestionItem(
          id: 'g_5_2_8',
          prompt: '8. Spot and fix the grammar error: "He doesn\'t can remember the name of the street where the museum is."',
          options: [
            'Change "doesn\'t can" to "can\'t"',
            'Change "remember" to "remembers"',
            'Change "doesn\'t can" to "not can"',
            'Change "doesn\'t can" to "don\'t can"',
          ],
          correctAnswer: 'Change "doesn\'t can" to "can\'t"',
          correctIndex: 0,
          explanation:
              'Modal "can" forms its negative directly as "cannot / can\'t", never with "doesn\'t".',
        ),
        TestQuestionItem(
          id: 'g_5_2_9',
          prompt: '9. Complete the polite request: "Excuse me, _______ explain what this stone carving means?"',
          options: [
            'you can',
            'can you',
            'should you to',
            'do you can',
          ],
          correctAnswer: 'can you',
          correctIndex: 1,
          explanation:
              'Polite requests with "can" use inverted question order: "Can + you + base verb...?"',
        ),
        TestQuestionItem(
          id: 'g_5_2_10',
          prompt: '10. At a library or a pagoda, people are concentrating or praying, so you _______ keep your voice low and you _______ laugh loudly.',
          options: [
            'shouldn\'t / should',
            'can\'t / can',
            'should / shouldn\'t',
            'should to / shouldn\'t',
          ],
          correctAnswer: 'should / shouldn\'t',
          correctIndex: 2,
          explanation:
              'Use "should" for positive advice (keep your voice low) and "shouldn\'t" for negative advice (don\'t laugh loudly).',
        ),
      ],
      vocabularyQuestions: [
        TestQuestionItem(
          id: 'v_5_2_1',
          prompt: '1. The ancient sandstone walls of Angkor Wat are covered with detailed _______ that show historical battles and daily life.',
          options: ['chopsticks', 'carvings', 'bills', 'uniforms'],
          correctAnswer: 'carvings',
          correctIndex: 1,
          explanation:
              '"carvings" (Unit 5B) are pictures or patterns cut into stone or wood.',
        ),
        TestQuestionItem(
          id: 'v_5_2_2',
          prompt: '2. In Cambodia, when you give a present or hand a cup of tea to an older person, it is polite to use _______.',
          options: ['red ink', 'shorts', 'both hands', 'green light'],
          correctAnswer: 'both hands',
          correctIndex: 2,
          explanation:
              'Offering items with "both hands" (Unit 5B) is a traditional sign of respect.',
        ),
        TestQuestionItem(
          id: 'v_5_2_3',
          prompt: '3. In formal German workplaces, colleagues usually address Mr. Schmidt or Ms. Weber by their title and _______.',
          options: ['family name', 'newborn baby', 'soup', 'jar'],
          correctAnswer: 'family name',
          correctIndex: 0,
          explanation:
              'Your "family name" (Unit 5B) is your surname shared with your family.',
        ),
        TestQuestionItem(
          id: 'v_5_2_4',
          prompt: '4. At the end of the birthday dinner in Manila, the person who invited everyone asked the waiter for the _______ and paid for the meal.',
          options: ['carving', 'temple', 'chopsticks', 'bill'],
          correctAnswer: 'bill',
          correctIndex: 3,
          explanation:
              'The "bill" (Unit 5B) is the paper showing how much money you owe at a restaurant.',
        ),
        TestQuestionItem(
          id: 'v_5_2_5',
          prompt: '5. When our neighbours came home from the hospital with their _______, we visited quietly and brought baby clothes.',
          options: ['monk', 'newborn baby', 'green light', 'palace'],
          correctAnswer: 'newborn baby',
          correctIndex: 1,
          explanation:
              'A "newborn baby" (Unit 5B) is a baby that was born very recently.',
        ),
        TestQuestionItem(
          id: 'v_5_2_6',
          prompt: '6. Over two hundred guests dressed in silk outfits attended my cousin\'s traditional _______ reception on Saturday.',
          options: ['toilet', 'soup', 'wedding', 'jar'],
          correctAnswer: 'wedding',
          correctIndex: 2,
          explanation:
              'A "wedding" (Unit 5B) is a marriage ceremony and celebration.',
        ),
        TestQuestionItem(
          id: 'v_5_2_7',
          prompt: '7. Wait at the edge of the pavement until the cars stop, and then _______ the street carefully at the zebra stripes.',
          options: ['cross', 'climb', 'pray', 'cook'],
          correctAnswer: 'cross',
          correctIndex: 0,
          explanation:
              '"cross" (Unit 5A) means to walk from one side of a road to the other.',
        ),
        TestQuestionItem(
          id: 'v_5_2_8',
          prompt: '8. I recognised my primary school classmate\'s face immediately, but I couldn\'t _______ his first name.',
          options: ['touch', 'climb', 'shake', 'remember'],
          correctAnswer: 'remember',
          correctIndex: 3,
          explanation:
              '"remember" (Unit 5A) means to keep or bring a fact back into your mind.',
        ),
        TestQuestionItem(
          id: 'v_5_2_9',
          prompt: '9. The wooden steps up to the central tower are very steep, so visitors must hold the rail when they _______.',
          options: ['pray', 'climb', 'cook', 'write'],
          correctAnswer: 'climb',
          correctIndex: 1,
          explanation:
              '"climb" (Unit 5A) means to go up steep steps or a slope.',
        ),
        TestQuestionItem(
          id: 'v_5_2_10',
          prompt: '10. Inside the quiet pagoda hall, several elderly villagers were kneeling on mats to _______ and light incense.',
          options: ['drive', 'count', 'pray', 'wear'],
          correctAnswer: 'pray',
          correctIndex: 2,
          explanation:
              '"pray" (Unit 5B) means to speak or offer quiet devotion in a temple or pagoda.',
        ),
      ],
      pronunciationWords: [
        VocabWord(
          id: 'p_5_2_1',
          word: 'carvings',
          phoneticHint: '2 syllables: CARV-ings',
          imagePaths: ['assets/starter_images/u5_pagoda.jpg'],
        ),
        VocabWord(
          id: 'p_5_2_2',
          word: 'ability',
          phoneticHint: '4 syllables: a-BIL-i-ty',
          imagePaths: ['assets/starter_images/u5_can_requests.jpg'],
        ),
        VocabWord(
          id: 'p_5_2_3',
          word: 'wedding',
          phoneticHint: '2 syllables: WED-ding',
          imagePaths: ['assets/starter_images/u5_world_customs.jpg'],
        ),
        VocabWord(
          id: 'p_5_2_4',
          word: 'palace',
          phoneticHint: '2 syllables: PAL-ace',
          imagePaths: ['assets/starter_images/unit5a_cover.jpg'],
        ),
        VocabWord(
          id: 'p_5_2_5',
          word: 'customs',
          phoneticHint: '',
          imagePaths: ['assets/starter_images/u5_world_customs.jpg'],
        ),
      ],
    ),
  ],
);
