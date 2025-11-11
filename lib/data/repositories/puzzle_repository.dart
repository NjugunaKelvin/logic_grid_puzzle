import '../models/puzzle.dart';

class PuzzleRepository {
  List<Puzzle> getPuzzles() {
    return [
      Puzzle(
        id: '1',
        title: 'The Office Mystery',
        description: 'Match employees to their departments and projects',
        categories: ['Employees', 'Departments', 'Projects'],
        items: ['Alice', 'Bob', 'Carol', 'HR', 'IT', 'Finance', 'Website', 'App', 'Database'],
        clues: [
          Clue(text: 'Alice does not work in HR'),
          Clue(text: 'The IT person is working on the Database project'),
          Clue(text: 'Bob is not working on the Website'),
          Clue(text: 'Carol works in Finance', isDirect: true),
          Clue(text: 'The App project is not in HR department'),
        ],
        solution: {
          'Alice-Department': 'IT',
          'Alice-Project': 'Website',
          'Bob-Department': 'HR', 
          'Bob-Project': 'App',
          'Carol-Department': 'Finance',
          'Carol-Project': 'Database',
        },
      ),
      // Add more puzzles here
    ];
  }
}