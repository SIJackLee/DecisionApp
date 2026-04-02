import 'package:flutter/material.dart';

import '../models/match.dart';
import '../theme/app_tokens.dart';
import '../utils/labels.dart';
import '../widgets/app_scaffold.dart';
import '../widgets/app_buttons.dart';
import '../widgets/pill_chip.dart';
import '../widgets/primary_card.dart';
import 'result_screen.dart';

class RoomLobbyScreen extends StatelessWidget {
  final Match match;

  const RoomLobbyScreen({
    super.key,
    required this.match,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final gLabel = gameTypeLabel(match.gameType);

    return AppScaffold(
      title: '방 로비',
      body: ListView(
        children: [
          Row(
            children: [
              PillChip(label: categoryLabel(match.category), color: cs.secondary),
              if (gLabel != null) ...[
                const SizedBox(width: 8),
                PillChip(label: gLabel, color: cs.primary),
              ],
            ],
          ),
          const SizedBox(height: AppTokens.s12),
          
          PrimaryCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '방 코드',
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: cs.onSurface.withValues(alpha: 0.70),
                      ),
                ),
                const SizedBox(height: 8),
                Text(
                  match.roomCode,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        letterSpacing: 2.2,
                        fontWeight: FontWeight.w900,
                      ),
                ),
                const SizedBox(height: 8),
                Text(
                  '친구가 참가하면 시작 버튼을 누를 수 있게 하는 흐름을 나중에 붙이면 됩니다.',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: cs.onSurface.withValues(alpha: AppTokens.oMutedText),
                      ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppTokens.s12),
          PrimaryCard(
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${match.hostName} vs ${match.guestName}',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w900,
                            ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '상태: 대기 중 (더미)',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color:
                                  cs.onSurface.withValues(
                                      alpha: AppTokens.oMutedText),
                            ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Icon(Icons.groups_rounded,
                    color: cs.onSurface.withValues(alpha: 0.70)),
              ],
            ),
          ),
          const SizedBox(height: AppTokens.s12),
          PrimaryActionButton(
            label: '더미로 결과 화면 보기',
            icon: Icons.emoji_events_rounded,
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => ResultScreen(match: match),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

