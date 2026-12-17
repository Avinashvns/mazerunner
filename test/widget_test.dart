import 'package:flutter_test/flutter_test.dart';
import 'package:mazerunner/Utilities/game_state.dart';
import 'package:mazerunner/Utilities/utilities.dart';
import 'package:mazerunner/models/game_config.dart';

void main() {
  group('Formatting helpers', () {
    test('formatElapsedSeconds handles edge cases', () {
      expect(formatElapsedSeconds(0), '00:00');
      expect(formatElapsedSeconds(9), '00:09');
      expect(formatElapsedSeconds(75), '01:15');
      expect(formatElapsedSeconds(-3), '00:00');
    });
  });

  group('GameDifficulty India Edition', () {
    test('has 6 selectable modes plus Daily Challenge', () {
      expect(GameDifficulty.selectableModes.length, 6);
      expect(GameDifficulty.daily.isDaily, isTrue);
    });

    test('star rating rewards faster times', () {
      const mode = GameDifficulty.easy;
      final int threeStar = mode.threeStarSeconds(1);
      final int twoStar = mode.twoStarSeconds(1);
      expect(mode.calculateStars(1, threeStar), 3);
      expect(mode.calculateStars(1, twoStar), 2);
      expect(mode.calculateStars(1, twoStar + 10), 1);
    });
  });

  group('GameState economy & streak', () {
    test('tracks coins, spending, and daily completion', () {
      final state = GameState.instance;
      final int before = state.coins;
      final bool spent = state.spendCoins(20);
      expect(spent, isTrue);
      expect(state.coins, before - 20);

      final result = state.recordLevelCompletion(
        difficulty: GameDifficulty.daily,
        character: GameCharacter.banaras,
        levelNumber: 1,
        elapsedSeconds: 15,
      );
      expect(result.coinsEarned, greaterThan(0));
      expect(state.isDailyCompletedToday, isTrue);
    });
  });
}
