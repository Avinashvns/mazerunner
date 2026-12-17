import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:mazerunner/Pages/game_mode.dart';
import 'package:mazerunner/Pages/game_screen.dart';
import 'package:mazerunner/Utilities/game_state.dart';
import 'package:mazerunner/Utilities/utilities.dart';
import 'package:mazerunner/models/game_config.dart';

class StartGame extends StatelessWidget {
  const StartGame({super.key});

  void _showHowToPlay(BuildContext context, bool isHindi) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.cardDark,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Center(
                child: SizedBox(
                  width: 44,
                  height: 5,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: Color(0xFF475569),
                      borderRadius: BorderRadius.all(Radius.circular(4)),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                isHindi ? 'कैसे खेलें' : 'How to Play',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 16),
              _RuleRow(
                icon: Icons.touch_app_rounded,
                title: isHindi ? 'खींचें और बढ़ें' : 'Drag to Move',
                subtitle: isHindi
                    ? 'अपने दीया/बैट/लड्डू को स्वाइप या ड्रैग करके लक्ष्य तक पहुँचाएँ।'
                    : 'Swipe or drag your buddy smoothly along open paths.',
              ),
              const SizedBox(height: 12),
              _RuleRow(
                icon: Icons.local_fire_department_rounded,
                title: isHindi ? 'डेली चैलेंज' : 'Daily Challenge',
                subtitle: isHindi
                    ? 'हर रोज़ नया पज़ल पूरा करें, स्ट्रीक बढ़ाएँ और +50 कॉइन्स पाएँ।'
                    : 'Clear a fresh puzzle every day to grow your streak and earn +50 coins.',
              ),
              const SizedBox(height: 12),
              _RuleRow(
                icon: Icons.ac_unit_rounded,
                title: isHindi ? 'टाइम फ़्रीज़ पावर-अप' : 'Time Freeze Power-up',
                subtitle: isHindi
                    ? 'गेम के दौरान 20 कॉइन्स में 5 सेकंड के लिए टाइमर रोकें।'
                    : 'Spend 20 coins during gameplay to freeze the clock for 5 seconds.',
              ),
            ],
          ),
        );
      },
    );
  }

  void _showAboutSheet(BuildContext context, bool isHindi) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.cardDark,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Center(
                child: SizedBox(
                  width: 44,
                  height: 5,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: Color(0xFF475569),
                      borderRadius: BorderRadius.all(Radius.circular(4)),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                isHindi ? 'Maze Runner के बारे में' : 'About Maze Runner',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                isHindi
                    ? 'Maze Runner India Edition में 6 मोड्स, Daily Challenge, 54+ लेवल्स, और 3 देसी 3D थीम्स (Banaras Gali, Gully Cricket, Mithai Run) शामिल हैं।'
                    : 'Maze Runner India Edition features 6 modes, Daily Challenge, 54+ progressive levels, and 3 realistic Desi themes (Banaras Gali, Gully Cricket, Mithai Run).',
                style: const TextStyle(
                  fontSize: 14.5,
                  height: 1.5,
                  color: Color(0xFFCBD5E1),
                ),
              ),
              const SizedBox(height: 14),
              const Text(
                'Privacy Summary',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'This game does not collect, track, or share any personal data. All gameplay runs offline on your device.',
                style: TextStyle(
                  fontSize: 13.5,
                  height: 1.45,
                  color: Color(0xFF94A3B8),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final GameState state = GameState.instance;

    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(gradient: AppColors.heroGradient),
        child: SafeArea(
          child: AnimatedBuilder(
            animation: state,
            builder: (context, _) {
              final bool hi = state.isHindi;

              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                child: Column(
                  children: [
                    // Top status chips + language + haptics toggle
                    Row(
                      children: [
                        _TopChip(
                          icon: Icons.star_rounded,
                          iconColor: AppColors.gold,
                          text: '${state.totalStars}',
                        ),
                        const SizedBox(width: 6),
                        _TopChip(
                          icon: Icons.monetization_on_rounded,
                          iconColor: const Color(0xFFFCD34D),
                          text: '${state.coins}',
                        ),
                        const SizedBox(width: 6),
                        _TopChip(
                          icon: Icons.local_fire_department_rounded,
                          iconColor: const Color(0xFFFB923C),
                          text: '${state.dailyStreak}d',
                        ),
                        const Spacer(),
                        InkWell(
                          onTap: state.toggleLanguage,
                          borderRadius: BorderRadius.circular(20),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 7,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.cardDark,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: const Color(0xFF334155),
                              ),
                            ),
                            child: Text(
                              hi ? 'EN' : 'हिंदी',
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w800,
                                color: Color(0xFFFCD34D),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        IconButton(
                          tooltip: state.hapticsEnabled
                              ? 'Vibration On'
                              : 'Vibration Off',
                          onPressed: state.toggleHaptics,
                          style: IconButton.styleFrom(
                            backgroundColor: AppColors.cardDark,
                            foregroundColor: state.hapticsEnabled
                                ? AppColors.primary
                                : const Color(0xFF64748B),
                          ),
                          icon: Icon(
                            state.hapticsEnabled
                                ? Icons.vibration_rounded
                                : Icons.smartphone_rounded,
                            size: 20,
                          ),
                        ),
                      ],
                    ),
                    const Spacer(flex: 2),
                    // Brand emblem
                    Container(
                      width: 126,
                      height: 126,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(32),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x55FF5A3D),
                            blurRadius: 34,
                            offset: Offset(0, 12),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(32),
                        child: Image.asset(
                          'assets/images/logo.png',
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0x33F59E0B),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: const Color(0x66FBBF24)),
                      ),
                      child: const Text(
                        'INDIA EDITION',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.4,
                          color: Color(0xFFFDE68A),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      height: 44,
                      child: DefaultTextStyle(
                        style: const TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                          letterSpacing: 0.8,
                        ),
                        child: AnimatedTextKit(
                          animatedTexts: [
                            FadeAnimatedText(
                              'Maze Runner',
                              duration: const Duration(milliseconds: 2400),
                            ),
                            FadeAnimatedText(
                              hi ? 'देसी मेज़ एडवेंचर' : 'Desi Maze Adventure',
                              duration: const Duration(milliseconds: 2200),
                            ),
                          ],
                          repeatForever: true,
                          pause: const Duration(milliseconds: 300),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      hi
                          ? 'देसी थीम्स, डेली चैलेंज और 54+ मज़ेदार लेवल्स।'
                          : 'Desi themes, Daily Challenge & 54+ progressive mazes.',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 14.5,
                        height: 1.45,
                        color: Color(0xFFCBD5E1),
                      ),
                    ),
                    const Spacer(flex: 2),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _MiniStatPill(value: '7', label: 'Modes'),
                        _MiniStatPill(value: '54+', label: 'Levels'),
                        _MiniStatPill(value: '6', label: 'Buddies'),
                      ],
                    ),
                    const SizedBox(height: 22),
                    // Daily Challenge CTA
                    SizedBox(
                      width: double.infinity,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: AppColors.desiGradient,
                          borderRadius: BorderRadius.circular(18),
                          boxShadow: const [
                            BoxShadow(
                              color: Color(0x55EA580C),
                              blurRadius: 16,
                              offset: Offset(0, 6),
                            ),
                          ],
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
                            Navigator.push(
                              context,
                              MaterialPageRoute<void>(
                                builder: (_) => GameScreen(
                                  difficulty: GameDifficulty.daily,
                                  character: state.selectedCharacter,
                                  levelNumber: 1,
                                ),
                              ),
                            );
                          },
                          icon: const Icon(
                            Icons.local_fire_department_rounded,
                            size: 22,
                          ),
                          label: Text(
                            state.isDailyCompletedToday
                                ? (hi
                                    ? 'डेली चैलेंज फिर खेलें ✓'
                                    : 'REPLAY DAILY CHALLENGE ✓')
                                : (hi
                                    ? 'डेली चैलेंज (+50 कॉइन्स)'
                                    : 'DAILY CHALLENGE (+50 COINS)'),
                            style: const TextStyle(
                              fontSize: 14.5,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.6,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    // Primary Play Button
                    SizedBox(
                      width: double.infinity,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: AppColors.accentGradient,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: const [
                            BoxShadow(
                              color: Color(0x66EF4444),
                              blurRadius: 20,
                              offset: Offset(0, 8),
                            ),
                          ],
                        ),
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            shadowColor: Colors.transparent,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 17),
                          ),
                          onPressed: () {
                            state.triggerSelectionHaptic();
                            Navigator.push(
                              context,
                              MaterialPageRoute<void>(
                                builder: (_) => const GameMode(),
                              ),
                            );
                          },
                          icon: const Icon(Icons.play_arrow_rounded, size: 28),
                          label: Text(
                            hi ? 'अभी खेलें' : 'PLAY NOW',
                            style: const TextStyle(
                              fontSize: 19,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1.0,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        TextButton.icon(
                          onPressed: () => _showHowToPlay(context, hi),
                          icon: const Icon(
                            Icons.help_outline_rounded,
                            size: 18,
                            color: Color(0xFFCBD5E1),
                          ),
                          label: Text(
                            hi ? 'कैसे खेलें' : 'How to Play',
                            style: const TextStyle(color: Color(0xFFCBD5E1)),
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Text(
                          '•',
                          style: TextStyle(color: Color(0xFF475569)),
                        ),
                        const SizedBox(width: 12),
                        TextButton.icon(
                          onPressed: () => _showAboutSheet(context, hi),
                          icon: const Icon(
                            Icons.info_outline_rounded,
                            size: 18,
                            color: Color(0xFFCBD5E1),
                          ),
                          label: Text(
                            hi ? 'प्राइवेसी' : 'Privacy',
                            style: const TextStyle(color: Color(0xFFCBD5E1)),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _TopChip extends StatelessWidget {
  const _TopChip({
    required this.icon,
    required this.iconColor,
    required this.text,
  });

  final IconData icon;
  final Color iconColor;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.cardDark,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFF334155)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: iconColor, size: 15),
          const SizedBox(width: 4),
          Text(
            text,
            style: const TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}

class _MiniStatPill extends StatelessWidget {
  const _MiniStatPill({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 92,
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.cardDark,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF334155)),
      ),
      child: Column(
        children: [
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

class _RuleRow extends StatelessWidget {
  const _RuleRow({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: const Color(0x26FF5A3D),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: AppColors.primary, size: 22),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: const TextStyle(
                  fontSize: 13.5,
                  color: Color(0xFF94A3B8),
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
