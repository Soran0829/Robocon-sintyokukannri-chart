import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../shared/models/project.dart';
import '../../../../shared/models/task.dart';
import '../../../../shared/models/team.dart';
import '../../../task/presentation/widgets/task_card.dart';

class TodayTasksPanel extends StatelessWidget {
  const TodayTasksPanel({super.key, required this.project});

  final Project project;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tasks = _importantTasks();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text('今日やるべきタスク', style: theme.textTheme.titleMedium),
            const SizedBox(width: 8),
            Text(
              '${tasks.length}',
              style: theme.textTheme.titleMedium?.copyWith(
                color: theme.colorScheme.primary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        if (tasks.isEmpty)
          Text('期限が近いタスクや停止中のタスクはありません。', style: theme.textTheme.bodyMedium)
        else
          ...tasks.map((entry) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: TaskCard(
                task: entry.task,
                teamName: entry.team.name,
                compact: true,
                onTap: () => context.go('/tasks/${entry.task.id}'),
              ),
            );
          }),
      ],
    );
  }

  List<_TaskWithTeam> _importantTasks() {
    final entries = <_TaskWithTeam>[];

    for (final team in project.teams) {
      for (final task in team.tasks) {
        if (task.priority == TaskPriority.today ||
            task.isDueSoon ||
            task.isDelayed ||
            task.hasBlocker) {
          entries.add(_TaskWithTeam(task: task, team: team));
        }
      }
    }

    entries.sort((a, b) {
      final aScore = _priorityScore(a.task);
      final bScore = _priorityScore(b.task);
      return bScore.compareTo(aScore);
    });

    return entries.take(5).toList();
  }

  int _priorityScore(Task task) {
    var score = 0;
    if (task.priority == TaskPriority.today) score += 4;
    if (task.hasBlocker) score += 3;
    if (task.isDelayed) score += 2;
    if (task.isDueSoon) score += 1;
    return score;
  }
}

class _TaskWithTeam {
  const _TaskWithTeam({required this.task, required this.team});

  final Task task;
  final Team team;
}
