import 'package:flutter/material.dart';

class FlowbitCard extends StatelessWidget {
  const FlowbitCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(20),
  });

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    // Cardの見た目はThemeでまとめているため、ここでは余白だけを受け持ちます。
    // 同じカード表現を全画面で使い回せるようにするための小さな共通Widgetです。
    return Card(
      child: Padding(padding: padding, child: child),
    );
  }
}
