class GameState {
  final Map<String, String> userSelections;
  final int movesCount;
  final DateTime startTime;
  final bool isCompleted;

  GameState({
    required this.userSelections,
    required this.movesCount,
    required this.startTime,
    required this.isCompleted,
  });

  GameState copyWith({
    Map<String, String>? userSelections,
    int? movesCount,
    DateTime? startTime,
    bool? isCompleted,
  }) {
    return GameState(
      userSelections: userSelections ?? this.userSelections,
      movesCount: movesCount ?? this.movesCount,
      startTime: startTime ?? this.startTime,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}