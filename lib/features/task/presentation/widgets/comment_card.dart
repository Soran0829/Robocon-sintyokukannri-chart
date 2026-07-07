import 'package:flutter/material.dart';

import '../../../../shared/models/comment.dart';

class CommentCard extends StatelessWidget {
  const CommentCard({super.key, required this.comment});

  final Comment comment;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(comment.text, style: theme.textTheme.bodyMedium),
          const SizedBox(height: 8),
          Text(
            '${comment.author} ・ ${comment.createdAt.month}/${comment.createdAt.day}',
            style: theme.textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}
