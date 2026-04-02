import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../app_router.dart';
import '../data/dummy_data.dart';
import '../models/category.dart';
import '../models/game_type.dart';
import '../models/rps_mode.dart';
import '../theme/app_tokens.dart';
import '../widgets/app_scaffold.dart';
import '../widgets/category_card.dart';
import '../widgets/game_type_picker_sheet.dart';
import '../widgets/rps_mode_picker_sheet.dart';
import '../widgets/section_header.dart';
import '../widgets/primary_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Future<void> _pickGameTypeAndGoInvite(
    BuildContext context,
    Category category,
  ) async {
    GameTypeId? selectedId;
    final selected = await showModalBottomSheet<GameType>(
      context: context,
      isScrollControlled: true,
      showDragHandle: false,
      backgroundColor: Theme.of(context).cardTheme.color,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppTokens.rCard)),
      ),
      builder: (context) {
        return GameTypePickerSheet(
          items: GameTypes.versusForCategory(category.type),
          onSelect: (v) => Navigator.of(context).pop(v),
          onCancel: () => Navigator.of(context).pop(),
          selectedId: selectedId,
        );
      },
    );

    if (selected == null) return;
    selectedId = selected.id;

    if (!context.mounted) return;
    RpsMode? rpsMode;
    if (selected.id == GameTypeId.rps) {
      final mode = await showModalBottomSheet<RpsMode>(
        context: context,
        isScrollControlled: true,
        showDragHandle: false,
        backgroundColor: Theme.of(context).cardTheme.color,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppTokens.rCard),
          ),
        ),
        builder: (context) {
          return RpsModePickerSheet(
            selected: rpsMode,
            onSelect: (v) => Navigator.of(context).pop(v),
            onCancel: () => Navigator.of(context).pop(),
          );
        },
      );
      if (mode == null) return;
      rpsMode = mode;
    }

    if (!context.mounted) return;
    goToInvite(context, category: category, gameType: selected, rpsMode: rpsMode);
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      title: 'Decision',
      actions: [
        IconButton(
          tooltip: '최근 대결',
          onPressed: () {
            context.go('/recent');
          },
          icon: const Icon(Icons.history_rounded),
        ),
      ],
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PrimaryCard(
            onTap: () => context.push('/home/solo'),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: Theme.of(context)
                        .colorScheme
                        .primary
                        .withValues(alpha: 0.14),
                    borderRadius: const BorderRadius.all(
                      Radius.circular(AppTokens.rControl),
                    ),
                    border: Border.all(
                      color: Theme.of(context)
                          .colorScheme
                          .primary
                          .withValues(alpha: 0.20),
                    ),
                  ),
                  child: Icon(Icons.person_rounded,
                      color: Theme.of(context).colorScheme.primary),
                ),
                const SizedBox(width: AppTokens.s12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '개인모드',
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w900,
                                ),
                      ),
                      const SizedBox(height: AppTokens.s6),
                      Text(
                        '혼자서 최고기록을 저장해요 (5분 내 결정 3종)',
                        style:
                            Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  color: Theme.of(context)
                                      .colorScheme
                                      .onSurface
                                      .withValues(alpha: AppTokens.oMutedText),
                                ),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.chevron_right_rounded,
                    color: Theme.of(context)
                        .colorScheme
                        .onSurface
                        .withValues(alpha: AppTokens.oSubtleIcon)),
              ],
            ),
          ),
          const SizedBox(height: AppTokens.s12),
          Text(
            '친구를 초대해\n미니게임으로 승부하세요',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w900,
                  height: 1.15,
                ),
          ),
          const SizedBox(height: AppTokens.s14),
          Text(
            '카테고리를 고르고 초대 코드를 만들거나 입력하면 방으로 이동합니다.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context)
                      .colorScheme
                      .onSurface
                      .withValues(alpha: AppTokens.oMutedText),
                ),
          ),
          const SizedBox(height: AppTokens.s18),
          const SectionHeader(
            title: '카테고리',
            subtitle: '오늘은 어떤 스타일로 승부할까요?',
          ),
          const SizedBox(height: AppTokens.s12),
          Expanded(
            child: ListView.separated(
              itemCount: DummyData.categories.length,
              separatorBuilder: (_, __) =>
                  const SizedBox(height: AppTokens.s12),
              itemBuilder: (context, index) {
                final category = DummyData.categories[index];
                return CategoryCard(
                  category: category,
                  onTap: () => _pickGameTypeAndGoInvite(context, category),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

