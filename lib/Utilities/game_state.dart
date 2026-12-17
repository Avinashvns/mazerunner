import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:mazerunner/models/game_config.dart';

/// Holds active player selections, language, coins, streak, and records.
class GameState extends ChangeNotifier {
  GameState._();

  static final GameState instance = GameState._();

  GameDifficulty _selectedDifficulty = GameDifficulty.easy;
  GameCharacter _selectedCharacter = GameCharacter.banaras;
  bool _hapticsEnabled = true;
  bool _isHindi = false;
  int _coins = 120;
  int _dailyStreak = 0;
  String _lastDailyDone = '';

  final Map<String, int> _bestTimes = {};
  final Map<String, int> _bestStars = {};

  GameDifficulty get selectedDifficulty => _selectedDifficulty;
  GameCharacter get selectedCharacter => _selectedCharacter;
  bool get hapticsEnabled => _hapticsEnabled;
  bool get isHindi => _isHindi;
  int get coins => _coins;
  int get dailyStreak => _dailyStreak;

  String get todayKey {
    final DateTime now = DateTime.now();
    final String m = now.month.toString().padLeft(2, '0');
    final String d = now.day.toString().padLeft(2, '0');
    return '${now.year}-$m-$d';
  }

  bool get isDailyCompletedToday => _lastDailyDone == todayKey;

  void selectDifficulty(GameDifficulty difficulty) {
    if (_selectedDifficulty == difficulty) return;
    _selectedDifficulty = difficulty;
    triggerSelectionHaptic();
    notifyListeners();
  }

  void selectCharacter(GameCharacter character) {
    if (_selectedCharacter == character) return;
    _selectedCharacter = character;
    triggerSelectionHaptic();
    notifyListeners();
  }

  void toggleHaptics() {
    _hapticsEnabled = !_hapticsEnabled;
    if (_hapticsEnabled) HapticFeedback.selectionClick();
    notifyListeners();
  }

  void toggleLanguage() {
    _isHindi = !_isHindi;
    triggerSelectionHaptic();
    notifyListeners();
  }

  bool spendCoins(int amount) {
    if (_coins < amount) return false;
    _coins -= amount;
    triggerSelectionHaptic();
    notifyListeners();
    return true;
  }

  void triggerSelectionHaptic() {
    if (_hapticsEnabled) HapticFeedback.selectionClick();
  }

  void triggerSuccessHaptic() {
    if (_hapticsEnabled) HapticFeedback.mediumImpact();
  }

  String _key(GameDifficulty difficulty, int level) =>
      '${difficulty.name}_$level';

  int? bestTimeFor(GameDifficulty difficulty, int level) =>
      _bestTimes[_key(difficulty, level)];

  int bestStarsFor(GameDifficulty difficulty, int level) =>
      _bestStars[_key(difficulty, level)] ?? 0;

  int starsForDifficulty(GameDifficulty difficulty) {
    int total = 0;
    for (int i = 1; i <= difficulty.totalLevels; i++) {
      total += bestStarsFor(difficulty, i);
    }
    return total;
  }

  int get totalStars {
    int total = 0;
    for (final mode in GameDifficulty.selectableModes) {
      total += starsForDifficulty(mode);
    }
    return total;
  }

  int get maxTotalStars {
    int total = 0;
    for (final mode in GameDifficulty.selectableModes) {
      total += mode.totalLevels * 3;
    }
    return total;
  }

  int totalBestTimeForDifficulty(GameDifficulty difficulty) {
    int total = 0;
    for (int i = 1; i <= difficulty.totalLevels; i++) {
      total += bestTimeFor(difficulty, i) ?? 0;
    }
    return total;
  }

  LevelResult recordLevelCompletion({
    required GameDifficulty difficulty,
    required GameCharacter character,
    required int levelNumber,
    required int elapsedSeconds,
  }) {
    final int stars = difficulty.calculateStars(levelNumber, elapsedSeconds);
    int reward = stars * 10;
    if (difficulty == GameDifficulty.coins) {
      reward += 15;
    }

    bool isNewBest = false;
    if (difficulty.isDaily) {
      if (!isDailyCompletedToday) {
        _lastDailyDone = todayKey;
        _dailyStreak += 1;
        reward = 50;
      } else {
        reward = 15;
      }
      isNewBest = true;
    } else {
      final String k = _key(difficulty, levelNumber);
      final int? previousBest = _bestTimes[k];
      isNewBest = previousBest == null || elapsedSeconds < previousBest;
      if (isNewBest) _bestTimes[k] = elapsedSeconds;
      final int previousStars = _bestStars[k] ?? 0;
      if (stars > previousStars) _bestStars[k] = stars;
    }

    _coins += reward;
    notifyListeners();

    return LevelResult(
      difficulty: difficulty,
      character: character,
      levelNumber: levelNumber,
      elapsedSeconds: elapsedSeconds,
      stars: stars,
      coinsEarned: reward,
      isNewBest: isNewBest,
    );
  }
}
