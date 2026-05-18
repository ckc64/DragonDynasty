import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../blocs/ai/ai_bloc.dart';
import '../../blocs/ai/ai_state.dart';
import '../../blocs/game/game_bloc.dart';
import '../../blocs/game/game_event.dart';
import '../../blocs/game/game_state.dart';
import '../../blocs/player/player_bloc.dart';
import '../../blocs/player/player_state.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/app_text_styles.dart';
import '../../engine/stat_engine.dart';
import '../../models/outcome_model.dart';
import '../widgets/dragon_avatar.dart';
import '../widgets/event_card.dart';
import '../widgets/gold_button.dart';
import '../widgets/stat_change_badge.dart';

class OutcomeScreen extends StatelessWidget {
  const OutcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBg,
      body: BlocListener<GameBloc, GameState>(
        listener: (context, state) {
          if (state is GameGameOver) {
            context.go('/game-over');
          }
        },
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Faded ember-castle backdrop — Image.asset's color+blendMode
            // avoids Impeller's Opacity-propagation validation error.
            Image.asset(
              '${AppConstants.backgroundsPath}medieval_era_bg.png',
              fit: BoxFit.cover,
              color: Colors.white.withValues(alpha: 0.15),
              colorBlendMode: BlendMode.dstIn,
              errorBuilder: (_, _, _) =>
                  Container(color: AppColors.darkBg),
            ),
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 16,
                ),
                child: Column(
                  children: [
                    Text(
                      'THE OUTCOME',
                      style: AppTextStyles.screenTitle.copyWith(
                        shadows: [
                          Shadow(
                            color: AppColors.goldPrimary
                                .withValues(alpha: 0.6),
                            blurRadius: 12,
                          ),
                        ],
                      ),
                    )
                        .animate()
                        .fadeIn(duration: 400.ms)
                        .scaleXY(begin: 0.9, end: 1.0, duration: 400.ms),
                    const SizedBox(height: 16),
                    Expanded(
                      child: SingleChildScrollView(
                        child: BlocBuilder<AIBloc, AIState>(
                          builder: (context, aiState) =>
                              _outcomeBody(context, aiState),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    BlocBuilder<AIBloc, AIState>(
                      builder: (context, aiState) {
                        if (aiState is! AIOutcomeReady) {
                          return const SizedBox.shrink();
                        }
                        return GoldButton(
                          label: 'CONTINUE',
                          onTap: () => _onContinue(context, aiState.outcome),
                        ).animate().fadeIn(duration: 400.ms);
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _outcomeBody(BuildContext context, AIState aiState) {
    if (aiState is AILoadingOutcome) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 48),
        child: Column(
          children: [
            const CircularProgressIndicator(color: AppColors.goldPrimary),
            const SizedBox(height: 16),
            Text(
              'THE FATES DECIDE...',
              style: AppTextStyles.buttonLabel,
            ),
          ],
        ),
      );
    }
    if (aiState is AIOutcomeReady) {
      final outcome = aiState.outcome;
      return Column(
        children: [
          EventCard(
            sceneTile: outcome.scene,
            description: outcome.narrativeText,
          ),
          const SizedBox(height: 16),
          _StatBadges(outcome: outcome),
          const SizedBox(height: 12),
          _AgeCounter(),
        ],
      );
    }
    if (aiState is AIError) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 32),
        child: Text(
          aiState.message,
          style: AppTextStyles.statLabel,
          textAlign: TextAlign.center,
        ),
      );
    }
    return const SizedBox.shrink();
  }

  void _onContinue(BuildContext context, OutcomeModel outcome) {
    // Detect a life-stage transition BEFORE dispatching outcomeContinued.
    final gameState = context.read<GameBloc>().state;
    final stageChanged = gameState is GameShowingOutcome &&
        gameState.previousLifeStage != gameState.newLifeStage;

    context.read<GameBloc>().add(
          GameEvent.outcomeContinued(outcome: outcome),
        );

    if (stageChanged) {
      // Replace this route with the transition screen so popping from
      // /transition lands back on /game rather than re-showing /outcome.
      context.pushReplacement('/transition');
    } else if (context.canPop()) {
      context.pop();
    } else {
      context.go('/game');
    }
  }
}

class _StatBadges extends StatelessWidget {
  const _StatBadges({required this.outcome});
  final OutcomeModel outcome;

  @override
  Widget build(BuildContext context) {
    final changes = StatEngine.nonZeroChanges(
      strengthDelta: outcome.strengthChange,
      stealthDelta: outcome.stealthChange,
      wisdomDelta: outcome.wisdomChange,
      fearDelta: outcome.fearChange,
      hoardDelta: outcome.hoardChange,
    );
    if (changes.isEmpty) return const SizedBox.shrink();
    final entries = changes.entries.toList();
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      alignment: WrapAlignment.center,
      children: [
        for (var i = 0; i < entries.length; i++)
          StatChangeBadge(
            statLabel: entries[i].key,
            delta: entries[i].value,
          )
              .animate()
              .fadeIn(delay: (100 * i).ms, duration: 300.ms)
              .slideY(begin: 0.4, end: 0, duration: 300.ms),
      ],
    );
  }
}

class _AgeCounter extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GameBloc, GameState>(
      builder: (context, gameState) {
        if (gameState is! GameShowingOutcome) return const SizedBox.shrink();
        return BlocBuilder<PlayerBloc, PlayerState>(
          builder: (context, playerState) {
            if (playerState is! PlayerActive &&
                playerState is! PlayerDead) {
              return const SizedBox.shrink();
            }
            final player = playerState is PlayerActive
                ? playerState.player
                : (playerState as PlayerDead).player;
            return Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                DragonAvatar(
                  dragonType: player.dragonType,
                  lifeStage: player.lifeStage,
                  size: 28,
                  showBorder: false,
                ),
                const SizedBox(width: 8),
                Text(
                  'AGE: ${gameState.previousAge} → ${gameState.newAge}',
                  style: AppTextStyles.statLabel,
                ),
              ],
            );
          },
        );
      },
    );
  }
}
