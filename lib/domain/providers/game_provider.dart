import 'package:flutter/material.dart';
import '../../data/models/puzzle.dart';
import '../../data/models/game_state.dart';

class GameProvider with ChangeNotifier {
  GameState? _gameState;
  Puzzle? _currentPuzzle;

  GameState? get gameState => _gameState;
  Puzzle? get currentPuzzle => _currentPuzzle;

  void startNewGame(Puzzle puzzle) {
    _currentPuzzle = puzzle;
    _gameState = GameState(
      userSelections: {},
      movesCount: 0,
      startTime: DateTime.now(),
      isCompleted: false,
    );
    notifyListeners();
  }

  void makeSelection(String category, String item1, String item2) {
    if (_gameState == null || _currentPuzzle == null) return;

    final key = '$item1-$category';
    final currentSelection = _gameState!.userSelections[key];
    
    Map<String, String> newSelections = Map.from(_gameState!.userSelections);
    
    if (currentSelection == item2) {
      newSelections.remove(key);
    } else {
      newSelections[key] = item2;
    }

    _gameState = _gameState!.copyWith(
      userSelections: newSelections,
      movesCount: _gameState!.movesCount + 1,
    );

    // Check if puzzle is solved
    if (_currentPuzzle!.checkSolution(newSelections)) {
      _gameState = _gameState!.copyWith(isCompleted: true);
    }

    notifyListeners();
  }

  void resetGame() {
    if (_currentPuzzle != null) {
      startNewGame(_currentPuzzle!);
    }
  }

  bool isSelected(String category, String item1, String item2) {
    final key = '$item1-$category';
    return _gameState?.userSelections[key] == item2;
  }
}