import 'team.dart';

class Project {
  const Project({
    required this.id,
    required this.name,
    required this.progress,
    required this.teams,
  });

  final String id;
  final String name;
  final int progress;
  final List<Team> teams;

  int get totalTaskCount {
    return teams.fold(0, (total, team) => total + team.tasks.length);
  }

  int get completedTaskCount {
    return teams.fold(
      0,
      (total, team) =>
          total + team.tasks.where((task) => task.isCompleted).length,
    );
  }

  int get delayedTaskCount {
    return teams.fold(0, (total, team) => total + team.delayedTaskCount);
  }

  int get blockerCount {
    return teams.fold(0, (total, team) => total + team.blockerCount);
  }
}
