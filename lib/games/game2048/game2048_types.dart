enum Game2048Direction { up, down, left, right }

class Game2048MoveResult {
  final bool moved;
  final int scoreGained;

  const Game2048MoveResult({
    required this.moved,
    required this.scoreGained,
  });
}

