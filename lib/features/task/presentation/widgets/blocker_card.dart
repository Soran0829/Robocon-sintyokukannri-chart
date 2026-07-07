import 'package:flutter/material.dart';

import '../../../../shared/widgets/flowbit_card.dart';

class BlockerCard extends StatelessWidget {
  const BlockerCard({super.key, required this.blocker});

  final String blocker;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return FlowbitCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.warning_amber_rounded, color: theme.colorScheme.error),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('停止理由', style: theme.textTheme.titleMedium),
                const SizedBox(height: 6),
                Text(blocker, style: theme.textTheme.bodyMedium),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
