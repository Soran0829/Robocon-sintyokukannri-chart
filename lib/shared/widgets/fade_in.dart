import 'package:flutter/material.dart';

class FadeIn extends StatelessWidget {
  const FadeIn({
    super.key,
    required this.child,
    this.duration = const Duration(milliseconds: 320),
  });

  final Widget child;
  final Duration duration;

  @override
  Widget build(BuildContext context) {
    // TweenAnimationBuilderは状態管理を自分で持たずに、簡単な一回きりのアニメーションを作れます。
    // 画面遷移直後の表示が急に出る印象を減らすための、軽い仕上げです。
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: duration,
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, (1 - value) * 8),
            child: child,
          ),
        );
      },
      child: child,
    );
  }
}
