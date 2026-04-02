import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../data/solo_store.dart';
import '../../games/game2048/game2048_engine.dart';
import '../../games/game2048/game2048_types.dart';
import '../../models/game_type.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/app_scaffold.dart';
import '../../widgets/pill_chip.dart';

class Solo2048Screen extends StatefulWidget {
  const Solo2048Screen({super.key});

  @override
  State<Solo2048Screen> createState() => _Solo2048ScreenState();
}

class _Solo2048ScreenState extends State<Solo2048Screen> {
  final _engine = Game2048Engine();
  bool _savedGameOverRecord = false;

  void _restart() {
    setState(() {
      _engine.reset();
      _savedGameOverRecord = false;
    });
  }

  void _tryMove(Game2048Direction dir) {
    if (_engine.isGameOver) {
      _maybeSaveGameOver();
      return;
    }

    final res = _engine.move(dir);
    if (!res.moved) return;

    setState(() {});
    if (_engine.isGameOver) {
      _maybeSaveGameOver();
    }
  }

  void _maybeSaveGameOver() {
    if (_savedGameOverRecord) return;
    _savedGameOverRecord = true;
    soloStore.addScore(GameTypeId.game2048, _engine.score);
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent) return KeyEventResult.ignored;
    final key = event.logicalKey;

    if (key == LogicalKeyboardKey.arrowLeft ||
        key == LogicalKeyboardKey.keyA) {
      _tryMove(Game2048Direction.left);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowRight ||
        key == LogicalKeyboardKey.keyD) {
      _tryMove(Game2048Direction.right);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowUp ||
        key == LogicalKeyboardKey.keyW) {
      _tryMove(Game2048Direction.up);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowDown ||
        key == LogicalKeyboardKey.keyS) {
      _tryMove(Game2048Direction.down);
      return KeyEventResult.handled;
    }

    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final best = soloStore.best(GameTypeId.game2048)?.score ?? 0;

    return AppScaffold(
      title: '2048',
      actions: [
        IconButton(
          tooltip: '재시작',
          onPressed: _restart,
          icon: const Icon(Icons.refresh_rounded),
        ),
      ],
      body: Focus(
        autofocus: true,
        onKeyEvent: _onKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                PillChip(label: '개인모드', color: cs.secondary),
                const SizedBox(width: AppTokens.s8),
                PillChip(label: '2048', color: cs.primary),
                const Spacer(),
                if (_engine.isGameOver)
                  PillChip(label: 'GAME OVER', color: cs.error),
              ],
            ),
            const SizedBox(height: AppTokens.s12),
            Row(
              children: [
                _ScoreCard(label: 'SCORE', value: _engine.score),
                const SizedBox(width: AppTokens.s12),
                _ScoreCard(label: 'BEST', value: best),
              ],
            ),
            const SizedBox(height: AppTokens.s12),
            Expanded(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 520),
                  child: AspectRatio(
                    aspectRatio: 1,
                    child: _SwipeSurface(
                      onDirection: _tryMove,
                      child: _BoardGrid(board: _engine.board),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppTokens.s12),
            Text(
              '스와이프(모바일) 또는 방향키/WASD(웹)로 이동합니다.',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: cs.onSurface.withValues(alpha: AppTokens.oMutedText),
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ScoreCard extends StatelessWidget {
  final String label;
  final int value;

  const _ScoreCard({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppTokens.s12,
          vertical: AppTokens.s10,
        ),
        decoration: BoxDecoration(
          color: Theme.of(context).cardTheme.color,
          borderRadius: const BorderRadius.all(Radius.circular(AppTokens.rControl)),
          border: Border.all(
            color: cs.onSurface.withValues(alpha: AppTokens.oBorder),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: cs.onSurface.withValues(alpha: AppTokens.oMutedText),
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.8,
                  ),
            ),
            const SizedBox(height: 6),
            Text(
              value.toString(),
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w900,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SwipeSurface extends StatefulWidget {
  final Widget child;
  final void Function(Game2048Direction) onDirection;

  const _SwipeSurface({required this.child, required this.onDirection});

  @override
  State<_SwipeSurface> createState() => _SwipeSurfaceState();
}

class _SwipeSurfaceState extends State<_SwipeSurface> {
  Offset? _start;

  static const double _minDistance = 18;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onPanStart: (d) => _start = d.localPosition,
      onPanEnd: (_) => _start = null,
      onPanUpdate: (d) {
        final s = _start;
        if (s == null) return;
        final delta = d.localPosition - s;

        if (delta.distance < _minDistance) return;
        _start = null;

        if (delta.dx.abs() > delta.dy.abs()) {
          widget.onDirection(
            delta.dx > 0 ? Game2048Direction.right : Game2048Direction.left,
          );
        } else {
          widget.onDirection(
            delta.dy > 0 ? Game2048Direction.down : Game2048Direction.up,
          );
        }
      },
      child: widget.child,
    );
  }
}

class _BoardGrid extends StatelessWidget {
  final List<List<int>> board;

  const _BoardGrid({required this.board});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(AppTokens.s12),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: const BorderRadius.all(Radius.circular(AppTokens.rCard)),
        border: Border.all(color: cs.onSurface.withValues(alpha: AppTokens.oBorder)),
      ),
      child: GridView.builder(
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          crossAxisSpacing: AppTokens.s10,
          mainAxisSpacing: AppTokens.s10,
        ),
        itemCount: 16,
        itemBuilder: (context, i) {
          final r = i ~/ 4;
          final c = i % 4;
          final v = board[r][c];
          return _Tile(value: v);
        },
      ),
    );
  }
}

class _Tile extends StatelessWidget {
  final int value;

  const _Tile({required this.value});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isEmpty = value == 0;
    final bg = isEmpty
        ? cs.onSurface.withValues(alpha: 0.06)
        : cs.primary.withValues(alpha: _alphaForValue(value));

    final fg = isEmpty
        ? cs.onSurface.withValues(alpha: 0.20)
        : cs.onPrimary.withValues(alpha: 0.95);

    final text = isEmpty ? '' : value.toString();

    final fontSize = switch (text.length) {
      1 || 2 => 26.0,
      3 => 22.0,
      _ => 18.0,
    };

    return AnimatedContainer(
      duration: const Duration(milliseconds: 120),
      curve: Curves.easeOut,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: const BorderRadius.all(Radius.circular(AppTokens.rControl)),
        border: Border.all(
          color: cs.onSurface.withValues(alpha: AppTokens.oBorder),
        ),
      ),
      child: Center(
        child: Text(
          text,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: fg,
                fontWeight: FontWeight.w900,
                fontSize: fontSize,
              ),
        ),
      ),
    );
  }

  double _alphaForValue(int v) {
    // keep it simple: higher tile -> more solid
    if (v <= 2) return 0.18;
    if (v <= 4) return 0.22;
    if (v <= 8) return 0.26;
    if (v <= 16) return 0.30;
    if (v <= 32) return 0.34;
    if (v <= 64) return 0.38;
    if (v <= 128) return 0.42;
    if (v <= 256) return 0.46;
    if (v <= 512) return 0.50;
    if (v <= 1024) return 0.54;
    return 0.58;
  }
}

