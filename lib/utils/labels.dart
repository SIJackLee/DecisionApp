import '../models/category.dart';
import '../models/game_type.dart';
import '../models/match.dart';
import '../models/rps_mode.dart';

String categoryLabel(CategoryType type) {
  return switch (type) {
    CategoryType.instant => '즉시 결정',
    CategoryType.fiveMinutes => '5분 내 결정',
    CategoryType.brainFight => '머리싸움',
  };
}

String matchStatusLabel(MatchStatus status) {
  return switch (status) {
    MatchStatus.waiting => '대기 중',
    MatchStatus.inProgress => '진행 중',
    MatchStatus.finished => '종료',
  };
}

String? gameTypeLabel(GameTypeId? id) {
  if (id == null) return null;
  return switch (id) {
    GameTypeId.rps => '가위바위보',
    GameTypeId.roulette => '룰렛',
    GameTypeId.ladder => '사다리타기',
    GameTypeId.game2048 => '2048',
    GameTypeId.memoryCards => '카드 기억력',
    GameTypeId.blockPuzzle => '블록 퍼즐',
    GameTypeId.sudoku => '스도쿠',
    GameTypeId.yatzy => '야찌',
    GameTypeId.gomoku => '오목',
  };
}

String? rpsModeLabel(RpsMode? mode) {
  if (mode == null) return null;
  return switch (mode) {
    RpsMode.single => '단판',
    RpsMode.bestOf3 => '3판 2선승',
    RpsMode.bestOf5 => '5판 3선승',
  };
}

