import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/enums/dragon_type.dart';
import '../../core/enums/life_stage.dart';
import '../../core/utils/asset_utils.dart';

class DragonAvatar extends StatelessWidget {
  const DragonAvatar({
    super.key,
    required this.dragonType,
    required this.lifeStage,
    this.size = 64.0,
    this.showBorder = true,
    this.borderColor,
  });

  final DragonType dragonType;
  final LifeStage lifeStage;
  final double size;
  final bool showBorder;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    final path = AssetUtils.getDragonAvatarPath(dragonType, lifeStage);
    final glowColor = borderColor ?? dragonType.glowColor;

    return Container(
      width: size,
      height: size,
      decoration: showBorder
          ? BoxDecoration(
              border: Border.all(color: glowColor, width: 2),
              boxShadow: [
                BoxShadow(
                  color: glowColor.withValues(alpha: 0.5),
                  blurRadius: 8,
                  spreadRadius: 1,
                ),
              ],
            )
          : null,
      child: Image.asset(
        path,
        width: size,
        height: size,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => Container(
          width: size,
          height: size,
          color: AppColors.stoneDark,
          child: const Icon(
            Icons.image_not_supported,
            color: AppColors.stoneLight,
          ),
        ),
      ),
    );
  }
}
