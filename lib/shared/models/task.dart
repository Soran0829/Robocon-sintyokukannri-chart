import 'comment.dart';
import 'task_step.dart';

enum TaskPriority { today, thisWeek, later }

extension TaskPriorityText on TaskPriority {
  String get label {
    switch (this) {
      case TaskPriority.today:
        return '今日中';
      case TaskPriority.thisWeek:
        return '今週';
      case TaskPriority.later:
        return '後で';
    }
  }

  String get marker {
    switch (this) {
      case TaskPriority.today:
        return '赤';
      case TaskPriority.thisWeek:
        return '橙';
      case TaskPriority.later:
        return '黄';
    }
  }
}

enum TaskStatus { notStarted, inProgress, done, blocked }

extension TaskStatusText on TaskStatus {
  String get label {
    switch (this) {
      case TaskStatus.notStarted:
        return '未着手';
      case TaskStatus.inProgress:
        return '作業中';
      case TaskStatus.done:
        return '完了';
      case TaskStatus.blocked:
        return '問題あり';
    }
  }
}

class Task {
  const Task({
    required this.id,
    required this.teamId,
    required this.title,
    required this.description,
    required this.owner,
    required this.deadline,
    required this.priority,
    required this.status,
    required this.progress,
    required this.blocker,
    required this.steps,
    required this.comments,
  });

  final String id;

  // 仕様の必須項目にはありませんが、一覧や詳細画面で所属班を引くために持たせます。
  // Supabaseでは tasks.team_id のような外部キーに置き換えやすい形です。
  final String teamId;
  final String title;
  final String description;
  final String owner;
  final DateTime deadline;
  final TaskPriority priority;
  final TaskStatus status;
  final int progress;
  final String? blocker;
  final List<TaskStep> steps;
  final List<Comment> comments;

  bool get hasBlocker => blocker != null && blocker!.isNotEmpty;

  bool get isCompleted => status == TaskStatus.done;

  bool get isDelayed {
    final today = DateTime.now();
    final dateOnlyToday = DateTime(today.year, today.month, today.day);
    final dateOnlyDeadline = DateTime(
      deadline.year,
      deadline.month,
      deadline.day,
    );
    return !isCompleted && dateOnlyDeadline.isBefore(dateOnlyToday);
  }

  bool get isDueSoon {
    final today = DateTime.now();
    final dateOnlyToday = DateTime(today.year, today.month, today.day);
    final dateOnlyDeadline = DateTime(
      deadline.year,
      deadline.month,
      deadline.day,
    );
    final daysLeft = dateOnlyDeadline.difference(dateOnlyToday).inDays;
    return !isCompleted && daysLeft >= 0 && daysLeft <= 3;
  }
}
