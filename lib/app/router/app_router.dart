import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/dashboard/presentation/dashboard_screen.dart';
import '../../features/dependency/presentation/dependency_screen.dart';
import '../../features/settings/presentation/settings_screen.dart';
import '../../features/task/presentation/task_detail_screen.dart';
import '../../features/team/presentation/team_detail_screen.dart';
import '../widgets/flowbit_shell.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    // ShellRoute keeps the side navigation visible while the inner page changes.
    ShellRoute(
      builder: (context, state, child) {
        return FlowbitShell(location: state.uri.path, child: child);
      },
      routes: [
        GoRoute(
          path: '/',
          name: 'dashboard',
          builder: (context, state) => const DashboardScreen(),
        ),
        GoRoute(
          path: '/teams/:teamId',
          name: 'team-detail',
          builder: (context, state) {
            final teamId = state.pathParameters['teamId']!;
            return TeamDetailScreen(teamId: teamId);
          },
        ),
        GoRoute(
          path: '/tasks/:taskId',
          name: 'task-detail',
          builder: (context, state) {
            final taskId = state.pathParameters['taskId']!;
            return TaskDetailScreen(taskId: taskId);
          },
        ),
        GoRoute(
          path: '/dependency',
          name: 'dependency',
          builder: (context, state) => const DependencyScreen(),
        ),
        GoRoute(
          path: '/settings',
          name: 'settings',
          builder: (context, state) => const SettingsScreen(),
        ),
      ],
    ),
  ],
);

Page<void> fadePage({required LocalKey key, required Widget child}) {
  return CustomTransitionPage<void>(
    key: key,
    child: child,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return FadeTransition(opacity: animation, child: child);
    },
  );
}
