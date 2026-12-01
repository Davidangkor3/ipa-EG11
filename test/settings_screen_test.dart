import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vocab_teacher_app/book_content_seed.dart';
import 'package:vocab_teacher_app/main.dart'
    show VoiceRecognitionMode, buildSmoothPageRoute;
import 'package:vocab_teacher_app/screens/appearance_settings_screen.dart';
import 'package:vocab_teacher_app/screens/settings_screen.dart';
import 'package:vocab_teacher_app/screens/student_profile_screen.dart';
import 'package:vocab_teacher_app/widgets/liquid_glass_ui.dart';
import 'package:vocab_teacher_app/screens/unit_games_screens.dart'
    show ReadAlongPassageGameScreen, ReadAlongPassageGameScreenState;

void main() {
  testWidgets('SettingsScreen opens as full-page Scaffold route and updates settings live', (tester) async {
    bool haptics = true;
    bool transitions = true;
    bool notificationVoice = true;
    VoiceRecognitionMode voiceMode = VoiceRecognitionMode.combined;
    String fontStyle = 'Default';
    int bgColorIndex = 0;
    String customWallpaper = '';
    int syncCalls = 0;

    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context).push(
                    buildSmoothPageRoute(
                      SettingsScreen(
                        isStudentOnlyDevice: true,
                        currentStudentName: 'Dara',
                        linkedGoogleAccount: 'dara@gmail.com',
                        profileAvatar: const CircleAvatar(child: Text('D')),
                        teacherModePassword: '123',
                        isSyncing: false,
                        syncStatus: 'Last synced just now',
                        hapticsEnabled: haptics,
                        screenTransitionsEnabled: transitions,
                        notificationVoiceEnabled: notificationVoice,
                        voiceMode: voiceMode,
                        uiFontStyle: fontStyle,
                        bgColorIndex: bgColorIndex,
                        customBgImagePath: customWallpaper,
                        aboutPhotoPath: 'assets/creator_photo.jpg',
                        onSwitchStudentProfile: () {},
                        onLinkGmailProfile: () {},
                        onStudentNameChanged: (_) {},
                        onSyncNow: () async {
                          syncCalls++;
                          return 'Synced #$syncCalls';
                        },
                        onOpenLeaderboard: () {},
                        onTeacherPasswordChanged: (_) {},
                        onSaveAndSyncTeacherPassword: (_) async {},
                        onHapticsChanged: (val) => haptics = val,
                        onScreenTransitionsChanged: (val) => transitions = val,
                        onNotificationVoiceChanged: (val) =>
                            notificationVoice = val,
                        onVoiceModeChanged: (val) => voiceMode = val,
                        onFontStyleChanged: (val) => fontStyle = val,
                        onBgColorChanged: (val) {
                          bgColorIndex = val;
                          customWallpaper = '';
                        },
                        onPickCustomWallpaper: () async => null,
                        onClearCustomWallpaper: () => customWallpaper = '',
                        onViewAboutDetails: () {},
                      ),
                    ),
                  );
                },
                child: const Text('Open Settings'),
              ),
            ),
          ),
        ),
      ),
    );

    // Navigate to SettingsScreen
    await tester.tap(find.text('Open Settings'));
    await tester.pumpAndSettle();

    expect(find.byType(SettingsScreen), findsOneWidget);
    expect(find.widgetWithText(AppBar, 'Settings'), findsOneWidget);

    final listScrollable = find.byType(Scrollable).first;

    // Verify clean label-only sections & items (no descriptions; student-only hides Teacher Security)
    expect(find.text('Account & Profiles'), findsOneWidget);
    expect(find.text('Switch Student Profile'), findsOneWidget);
    expect(find.text('Student Profile'), findsOneWidget);
    expect(find.text('Sync & Rankings'), findsOneWidget);
    expect(find.text('Teacher Security'), findsNothing);
    expect(find.text('Last synced just now'), findsNothing);
    expect(
      find.textContaining('Create a brand-new student profile'),
      findsNothing,
    );

    // Every ListTile and SwitchListTile on SettingsScreen must omit subtitle descriptions
    for (final tile in tester.widgetList<ListTile>(find.byType(ListTile))) {
      expect(tile.subtitle, isNull);
    }
    for (final switchTile
        in tester.widgetList<SwitchListTile>(find.byType(SwitchListTile))) {
      expect(switchTile.subtitle, isNull);
    }

    await tester.scrollUntilVisible(
      find.text('Experience & Voice'),
      200,
      scrollable: listScrollable,
    );
    expect(find.text('Experience & Voice'), findsOneWidget);

    // Toggle Haptic Vibration Feedback
    final hapticTile = find.widgetWithText(
      SwitchListTile,
      'Haptic Vibration Feedback',
    );
    await tester.ensureVisible(hapticTile);
    await tester.tap(hapticTile);
    await tester.pumpAndSettle();
    expect(haptics, isFalse);

    // Toggle Screen Transitions
    final transitionTile = find.widgetWithText(
      SwitchListTile,
      'Screen Transitions',
    );
    await tester.ensureVisible(transitionTile);
    await tester.tap(transitionTile);
    await tester.pumpAndSettle();
    expect(transitions, isFalse);

    // Toggle Read Notifications Aloud
    final notifVoiceTile = find.widgetWithText(
      SwitchListTile,
      'Read Notifications Aloud',
    );
    await tester.scrollUntilVisible(
      notifVoiceTile,
      150,
      scrollable: listScrollable,
    );
    await tester.ensureVisible(notifVoiceTile);
    await tester.pumpAndSettle();
    await tester.tap(notifVoiceTile);
    await tester.pumpAndSettle();
    expect(notificationVoice, isFalse);
    expect(find.text('Voice Recognition Mode'), findsOneWidget);

    // Trigger Sync Now and verify callback invocation
    final syncButton = find.text('Sync Now');
    await tester.scrollUntilVisible(
      syncButton,
      -200,
      scrollable: listScrollable,
    );
    await tester.ensureVisible(syncButton);
    await tester.pumpAndSettle();
    await tester.tap(syncButton);
    await tester.pumpAndSettle();
    expect(syncCalls, 1);

    // Inline Theme/Font/Background controls are moved off SettingsScreen to AppearanceSettingsScreen
    expect(find.byKey(const ValueKey('bg_swatch_1')), findsNothing);
    expect(find.byKey(ValueKey('font_$fontStyle')), findsNothing);

    // Scroll to Appearance & UI tile and push dedicated AppearanceSettingsScreen
    final appearanceTile = find.byKey(const ValueKey('settings_appearance_tile'));
    await tester.scrollUntilVisible(
      appearanceTile,
      300,
      scrollable: listScrollable,
    );
    await tester.ensureVisible(appearanceTile);
    await tester.pumpAndSettle();
    expect(find.text('Appearance & UI'), findsOneWidget);
    await tester.tap(appearanceTile);
    await tester.pumpAndSettle();

    expect(find.byType(AppearanceSettingsScreen), findsOneWidget);
    expect(find.widgetWithText(AppBar, 'Appearance & UI'), findsOneWidget);

    final appearanceScrollable = find.byType(Scrollable).first;
    final fontDropdown = find.byKey(ValueKey('font_$fontStyle'));
    await tester.scrollUntilVisible(
      fontDropdown,
      200,
      scrollable: appearanceScrollable,
    );
    await tester.ensureVisible(fontDropdown);
    await tester.pumpAndSettle();
    await tester.tap(fontDropdown);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Serif').last);
    await tester.pumpAndSettle();
    expect(fontStyle, 'Serif');

    final swatch1 = find.byKey(const ValueKey('bg_swatch_1'));
    await tester.scrollUntilVisible(
      swatch1,
      200,
      scrollable: appearanceScrollable,
    );
    await tester.ensureVisible(swatch1);
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('bg_swatch_15')), findsOneWidget);
    await tester.tap(swatch1);
    await tester.pumpAndSettle();
    expect(bgColorIndex, 1);

    final insertPicBtn = find.text('Insert Picture as Background');
    await tester.scrollUntilVisible(
      insertPicBtn,
      200,
      scrollable: appearanceScrollable,
    );
    expect(insertPicBtn, findsOneWidget);

    // Back from AppearanceSettingsScreen returns to SettingsScreen
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.byType(AppearanceSettingsScreen), findsNothing);
    expect(find.byType(SettingsScreen), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('About'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('About'), findsOneWidget);
    expect(find.text('About English Grade 11 & Creator'), findsNothing);

    // Back navigation returns to caller
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.byType(SettingsScreen), findsNothing);
    expect(find.text('Open Settings'), findsOneWidget);
  });

  testWidgets('SettingsScreen shows Teacher Security section when not student-only', (tester) async {
    String savedPass = 'initial';

    await tester.pumpWidget(
      MaterialApp(
        home: SettingsScreen(
          isStudentOnlyDevice: false,
          currentStudentName: 'Teacher',
          linkedGoogleAccount: 'teacher@gmail.com',
          profileAvatar: const CircleAvatar(child: Text('T')),
          teacherModePassword: savedPass,
          isSyncing: false,
          syncStatus: '',
          hapticsEnabled: true,
          screenTransitionsEnabled: true,
          voiceMode: VoiceRecognitionMode.combined,
          uiFontStyle: 'Default',
          bgColorIndex: 0,
          customBgImagePath: '',
          aboutPhotoPath: 'assets/creator_photo.jpg',
          onSwitchStudentProfile: () {},
          onLinkGmailProfile: () {},
          onStudentNameChanged: (_) {},
          onSyncNow: () async => 'OK',
          onOpenLeaderboard: () {},
          onTeacherPasswordChanged: (val) => savedPass = val,
          onSaveAndSyncTeacherPassword: (val) async => savedPass = val,
          onHapticsChanged: (_) {},
          onScreenTransitionsChanged: (_) {},
          onVoiceModeChanged: (_) {},
          onFontStyleChanged: (_) {},
          onBgColorChanged: (_) {},
          onPickCustomWallpaper: () async => null,
          onClearCustomWallpaper: () {},
          onViewAboutDetails: () {},
        ),
      ),
    );

    await tester.scrollUntilVisible(
      find.text('Teacher Security'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Teacher Security'), findsOneWidget);
    expect(find.text('Teacher Password'), findsOneWidget);

    await tester.enterText(
      find.widgetWithText(TextField, 'Teacher Password'),
      'teach99',
    );
    await tester.pump();
    expect(savedPass, 'teach99');
  });

  testWidgets('Unit 1A ReadAlongPassageGameScreen synchronizes word highlighting sequentially on Kosal and Lynn passages', (tester) async {
    final unit1APassages = BookContentSeed.seedReadAlongPassages()
        .where((p) => p.unitId == '1A')
        .toList();
    expect(unit1APassages.length, 2);

    final screenKey = GlobalKey<ReadAlongPassageGameScreenState>();

    await tester.pumpWidget(
      MaterialApp(
        home: ReadAlongPassageGameScreen(
          key: screenKey,
          unitId: '1A',
          passages: unit1APassages,
          studentName: 'Dara',
          voiceMode: VoiceRecognitionMode.combined,
          backgroundColor: Colors.white,
          isTeacherEditable: false,
          onCompleted: (_, __, ___, ____) {},
        ),
      ),
    );

    final state = screenKey.currentState!;
    expect(state.activeCursor, 0);
    expect(state.matchedCount, 0);

    // 1. Partial result with contraction "I'm" -> followed by STT revision expanding "I'm" to "I am" and "Kosal" to "coastal"
    state.debugSimulateRecognizedSpeech("Hi I'm", isFinal: false);
    await tester.pump();
    expect(state.activeCursor, 2); // pointing to "Kosal."

    state.debugSimulateRecognizedSpeech("High I am coastal", isFinal: false);
    await tester.pump();
    expect(state.activeCursor, 3); // pointing to "My" (never jumps to later "I")

    // 2. Continue cumulative utterance up to "but" and verify partial syllable flicker "i" does not skip "honestly,"
    state.debugSimulateRecognizedSpeech(
      "High I am coastal my favorite subject is math but",
      isFinal: true,
    );
    await tester.pump();
    expect(state.activeCursor, 9); // pointing to "honestly,"

    // Flicker "i" while starting to say "honestly" must NOT jump to word 10 ("I")
    state.debugSimulateRecognizedSpeech("i", isFinal: false);
    await tester.pump();
    expect(state.activeCursor, 9);

    // Now say "honestly I enjoy studying all subjects"
    state.debugSimulateRecognizedSpeech(
      "honestly I enjoy studying all subjects",
      isFinal: true,
    );
    await tester.pump();
    expect(state.activeCursor, 15); // pointing to "I" of "I like being in school."

    // 3. Finish the rest of Kosal's passage including homophones ("to" for "too", "team" for "Tim", "mom" for "mum")
    state.debugSimulateRecognizedSpeech(
      "I like being in school I also like playing football but my friend team is much better than me",
      isFinal: true,
    );
    await tester.pump();
    state.debugSimulateRecognizedSpeech(
      "I play chess with my sister whenever we are free I like cooking to",
      isFinal: true,
    );
    await tester.pump();
    state.debugSimulateRecognizedSpeech(
      "I often help my mom cook our dinner sometimes I prepare breakfast for the entire family",
      isFinal: true,
    );
    await tester.pump();

    expect(state.matchedCount, state.totalWordCount);
    expect(state.accuracyPercent, 100);
    expect(find.text('✓ Start-to-Finish Verified'), findsOneWidget);

    // 4. Switch to Lynn's passage and test contraction "name's" -> "name is" and "can't" -> "can"
    await tester.tap(find.text('Lynn'));
    await tester.pumpAndSettle();
    expect(state.activeCursor, 0);
    expect(state.matchedCount, 0);

    state.debugSimulateRecognizedSpeech("Hello my names", isFinal: false);
    await tester.pump();
    expect(state.activeCursor, 3); // pointing to "Lynn."

    state.debugSimulateRecognizedSpeech("Hello my name is lin", isFinal: true);
    await tester.pump();
    expect(state.activeCursor, 4); // pointing to "I"

    state.debugSimulateRecognizedSpeech(
      "I like going for a walk with my mom and dad my favorite food is grill squid",
      isFinal: true,
    );
    await tester.pump();
    state.debugSimulateRecognizedSpeech(
      "I love having it especially when we have a picnic or go swimming I like history",
      isFinal: true,
    );
    await tester.pump();
    state.debugSimulateRecognizedSpeech(
      "I enjoy learning about great people and passed events I like football and basketball but I can play either",
      isFinal: true,
    );
    await tester.pump();

    expect(state.matchedCount, state.totalWordCount);
    expect(state.accuracyPercent, 100);
    expect(find.text('✓ Start-to-Finish Verified'), findsOneWidget);
  });

  testWidgets(
      'Units 1B-35 ReadAlongPassageGameScreen selects male vs female voice accurately across all 121 passages',
      (tester) async {
    final allPassages = BookContentSeed.seedReadAlongPassages();
    expect(allPassages.length, 121);

    final byId = {for (final p in allPassages) p.id: p};
    final expectedGenders = <String, String>{
      // Male character & biography passages
      'read_1a_kosal': 'male',
      'read_1b_rajesh': 'male',
      'read_3b_birthday_advice': 'male',
      'read_5a_angkor': 'male',
      'read_6_email_1': 'male',
      'read_8b_beetle_1': 'male',
      'read_11b_somnang': 'male',
      'read_14b_checklist': 'male',
      'read_15b_conv1_2': 'male',
      'read_16a_two_truths': 'male',
      'read_16b_conversations': 'male',
      'read_17a_checklist_chat': 'male',
      'read_17b_rescue_call': 'male',
      'read_20_tim_story': 'male',
      'read_21a_voicemail': 'male',
      'read_21b_chenla_1': 'male',
      'read_22a_sihanouk_monineath': 'male',
      'read_24b_somnang_andy': 'male',
      'read_24b_kosal_andy_angkor': 'male',
      'read_27a_evening': 'male',
      'read_27b_tim_family': 'male',
      'read_29b_tim_internet': 'male',
      'read_31b_einstein_bio': 'male',
      'read_32_wright_brothers': 'male',
      'read_35_paul_pchum_ben': 'male',
      // Female character, female biography, & general/unspecified passages
      'read_1b_anna': 'female',
      'read_1b_lina': 'female',
      'read_2a_vicki_uk': 'female',
      'read_2b_kep_trip': 'female',
      'read_3a_tourist_ask': 'female',
      'read_4a_sarah_1': 'female',
      'read_9a_problems': 'female',
      'read_9a_feelings': 'female',
      'read_10a_battambang': 'female',
      'read_10b_flood': 'female',
      'read_14a_channy_mum': 'female',
      'read_17a_website': 'female',
      'read_17b_worried_call': 'female',
      'read_18_conversations': 'female',
      'read_22b_queen_elizabeth': 'female',
      'read_24a_cambodias_jewel': 'female',
      'read_24a_temple_of_smiles': 'female',
      'read_27b_sokha_kosal': 'female',
      'read_30b_ada_early': 'female',
      'read_31a_penicillin_part1': 'female',
      'read_31a_penicillin_part2': 'female',
      'read_32_liya_gym': 'female',
      'read_34_monarchy_dialogue': 'female',
    };

    final sampled = expectedGenders.keys.map((id) => byId[id]!).toList();
    final screenKey = GlobalKey<ReadAlongPassageGameScreenState>();

    await tester.pumpWidget(
      MaterialApp(
        home: ReadAlongPassageGameScreen(
          key: screenKey,
          unitId: '1B-35',
          passages: sampled,
          studentName: 'Dara',
          voiceMode: VoiceRecognitionMode.combined,
          backgroundColor: Colors.white,
          isTeacherEditable: false,
          onCompleted: (_, __, ___, ____) {},
        ),
      ),
    );

    final state = screenKey.currentState!;
    final chipWidgets =
        tester.widgetList<ChoiceChip>(find.byType(ChoiceChip)).toList();
    expect(chipWidgets.length, sampled.length);

    for (int i = 0; i < sampled.length; i++) {
      final p = sampled[i];
      if (i > 0) {
        final chipFinder = find.byType(ChoiceChip).at(i);
        await tester.ensureVisible(chipFinder);
        await tester.tap(chipFinder);
        await tester.pump();
      }
      expect(
        state.passageVoiceGender,
        expectedGenders[p.id],
        reason: 'Unexpected voice gender for ${p.id} (${p.characterName})',
      );
    }
  });

  testWidgets(
      'Units 1B-35 ReadAlongPassageGameScreen highlights words sequentially with phonetic/homophone name matching',
      (tester) async {
    final allPassages = BookContentSeed.seedReadAlongPassages();
    final byId = {for (final p in allPassages) p.id: p};

    final testPassages = [
      byId['read_1b_rajesh']!,
      byId['read_1b_anna']!,
      byId['read_1b_lina']!,
      byId['read_2a_vicki_uk']!,
      byId['read_2b_kep_trip']!,
      byId['read_5a_angkor']!,
      byId['read_10a_battambang']!,
      byId['read_10b_flood']!,
      byId['read_11b_somnang']!,
      byId['read_14a_channy_mum']!,
      byId['read_17a_website']!,
      byId['read_18_conversations']!,
      byId['read_21a_voicemail']!,
      byId['read_21b_chenla_1']!,
      byId['read_22a_sihanouk_monineath']!,
      byId['read_24a_temple_of_smiles']!,
      byId['read_27b_sokha_kosal']!,
      byId['read_31a_penicillin_part2']!,
      byId['read_32_liya_gym']!,
      byId['read_32_wright_brothers']!,
      byId['read_35_paul_pchum_ben']!,
    ];

    final screenKey = GlobalKey<ReadAlongPassageGameScreenState>();

    await tester.pumpWidget(
      MaterialApp(
        home: ReadAlongPassageGameScreen(
          key: screenKey,
          unitId: '1B-35',
          passages: testPassages,
          studentName: 'Dara',
          voiceMode: VoiceRecognitionMode.combined,
          backgroundColor: Colors.white,
          isTeacherEditable: false,
          onCompleted: (_, __, ___, ____) {},
        ),
      ),
    );

    final state = screenKey.currentState!;

    Future<void> selectPassage(String id) async {
      final idx = testPassages.indexWhere((p) => p.id == id);
      expect(idx, greaterThanOrEqualTo(0), reason: 'Missing passage $id');
      final chipFinder = find.byType(ChoiceChip).at(idx);
      await tester.ensureVisible(chipFinder);
      await tester.tap(chipFinder);
      await tester.pump();
      expect(state.activeCursor, 0);
      expect(state.matchedCount, 0);
    }

    // 1. Unit 1B Rajesh: full sequential read-along with STT variant "rajes" and "mom" -> "mum"
    expect(state.passageVoiceGender, 'male');
    state.debugSimulateRecognizedSpeech(
      "Hi I am rajes I come from India on mothers day we usually give our mothers cards and flowers",
      isFinal: true,
    );
    await tester.pump();
    expect(state.activeCursor, 18);
    state.debugSimulateRecognizedSpeech(
      "Then we cook them a delicious meal my mom chooses the dish then my dad and I go to the market to buy the ingredients",
      isFinal: true,
    );
    await tester.pump();
    state.debugSimulateRecognizedSpeech(
      "Sometimes my little brother helps us cook too then after dinner we go to the cinema there is always a good movie to watch and my mom likes going to the cinema too",
      isFinal: true,
    );
    await tester.pump();
    expect(state.matchedCount, state.totalWordCount);
    expect(state.accuracyPercent, 100);
    expect(find.text('✓ Start-to-Finish Verified'), findsOneWidget);

    // 2. Unit 21A Roth & Funan: sequential highlighting with phonetic variants ("rot", "coastal", "funon")
    await selectPassage('read_21a_voicemail');
    expect(state.passageVoiceGender, 'male');
    state.debugSimulateRecognizedSpeech(
      "Hey coastal this is rot I learned about the kingdom of funon this morning and I am super excited to tell you",
      isFinal: false,
    );
    await tester.pump();
    expect(state.activeCursor, greaterThanOrEqualTo(20));

    // 3. Unit 21B Bhavavarman & Chenla
    await selectPassage('read_21b_chenla_1');
    expect(state.passageVoiceGender, 'male');
    state.debugSimulateRecognizedSpeech(
      "lin asked coastal to help her with her history homework about the kingdom of chenlah coastal explained that the greatest king of chenlah was bavavarman",
      isFinal: true,
    );
    await tester.pump();
    expect(state.activeCursor, greaterThanOrEqualTo(24));

    // 4. Unit 22A King Sihanouk & Queen Monineath
    await selectPassage('read_22a_sihanouk_monineath');
    expect(state.passageVoiceGender, 'male');
    state.debugSimulateRecognizedSpeech(
      "King sihanuk was admired by many Cambodians because he cared deeply about his people and was very talented",
      isFinal: true,
    );
    await tester.pump();
    expect(state.activeCursor, 18);

    // 5. Unit 24A Prasat Bayon (general guidebook -> female) & Angkor
    await selectPassage('read_24a_temple_of_smiles');
    expect(state.passageVoiceGender, 'female');
    state.debugSimulateRecognizedSpeech(
      "prasath bayong is famous for the large smiling stone faces",
      isFinal: true,
    );
    await tester.pump();
    expect(state.activeCursor, 10);

    // 6. Unit 31A Fleming & Florey
    await selectPassage('read_31a_penicillin_part2');
    expect(state.passageVoiceGender, 'female');
    state.debugSimulateRecognizedSpeech(
      "doctor flemming discovery remained unnoticed until ten years later in 1938 a german scientist named doctor chain read doctor flemming paper about his discovery of penicilin and became impressed",
      isFinal: true,
    );
    await tester.pump();
    state.debugSimulateRecognizedSpeech(
      "doctor chain who was working at oxford university thought the idea was brilliant he shared the news with his australian friend named doctor flori",
      isFinal: true,
    );
    await tester.pump();
    expect(state.activeCursor, greaterThanOrEqualTo(50));

    // 7. Unit 32 Wright Brothers & Otto Lilienthal
    await selectPassage('read_32_wright_brothers');
    expect(state.passageVoiceGender, 'male');
    state.debugSimulateRecognizedSpeech(
      "After learning of the glider flight from auto lillienthal who was a German engineer the right brothers were inspired to design and fly the first aircraft",
      isFinal: true,
    );
    await tester.pump();
    expect(state.activeCursor, 26);

    // 8. Unit 35 Paul & Pchum Ben (full passage sequential verification)
    await selectPassage('read_35_paul_pchum_ben');
    expect(state.passageVoiceGender, 'male');
    state.debugSimulateRecognizedSpeech(
      "My name is pall I am from England and I have some friends in Cambodia through school projects",
      isFinal: true,
    );
    await tester.pump();
    state.debugSimulateRecognizedSpeech(
      "Last September my school arranged some exchange programs and I got the chance to visit Cambodia",
      isFinal: true,
    );
    await tester.pump();
    state.debugSimulateRecognizedSpeech(
      "I usually feel nervous every time I travel without my parents but I only felt excited for my trip to Cambodia",
      isFinal: true,
    );
    await tester.pump();
    state.debugSimulateRecognizedSpeech(
      "I stayed with a Cambodian host family during my trip their son piset was with me everywhere I went and he gave me useful advice about Cambodian customs",
      isFinal: true,
    );
    await tester.pump();
    state.debugSimulateRecognizedSpeech(
      "In Cambodia chum ben is a national celebration when families go to pagodas so my host family took me to a pagoda with them twice",
      isFinal: true,
    );
    await tester.pump();
    state.debugSimulateRecognizedSpeech(
      "piset told me to wear appropriate clothes and not to wear a hat I really had a great time and learned many things about Cambodia",
      isFinal: true,
    );
    await tester.pump();
    expect(state.matchedCount, state.totalWordCount);
    expect(state.accuracyPercent, 100);
    expect(find.text('✓ Start-to-Finish Verified'), findsOneWidget);

    // 9. Spot-check remaining names & Cambodian place terms from Units 1B-32
    await selectPassage('read_1b_anna');
    state.debugSimulateRecognizedSpeech("Hi I am ana from the UK", isFinal: true);
    await tester.pump();
    expect(state.activeCursor, 6);

    await selectPassage('read_1b_lina');
    state.debugSimulateRecognizedSpeech("Hello I am lena from Mexico", isFinal: true);
    await tester.pump();
    expect(state.activeCursor, 5);

    await selectPassage('read_2a_vicki_uk');
    state.debugSimulateRecognizedSpeech("Last August we had a long family holiday", isFinal: true);
    await tester.pump();
    expect(state.activeCursor, 8);

    await selectPassage('read_2b_kep_trip');
    state.debugSimulateRecognizedSpeech(
      "Last weekend we did not want to stay at home so our parents took us to kepp",
      isFinal: true,
    );
    await tester.pump();
    expect(state.activeCursor, 16);

    await selectPassage('read_5a_angkor');
    state.debugSimulateRecognizedSpeech(
      "team is excited about going to ankor what with the whole class while panya thinks it will be boring at first",
      isFinal: true,
    );
    await tester.pump();
    expect(state.activeCursor, 21);

    await selectPassage('read_10a_battambang');
    state.debugSimulateRecognizedSpeech(
      "chani told her mum that she looked worried leakhena said that she was worried about chani family in batambang",
      isFinal: true,
    );
    await tester.pump();
    expect(state.activeCursor, 19);

    await selectPassage('read_10b_flood');
    state.debugSimulateRecognizedSpeech(
      "For over five days the flooding in kampongchhnang has not stopped",
      isFinal: true,
    );
    await tester.pump();
    expect(state.activeCursor, 11);

    await selectPassage('read_11b_somnang');
    state.debugSimulateRecognizedSpeech(
      "Do not panic do not stay in the building",
      isFinal: true,
    );
    await tester.pump();
    expect(state.activeCursor, 7);

    await selectPassage('read_17a_website');
    state.debugSimulateRecognizedSpeech(
      "At mondolkiri hike org we want you to enjoy hiking safely in the forests around mondolkiri",
      isFinal: true,
    );
    await tester.pump();
    expect(state.activeCursor, greaterThanOrEqualTo(12));

    await selectPassage('read_18_conversations');
    state.debugSimulateRecognizedSpeech(
      "pisay asks chani have you told teary about our trip yet",
      isFinal: true,
    );
    await tester.pump();
    expect(state.activeCursor, 11);

    await selectPassage('read_27b_sokha_kosal');
    expect(state.passageVoiceGender, 'female');
    state.debugSimulateRecognizedSpeech(
      "soka says she is sick of her chores on Sunday",
      isFinal: true,
    );
    await tester.pump();
    expect(state.activeCursor, 10);

    await selectPassage('read_32_liya_gym');
    expect(state.passageVoiceGender, 'female');
    state.debugSimulateRecognizedSpeech(
      "Hi I am lia and I am a trainer at ABC gym",
      isFinal: true,
    );
    await tester.pump();
    expect(state.activeCursor, 10);
  });

  testWidgets(
      'Tapping Student Profile in Settings opens dedicated StudentProfileScreen and only commits on Save',
      (tester) async {
    String committedName = 'Dara';
    String committedClass = '11A';
    String committedDob = '01/02/2009';
    String committedAvatar = '🦁';
    int saveCalls = 0;

    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (rootCtx) => SettingsScreen(
            isStudentOnlyDevice: true,
            currentStudentName: committedName,
            linkedGoogleAccount: 'dara@gmail.com',
            profileAvatar: CircleAvatar(child: Text(committedAvatar)),
            teacherModePassword: '123',
            isSyncing: false,
            syncStatus: 'Synced',
            hapticsEnabled: true,
            screenTransitionsEnabled: true,
            voiceMode: VoiceRecognitionMode.combined,
            uiFontStyle: 'Default',
            bgColorIndex: 0,
            customBgImagePath: '',
            aboutPhotoPath: 'assets/creator_photo.jpg',
            onSwitchStudentProfile: () {},
            onLinkGmailProfile: () {},
            onOpenStudentProfileScreen: (settingsCtx) {
              return Navigator.of(settingsCtx).push<StudentProfileScreenSummary>(
                buildSmoothPageRoute(
                  StudentProfileScreen(
                    isStudentOnlyDevice: true,
                    teacherSignedIn: false,
                    hasProfilesToDelete: false,
                    initialName: committedName,
                    initialClass: committedClass,
                    initialDob: committedDob,
                    joinedAtLabel: '2026-11-15',
                    initialLinkedGoogleAccount: 'dara@gmail.com',
                    initialAvatarEmoji: committedAvatar,
                    initialPhotoPath: '',
                    initialAvatarBase64: '',
                    initialGmailPhotoUrl: '',
                    rankLabel: '#1',
                    totalPoints: 120,
                    totalStars: 8,
                    streakDays: 3,
                    lessonsCompleted: 5,
                    backgroundColor: Colors.white,
                    customBgImagePath: '',
                    avatarBuilder: ({
                      double radius = 32,
                      String? avatarEmojiOverride,
                      String? photoPathOverride,
                      String? avatarBase64Override,
                      String? gmailPhotoUrlOverride,
                    }) =>
                        CircleAvatar(
                      radius: radius,
                      child: Text(avatarEmojiOverride ?? committedAvatar),
                    ),
                    characterDropdownBuilder: ({
                      required String currentEmoji,
                      required bool hasCustomPhoto,
                      required String labelText,
                      required ValueChanged<String> onChanged,
                    }) =>
                        Text('Avatar: $currentEmoji'),
                    onSaveProfile: ({
                      required String name,
                      required String studentClass,
                      required String dob,
                      required String avatarEmoji,
                      required String photoPath,
                      required String avatarBase64,
                      required String gmailPhotoUrl,
                      required bool avatarDirty,
                    }) async {
                      saveCalls++;
                      committedName = name;
                      committedClass = studentClass;
                      committedDob = dob;
                      if (avatarDirty) committedAvatar = avatarEmoji;
                      return StudentProfileSaveResult(
                        saved: true,
                        studentName: committedName,
                        studentClass: committedClass,
                        studentDob: committedDob,
                        avatarEmoji: committedAvatar,
                        photoPath: '',
                        avatarBase64: '',
                        gmailPhotoUrl: '',
                      );
                    },
                    onDeleteMyProfile: (_) async => true,
                  ),
                ),
              );
            },
            onStudentNameChanged: (_) {},
            onSyncNow: () async => 'OK',
            onOpenLeaderboard: () {},
            onTeacherPasswordChanged: (_) {},
            onSaveAndSyncTeacherPassword: (_) async {},
            onHapticsChanged: (_) {},
            onScreenTransitionsChanged: (_) {},
            onVoiceModeChanged: (_) {},
            onFontStyleChanged: (_) {},
            onBgColorChanged: (_) {},
            onPickCustomWallpaper: () async => null,
            onClearCustomWallpaper: () {},
            onViewAboutDetails: () {},
          ),
        ),
      ),
    );

    // 1. Tap Student Profile in Settings -> opens dedicated StudentProfileScreen (not an AlertDialog)
    await tester.tap(find.text('Student Profile'));
    await tester.pumpAndSettle();

    expect(find.byType(AlertDialog), findsNothing);
    expect(find.byType(StudentProfileScreen), findsOneWidget);
    expect(find.widgetWithText(AppBar, 'Student Profile'), findsOneWidget);

    // Opened from Settings in student-only mode -> keeps Google Account & Cloud Sync
    // while hiding all Delete actions on APK.
    final profileScroll = find.byType(Scrollable).first;
    await tester.scrollUntilVisible(
      find.text('Google Account & Cloud Sync'),
      250,
      scrollable: profileScroll,
    );
    expect(find.text('Google Account & Cloud Sync'), findsOneWidget);
    expect(find.text('Delete My Profile'), findsNothing);
    expect(find.text('Delete All Accounts'), findsNothing);
    await tester.scrollUntilVisible(
      find.widgetWithText(
        TextField,
        'Student Name (Shown on Rankings & Top Bar)',
      ),
      -250,
      scrollable: profileScroll,
    );

    // 2. Edit name as draft and go Back without tapping Save -> discards draft
    final nameField = find.widgetWithText(
      TextField,
      'Student Name (Shown on Rankings & Top Bar)',
    );
    await tester.enterText(nameField, 'Unsaved Name');
    await tester.pump();
    await tester.tap(find.byTooltip('Discard & Back'));
    await tester.pumpAndSettle();

    expect(saveCalls, 0);
    expect(committedName, 'Dara');
    expect(find.byType(SettingsScreen), findsOneWidget);

    // 3. Re-open dedicated Student Profile screen, edit Class & Name, tap Save Student Profile
    await tester.tap(find.text('Student Profile'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.widgetWithText(
        TextField,
        'Student Name (Shown on Rankings & Top Bar)',
      ),
      'Sokha',
    );
    await tester.enterText(
      find.widgetWithText(TextField, 'Class (e.g. 11A (2026))'),
      '11B',
    );
    await tester.pump();

    final saveBtn = find.text('Save Student Profile');
    await tester.ensureVisible(saveBtn);
    await tester.tap(saveBtn);
    await tester.pumpAndSettle();

    expect(saveCalls, 1);
    expect(committedName, 'Sokha');
    expect(committedClass, '11B');

    // Back returns to Settings showing updated student name in Settings list
    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Sokha'), findsWidgets);
  });

  testWidgets(
      'StudentProfileScreen hides Google Account & Cloud Sync and Delete My Profile when showAccountSyncAndDangerActions is false',
      (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: StudentProfileScreen(
          isStudentOnlyDevice: true,
          teacherSignedIn: false,
          hasProfilesToDelete: true,
          showAccountSyncAndDangerActions: false,
          initialName: 'Dara',
          initialClass: '11A',
          initialDob: '01/02/2009',
          joinedAtLabel: '2026-11-15',
          initialLinkedGoogleAccount: 'dara@gmail.com',
          initialAvatarEmoji: '🦁',
          initialPhotoPath: '',
          initialAvatarBase64: '',
          initialGmailPhotoUrl: '',
          rankLabel: '#1',
          totalPoints: 120,
          totalStars: 8,
          streakDays: 3,
          lessonsCompleted: 5,
          backgroundColor: Colors.white,
          customBgImagePath: '',
          avatarBuilder: ({
            double radius = 32,
            String? avatarEmojiOverride,
            String? photoPathOverride,
            String? avatarBase64Override,
            String? gmailPhotoUrlOverride,
          }) =>
              CircleAvatar(
            radius: radius,
            child: Text(avatarEmojiOverride ?? '🦁'),
          ),
          characterDropdownBuilder: ({
            required String currentEmoji,
            required bool hasCustomPhoto,
            required String labelText,
            required ValueChanged<String> onChanged,
          }) =>
              Text('Avatar: $currentEmoji'),
          onSaveProfile: ({
            required String name,
            required String studentClass,
            required String dob,
            required String avatarEmoji,
            required String photoPath,
            required String avatarBase64,
            required String gmailPhotoUrl,
            required bool avatarDirty,
          }) async =>
              StudentProfileSaveResult(
            saved: true,
            studentName: name,
            studentClass: studentClass,
            studentDob: dob,
            avatarEmoji: avatarEmoji,
            photoPath: photoPath,
            avatarBase64: avatarBase64,
            gmailPhotoUrl: gmailPhotoUrl,
          ),
          onDeleteMyProfile: (_) async => true,
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Profile Details'), findsOneWidget);
    expect(find.text('Save Student Profile'), findsOneWidget);
    expect(find.text('Google Account & Cloud Sync'), findsNothing);
    expect(find.text('Delete My Profile'), findsNothing);
    expect(find.text('Delete All Accounts'), findsNothing);
  });

  testWidgets(
      'Tapping Appearance & UI opens AppearanceSettingsScreen and switches directly between Glass UI, Classic, and Khmer Style with zero descriptions',
      (tester) async {
    appVisualThemeNotifier.value = AppVisualTheme.liquidGlass;
    addTearDown(
        () => appVisualThemeNotifier.value = AppVisualTheme.liquidGlass);
    AppVisualTheme currentTheme = AppVisualTheme.liquidGlass;
    String currentFont = 'Default';
    int currentBg = 0;
    int pickWallpaperCalls = 0;

    await tester.pumpWidget(
      MaterialApp(
        home: SettingsScreen(
          isStudentOnlyDevice: true,
          currentStudentName: 'Dara',
          linkedGoogleAccount: 'Not signed in',
          profileAvatar: const CircleAvatar(child: Text('D')),
          teacherModePassword: '123',
          isSyncing: false,
          syncStatus: 'Synced',
          hapticsEnabled: true,
          screenTransitionsEnabled: true,
          voiceMode: VoiceRecognitionMode.combined,
          uiFontStyle: currentFont,
          uiTheme: currentTheme,
          bgColorIndex: currentBg,
          customBgImagePath: '',
          aboutPhotoPath: 'assets/creator_photo.jpg',
          onSwitchStudentProfile: () {},
          onLinkGmailProfile: () {},
          onStudentNameChanged: (_) {},
          onSyncNow: () async => 'OK',
          onOpenLeaderboard: () {},
          onTeacherPasswordChanged: (_) {},
          onSaveAndSyncTeacherPassword: (_) async {},
          onHapticsChanged: (_) {},
          onScreenTransitionsChanged: (_) {},
          onVoiceModeChanged: (_) {},
          onFontStyleChanged: (f) => currentFont = f,
          onThemeChanged: (t) => currentTheme = t,
          onBgColorChanged: (idx) => currentBg = idx,
          onPickCustomWallpaper: () async {
            pickWallpaperCalls++;
            return null;
          },
          onClearCustomWallpaper: () {},
          onViewAboutDetails: () {},
        ),
      ),
    );

    final appearanceTile =
        find.byKey(const ValueKey('settings_appearance_tile'));
    await tester.scrollUntilVisible(
      appearanceTile,
      250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.ensureVisible(appearanceTile);
    await tester.pumpAndSettle();

    await tester.tap(appearanceTile);
    await tester.pumpAndSettle();

    expect(find.byType(AppearanceSettingsScreen), findsOneWidget);
    expect(find.text('Theme'), findsOneWidget);
    expect(find.text('Glass UI'), findsOneWidget);
    expect(find.text('Classic'), findsOneWidget);
    expect(find.text('Khmer Style'), findsOneWidget);

    // Zero verbose theme descriptions allowed on AppearanceSettingsScreen
    for (final themeOpt in AppVisualTheme.values) {
      expect(find.text(appVisualThemeDescription(themeOpt)), findsNothing);
    }
    // Confirm the redundant Glass UI on/off toggle was removed
    expect(find.byKey(const ValueKey('theme_glass_switch')), findsNothing);

    final classicCard = find.byKey(const ValueKey('theme_option_classic'));
    await tester.ensureVisible(classicCard);
    await tester.tap(classicCard);
    await tester.pumpAndSettle();
    expect(currentTheme, AppVisualTheme.classic);
    expect(appVisualThemeNotifier.value, AppVisualTheme.classic);

    final khmerCard = find.byKey(const ValueKey('theme_option_khmer'));
    await tester.ensureVisible(khmerCard);
    await tester.tap(khmerCard);
    await tester.pumpAndSettle();
    expect(currentTheme, AppVisualTheme.khmer);
    expect(appVisualThemeNotifier.value, AppVisualTheme.khmer);

    final glassCard = find.byKey(const ValueKey('theme_option_liquidGlass'));
    await tester.ensureVisible(glassCard);
    await tester.tap(glassCard);
    await tester.pumpAndSettle();
    expect(currentTheme, AppVisualTheme.liquidGlass);
    expect(appVisualThemeNotifier.value, AppVisualTheme.liquidGlass);

    // Verify UI Font, UI Background swatch, and Insert Picture as Background
    final appearanceScroll = find.byType(Scrollable).first;
    final fontDropdown = find.byKey(ValueKey('font_$currentFont'));
    await tester.scrollUntilVisible(fontDropdown, 200, scrollable: appearanceScroll);
    await tester.tap(fontDropdown);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Monospace').last);
    await tester.pumpAndSettle();
    expect(currentFont, 'Monospace');

    final swatch3 = find.byKey(const ValueKey('bg_swatch_3'));
    await tester.scrollUntilVisible(swatch3, 200, scrollable: appearanceScroll);
    await tester.tap(swatch3);
    await tester.pumpAndSettle();
    expect(currentBg, 3);

    final pickBtn = find.text('Insert Picture as Background');
    await tester.scrollUntilVisible(pickBtn, 200, scrollable: appearanceScroll);
    await tester.tap(pickBtn);
    await tester.pumpAndSettle();
    expect(pickWallpaperCalls, 1);
  });

  testWidgets(
      'LiquidGlassBackdrop, LiquidGlassContainer, and LiquidGlassCardSurface render cleanly across all 3 themes without losing child state',
      (tester) async {
    appVisualThemeNotifier.value = AppVisualTheme.liquidGlass;
    addTearDown(
        () => appVisualThemeNotifier.value = AppVisualTheme.liquidGlass);
    final controller = TextEditingController(text: 'Unit 1A draft');
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      ValueListenableBuilder<AppVisualTheme>(
        valueListenable: appVisualThemeNotifier,
        builder: (context, theme, _) {
          return MaterialApp(
            theme: buildAppTheme(
              theme: theme,
              colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
            ),
            home: Scaffold(
              appBar: AppBar(
                flexibleSpace: const LiquidGlassAppBarBackground(),
                title: const Text('Theme Harness'),
              ),
              body: LiquidGlassBackdrop(
                baseColor: Colors.white,
                child: Column(
                  children: [
                    LiquidGlassContainer(
                      padding: const EdgeInsets.all(12),
                      child: TextField(controller: controller),
                    ),
                    const LiquidGlassCardSurface(
                      child: Padding(
                        padding: EdgeInsets.all(16),
                        child: Text('Sample Unit Card'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Sample Unit Card'), findsOneWidget);
    expect(tester.takeException(), isNull);

    // Switch live to Khmer Style (tiled wallpaper + Kbach gold borders)
    appVisualThemeNotifier.value = AppVisualTheme.khmer;
    await tester.pumpAndSettle();
    expect(controller.text, 'Unit 1A draft');
    expect(tester.takeException(), isNull);

    // Switch live to Classic and back to Glass UI
    appVisualThemeNotifier.value = AppVisualTheme.classic;
    await tester.pumpAndSettle();
    expect(controller.text, 'Unit 1A draft');
    expect(tester.takeException(), isNull);

    appVisualThemeNotifier.value = AppVisualTheme.liquidGlass;
    await tester.pumpAndSettle();
    expect(controller.text, 'Unit 1A draft');
    expect(tester.takeException(), isNull);
  });

  testWidgets(
      'SettingsScreen Glass UI Name field, Teacher Password, and Voice Recognition Mode closed + opened popup render cleanly on mobile and desktop sizes',
      (tester) async {
    appVisualThemeNotifier.value = AppVisualTheme.liquidGlass;
    addTearDown(() {
      appVisualThemeNotifier.value = AppVisualTheme.liquidGlass;
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    for (final spec in <(Size, TextScaler)>[
      (const Size(320, 568), const TextScaler.linear(1.25)),
      (const Size(1280, 720), TextScaler.noScaling),
    ]) {
      tester.view.physicalSize = spec.$1;
      tester.view.devicePixelRatio = 1.0;

      String studentName = 'Dara';
      VoiceRecognitionMode voiceMode = VoiceRecognitionMode.combined;

      await tester.pumpWidget(
        MaterialApp(
          key: ValueKey('glass_settings_${spec.$1.width.toInt()}'),
          theme: buildAppTheme(
            theme: AppVisualTheme.liquidGlass,
            colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF4F46E5)),
          ),
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context).copyWith(textScaler: spec.$2),
            child: child ?? const SizedBox.shrink(),
          ),
          home: SettingsScreen(
            isStudentOnlyDevice: false,
            currentStudentName: studentName,
            linkedGoogleAccount: 'dara@gmail.com',
            profileAvatar: const CircleAvatar(child: Text('D')),
            teacherModePassword: '123',
            isSyncing: false,
            syncStatus: 'Synced',
            hapticsEnabled: true,
            screenTransitionsEnabled: true,
            voiceMode: voiceMode,
            uiFontStyle: 'Default',
            uiTheme: AppVisualTheme.liquidGlass,
            bgColorIndex: 0,
            customBgImagePath: '',
            aboutPhotoPath: 'assets/creator_photo.jpg',
            onSwitchStudentProfile: () {},
            onLinkGmailProfile: () {},
            onStudentNameChanged: (v) => studentName = v,
            onSyncNow: () async => 'OK',
            onOpenLeaderboard: () {},
            onTeacherPasswordChanged: (_) {},
            onSaveAndSyncTeacherPassword: (_) async {},
            onHapticsChanged: (_) {},
            onScreenTransitionsChanged: (_) {},
            onVoiceModeChanged: (val) => voiceMode = val,
            onFontStyleChanged: (_) {},
            onBgColorChanged: (_) {},
            onPickCustomWallpaper: () async => null,
            onClearCustomWallpaper: () {},
            onViewAboutDetails: () {},
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);

      // Name field has high-contrast visible enabledBorder (not white-on-white) & consistent 14px radius
      final nameFieldWidget = tester.widget<TextField>(
        find.widgetWithText(TextField, 'Active Student Name'),
      );
      final nameBorder = nameFieldWidget.decoration!.enabledBorder! as OutlineInputBorder;
      expect(nameBorder.borderRadius, BorderRadius.circular(14));
      expect(nameBorder.borderSide.color, isNot(Colors.white));

      await tester.enterText(
        find.widgetWithText(TextField, 'Active Student Name'),
        'Sokha',
      );
      await tester.pump();
      expect(studentName, 'Sokha');

      // Scroll to Voice Recognition Mode dropdown & verify Glass UI styling
      final voiceFinder = find.byKey(const ValueKey('voice_combined'));
      await tester.scrollUntilVisible(
        voiceFinder,
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.ensureVisible(voiceFinder);
      await tester.pumpAndSettle();

      final dropdownWidget = tester.widget<DropdownButton<VoiceRecognitionMode>>(
        find.descendant(
          of: voiceFinder,
          matching: find.byType(DropdownButton<VoiceRecognitionMode>),
        ),
      );
      expect(dropdownWidget.borderRadius, BorderRadius.circular(18));
      expect(dropdownWidget.dropdownColor, isNotNull);

      // Open Voice Recognition Mode dropdown popup and select Offline Recognition
      await tester.tap(voiceFinder);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);

      final offlineOption = find.text('Offline Recognition').last;
      expect(offlineOption, findsOneWidget);
      final offlineRect = tester.getRect(offlineOption);
      expect(offlineRect.left >= 0 && offlineRect.right <= spec.$1.width, isTrue);
      expect(offlineRect.top >= 0 && offlineRect.bottom <= spec.$1.height, isTrue);

      await tester.tap(offlineOption);
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      expect(voiceMode, VoiceRecognitionMode.offline);
    }
  });

  testWidgets(
      'SettingsScreen and AppearanceSettingsScreen adapt AppBar for dark Glass UI backgrounds and open UI Font dropdown cleanly',
      (tester) async {
    appVisualThemeNotifier.value = AppVisualTheme.liquidGlass;
    addTearDown(() {
      appVisualThemeNotifier.value = AppVisualTheme.liquidGlass;
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;

    String fontStyle = 'Default';
    int bgIdx = 2; // Midnight Black

    await tester.pumpWidget(
      ValueListenableBuilder<AppVisualTheme>(
        valueListenable: appVisualThemeNotifier,
        builder: (context, theme, _) => MaterialApp(
          theme: buildAppTheme(
            theme: theme,
            colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF4F46E5)),
          ),
          home: SettingsScreen(
            isStudentOnlyDevice: true,
            currentStudentName: 'Dara',
            linkedGoogleAccount: 'dara@gmail.com',
            profileAvatar: const CircleAvatar(child: Text('D')),
            teacherModePassword: '123',
            isSyncing: false,
            syncStatus: 'Synced',
            hapticsEnabled: true,
            screenTransitionsEnabled: true,
            voiceMode: VoiceRecognitionMode.combined,
            uiFontStyle: fontStyle,
            uiTheme: theme,
            bgColorIndex: bgIdx,
            customBgImagePath: '',
            aboutPhotoPath: 'assets/creator_photo.jpg',
            onSwitchStudentProfile: () {},
            onLinkGmailProfile: () {},
            onStudentNameChanged: (_) {},
            onSyncNow: () async => 'OK',
            onOpenLeaderboard: () {},
            onTeacherPasswordChanged: (_) {},
            onSaveAndSyncTeacherPassword: (_) async {},
            onHapticsChanged: (_) {},
            onScreenTransitionsChanged: (_) {},
            onVoiceModeChanged: (_) {},
            onFontStyleChanged: (f) => fontStyle = f,
            onBgColorChanged: (idx) => bgIdx = idx,
            onPickCustomWallpaper: () async => null,
            onClearCustomWallpaper: () {},
            onViewAboutDetails: () {},
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final settingsScaffold = tester.widget<Scaffold>(find.byType(Scaffold).first);
    expect(settingsScaffold.extendBodyBehindAppBar, isTrue);
    final settingsAppBar = tester.widget<AppBar>(find.byType(AppBar));
    expect(settingsAppBar.foregroundColor, Colors.white);
    final settingsAppBarBg = tester.widget<LiquidGlassAppBarBackground>(
      find.byType(LiquidGlassAppBarBackground),
    );
    expect(settingsAppBarBg.isDark, isTrue);

    // Open Appearance & UI with dark background and test UI Font dropdown popup
    final appearanceTile = find.byKey(const ValueKey('settings_appearance_tile'));
    await tester.scrollUntilVisible(
      appearanceTile,
      250,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(appearanceTile);
    await tester.pumpAndSettle();

    final appearanceAppBarBg = tester.widget<LiquidGlassAppBarBackground>(
      find.byType(LiquidGlassAppBarBackground).last,
    );
    expect(appearanceAppBarBg.isDark, isTrue);

    final fontDropdown = find.byKey(ValueKey('font_$fontStyle'));
    await tester.scrollUntilVisible(
      fontDropdown,
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(fontDropdown);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Casual').last);
    await tester.pumpAndSettle();
    expect(fontStyle, 'Casual');
    expect(tester.takeException(), isNull);

    // Switching to Classic restores light AppBar styling
    appVisualThemeNotifier.value = AppVisualTheme.classic;
    await tester.pumpAndSettle();
    final classicAppBarBg = tester.widget<LiquidGlassAppBarBackground>(
      find.byType(LiquidGlassAppBarBackground).last,
    );
    expect(classicAppBarBg.isDark, isFalse);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
      'SettingsScreen keeps itself on stack when opening Switch Student Profile, Student Profile fallback, Student Leaderboard, and About',
      (tester) async {
    Future<void> showStubDialog(BuildContext ctx, String title) {
      return showDialog<void>(
        context: ctx,
        builder: (dlgCtx) => AlertDialog(
          title: Text(title),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dlgCtx),
              child: const Text('Close'),
            ),
          ],
        ),
      );
    }

    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (homeCtx) => Scaffold(
            body: Center(
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(homeCtx).push(
                    buildSmoothPageRoute(
                      SettingsScreen(
                        isStudentOnlyDevice: true,
                        currentStudentName: 'Dara',
                        linkedGoogleAccount: 'dara@gmail.com',
                        profileAvatar: const CircleAvatar(child: Text('D')),
                        teacherModePassword: '123',
                        isSyncing: false,
                        syncStatus: 'Synced',
                        hapticsEnabled: true,
                        screenTransitionsEnabled: false,
                        voiceMode: VoiceRecognitionMode.combined,
                        uiFontStyle: 'Default',
                        bgColorIndex: 0,
                        customBgImagePath: '',
                        aboutPhotoPath: 'assets/creator_photo.jpg',
                        onSwitchStudentProfile: () {},
                        onSwitchStudentProfileWithContext: (ctx) =>
                            showStubDialog(ctx, 'Stub Switch Profile'),
                        onLinkGmailProfile: () {},
                        onLinkGmailProfileWithContext: (ctx) =>
                            showStubDialog(ctx, 'Stub Student Profile'),
                        onStudentNameChanged: (_) {},
                        onSyncNow: () async => 'OK',
                        onOpenLeaderboard: () {},
                        onOpenLeaderboardWithContext: (ctx) =>
                            showStubDialog(ctx, 'Stub Leaderboard'),
                        onTeacherPasswordChanged: (_) {},
                        onSaveAndSyncTeacherPassword: (_) async {},
                        onHapticsChanged: (_) {},
                        onScreenTransitionsChanged: (_) {},
                        onVoiceModeChanged: (_) {},
                        onFontStyleChanged: (_) {},
                        onBgColorChanged: (_) {},
                        onPickCustomWallpaper: () async => null,
                        onClearCustomWallpaper: () {},
                        onViewAboutDetails: () {},
                        onViewAboutDetailsWithContext: (ctx) =>
                            showStubDialog(ctx, 'Stub About'),
                      ),
                    ),
                  );
                },
                child: const Text('Open Settings'),
              ),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Open Settings'));
    await tester.pumpAndSettle();
    expect(find.byType(SettingsScreen), findsOneWidget);

    for (final entry in <(String, String)>[
      ('Switch Student Profile', 'Stub Switch Profile'),
      ('Student Profile', 'Stub Student Profile'),
      ('Student Leaderboard', 'Stub Leaderboard'),
      ('About', 'Stub About'),
    ]) {
      final target = find.text(entry.$1);
      await tester.scrollUntilVisible(
        target,
        250,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.ensureVisible(target);
      await tester.pumpAndSettle();
      await tester.tap(target);
      await tester.pumpAndSettle();

      expect(find.text(entry.$2), findsOneWidget);
      await tester.binding.defaultBinaryMessenger.handlePlatformMessage(
        SystemChannels.navigation.name,
        SystemChannels.navigation.codec.encodeMethodCall(
          const MethodCall('popRoute'),
        ),
        (_) {},
      );
      await tester.pumpAndSettle();
      expect(find.text(entry.$2), findsNothing);
      expect(
        find.byType(SettingsScreen),
        findsOneWidget,
        reason: 'Closing ${entry.$1} must return to SettingsScreen',
      );
    }

    // Back from SettingsScreen returns to Home caller
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.byType(SettingsScreen), findsNothing);
    expect(find.text('Open Settings'), findsOneWidget);
  });
}
