import 'package:flutter/material.dart';

import '../../../../shared/models/project.dart';
import '../../../../shared/widgets/flowbit_card.dart';
import '../../../../shared/widgets/progress_bar.dart';

class OverallProgressCard extends StatelessWidget {
  const OverallProgressCard({super.key, required this.project});

  final Project project;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return FlowbitCard(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isNarrow = constraints.maxWidth < 720;

          final progressSection = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('ロボコン全体進捗', style: theme.textTheme.titleMedium),
              const SizedBox(height: 14),
              Text('${project.progress}%', style: theme.textTheme.displaySmall),
              const SizedBox(height: 12),
              ProgressBar(value: project.progress, height: 12),
              const SizedBox(height: 12),
              Text(
                '全体タスク ${project.totalTaskCount}件中、${project.completedTaskCount}件完了',
                style: theme.textTheme.bodyMedium,
              ),
            ],
          );

          final metrics = Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _MetricTile(
                label: '完了タスク',
                value: '${project.completedTaskCount}',
                color: const Color(0xFF16A34A),
              ),
              _MetricTile(
                label: '遅延タスク',
                value: '${project.delayedTaskCount}',
                color: const Color(0xFFF97316),
              ),
              _MetricTile(
                label: '問題発生',
                value: '${project.blockerCount}',
                color: const Color(0xFFDC2626),
              ),
            ],
          );

          if (isNarrow) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [progressSection, const SizedBox(height: 20), metrics],
            );
          }

          return Row(
            children: [
              Expanded(flex: 3, child: progressSection),
              const SizedBox(width: 28),
              Container(width: 1, height: 132, color: const Color(0xFFE2E8F0)),
              const SizedBox(width: 28),
              Expanded(flex: 2, child: metrics),
            ],
          );
        },
      ),
    );
  }
}

class _MetricTile extends StatelessWidget {
  const _MetricTile({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: 128,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: theme.textTheme.titleLarge?.copyWith(color: color),
          ),
          const SizedBox(height: 4),
          Text(label, style: theme.textTheme.bodySmall),
        ],
      ),
    );
  }
}
