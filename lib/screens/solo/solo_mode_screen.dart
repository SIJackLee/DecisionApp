import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../data/solo_store.dart';
import '../../models/game_type.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/app_scaffold.dart';
import '../../widgets/section_header.dart';
import '../../widgets/solo_record_card.dart';

class SoloModeScreen extends StatelessWidget {
  const SoloModeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const items = GameTypes.solo;

    return AppScaffold(
      title: '개인모드',
      body: AnimatedBuilder(
        animation: soloStore,
        builder: (context, _) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionHeader(
                title: '혼자 기록 세우기',
                subtitle: '5분 내 결정 3종의 최고기록을 저장합니다.',
              ),
              const SizedBox(height: AppTokens.s12),
              Expanded(
                child: ListView.separated(
                  itemCount: items.length,
                  separatorBuilder: (_, __) =>
                      const SizedBox(height: AppTokens.s12),
                  itemBuilder: (context, index) {
                    final game = items[index];
                    final best = soloStore.best(game.id);
                    final latest = soloStore.latest(game.id);

                    return SoloRecordCard(
                      gameType: game,
                      best: best,
                      latest: latest,
                      onTap: () {
                        if (game.id == GameTypeId.game2048) {
                          context.push('/home/solo/2048');
                          return;
                        }
                        context.push('/home/solo/play', extra: game.id);
                      },
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

