import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'blocs/ai/ai_bloc.dart';
import 'blocs/game/game_bloc.dart';
import 'blocs/player/player_bloc.dart';
import 'core/constants/app_colors.dart';
import 'core/router/app_router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  runApp(const DragonDynastyApp());
}

class DragonDynastyApp extends StatelessWidget {
  const DragonDynastyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => GameBloc()),
        BlocProvider(create: (_) => PlayerBloc()),
        BlocProvider(create: (_) => AIBloc()),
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
