import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/enums/scene_tile.dart';
import '../../core/utils/asset_utils.dart';

class EventCard extends StatelessWidget {
  const EventCard({
    super.key,
    required this.sceneTile,
    required this.description,
    this.title,
    this.imageHeight = 180.0,
  });

  final SceneTile sceneTile;
  final String description;
  final String? title;
  final double imageHeight;

  @override
  Widget build(BuildContext context) {
    final imagePath = AssetUtils.getScenePath(sceneTile);
    final t = title;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.parchmentLight,
        border: Border.all(color: AppColors.parchmentDark, width: 3),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.5),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (t != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
              child: Text(
                t,
                style: AppTextStyles.sectionTitle,
                textAlign: TextAlign.center,
              ),
            ),
          Center(
            child: Padding(
              padding: const EdgeInsets.only(top: 8, bottom: 4),
              child: Transform.rotate(
                angle: 0.785,
                child: Container(
                  width: 10,
                  height: 10,
                  color: AppColors.shadowMid,
                ),
              ),
            ),
          ),
          SizedBox(
            height: imageHeight,
            child: Image.asset(
              imagePath,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => Container(
                color: AppColors.stoneDark,
                child: const Center(
                  child: Icon(
                    Icons.landscape,
                    color: AppColors.stoneLight,
                    size: 48,
                  ),
                ),
              ),
            ),
          ),
          Container(height: 2, color: AppColors.parchmentDark),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              description,
              style: AppTextStyles.eventBody,
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}
