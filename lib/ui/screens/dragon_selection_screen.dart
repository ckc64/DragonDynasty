import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/enums/dragon_type.dart';
import '../../core/utils/asset_utils.dart';
import '../widgets/gold_button.dart';

class DragonSelectionScreen extends StatefulWidget {
  const DragonSelectionScreen({super.key});

  @override
  State<DragonSelectionScreen> createState() => _DragonSelectionScreenState();
}

class _DragonSelectionScreenState extends State<DragonSelectionScreen> {
  late final PageController _pageController;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.82);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  DragonType get _currentType => DragonType.values[_currentPage];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBg,
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            '${AppConstants.backgroundsPath}dragon_selection_screen.png',
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => Container(color: AppColors.darkBg),
          ),
          Container(color: Colors.black.withValues(alpha: 0.55)),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Column(
                children: [
                  Text(
                    'CHOOSE YOUR DRAGON',
                    style: AppTextStyles.screenTitle,
                    textAlign: TextAlign.center,
                  ).animate().fadeIn(duration: 400.ms),
                  const SizedBox(height: 6),
                  Text(
                    '— SWIPE TO BROWSE —',
                    style: AppTextStyles.statLabel.copyWith(
                      color: AppColors.goldBorder,
                    ),
                  ).animate().fadeIn(delay: 200.ms, duration: 400.ms),
                  const SizedBox(height: 12),
                  Expanded(
                    child: PageView.builder(
                      controller: _pageController,
                      itemCount: DragonType.values.length,
                      onPageChanged: (i) =>
                          setState(() => _currentPage = i),
                      itemBuilder: (context, i) {
                        final type = DragonType.values[i];
                        final selected = i == _currentPage;
                        return AnimatedPadding(
                          duration: const Duration(milliseconds: 240),
                          padding: EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: selected ? 8 : 28,
                          ),
                          child: _DragonCard(
                            type: type,
                            highlighted: selected,
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 12),
                  _PageDots(
                    count: DragonType.values.length,
                    current: _currentPage,
                  ),
                  const SizedBox(height: 16),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: GoldButton(
                      label:
                          'CHOOSE ${_currentType.displayName.toUpperCase()}',
                      onTap: () =>
                          context.go('/create', extra: _currentType),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DragonCard extends StatelessWidget {
  const _DragonCard({required this.type, required this.highlighted});

  final DragonType type;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    final cardAsset = AssetUtils.getDragonCardPath(type);
    return AnimatedContainer(
      duration: const Duration(milliseconds: 240),
      curve: Curves.easeOut,
      decoration: BoxDecoration(
        border: Border.all(
          color: highlighted
              ? type.glowColor
              : AppColors.stoneLight.withValues(alpha: 0.3),
          width: highlighted ? 3 : 1,
        ),
        boxShadow: highlighted
            ? [
                BoxShadow(
                  color: type.glowColor.withValues(alpha: 0.55),
                  blurRadius: 24,
                  spreadRadius: 4,
                ),
              ]
            : null,
      ),
      child: Image.asset(
        cardAsset,
        fit: BoxFit.contain,
        errorBuilder: (_, _, _) => Container(
          color: AppColors.stoneDark,
          alignment: Alignment.center,
          child: Text(
            type.displayName,
            style: AppTextStyles.screenTitle.copyWith(
              color: type.glowColor,
            ),
          ),
        ),
      ),
    );
  }
}

class _PageDots extends StatelessWidget {
  const _PageDots({required this.count, required this.current});

  final int count;
  final int current;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (var i = 0; i < count; i++) ...[
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: i == current ? 24 : 8,
            height: 8,
            decoration: BoxDecoration(
              color: i == current
                  ? AppColors.goldPrimary
                  : AppColors.stoneLight.withValues(alpha: 0.5),
            ),
          ),
          if (i != count - 1) const SizedBox(width: 6),
        ],
      ],
    );
  }
}
