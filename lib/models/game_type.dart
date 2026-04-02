import 'package:flutter/material.dart';

import 'category.dart';

enum GameTypeId {
  rps,
  roulette,
  ladder,
  game2048,
  memoryCards,
  blockPuzzle,
  sudoku,
  yatzy,
  gomoku,
}

class GameType {
  final GameTypeId id;
  final String title;
  final String subtitle;
  final IconData icon;

  const GameType({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
  });
}

class GameTypes {
  static const _rps = GameType(
    id: GameTypeId.rps,
    title: '가위바위보',
    subtitle: '단판/3판/5판',
    icon: Icons.back_hand_rounded,
  );
  static const _roulette = GameType(
    id: GameTypeId.roulette,
    title: '룰렛',
    subtitle: '랜덤 결과',
    icon: Icons.casino_rounded,
  );
  static const _ladder = GameType(
    id: GameTypeId.ladder,
    title: '사다리타기',
    subtitle: '운+긴장감',
    icon: Icons.account_tree_rounded,
  );

  static const _game2048 = GameType(
    id: GameTypeId.game2048,
    title: '2048',
    subtitle: '5분 점수 대결',
    icon: Icons.grid_4x4_rounded,
  );
  static const _memoryCards = GameType(
    id: GameTypeId.memoryCards,
    title: '카드 기억력',
    subtitle: '매칭/턴 최소화',
    icon: Icons.style_rounded,
  );
  static const _blockPuzzle = GameType(
    id: GameTypeId.blockPuzzle,
    title: '블록 퍼즐',
    subtitle: '배치로 라인 제거',
    icon: Icons.dashboard_customize_rounded,
  );

  static const _sudoku = GameType(
    id: GameTypeId.sudoku,
    title: '스도쿠',
    subtitle: '논리로 채우기',
    icon: Icons.apps_rounded,
  );
  static const _yatzy = GameType(
    id: GameTypeId.yatzy,
    title: '야찌',
    subtitle: '주사위 전략',
    icon: Icons.casino_outlined,
  );
  static const _gomoku = GameType(
    id: GameTypeId.gomoku,
    title: '오목',
    subtitle: '수읽기 승부',
    icon: Icons.blur_on_rounded,
  );

  static const all = <GameType>[
    _rps,
    _roulette,
    _ladder,
    _game2048,
    _memoryCards,
    _blockPuzzle,
    _sudoku,
    _yatzy,
    _gomoku,
  ];

  // Solo mode (currently: 5-min games only)
  static const solo = <GameType>[
    _game2048,
    _memoryCards,
    _blockPuzzle,
  ];

  // Versus mode (invites/rooms)
  static List<GameType> versusForCategory(CategoryType category) {
    return switch (category) {
      CategoryType.instant => const [_rps, _roulette, _ladder],
      CategoryType.fiveMinutes => const [_game2048, _memoryCards, _blockPuzzle],
      CategoryType.brainFight => const [_sudoku, _yatzy, _gomoku],
    };
  }
}

