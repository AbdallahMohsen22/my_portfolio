import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../utils/open_url.dart';
import '../utils/project_utils.dart';

class ProjectCardWidget extends StatefulWidget {
  const ProjectCardWidget({
    super.key,
    required this.project,
    required this.onTap,
  });

  final ProjectUtils project;
  final VoidCallback onTap;

  @override
  State<ProjectCardWidget> createState() => _ProjectCardWidgetState();
}

class _ProjectCardWidgetState extends State<ProjectCardWidget> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final p = widget.project;
    return AnimatedSlide(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutCubic,
      offset: Offset(0, _hovered ? -0.015 : 0),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: widget.onTap,
          onHover: (v) => setState(() => _hovered = v),
          borderRadius: BorderRadius.circular(AppRadius.card),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(AppRadius.card),
              border: Border.all(
                color: _hovered
                    ? AppColors.accent.withValues(alpha: 0.5)
                    : AppColors.line,
              ),
              boxShadow: [
                BoxShadow(
                  color: _hovered
                      ? AppColors.accent.withValues(alpha: 0.10)
                      : Colors.transparent,
                  blurRadius: 40,
                  offset: const Offset(0, 18),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AspectRatio(
                  aspectRatio: 16 / 10,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      AnimatedScale(
                        scale: _hovered ? 1.06 : 1,
                        duration: const Duration(milliseconds: 600),
                        curve: Curves.easeOutCubic,
                        child: Image.asset(
                          p.image,
                          fit: BoxFit.cover,
                          semanticLabel: '${p.title} store listing',
                          frameBuilder: (context, child, frame, sync) =>
                              AnimatedOpacity(
                            opacity: sync || frame != null ? 1 : 0,
                            duration: const Duration(milliseconds: 400),
                            child: child,
                          ),
                        ),
                      ),
                      if (!Breakpoints.isMobile(context))
                        IgnorePointer(
                        child: AnimatedOpacity(
                          opacity: _hovered ? 0 : 1,
                          duration: const Duration(milliseconds: 400),
                          child: Container(
                            color: AppColors.bg.withValues(alpha: 0.18),
                          ),
                        ),
                      ),
                      Positioned(
                        right: 14,
                        top: 14,
                        child: AnimatedOpacity(
                          opacity: _hovered ? 1 : 0,
                          duration: const Duration(milliseconds: 250),
                          child: AnimatedRotation(
                            turns: _hovered ? 0 : -0.125,
                            duration: const Duration(milliseconds: 350),
                            curve: Curves.easeOutBack,
                            child: Container(
                              width: 42,
                              height: 42,
                              decoration: const BoxDecoration(
                                color: AppColors.accent,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.arrow_outward_rounded,
                                color: AppColors.accentInk,
                                size: 22,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(22, 20, 22, 22),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(p.category.label, style: AppText.label),
                      const SizedBox(height: 8),
                      Text(
                        p.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: AppColors.text,
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          letterSpacing: -0.3,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        p.subtitle,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppText.body.copyWith(fontSize: 15, height: 1.5),
                      ),
                      const SizedBox(height: 18),
                      StoreBadges(project: p),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Small store links. Each badge opens its store directly.
class StoreBadges extends StatelessWidget {
  const StoreBadges({super.key, required this.project, this.large = false});

  final ProjectUtils project;
  final bool large;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        if (project.iosLink != null)
          _StoreBadge(
            asset: 'assets/images/app_store.png',
            label: 'App Store',
            url: project.iosLink!,
            large: large,
          ),
        if (project.androidLink != null)
          _StoreBadge(
            asset: 'assets/images/google_play.png',
            label: 'Google Play',
            url: project.androidLink!,
            large: large,
          ),
        if (project.webLink != null)
          _StoreBadge(
            asset: 'assets/images/web_icon.png',
            label: 'Website',
            url: project.webLink!,
            large: large,
          ),
      ],
    );
  }
}

class _StoreBadge extends StatefulWidget {
  const _StoreBadge({
    required this.asset,
    required this.label,
    required this.url,
    required this.large,
  });

  final String asset;
  final String label;
  final String url;
  final bool large;

  @override
  State<_StoreBadge> createState() => _StoreBadgeState();
}

class _StoreBadgeState extends State<_StoreBadge> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final large = widget.large;
    return Tooltip(
      message: 'Open on ${widget.label}',
      child: InkWell(
        onTap: () => openUrl(widget.url),
        onHover: (v) => setState(() => _hovered = v),
        customBorder: const StadiumBorder(),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: EdgeInsets.symmetric(
            horizontal: large ? 18 : 12,
            vertical: large ? 12 : 7,
          ),
          decoration: ShapeDecoration(
            color: _hovered ? AppColors.surfaceHi : AppColors.bg,
            shape: StadiumBorder(
              side: BorderSide(
                color: _hovered ? AppColors.accent : AppColors.lineStrong,
              ),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(widget.asset,
                  width: large ? 20 : 15, height: large ? 20 : 15),
              SizedBox(width: large ? 10 : 7),
              Text(
                widget.label,
                style: TextStyle(
                  color: AppColors.text,
                  fontSize: large ? 15 : 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
