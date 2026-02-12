import 'package:ex3/form.dart';
import 'package:flutter/material.dart';

import 'note_row.dart';
import 'note.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Note> notes = defaultNotes;
  void addNote(Note note) => setState(() => notes.add(note));

  // Définit un setState qui va mettre à jour la liste de notes
  @override
  Widget build(BuildContext context) {

    // Créer un formulaire pour ajouter une note
    return Container(
      padding: const EdgeInsets.all(16.0),
      child: Center(
        child: Column(
          children: [
            Expanded(child: ListView.separated(
              itemBuilder: (context, index) =>
                  NoteRow(
                    note:notes[index],
                    deleteNote: (note) => setState(() {
                      notes.remove(note);
                    }),
                  ),
              separatorBuilder: (context, index) => const Divider(),
              itemCount: notes.length,
            ),
            ),
            SizedBox(
              height: 200,
              child: MyForm(addNote)
            )
          ],
        ),
      ),
    );
  }
}