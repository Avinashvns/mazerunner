import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:mazerunner/Pages/game_mode.dart';
import 'package:mazerunner/Pages/game_screen.dart';
import 'package:mazerunner/Utilities/game_state.dart';
import 'package:mazerunner/Utilities/utilities.dart';
import 'package:mazerunner/models/game_config.dart';

class GameOver extends StatelessWidget {
  const GameOver({
    super.key,
    required this.difficulty,
    required this.character,
  });

  final GameDifficulty difficulty;
  final GameCharacter character;

  @override
  Widget build(BuildContext context) {
    final GameState state = GameState.instance;
    final bool hi = state.isHindi;
    final int earnedStars = state.starsForDifficulty(difficulty);
    final int maxStars = difficulty.totalLevels * 3;
    final int totalSeconds = state.totalBestTimeForDifficulty(difficulty);

    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(gradient: AppColors.heroGradient),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 28,
                ),
                decoration: BoxDecoration(
                  color: AppColors.cardDark,
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(color: const Color(0xFF334155)),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: difficulty.accentColor.withAlpha(45),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        '${difficulty.label.toUpperCase()} MASTER',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.2,
                          color: difficulty.accentColor,
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      hi ? 'मोड पूरा हुआ!' : 'Mode Completed!',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      hi
                          ? '${character.name} के साथ सभी ${difficulty.totalLevels} लेवल्स पार!'
                          : 'You cleared all ${difficulty.totalLevels} mazes with ${character.name}.',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 14.5,
                        color: Color(0xFF94A3B8),
                      ),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      height: 185,
                      child: Lottie.asset(
                        'assets/animations/boom.json',
                        fit: BoxFit.contain,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: _SummaryStat(
                            icon: Icons.star_rounded,
                            iconColor: AppColors.gold,
                            value: '$earnedStars / $maxStars',
                            label: hi ? 'स्टार्स' : 'Stars Earned',
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _SummaryStat(
                            icon: Icons.timer_outlined,
                            iconColor: AppColors.primary,
                            value: formatElapsedSeconds(totalSeconds),
                            label: hi ? 'बेस्ट समय' : 'Best Total Time',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: AppColors.accentGradient,
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            shadowColor: Colors.transparent,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                          ),
                          onPressed: () {
                            Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute<void>(
                                builder: (_) => const GameMode(),
                              ),
                              (route) => route.isFirst,
                            );
                          },
                          icon: const Icon(Icons.explore_rounded),
                          label: Text(
                            hi ? 'दूसरा मोड चुनें' : 'CHOOSE ANOTHER MODE',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.6,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xFFCBD5E1),
                          side: const BorderSide(color: Color(0xFF334155)),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute<void>(
                              builder: (_) => GameScreen(
                                difficulty: difficulty,
                                character: character,
                                levelNumber: 1,
                              ),
                            ),
                          );
                        },
                        icon: const Icon(Icons.replay_rounded),
                        label: Text(
                          hi
                              ? '${difficulty.localizedLabel(true)} फिर खेलें'
                              : 'Replay ${difficulty.label}',
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SummaryStat extends StatelessWidget {
  const _SummaryStat({
    required this.icon,
    required this.iconColor,
    required this.value,
    required this.label,
  });

  final IconData icon;
  final Color iconColor;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
      decoration: BoxDecoration(
        color: AppColors.surfaceDark,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Icon(icon, color: iconColor, size: 24),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(
              fontSize: 11.5,
              color: Color(0xFF94A3B8),
            ),
          ),
        ],
      ),
    );
  }
}
