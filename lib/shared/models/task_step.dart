enum TaskStepStatus { notStarted, inProgress, done, blocked }

extension TaskStepStatusText on TaskStepStatus {
  String get label {
    switch (this) {
      case TaskStepStatus.notStarted:
        return '未着手';
      case TaskStepStatus.inProgress:
        return '作業中';
      case TaskStepStatus.done:
        return '完了';
      case TaskStepStatus.blocked:
        return '問題あり';
    }
  }

  String get marker {
    switch (this) {
      case TaskStepStatus.notStarted:
        return '□';
      case TaskStepStatus.inProgress:
        return '■';
      case TaskStepStatus.done:
        return '■';
      case TaskStepStatus.blocked:
        return '■';
    }
  }
}

class TaskStep {
  const TaskStep({
    required this.id,
    required this.title,
    required this.status,
    required this.comment,
    required this.image,
    required this.updatedAt,
    required this.updatedBy,
  });

  final String id;
  final String title;
  final TaskStepStatus status;
  final String comment;

  // 今回は写真アップロードを実装しません。
  // ただし将来Supabase Storage等へ差し替えやすいよう、画像URLの置き場だけ先に用意します。
  final String? image;
  final DateTime updatedAt;
  final String updatedBy;
}
