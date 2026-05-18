import 'package:flutter/material.dart';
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
import '../../core/constants/app_text_styles.dart';
import '../../core/enums/dragon_type.dart';
import '../../core/enums/life_stage.dart';
import '../../models/event_model.dart';
import '../../models/player_model.dart';
import '../widgets/choice_button.dart';
import '../widgets/dragon_avatar.dart';
import '../widgets/era_background.dart';
import '../widgets/event_card.dart';
import '../widgets/pixel_border_container.dart';
import '../widgets/pixel_stat_bar.dart';

class GameScreen extends StatelessWidget {
  const GameScreen({super.key});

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
        child: BlocBuilder<PlayerBloc, PlayerState>(
          builder: (context, playerState) {
            if (playerState is! PlayerActive) {
              return const Center(
                child: CircularProgressIndicator(color: AppColors.goldPrimary),
              );
            }
            final player = playerState.player;
            return EraBackground(
              era: player.era,
              child: SafeArea(
                child: Column(
                  children: [
                    _Header(player: player),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
                      child: PixelBorderContainer(
                        backgroundColor:
                            AppColors.darkBg.withValues(alpha: 0.85),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        child: Column(
                          children: [
                            PixelStatBar(
                              label: 'STR',
                              value: player.strength,
                              icon: 'assets/images/ui/stat_str.png',
                              barColor: AppColors.statRed,
                            ),
                            PixelStatBar(
                              label: 'STL',
                              value: player.stealth,
                              icon: 'assets/images/ui/stat_stl.png',
                              barColor: AppColors.statGreen,
                            ),
                            PixelStatBar(
                              label: 'WIS',
                              value: player.wisdom,
                              icon: 'assets/images/ui/stat_wis.png',
                              barColor: AppColors.statBlue,
                            ),
                            PixelStatBar(
                              label: 'FEA',
                              value: player.fear,
                              icon: 'assets/images/ui/stat_fea.png',
                              barColor: AppColors.statOrange,
                            ),
                            PixelStatBar(
                              label: 'HRD',
                              value: player.hoard,
                              icon: 'assets/images/ui/stat_hrd.png',
                              barColor: AppColors.statYellow,
                            ),
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      child: Padding(
                        padding:
                            const EdgeInsets.symmetric(horizontal: 12),
                        child: BlocBuilder<AIBloc, AIState>(
                          builder: (context, aiState) =>
                              _eventArea(context, aiState),
                        ),
                      ),
                    ),
                    Padding(
                      padding:
                          const EdgeInsets.fromLTRB(12, 8, 12, 4),
                      child: PixelBorderContainer(
                        borderColor: AppColors.goldPrimary,
                        backgroundColor: AppColors.stoneDark,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _Diamond(color: AppColors.shadowMid),
                            const SizedBox(width: 12),
                            Text(
                              'MAKE YOUR CHOICE',
                              style: AppTextStyles.buttonLabel,
                            ),
                            const SizedBox(width: 12),
                            _Diamond(color: AppColors.shadowMid),
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(12, 4, 12, 16),
                      child: BlocBuilder<AIBloc, AIState>(
                        builder: (context, aiState) =>
                            _choiceRow(context, aiState),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _eventArea(BuildContext context, AIState aiState) {
    if (aiState is AILoadingEvent) {
      return const _LoadingPanel(message: 'CONSULTING THE FATES...');
    }
    if (aiState is AIEventReady) {
      return SingleChildScrollView(
        child: EventCard(
          sceneTile: aiState.event.scene,
          description: aiState.event.description,
          title: aiState.event.title,
        ),
      );
    }
    if (aiState is AIError) {
      return _ErrorPanel(message: aiState.message);
    }
    return const SizedBox.shrink();
  }

  Widget _choiceRow(BuildContext context, AIState aiState) {
    EventModel? event;
    var disabled = true;
    var loading = false;
    if (aiState is AIEventReady) {
      event = aiState.event;
      disabled = false;
    } else if (aiState is AILoadingOutcome) {
      loading = true;
    }

    final hasChoices = event != null && event.choices.length >= 2;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ChoiceButton(
          text: hasChoices ? event.choices[0].text : '—',
          onTap: disabled
              ? () {}
              : () {
                  context.read<GameBloc>().add(
                        GameEvent.choiceMade(choice: event!.choices[0]),
                      );
                  context.push('/outcome');
                },
          isLoading: loading,
        ),
        const SizedBox(height: 8),
        ChoiceButton(
          text: hasChoices ? event.choices[1].text : '—',
          onTap: disabled
              ? () {}
              : () {
                  context.read<GameBloc>().add(
                        GameEvent.choiceMade(choice: event!.choices[1]),
                      );
                  context.push('/outcome');
                },
          isLoading: loading,
        ),
      ],
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.player});
  final PlayerModel player;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
      child: PixelBorderContainer(
        backgroundColor: AppColors.stoneDark,
        padding:
            const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        child: Row(
          children: [
            DragonAvatar(
              dragonType: player.dragonType,
              lifeStage: player.lifeStage,
              size: 56,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    player.name.toUpperCase(),
                    style: AppTextStyles.screenTitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'AGE: ${player.age}',
                    style: AppTextStyles.statLabel,
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 8,
                vertical: 4,
              ),
              color: player.lifeStage.badgeColor,
              child: Text(
                player.lifeStage.displayName.toUpperCase(),
                style: AppTextStyles.statLabel,
              ),
            ),
            const SizedBox(width: 6),
            Container(
              width: 16,
              height: 16,
              color: player.dragonType.glowColor,
            ),
          ],
        ),
      ),
    );
  }
}

class _Diamond extends StatelessWidget {
  const _Diamond({required this.color});
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: 0.785,
      child: Container(width: 8, height: 8, color: color),
    );
  }
}

class _LoadingPanel extends StatelessWidget {
  const _LoadingPanel({required this.message});
  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircularProgressIndicator(color: AppColors.goldPrimary),
          const SizedBox(height: 16),
          Text(message, style: AppTextStyles.buttonLabel),
        ],
      ),
    );
  }
}

class _ErrorPanel extends StatelessWidget {
  const _ErrorPanel({required this.message});
  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: PixelBorderContainer(
        borderColor: AppColors.dragonRed,
        backgroundColor: AppColors.stoneDark,
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('FATES SILENT', style: AppTextStyles.sectionTitle),
            const SizedBox(height: 8),
            Text(
              message,
              style: AppTextStyles.statLabel,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
