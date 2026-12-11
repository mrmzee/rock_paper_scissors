// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Rock Paper Scissors';

  @override
  String get homeGreeting => 'Ready to play?';

  @override
  String get play => 'Play!';

  @override
  String get gameType => 'Game type';

  @override
  String get modeBestOf5 => '3 stars';

  @override
  String get modeBestOf5Hint => 'First to 3 wins';

  @override
  String get modeEndless => 'Endless';

  @override
  String get modeEndlessHint => 'Play as long as you like';

  @override
  String get chooseRobot => 'Pick your opponent';

  @override
  String get robotEasy => 'Robo Jr.';

  @override
  String get robotNormal => 'Robo';

  @override
  String get robotHard => 'Grumpy Robo';

  @override
  String get robotEasyHint => 'Plays for fun';

  @override
  String get robotNormalHint => 'A fair fight';

  @override
  String get robotHardHint => 'Learns your tricks';

  @override
  String get myTrophies => 'My trophies';

  @override
  String get switchLanguage => 'فارسی';

  @override
  String get switchLanguageTooltip => 'Change language';

  @override
  String get soundOn => 'Sound on';

  @override
  String get soundOff => 'Sound off';

  @override
  String get themeSystem => 'Theme: follow device';

  @override
  String get themeLight => 'Theme: light';

  @override
  String get themeDark => 'Theme: dark';

  @override
  String get back => 'Back';

  @override
  String get pause => 'Pause';

  @override
  String get resume => 'Keep playing';

  @override
  String get restart => 'Start over';

  @override
  String get home => 'Home';

  @override
  String get you => 'You';

  @override
  String get rock => 'Rock';

  @override
  String get paper => 'Paper';

  @override
  String get scissors => 'Scissors';

  @override
  String get pickPrompt => 'Pick your hand!';

  @override
  String get youWin => 'You win!';

  @override
  String robotWins(String robot) {
    return '$robot wins!';
  }

  @override
  String get draw => 'Draw!';

  @override
  String get tapToContinue => 'Tap to continue';

  @override
  String streak(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString in a row!';
  }

  @override
  String scoreSemantics(int wins, String robot, int losses) {
    final intl.NumberFormat winsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String winsString = winsNumberFormat.format(wins);
    final intl.NumberFormat lossesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String lossesString = lossesNumberFormat.format(losses);

    return 'You $winsString, $robot $lossesString';
  }

  @override
  String handSemantics(String player, String move) {
    return '$player: $move';
  }

  @override
  String get hiddenHand => 'hidden';

  @override
  String get matchWinTitle => 'You\'re the champion!';

  @override
  String get matchWinSubtitle => 'Amazing playing!';

  @override
  String matchLoseTitle(String robot) {
    return '$robot won this time';
  }

  @override
  String get matchLoseSubtitle => 'Try again, you can do it!';

  @override
  String get playAgain => 'Play again';

  @override
  String get niceRun => 'Nice playing!';

  @override
  String get winRate => 'Win rate';

  @override
  String roundsSummary(int won, int played) {
    final intl.NumberFormat wonNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String wonString = wonNumberFormat.format(won);
    final intl.NumberFormat playedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String playedString = playedNumberFormat.format(played);

    return '$wonString of $playedString rounds';
  }

  @override
  String roundsBreakdown(int won, int drawn, int lost) {
    final intl.NumberFormat wonNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String wonString = wonNumberFormat.format(won);
    final intl.NumberFormat drawnNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String drawnString = drawnNumberFormat.format(drawn);
    final intl.NumberFormat lostNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String lostString = lostNumberFormat.format(lost);

    return '$wonString wins, $drawnString draws, $lostString losses';
  }

  @override
  String get matches => 'Matches';

  @override
  String get rounds => 'Rounds';

  @override
  String get bestStreak => 'Best streak';

  @override
  String get currentStreak => 'In a row now';

  @override
  String get favoriteMove => 'Favorite hand';

  @override
  String timesPlayed(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString times',
      one: '1 time',
    );
    return '$_temp0';
  }

  @override
  String get vsRobots => 'Against each robot';

  @override
  String get notPlayedYet => 'Not played yet';

  @override
  String get resetStats => 'Reset stats';

  @override
  String get resetStatsTitle => 'Reset all stats?';

  @override
  String get resetStatsBody =>
      'Your trophies and records will be erased. This can\'t be undone.';

  @override
  String get cancel => 'Cancel';

  @override
  String get reset => 'Reset';

  @override
  String get noStatsYet => 'Play a game to win trophies!';

  @override
  String get tryAgain => 'Try again';

  @override
  String get badges => 'Badges';

  @override
  String badgesProgress(int unlocked, int total) {
    final intl.NumberFormat unlockedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String unlockedString = unlockedNumberFormat.format(unlocked);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$unlockedString of $totalString';
  }

  @override
  String get newBadge => 'New badge!';

  @override
  String get badgeLocked => 'Locked';

  @override
  String get badgeFirstWin => 'First win';

  @override
  String get badgeFirstWinHint => 'Win a match';

  @override
  String get badgeStreak3 => 'Hat trick';

  @override
  String get badgeStreak3Hint => 'Win 3 rounds in a row';

  @override
  String get badgeStreak5 => 'Unstoppable';

  @override
  String get badgeStreak5Hint => 'Win 5 rounds in a row';

  @override
  String get badgePerfect => 'Perfect match';

  @override
  String get badgePerfectHint => 'Get 3 stars without losing a round';

  @override
  String get badgeBeatGrumpy => 'Grumpy no more';

  @override
  String badgeBeatGrumpyHint(String robot) {
    return 'Win a match against $robot';
  }

  @override
  String get badgeAllMoves => 'Triple threat';

  @override
  String get badgeAllMovesHint =>
      'Win with rock, paper and scissors in one match';

  @override
  String get badgeMatches10 => 'Regular';

  @override
  String get badgeMatches10Hint => 'Play 10 matches';

  @override
  String get badgeMatches50 => 'Veteran';

  @override
  String get badgeMatches50Hint => 'Play 50 matches';

  @override
  String get howToPlay => 'How to play';

  @override
  String get onboardingSkip => 'Skip';

  @override
  String get onboardingNext => 'Next';

  @override
  String get onboardingDone => 'Let\'s play!';

  @override
  String get onboardingMovesTitle => 'Pick your hand';

  @override
  String get onboardingMovesBody =>
      'Rock beats scissors, scissors beat paper, and paper beats rock.';

  @override
  String get onboardingRobotsTitle => 'Choose a robot';

  @override
  String onboardingRobotsBody(String easy, String hard) {
    return '$easy plays for fun. $hard learns your tricks!';
  }

  @override
  String get onboardingTrophiesTitle => 'Win stars and trophies';

  @override
  String get onboardingTrophiesBody =>
      'First to 3 stars wins the match. Every game adds to your trophies.';

  @override
  String onboardingPage(int current, int total) {
    final intl.NumberFormat currentNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String currentString = currentNumberFormat.format(current);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return 'Page $currentString of $totalString';
  }

  @override
  String get loading => 'Loading';

  @override
  String get opponentFriend => 'A friend';

  @override
  String get opponentFriendHint => 'Two players, one phone';

  @override
  String get player1 => 'Player 1';

  @override
  String get player2 => 'Player 2';

  @override
  String playerTurn(String player) {
    return '$player, pick!';
  }

  @override
  String handoffTitle(String player) {
    return 'Pass the phone to $player';
  }

  @override
  String get handoffHint => 'No peeking!';

  @override
  String get handoffReady => 'I\'m ready';

  @override
  String playerWinsMatch(String player) {
    return '$player is the champion!';
  }

  @override
  String get friendMatchSubtitle => 'What a game!';

  @override
  String versusScoreSemantics(
      String player, int wins, String opponent, int losses) {
    final intl.NumberFormat winsNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String winsString = winsNumberFormat.format(wins);
    final intl.NumberFormat lossesNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String lossesString = lossesNumberFormat.format(losses);

    return '$player $winsString, $opponent $lossesString';
  }

  @override
  String get rockBeats => 'Rock breaks scissors';

  @override
  String get paperBeats => 'Paper wraps rock';

  @override
  String get scissorsBeats => 'Scissors cut paper';

  @override
  String get roundByRound => 'Round by round';

  @override
  String recapSemantics(int number, String player, String playerMove,
      String opponent, String opponentMove) {
    final intl.NumberFormat numberNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String numberString = numberNumberFormat.format(number);

    return 'Round $numberString: $player $playerMove, $opponent $opponentMove';
  }
}
