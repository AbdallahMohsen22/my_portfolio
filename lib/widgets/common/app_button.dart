import 'package:flutter/material.dart';

import '../../theme/app_theme.dart';

enum AppButtonStyle { primary, outline }

/// Pill button with hover lift, press feedback and an optional trailing icon
/// that nudges forward on hover.
class AppButton extends StatefulWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.style = AppButtonStyle.primary,
    this.icon,
    this.compact = false,
    this.loading = false,
    this.expand = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final AppButtonStyle style;
  final IconData? icon;
  final bool compact;
  final bool loading;
  final bool expand;

  @override
  State<AppButton> createState() => _AppButtonState();
}

class _AppButtonState extends State<AppButton> {
  bool _hovered = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final primary = widget.style == AppButtonStyle.primary;
    final fg = primary ? AppColors.accentInk : AppColors.text;
    final bg = primary
        ? (_hovered ? const Color(0xFF5BE6AA) : AppColors.accent)
        : (_hovered ? AppColors.surfaceHi : Colors.transparent);
    final border = primary
        ? Colors.transparent
        : (_hovered ? AppColors.accent : AppColors.lineStrong);

    final content = Row(
      mainAxisSize: widget.expand ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (widget.loading)
          SizedBox(
            width: 16,
            height: 16,
            child: CircularProgressIndicator(strokeWidth: 2, color: fg),
          )
        else
          Text(
            widget.label,
            maxLines: 1,
            style: TextStyle(
              color: fg,
              fontSize: widget.compact ? 14 : 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        if (widget.icon != null && !widget.loading) ...[
          const SizedBox(width: 10),
          AnimatedSlide(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeOutCubic,
            offset: Offset(_hovered ? 0.25 : 0, 0),
            child: Icon(widget.icon, size: widget.compact ? 16 : 18, color: fg),
          ),
        ],
      ],
    );

    return AnimatedScale(
      scale: _pressed ? 0.97 : 1,
      duration: const Duration(milliseconds: 120),
      child: AnimatedSlide(
        offset: Offset(0, _hovered && !_pressed ? -0.04 : 0),
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: widget.loading ? null : widget.onPressed,
            onHover: (v) => setState(() => _hovered = v),
            onHighlightChanged: (v) => setState(() => _pressed = v),
            customBorder: const StadiumBorder(),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              padding: EdgeInsets.symmetric(
                horizontal: widget.compact ? 18 : 26,
                vertical: widget.compact ? 11 : 16,
              ),
              decoration: ShapeDecoration(
                color: bg,
                shape: StadiumBorder(side: BorderSide(color: border)),
                shadows: primary && _hovered
                    ? [
                        BoxShadow(
                          color: AppColors.accent.withValues(alpha: 0.25),
                          blurRadius: 24,
                          offset: const Offset(0, 8),
                        ),
                      ]
                    : null,
              ),
              child: content,
            ),
          ),
        ),
      ),
    );
  }
}

/// Small circular icon link used for social profiles.
class SocialIconButton extends StatefulWidget {
  const SocialIconButton({
    super.key,
    required this.asset,
    required this.tooltip,
    required this.onTap,
    this.size = 44,
  });

  final String asset;
  final String tooltip;
  final VoidCallback onTap;
  final double size;

  @override
  State<SocialIconButton> createState() => _SocialIconButtonState();
}

class _SocialIconButtonState extends State<SocialIconButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: widget.tooltip,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: widget.onTap,
          onHover: (v) => setState(() => _hovered = v),
          customBorder: const CircleBorder(),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            width: widget.size,
            height: widget.size,
            transform: Matrix4.translationValues(0, _hovered ? -3 : 0, 0),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: _hovered ? AppColors.surfaceHi : AppColors.surface,
              border: Border.all(
                color: _hovered ? AppColors.accent : AppColors.line,
              ),
            ),
            child: Image.asset(
              widget.asset,
              width: widget.size * 0.42,
              height: widget.size * 0.42,
            ),
          ),
        ),
      ),
    );
  }
}
