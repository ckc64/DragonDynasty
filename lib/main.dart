import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'blocs/ai/ai_bloc.dart';
import 'blocs/game/game_bloc.dart';
import 'blocs/player/player_bloc.dart';
import 'core/constants/app_colors.dart';
import 'core/enums/dragon_type.dart';
import 'core/enums/era.dart';
import 'core/enums/life_stage.dart';
import 'core/router/app_router.dart';
import 'models/player_model.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await dotenv.load(fileName: '.env');

  await Hive.initFlutter();
  Hive.registerAdapter(PlayerModelAdapter());
  Hive.registerAdapter(DragonTypeAdapter());
  Hive.registerAdapter(LifeStageAdapter());
  Hive.registerAdapter(EraAdapter());
  await Hive.openBox<PlayerModel>('player_box');

  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

  final playerBloc = PlayerBloc();
  final aiBloc = AIBloc();
  final gameBloc = GameBloc(playerBloc: playerBloc, aiBloc: aiBloc);

  runApp(DragonDynastyApp(
    playerBloc: playerBloc,
    aiBloc: aiBloc,
    gameBloc: gameBloc,
  ));
}

class DragonDynastyApp extends StatelessWidget {
  const DragonDynastyApp({
    super.key,
    required this.playerBloc,
    required this.aiBloc,
    required this.gameBloc,
  });

  final PlayerBloc playerBloc;
  final AIBloc aiBloc;
  final GameBloc gameBloc;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<GameBloc>.value(value: gameBloc),
        BlocProvider<PlayerBloc>.value(value: playerBloc),
        BlocProvider<AIBloc>.value(value: aiBloc),
      ],
      child: MaterialApp.router(
        title: 'Dragon Dynasty',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          brightness: Brightness.dark,
          scaffoldBackgroundColor: AppColors.darkBg,
          useMaterial3: true,
        ),
        routerConfig: appRouter,
      ),
    );
  }
}
