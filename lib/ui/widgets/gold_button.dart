import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';

class GoldButton extends StatelessWidget {
  const GoldButton({
    super.key,
    required this.label,
    required this.onTap,
    this.isLoading = false,
    this.width = double.infinity,
  });

  final String label;
  final VoidCallback onTap;
  final bool isLoading;
  final double width;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isLoading ? null : onTap,
      child: Container(
        width: width,
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
        decoration: BoxDecoration(
          color: AppColors.stoneDark,
          border: Border.all(color: AppColors.goldPrimary, width: 2.5),
          boxShadow: [
            BoxShadow(
              color: AppColors.goldPrimary.withValues(alpha: 0.4),
              blurRadius: 12,
              spreadRadius: 2,
            ),
          ],
        ),
        child: isLoading
            ? const Center(
                child: SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                    color: AppColors.goldPrimary,
                    strokeWidth: 2,
                  ),
                ),
              )
            : Text(
                label,
                style: AppTextStyles.buttonLabel,
                textAlign: TextAlign.center,
              ),
      ),
    );
  }
}
