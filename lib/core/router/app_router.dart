import 'package:go_router/go_router.dart';

import '../../ui/screens/character_creation_screen.dart';
import '../../ui/screens/dragon_selection_screen.dart';
import '../../ui/screens/game_over_screen.dart';
import '../../ui/screens/game_screen.dart';
import '../../ui/screens/life_summary_screen.dart';
import '../../ui/screens/outcome_screen.dart';
import '../../ui/screens/splash_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: '/select',
      builder: (context, state) => const DragonSelectionScreen(),
    ),
    GoRoute(
      path: '/create',
      builder: (context, state) => const CharacterCreationScreen(),
    ),
    GoRoute(
      path: '/game',
      builder: (context, state) => const GameScreen(),
    ),
    GoRoute(
      path: '/outcome',
      builder: (context, state) => const OutcomeScreen(),
    ),
    GoRoute(
      path: '/game-over',
      builder: (context, state) => const GameOverScreen(),
    ),
    GoRoute(
      path: '/summary',
      builder: (context, state) => const LifeSummaryScreen(),
    ),
  ],
);
