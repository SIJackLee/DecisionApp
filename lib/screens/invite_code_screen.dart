import 'dart:math';

import 'package:flutter/material.dart';

import '../models/category.dart';
import '../models/game_type.dart';
import '../models/match.dart';
import '../models/rps_mode.dart';
import '../theme/app_tokens.dart';
import '../utils/labels.dart';
import '../widgets/app_scaffold.dart';
import '../widgets/app_buttons.dart';
import '../widgets/invite_code_field.dart';
import '../widgets/primary_card.dart';
import '../widgets/pill_chip.dart';
import 'room_lobby_screen.dart';

class InviteCodeScreen extends StatefulWidget {
  final Category category;
  final GameType gameType;
  final RpsMode? rpsMode;

  const InviteCodeScreen({
    super.key,
    required this.category,
    required this.gameType,
    this.rpsMode,
  });

  @override
  State<InviteCodeScreen> createState() => _InviteCodeScreenState();
}

class _InviteCodeScreenState extends State<InviteCodeScreen> {
  final _codeController = TextEditingController();
  late final String _generatedCode = _randomCode();

  @override
  void dispose() {
    _codeController.dispose();
    super.dispose();
  }

  String _randomCode() {
    const chars = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
    final rnd = Random();
    return List.generate(6, (_) => chars[rnd.nextInt(chars.length)]).join();
  }

  void _enterRoom({required String code, required bool isHost}) {
    final match = Match(
      id: 'local-${DateTime.now().millisecondsSinceEpoch}',
      category: widget.category.type,
      gameType: widget.gameType.id,
      rpsMode: widget.rpsMode,
      roomCode: code,
      hostName: isHost ? '나' : '상대',
      guestName: isHost ? '상대' : '나',
      status: MatchStatus.waiting,
      createdAt: DateTime.now(),
      resultText: null,
    );

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => RoomLobbyScreen(match: match),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return AppScaffold(
      title: '초대 코드',
      body: ListView(
        children: [
          Row(
            children: [
              PillChip(
                label: categoryLabel(widget.category.type),
                color: cs.secondary,
              ),
              const SizedBox(width: 8),
              PillChip(label: widget.gameType.title, color: cs.primary),
              if (widget.rpsMode != null) ...[
                const SizedBox(width: 8),
                PillChip(label: rpsModeLabel(widget.rpsMode)!, color: cs.tertiary),
              ],
            ],
          ),
          const SizedBox(height: AppTokens.s12),
          PrimaryCard(
            onTap: () => _enterRoom(code: _generatedCode, isHost: true),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '내 코드로 방 만들기',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '친구에게 코드를 보내고 탭하면 로비로 이동합니다.',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color:
                                  cs.onSurface.withValues(
                                      alpha: AppTokens.oMutedText),
                            ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: AppTokens.s12),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  decoration: BoxDecoration(
                    color: cs.primary.withValues(alpha: 0.14),
                    borderRadius: const BorderRadius.all(Radius.circular(14)),
                    border: Border.all(color: cs.primary.withValues(alpha: 0.22)),
                  ),
                  child: Text(
                    _generatedCode,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          letterSpacing: 1.4,
                          fontWeight: FontWeight.w900,
                          color: cs.primary,
                        ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppTokens.s12),
          PrimaryCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '코드 입력해서 참가',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                ),
                const SizedBox(height: AppTokens.s10),
                InviteCodeField(
                  controller: _codeController,
                  onSubmitted: (_) => FocusScope.of(context).unfocus(),
                ),
                const SizedBox(height: AppTokens.s10),
                PrimaryActionButton(
                  label: '로비로 이동',
                  onPressed: () {
                    final code = _codeController.text.trim().toUpperCase();
                    if (code.length != 6) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('6자리 코드를 입력해 주세요.')),
                      );
                      return;
                    }
                    _enterRoom(code: code, isHost: false);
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

