import 'dart:ui';

import 'package:flutter/material.dart';

import '../constants/sns_links.dart';
import '../theme/app_theme.dart';
import '../utils/open_url.dart';
import 'common/app_button.dart';

const List<String> navTitles = ['About', 'Skills', 'Projects', 'Contact'];

/// Floating top bar. Turns into frosted glass once the page scrolls and shows
/// reading progress along its bottom edge.
class NavBar extends StatelessWidget {
  const NavBar({
    super.key,
    required this.controller,
    required this.activeIndex,
    required this.onNavTap,
    required this.onLogoTap,
    required this.onMenuTap,
  });

  final ScrollController controller;

  /// Index into [navTitles], or -1 while the hero is on screen.
  final int activeIndex;
  final ValueChanged<int> onNavTap;
  final VoidCallback onLogoTap;
  final VoidCallback onMenuTap;

  @override
  Widget build(BuildContext context) {
    final desktop = Breakpoints.isDesktop(context);
    final mobile = Breakpoints.isMobile(context);

    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        final offset = controller.hasClients ? controller.offset : 0.0;
        final max = controller.hasClients &&
                controller.position.hasContentDimensions
            ? controller.position.maxScrollExtent
            : 1.0;
        final scrolled = offset > 12;
        final progress = (offset / (max <= 0 ? 1 : max)).clamp(0.0, 1.0);

        return ClipRect(
          child: BackdropFilter(
            filter: ImageFilter.blur(
              sigmaX: scrolled ? 18 : 0,
              sigmaY: scrolled ? 18 : 0,
            ),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              height: 72,
              decoration: BoxDecoration(
                color: scrolled
                    ? AppColors.bg.withValues(alpha: 0.72)
                    : Colors.transparent,
                border: Border(
                  bottom: BorderSide(
                    color: scrolled ? AppColors.line : Colors.transparent,
                  ),
                ),
              ),
              child: Stack(
                children: [
                  Positioned.fill(child: child!),
                  Positioned(
                    left: 0,
                    bottom: 0,
                    child: Container(
                      height: 2,
                      width: MediaQuery.sizeOf(context).width * progress,
                      color: AppColors.accent,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: mobile ? 20 : 40),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: Breakpoints.maxContent),
            child: Row(
              children: [
                _Logo(onTap: onLogoTap),
                const Spacer(),
                if (desktop) ...[
                  for (int i = 0; i < navTitles.length; i++)
                    _NavLink(
                      title: navTitles[i],
                      active: i == activeIndex,
                      onTap: () => onNavTap(i),
                    ),
                  const SizedBox(width: 8),
                  _NavLink(
                    title: 'CV',
                    trailing: Icons.north_east_rounded,
                    onTap: () => openUrl(SnsLinks.cv),
                  ),
                  const SizedBox(width: 16),
                  AppButton(
                    label: 'Get in touch',
                    compact: true,
                    onPressed: () => onNavTap(navTitles.length - 1),
                  ),
                ] else
                  _MenuButton(onTap: onMenuTap),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Logo extends StatefulWidget {
  const _Logo({required this.onTap});
  final VoidCallback onTap;

  @override
  State<_Logo> createState() => _LogoState();
}

class _LogoState extends State<_Logo> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Back to top',
      child: InkWell(
        onTap: widget.onTap,
        onHover: (v) => setState(() => _hovered = v),
        borderRadius: BorderRadius.circular(12),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedRotation(
              turns: _hovered ? -0.125 : 0,
              duration: const Duration(milliseconds: 400),
              curve: Curves.easeOutBack,
              child: Container(
                width: 38,
                height: 38,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.accent,
                  borderRadius: BorderRadius.circular(11),
                ),
                child: const Text(
                  'AM',
                  style: TextStyle(
                    color: AppColors.accentInk,
                    fontWeight: FontWeight.w800,
                    fontSize: 15,
                    letterSpacing: -0.5,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            const Text(
              'Abdallah Mohsen',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
                color: AppColors.text,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavLink extends StatefulWidget {
  const _NavLink({
    required this.title,
    required this.onTap,
    this.active = false,
    this.trailing,
  });

  final String title;
  final VoidCallback onTap;
  final bool active;
  final IconData? trailing;

  @override
  State<_NavLink> createState() => _NavLinkState();
}

class _NavLinkState extends State<_NavLink> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final lit = widget.active || _hovered;
    return InkWell(
      onTap: widget.onTap,
      onHover: (v) => setState(() => _hovered = v),
      customBorder: const StadiumBorder(),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
        decoration: ShapeDecoration(
          shape: const StadiumBorder(),
          color: widget.active ? AppColors.surfaceHi : Colors.transparent,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 200),
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: lit ? AppColors.text : AppColors.muted,
              ),
              child: Text(widget.title),
            ),
            if (widget.trailing != null) ...[
              const SizedBox(width: 4),
              Icon(
                widget.trailing,
                size: 14,
                color: lit ? AppColors.accent : AppColors.muted,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _MenuButton extends StatelessWidget {
  const _MenuButton({required this.onTap});
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: 'Menu',
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColors.surface,
            border: Border.all(color: AppColors.line),
          ),
          child: const Icon(Icons.menu_rounded, color: AppColors.text),
        ),
      ),
    );
  }
}

/// Full-screen menu for narrow screens, with staggered link entrance.
Future<void> showMobileMenu(
  BuildContext context, {
  required ValueChanged<int> onNavTap,
}) {
  return showGeneralDialog(
    context: context,
    barrierLabel: 'Menu',
    barrierDismissible: true,
    barrierColor: Colors.transparent,
    transitionDuration: const Duration(milliseconds: 450),
    pageBuilder: (context, animation, _) {
      return _MobileMenu(animation: animation, onNavTap: onNavTap);
    },
  );
}

class _MobileMenu extends StatelessWidget {
  const _MobileMenu({required this.animation, required this.onNavTap});

  final Animation<double> animation;
  final ValueChanged<int> onNavTap;

  @override
  Widget build(BuildContext context) {
    final fade = CurvedAnimation(parent: animation, curve: Curves.easeOut);
    return FadeTransition(
      opacity: fade,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
        child: Material(
          color: AppColors.bg.withValues(alpha: 0.92),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Align(
                    alignment: Alignment.centerRight,
                    child: IconButton(
                      tooltip: 'Close menu',
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.close_rounded, size: 28),
                    ),
                  ),
                  const SizedBox(height: 24),
                  for (int i = 0; i < navTitles.length; i++)
                    _staggered(
                      i,
                      InkWell(
                        onTap: () {
                          Navigator.of(context).pop();
                          onNavTap(i);
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          child: Text(
                            navTitles[i],
                            style: AppText.display.copyWith(fontSize: 44),
                          ),
                        ),
                      ),
                    ),
                  _staggered(
                    navTitles.length,
                    InkWell(
                      onTap: () => openUrl(SnsLinks.cv),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        child: Row(
                          children: [
                            Text(
                              'CV',
                              style: AppText.display.copyWith(
                                fontSize: 44,
                                color: AppColors.muted,
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Icon(Icons.north_east_rounded,
                                color: AppColors.accent, size: 30),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const Spacer(),
                  _staggered(
                    navTitles.length + 1,
                    Wrap(
                      spacing: 12,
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
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _staggered(int index, Widget child) {
    final start = (0.1 + index * 0.08).clamp(0.0, 0.8);
    final curve = CurvedAnimation(
      parent: animation,
      curve: Interval(start, (start + 0.45).clamp(0.0, 1.0),
          curve: Curves.easeOutCubic),
    );
    return AnimatedBuilder(
      animation: curve,
      child: child,
      builder: (context, child) => Opacity(
        opacity: curve.value,
        child: Transform.translate(
          offset: Offset(0, 24 * (1 - curve.value)),
          child: child,
        ),
      ),
    );
  }
}
