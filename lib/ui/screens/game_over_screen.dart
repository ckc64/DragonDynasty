import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../blocs/game/game_bloc.dart';
import '../../blocs/game/game_event.dart';
import '../../blocs/player/player_bloc.dart';
import '../../blocs/player/player_state.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/utils/asset_utils.dart';
import '../../models/player_model.dart';
import '../widgets/gold_button.dart';
import '../widgets/pixel_border_container.dart';

class GameOverScreen extends StatelessWidget {
  const GameOverScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBg,
      body: BlocBuilder<PlayerBloc, PlayerState>(
        builder: (context, playerState) {
          if (playerState is! PlayerDead) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.goldPrimary),
            );
          }
          final player = playerState.player;
          return Stack(
            fit: StackFit.expand,
            children: [
              // Faded dragon backdrop — Image.asset's color+blendMode
              // sidesteps Impeller's Opacity-propagation validation.
              Image.asset(
                AssetUtils.getDragonAvatarPath(
                  player.dragonType,
                  player.lifeStage,
                ),
                fit: BoxFit.cover,
                color: Colors.white.withValues(alpha: 0.2),
                colorBlendMode: BlendMode.dstIn,
                errorBuilder: (_, _, _) =>
                    Container(color: AppColors.darkBg),
              ),
              Container(color: Colors.black.withValues(alpha: 0.55)),
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 24,
                  ),
                  child: Column(
                    children: [
                      const SizedBox(height: 12),
                      _FallenTitle(),
                      const SizedBox(height: 24),
                      Expanded(
                        child: Center(
                          child: _FallenDragon(player: player),
                        ),
                      ),
                      const SizedBox(height: 16),
                      _DeathCard(player: player),
                      const SizedBox(height: 24),
                      GoldButton(
                        label: 'SEE YOUR LEGEND',
                        onTap: () {
                          context
                              .read<GameBloc>()
                              .add(const GameEvent.summaryRequested());
                          context.go('/summary');
                        },
                      ).animate().fadeIn(delay: 800.ms, duration: 400.ms),
                      const SizedBox(height: 16),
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
}

class _FallenTitle extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final style = AppTextStyles.displayTitle.copyWith(
      color: AppColors.dragonRed,
      shadows: [
        Shadow(
          color: AppColors.dragonRed.withValues(alpha: 0.7),
          blurRadius: 18,
        ),
        const Shadow(
          color: Colors.black,
          offset: Offset(2, 2),
          blurRadius: 0,
        ),
      ],
    );
    return Column(
      children: [
        Text('YOUR DRAGON', style: style, textAlign: TextAlign.center)
            .animate()
            .fadeIn(duration: 600.ms)
            .scaleXY(begin: 1.2, end: 1.0, duration: 600.ms),
        const SizedBox(height: 4),
        Text('HAS FALLEN', style: style, textAlign: TextAlign.center)
            .animate()
            .fadeIn(delay: 300.ms, duration: 600.ms)
            .scaleXY(begin: 1.2, end: 1.0, duration: 600.ms),
      ],
    );
  }
}

class _FallenDragon extends StatelessWidget {
  const _FallenDragon({required this.player});
  final PlayerModel player;

  @override
  Widget build(BuildContext context) {
    final fallenPath = AssetUtils.getFallenDragonPath(player.dragonType);
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.dragonRed, width: 2),
        boxShadow: [
          BoxShadow(
            color: AppColors.dragonRed.withValues(alpha: 0.5),
            blurRadius: 24,
            spreadRadius: 4,
          ),
        ],
      ),
      // Fallen dragon — rendered untinted so the player can actually see
      // their dead dragon. The red BoxShadow halo on the parent Container
      // already carries the "fallen" mood; a modulate-blend was crushing
      // the image to a near-black square.
      child: Image.asset(
        fallenPath,
        width: 220,
        height: 220,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => Container(
          width: 220,
          height: 220,
          color: AppColors.stoneDark,
          child: const Icon(
            Icons.dangerous,
            size: 96,
            color: AppColors.dragonRed,
          ),
        ),
      ),
    ).animate().fadeIn(delay: 200.ms, duration: 800.ms);
  }
}

class _DeathCard extends StatelessWidget {
  const _DeathCard({required this.player});
  final PlayerModel player;

  @override
  Widget build(BuildContext context) {
    return PixelBorderContainer(
      borderColor: AppColors.dragonRed,
      backgroundColor: AppColors.stoneDark,
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Text(
            player.causeOfDeath ?? 'An unspoken end.',
            style: AppTextStyles.narrativeBody.copyWith(
              fontStyle: FontStyle.italic,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text('LIVED: ', style: AppTextStyles.statLabel),
              Text(
                '${player.age}',
                style: AppTextStyles.screenTitle.copyWith(
                  color: AppColors.goldPrimary,
                ),
              ),
              Text(' YEARS', style: AppTextStyles.statLabel),
            ],
          ),
        ],
      ),
    ).animate().fadeIn(delay: 500.ms, duration: 500.ms);
  }
}
