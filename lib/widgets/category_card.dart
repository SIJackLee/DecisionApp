import 'package:flutter/material.dart';

import '../models/category.dart';
import '../theme/app_tokens.dart';
import 'primary_card.dart';

class CategoryCard extends StatelessWidget {
  final Category category;
  final VoidCallback onTap;

  const CategoryCard({
    super.key,
    required this.category,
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
              borderRadius:
                  const BorderRadius.all(Radius.circular(AppTokens.rControl)),
              border: Border.all(color: cs.primary.withValues(alpha: 0.20)),
            ),
            child: Icon(category.icon, color: cs.primary),
          ),
          const SizedBox(width: AppTokens.s12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  category.title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  category.subtitle,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color:
                            cs.onSurface.withValues(alpha: AppTokens.oMutedText),
                      ),
                ),
              ],
            ),
          ),
          Icon(Icons.chevron_right_rounded,
              color:
                  cs.onSurface.withValues(alpha: AppTokens.oSubtleIcon)),
        ],
      ),
    );
  }
}

