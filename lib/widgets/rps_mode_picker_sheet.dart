import 'package:flutter/material.dart';

import '../models/rps_mode.dart';
import '../theme/app_tokens.dart';
import '../utils/labels.dart';
import 'section_header.dart';

class RpsModePickerSheet extends StatelessWidget {
  final RpsMode? selected;
  final ValueChanged<RpsMode> onSelect;
  final VoidCallback onCancel;

  const RpsModePickerSheet({
    super.key,
    required this.selected,
    required this.onSelect,
    required this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final sheetHeight = MediaQuery.sizeOf(context).height * 0.42;

    return SafeArea(
      top: false,
      child: SizedBox(
        height: sheetHeight,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppTokens.s16,
            AppTokens.s12,
            AppTokens.s16,
            AppTokens.s24,
          ),
          child: Column(
            children: [
              Row(
                children: [
                  const Expanded(
                    child: SectionHeader(
                      title: '가위바위보 모드',
                      subtitle: '승부 방식을 골라요.',
                    ),
                  ),
                  IconButton(
                    tooltip: '닫기',
                    onPressed: onCancel,
                    icon: const Icon(Icons.close_rounded),
                  ),
                ],
              ),
              const SizedBox(height: AppTokens.s12),
              _ModeTile(
                label: rpsModeLabel(RpsMode.single)!,
                description: '한 번에 끝',
                selected: selected == RpsMode.single,
                onTap: () => onSelect(RpsMode.single),
                color: cs.primary,
              ),
              const SizedBox(height: AppTokens.s12),
              _ModeTile(
                label: rpsModeLabel(RpsMode.bestOf3)!,
                description: '2번 이기면 승',
                selected: selected == RpsMode.bestOf3,
                onTap: () => onSelect(RpsMode.bestOf3),
                color: cs.primary,
              ),
              const SizedBox(height: AppTokens.s12),
              _ModeTile(
                label: rpsModeLabel(RpsMode.bestOf5)!,
                description: '3번 이기면 승',
                selected: selected == RpsMode.bestOf5,
                onTap: () => onSelect(RpsMode.bestOf5),
                color: cs.primary,
              ),
              const SizedBox(height: AppTokens.s12),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: onCancel,
                  child: const Text('취소'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ModeTile extends StatelessWidget {
  final String label;
  final String description;
  final bool selected;
  final VoidCallback onTap;
  final Color color;

  const _ModeTile({
    required this.label,
    required this.description,
    required this.selected,
    required this.onTap,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final border = selected
        ? color.withValues(alpha: 0.55)
        : cs.onSurface.withValues(alpha: 0.10);
    final fill =
        selected ? color.withValues(alpha: 0.10) : Theme.of(context).cardTheme.color;

    return InkWell(
      onTap: onTap,
      borderRadius: const BorderRadius.all(Radius.circular(AppTokens.rCard)),
      child: Ink(
        padding: const EdgeInsets.all(AppTokens.s12),
        decoration: BoxDecoration(
          color: fill,
          borderRadius: const BorderRadius.all(Radius.circular(AppTokens.rCard)),
          border: Border.all(color: border),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.14),
                borderRadius: const BorderRadius.all(
                  Radius.circular(AppTokens.rControl),
                ),
                border: Border.all(color: color.withValues(alpha: 0.20)),
              ),
              child: Icon(Icons.sports_martial_arts_rounded, color: color),
            ),
            const SizedBox(width: AppTokens.s12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w900,
                        ),
                  ),
                  const SizedBox(height: AppTokens.s6),
                  Text(
                    description,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: cs.onSurface.withValues(alpha: 0.70),
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                ],
              ),
            ),
            if (selected)
              Icon(Icons.check_circle_rounded, color: color.withValues(alpha: 0.95)),
          ],
        ),
      ),
    );
  }
}

