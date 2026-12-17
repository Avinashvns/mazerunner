import 'package:flutter/material.dart';
import 'package:mazerunner/Pages/game_screen.dart';
import 'package:mazerunner/Utilities/game_state.dart';
import 'package:mazerunner/Utilities/utilities.dart';
import 'package:mazerunner/models/game_config.dart';

class GameMode extends StatelessWidget {
  const GameMode({super.key});

  void _openLevelPicker(
    BuildContext context,
    GameDifficulty difficulty,
    GameCharacter character,
    GameState state,
  ) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.cardDark,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${difficulty.localizedLabel(state.isHindi)} — ${state.isHindi ? "लेवल चुनें" : "Select Level"}',
                style: const TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 16),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 5,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 0.95,
                ),
                itemCount: difficulty.totalLevels,
                itemBuilder: (context, idx) {
                  final int lv = idx + 1;
                  final int stars = state.bestStarsFor(difficulty, lv);
                  return InkWell(
                    onTap: () {
                      Navigator.of(context).pop();
                      Navigator.push(
                        context,
                        MaterialPageRoute<void>(
                          builder: (_) => GameScreen(
                            difficulty: difficulty,
                            character: character,
                            levelNumber: lv,
                          ),
                        ),
                      );
                    },
                    borderRadius: BorderRadius.circular(14),
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColors.surfaceDark,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: stars > 0
                              ? difficulty.accentColor
                              : const Color(0xFF334155),
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '$lv',
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(3, (sIdx) {
                              return Icon(
                                sIdx < stars
                                    ? Icons.star_rounded
                                    : Icons.star_outline_rounded,
                                size: 11,
                                color: sIdx < stars
                                    ? AppColors.gold
                                    : const Color(0xFF475569),
                              );
                            }),
                          ),
                        ],
                      ),
                    ),
                  );
                },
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
              final GameDifficulty activeDifficulty = state.selectedDifficulty;
              final GameCharacter activeCharacter = state.selectedCharacter;

              return Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(12, 10, 16, 6),
                    child: Row(
                      children: [
                        IconButton(
                          onPressed: () => Navigator.of(context).pop(),
                          icon: const Icon(
                            Icons.arrow_back_ios_new_rounded,
                            color: Colors.white,
                          ),
                        ),
                        Expanded(
                          child: Text(
                            hi ? 'अपना गेम चुनें' : 'Setup Your Run',
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.cardDark,
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.monetization_on_rounded,
                                color: Color(0xFFFCD34D),
                                size: 15,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                '${state.coins}',
                                style: const TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                hi ? 'मोड चुनें (6)' : 'CHOOSE MODE (6)',
                                style: const TextStyle(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 1.2,
                                  color: Color(0xFF94A3B8),
                                ),
                              ),
                              TextButton(
                                onPressed: () => _openLevelPicker(
                                  context,
                                  activeDifficulty,
                                  activeCharacter,
                                  state,
                                ),
                                child: Text(
                                  hi ? 'लेवल चुनें →' : 'Pick Level →',
                                  style: const TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFFFCD34D),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          ...GameDifficulty.selectableModes.map((difficulty) {
                            final bool isSelected =
                                difficulty == activeDifficulty;
                            final int earnedStars =
                                state.starsForDifficulty(difficulty);
                            final int maxStars = difficulty.totalLevels * 3;
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: _DifficultyCard(
                                difficulty: difficulty,
                                isHindi: hi,
                                isSelected: isSelected,
                                earnedStars: earnedStars,
                                maxStars: maxStars,
                                onTap: () => state.selectDifficulty(difficulty),
                              ),
                            );
                          }),
                          const SizedBox(height: 14),
                          Text(
                            hi
                                ? 'देसी व क्लासिक बडीज़ (6)'
                                : 'DESI & CLASSIC BUDDIES (6)',
                            style: const TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1.2,
                              color: Color(0xFF94A3B8),
                            ),
                          ),
                          const SizedBox(height: 10),
                          GridView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 10,
                              mainAxisSpacing: 10,
                              childAspectRatio: 1.62,
                            ),
                            itemCount: GameCharacter.values.length,
                            itemBuilder: (context, idx) {
                              final GameCharacter ch =
                                  GameCharacter.values[idx];
                              return _CharacterTile(
                                character: ch,
                                isSelected: ch == activeCharacter,
                                onTap: () => state.selectCharacter(ch),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 18),
                    child: SizedBox(
                      width: double.infinity,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: AppColors.accentGradient,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: const [
                            BoxShadow(
                              color: Color(0x55EF4444),
                              blurRadius: 18,
                              offset: Offset(0, 8),
                            ),
                          ],
                        ),
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            shadowColor: Colors.transparent,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                          ),
                          onPressed: () {
                            state.triggerSelectionHaptic();
                            Navigator.push(
                              context,
                              MaterialPageRoute<void>(
                                builder: (_) => GameScreen(
                                  difficulty: activeDifficulty,
                                  character: activeCharacter,
                                  levelNumber: 1,
                                ),
                              ),
                            );
                          },
                          icon: const Icon(
                            Icons.rocket_launch_rounded,
                            size: 20,
                          ),
                          label: Text(
                            hi
                                ? '${activeDifficulty.localizedLabel(true)} शुरू करें'
                                : 'START ${activeDifficulty.label.toUpperCase()}',
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.8,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _DifficultyCard extends StatelessWidget {
  const _DifficultyCard({
    required this.difficulty,
    required this.isHindi,
    required this.isSelected,
    required this.earnedStars,
    required this.maxStars,
    required this.onTap,
  });

  final GameDifficulty difficulty;
  final bool isHindi;
  final bool isSelected;
  final int earnedStars;
  final int maxStars;
  final VoidCallback onTap;

  IconData _modeIcon() {
    switch (difficulty) {
      case GameDifficulty.easy:
        return Icons.sentiment_satisfied_alt_rounded;
      case GameDifficulty.medium:
        return Icons.bolt_rounded;
      case GameDifficulty.hard:
        return Icons.local_fire_department_rounded;
      case GameDifficulty.rush:
        return Icons.timer_rounded;
      case GameDifficulty.dark:
        return Icons.flashlight_on_rounded;
      case GameDifficulty.coins:
        return Icons.monetization_on_rounded;
      case GameDifficulty.daily:
        return Icons.calendar_today_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.cardDark : const Color(0xAA0F172A),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: isSelected
                ? difficulty.accentColor
                : const Color(0xFF334155),
            width: isSelected ? 2.2 : 1.0,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: difficulty.accentColor.withAlpha(45),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                _modeIcon(),
                color: difficulty.accentColor,
                size: 22,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        difficulty.localizedLabel(isHindi),
                        style: const TextStyle(
                          fontSize: 15.5,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF334155),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          '${difficulty.totalLevels} Lv',
                          style: const TextStyle(
                            fontSize: 10.5,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFFE2E8F0),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${difficulty.tagline} • ${difficulty.gridRangeLabel}',
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 11.5,
                      color: Color(0xFF94A3B8),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 6),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.star_rounded,
                      size: 14,
                      color: AppColors.gold,
                    ),
                    const SizedBox(width: 2),
                    Text(
                      '$earnedStars/$maxStars',
                      style: const TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Icon(
                  isSelected
                      ? Icons.check_circle_rounded
                      : Icons.radio_button_unchecked_rounded,
                  color: isSelected
                      ? difficulty.accentColor
                      : const Color(0xFF475569),
                  size: 18,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _CharacterTile extends StatelessWidget {
  const _CharacterTile({
    required this.character,
    required this.isSelected,
    required this.onTap,
  });

  final GameCharacter character;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.cardDark : const Color(0xAA0F172A),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: isSelected
                ? character.accentColor
                : const Color(0xFF334155),
            width: isSelected ? 2.2 : 1.0,
          ),
        ),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  children: [
                    ClipOval(
                      child: Image.asset(
                        character.playerAsset,
                        width: 38,
                        height: 38,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 6),
                    const Icon(
                      Icons.arrow_forward_rounded,
                      size: 14,
                      color: Color(0xFF64748B),
                    ),
                    const SizedBox(width: 6),
                    ClipOval(
                      child: Image.asset(
                        character.goalAsset,
                        width: 38,
                        height: 38,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  character.name,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
                Text(
                  character.description,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 10.5,
                    color: Color(0xFF94A3B8),
                  ),
                ),
              ],
            ),
            if (character.isDesi)
              Positioned(
                top: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.gold,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    'DESI',
                    style: TextStyle(
                      fontSize: 8.5,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
