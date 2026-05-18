/// A compact, in-memory summary of a single past turn. Stored in a rolling
/// buffer by `GameBloc` and threaded into Gemini's `generateEvent` prompt so
/// each new event can build on what came before.
///
/// Intentionally NOT freezed and NOT persisted — this is transient session
/// state that doesn't need JSON / Hive plumbing.
class TurnRecord {
  const TurnRecord({
    required this.eventTitle,
    required this.choiceText,
    required this.outcomeText,
    required this.ageAtTurn,
  });

  final String eventTitle;
  final String choiceText;
  final String outcomeText;
  final int ageAtTurn;

  /// One-line summary the Gemini prompt can paste verbatim under a
  /// "Recent life history" header.
  String toPromptLine() =>
      '- Age $ageAtTurn — "$eventTitle" → you chose "$choiceText" → $outcomeText';
}
