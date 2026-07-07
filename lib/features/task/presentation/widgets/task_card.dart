import 'package:flutter/material.dart';

import '../../../../shared/models/task.dart';
import '../../../../shared/widgets/flowbit_card.dart';
import '../../../../shared/widgets/progress_bar.dart';
import '../../../../shared/widgets/status_badge.dart';

class TaskCard extends StatelessWidget {
  const TaskCard({
    super.key,
    required this.task,
    required this.teamName,
    this.onTap,
    this.compact = false,
  });

  final Task task;
  final String teamName;
  final VoidCallback? onTap;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: onTap,
      child: FlowbitCard(
        padding: EdgeInsets.all(compact ? 14 : 18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    task.title,
                    style: theme.textTheme.titleMedium,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 12),
                StatusBadge(
                  label: task.priority.label,
                  color: _priorityColor(task.priority),
                  icon: Icons.flag_outlined,
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              '$teamName ・ ${task.owner}',
              style: theme.textTheme.bodySmall?.copyWith(
                color: const Color(0xFF64748B),
              ),
            ),
            if (task.hasBlocker) ...[
              const SizedBox(height: 10),
              StatusBadge(
                label: task.blocker!,
                color: const Color(0xFFDC2626),
                icon: Icons.warning_amber_rounded,
              ),
            ],
            if (!compact) ...[
              const SizedBox(height: 14),
              ProgressBar(value: task.progress, height: 8),
              const SizedBox(height: 8),
              Text('進捗 ${task.progress}%', style: theme.textTheme.bodySmall),
            ],
          ],
        ),
      ),
    );
  }

  Color _priorityColor(TaskPriority priority) {
    switch (priority) {
      case TaskPriority.today:
        return const Color(0xFFDC2626);
      case TaskPriority.thisWeek:
        return const Color(0xFFF97316);
      case TaskPriority.later:
        return const Color(0xFFEAB308);
    }
  }
}
