import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../utils/project_utils.dart';
import 'common/reveal.dart';
import 'common/section_shell.dart';
import 'stats_strip.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final desktop = Breakpoints.isDesktop(context);
    final mobile = Breakpoints.isMobile(context);

    final statement = Reveal(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('About me', style: AppText.label.copyWith(fontSize: 13)),
          const SizedBox(height: 18),
          Text(
            'I turn product ideas into apps that people keep on their home screen.',
            style: AppText.display.copyWith(
              fontSize: mobile ? 34 : 46,
              height: 1.12,
              letterSpacing: -1.2,
            ),
          ),
        ],
      ),
    );

    final details = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Reveal(
          delay: const Duration(milliseconds: 100),
          child: Text(
            "I'm a Flutter developer who has shipped ${projects.length} "
            'production apps for clients across the Middle East, from '
            'e-commerce and delivery to HR, healthcare and real estate.',
            style: AppText.body.copyWith(color: AppColors.text, fontSize: 19),
          ),
        ),
        const SizedBox(height: 18),
        Reveal(
          delay: const Duration(milliseconds: 180),
          child: Text(
            'I care about the details that make an app feel right: smooth '
            'animations, clean architecture, fast screens and a release '
            'process that gets builds through store review without surprises.',
            style: AppText.body,
          ),
        ),
        const SizedBox(height: 36),
        for (final (i, item) in _highlights.indexed)
          Reveal(
            delay: Duration(milliseconds: 260 + i * 80),
            child: _Highlight(icon: item.$1, title: item.$2, body: item.$3),
          ),
      ],
    );

    return SectionShell(
      child: Column(
        children: [
          desktop
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 5, child: statement),
                    const SizedBox(width: 80),
                    Expanded(flex: 6, child: details),
                  ],
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [statement, const SizedBox(height: 32), details],
                ),
          SizedBox(height: mobile ? 56 : 88),
          const StatsStrip(),
        ],
      ),
    );
  }
}

const List<(IconData, String, String)> _highlights = [
  (
    Icons.rocket_launch_outlined,
    'Idea to store release',
    'Design handoff, development, testing and publishing on both stores.',
  ),
  (
    Icons.account_tree_outlined,
    'Clean, scalable code',
    'Structured architecture and state management that stay easy to extend.',
  ),
  (
    Icons.hub_outlined,
    'Real-world integrations',
    'REST APIs, Firebase, payments, maps and location services.',
  ),
];

class _Highlight extends StatelessWidget {
  const _Highlight({
    required this.icon,
    required this.title,
    required this.body,
  });

  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 22),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.accent.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: AppColors.accent, size: 22),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: AppColors.text,
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(body, style: AppText.body.copyWith(fontSize: 15.5)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
