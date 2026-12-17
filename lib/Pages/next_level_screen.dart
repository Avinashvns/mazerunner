import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lottie/lottie.dart';
import 'package:mazerunner/Pages/game_screen.dart';
import 'package:mazerunner/Utilities/game_state.dart';
import 'package:mazerunner/Utilities/utilities.dart';
import 'package:mazerunner/models/game_config.dart';

class NextLevelScreen extends StatelessWidget {
  const NextLevelScreen({super.key, required this.result});

  final LevelResult result;

  void _shareChallenge(BuildContext context, bool hi) {
    final String modeName = result.difficulty.isDaily
        ? 'Daily Challenge'
        : '${result.difficulty.label} Lv ${result.levelNumber}';
    final String message =
        'Maine Maze Runner ($modeName) sirf ${formatElapsedSeconds(result.elapsedSeconds)} me ${result.stars} stars ke saath paar kiya! Kya tum mera record tod sakte ho?';

    Clipboard.setData(ClipboardData(text: message));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          hi
              ? 'चैलेंज कॉपी हो गया! WhatsApp पर पेस्ट करें।'
              : 'Challenge copied! Paste it on WhatsApp.',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final GameState state = GameState.instance;
    final bool hi = state.isHindi;
    final bool isDaily = result.difficulty.isDaily;
    final String headline = isDaily
        ? (hi ? 'डेली चैलेंज पूरा हुआ!' : 'Daily Challenge Done!')
        : GameDifficulty.ratingMessageForStars(result.stars, isHindi: hi);
    final int nextLevel = result.levelNumber + 1;

    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(gradient: AppColors.heroGradient),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(22),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 22,
                  vertical: 26,
                ),
                decoration: BoxDecoration(
                  color: AppColors.cardDark,
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(color: const Color(0xFF334155)),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (result.isNewBest)
                      Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0x33FBBF24),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: AppColors.gold),
                        ),
                        child: Text(
                          hi ? 'नया बेस्ट टाइम!' : 'NEW BEST TIME',
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.0,
                            color: AppColors.gold,
                          ),
                        ),
                      ),
                    Text(
                      headline,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      isDaily
                          ? '🔥 Streak: ${state.dailyStreak}d • ${state.todayKey}'
                          : '${result.difficulty.localizedLabel(hi)} • Level ${result.levelNumber} Cleared',
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF94A3B8),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 14),
                    SizedBox(
                      height: 155,
                      child: Lottie.asset(
                        result.stars == 3
                            ? 'assets/animations/ce.json'
                            : 'assets/animations/dog.json',
                        fit: BoxFit.contain,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(3, (index) {
                        final bool earned = index < result.stars;
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 6),
                          child: Icon(
                            earned
                                ? Icons.star_rounded
                                : Icons.star_outline_rounded,
                            size: index == 1 ? 50 : 40,
                            color: earned
                                ? AppColors.gold
                                : const Color(0xFF475569),
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.surfaceDark,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.timer_outlined,
                                color: AppColors.primary,
                                size: 19,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                formatElapsedSeconds(result.elapsedSeconds),
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w800,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 10),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.surfaceDark,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: const Color(0x66FBBF24),
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.monetization_on_rounded,
                                color: AppColors.gold,
                                size: 19,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                '+${result.coinsEarned}',
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w800,
                                  color: Color(0xFFFCD34D),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 22),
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
                            padding: const EdgeInsets.symmetric(vertical: 15),
                          ),
                          onPressed: () {
                            state.triggerSelectionHaptic();
                            if (isDaily) {
                              Navigator.of(context).pop();
                            } else {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute<void>(
                                  builder: (_) => GameScreen(
                                    difficulty: result.difficulty,
                                    character: result.character,
                                    levelNumber: nextLevel,
                                  ),
                                ),
                              );
                            }
                          },
                          icon: Icon(
                            isDaily
                                ? Icons.home_rounded
                                : Icons.arrow_forward_rounded,
                          ),
                          label: Text(
                            isDaily
                                ? (hi ? 'होम पर लौटें' : 'BACK TO HOME')
                                : (hi
                                    ? 'लेवल $nextLevel खेलें'
                                    : 'PLAY LEVEL $nextLevel'),
                            style: const TextStyle(
                              fontSize: 16.5,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF059669),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 13),
                        ),
                        onPressed: () => _shareChallenge(context, hi),
                        icon: const Icon(Icons.share_rounded, size: 18),
                        label: Text(
                          hi
                              ? 'चैलेंज शेयर करें (WhatsApp)'
                              : 'Share Challenge (WhatsApp)',
                          style: const TextStyle(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            style: OutlinedButton.styleFrom(
                              foregroundColor: const Color(0xFFCBD5E1),
                              side: const BorderSide(color: Color(0xFF334155)),
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                            onPressed: () {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute<void>(
                                  builder: (_) => GameScreen(
                                    difficulty: result.difficulty,
                                    character: result.character,
                                    levelNumber: result.levelNumber,
                                  ),
                                ),
                              );
                            },
                            icon: const Icon(Icons.replay_rounded, size: 18),
                            label: Text(hi ? 'फिर खेलें' : 'Replay'),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: OutlinedButton.icon(
                            style: OutlinedButton.styleFrom(
                              foregroundColor: const Color(0xFFCBD5E1),
                              side: const BorderSide(color: Color(0xFF334155)),
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                            onPressed: () => Navigator.of(context).pop(),
                            icon: const Icon(Icons.grid_view_rounded, size: 18),
                            label: Text(hi ? 'मोड्स' : 'Modes'),
                          ),
                        ),
                      ],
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
