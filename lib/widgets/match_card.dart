import 'package:flutter/material.dart';

import '../models/match.dart';
import '../theme/app_tokens.dart';
import '../utils/labels.dart';
import 'pill_chip.dart';
import 'primary_card.dart';

class MatchCard extends StatelessWidget {
  final Match match;
  final VoidCallback onTap;

  const MatchCard({
    super.key,
    required this.match,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final gLabel = gameTypeLabel(match.gameType);

    return PrimaryCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              PillChip(label: categoryLabel(match.category), color: cs.secondary),
              const SizedBox(width: 8),
              if (gLabel != null) ...[
                PillChip(label: gLabel, color: cs.primary),
                const SizedBox(width: 8),
              ],
              Text(
                matchStatusLabel(match.status),
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: cs.onSurface.withValues(alpha: 0.70),
                    ),
              ),
              const Spacer(),
              Text(
                match.roomCode,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      letterSpacing: 1.2,
                      color: cs.onSurface.withValues(alpha: 0.78),
                      fontWeight: FontWeight.w800,
                    ),
              ),
            ],
          ),
          const SizedBox(height: AppTokens.s12),
          Text(
            '${match.hostName} vs ${match.guestName}',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 6),
          Text(
            match.resultText ?? '결과 대기 중…',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: cs.onSurface.withValues(alpha: AppTokens.oMutedText),
                ),
          ),
        ],
      ),
    );
  }
}

