import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../blocs/ai/ai_bloc.dart';
import '../../blocs/ai/ai_state.dart';
import '../../blocs/game/game_bloc.dart';
import '../../blocs/game/game_event.dart';
import '../../blocs/player/player_bloc.dart';
import '../../blocs/player/player_state.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/enums/dragon_type.dart';
import '../../core/enums/era.dart';
import '../../models/player_model.dart';
import '../widgets/gold_button.dart';
import '../widgets/pixel_border_container.dart';

class LifeSummaryScreen extends StatelessWidget {
  const LifeSummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBg,
      body: SafeArea(
        child: BlocBuilder<PlayerBloc, PlayerState>(
          builder: (context, playerState) {
            if (playerState is! PlayerDead) {
              return const Center(
                child: CircularProgressIndicator(
                  color: AppColors.goldPrimary,
                ),
              );
            }
            final player = playerState.player;
            return Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: PixelBorderContainer(
                      backgroundColor: AppColors.parchmentLight,
                      borderColor: AppColors.parchmentDark,
                      borderWidth: 4,
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            'THE LEGEND OF',
                            style: AppTextStyles.sectionTitle.copyWith(
                              color: AppColors.bloodRed,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            player.name.toUpperCase(),
                            style: AppTextStyles.screenTitle.copyWith(
                              color: AppColors.bloodRed,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 16),
                          const _Divider(),
                          const SizedBox(height: 16),
                          _InfoRow(
                            icon: Icons.local_fire_department,
                            label: 'DRAGON TYPE',
                            value: player.dragonType.displayName,
                          ),
                          _InfoRow(
                            icon: Icons.castle,
                            label: 'ERA',
                            value: player.era.displayName,
                          ),
                          _InfoRow(
                            icon: Icons.timer,
                            label: 'YEARS LIVED',
                            value: '${player.age} Years',
                          ),
                          _InfoRow(
                            icon: Icons.dangerous,
                            label: 'CAUSE OF DEATH',
                            value: player.causeOfDeath ?? 'Unknown',
                          ),
                          const SizedBox(height: 16),
                          const _Divider(),
                          const SizedBox(height: 16),
                          Text(
                            'FINAL STATS',
                            style: AppTextStyles.sectionTitle.copyWith(
                              color: AppColors.bloodRed,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 12),
                          _StatBoxRow(player: player),
                          const SizedBox(height: 16),
                          const _Divider(),
                          const SizedBox(height: 16),
                          _Epitaph(),
                        ],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                  child: Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            context
                                .read<GameBloc>()
                                .add(const GameEvent.restarted());
                            context.go('/');
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              vertical: 16,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.stoneDark,
                              border: Border.all(
                                color: AppColors.dragonRed,
                                width: 2.5,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.dragonRed
                                      .withValues(alpha: 0.4),
                                  blurRadius: 12,
                                  spreadRadius: 2,
                                ),
                              ],
                            ),
                            child: Text(
                              'PLAY AGAIN',
                              style: AppTextStyles.buttonLabel.copyWith(
                                color: AppColors.dragonRed,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: GoldButton(
                          label: 'SHARE',
                          onTap: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Sharing coming soon!'),
                                duration: Duration(seconds: 2),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _Divider extends StatelessWidget {
  const _Divider();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(height: 2, color: AppColors.parchmentDark),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Transform.rotate(
            angle: 0.785,
            child: Container(
              width: 8,
              height: 8,
              color: AppColors.parchmentDark,
            ),
          ),
        ),
        Expanded(
          child: Container(height: 2, color: AppColors.parchmentDark),
        ),
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icon, color: AppColors.parchmentDark, size: 16),
          const SizedBox(width: 8),
          SizedBox(
            width: 130,
            child: Text(
              label,
              style: AppTextStyles.statLabel.copyWith(
                color: AppColors.parchmentDark,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: AppTextStyles.eventBody,
              textAlign: TextAlign.right,
            ),
          ),
        ],
      ),
    );
  }
}

class _StatBoxRow extends StatelessWidget {
  const _StatBoxRow({required this.player});
  final PlayerModel player;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _StatBox(
            label: 'STR',
            value: player.strength,
            color: AppColors.statRed,
          ),
        ),
        const SizedBox(width: 4),
        Expanded(
          child: _StatBox(
            label: 'STL',
            value: player.stealth,
            color: AppColors.statGreen,
          ),
        ),
        const SizedBox(width: 4),
        Expanded(
          child: _StatBox(
            label: 'WIS',
            value: player.wisdom,
            color: AppColors.statBlue,
          ),
        ),
        const SizedBox(width: 4),
        Expanded(
          child: _StatBox(
            label: 'FEA',
            value: player.fear,
            color: AppColors.statOrange,
          ),
        ),
        const SizedBox(width: 4),
        Expanded(
          child: _StatBox(
            label: 'HRD',
            value: player.hoard,
            color: AppColors.statYellow,
          ),
        ),
      ],
    );
  }
}

class _StatBox extends StatelessWidget {
  const _StatBox({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final int value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.stoneDark,
        border: Border(
          top: BorderSide(color: color, width: 3),
          bottom: const BorderSide(color: AppColors.parchmentDark, width: 1),
          left: const BorderSide(color: AppColors.parchmentDark, width: 1),
          right: const BorderSide(color: AppColors.parchmentDark, width: 1),
        ),
      ),
      child: Column(
        children: [
          Text(label, style: AppTextStyles.statLabel),
          const SizedBox(height: 4),
          Text(
            '$value',
            style: AppTextStyles.sectionTitle.copyWith(color: color),
          ),
        ],
      ),
    );
  }
}

class _Epitaph extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AIBloc, AIState>(
      builder: (context, aiState) {
        if (aiState is AILoadingSummary) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 12),
              child: CircularProgressIndicator(
                color: AppColors.bloodRed,
              ),
            ),
          );
        }
        if (aiState is AISummaryReady) {
          return Text(
            aiState.epitaphText,
            style: AppTextStyles.eventBody.copyWith(
              fontStyle: FontStyle.italic,
            ),
            textAlign: TextAlign.center,
          ).animate().fadeIn(duration: 1500.ms);
        }
        if (aiState is AIError) {
          return Text(
            aiState.message,
            style: AppTextStyles.statLabel.copyWith(
              color: AppColors.bloodRed,
            ),
            textAlign: TextAlign.center,
          );
        }
        return const SizedBox.shrink();
      },
    );
  }
}
