import 'task.dart';

class Team {
  const Team({
    required this.id,
    required this.name,
    required this.members,
    required this.progress,
    required this.tasks,
    required this.summary,
  });

  final String id;
  final String name;
  final List<String> members;
  final int progress;
  final List<Task> tasks;
  final String summary;

  int get memberCount => members.length;

  int get incompleteTaskCount {
    return tasks.where((task) => !task.isCompleted).length;
  }

  int get blockerCount {
    return tasks
        .where((task) => task.hasBlocker || task.status == TaskStatus.blocked)
        .length;
  }

  int get delayedTaskCount {
    return tasks.where((task) => task.isDelayed).length;
  }
}
