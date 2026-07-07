import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../shared/models/dependency_link.dart';
import '../../../shared/models/project.dart';
import '../../../shared/services/project_providers.dart';
import '../../../shared/widgets/fade_in.dart';
import '../../../shared/widgets/flowbit_card.dart';
import 'widgets/bottleneck_card.dart';
import 'widgets/dashboard_header.dart';
import 'widgets/overall_progress_card.dart';
import 'widgets/team_progress_card.dart';
import 'widgets/today_tasks_panel.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final projectAsync = ref.watch(projectProvider);
    final dependencyAsync = ref.watch(dependencyLinksProvider);

    return projectAsync.when(
      loading: () => const _DashboardLoading(),
      error: (error, stackTrace) => _DashboardError(message: error.toString()),
      data: (project) {
        final links = dependencyAsync.value ?? const <DependencyLink>[];
        return FadeIn(
          child: _DashboardContent(project: project, links: links),
        );
      },
    );
  }
}

class _DashboardContent extends StatelessWidget {
  const _DashboardContent({required this.project, required this.links});

  final Project project;
  final List<DependencyLink> links;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isWide = width >= 1180;

    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(width < 700 ? 16 : 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const DashboardHeader(),
            const SizedBox(height: 24),
            if (isWide)
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: _DashboardMainColumn(project: project, links: links),
                  ),
                  const SizedBox(width: 20),
                  SizedBox(
                    width: 360,
                    child: _DashboardSideColumn(project: project, links: links),
                  ),
                ],
              )
            else
              Column(
                children: [
                  _DashboardMainColumn(project: project, links: links),
                  const SizedBox(height: 16),
                  _DashboardSideColumn(project: project, links: links),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class _DashboardMainColumn extends StatelessWidget {
  const _DashboardMainColumn({required this.project, required this.links});

  final Project project;
  final List<DependencyLink> links;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        OverallProgressCard(project: project),
        const SizedBox(height: 16),
        Text('班別進捗', style: theme.textTheme.titleLarge),
        const SizedBox(height: 12),
        LayoutBuilder(
          builder: (context, constraints) {
            final cardWidth = constraints.maxWidth >= 860
                ? (constraints.maxWidth - 36) / 4
                : constraints.maxWidth >= 560
                ? (constraints.maxWidth - 12) / 2
                : constraints.maxWidth;

            return Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                for (final team in project.teams)
                  SizedBox(
                    width: cardWidth,
                    child: TeamProgressCard(
                      team: team,
                      onTap: () => context.go('/teams/${team.id}'),
                    ),
                  ),
              ],
            );
          },
        ),
        const SizedBox(height: 16),
        _StalledTasksTable(project: project),
      ],
    );
  }
}

class _DashboardSideColumn extends StatelessWidget {
  const _DashboardSideColumn({required this.project, required this.links});

  final Project project;
  final List<DependencyLink> links;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        BottleneckCard(project: project, links: links),
        const SizedBox(height: 16),
        FlowbitCard(child: TodayTasksPanel(project: project)),
      ],
    );
  }
}

class _StalledTasksTable extends StatelessWidget {
  const _StalledTasksTable({required this.project});

  final Project project;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final stalledTasks = [
      for (final team in project.teams)
        for (final task in team.tasks)
          if (task.hasBlocker) (team: team, task: task),
    ];

    return FlowbitCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('止まっているタスク', style: theme.textTheme.titleLarge),
          const SizedBox(height: 12),
          if (stalledTasks.isEmpty)
            Text('停止中のタスクはありません。', style: theme.textTheme.bodyMedium)
          else
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                headingRowColor: WidgetStateProperty.all(
                  const Color(0xFFF8FAFC),
                ),
                columns: const [
                  DataColumn(label: Text('タスク')),
                  DataColumn(label: Text('チーム')),
                  DataColumn(label: Text('原因')),
                  DataColumn(label: Text('進捗')),
                ],
                rows: [
                  for (final entry in stalledTasks)
                    DataRow(
                      cells: [
                        DataCell(Text(entry.task.title)),
                        DataCell(Text(entry.team.name)),
                        DataCell(Text(entry.task.blocker ?? '-')),
                        DataCell(Text('${entry.task.progress}%')),
                      ],
                      onSelectChanged: (_) {
                        context.go('/tasks/${entry.task.id}');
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

class _DashboardLoading extends StatelessWidget {
  const _DashboardLoading();

  @override
  Widget build(BuildContext context) {
    return const Center(child: CircularProgressIndicator());
  }
}

class _DashboardError extends StatelessWidget {
  const _DashboardError({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: FlowbitCard(child: Text('データの読み込みに失敗しました。\n$message')),
      ),
    );
  }
}
