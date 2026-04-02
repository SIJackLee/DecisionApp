import 'dart:math';

import 'package:flutter/material.dart';

import '../../data/solo_store.dart';
import '../../models/game_type.dart';
import '../../theme/app_tokens.dart';
import '../../utils/labels.dart';
import '../../widgets/app_buttons.dart';
import '../../widgets/app_scaffold.dart';
import '../../widgets/pill_chip.dart';
import '../../widgets/primary_card.dart';

class SoloPlayScreen extends StatefulWidget {
  final GameTypeId gameTypeId;

  const SoloPlayScreen({
    super.key,
    required this.gameTypeId,
  });

  @override
  State<SoloPlayScreen> createState() => _SoloPlayScreenState();
}

class _SoloPlayScreenState extends State<SoloPlayScreen> {
  int _score = 1000;

  int _randomScore() {
    final r = Random();
    return switch (widget.gameTypeId) {
      GameTypeId.game2048 => 2000 + r.nextInt(15000),
      GameTypeId.memoryCards => 500 + r.nextInt(5000),
      GameTypeId.blockPuzzle => 1000 + r.nextInt(25000),
      _ => 1000 + r.nextInt(10000),
    };
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final title = gameTypeLabel(widget.gameTypeId) ?? widget.gameTypeId.name;

    return AppScaffold(
      title: '플레이(더미)',
      body: ListView(
        children: [
          Row(
            children: [
              PillChip(label: '개인모드', color: cs.secondary),
              const SizedBox(width: 8),
              PillChip(label: title, color: cs.primary),
            ],
          ),
          const SizedBox(height: AppTokens.s12),
          PrimaryCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '점수 입력',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w900,
                      ),
                ),
                const SizedBox(height: AppTokens.s10),
                Text(
                  '게임 로직 대신, 점수를 입력/생성해서 기록을 저장합니다.',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: cs.onSurface.withValues(alpha: AppTokens.oMutedText),
                      ),
                ),
                const SizedBox(height: AppTokens.s12),
                Row(
                  children: [
                    IconButton(
                      onPressed: () => setState(() {
                        _score = max(0, _score - 100);
                      }),
                      icon: const Icon(Icons.remove_circle_outline_rounded),
                    ),
                    Expanded(
                      child: Text(
                        _score.toString(),
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.w900,
                            ),
                      ),
                    ),
                    IconButton(
                      onPressed: () => setState(() {
                        _score += 100;
                      }),
                      icon: const Icon(Icons.add_circle_outline_rounded),
                    ),
                  ],
                ),
                Slider(
                  value: _score.toDouble(),
                  min: 0,
                  max: 30000,
                  divisions: 300,
                  label: _score.toString(),
                  onChanged: (v) => setState(() => _score = v.round()),
                ),
                const SizedBox(height: AppTokens.s12),
                SecondaryActionButton(
                  label: '더미 플레이(랜덤 점수)',
                  icon: Icons.shuffle_rounded,
                  onPressed: () => setState(() => _score = _randomScore()),
                ),
                const SizedBox(height: AppTokens.s12),
                PrimaryActionButton(
                  label: '기록 저장',
                  icon: Icons.save_rounded,
                  onPressed: () {
                    soloStore.addScore(widget.gameTypeId, _score);
                    Navigator.of(context).pop();
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

