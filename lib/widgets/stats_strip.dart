import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../utils/project_utils.dart';
import 'common/reveal.dart';

/// Real numbers derived from the project list, counting up when they scroll
/// into view.
class StatsStrip extends StatefulWidget {
  const StatsStrip({super.key});

  @override
  State<StatsStrip> createState() => _StatsStripState();
}

class _StatsStripState extends State<StatsStrip> {
  bool _visible = false;

  @override
  Widget build(BuildContext context) {
    final mobile = Breakpoints.isMobile(context);
    final stats = [
      (projects.length, 'Apps shipped'),
      (iosAppCount, 'On the App Store'),
      (androidAppCount, 'On Google Play'),
      (bothStoresCount, 'On both stores'),
    ];

    final tiles = [
      for (final (value, label) in stats)
        _StatTile(value: _visible ? value : 0, label: label),
    ];

    return Reveal(
      onVisible: () => setState(() => _visible = true),
      child: Container(
        padding: EdgeInsets.symmetric(
          vertical: mobile ? 8 : 32,
          horizontal: mobile ? 8 : 16,
        ),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppRadius.card),
          border: Border.all(color: AppColors.line),
        ),
        child: mobile
            ? Column(
                children: [
                  Row(children: [Expanded(child: tiles[0]), Expanded(child: tiles[1])]),
                  Row(children: [Expanded(child: tiles[2]), Expanded(child: tiles[3])]),
                ],
              )
            : IntrinsicHeight(
                child: Row(
                  children: [
                    for (int i = 0; i < tiles.length; i++) ...[
                      if (i > 0)
                        const VerticalDivider(color: AppColors.line, width: 1),
                      Expanded(child: tiles[i]),
                    ],
                  ],
                ),
              ),
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({required this.value, required this.label});

  final int value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final mobile = Breakpoints.isMobile(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
      child: Column(
        children: [
          TweenAnimationBuilder<double>(
            tween: Tween(end: value.toDouble()),
            duration: const Duration(milliseconds: 1400),
            curve: Curves.easeOutCubic,
            builder: (context, v, _) => Text(
              v.round().toString(),
              style: AppText.display.copyWith(
                fontSize: mobile ? 40 : 56,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            textAlign: TextAlign.center,
            style: AppText.body.copyWith(fontSize: 15),
          ),
        ],
      ),
    );
  }
}
