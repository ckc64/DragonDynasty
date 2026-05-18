import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../blocs/game/game_bloc.dart';
import '../../blocs/game/game_event.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_constants.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/enums/dragon_type.dart';
import '../../core/enums/era.dart';
import '../../core/utils/asset_utils.dart';
import '../widgets/gold_button.dart';

class CharacterCreationScreen extends StatefulWidget {
  const CharacterCreationScreen({super.key, this.initialDragonType});

  final DragonType? initialDragonType;

  @override
  State<CharacterCreationScreen> createState() =>
      _CharacterCreationScreenState();
}

class _CharacterCreationScreenState extends State<CharacterCreationScreen> {
  late final TextEditingController _nameController;
  late final PageController _eraController;
  int _eraIndex = 0;
  late final DragonType _dragonType;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _eraController = PageController(viewportFraction: 0.78);
    _dragonType = widget.initialDragonType ?? DragonType.fire;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _eraController.dispose();
    super.dispose();
  }

  Era get _selectedEra => Era.values[_eraIndex];

  bool get _canBegin => _nameController.text.trim().isNotEmpty;

  void _begin() {
    if (!_canBegin) return;
    context.read<GameBloc>().add(
          GameEvent.dragonConfirmed(
            name: _nameController.text.trim(),
            dragonType: _dragonType,
            era: _selectedEra,
          ),
        );
    context.go('/game');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBg,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Faded background — use Image's built-in color/blendMode instead
          // of wrapping in Opacity (Impeller validates opacity propagation
          // and rejects Opacity-on-Image at runtime).
          Image.asset(
            '${AppConstants.backgroundsPath}dragon_selection_screen.png',
            fit: BoxFit.cover,
            color: Colors.white.withValues(alpha: 0.15),
            colorBlendMode: BlendMode.dstIn,
            errorBuilder: (_, _, _) => Container(color: AppColors.darkBg),
          ),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 24,
              ),
              child: Column(
                children: [
                  // FittedBox scales the title down only when it would
                  // overflow — Press Start 2P 18pt + 2 icons doesn't fit
                  // a narrow iPhone width without it.
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.local_fire_department,
                          color: AppColors.fireOrange,
                          size: 24,
                        ),
                        const SizedBox(width: 12),
                        Text(
                          'NAME YOUR DRAGON',
                          style: AppTextStyles.screenTitle,
                        ),
                        const SizedBox(width: 12),
                        const Icon(
                          Icons.local_fire_department,
                          color: AppColors.fireOrange,
                          size: 24,
                        ),
                      ],
                    ),
                  ).animate().fadeIn(duration: 400.ms),
                  const SizedBox(height: 24),
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.stoneDark,
                      border: Border.all(
                        color: AppColors.goldBorder,
                        width: 2,
                      ),
                    ),
                    child: TextField(
                      controller: _nameController,
                      onChanged: (_) => setState(() {}),
                      textAlign: TextAlign.center,
                      maxLength: 20,
                      style: AppTextStyles.buttonLabel.copyWith(
                        color: Colors.white,
                      ),
                      decoration: InputDecoration(
                        hintText: 'ENTER NAME...',
                        hintStyle: AppTextStyles.statLabel.copyWith(
                          color: AppColors.stoneLight,
                        ),
                        counterText: '',
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 18,
                          horizontal: 12,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                  Text(
                    'CHOOSE YOUR ERA',
                    style: AppTextStyles.sectionTitle,
                  ),
                  Text(
                    '— SWIPE TO BROWSE —',
                    style: AppTextStyles.statLabel.copyWith(
                      color: AppColors.goldBorder,
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 280,
                    child: PageView.builder(
                      controller: _eraController,
                      itemCount: Era.values.length,
                      onPageChanged: (i) => setState(() => _eraIndex = i),
                      itemBuilder: (context, i) {
                        final era = Era.values[i];
                        final selected = i == _eraIndex;
                        return AnimatedPadding(
                          duration: const Duration(milliseconds: 220),
                          padding: EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: selected ? 4 : 20,
                          ),
                          child: _EraCard(era: era, selected: selected),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 12),
                  _EraDots(count: Era.values.length, current: _eraIndex),
                  const SizedBox(height: 24),
                  Opacity(
                    opacity: _canBegin ? 1.0 : 0.4,
                    child: IgnorePointer(
                      ignoring: !_canBegin,
                      child: GoldButton(
                        label: 'BEGIN YOUR LEGEND',
                        onTap: _begin,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _EraCard extends StatelessWidget {
  const _EraCard({required this.era, required this.selected});

  final Era era;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final bgPath = AssetUtils.getEraBackgroundPath(era);
    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOut,
      decoration: BoxDecoration(
        border: Border.all(
          color: selected
              ? AppColors.goldPrimary
              : AppColors.stoneLight.withValues(alpha: 0.3),
          width: selected ? 3 : 1,
        ),
        boxShadow: selected
            ? [
                BoxShadow(
                  color: AppColors.goldPrimary.withValues(alpha: 0.55),
                  blurRadius: 20,
                  spreadRadius: 3,
                ),
              ]
            : null,
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            bgPath,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => Container(color: AppColors.stoneDark),
          ),
          Container(
            color: Colors.black.withValues(alpha: selected ? 0.10 : 0.45),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 10),
              color: AppColors.stoneDark.withValues(alpha: 0.85),
              child: Text(
                era.displayName.toUpperCase(),
                style: AppTextStyles.buttonLabel,
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _EraDots extends StatelessWidget {
  const _EraDots({required this.count, required this.current});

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
