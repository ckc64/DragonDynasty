import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';

class PixelBorderContainer extends StatelessWidget {
  const PixelBorderContainer({
    super.key,
    required this.child,
    this.borderColor = AppColors.goldBorder,
    this.backgroundColor = AppColors.stoneDark,
    this.padding = const EdgeInsets.all(12),
    this.borderWidth = 2.0,
    this.glowColor,
    this.glowBlurRadius = 8.0,
  });

  final Widget child;
  final Color borderColor;
  final Color backgroundColor;
  final EdgeInsets padding;
  final double borderWidth;
  final Color? glowColor;
  final double glowBlurRadius;

  @override
  Widget build(BuildContext context) {
    final glow = glowColor;
    return Container(
      decoration: BoxDecoration(
        color: backgroundColor,
        border: Border.all(color: borderColor, width: borderWidth),
        boxShadow: glow != null
            ? [
                BoxShadow(
                  color: glow.withValues(alpha: 0.6),
                  blurRadius: glowBlurRadius,
                  spreadRadius: 2,
                ),
              ]
            : null,
      ),
      padding: padding,
      child: child,
    );
  }
}
