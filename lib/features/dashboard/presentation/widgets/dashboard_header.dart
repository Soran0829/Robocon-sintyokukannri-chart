import 'package:flutter/material.dart';

class DashboardHeader extends StatelessWidget {
  const DashboardHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Flowbit', style: theme.textTheme.headlineMedium),
              const SizedBox(height: 4),
              Text(
                'Keep Every Project in Orbit.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: const Color(0xFF64748B),
                ),
              ),
            ],
          ),
        ),
        IconButton.filledTonal(
          tooltip: '検索',
          onPressed: () {},
          icon: const Icon(Icons.search),
        ),
        const SizedBox(width: 8),
        IconButton.filledTonal(
          tooltip: '通知',
          onPressed: () {},
          icon: const Icon(Icons.notifications_outlined),
        ),
      ],
    );
  }
}
