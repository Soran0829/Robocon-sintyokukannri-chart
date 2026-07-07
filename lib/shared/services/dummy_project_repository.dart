import '../models/comment.dart';
import '../models/dependency_link.dart';
import '../models/project.dart';
import '../models/task.dart';
import '../models/task_step.dart';
import '../models/team.dart';
import 'project_repository.dart';

class DummyProjectRepository implements ProjectRepository {
  DummyProjectRepository();

  @override
  Future<Project> fetchProject() async {
    await Future<void>.delayed(const Duration(milliseconds: 250));
    return _project;
  }

  @override
  Future<List<DependencyLink>> fetchDependencyLinks() async {
    await Future<void>.delayed(const Duration(milliseconds: 150));
    return _dependencyLinks;
  }

  @override
  Future<Team?> fetchTeamById(String teamId) async {
    final project = await fetchProject();
    for (final team in project.teams) {
      if (team.id == teamId) return team;
    }
    return null;
  }

  @override
  Future<Task?> fetchTaskById(String taskId) async {
    final project = await fetchProject();
    for (final team in project.teams) {
      for (final task in team.tasks) {
        if (task.id == taskId) return task;
      }
    }
    return null;
  }

  Project get _project {
    final now = DateTime.now();

    return Project(
      id: 'robomaster-2025',
      name: 'RoboMaster 2025',
      progress: 82,
      teams: [
        Team(
          id: 'design',
          name: '設計班',
          members: const ['田中', '山本', '佐藤', '森', '中村', '小林', '高橋', '伊藤'],
          progress: 80,
          summary: 'CADとレビューを中心に、製作班へ渡す設計データを整備中。',
          tasks: [
            Task(
              id: 'cad-review',
              teamId: 'design',
              title: 'CADデータ最終レビュー',
              description: '製作班に渡す前に、干渉、穴位置、重量を確認する。',
              owner: '田中',
              deadline: now.add(const Duration(days: 2)),
              priority: TaskPriority.today,
              status: TaskStatus.inProgress,
              progress: 70,
              blocker: null,
              steps: _steps(now, [
                ('CAD設計', TaskStepStatus.done, '主要部品の配置は確定。'),
                ('レビュー', TaskStepStatus.inProgress, 'アーム周辺のクリアランス確認中。'),
                ('製作用データ出力', TaskStepStatus.notStarted, 'レビュー後にDXF/STLを出力。'),
              ], '田中'),
              comments: _comments(now, '田中', '製作班から穴径の確認依頼あり。'),
            ),
            Task(
              id: 'sensor-board-mount',
              teamId: 'design',
              title: 'センサー基板取付設計',
              description: 'センサー基板の固定方法と配線逃げを決める。',
              owner: '山本',
              deadline: now.subtract(const Duration(days: 1)),
              priority: TaskPriority.thisWeek,
              status: TaskStatus.blocked,
              progress: 45,
              blocker: '仕様確認待ち',
              steps: _steps(now, [
                ('寸法確認', TaskStepStatus.done, '基板外形は確定。'),
                ('固定方法検討', TaskStepStatus.blocked, '回路班からコネクタ高さの回答待ち。'),
                ('図面反映', TaskStepStatus.notStarted, '固定方法が決まり次第対応。'),
              ], '山本'),
              comments: _comments(now, '山本', '基板の向きで配線ルートが大きく変わる。'),
            ),
          ],
        ),
        Team(
          id: 'circuit',
          name: '回路班',
          members: const ['佐藤', '鈴木', '井上', '加藤', '木村', '林'],
          progress: 60,
          summary: '基板の動作確認が進行中。制御班への引き渡しがボトルネック。',
          tasks: [
            Task(
              id: 'board-test',
              teamId: 'circuit',
              title: '基板の動作確認',
              description: '電源、通信、センサー入力が仕様通り動くか確認する。',
              owner: '佐藤',
              deadline: now.add(const Duration(days: 1)),
              priority: TaskPriority.today,
              status: TaskStatus.inProgress,
              progress: 60,
              blocker: '部品待ち',
              steps: _steps(now, [
                ('電源確認', TaskStepStatus.done, '5V/12Vともに安定。'),
                ('通信確認', TaskStepStatus.inProgress, 'CAN通信の波形を確認中。'),
                ('センサー入力確認', TaskStepStatus.blocked, '代替コネクタ到着待ち。'),
              ], '佐藤'),
              comments: _comments(now, '佐藤', '制御班の結合テスト予定に影響あり。'),
            ),
            Task(
              id: 'power-routing',
              teamId: 'circuit',
              title: '電源配線ルート確定',
              description: '発熱とメンテナンス性を考慮して電源配線を確定する。',
              owner: '鈴木',
              deadline: now.add(const Duration(days: 5)),
              priority: TaskPriority.thisWeek,
              status: TaskStatus.inProgress,
              progress: 55,
              blocker: null,
              steps: _steps(now, [
                ('電流見積もり', TaskStepStatus.done, 'ピーク電流を再計算済み。'),
                ('ルート検討', TaskStepStatus.inProgress, '製作班と固定位置を相談中。'),
                ('図面共有', TaskStepStatus.notStarted, '確定後に共有。'),
              ], '鈴木'),
              comments: _comments(now, '鈴木', 'アーム回転部だけ保護チューブを追加したい。'),
            ),
          ],
        ),
        Team(
          id: 'fabrication',
          name: '製作班',
          members: const [
            '鈴木',
            '渡辺',
            '前田',
            '岡田',
            '藤井',
            '村上',
            '長谷川',
            '石田',
            '近藤',
            '太田',
          ],
          progress: 90,
          summary: '主要部品はほぼ完成。追加加工と微調整を進めている。',
          tasks: [
            Task(
              id: 'arm-parts',
              teamId: 'fabrication',
              title: 'アーム部品加工',
              description: 'アルミ部品の切削、穴あけ、バリ取りを完了させる。',
              owner: '鈴木',
              deadline: now.subtract(const Duration(days: 2)),
              priority: TaskPriority.today,
              status: TaskStatus.blocked,
              progress: 80,
              blocker: '設計変更待ち',
              steps: _steps(now, [
                ('材料準備', TaskStepStatus.done, '材料は確保済み。'),
                ('加工', TaskStepStatus.inProgress, '一部穴位置を保留。'),
                ('仕上げ', TaskStepStatus.notStarted, '加工後に実施。'),
              ], '鈴木'),
              comments: _comments(now, '鈴木', '設計班の最終レビュー後に再開。'),
            ),
            Task(
              id: 'frame-assembly',
              teamId: 'fabrication',
              title: 'フレーム仮組み',
              description: '全体フレームを仮組みし、干渉と重心を確認する。',
              owner: '渡辺',
              deadline: now.add(const Duration(days: 4)),
              priority: TaskPriority.thisWeek,
              status: TaskStatus.done,
              progress: 100,
              blocker: null,
              steps: _steps(now, [
                ('部品確認', TaskStepStatus.done, '不足なし。'),
                ('仮組み', TaskStepStatus.done, '組み付け完了。'),
                ('干渉確認', TaskStepStatus.done, '大きな問題なし。'),
              ], '渡辺'),
              comments: _comments(now, '渡辺', '回路固定用のスペースは少し余裕あり。'),
            ),
          ],
        ),
        Team(
          id: 'control',
          name: '制御班',
          members: const ['伊藤', '山田', '松本', '清水', '斎藤', '橋本', '阿部'],
          progress: 40,
          summary: '基板完成待ちにより結合テストが停止。優先的な確認が必要。',
          tasks: [
            Task(
              id: 'control-integration',
              teamId: 'control',
              title: '制御プログラム結合テスト',
              description: '実機基板でモーター、センサー、通信を結合して確認する。',
              owner: '山田',
              deadline: now.add(const Duration(days: 1)),
              priority: TaskPriority.today,
              status: TaskStatus.blocked,
              progress: 35,
              blocker: '基板完成待ち',
              steps: _steps(now, [
                ('シミュレータ確認', TaskStepStatus.done, '基本動作はOK。'),
                ('実機接続', TaskStepStatus.blocked, '回路班の動作確認待ち。'),
                ('ログ確認', TaskStepStatus.notStarted, '実機接続後に実施。'),
              ], '山田'),
              comments: _comments(now, '山田', '基板が来るまでテストコードを整理する。'),
            ),
            Task(
              id: 'motor-tuning',
              teamId: 'control',
              title: 'モーター制御調整',
              description: '速度制御と停止精度のパラメータを調整する。',
              owner: '伊藤',
              deadline: now.add(const Duration(days: 3)),
              priority: TaskPriority.thisWeek,
              status: TaskStatus.inProgress,
              progress: 45,
              blocker: null,
              steps: _steps(now, [
                ('制御式確認', TaskStepStatus.done, 'PIDの初期値を設定。'),
                ('単体テスト', TaskStepStatus.inProgress, 'ベンチで確認中。'),
                ('実機調整', TaskStepStatus.notStarted, '結合後に実施。'),
              ], '伊藤'),
              comments: _comments(now, '伊藤', '発熱が出るため連続運転条件を確認したい。'),
            ),
          ],
        ),
      ],
    );
  }

  List<DependencyLink> get _dependencyLinks {
    return const [
      DependencyLink(
        id: 'design-to-fabrication',
        fromTeamId: 'design',
        toTeamId: 'fabrication',
        reason: '製作用CADデータ待ち',
        impact: 'アーム部品加工が一部停止',
        isBlocking: true,
      ),
      DependencyLink(
        id: 'fabrication-to-circuit',
        fromTeamId: 'fabrication',
        toTeamId: 'circuit',
        reason: '基板固定位置の確認待ち',
        impact: '配線ルート確定が遅延',
        isBlocking: false,
      ),
      DependencyLink(
        id: 'circuit-to-control',
        fromTeamId: 'circuit',
        toTeamId: 'control',
        reason: '基板完成待ち',
        impact: '制御プログラム結合テストが停止',
        isBlocking: true,
      ),
    ];
  }

  List<TaskStep> _steps(
    DateTime now,
    List<(String title, TaskStepStatus status, String comment)> values,
    String updatedBy,
  ) {
    return [
      for (final (index, value) in values.indexed)
        TaskStep(
          id: 'step-$index-${value.$1}',
          title: value.$1,
          status: value.$2,
          comment: value.$3,
          image: null,
          updatedAt: now.subtract(Duration(hours: index + 1)),
          updatedBy: updatedBy,
        ),
    ];
  }

  List<Comment> _comments(DateTime now, String author, String text) {
    return [
      Comment(
        id: 'comment-${now.microsecondsSinceEpoch}-$author',
        text: text,
        createdAt: now.subtract(const Duration(hours: 2)),
        author: author,
      ),
    ];
  }
}
