import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../shared/services/project_providers.dart';
import '../../../shared/widgets/fade_in.dart';
import '../../../shared/widgets/flowbit_card.dart';
import '../../../shared/widgets/progress_bar.dart';
import '../../task/presentation/widgets/task_card.dart';

class TeamDetailScreen extends ConsumerWidget {
  const TeamDetailScreen({super.key, required this.teamId});

  final String teamId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final teamAsync = ref.watch(teamByIdProvider(teamId));

    return teamAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stackTrace) => _MessagePage(message: error.toString()),
      data: (team) {
        if (team == null) {
          return const _MessagePage(message: 'チームが見つかりません。');
        }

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
                    onPressed: () => context.go('/'),
                    icon: const Icon(Icons.arrow_back),
                    label: const Text('ホームへ戻る'),
                  ),
                  const SizedBox(height: 8),
                  FlowbitCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          team.name,
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          team.summary,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 20),
                        Text('班進捗 ${team.progress}%'),
                        const SizedBox(height: 8),
                        ProgressBar(value: team.progress, height: 12),
                        const SizedBox(height: 20),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            for (final member in team.members)
                              Chip(
                                avatar: const Icon(
                                  Icons.person_outline,
                                  size: 16,
                                ),
                                label: Text(member),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text('タスク一覧', style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 12),
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final cardWidth = constraints.maxWidth >= 900
                          ? (constraints.maxWidth - 16) / 2
                          : constraints.maxWidth;

                      return Wrap(
                        spacing: 16,
                        runSpacing: 16,
                        children: [
                          for (final task in team.tasks)
                            SizedBox(
                              width: cardWidth,
                              child: TaskCard(
                                task: task,
                                teamName: team.name,
                                onTap: () => context.go('/tasks/${task.id}'),
                              ),
                            ),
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
