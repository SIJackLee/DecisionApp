import 'package:flutter/material.dart';

import '../models/category.dart';
import '../models/game_type.dart';
import '../models/match.dart';

class DummyData {
  static const categories = <Category>[
    Category(
      type: CategoryType.instant,
      title: '즉시 결정',
      subtitle: '30초 안에 승부',
      icon: Icons.flash_on_rounded,
    ),
    Category(
      type: CategoryType.fiveMinutes,
      title: '5분 내 결정',
      subtitle: '짧게 생각하고 선택',
      icon: Icons.timer_rounded,
    ),
    Category(
      type: CategoryType.brainFight,
      title: '머리싸움',
      subtitle: '심리전 & 전략',
      icon: Icons.psychology_alt_rounded,
    ),
  ];

  static final recentMatches = <Match>[
    Match(
      id: 'm1',
      category: CategoryType.instant,
      gameType: GameTypeId.rps,
      roomCode: 'A7K9Q2',
      hostName: '나',
      guestName: '민영',
      status: MatchStatus.finished,
      createdAt: DateTime.now().subtract(const Duration(hours: 2)),
      resultText: '승리 • 2:1',
    ),
    Match(
      id: 'm2',
      category: CategoryType.fiveMinutes,
      gameType: GameTypeId.blockPuzzle,
      roomCode: 'P3D1X8',
      hostName: '나',
      guestName: '재욱',
      status: MatchStatus.finished,
      createdAt: DateTime.now().subtract(const Duration(days: 1, hours: 4)),
      resultText: '패배 • 1:2',
    ),
    Match(
      id: 'm3',
      category: CategoryType.brainFight,
      gameType: GameTypeId.gomoku,
      roomCode: 'K0M4Z6',
      hostName: '나',
      guestName: '엄마',
      status: MatchStatus.waiting,
      createdAt: DateTime.now().subtract(const Duration(minutes: 15)),
      resultText: null,
    ),
  ];
}

