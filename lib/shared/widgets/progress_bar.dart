import 'package:flutter/material.dart';

class ProgressBar extends StatelessWidget {
  const ProgressBar({
    super.key,
    required this.value,
    this.height = 10,
    this.color,
    this.backgroundColor = const Color(0xFFE5E7EB),
  });

  final int value;
  final double height;
  final Color? color;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    final safeValue = value.clamp(0, 100) / 100;
    final effectiveColor = color ?? Theme.of(context).colorScheme.primary;

    return ClipRRect(
      borderRadius: BorderRadius.circular(height),
      child: LinearProgressIndicator(
        minHeight: height,
        value: safeValue,
        color: effectiveColor,
        backgroundColor: backgroundColor,
      ),
    );
  }
}
