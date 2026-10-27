import 'dart:async';

import 'package:flutter/material.dart';

/// Fades and slides [child] in the first time it scrolls into view.
///
/// Honors the platform "reduce motion" setting by showing the child
/// immediately.
class Reveal extends StatefulWidget {
  const Reveal({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.distance = 28,
    this.onVisible,
  });

  final Widget child;
  final Duration delay;
  final double distance;
  final VoidCallback? onVisible;

  @override
  State<Reveal> createState() => _RevealState();
}

class _RevealState extends State<Reveal> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 800),
  );
  late final Animation<double> _curve =
      CurvedAnimation(parent: _controller, curve: Curves.easeOutQuart);

  ScrollPosition? _position;
  Timer? _timer;
  bool _triggered = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_triggered) return;
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.value = 1;
      _triggered = true;
      widget.onVisible?.call();
      return;
    }
    final position = Scrollable.maybeOf(context)?.position;
    if (position != _position) {
      _position?.removeListener(_check);
      _position = position;
      _position?.addListener(_check);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) => _check());
  }

  void _check() {
    if (_triggered || !mounted) return;
    final box = context.findRenderObject();
    if (box is! RenderBox || !box.attached || !box.hasSize) return;
    final top = box.localToGlobal(Offset.zero).dy;
    if (top < MediaQuery.sizeOf(context).height * 0.92) {
      _triggered = true;
      _position?.removeListener(_check);
      _timer = Timer(widget.delay, () {
        if (!mounted) return;
        _controller.forward();
        widget.onVisible?.call();
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _position?.removeListener(_check);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _curve,
      child: widget.child,
      builder: (context, child) => Opacity(
        opacity: _curve.value,
        child: Transform.translate(
          offset: Offset(0, widget.distance * (1 - _curve.value)),
          child: child,
        ),
      ),
    );
  }
}
