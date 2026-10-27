import 'package:flutter/material.dart';

import '../../theme/app_theme.dart';
import 'reveal.dart';

/// Centers section content at the site's max width with consistent gutters.
class SectionShell extends StatelessWidget {
  const SectionShell({
    super.key,
    required this.child,
    this.verticalPadding = 110,
  });

  final Widget child;
  final double verticalPadding;

  @override
  Widget build(BuildContext context) {
    final mobile = Breakpoints.isMobile(context);
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: mobile ? 20 : 40,
        vertical: mobile ? verticalPadding * 0.65 : verticalPadding,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: Breakpoints.maxContent),
          child: child,
        ),
      ),
    );
  }
}

/// Section headline with an optional supporting line stacked below it.
class SectionHeading extends StatelessWidget {
  const SectionHeading({
    super.key,
    required this.title,
    this.subtitle,
    this.centered = false,
  });

  final String title;
  final String? subtitle;
  final bool centered;

  @override
  Widget build(BuildContext context) {
    final mobile = Breakpoints.isMobile(context);
    final align = centered ? TextAlign.center : TextAlign.start;
    return Reveal(
      child: Column(
        crossAxisAlignment:
            centered ? CrossAxisAlignment.center : CrossAxisAlignment.start,
        children: [
          Text(
            title,
            textAlign: align,
            style: AppText.display.copyWith(fontSize: mobile ? 36 : 52),
          ),
          if (subtitle != null) ...[
            const SizedBox(height: 16),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 620),
              child: Text(subtitle!, textAlign: align, style: AppText.body),
            ),
          ],
        ],
      ),
    );
  }
}
