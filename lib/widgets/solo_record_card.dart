import 'package:flutter/material.dart';

import '../models/game_type.dart';
import '../models/solo_record.dart';
import '../theme/app_tokens.dart';
import '../utils/labels.dart';
import 'pill_chip.dart';
import 'primary_card.dart';

class SoloRecordCard extends StatelessWidget {
  final GameType gameType;
  final SoloRecord? best;
  final SoloRecord? latest;
  final VoidCallback onTap;

  const SoloRecordCard({
    super.key,
    required this.gameType,
    required this.best,
    required this.latest,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return PrimaryCard(
      onTap: onTap,
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: cs.primary.withValues(alpha: 0.14),
              borderRadius: const BorderRadius.all(
                Radius.circular(AppTokens.rControl),
              ),
              border: Border.all(color: cs.primary.withValues(alpha: 0.20)),
            ),
            child: Icon(gameType.icon, color: cs.primary),
          ),
          const SizedBox(width: AppTokens.s12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  gameType.title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w900,
                      ),
                ),
                const SizedBox(height: AppTokens.s6),
                Text(
                  gameType.subtitle,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: cs.onSurface.withValues(alpha: 0.70),
                        fontWeight: FontWeight.w700,
                      ),
                ),
                const SizedBox(height: AppTokens.s10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    PillChip(
                      label: 'BEST ${best?.score ?? '-'}',
                      color: cs.secondary,
                    ),
                    PillChip(
                      label: 'LAST ${latest?.score ?? '-'}',
                      color: cs.tertiary,
                    ),
                    if (gameTypeLabel(gameType.id) != null)
                      PillChip(label: gameTypeLabel(gameType.id)!, color: cs.primary),
                  ],
                ),
              ],
            ),
          ),
          Icon(
            Icons.chevron_right_rounded,
            color: cs.onSurface.withValues(alpha: AppTokens.oSubtleIcon),
          ),
        ],
      ),
    );
  }
}

