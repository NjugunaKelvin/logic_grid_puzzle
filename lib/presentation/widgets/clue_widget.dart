import 'package:flutter/material.dart';
import '../../data/models/puzzle.dart';

class ClueWidget extends StatelessWidget {
  final List<Clue> clues;

  const ClueWidget({super.key, required this.clues});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Clues',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                itemCount: clues.length,
                itemBuilder: (context, index) {
                  final clue = clues[index];
                  return _buildClueItem(clue, index + 1);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildClueItem(Clue clue, int number) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: clue.isDirect ? Colors.green[50] : Colors.grey[50],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: clue.isDirect ? Colors.green : Colors.grey[300]!,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              color: clue.isDirect ? Colors.green : Colors.blue,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                number.toString(),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              clue.text,
              style: TextStyle(
                fontWeight: clue.isDirect ? FontWeight.bold : FontWeight.normal,
                color: Colors.grey[800],
              ),
            ),
          ),
        ],
      ),
    );
  }
}