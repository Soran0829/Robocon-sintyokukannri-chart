import 'package:flutter/material.dart';

import '../../../../shared/models/team.dart';
import '../../../../shared/widgets/flowbit_card.dart';
import '../../../../shared/widgets/progress_bar.dart';

class TeamProgressCard extends StatelessWidget {
  const TeamProgressCard({super.key, required this.team, required this.onTap});

  final Team team;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final accent = _accentForTeam(team.id);

    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: onTap,
      child: FlowbitCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(_iconForTeam(team.id), color: accent, size: 20),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(team.name, style: theme.textTheme.titleMedium),
                ),
              ],
            ),
            const SizedBox(height: 18),
            Center(
              child: SizedBox(
                width: 104,
                height: 104,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    CircularProgressIndicator(
                      strokeWidth: 8,
                      value: team.progress / 100,
                      color: accent,
                      backgroundColor: const Color(0xFFE5E7EB),
                    ),
                    Text(
                      '${team.progress}%',
                      style: theme.textTheme.titleLarge,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 18),
            ProgressBar(value: team.progress, height: 8, color: accent),
            const SizedBox(height: 16),
            Row(
              children: [
                _TeamMetric(label: 'メンバー', value: '${team.memberCount}人'),
                _TeamMetric(
                  label: '未完了',
                  value: '${team.incompleteTaskCount}件',
                ),
                _TeamMetric(
                  label: '問題',
                  value: '${team.blockerCount}件',
                  danger: team.blockerCount > 0,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Color _accentForTeam(String teamId) {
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

  IconData _iconForTeam(String teamId) {
    switch (teamId) {
      case 'design':
        return Icons.design_services_outlined;
      case 'circuit':
        return Icons.memory_outlined;
      case 'fabrication':
        return Icons.construction_outlined;
      case 'control':
        return Icons.code_outlined;
      default:
        return Icons.groups_outlined;
    }
  }
}

class _TeamMetric extends StatelessWidget {
  const _TeamMetric({
    required this.label,
    required this.value,
    this.danger = false,
  });

  final String label;
  final String value;
  final bool danger;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: theme.textTheme.bodySmall),
          const SizedBox(height: 4),
          Text(
            value,
            style: theme.textTheme.titleMedium?.copyWith(
              color: danger ? const Color(0xFFDC2626) : null,
            ),
          ),
        ],
      ),
    );
  }
}
