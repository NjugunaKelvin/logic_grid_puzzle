import 'package:flutter/material.dart';
import '../../data/models/puzzle.dart';
import '../../data/repositories/puzzle_repository.dart';

class PuzzleProvider with ChangeNotifier {
  final PuzzleRepository _repository = PuzzleRepository();
  List<Puzzle> _puzzles = [];
  Puzzle? _currentPuzzle;

  List<Puzzle> get puzzles => _puzzles;
  Puzzle? get currentPuzzle => _currentPuzzle;

  Future<void> loadPuzzles() async {
    _puzzles = _repository.getPuzzles();
    _currentPuzzle = _puzzles.isNotEmpty ? _puzzles.first : null;
    notifyListeners();
  }

  void setCurrentPuzzle(Puzzle puzzle) {
    _currentPuzzle = puzzle;
    notifyListeners();
  }
}