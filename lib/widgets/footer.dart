import 'package:flutter/material.dart';

import '../constants/sns_links.dart';
import '../theme/app_theme.dart';
import '../utils/open_url.dart';
import 'common/app_button.dart';

class Footer extends StatelessWidget {
  const Footer({super.key, required this.onBackToTop});

  final VoidCallback onBackToTop;

  @override
  Widget build(BuildContext context) {
    final mobile = Breakpoints.isMobile(context);

    final credits = Column(
      crossAxisAlignment:
          mobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        Text(
          '© ${DateTime.now().year} Abdallah Mohsen',
          style: const TextStyle(color: AppColors.text, fontSize: 15),
        ),
        const SizedBox(height: 4),
        const Text(
          'Designed and built with Flutter',
          style: TextStyle(color: AppColors.faint, fontSize: 14),
        ),
      ],
    );

    final socials = Wrap(
      spacing: 10,
      runSpacing: 10,
      alignment: WrapAlignment.center,
      children: [
        for (final s in socialLinks)
          SocialIconButton(
            asset: s.icon,
            tooltip: s.label,
            size: 40,
            onTap: () => openUrl(s.url),
          ),
        Tooltip(
          message: 'Back to top',
          child: InkWell(
            onTap: onBackToTop,
            customBorder: const CircleBorder(),
            child: Container(
              width: 40,
              height: 40,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.accent,
              ),
              child: const Icon(
                Icons.arrow_upward_rounded,
                color: AppColors.accentInk,
                size: 20,
              ),
            ),
          ),
        ),
      ],
    );

    return Container(
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: AppColors.line)),
      ),
      padding: EdgeInsets.symmetric(
        horizontal: mobile ? 20 : 40,
        vertical: 32,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: Breakpoints.maxContent),
          child: mobile
              ? Column(children: [socials, const SizedBox(height: 24), credits])
              : Row(
                  children: [credits, const Spacer(), socials],
                ),
        ),
      ),
    );
  }
}
