import 'package:flutter/material.dart';

import '../../../../shared/models/dependency_link.dart';
import '../../../../shared/models/project.dart';
import '../../../../shared/models/team.dart';
import '../../../../shared/widgets/flowbit_card.dart';
import '../../../../shared/widgets/status_badge.dart';

class BottleneckCard extends StatelessWidget {
  const BottleneckCard({super.key, required this.project, required this.links});

  final Project project;
  final List<DependencyLink> links;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    DependencyLink? link;
    for (final item in links) {
      if (item.isBlocking) {
        link = item;
        break;
      }
    }

    if (link == null) {
      return const FlowbitCard(child: Text('現在、大きなボトルネックはありません。'));
    }

    final fromTeam = _teamById(link.fromTeamId);
    final toTeam = _teamById(link.toTeamId);

    return FlowbitCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.warning_amber_rounded, color: theme.colorScheme.error),
              const SizedBox(width: 8),
              Text('現在の問題', style: theme.textTheme.titleMedium),
              const SizedBox(width: 8),
              const StatusBadge(label: '遅延中', color: Color(0xFFDC2626)),
            ],
          ),
          const SizedBox(height: 18),
          Text(toTeam?.name ?? '不明な班', style: theme.textTheme.titleLarge),
          const SizedBox(height: 6),
          Text('↓ 待機中', style: theme.textTheme.bodyMedium),
          const SizedBox(height: 10),
          Text(
            link.reason,
            style: theme.textTheme.titleMedium?.copyWith(
              color: const Color(0xFFB91C1C),
            ),
          ),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFFFEF2F2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              '原因: ${fromTeam?.name ?? '他班'}の作業待ち\n影響: ${link.impact}',
              style: theme.textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }

  Team? _teamById(String teamId) {
    for (final team in project.teams) {
      if (team.id == teamId) return team;
    }
    return null;
  }
}
