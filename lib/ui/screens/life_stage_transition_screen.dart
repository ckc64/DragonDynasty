import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../blocs/player/player_bloc.dart';
import '../../blocs/player/player_state.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/enums/dragon_type.dart';
import '../../core/enums/life_stage.dart';
import '../../core/utils/asset_utils.dart';
import '../widgets/gold_button.dart';

class LifeStageTransitionScreen extends StatelessWidget {
  const LifeStageTransitionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBg,
      body: BlocBuilder<PlayerBloc, PlayerState>(
        builder: (context, playerState) {
          if (playerState is! PlayerActive) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.goldPrimary),
            );
          }
          final player = playerState.player;
          final stage = player.lifeStage;
          final avatarPath = AssetUtils.getDragonAvatarPath(
            player.dragonType,
            stage,
          );
          final accent = player.dragonType.glowColor;

          return Stack(
            fit: StackFit.expand,
            children: [
              // Radial glow backdrop
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: RadialGradient(
                    colors: [
                      accent.withValues(alpha: 0.35),
                      AppColors.darkBg,
                    ],
                    radius: 0.9,
                  ),
                ),
              ),
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 24,
                  ),
                  child: Column(
                    children: [
                      const Spacer(),
                      Text(
                        'YOU HAVE EVOLVED',
                        style: AppTextStyles.sectionTitle.copyWith(
                          color: AppColors.goldBorder,
                        ),
                        textAlign: TextAlign.center,
                      )
                          .animate()
                          .fadeIn(duration: 500.ms)
                          .slideY(begin: -0.3, end: 0),
                      const SizedBox(height: 12),
                      Text(
                        'YOU ARE NOW',
                        style: AppTextStyles.statLabel.copyWith(
                          color: AppColors.goldBorder,
                        ),
                      ).animate().fadeIn(delay: 300.ms, duration: 500.ms),
                      const SizedBox(height: 8),
                      Text(
                        _headlineFor(stage),
                        style: AppTextStyles.displayTitle.copyWith(
                          color: accent,
                          shadows: [
                            Shadow(
                              color: accent.withValues(alpha: 0.7),
                              blurRadius: 18,
                            ),
                            const Shadow(
                              color: Colors.black,
                              offset: Offset(2, 2),
                            ),
                          ],
                        ),
                        textAlign: TextAlign.center,
                      )
                          .animate()
                          .fadeIn(delay: 500.ms, duration: 700.ms)
                          .scaleXY(
                            begin: 0.6,
                            end: 1.0,
                            delay: 500.ms,
                            duration: 700.ms,
                            curve: Curves.easeOutBack,
                          ),
                      const SizedBox(height: 24),
                      Container(
                        decoration: BoxDecoration(
                          border: Border.all(color: accent, width: 3),
                          boxShadow: [
                            BoxShadow(
                              color: accent.withValues(alpha: 0.6),
                              blurRadius: 32,
                              spreadRadius: 6,
                            ),
                          ],
                        ),
                        child: Image.asset(
                          avatarPath,
                          width: 240,
                          height: 240,
                          fit: BoxFit.cover,
                          errorBuilder: (_, _, _) => Container(
                            width: 240,
                            height: 240,
                            color: AppColors.stoneDark,
                            child: const Icon(
                              Icons.pets,
                              size: 96,
                              color: AppColors.stoneLight,
                            ),
                          ),
                        ),
                      )
                          .animate()
                          .fadeIn(delay: 800.ms, duration: 800.ms)
                          .scaleXY(
                            begin: 0.8,
                            end: 1.0,
                            delay: 800.ms,
                            duration: 800.ms,
                            curve: Curves.easeOutBack,
                          ),
                      const SizedBox(height: 24),
                      Text(
                        _blurbFor(stage),
                        style: AppTextStyles.narrativeBody.copyWith(
                          fontStyle: FontStyle.italic,
                        ),
                        textAlign: TextAlign.center,
                      ).animate().fadeIn(delay: 1400.ms, duration: 600.ms),
                      const Spacer(),
                      GoldButton(
                        label: 'CONTINUE',
                        onTap: () {
                          if (context.canPop()) {
                            context.pop();
                          } else {
                            context.go('/game');
                          }
                        },
                      ).animate().fadeIn(delay: 1800.ms, duration: 400.ms),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  String _headlineFor(LifeStage stage) {
    switch (stage) {
      case LifeStage.egg:
        return 'AN EGG';
      case LifeStage.hatchling:
        return 'A HATCHLING';
      case LifeStage.adult:
        return 'AN ADULT';
      case LifeStage.ancient:
        return 'AN ANCIENT';
    }
  }

  String _blurbFor(LifeStage stage) {
    switch (stage) {
      case LifeStage.egg:
        return 'Your story is only beginning.';
      case LifeStage.hatchling:
        return 'The world is enormous, and you are small — but learning fast.';
      case LifeStage.adult:
        return 'You are powerful now. The world will notice.';
      case LifeStage.ancient:
        return 'You have outlived generations. You are a living myth.';
    }
  }
}
