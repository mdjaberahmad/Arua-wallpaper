import 'package:flutter/material.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text_styles.dart';

class GradientButton extends StatefulWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool isPrimary;
  final bool isLoading;
  final bool isEnabled;
  final double height;
  final EdgeInsets padding;
  final Widget? icon;

  const GradientButton({
    super.key,
    required this.label,
    this.onPressed,
    this.isPrimary = true,
    this.isLoading = false,
    this.isEnabled = true,
    this.height = 48,
    this.padding = const EdgeInsets.symmetric(horizontal: 24),
    this.icon,
  });

  @override
  State<GradientButton> createState() => _GradientButtonState();
}

class _GradientButtonState extends State<GradientButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: widget.isEnabled ? (_) => setState(() => _isPressed = true) : null,
      onTapUp: widget.isEnabled ? (_) => setState(() => _isPressed = false) : null,
      onTapCancel: widget.isEnabled ? () => setState(() => _isPressed = false) : null,
      onTap: widget.isEnabled && !widget.isLoading ? widget.onPressed : null,
      child: AnimatedOpacity(
        opacity: widget.isEnabled ? 1.0 : 0.5,
        duration: const Duration(milliseconds: 200),
        child: Transform.scale(
          scale: _isPressed ? 0.98 : 1.0,
          child: Container(
            height: widget.height,
            padding: widget.padding,
            decoration: BoxDecoration(
              gradient: widget.isPrimary
                  ? const LinearGradient(
                      colors: [
                        AppColors.goldAccent,
                        AppColors.goldAccentLight,
                      ],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    )
                  : LinearGradient(
                      colors: [
                        AppColors.darkCardBackground,
                        AppColors.darkBackgroundSecondary,
                      ],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ),
              borderRadius: BorderRadius.circular(8),
              boxShadow: widget.isPrimary
                  ? [
                      const BoxShadow(
                        color: Color(0x66D4AF37),
                        blurRadius: 12,
                        offset: Offset(0, 4),
                      ),
                    ]
                  : const [],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (widget.isLoading)
                  SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        widget.isPrimary
                            ? AppColors.premiumBadgeText
                            : Colors.white,
                      ),
                    ),
                  )
                else if (widget.icon != null) ...[
                  widget.icon!,
                  const SizedBox(width: 8),
                ],
                if (!widget.isLoading)
                  Text(
                    widget.label,
                    style: AppTextStyles.buttonText.copyWith(
                      color: widget.isPrimary
                          ? AppColors.premiumBadgeText
                          : AppColors.textPrimary,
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
