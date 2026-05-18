import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/utils/stat_utils.dart';

class PixelStatBar extends StatelessWidget {
  const PixelStatBar({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
    required this.barColor,
    this.showValue = true,
    this.segmentCount = 10,
  });

  final String label;
  final int value;
  final String icon;
  final Color barColor;
  final bool showValue;
  final int segmentCount;

  @override
  Widget build(BuildContext context) {
    final filledCount = StatUtils.segmentCount(value);
    final isCritical = value <= 20;
    final displayColor = isCritical ? AppColors.badgeRed : barColor;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Image.asset(
            icon,
            width: 20,
            height: 20,
            errorBuilder: (_, _, _) => const Icon(
              Icons.shield,
              size: 20,
              color: AppColors.stoneLight,
            ),
          ),
          const SizedBox(width: 6),
          SizedBox(
            width: 32,
            child: Text(label, style: AppTextStyles.statLabel),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Row(
              children: List.generate(segmentCount, (i) {
                final filled = i < filledCount;
                return Expanded(
                  child: Container(
                    height: 14,
                    margin: const EdgeInsets.symmetric(horizontal: 1),
                    decoration: BoxDecoration(
                      color: filled ? displayColor : AppColors.stoneMid,
                      border: Border.all(
                        color: AppColors.stoneLight,
                        width: 0.5,
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
          const SizedBox(width: 6),
          if (showValue)
            SizedBox(
              width: 28,
              child: Text(
                '$value',
                style: AppTextStyles.statValue,
                textAlign: TextAlign.right,
              ),
            ),
        ],
      ),
    );
  }
}
