import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/dependency_link.dart';
import '../models/project.dart';
import '../models/task.dart';
import '../models/team.dart';
import 'dummy_project_repository.dart';
import 'project_repository.dart';

final projectRepositoryProvider = Provider<ProjectRepository>((ref) {
  // Supabaseへ移行するときは、この1行を SupabaseProjectRepository() に差し替える想定です。
  return DummyProjectRepository();
});

final projectProvider = FutureProvider<Project>((ref) async {
  final repository = ref.watch(projectRepositoryProvider);
  return repository.fetchProject();
});

final dependencyLinksProvider = FutureProvider<List<DependencyLink>>((
  ref,
) async {
  final repository = ref.watch(projectRepositoryProvider);
  return repository.fetchDependencyLinks();
});

final teamByIdProvider = FutureProvider.family<Team?, String>((
  ref,
  teamId,
) async {
  final repository = ref.watch(projectRepositoryProvider);
  return repository.fetchTeamById(teamId);
});

final taskByIdProvider = FutureProvider.family<Task?, String>((
  ref,
  taskId,
) async {
  final repository = ref.watch(projectRepositoryProvider);
  return repository.fetchTaskById(taskId);
});
