class Puzzle {
  final String id;
  final String title;
  final String description;
  final List<String> categories;
  final List<String> items;
  final List<Clue> clues;
  final Map<String, String> solution;

  Puzzle({
    required this.id,
    required this.title,
    required this.description,
    required this.categories,
    required this.items,
    required this.clues,
    required this.solution,
  });

  bool checkSolution(Map<String, String> userSolution) {
    return solution.entries.every((entry) => 
        userSolution[entry.key] == entry.value);
  }
}

class Clue {
  final String text;
  final bool isDirect;

  Clue({required this.text, this.isDirect = false});
}