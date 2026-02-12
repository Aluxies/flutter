import 'package:flutter/material.dart';

import 'note.dart';

class NoteRow extends StatelessWidget {
  final Note note;
  final void Function(Note note) deleteNote;

  const NoteRow({super.key, required this.note, required this.deleteNote});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(note.title),
      subtitle: Text(note.content),
      trailing: IconButton(
        icon: const Icon(Icons.delete),
        tooltip: 'Delete note',
        onPressed:() => deleteNote(note),
      ),
    );
  }
  
}