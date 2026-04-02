import 'dart:math';

import 'game2048_types.dart';

class Game2048Engine {
  static const int size = 4;
  static const int empty = 0;

  final Random _random;
  late List<List<int>> board;
  int score = 0;

  Game2048Engine({Random? random}) : _random = random ?? Random() {
    reset();
  }

  void reset() {
    score = 0;
    board = List.generate(size, (_) => List.filled(size, empty));
    _spawn();
    _spawn();
  }

  bool get isGameOver {
    if (_emptyCells().isNotEmpty) return false;
    // Check adjacent merges possible
    for (var r = 0; r < size; r++) {
      for (var c = 0; c < size; c++) {
        final v = board[r][c];
        if ((r + 1 < size && board[r + 1][c] == v) ||
            (c + 1 < size && board[r][c + 1] == v)) {
          return false;
        }
      }
    }
    return true;
  }

  Game2048MoveResult move(Game2048Direction dir) {
    final before = _clone(board);
    int gained = 0;

    switch (dir) {
      case Game2048Direction.left:
        for (var r = 0; r < size; r++) {
          final res = _collapseLine(board[r]);
          board[r] = res.line;
          gained += res.gained;
        }
        break;
      case Game2048Direction.right:
        for (var r = 0; r < size; r++) {
          final reversed = board[r].reversed.toList();
          final res = _collapseLine(reversed);
          board[r] = res.line.reversed.toList();
          gained += res.gained;
        }
        break;
      case Game2048Direction.up:
        for (var c = 0; c < size; c++) {
          final col = List.generate(size, (r) => board[r][c]);
          final res = _collapseLine(col);
          for (var r = 0; r < size; r++) {
            board[r][c] = res.line[r];
          }
          gained += res.gained;
        }
        break;
      case Game2048Direction.down:
        for (var c = 0; c < size; c++) {
          final col = List.generate(size, (r) => board[r][c]).reversed.toList();
          final res = _collapseLine(col);
          final out = res.line.reversed.toList();
          for (var r = 0; r < size; r++) {
            board[r][c] = out[r];
          }
          gained += res.gained;
        }
        break;
    }

    final moved = !_same(before, board);
    if (moved) {
      score += gained;
      _spawn();
    }

    return Game2048MoveResult(moved: moved, scoreGained: gained);
  }

  void _spawn() {
    final empties = _emptyCells();
    if (empties.isEmpty) return;
    final pick = empties[_random.nextInt(empties.length)];
    final value = _random.nextInt(10) == 0 ? 4 : 2; // 10% 4, 90% 2
    board[pick.$1][pick.$2] = value;
  }

  List<(int, int)> _emptyCells() {
    final out = <(int, int)>[];
    for (var r = 0; r < size; r++) {
      for (var c = 0; c < size; c++) {
        if (board[r][c] == empty) out.add((r, c));
      }
    }
    return out;
  }

  _CollapseResult _collapseLine(List<int> line) {
    final tiles = line.where((v) => v != empty).toList();
    final out = <int>[];
    int gained = 0;

    for (var i = 0; i < tiles.length; i++) {
      final v = tiles[i];
      if (i + 1 < tiles.length && tiles[i + 1] == v) {
        final merged = v * 2;
        out.add(merged);
        gained += merged;
        i++; // skip next
      } else {
        out.add(v);
      }
    }

    while (out.length < size) {
      out.add(empty);
    }

    return _CollapseResult(line: out, gained: gained);
  }

  List<List<int>> _clone(List<List<int>> b) =>
      List.generate(size, (r) => List<int>.from(b[r]));

  bool _same(List<List<int>> a, List<List<int>> b) {
    for (var r = 0; r < size; r++) {
      for (var c = 0; c < size; c++) {
        if (a[r][c] != b[r][c]) return false;
      }
    }
    return true;
  }
}

class _CollapseResult {
  final List<int> line;
  final int gained;

  const _CollapseResult({required this.line, required this.gained});
}

