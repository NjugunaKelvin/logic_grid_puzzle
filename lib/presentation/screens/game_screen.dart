import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../domain/providers/game_provider.dart';
import '../widgets/puzzle_grid.dart';
import '../widgets/clue_widget.dart';
import '../widgets/category_header.dart';
import '../widgets/confetti_celebration.dart';
import 'results_screen.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  @override
  Widget build(BuildContext context) {
    final gameProvider = Provider.of<GameProvider>(context);
    final puzzle = gameProvider.currentPuzzle;
    final gameState = gameProvider.gameState;

    if (puzzle == null || gameState == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (gameState.isCompleted) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => const ResultsScreen(),
          ),
        );
      });
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(puzzle.title),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: gameProvider.resetGame,
            tooltip: 'Reset Game',
          ),
        ],
      ),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                _buildGameStats(gameState),
                const SizedBox(height: 16),
                CategoryHeader(categories: puzzle.categories, items: puzzle.items),
                const SizedBox(height: 16),
                Expanded(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 2,
                        child: PuzzleGrid(
                          puzzle: puzzle,
                          gameProvider: gameProvider,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        flex: 1,
                        child: ClueWidget(clues: puzzle.clues),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          if (gameState.isCompleted) const ConfettiCelebration(),
        ],
      ),
    );
  }

  Widget _buildGameStats(gameState) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildStatItem('Moves', gameState.movesCount.toString()),
            _buildStatItem(
              'Time', 
              '${DateTime.now().difference(gameState.startTime).inMinutes}m',
            ),
            _buildStatItem(
              'Progress',
              '${gameState.userSelections.length}/${gameState.userSelections.length + 6}',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.blue,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }
}