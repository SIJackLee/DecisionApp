import 'package:flutter/foundation.dart';

import 'game_type.dart';

@immutable
class SoloRecord {
  final GameTypeId gameTypeId;
  final int score;
  final DateTime playedAt;

  const SoloRecord({
    required this.gameTypeId,
    required this.score,
    required this.playedAt,
  });
}

