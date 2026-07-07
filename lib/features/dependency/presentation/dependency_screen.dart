import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../shared/models/dependency_link.dart';
import '../../../shared/models/project.dart';
import '../../../shared/services/project_providers.dart';
import '../../../shared/widgets/fade_in.dart';
import '../../../shared/widgets/flowbit_card.dart';
import '../../../shared/widgets/status_badge.dart';
import 'widgets/dependency_graph.dart';

class DependencyScreen extends ConsumerWidget {
  const DependencyScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final projectAsync = ref.watch(projectProvider);
    final linksAsync = ref.watch(dependencyLinksProvider);

    return projectAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stackTrace) => _MessagePage(message: error.toString()),
      data: (project) {
        final links = linksAsync.value ?? const <DependencyLink>[];
        return FadeIn(
          child: _DependencyContent(project: project, links: links),
        );
      },
    );
  }
}

class _DependencyContent extends StatelessWidget {
  const _DependencyContent({required this.project, required this.links});

  final Project project;
  final List<DependencyLink> links;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(
          MediaQuery.sizeOf(context).width < 700 ? 16 : 28,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('依存関係', style: theme.textTheme.headlineMedium),
            const SizedBox(height: 6),
            Text(
              '班同士の待ち関係から、全体を止めている原因を見ます。',
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 20),
            DependencyGraph(teams: project.teams, links: links),
            const SizedBox(height: 20),
            FlowbitCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('依存リンク一覧', style: theme.textTheme.titleLarge),
                  const SizedBox(height: 12),
                  for (final link in links) ...[
                    _DependencyLinkRow(
                      link: link,
                      fromTeam: _teamName(link.fromTeamId),
                      toTeam: _teamName(link.toTeamId),
                    ),
                    const SizedBox(height: 10),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _teamName(String teamId) {
    for (final team in project.teams) {
      if (team.id == teamId) return team.name;
    }
    return '不明な班';
  }
}

class _DependencyLinkRow extends StatelessWidget {
  const _DependencyLinkRow({
    required this.link,
    required this.fromTeam,
    required this.toTeam,
  });

  final DependencyLink link;
  final String fromTeam;
  final String toTeam;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('$fromTeam → $toTeam', style: theme.textTheme.titleMedium),
                const SizedBox(height: 6),
                Text('理由: ${link.reason}', style: theme.textTheme.bodyMedium),
                Text('影響: ${link.impact}', style: theme.textTheme.bodyMedium),
              ],
            ),
          ),
          const SizedBox(width: 12),
          StatusBadge(
            label: link.isBlocking ? '停止中' : '注意',
            color: link.isBlocking
                ? const Color(0xFFDC2626)
                : const Color(0xFFF97316),
          ),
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
