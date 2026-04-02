import 'dart:collection';

import 'package:flutter/foundation.dart';

import '../models/game_type.dart';
import '../models/solo_record.dart';

class SoloStore extends ChangeNotifier {
  final Map<GameTypeId, List<SoloRecord>> _recordsByType = {};

  UnmodifiableListView<SoloRecord> recordsFor(GameTypeId id) {
    return UnmodifiableListView(_recordsByType[id] ?? const []);
  }

  SoloRecord? latest(GameTypeId id) {
    final list = _recordsByType[id];
    if (list == null || list.isEmpty) return null;
    return list.first;
  }

  SoloRecord? best(GameTypeId id) {
    final list = _recordsByType[id];
    if (list == null || list.isEmpty) return null;
    SoloRecord best = list.first;
    for (final r in list) {
      if (r.score > best.score) best = r;
    }
    return best;
  }

  void addScore(GameTypeId id, int score) {
    final r = SoloRecord(gameTypeId: id, score: score, playedAt: DateTime.now());
    final list = _recordsByType.putIfAbsent(id, () => []);
    list.insert(0, r); // newest first
    notifyListeners();
  }
}

final soloStore = SoloStore();

