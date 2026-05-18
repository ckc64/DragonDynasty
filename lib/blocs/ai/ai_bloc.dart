import 'package:flutter_bloc/flutter_bloc.dart';

import 'ai_event.dart';
import 'ai_state.dart';

class AIBloc extends Bloc<AIEvent, AIState> {
  AIBloc() : super(AIInitial());
}
