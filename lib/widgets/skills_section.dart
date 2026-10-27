import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'common/reveal.dart';
import 'common/section_shell.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final mobile = Breakpoints.isMobile(context);

    final platforms = _BentoTile(
      tinted: true,
      title: 'One codebase, every platform',
      body: 'Native-feeling apps for Android and iOS, plus web and desktop builds '
          'from the same Flutter project.',
      footer: const Wrap(
        spacing: 10,
        runSpacing: 10,
        children: [
          _PlatformPill('assets/images/android_icon.png', 'Android'),
          _PlatformPill('assets/images/ios_icon.png', 'iOS'),
          _PlatformPill('assets/images/web_icon.png', 'Web'),
          _PlatformPill('assets/images/desktop_icon.png', 'Desktop'),
        ],
      ),
    );
    final state = _BentoTile(
      icon: 'assets/images/state_management.png',
      title: 'State management',
      body: 'Predictable, testable app state that grows with the product.',
    );
    final api = _BentoTile(
      icon: 'assets/images/api_integration.png',
      title: 'API & Firebase',
      body: 'REST APIs and Firebase services wired up with proper loading, '
          'caching and error states.',
    );
    final ui = _BentoTile(
      image: 'assets/images/uiux_design.webp',
      title: 'Pixel-accurate UI',
      body: 'Screens built faithfully from Figma, with motion that feels native '
          'on every device.',
    );
    final stores = _BentoTile(
      title: 'Store publishing',
      body: 'Signing, store listings, review fixes and releases on Google Play '
          'and the App Store.',
      footer: Row(
        children: [
          Image.asset('assets/images/google_play.png', width: 34, height: 34),
          const SizedBox(width: 14),
          Image.asset('assets/images/app_store.png', width: 34, height: 34),
        ],
      ),
    );
    final perf = _BentoTile(
      icon: 'assets/images/performance_optimization.webp',
      title: 'Performance',
      body: 'Smooth scrolling, lean builds and fast startup on mid-range phones.',
    );

    const gap = 16.0;
    Widget row(Widget a, int fa, Widget b, int fb) => IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(flex: fa, child: a),
              const SizedBox(width: gap),
              Expanded(flex: fb, child: b),
            ],
          ),
        );

    final tiles = [platforms, state, api, ui, stores, perf];

    return SectionShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeading(
            title: 'What I bring to a project',
            subtitle: 'The skills behind every app in my portfolio, from the '
                'first screen to the store release.',
          ),
          const SizedBox(height: 56),
          if (mobile)
            for (final (i, t) in tiles.indexed)
              Padding(
                padding: const EdgeInsets.only(bottom: gap),
                child: Reveal(delay: Duration(milliseconds: 40 * i), child: t),
              )
          else ...[
            Reveal(child: row(platforms, 3, state, 2)),
            const SizedBox(height: gap),
            Reveal(
              delay: const Duration(milliseconds: 80),
              child: row(api, 2, ui, 3),
            ),
            const SizedBox(height: gap),
            Reveal(
              delay: const Duration(milliseconds: 160),
              child: row(stores, 3, perf, 2),
            ),
          ],
        ],
      ),
    );
  }
}

class _BentoTile extends StatefulWidget {
  const _BentoTile({
    required this.title,
    required this.body,
    this.icon,
    this.image,
    this.footer,
    this.tinted = false,
  });

  final String title;
  final String body;
  final String? icon;
  final String? image;
  final Widget? footer;
  final bool tinted;

  @override
  State<_BentoTile> createState() => _BentoTileState();
}

class _BentoTileState extends State<_BentoTile> {
  final _local = ValueNotifier<Offset?>(null);

  @override
  void dispose() {
    _local.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final text = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.icon != null) ...[
          Container(
            width: 52,
            height: 52,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.surfaceHi,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.line),
            ),
            child: Image.asset(widget.icon!),
          ),
          const SizedBox(height: 28),
        ],
        Text(
          widget.title,
          style: AppText.display.copyWith(
            fontSize: widget.tinted ? 30 : 24,
            letterSpacing: -0.6,
            height: 1.15,
          ),
        ),
        const SizedBox(height: 10),
        Text(widget.body, style: AppText.body.copyWith(fontSize: 16)),
        if (widget.footer != null) ...[
          const SizedBox(height: 28),
          widget.footer!,
        ],
      ],
    );

    final content = widget.image == null
        ? text
        : !Breakpoints.isDesktop(context)
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: Image.asset(widget.image!, height: 150),
                  ),
                  const SizedBox(height: 24),
                  text,
                ],
              )
            : Row(
                children: [
                  Expanded(child: text),
                  const SizedBox(width: 20),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: Image.asset(widget.image!, width: 200),
                  ),
                ],
              );

    return MouseRegion(
      onHover: (e) => _local.value = e.localPosition,
      onExit: (_) => _local.value = null,
      child: ValueListenableBuilder<Offset?>(
        valueListenable: _local,
        child: Padding(padding: const EdgeInsets.all(30), child: content),
        builder: (context, pos, child) {
          final hovered = pos != null;
          return AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppRadius.card),
              border: Border.all(
                color: hovered
                    ? AppColors.accent.withValues(alpha: 0.45)
                    : AppColors.line,
              ),
              color: AppColors.surface,
              gradient: widget.tinted
                  ? LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        AppColors.accent.withValues(alpha: 0.16),
                        AppColors.surface,
                      ],
                    )
                  : null,
            ),
            child: CustomPaint(
              painter: _SpotlightPainter(pos),
              child: child,
            ),
          );
        },
      ),
    );
  }
}

class _SpotlightPainter extends CustomPainter {
  _SpotlightPainter(this.pos);
  final Offset? pos;

  @override
  void paint(Canvas canvas, Size size) {
    final p = pos;
    if (p == null) return;
    final rect = Rect.fromCircle(center: p, radius: 260);
    canvas.drawRect(
      Offset.zero & size,
      Paint()
        ..shader = RadialGradient(colors: [
          AppColors.accent.withValues(alpha: 0.10),
          AppColors.accent.withValues(alpha: 0),
        ]).createShader(rect),
    );
  }

  @override
  bool shouldRepaint(_SpotlightPainter old) => old.pos != pos;
}

class _PlatformPill extends StatelessWidget {
  const _PlatformPill(this.asset, this.label);

  final String asset;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 9, 16, 9),
      decoration: ShapeDecoration(
        color: AppColors.bg.withValues(alpha: 0.5),
        shape: const StadiumBorder(side: BorderSide(color: AppColors.lineStrong)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(asset, width: 18, height: 18),
          const SizedBox(width: 8),
          Text(
            label,
            style: const TextStyle(
              color: AppColors.text,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
