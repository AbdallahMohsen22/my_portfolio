import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../utils/project_utils.dart';
import 'common/app_button.dart';
import 'common/reveal.dart';
import 'common/section_shell.dart';
import 'project_card.dart';
import 'project_details_dialog.dart';

class ProjectsSection extends StatefulWidget {
  const ProjectsSection({super.key});

  @override
  State<ProjectsSection> createState() => _ProjectsSectionState();
}

class _ProjectsSectionState extends State<ProjectsSection> {
  static const int _initialCount = 9;

  ProjectCategory? _filter;
  bool _showAll = false;

  List<ProjectUtils> get _filtered => _filter == null
      ? projects
      : projects.where((p) => p.category == _filter).toList();

  @override
  Widget build(BuildContext context) {
    final filtered = _filtered;
    final visible =
        _showAll ? filtered : filtered.take(_initialCount).toList();

    return SectionShell(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeading(
            title: 'Selected work',
            subtitle: '${projects.length} apps built with Flutter and published '
                'on the App Store and Google Play. Tap any project for details.',
          ),
          const SizedBox(height: 40),
          Reveal(
            child: Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                _FilterChip(
                  label: 'All',
                  count: projects.length,
                  selected: _filter == null,
                  onTap: () => _select(null),
                ),
                for (final c in ProjectCategory.values)
                  _FilterChip(
                    label: c.label,
                    count: projects.where((p) => p.category == c).length,
                    selected: _filter == c,
                    onTap: () => _select(c),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 36),
          LayoutBuilder(
            builder: (context, constraints) {
              final w = constraints.maxWidth;
              final columns = w >= 940 ? 3 : (w >= 600 ? 2 : 1);
              const gap = 22.0;
              final cardWidth = (w - gap * (columns - 1)) / columns;
              return AnimatedSwitcher(
                duration: const Duration(milliseconds: 350),
                switchInCurve: Curves.easeOutCubic,
                transitionBuilder: (child, animation) => FadeTransition(
                  opacity: animation,
                  child: SlideTransition(
                    position: Tween(
                      begin: const Offset(0, 0.02),
                      end: Offset.zero,
                    ).animate(animation),
                    child: child,
                  ),
                ),
                layoutBuilder: (current, previous) =>
                    current ?? const SizedBox.shrink(),
                child: Wrap(
                  key: ValueKey(_filter),
                  spacing: gap,
                  runSpacing: gap,
                  children: [
                    for (final (i, p) in visible.indexed)
                      SizedBox(
                        width: cardWidth,
                        child: Reveal(
                          key: ValueKey(p.title),
                          delay: Duration(milliseconds: 70 * (i % columns)),
                          child: ProjectCardWidget(
                            project: p,
                            onTap: () => showProjectDetails(context, p),
                          ),
                        ),
                      ),
                  ],
                ),
              );
            },
          ),
          if (filtered.length > _initialCount) ...[
            const SizedBox(height: 48),
            Center(
              child: AppButton(
                label: _showAll
                    ? 'Show fewer'
                    : 'Show all ${filtered.length} projects',
                style: AppButtonStyle.outline,
                icon: _showAll
                    ? Icons.keyboard_arrow_up_rounded
                    : Icons.keyboard_arrow_down_rounded,
                onPressed: () => setState(() => _showAll = !_showAll),
              ),
            ),
          ],
        ],
      ),
    );
  }

  void _select(ProjectCategory? category) {
    if (_filter == category) return;
    setState(() {
      _filter = category;
      _showAll = false;
    });
  }
}

class _FilterChip extends StatefulWidget {
  const _FilterChip({
    required this.label,
    required this.count,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final int count;
  final bool selected;
  final VoidCallback onTap;

  @override
  State<_FilterChip> createState() => _FilterChipState();
}

class _FilterChipState extends State<_FilterChip> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final selected = widget.selected;
    return Semantics(
      selected: selected,
      button: true,
      child: InkWell(
        onTap: widget.onTap,
        onHover: (v) => setState(() => _hovered = v),
        customBorder: const StadiumBorder(),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.fromLTRB(18, 10, 10, 10),
          decoration: ShapeDecoration(
            color: selected
                ? AppColors.accent
                : (_hovered ? AppColors.surfaceHi : AppColors.surface),
            shape: StadiumBorder(
              side: BorderSide(
                color: selected
                    ? AppColors.accent
                    : (_hovered ? AppColors.lineStrong : AppColors.line),
              ),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.label,
                style: TextStyle(
                  color: selected ? AppColors.accentInk : AppColors.text,
                  fontWeight: FontWeight.w600,
                  fontSize: 14.5,
                ),
              ),
              const SizedBox(width: 8),
              AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: ShapeDecoration(
                  shape: const StadiumBorder(),
                  color: selected
                      ? AppColors.accentInk.withValues(alpha: 0.15)
                      : AppColors.surfaceHi,
                ),
                child: Text(
                  '${widget.count}',
                  style: TextStyle(
                    color: selected ? AppColors.accentInk : AppColors.muted,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
