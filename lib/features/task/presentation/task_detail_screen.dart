import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../shared/models/project.dart';
import '../../../shared/models/task.dart';
import '../../../shared/services/project_providers.dart';
import '../../../shared/widgets/fade_in.dart';
import '../../../shared/widgets/flowbit_card.dart';
import '../../../shared/widgets/progress_bar.dart';
import '../../../shared/widgets/status_badge.dart';
import 'widgets/blocker_card.dart';
import 'widgets/comment_card.dart';
import 'widgets/task_step_tile.dart';

class TaskDetailScreen extends ConsumerWidget {
  const TaskDetailScreen({super.key, required this.taskId});

  final String taskId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final taskAsync = ref.watch(taskByIdProvider(taskId));
    final projectAsync = ref.watch(projectProvider);

    return taskAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stackTrace) => _MessagePage(message: error.toString()),
      data: (task) {
        if (task == null) {
          return const _MessagePage(message: 'タスクが見つかりません。');
        }

        final project = projectAsync.value;
        final teamName = project == null
            ? '所属不明'
            : _teamName(project, task.teamId);

        return FadeIn(
          child: SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(
                MediaQuery.sizeOf(context).width < 700 ? 16 : 28,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextButton.icon(
                    onPressed: () => context.go('/teams/${task.teamId}'),
                    icon: const Icon(Icons.arrow_back),
                    label: Text('$teamNameへ戻る'),
                  ),
                  const SizedBox(height: 8),
                  _TaskHeader(task: task, teamName: teamName),
                  if (task.hasBlocker) ...[
                    const SizedBox(height: 16),
                    BlockerCard(blocker: task.blocker!),
                  ],
                  const SizedBox(height: 20),
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final isWide = constraints.maxWidth >= 980;
                      final steps = _TaskSteps(task: task);
                      final comments = _TaskComments(task: task);

                      if (!isWide) {
                        return Column(
                          children: [
                            steps,
                            const SizedBox(height: 16),
                            comments,
                          ],
                        );
                      }

                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(flex: 3, child: steps),
                          const SizedBox(width: 16),
                          Expanded(flex: 2, child: comments),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  String _teamName(Project project, String teamId) {
    for (final team in project.teams) {
      if (team.id == teamId) return team.name;
    }
    return '所属不明';
  }
}

class _TaskHeader extends StatelessWidget {
  const _TaskHeader({required this.task, required this.teamName});

  final Task task;
  final String teamName;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return FlowbitCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              StatusBadge(
                label: task.status.label,
                color: _statusColor(task.status),
              ),
              StatusBadge(
                label: task.priority.label,
                color: _priorityColor(task.priority),
                icon: Icons.flag_outlined,
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(task.title, style: theme.textTheme.headlineMedium),
          const SizedBox(height: 10),
          Text(task.description, style: theme.textTheme.bodyMedium),
          const SizedBox(height: 18),
          Wrap(
            spacing: 18,
            runSpacing: 10,
            children: [
              _MetaItem(label: '班', value: teamName),
              _MetaItem(label: '担当者', value: task.owner),
              _MetaItem(
                label: '期限',
                value: '${task.deadline.month}/${task.deadline.day}',
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text('進捗 ${task.progress}%', style: theme.textTheme.titleMedium),
          const SizedBox(height: 8),
          ProgressBar(value: task.progress, height: 12),
        ],
      ),
    );
  }

  Color _statusColor(TaskStatus status) {
    switch (status) {
      case TaskStatus.notStarted:
        return const Color(0xFF94A3B8);
      case TaskStatus.inProgress:
        return const Color(0xFFF59E0B);
      case TaskStatus.done:
        return const Color(0xFF16A34A);
      case TaskStatus.blocked:
        return const Color(0xFFDC2626);
    }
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

class _MetaItem extends StatelessWidget {
  const _MetaItem({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: theme.textTheme.bodySmall),
        const SizedBox(height: 4),
        Text(value, style: theme.textTheme.titleMedium),
      ],
    );
  }
}

class _TaskSteps extends StatelessWidget {
  const _TaskSteps({required this.task});

  final Task task;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return FlowbitCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('タスク工程管理', style: theme.textTheme.titleLarge),
          const SizedBox(height: 12),
          for (final step in task.steps) ...[
            TaskStepTile(step: step),
            const SizedBox(height: 10),
          ],
        ],
      ),
    );
  }
}

class _TaskComments extends StatelessWidget {
  const _TaskComments({required this.task});

  final Task task;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return FlowbitCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('コメント', style: theme.textTheme.titleLarge),
          const SizedBox(height: 12),
          if (task.comments.isEmpty)
            Text('コメントはまだありません。', style: theme.textTheme.bodyMedium)
          else
            for (final comment in task.comments) ...[
              CommentCard(comment: comment),
              const SizedBox(height: 10),
            ],
        ],
      ),
    );
  }
}

class _MessagePage extends StatelessWidget {
  const _MessagePage({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: FlowbitCard(child: Text(message)),
      ),
    );
  }
}
