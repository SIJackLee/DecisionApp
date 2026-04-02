import 'package:flutter/material.dart';

import '../models/match.dart';
import '../theme/app_tokens.dart';
import '../utils/labels.dart';
import '../widgets/app_scaffold.dart';
import '../widgets/app_buttons.dart';
import '../widgets/pill_chip.dart';
import '../widgets/primary_card.dart';

class ResultScreen extends StatelessWidget {
  final Match match;

  const ResultScreen({
    super.key,
    required this.match,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final gLabel = gameTypeLabel(match.gameType);

    return AppScaffold(
      title: '결과',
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
                  '대결 결과 (더미)',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w900,
                      ),
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: cs.primary.withValues(alpha: 0.10),
                    borderRadius: const BorderRadius.all(Radius.circular(16)),
                    border: Border.all(color: cs.primary.withValues(alpha: 0.20)),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.emoji_events_rounded, color: cs.primary),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          match.resultText ?? '승부 결과가 아직 없어요.',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w800,
                              ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  '방 코드: ${match.roomCode}',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: cs.onSurface.withValues(alpha: AppTokens.oMutedText),
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  '참가자: ${match.hostName} vs ${match.guestName}',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: cs.onSurface.withValues(alpha: AppTokens.oMutedText),
                      ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppTokens.s12),
          PrimaryActionButton(
            label: '홈으로',
            icon: Icons.home_rounded,
            onPressed: () => Navigator.of(context).popUntil((r) => r.isFirst),
          ),
        ],
      ),
    );
  }
}

