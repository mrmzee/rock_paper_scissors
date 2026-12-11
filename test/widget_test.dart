import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rock_paper_scissors/app.dart';
import 'package:rock_paper_scissors/core/settings/app_settings.dart';
import 'package:rock_paper_scissors/core/settings/settings_repository.dart';
import 'package:rock_paper_scissors/features/game/data/repositories/in_memory_stats_repository.dart';
import 'package:rock_paper_scissors/features/game/domain/entities/difficulty.dart';
import 'package:rock_paper_scissors/features/game/domain/entities/match_mode.dart';
import 'package:rock_paper_scissors/features/game/domain/entities/move.dart';
import 'package:rock_paper_scissors/features/game/domain/entities/opponent.dart';
import 'package:rock_paper_scissors/features/game/presentation/views/game_page.dart';
import 'package:rock_paper_scissors/features/game/presentation/widgets/hand_art.dart';
import 'package:rock_paper_scissors/features/game/presentation/widgets/hand_card.dart';
import 'package:rock_paper_scissors/features/game/presentation/widgets/round_recap.dart';
import 'package:rock_paper_scissors/features/stats/presentation/views/stats_page.dart';

import 'helpers/sequence_opponent_strategy.dart';

Widget _gameApp({
  Locale locale = const Locale('en'),
  MatchMode mode = MatchMode.endless,
  Opponent opponent = Opponent.robot,
  List<Move> robotMoves = const [Move.rock],
  Duration revealDelay = const Duration(milliseconds: 30),
}) {
  return RockPaperScissorsApp(
    settingsRepository: InMemorySettingsRepository(
      AppSettings(locale: locale, onboardingSeen: true),
    ),
    statsRepository: InMemoryStatsRepository(),
    opponentStrategy: SequenceOpponentStrategy(robotMoves),
    home: GamePage(
      mode: mode,
      difficulty: Difficulty.easy,
      opponent: opponent,
      revealDelay: revealDelay,
      resultDelay: const Duration(days: 1),
    ),
  );
}

Widget _homeApp({Locale locale = const Locale('en')}) {
  return RockPaperScissorsApp(
    settingsRepository: InMemorySettingsRepository(
      AppSettings(locale: locale, onboardingSeen: true),
    ),
    statsRepository: InMemoryStatsRepository(),
    opponentStrategy: SequenceOpponentStrategy(const []),
  );
}

void _setScreen(WidgetTester tester, Size size) {
  tester.view
    ..physicalSize = size
    ..devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

Finder _score(String key, String value) => find.descendant(
      of: find.byKey(Key(key)),
      matching: find.text(value),
    );

void main() {
  testWidgets('picking a move plays the round and updates the score',
      (tester) async {
    await tester.pumpWidget(_gameApp());

    expect(find.text('Pick your hand!'), findsOneWidget);
    expect(_score('player_score', '0'), findsOneWidget);

    await tester.tap(find.byKey(const Key('pick_paper')));
    await tester.pump();
    expect(find.text('Rock…'), findsOneWidget);
    // The score must not give the result away during the chant.
    expect(_score('player_score', '0'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 30));
    await tester.pump();

    expect(find.text('You win!'), findsOneWidget);
    expect(_score('player_score', '1'), findsOneWidget);
    expect(_score('robot_score', '0'), findsOneWidget);

    await tester.pump(const Duration(days: 1));
  });

  testWidgets('hands take the shape of each chant word', (tester) async {
    await tester.pumpWidget(
      _gameApp(revealDelay: const Duration(milliseconds: 900)),
    );

    Finder stageHands(Move move) => find.descendant(
          of: find.byType(HandCard),
          matching: find.byWidgetPredicate(
            (widget) => widget is HandArt && widget.move == move,
          ),
        );

    await tester.tap(find.byKey(const Key('pick_scissors')));
    await tester.pump();
    expect(find.text('Rock…'), findsOneWidget);
    expect(stageHands(Move.rock), findsNWidgets(2));

    for (final (word, move) in [
      ('Paper…', Move.paper),
      ('Scissors!', Move.scissors),
    ]) {
      await tester.pump(const Duration(milliseconds: 310));
      expect(find.text(word), findsOneWidget);
      expect(stageHands(move), findsNWidgets(2));
    }

    await tester.pump(const Duration(milliseconds: 400));
    await tester.pump(const Duration(days: 1));
  });

  testWidgets('a round says why it was won', (tester) async {
    await tester.pumpWidget(_gameApp());

    await tester.tap(find.byKey(const Key('pick_paper')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 30));
    await tester.pump();

    expect(find.text('Paper wraps rock'), findsOneWidget);
    await tester.pump(const Duration(days: 1));
  });

  testWidgets('pause is unavailable while the hands are revealed',
      (tester) async {
    await tester.pumpWidget(_gameApp());

    await tester.tap(find.byKey(const Key('pick_paper')));
    await tester.pump();
    await tester.tap(find.byTooltip('Pause'));
    await tester.pump();

    expect(find.text('Keep playing'), findsNothing);
    await tester.pump(const Duration(milliseconds: 30));
    await tester.pump(const Duration(days: 1));
  });

  testWidgets('the match result recaps every round', (tester) async {
    await tester.pumpWidget(
      _gameApp(
        mode: MatchMode.bestOf5,
        robotMoves: const [Move.rock, Move.rock, Move.rock],
      ),
    );

    for (var round = 0; round < 3; round++) {
      await tester.tap(find.byKey(const Key('pick_paper')));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 30));
      await tester.pump();
      if (round < 2) {
        await tester.pump(const Duration(milliseconds: 300));
        await tester.tap(find.text('Tap to continue'));
        await tester.pump(const Duration(seconds: 1));
      }
    }
    await tester.pump(const Duration(seconds: 2));
    await tester.pump(const Duration(seconds: 1));

    final recap = find.byType(RoundRecap);
    expect(recap, findsOneWidget);
    expect(
      find.descendant(of: recap, matching: find.byType(HandArt)),
      findsNWidgets(6),
    );
    await tester.pump(const Duration(days: 1));
  });

  testWidgets('tapping the stage skips the round result', (tester) async {
    await tester.pumpWidget(_gameApp());

    await tester.tap(find.byKey(const Key('pick_rock')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 30));
    await tester.pump();
    expect(find.text('Draw!'), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 300));

    await tester.tap(find.text('Tap to continue'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    expect(find.text('Pick your hand!'), findsOneWidget);
    await tester.pump(const Duration(days: 1));
  });

  testWidgets('a badge earned in Endless shows a toast', (tester) async {
    await tester.pumpWidget(
      _gameApp(robotMoves: const [Move.scissors, Move.scissors, Move.scissors]),
    );

    for (var round = 0; round < 3; round++) {
      await tester.tap(find.byKey(const Key('pick_rock')));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 30));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      if (round < 2) {
        await tester.pump(const Duration(milliseconds: 300));
        await tester.tap(find.text('Tap to continue'));
        await tester.pump();
        await tester.pump(const Duration(seconds: 1));
      }
    }

    expect(find.text('New badge!'), findsOneWidget);
    expect(find.text('Hat trick'), findsOneWidget);
    await tester.pump(const Duration(days: 1));
  });

  testWidgets('pass-and-play hides Player 1 until Player 2 is ready',
      (tester) async {
    await tester.pumpWidget(_gameApp(opponent: Opponent.friend));

    expect(find.text('Player 1, pick!'), findsOneWidget);
    expect(find.text('Player 2'), findsOneWidget);

    await tester.tap(find.byKey(const Key('pick_rock')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Pass the phone to Player 2'), findsOneWidget);

    await tester.tap(find.byKey(const Key('handoff_ready')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byKey(const Key('handoff_cover')), findsNothing);
    expect(find.text('Player 2, pick!'), findsOneWidget);

    await tester.tap(find.byKey(const Key('pick_scissors')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 30));
    await tester.pump();

    expect(find.text('Player 1 wins!'), findsOneWidget);
    expect(_score('player_score', '1'), findsOneWidget);
    await tester.pump(const Duration(days: 1));
  });

  testWidgets('home starts a friend match from the friend card',
      (tester) async {
    _setScreen(tester, const Size(390, 844));
    await tester.pumpWidget(_homeApp());

    await tester.tap(find.byKey(const Key('opponent_friend')));
    await tester.pump();
    expect(
      tester.getSemantics(find.byKey(const Key('opponent_friend'))),
      isSemantics(isSelected: true),
    );

    await tester.tap(find.byKey(const Key('play_button')));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('Player 1, pick!'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('game screen fits a small phone and landscape in Persian',
      (tester) async {
    for (final size in const [Size(320, 568), Size(740, 360)]) {
      _setScreen(tester, size);
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pumpWidget(_gameApp(locale: const Locale('fa')));
      await tester.pump();

      expect(tester.takeException(), isNull);
      expect(find.text('دستت رو انتخاب کن!'), findsOneWidget);
      expect(
        Directionality.of(tester.element(find.byKey(const Key('pick_rock')))),
        TextDirection.rtl,
      );

      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pumpWidget(
        _gameApp(
          locale: const Locale('fa'),
          opponent: Opponent.friend,
        ),
      );
      await tester.tap(find.byKey(const Key('pick_rock')));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(tester.takeException(), isNull);
      expect(find.text('گوشی رو بده به بازیکن ۲'), findsOneWidget);
    }
  });

  testWidgets('home fits on one screen without scrolling', (tester) async {
    for (final size in const [
      Size(320, 568),
      Size(390, 844),
      Size(740, 360),
      Size(1024, 768),
    ]) {
      _setScreen(tester, size);
      await tester.pumpWidget(_homeApp(locale: const Locale('fa')));
      await tester.pump();

      expect(tester.takeException(), isNull);
      expect(find.byType(Scrollable), findsNothing);
      final play = tester.getRect(find.byKey(const Key('play_button')));
      expect(play.bottom, lessThanOrEqualTo(size.height));
      expect(play.top, greaterThanOrEqualTo(0));
    }
  });

  testWidgets('home switches language and remembers choices', (tester) async {
    _setScreen(tester, const Size(360, 740));
    await tester.pumpWidget(_homeApp());

    expect(find.text('Play!'), findsOneWidget);

    await tester.tap(find.byKey(const Key('language_toggle')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('بزن بریم!'), findsOneWidget);

    await tester.tap(find.byKey(const Key('robot_hard')));
    await tester.pump();
    expect(
      tester.getSemantics(find.byKey(const Key('robot_hard'))),
      isSemantics(isSelected: true),
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('theme button cycles system, light and dark', (tester) async {
    _setScreen(tester, const Size(390, 844));
    await tester.pumpWidget(_homeApp());

    Brightness brightness() =>
        Theme.of(tester.element(find.byKey(const Key('play_button'))))
            .brightness;

    expect(find.byTooltip('Theme: follow device'), findsOneWidget);
    expect(brightness(), Brightness.light);

    Future<void> toggle() async {
      await tester.tap(find.byKey(const Key('theme_toggle')));
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
    }

    await toggle();
    expect(find.byTooltip('Theme: light'), findsOneWidget);
    expect(brightness(), Brightness.light);

    await toggle();
    expect(find.byTooltip('Theme: dark'), findsOneWidget);
    expect(brightness(), Brightness.dark);
    expect(tester.takeException(), isNull);
  });

  testWidgets('home opens the game and the trophies page', (tester) async {
    _setScreen(tester, const Size(390, 844));
    await tester.pumpWidget(_homeApp());

    Future<void> settle() async {
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));
    }

    await tester.tap(find.byKey(const Key('play_button')));
    await settle();
    expect(find.byType(GamePage), findsOneWidget);
    expect(find.text('Pick your hand!'), findsOneWidget);

    await tester.tap(find.byTooltip('Back'));
    await settle();
    expect(find.byType(GamePage), findsNothing);

    await tester.tap(find.byTooltip('My trophies'));
    await settle();
    expect(find.byType(StatsPage), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
