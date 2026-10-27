import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../utils/project_utils.dart';
import 'project_card.dart';

Future<void> showProjectDetails(BuildContext context, ProjectUtils project) {
  return showGeneralDialog(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'Close',
    barrierColor: Colors.black.withValues(alpha: 0.7),
    transitionDuration: const Duration(milliseconds: 380),
    pageBuilder: (context, animation, secondaryAnimation) =>
        _ProjectDetails(project: project),
    transitionBuilder: (context, animation, secondaryAnimation, child) {
      final curve =
          CurvedAnimation(parent: animation, curve: Curves.easeOutCubic);
      return FadeTransition(
        opacity: curve,
        child: ScaleTransition(
          scale: Tween(begin: 0.94, end: 1.0).animate(curve),
          child: child,
        ),
      );
    },
  );
}

class _ProjectDetails extends StatelessWidget {
  const _ProjectDetails({required this.project});

  final ProjectUtils project;

  @override
  Widget build(BuildContext context) {
    final mobile = Breakpoints.isMobile(context);
    return SafeArea(
      child: Center(
        child: Padding(
          padding: EdgeInsets.all(mobile ? 12 : 32),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 780),
            child: Material(
              color: AppColors.surface,
              clipBehavior: Clip.antiAlias,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadius.card),
                side: const BorderSide(color: AppColors.lineStrong),
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Stack(
                      children: [
                        AspectRatio(
                          aspectRatio: 16 / 9,
                          child: Image.asset(project.image, fit: BoxFit.cover),
                        ),
                        Positioned(
                          right: 14,
                          top: 14,
                          child: Material(
                            color: AppColors.bg.withValues(alpha: 0.8),
                            shape: const CircleBorder(),
                            child: IconButton(
                              tooltip: 'Close',
                              onPressed: () => Navigator.of(context).pop(),
                              icon: const Icon(Icons.close_rounded),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding: EdgeInsets.all(mobile ? 22 : 36),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(project.category.label, style: AppText.label),
                          const SizedBox(height: 10),
                          Text(
                            project.title,
                            style: AppText.display.copyWith(
                              fontSize: mobile ? 28 : 36,
                              letterSpacing: -0.8,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(project.subtitle, style: AppText.body),
                          const SizedBox(height: 28),
                          StoreBadges(project: project, large: true),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
