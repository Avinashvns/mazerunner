import 'package:flutter/material.dart';

/// Represents a difficulty or special arcade mode.
enum GameDifficulty {
  easy(
    label: 'Easy',
    labelHi: 'आसान',
    tagline: 'Relaxed starter mazes',
    accentColor: Color(0xFF10B981),
    wallColor: Color(0xFF064E3B),
    boardColor: Color(0xFFECFDF5),
    wallThickness: 4.5,
    totalLevels: 10,
    baseCols: 4,
    baseRows: 5,
    isCountdown: false,
    isDaily: false,
  ),
  medium(
    label: 'Medium',
    labelHi: 'मध्यम',
    tagline: 'Balanced twists & turns',
    accentColor: Color(0xFFF59E0B),
    wallColor: Color(0xFF78350F),
    boardColor: Color(0xFFFFFBEB),
    wallThickness: 4.0,
    totalLevels: 10,
    baseCols: 7,
    baseRows: 9,
    isCountdown: false,
    isDaily: false,
  ),
  hard(
    label: 'Hard',
    labelHi: 'कठिन',
    tagline: 'Dense labyrinths for pros',
    accentColor: Color(0xFFEF4444),
    wallColor: Color(0xFF1E293B),
    boardColor: Color(0xFFF8FAFC),
    wallThickness: 3.5,
    totalLevels: 10,
    baseCols: 10,
    baseRows: 12,
    isCountdown: false,
    isDaily: false,
  ),
  rush(
    label: 'Speed Rush',
    labelHi: 'स्पीड रश',
    tagline: 'Beat the countdown timer',
    accentColor: Color(0xFF06B6D4),
    wallColor: Color(0xFF164E63),
    boardColor: Color(0xFFECFEFF),
    wallThickness: 4.0,
    totalLevels: 8,
    baseCols: 6,
    baseRows: 8,
    isCountdown: true,
    isDaily: false,
  ),
  dark(
    label: 'Dark Maze',
    labelHi: 'डार्क मेज़',
    tagline: 'Lantern-glow challenge',
    accentColor: Color(0xFFA855F7),
    wallColor: Color(0xFF4C1D95),
    boardColor: Color(0xFFF5F3FF),
    wallThickness: 4.0,
    totalLevels: 8,
    baseCols: 6,
    baseRows: 7,
    isCountdown: false,
    isDaily: false,
  ),
  coins(
    label: 'Coin Rush',
    labelHi: 'कॉइन रश',
    tagline: 'Bonus coin rewards mode',
    accentColor: Color(0xFFEAB308),
    wallColor: Color(0xFF713F12),
    boardColor: Color(0xFFFEFCE8),
    wallThickness: 4.0,
    totalLevels: 8,
    baseCols: 6,
    baseRows: 8,
    isCountdown: false,
    isDaily: false,
  ),
  daily(
    label: 'Daily Challenge',
    labelHi: 'डेली चैलेंज',
    tagline: 'Fresh puzzle every day (+50 coins)',
    accentColor: Color(0xFFF97316),
    wallColor: Color(0xFF7C2D12),
    boardColor: Color(0xFFFFF7ED),
    wallThickness: 4.0,
    totalLevels: 1,
    baseCols: 8,
    baseRows: 10,
    isCountdown: false,
    isDaily: true,
  );

  const GameDifficulty({
    required this.label,
    required this.labelHi,
    required this.tagline,
    required this.accentColor,
    required this.wallColor,
    required this.boardColor,
    required this.wallThickness,
    required this.totalLevels,
    required this.baseCols,
    required this.baseRows,
    required this.isCountdown,
    required this.isDaily,
  });

  final String label;
  final String labelHi;
  final String tagline;
  final Color accentColor;
  final Color wallColor;
  final Color boardColor;
  final double wallThickness;
  final int totalLevels;
  final int baseCols;
  final int baseRows;
  final bool isCountdown;
  final bool isDaily;

  String localizedLabel(bool isHindi) => isHindi ? labelHi : label;

  /// Standard modes shown in the mode selector grid (excluding Daily).
  static List<GameDifficulty> get selectableModes =>
      GameDifficulty.values.where((m) => !m.isDaily).toList();

  int columnsForLevel(int level) {
    final int safe = level.clamp(1, totalLevels);
    return baseCols + ((safe - 1) ~/ 2);
  }

  int rowsForLevel(int level) {
    final int safe = level.clamp(1, totalLevels);
    return baseRows + ((safe - 1) ~/ 2);
  }

  String get gridRangeLabel =>
      '${columnsForLevel(1)}×${rowsForLevel(1)} → ${columnsForLevel(totalLevels)}×${rowsForLevel(totalLevels)}';

  int threeStarSeconds(int level) {
    final int cells = columnsForLevel(level) * rowsForLevel(level);
    return (cells * 0.45).round().clamp(7, 55);
  }

  int twoStarSeconds(int level) {
    final int cells = columnsForLevel(level) * rowsForLevel(level);
    return (cells * 0.85).round().clamp(14, 110);
  }

  int rushLimitSeconds(int level) {
    final int cells = columnsForLevel(level) * rowsForLevel(level);
    return (cells * 0.72).round().clamp(18, 75);
  }

  int calculateStars(int level, int elapsedSeconds) {
    if (isCountdown) {
      final int limit = rushLimitSeconds(level);
      final int left = limit - elapsedSeconds;
      if (left >= (limit * 0.35)) return 3;
      if (left >= (limit * 0.12)) return 2;
      return 1;
    }
    if (elapsedSeconds <= threeStarSeconds(level)) return 3;
    if (elapsedSeconds <= twoStarSeconds(level)) return 2;
    return 1;
  }

  static String ratingMessageForStars(int stars, {bool isHindi = false}) {
    if (isHindi) {
      switch (stars) {
        case 3:
          return 'ज़बरदस्त रफ़्तार!';
        case 2:
          return 'बहुत बढ़िया!';
        default:
          return 'लेवल पार हो गया!';
      }
    }
    switch (stars) {
      case 3:
        return 'Lightning Fast!';
      case 2:
        return 'Great Run!';
      default:
        return 'Maze Cleared!';
    }
  }
}

/// Playable buddies — 3 realistic Desi packs + 3 classic favorites.
enum GameCharacter {
  banaras(
    id: 'banaras',
    name: 'Banaras Gali',
    description: 'Diya → Ghat Temple',
    playerAsset: 'assets/images/diya.png',
    goalAsset: 'assets/images/temple.png',
    accentColor: Color(0xFFEA580C),
    isDesi: true,
    boardBg: Color(0xFFFFFBEB),
    boardWall: Color(0xFF78350F),
  ),
  cricket(
    id: 'cricket',
    name: 'Gully Cricket',
    description: 'Bat & Ball → Trophy',
    playerAsset: 'assets/images/cricket_bat.png',
    goalAsset: 'assets/images/cricket_trophy.png',
    accentColor: Color(0xFF16A34A),
    isDesi: true,
    boardBg: Color(0xFFECFDF5),
    boardWall: Color(0xFF14532D),
  ),
  mithai(
    id: 'mithai',
    name: 'Mithai Run',
    description: 'Laddu → Festive Thali',
    playerAsset: 'assets/images/laddu.png',
    goalAsset: 'assets/images/thali.png',
    accentColor: Color(0xFFDB2777),
    isDesi: true,
    boardBg: Color(0xFFFFF1F2),
    boardWall: Color(0xFF881337),
  ),
  dog(
    id: 'dog',
    name: 'Pup & Bone',
    description: 'Bone → Hungry Pup',
    playerAsset: 'assets/images/bone.png',
    goalAsset: 'assets/images/dog.png',
    accentColor: Color(0xFFFF6B4A),
    isDesi: false,
    boardBg: Color(0xFFF0FDF4),
    boardWall: Color(0xFF14532D),
  ),
  cat(
    id: 'cat',
    name: 'Kitty & Fish',
    description: 'Fish → Cute Cat',
    playerAsset: 'assets/images/fish.png',
    goalAsset: 'assets/images/cat.png',
    accentColor: Color(0xFF0EA5E9),
    isDesi: false,
    boardBg: Color(0xFFEFF6FF),
    boardWall: Color(0xFF1E3A8A),
  ),
  ball(
    id: 'ball',
    name: 'Playful Ball',
    description: 'Football → Pup',
    playerAsset: 'assets/images/football.png',
    goalAsset: 'assets/images/dog.png',
    accentColor: Color(0xFF8B5CF6),
    isDesi: false,
    boardBg: Color(0xFFF5F3FF),
    boardWall: Color(0xFF4C1D95),
  );

  const GameCharacter({
    required this.id,
    required this.name,
    required this.description,
    required this.playerAsset,
    required this.goalAsset,
    required this.accentColor,
    required this.isDesi,
    required this.boardBg,
    required this.boardWall,
  });

  final String id;
  final String name;
  final String description;
  final String playerAsset;
  final String goalAsset;
  final Color accentColor;
  final bool isDesi;
  final Color boardBg;
  final Color boardWall;
}

class MazeBoardTheme {
  const MazeBoardTheme({
    required this.boardBackground,
    required this.wallColor,
  });

  final Color boardBackground;
  final Color wallColor;

  static const List<MazeBoardTheme> palettes = [
    MazeBoardTheme(boardBackground: Color(0xFFF0FDF4), wallColor: Color(0xFF14532D)),
    MazeBoardTheme(boardBackground: Color(0xFFEFF6FF), wallColor: Color(0xFF1E3A8A)),
    MazeBoardTheme(boardBackground: Color(0xFFFFF7ED), wallColor: Color(0xFF7C2D12)),
    MazeBoardTheme(boardBackground: Color(0xFFF5F3FF), wallColor: Color(0xFF4C1D95)),
    MazeBoardTheme(boardBackground: Color(0xFFFFF1F2), wallColor: Color(0xFF881337)),
    MazeBoardTheme(boardBackground: Color(0xFFECFEFF), wallColor: Color(0xFF164E63)),
  ];

  static MazeBoardTheme resolve({
    required GameCharacter character,
    required int level,
  }) {
    if (character.isDesi) {
      return MazeBoardTheme(
        boardBackground: character.boardBg,
        wallColor: character.boardWall,
      );
    }
    final int idx = (level - 1) % palettes.length;
    return palettes[idx < 0 ? 0 : idx];
  }
}

class LevelResult {
  const LevelResult({
    required this.difficulty,
    required this.character,
    required this.levelNumber,
    required this.elapsedSeconds,
    required this.stars,
    required this.coinsEarned,
    required this.isNewBest,
  });

  final GameDifficulty difficulty;
  final GameCharacter character;
  final int levelNumber;
  final int elapsedSeconds;
  final int stars;
  final int coinsEarned;
  final bool isNewBest;
}
