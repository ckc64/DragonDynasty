import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/enums/era.dart';
import '../../core/utils/asset_utils.dart';

class EraBackground extends StatelessWidget {
  const EraBackground({
    super.key,
    required this.era,
    required this.child,
    this.overlayOpacity = 0.45,
  });

  final Era era;
  final Widget child;
  final double overlayOpacity;

  @override
  Widget build(BuildContext context) {
    final bgPath = AssetUtils.getEraBackgroundPath(era);

    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(
          bgPath,
          fit: BoxFit.cover,
          errorBuilder: (_, _, _) => Container(color: AppColors.darkBg),
        ),
        Container(color: Colors.black.withValues(alpha: overlayOpacity)),
        child,
      ],
    );
  }
}
