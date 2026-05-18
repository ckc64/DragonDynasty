import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';

class ChoiceButton extends StatelessWidget {
  const ChoiceButton({
    super.key,
    required this.text,
    required this.onTap,
    this.isLoading = false,
    this.iconAsset,
  });

  final String text;
  final VoidCallback onTap;
  final bool isLoading;
  final String? iconAsset;

  @override
  Widget build(BuildContext context) {
    final icon = iconAsset;
    return GestureDetector(
      onTap: isLoading ? null : onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(
          color: AppColors.stoneMid,
          border: Border.all(color: AppColors.stoneLight, width: 2),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.4),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: isLoading
            ? const Center(
                child: SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    color: AppColors.goldPrimary,
                    strokeWidth: 2,
                  ),
                ),
              )
            : Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (icon != null) ...[
                    Image.asset(
                      icon,
                      width: 32,
                      height: 32,
                      errorBuilder: (_, _, _) => const Icon(
                        Icons.local_fire_department,
                        size: 32,
                        color: AppColors.goldPrimary,
                      ),
                    ),
                    const SizedBox(height: 6),
                  ],
                  Text(
                    text.toUpperCase(),
                    style: AppTextStyles.buttonLabel,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
      ),
    );
  }
}
