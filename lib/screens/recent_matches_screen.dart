import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../data/dummy_data.dart';
import '../models/category.dart';
import '../models/match.dart';
import '../theme/app_tokens.dart';
import '../widgets/app_scaffold.dart';
import '../widgets/match_card.dart';
import '../widgets/pill_chip.dart';
import '../widgets/section_header.dart';

class RecentMatchesScreen extends StatefulWidget {
  const RecentMatchesScreen({super.key});

  @override
  State<RecentMatchesScreen> createState() => _RecentMatchesScreenState();
}

class _RecentMatchesScreenState extends State<RecentMatchesScreen> {
  final Set<String> _pinnedIds = {'m1'};
  CategoryType? _categoryFilter;
  MatchStatus? _statusFilter;

  void _open(Match match) {
    context.push('/recent/lobby', extra: match);
  }

  void _togglePin(Match match) {
    setState(() {
      if (_pinnedIds.contains(match.id)) {
        _pinnedIds.remove(match.id);
      } else {
        _pinnedIds.add(match.id);
      }
    });
  }

  List<Match> _applyFilters(List<Match> all) {
    Iterable<Match> matches = all;
    if (_categoryFilter != null) {
      matches = matches.where((m) => m.category == _categoryFilter);
    }
    if (_statusFilter != null) {
      matches = matches.where((m) => m.status == _statusFilter);
    }

    final list = matches.toList();
    list.sort((a, b) {
      final ap = _pinnedIds.contains(a.id) ? 1 : 0;
      final bp = _pinnedIds.contains(b.id) ? 1 : 0;
      if (ap != bp) return bp.compareTo(ap); // pinned first
      return b.createdAt.compareTo(a.createdAt); // newest first
    });
    return list;
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final filtered = _applyFilters(DummyData.recentMatches);

    return AppScaffold(
      title: '최근 대결',
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(
            title: '최근 기록',
            subtitle: '탭해서 로비로 다시 들어갈 수 있어요.',
          ),
          const SizedBox(height: AppTokens.s12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _FilterChip(
                label: '전체 카테고리',
                selected: _categoryFilter == null,
                onTap: () => setState(() => _categoryFilter = null),
              ),
              _FilterChip(
                label: '즉시',
                selected: _categoryFilter == CategoryType.instant,
                onTap: () => setState(() => _categoryFilter = CategoryType.instant),
              ),
              _FilterChip(
                label: '5분',
                selected: _categoryFilter == CategoryType.fiveMinutes,
                onTap: () =>
                    setState(() => _categoryFilter = CategoryType.fiveMinutes),
              ),
              _FilterChip(
                label: '머리싸움',
                selected: _categoryFilter == CategoryType.brainFight,
                onTap: () => setState(() => _categoryFilter = CategoryType.brainFight),
              ),
              const SizedBox(width: 6),
              _FilterChip(
                label: '전체 상태',
                selected: _statusFilter == null,
                onTap: () => setState(() => _statusFilter = null),
              ),
              _FilterChip(
                label: '대기',
                selected: _statusFilter == MatchStatus.waiting,
                onTap: () => setState(() => _statusFilter = MatchStatus.waiting),
              ),
              _FilterChip(
                label: '종료',
                selected: _statusFilter == MatchStatus.finished,
                onTap: () => setState(() => _statusFilter = MatchStatus.finished),
              ),
            ],
          ),
          const SizedBox(height: AppTokens.s12),
          Expanded(
            child: ListView.separated(
              itemCount: filtered.length,
              separatorBuilder: (_, __) =>
                  const SizedBox(height: AppTokens.s12),
              itemBuilder: (context, index) {
                final match = filtered[index];
                final pinned = _pinnedIds.contains(match.id);

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        if (pinned) ...[
                          PillChip(label: 'PIN', color: cs.tertiary),
                          const SizedBox(width: 8),
                        ],
                        const Spacer(),
                        IconButton(
                          tooltip: pinned ? '핀 해제' : '핀 고정',
                          onPressed: () => _togglePin(match),
                          icon: Icon(
                            pinned
                                ? Icons.push_pin_rounded
                                : Icons.push_pin_outlined,
                            color: cs.onSurface.withValues(alpha: 0.75),
                          ),
                        ),
                      ],
                    ),
                    MatchCard(
                      match: match,
                      onTap: () => _open(match),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final color = selected ? cs.primary : cs.onSurface;
    final alpha = selected ? 0.16 : 0.08;

    return InkWell(
      onTap: onTap,
      borderRadius: const BorderRadius.all(Radius.circular(999)),
      child: Ink(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: color.withValues(alpha: alpha),
          borderRadius: const BorderRadius.all(Radius.circular(999)),
          border: Border.all(color: color.withValues(alpha: selected ? 0.30 : 0.12)),
        ),
        child: Text(
          label,
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: selected ? cs.primary : cs.onSurface.withValues(alpha: 0.78),
                fontWeight: FontWeight.w800,
              ),
        ),
      ),
    );
  }
}

