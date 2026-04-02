import 'package:flutter/material.dart';

import '../models/game_type.dart';
import '../theme/app_tokens.dart';
import 'section_header.dart';

class GameTypePickerSheet extends StatelessWidget {
  final List<GameType> items;
  final ValueChanged<GameType> onSelect;
  final VoidCallback onCancel;
  final GameTypeId? selectedId;

  const GameTypePickerSheet({
    super.key,
    required this.items,
    required this.onSelect,
    required this.onCancel,
    this.selectedId,
  });

  @override
  Widget build(BuildContext context) {
    final sheetHeight = MediaQuery.sizeOf(context).height * 0.60;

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
                      title: '게임 유형 선택',
                      subtitle: '하나를 탭하면 바로 이동해요.',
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
              Expanded(
                child: GridView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: items.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    mainAxisSpacing: AppTokens.s12,
                    crossAxisSpacing: AppTokens.s12,
                    childAspectRatio: 0.92,
                  ),
                  itemBuilder: (context, index) {
                    final item = items[index];
                    final isSelected = item.id == selectedId;

                    return _GameTypeTile(
                      item: item,
                      isSelected: isSelected,
                      onTap: () => onSelect(item),
                    );
                  },
                ),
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

class _GameTypeTile extends StatelessWidget {
  final GameType item;
  final bool isSelected;
  final VoidCallback onTap;

  const _GameTypeTile({
    required this.item,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final border = isSelected
        ? cs.primary.withValues(alpha: 0.55)
        : cs.onSurface.withValues(alpha: 0.10);
    final fill = isSelected
        ? cs.primary.withValues(alpha: 0.10)
        : Theme.of(context).cardTheme.color;

    return InkWell(
      onTap: onTap,
      borderRadius: const BorderRadius.all(Radius.circular(AppTokens.rCard)),
      child: Ink(
        decoration: BoxDecoration(
          color: fill,
          borderRadius: const BorderRadius.all(Radius.circular(AppTokens.rCard)),
          border: Border.all(color: border),
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppTokens.s12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: cs.primary.withValues(alpha: 0.14),
                  borderRadius: const BorderRadius.all(
                    Radius.circular(AppTokens.rControl),
                  ),
                  border: Border.all(
                    color: cs.primary.withValues(alpha: 0.20),
                  ),
                ),
                child: Icon(item.icon, color: cs.primary),
              ),
              const SizedBox(height: AppTokens.s10),
              Text(
                item.title,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      fontWeight: FontWeight.w900,
                    ),
              ),
              const SizedBox(height: AppTokens.s6),
              Text(
                item.subtitle,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: cs.onSurface.withValues(alpha: 0.70),
                      fontWeight: FontWeight.w700,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

