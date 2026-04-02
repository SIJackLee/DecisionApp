import 'category.dart';
import 'game_type.dart';
import 'rps_mode.dart';

enum MatchStatus { waiting, inProgress, finished }

class Match {
  final String id;
  final CategoryType category;
  final GameTypeId? gameType;
  final RpsMode? rpsMode;
  final String roomCode;
  final String hostName;
  final String guestName;
  final MatchStatus status;
  final DateTime createdAt;
  final String? resultText;

  const Match({
    required this.id,
    required this.category,
    this.gameType,
    this.rpsMode,
    required this.roomCode,
    required this.hostName,
    required this.guestName,
    required this.status,
    required this.createdAt,
    this.resultText,
  });
}

