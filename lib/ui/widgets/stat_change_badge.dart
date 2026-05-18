import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';

class StatChangeBadge extends StatelessWidget {
  const StatChangeBadge({
    super.key,
    required this.statLabel,
    required this.delta,
  });

  final String statLabel;
  final int delta;

  bool get _isPositive => delta > 0;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: _isPositive ? AppColors.badgeGreen : AppColors.badgeRed,
        border: Border.all(
          color: _isPositive ? AppColors.statGreen : AppColors.statRed,
          width: 1.5,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            _isPositive ? Icons.arrow_upward : Icons.arrow_downward,
            color: Colors.white,
            size: 12,
          ),
          const SizedBox(width: 4),
          Text(
            '${_isPositive ? '+' : ''}$delta $statLabel',
            style: AppTextStyles.badgeText,
          ),
        ],
      ),
    );
  }
}
