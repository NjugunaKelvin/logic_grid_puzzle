import 'package:flutter/material.dart';
import '../../domain/providers/game_provider.dart';
import '../../data/models/puzzle.dart';

class PuzzleGrid extends StatelessWidget {
  final Puzzle puzzle;
  final GameProvider gameProvider;

  const PuzzleGrid({
    super.key,
    required this.puzzle,
    required this.gameProvider,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(
              'Logic Grid',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: _buildGrid(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGrid() {
    final items = puzzle.items;
    final categories = puzzle.categories.where((cat) => cat != 'Employees').toList();

    return SingleChildScrollView(
      scrollDirection: Axis.vertical,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          headingRowHeight: 60,
          dataRowHeight: 50,
          columns: [
            const DataColumn(label: Text('Employee')),
            ...categories.map((category) => DataColumn(
              label: Text(
                category,
                textAlign: TextAlign.center,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            )),
          ],
          rows: items.where((item) => ['Alice', 'Bob', 'Carol'].contains(item)).map((employee) {
            return DataRow(
              cells: [
                DataCell(Text(
                  employee,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                )),
                ...categories.map((category) {
                  return DataCell(
                    _buildGridCell(employee, category),
                  );
                }),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildGridCell(String employee, String category) {
    final possibleItems = puzzle.items.where((item) => 
        !['Alice', 'Bob', 'Carol'].contains(item) && 
        puzzle.categories.contains(category)).toList();

    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 1,
        mainAxisSpacing: 2,
        crossAxisSpacing: 2,
      ),
      itemCount: possibleItems.length,
      itemBuilder: (context, index) {
        final item = possibleItems[index];
        final isSelected = gameProvider.isSelected(category, employee, item);

        return GestureDetector(
          onTap: () {
            gameProvider.makeSelection(category, employee, item);
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            decoration: BoxDecoration(
              color: isSelected ? Colors.blue[100] : Colors.grey[50],
              border: Border.all(
                color: isSelected ? Colors.blue : Colors.grey[300]!,
                width: isSelected ? 2 : 1,
              ),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Center(
              child: Text(
                isSelected ? '✓' : '',
                style: TextStyle(
                  color: Colors.blue[800],
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}