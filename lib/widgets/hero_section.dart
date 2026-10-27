import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../constants/sns_links.dart';
import '../theme/app_theme.dart';
import '../utils/open_url.dart';
import '../utils/project_utils.dart';
import 'common/app_button.dart';
import 'common/reveal.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({
    super.key,
    required this.pointer,
    required this.onProjectsTap,
    required this.onContactTap,
  });

  final ValueNotifier<Offset?> pointer;
  final VoidCallback onProjectsTap;
  final VoidCallback onContactTap;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final desktop = size.width >= Breakpoints.desktop;
    final mobile = size.width < Breakpoints.mobile;

    final copy = _HeroCopy(
      mobile: mobile,
      centered: !desktop,
      onProjectsTap: onProjectsTap,
      onContactTap: onContactTap,
    );
    final visual = _HeroVisual(
      pointer: pointer,
      size: desktop ? 500 : (mobile ? size.width - 40 : 420),
    );

    return ConstrainedBox(
      constraints: BoxConstraints(
        minHeight: desktop ? math.min(size.height, 960) : 0,
      ),
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          mobile ? 20 : 40,
          desktop ? 96 : 120,
          mobile ? 20 : 40,
          desktop ? 40 : 24,
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: Breakpoints.maxContent),
            child: desktop
                ? Row(
                    children: [
                      Expanded(flex: 6, child: copy),
                      const SizedBox(width: 24),
                      Expanded(flex: 5, child: Center(child: visual)),
                    ],
                  )
                : Column(
                    children: [copy, const SizedBox(height: 48), visual],
                  ),
          ),
        ),
      ),
    );
  }
}

class _HeroCopy extends StatelessWidget {
  const _HeroCopy({
    required this.mobile,
    required this.centered,
    required this.onProjectsTap,
    required this.onContactTap,
  });

  final bool mobile;
  final bool centered;
  final VoidCallback onProjectsTap;
  final VoidCallback onContactTap;

  @override
  Widget build(BuildContext context) {
    final cross = centered ? CrossAxisAlignment.center : CrossAxisAlignment.start;
    final align = centered ? TextAlign.center : TextAlign.start;
    final headline = AppText.display.copyWith(
      fontSize: mobile ? 44 : 68,
      letterSpacing: mobile ? -1.2 : -2.4,
    );

    return Column(
      crossAxisAlignment: cross,
      children: [
        const Reveal(child: _AvailabilityPill()),
        const SizedBox(height: 28),
        Reveal(
          delay: const Duration(milliseconds: 120),
          child: Text.rich(
            TextSpan(
              children: [
                const TextSpan(text: 'I build Flutter apps\n'),
                TextSpan(
                  text: 'people love to use.',
                  style: headline.copyWith(color: AppColors.accent),
                ),
              ],
            ),
            textAlign: align,
            style: headline,
          ),
        ),
        const SizedBox(height: 24),
        Reveal(
          delay: const Duration(milliseconds: 240),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Text(
              "I'm Abdallah Mohsen, a Flutter developer with ${projects.length} "
              'apps live on the App Store and Google Play.',
              textAlign: align,
              style: AppText.body.copyWith(fontSize: mobile ? 17 : 19),
            ),
          ),
        ),
        const SizedBox(height: 36),
        Reveal(
          delay: const Duration(milliseconds: 360),
          child: Wrap(
            spacing: 14,
            runSpacing: 14,
            alignment: centered ? WrapAlignment.center : WrapAlignment.start,
            children: [
              AppButton(
                label: 'View projects',
                icon: Icons.arrow_forward_rounded,
                onPressed: onProjectsTap,
              ),
              AppButton(
                label: 'Get in touch',
                style: AppButtonStyle.outline,
                onPressed: onContactTap,
              ),
            ],
          ),
        ),
        const SizedBox(height: 40),
        Reveal(
          delay: const Duration(milliseconds: 480),
          child: Wrap(
            spacing: 10,
            alignment: centered ? WrapAlignment.center : WrapAlignment.start,
            children: [
              for (final s in socialLinks.take(3))
                SocialIconButton(
                  asset: s.icon,
                  tooltip: s.label,
                  onTap: () => openUrl(s.url),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _AvailabilityPill extends StatefulWidget {
  const _AvailabilityPill();

  @override
  State<_AvailabilityPill> createState() => _AvailabilityPillState();
}

class _AvailabilityPillState extends State<_AvailabilityPill>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1600),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _pulse.stop();
    } else if (!_pulse.isAnimating) {
      _pulse.repeat();
    }
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 8, 16, 8),
      decoration: ShapeDecoration(
        color: AppColors.surface,
        shape: const StadiumBorder(side: BorderSide(color: AppColors.line)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: 16,
            height: 16,
            child: AnimatedBuilder(
              animation: _pulse,
              builder: (context, _) => Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 8 + 8 * _pulse.value,
                    height: 8 + 8 * _pulse.value,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.accent
                          .withValues(alpha: 0.45 * (1 - _pulse.value)),
                    ),
                  ),
                  Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.accent,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 8),
          const Text(
            'Available for new projects',
            style: TextStyle(
              color: AppColors.text,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

/// Dash mascot inside an orbit ring, with floating tech chips. The whole
/// composition tilts slightly toward the pointer.
class _HeroVisual extends StatefulWidget {
  const _HeroVisual({required this.pointer, required this.size});

  final ValueNotifier<Offset?> pointer;
  final double size;

  @override
  State<_HeroVisual> createState() => _HeroVisualState();
}

class _HeroVisualState extends State<_HeroVisual>
    with SingleTickerProviderStateMixin {
  late final AnimationController _loop = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 24),
  );
  bool _reduceMotion = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _reduceMotion = MediaQuery.disableAnimationsOf(context);
    if (_reduceMotion) {
      _loop.stop();
    } else if (!_loop.isAnimating) {
      _loop.repeat();
    }
  }

  @override
  void dispose() {
    _loop.dispose();
    super.dispose();
  }

  Offset _parallax() {
    final p = widget.pointer.value;
    final box = context.findRenderObject();
    if (_reduceMotion || p == null || box is! RenderBox || !box.hasSize) {
      return Offset.zero;
    }
    final center = box.localToGlobal(box.size.center(Offset.zero));
    final d = p - center;
    return Offset(
      (d.dx / 600).clamp(-1.0, 1.0),
      (d.dy / 600).clamp(-1.0, 1.0),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.size;
    return SizedBox(
      width: s,
      height: s,
      child: AnimatedBuilder(
        animation: Listenable.merge([_loop, widget.pointer]),
        builder: (context, _) {
          final t = _loop.value * 2 * math.pi;
          final tilt = _parallax();

          Widget bob(Widget child, double phase, double amp) => Transform.translate(
                offset: Offset(
                  tilt.dx * amp * 1.4,
                  math.sin(t * 6 + phase) * amp + tilt.dy * amp,
                ),
                child: child,
              );

          return Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.center,
            children: [
              // Glow
              Container(
                width: s * 0.82,
                height: s * 0.82,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(colors: [
                    AppColors.accent.withValues(alpha: 0.20),
                    AppColors.accent.withValues(alpha: 0),
                  ]),
                ),
              ),
              // Disc
              Container(
                width: s * 0.66,
                height: s * 0.66,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.surface,
                  border: Border.all(color: AppColors.line),
                ),
              ),
              // Orbit ring
              Transform.rotate(
                angle: t,
                child: CustomPaint(
                  size: Size.square(s * 0.86),
                  painter: _OrbitPainter(),
                ),
              ),
              // Mascot
              Transform.translate(
                offset: Offset(tilt.dx * 10, tilt.dy * 10 + math.sin(t * 4) * 6),
                child: Image.asset(
                  'assets/images/dash_avatar.webp',
                  width: s * 0.74,
                  semanticLabel: 'Dash, the Flutter mascot, holding a coffee',
                ),
              ),
              Positioned(
                left: s * 0.0,
                top: s * 0.16,
                child: bob(
                  const _TechChip(asset: 'assets/images/flutter.png', label: 'Flutter'),
                  0,
                  8,
                ),
              ),
              Positioned(
                right: s * 0.0,
                top: s * 0.38,
                child: bob(
                  const _TechChip(asset: 'assets/images/dart.png', label: 'Dart'),
                  2,
                  10,
                ),
              ),
              Positioned(
                left: s * 0.08,
                bottom: s * 0.12,
                child: bob(
                  const _TechChip(asset: 'assets/images/firebase.png', label: 'Firebase'),
                  4,
                  7,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _OrbitPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final r = size.width / 2;
    final dash = Paint()
      ..color = AppColors.lineStrong
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;
    const segments = 72;
    for (int i = 0; i < segments; i += 2) {
      final a0 = i / segments * 2 * math.pi;
      final a1 = (i + 1) / segments * 2 * math.pi;
      canvas.drawArc(Rect.fromCircle(center: center, radius: r), a0, a1 - a0,
          false, dash);
    }
    final dot = Paint()..color = AppColors.accent;
    canvas.drawCircle(center + Offset(r, 0), 5, dot);
    canvas.drawCircle(
        center + Offset(math.cos(2.4) * r, math.sin(2.4) * r), 3, dot);
  }

  @override
  bool shouldRepaint(_OrbitPainter oldDelegate) => false;
}

class _TechChip extends StatelessWidget {
  const _TechChip({required this.asset, required this.label});

  final String asset;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(10, 8, 14, 8),
      decoration: ShapeDecoration(
        color: AppColors.surfaceHi.withValues(alpha: 0.92),
        shape: const StadiumBorder(side: BorderSide(color: AppColors.lineStrong)),
        shadows: const [
          BoxShadow(color: Color(0x66000000), blurRadius: 24, offset: Offset(0, 10)),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(asset, width: 20, height: 20),
          const SizedBox(width: 8),
          Text(
            label,
            style: const TextStyle(
              color: AppColors.text,
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}
