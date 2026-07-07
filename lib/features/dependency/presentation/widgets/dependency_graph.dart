import 'package:flutter/material.dart';

import '../../../../shared/models/dependency_link.dart';
import '../../../../shared/models/team.dart';
import '../../../../shared/widgets/flowbit_card.dart';
import '../../../../shared/widgets/progress_bar.dart';
import '../../../../shared/widgets/status_badge.dart';

class DependencyGraph extends StatelessWidget {
  const DependencyGraph({super.key, required this.teams, required this.links});

  final List<Team> teams;
  final List<DependencyLink> links;

  @override
  Widget build(BuildContext context) {
    return FlowbitCard(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 900;
          final orderedTeams = _orderedTeams();

          if (isWide) {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                for (final team in orderedTeams) ...[
                  Expanded(
                    child: _DependencyTeamNode(team: team, links: links),
                  ),
                  if (team != orderedTeams.last)
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      child: Icon(
                        Icons.arrow_forward,
                        color: Color(0xFF64748B),
                      ),
                    ),
                ],
              ],
            );
          }

          return Column(
            children: [
              for (final team in orderedTeams) ...[
                _DependencyTeamNode(team: team, links: links),
                if (team != orderedTeams.last)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 10),
                    child: Icon(Icons.arrow_downward, color: Color(0xFF64748B)),
                  ),
              ],
            ],
          );
        },
      ),
    );
  }

  List<Team> _orderedTeams() {
    const preferredOrder = ['design', 'fabrication', 'circuit', 'control'];
    final result = <Team>[];

    for (final id in preferredOrder) {
      for (final team in teams) {
        if (team.id == id) result.add(team);
      }
    }

    for (final team in teams) {
      if (!result.contains(team)) result.add(team);
    }

    return result;
  }
}

class _DependencyTeamNode extends StatelessWidget {
  const _DependencyTeamNode({required this.team, required this.links});

  final Team team;
  final List<DependencyLink> links;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final incomingBlocking = links.any(
      (link) => link.toTeamId == team.id && link.isBlocking,
    );
    final outgoingBlocking = links.any(
      (link) => link.fromTeamId == team.id && link.isBlocking,
    );

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(team.name, style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          Text('${team.progress}%', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 8),
          ProgressBar(value: team.progress, height: 8, color: _color(team.id)),
          const SizedBox(height: 12),
          if (incomingBlocking)
            const StatusBadge(
              label: '待機中',
              color: Color(0xFFDC2626),
              icon: Icons.pause_circle_outline,
            )
          else if (outgoingBlocking)
            const StatusBadge(
              label: '影響あり',
              color: Color(0xFFF97316),
              icon: Icons.report_problem_outlined,
            )
          else
            const StatusBadge(
              label: '順調',
              color: Color(0xFF16A34A),
              icon: Icons.check_circle_outline,
            ),
        ],
      ),
    );
  }

  Color _color(String teamId) {
    switch (teamId) {
      case 'design':
        return const Color(0xFF2563EB);
      case 'circuit':
        return const Color(0xFF16A34A);
      case 'fabrication':
        return const Color(0xFFF97316);
      case 'control':
        return const Color(0xFF7C3AED);
      default:
        return const Color(0xFF475569);
    }
  }
}
