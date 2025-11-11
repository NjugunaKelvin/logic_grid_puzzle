import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../domain/providers/puzzle_provider.dart';
import '../../domain/providers/game_provider.dart';
import 'game_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final puzzleProvider = Provider.of<PuzzleProvider>(context);
    final gameProvider = Provider.of<GameProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Logic Grid Pro'),
        backgroundColor: Colors.blue[800],
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            const SizedBox(height: 24),
            _buildPuzzleList(puzzleProvider, gameProvider, context),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Train Your Logic',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.grey[800],
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Solve logical puzzles by deducing relationships between categories. '
          'Use the clues to fill the grid and find all connections.',
          style: TextStyle(
            fontSize: 16,
            color: Colors.grey[600],
            height: 1.4,
          ),
        ),
      ],
    );
  }

  Widget _buildPuzzleList(
    PuzzleProvider puzzleProvider,
    GameProvider gameProvider,
    BuildContext context,
  ) {
    if (puzzleProvider.puzzles.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    return Expanded(
      child: ListView.builder(
        itemCount: puzzleProvider.puzzles.length,
        itemBuilder: (context, index) {
          final puzzle = puzzleProvider.puzzles[index];
          return _buildPuzzleCard(puzzle, gameProvider, context);
        },
      ),
    );
  }

  Widget _buildPuzzleCard(
    puzzle,
    GameProvider gameProvider,
    BuildContext context,
  ) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        title: Text(
          puzzle.title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(puzzle.description),
        trailing: const Icon(Icons.play_arrow, color: Colors.blue),
        onTap: () {
          gameProvider.startNewGame(puzzle);
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const GameScreen()),
          );
        },
      ),
    );
  }
}