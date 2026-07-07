import 'package:flutter/material.dart';

import '../../../../shared/models/task_step.dart';
import '../../../../shared/widgets/status_badge.dart';

class TaskStepTile extends StatelessWidget {
  const TaskStepTile({super.key, required this.step});

  final TaskStep step;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = _statusColor(step.status);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(_statusIcon(step.status), color: color),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        step.title,
                        style: theme.textTheme.titleMedium,
                      ),
                    ),
                    StatusBadge(label: step.status.label, color: color),
                  ],
                ),
                const SizedBox(height: 8),
                Text(step.comment, style: theme.textTheme.bodyMedium),
                const SizedBox(height: 8),
                Text(
                  '更新: ${_formatDate(step.updatedAt)} / ${step.updatedBy}',
                  style: theme.textTheme.bodySmall,
                ),
                if (step.image == null) ...[
                  const SizedBox(height: 10),
                  Container(
                    height: 44,
                    alignment: Alignment.centerLeft,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF8FAFC),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text('写真は未登録', style: theme.textTheme.bodySmall),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Color _statusColor(TaskStepStatus status) {
    switch (status) {
      case TaskStepStatus.notStarted:
        return const Color(0xFF94A3B8);
      case TaskStepStatus.inProgress:
        return const Color(0xFFF59E0B);
      case TaskStepStatus.done:
        return const Color(0xFF16A34A);
      case TaskStepStatus.blocked:
        return const Color(0xFFDC2626);
    }
  }

  IconData _statusIcon(TaskStepStatus status) {
    switch (status) {
      case TaskStepStatus.notStarted:
        return Icons.radio_button_unchecked;
      case TaskStepStatus.inProgress:
        return Icons.pending_outlined;
      case TaskStepStatus.done:
        return Icons.check_circle_outline;
      case TaskStepStatus.blocked:
        return Icons.error_outline;
    }
  }

  String _formatDate(DateTime date) {
    return '${date.month}/${date.day} ${date.hour.toString().padLeft(2, '0')}:00';
  }
}
