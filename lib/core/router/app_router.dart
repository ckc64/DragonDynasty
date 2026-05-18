import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import '../../ui/screens/character_creation_screen.dart';
import '../../ui/screens/dragon_selection_screen.dart';
import '../../ui/screens/game_over_screen.dart';
import '../../ui/screens/game_screen.dart';
import '../../ui/screens/life_stage_transition_screen.dart';
import '../../ui/screens/life_summary_screen.dart';
import '../../ui/screens/outcome_screen.dart';
import '../../ui/screens/splash_screen.dart';
import '../enums/dragon_type.dart';

/// Snap page transitions (no fade) so Impeller doesn't see per-frame
/// inherited-opacity propagation through shadowed widgets during route
/// changes — that was the source of the `SetInheritedOpacity` validation
/// spam. The app's own `.animate().fadeIn()` effects still play inside
/// each screen; only the route-level fade is suppressed.
NoTransitionPage<T> _snap<T>(Widget child) => NoTransitionPage<T>(child: child);

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      pageBuilder: (context, state) => _snap(const SplashScreen()),
    ),
    GoRoute(
      path: '/select',
      pageBuilder: (context, state) => _snap(const DragonSelectionScreen()),
    ),
    GoRoute(
      path: '/create',
      pageBuilder: (context, state) {
        final type = state.extra as DragonType?;
        return _snap(CharacterCreationScreen(initialDragonType: type));
      },
    ),
    GoRoute(
      path: '/game',
      pageBuilder: (context, state) => _snap(const GameScreen()),
    ),
    GoRoute(
      path: '/outcome',
      pageBuilder: (context, state) => _snap(const OutcomeScreen()),
    ),
    GoRoute(
      path: '/transition',
      pageBuilder: (context, state) =>
          _snap(const LifeStageTransitionScreen()),
    ),
    GoRoute(
      path: '/game-over',
      pageBuilder: (context, state) => _snap(const GameOverScreen()),
    ),
    GoRoute(
      path: '/summary',
      pageBuilder: (context, state) => _snap(const LifeSummaryScreen()),
    ),
  ],
);
