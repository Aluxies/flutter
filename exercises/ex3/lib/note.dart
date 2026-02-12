List<Note> _createNotes() {

  final titlesContents = [
    [ "Go to the gym", "Days where I have to go to the gym : never" ],
    [ "My bank account code", "Bank account code : 1234\nBank account number : BEXX XXXX XXXX XXXX" ],
    [ "Things to do for next week", "Get a nap\nTake one shower at least" ],
  ];

  final notes = [
    for (var i = 0; i < titlesContents.length; i++)
      Note(
          title: titlesContents[i][0],
          content: titlesContents[i][1],
      )
  ];

  return notes;
}

final defaultNotes = _createNotes();

class Note {
  final String title;
  final String content;

  Note({
    required this.title,
    required this.content,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Note &&
          runtimeType == other.runtimeType &&
          title == other.title;

  @override
  int get hashCode => title.hashCode;
}
