import 'package:flutter/material.dart';

import '../theme/app_tokens.dart';

class PrimaryCard extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;

  const PrimaryCard({
    super.key,
    required this.child,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return InkWell(
      borderRadius: const BorderRadius.all(Radius.circular(AppTokens.rCard)),
      onTap: onTap,
      child: Ink(
        decoration: BoxDecoration(
          color: theme.cardTheme.color,
          borderRadius: const BorderRadius.all(Radius.circular(AppTokens.rCard)),
          border: Border.all(
            color: theme.colorScheme.onSurface
                .withValues(alpha: AppTokens.oBorder),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppTokens.s16),
          child: child,
        ),
      ),
    );
  }
}

