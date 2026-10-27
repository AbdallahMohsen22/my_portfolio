import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

const List<(String, String)> _stack = [
  ('assets/images/flutter.png', 'Flutter'),
  ('assets/images/dart.png', 'Dart'),
  ('assets/images/firebase.png', 'Firebase'),
  ('assets/images/state_management.png', 'State management'),
  ('assets/images/api_integration.png', 'REST APIs'),
  ('assets/images/github.png', 'GitHub'),
  ('assets/images/google_play.png', 'Google Play'),
  ('assets/images/app_store.png', 'App Store'),
  ('assets/images/laravel.png', 'Laravel'),
  ('assets/images/python.png', 'Python'),
  ('assets/images/java.png', 'Java'),
  ('assets/images/c++.png', 'C++'),
];

/// Endless strip of the tools I work with. Pauses on hover and stays still
/// when the user prefers reduced motion.
class TechMarquee extends StatefulWidget {
  const TechMarquee({super.key});

  @override
  State<TechMarquee> createState() => _TechMarqueeState();
}

class _TechMarqueeState extends State<TechMarquee>
    with SingleTickerProviderStateMixin {
  static const double _itemWidth = 210;
  static const double _rowWidth = _itemWidth * 12;

  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 40),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.stop();
    } else if (!_controller.isAnimating) {
      _controller.repeat();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final row = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (final (asset, label) in _stack)
          SizedBox(
            width: _itemWidth,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(asset, width: 26, height: 26),
                const SizedBox(width: 12),
                Text(
                  label,
                  style: const TextStyle(
                    color: AppColors.muted,
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
      ],
    );

    return MouseRegion(
      onEnter: (_) => _controller.stop(),
      onExit: (_) {
        if (!MediaQuery.disableAnimationsOf(context)) _controller.repeat();
      },
      child: Container(
        height: 84,
        decoration: const BoxDecoration(
          border: Border.symmetric(
            horizontal: BorderSide(color: AppColors.line),
          ),
        ),
        child: ShaderMask(
          shaderCallback: (rect) => const LinearGradient(
            colors: [
              Colors.transparent,
              Colors.white,
              Colors.white,
              Colors.transparent,
            ],
            stops: [0, 0.12, 0.88, 1],
          ).createShader(rect),
          child: ClipRect(
            child: AnimatedBuilder(
              animation: _controller,
              child: OverflowBox(
                maxWidth: double.infinity,
                alignment: Alignment.centerLeft,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [row, row, row],
                ),
              ),
              builder: (context, child) => Transform.translate(
                offset: Offset(-_controller.value * _rowWidth, 0),
                child: child,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
