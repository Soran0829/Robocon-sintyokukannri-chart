import '../models/dependency_link.dart';
import '../models/project.dart';
import '../models/task.dart';
import '../models/team.dart';
import 'project_repository.dart';

class SupabaseProjectRepository implements ProjectRepository {
  // 今回はSupabase本接続を作りません。
  // ただし将来はこのクラスに SupabaseClient を注入し、下のメソッドでDBから取得します。
  // UI側は ProjectRepository だけを見ているので、差し替え範囲をここへ閉じ込められます。
  @override
  Future<Project> fetchProject() {
    throw UnimplementedError('Supabase接続時に実装します。');
  }

  @override
  Future<List<DependencyLink>> fetchDependencyLinks() {
    throw UnimplementedError('Supabase接続時に実装します。');
  }

  @override
  Future<Task?> fetchTaskById(String taskId) {
    throw UnimplementedError('Supabase接続時に実装します。');
  }

  @override
  Future<Team?> fetchTeamById(String teamId) {
    throw UnimplementedError('Supabase接続時に実装します。');
  }
}
