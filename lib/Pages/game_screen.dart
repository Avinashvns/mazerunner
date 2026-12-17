import 'dart:async';

import 'package:flutter/material.dart';
import 'package:maze/maze.dart';
import 'package:mazerunner/Pages/gameover.dart';
import 'package:mazerunner/Pages/next_level_screen.dart';
import 'package:mazerunner/Utilities/game_state.dart';
import 'package:mazerunner/Utilities/utilities.dart';
import 'package:mazerunner/models/game_config.dart';

/// Unified gameplay screen supporting classic, Speed Rush, Dark, Coin & Daily modes.
class GameScreen extends StatefulWidget {
  const GameScreen({
    super.key,
    required this.difficulty,
    required this.character,
    required this.levelNumber,
  });

  final GameDifficulty difficulty;
  final GameCharacter character;
  final int levelNumber;

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  Timer? _timer;
  int _elapsedSeconds = 0;
  int _freezeSecondsLeft = 0;
  bool _isPaused = false;
  bool _hasFinished = false;
  int _mazeSeed = 0;

  late final MazeBoardTheme _theme;
  late final int _columns;
  late final int _rows;
  late final int _rushLimit;

  @override
  void initState() {
    super.initState();
    _theme = MazeBoardTheme.resolve(
      character: widget.character,
      level: widget.levelNumber,
    );
    _columns = widget.difficulty.columnsForLevel(widget.levelNumber);
    _rows = widget.difficulty.rowsForLevel(widget.levelNumber);
    _rushLimit = widget.difficulty.rushLimitSeconds(widget.levelNumber);
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted || _isPaused || _hasFinished) return;
      setState(() {
        if (_freezeSecondsLeft > 0) {
          _freezeSecondsLeft--;
          return;
        }
        _elapsedSeconds++;
        if (widget.difficulty.isCountdown && _elapsedSeconds >= _rushLimit) {
          _handleTimeUp();
        }
      });
    });
  }

  void _restartLevel() {
    GameState.instance.triggerSelectionHaptic();
    setState(() {
      _elapsedSeconds = 0;
      _freezeSecondsLeft = 0;
      _isPaused = false;
      _hasFinished = false;
      _mazeSeed++;
    });
    _startTimer();
  }

  void _useFreezePowerUp() {
    const int cost = 20;
    final GameState state = GameState.instance;
    if (!state.spendCoins(cost)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            state.isHindi
                ? 'फ़्रीज़ के लिए 20 कॉइन्स चाहिए!'
                : 'Need 20 coins for Time Freeze!',
          ),
          duration: const Duration(seconds: 1),
        ),
      );
      return;
    }
    setState(() {
      _freezeSecondsLeft += 5;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          state.isHindi
              ? '❄️ टाइमर 5 सेकंड के लिए रुक गया!'
              : '❄️ Timer frozen for 5 seconds!',
        ),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  Future<void> _handleTimeUp() async {
    _hasFinished = true;
    _timer?.cancel();
    final bool hi = GameState.instance.isHindi;

    final String? action = await showDialog<String>(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.cardDark,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: Text(
          hi ? 'समय समाप्त!' : "Time's Up!",
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w800,
          ),
        ),
        content: Text(
          hi
              ? 'बहुत करीब थे! फिर से कोशिश करें।'
              : 'So close! Try clearing this Speed Rush maze again.',
          style: const TextStyle(color: Color(0xFFCBD5E1)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop('exit'),
            child: Text(
              hi ? 'मेन्यू' : 'Quit',
              style: const TextStyle(color: Color(0xFFF87171)),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.of(context).pop('retry'),
            child: Text(hi ? 'फिर खेलें' : 'Try Again'),
          ),
        ],
      ),
    );

    if (!mounted) return;
    if (action == 'retry') {
      _restartLevel();
    } else {
      Navigator.of(context).pop();
    }
  }

  Future<void> _showPauseDialog() async {
    if (_hasFinished) return;
    final bool hi = GameState.instance.isHindi;
    setState(() {
      _isPaused = true;
    });

    final String? action = await showDialog<String>(
      context: context,
      barrierDismissible: true,
      builder: (context) {
        return AlertDialog(
          backgroundColor: AppColors.cardDark,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          title: Text(
            hi ? 'गेम रुका है' : 'Game Paused',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w800,
            ),
          ),
          content: Text(
            '${widget.difficulty.localizedLabel(hi)} • Level ${widget.levelNumber}/${widget.difficulty.totalLevels}\nTime: ${formatElapsedSeconds(_elapsedSeconds)}',
            style: const TextStyle(color: Color(0xFFCBD5E1), height: 1.5),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop('exit'),
              child: Text(
                hi ? 'मेन्यू' : 'Quit',
                style: const TextStyle(color: Color(0xFFF87171)),
              ),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop('restart'),
              child: Text(
                hi ? 'रीस्टार्ट' : 'Restart',
                style: const TextStyle(color: Color(0xFFFBBF24)),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),
              ),
              onPressed: () => Navigator.of(context).pop('resume'),
              child: Text(hi ? 'जारी रखें' : 'Resume'),
            ),
          ],
        );
      },
    );

    if (!mounted) return;
    if (action == 'exit') {
      Navigator.of(context).pop();
    } else if (action == 'restart') {
      _restartLevel();
    } else {
      setState(() {
        _isPaused = false;
      });
    }
  }

  void _handleFinish() {
    if (_hasFinished) return;
    _hasFinished = true;
    _timer?.cancel();

    final GameState state = GameState.instance;
    state.triggerSuccessHaptic();

    final LevelResult result = state.recordLevelCompletion(
      difficulty: widget.difficulty,
      character: widget.character,
      levelNumber: widget.levelNumber,
      elapsedSeconds: _elapsedSeconds,
    );

    final bool isFinal = widget.difficulty.isDaily ||
        widget.levelNumber >= widget.difficulty.totalLevels;

    if (!mounted) return;
    if (widget.difficulty.isDaily || !isFinal) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute<void>(
          builder: (_) => NextLevelScreen(result: result),
        ),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute<void>(
          builder: (_) => GameOver(
            difficulty: widget.difficulty,
            character: widget.character,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final GameState state = GameState.instance;
    final bool hi = state.isHindi;
    final double progress = widget.levelNumber / widget.difficulty.totalLevels;
    final int targetThreeStar =
        widget.difficulty.threeStarSeconds(widget.levelNumber);
    final int displaySeconds = widget.difficulty.isCountdown
        ? (_rushLimit - _elapsedSeconds).clamp(0, _rushLimit)
        : _elapsedSeconds;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (bool didPop, Object? result) {
        if (didPop) return;
        _showPauseDialog();
      },
      child: Scaffold(
        backgroundColor: AppColors.surfaceDark,
        body: SafeArea(
          child: Column(
            children: [
              // Top HUD
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
                child: Row(
                  children: [
                    IconButton(
                      tooltip: 'Pause',
                      onPressed: _showPauseDialog,
                      style: IconButton.styleFrom(
                        backgroundColor: AppColors.cardDark,
                        foregroundColor: Colors.white,
                      ),
                      icon: const Icon(Icons.pause_rounded),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 7,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: widget.difficulty.accentColor
                                      .withAlpha(45),
                                  borderRadius: BorderRadius.circular(7),
                                ),
                                child: Text(
                                  widget.difficulty.isDaily
                                      ? 'DAILY'
                                      : widget.difficulty.label.toUpperCase(),
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 0.7,
                                    color: widget.difficulty.accentColor,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                widget.difficulty.isDaily
                                    ? state.todayKey
                                    : 'Lv ${widget.levelNumber}/${widget.difficulty.totalLevels}',
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w800,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 5),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: LinearProgressIndicator(
                              value: progress,
                              minHeight: 5,
                              backgroundColor: AppColors.cardDark,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                widget.difficulty.accentColor,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.cardDark,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: _freezeSecondsLeft > 0
                              ? const Color(0xFF38BDF8)
                              : widget.difficulty.isCountdown &&
                                      displaySeconds <= 8
                                  ? const Color(0xFFEF4444)
                                  : const Color(0xFF334155),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            _freezeSecondsLeft > 0
                                ? Icons.ac_unit_rounded
                                : Icons.timer_outlined,
                            size: 15,
                            color: _freezeSecondsLeft > 0
                                ? const Color(0xFF38BDF8)
                                : AppColors.gold,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            formatElapsedSeconds(displaySeconds),
                            style: const TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 6),
                    IconButton(
                      tooltip: 'Restart',
                      onPressed: _restartLevel,
                      style: IconButton.styleFrom(
                        backgroundColor: AppColors.cardDark,
                        foregroundColor: Colors.white,
                      ),
                      icon: const Icon(Icons.refresh_rounded),
                    ),
                  ],
                ),
              ),

              // Buddy + target + Freeze power-up strip
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.cardDark,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ClipOval(
                            child: Image.asset(
                              widget.character.playerAsset,
                              width: 22,
                              height: 22,
                              fit: BoxFit.cover,
                            ),
                          ),
                          const SizedBox(width: 5),
                          const Icon(
                            Icons.arrow_forward_rounded,
                            size: 13,
                            color: Color(0xFF94A3B8),
                          ),
                          const SizedBox(width: 5),
                          ClipOval(
                            child: Image.asset(
                              widget.character.goalAsset,
                              width: 22,
                              height: 22,
                              fit: BoxFit.cover,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '3★ ≤ ${formatElapsedSeconds(targetThreeStar)}',
                            style: const TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFFE2E8F0),
                            ),
                          ),
                        ],
                      ),
                      AnimatedBuilder(
                        animation: state,
                        builder: (context, _) {
                          return InkWell(
                            onTap: _useFreezePowerUp,
                            borderRadius: BorderRadius.circular(10),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0x2638BDF8),
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: const Color(0x6638BDF8),
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(
                                    Icons.ac_unit_rounded,
                                    size: 13,
                                    color: Color(0xFF38BDF8),
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    hi ? 'फ़्रीज़ 20🪙' : 'Freeze 20🪙',
                                    style: const TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xFFBAE6FD),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),

              // Playable High-Contrast Maze Board (no outer SingleChildScrollView!)
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: widget.difficulty == GameDifficulty.dark
                          ? const Color(0xFFCBD5E1)
                          : _theme.boardBackground,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(
                        color: widget.difficulty == GameDifficulty.dark
                            ? const Color(0xFFA855F7)
                            : _theme.wallColor,
                        width: 3,
                      ),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x44000000),
                          blurRadius: 20,
                          offset: Offset(0, 10),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(21),
                      child: Padding(
                        padding: const EdgeInsets.all(6),
                        child: KeyedSubtree(
                          key: ValueKey<int>(_mazeSeed),
                          child: Maze(
                            player: MazeItem(
                              widget.character.playerAsset,
                              ImageType.asset,
                            ),
                            finish: MazeItem(
                              widget.character.goalAsset,
                              ImageType.asset,
                            ),
                            columns: _columns,
                            rows: _rows,
                            wallColor: _theme.wallColor,
                            wallThickness: widget.difficulty.wallThickness,
                            onFinish: _handleFinish,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
