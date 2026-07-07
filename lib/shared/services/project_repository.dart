import '../models/dependency_link.dart';
import '../models/project.dart';
import '../models/task.dart';
import '../models/team.dart';

abstract class ProjectRepository {
  // UIは「どこから取得するか」を知りません。
  // 今はダミーデータ、将来はSupabaseから同じ形で返せば画面側を大きく変えずに済みます。
  Future<Project> fetchProject();

  Future<List<DependencyLink>> fetchDependencyLinks();

  Future<Team?> fetchTeamById(String teamId);

  Future<Task?> fetchTaskById(String taskId);
}
