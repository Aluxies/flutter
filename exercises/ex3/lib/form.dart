import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'note.dart';

class MyForm extends StatefulWidget {
  final void Function(Note) addNote;

  const MyForm(this.addNote, {super.key});

  @override
  State<MyForm> createState() => _FormState();
}

class _FormState extends State<MyForm> {

  final titleController = TextEditingController();
  final contentController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    titleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(child: TextFormField(
            controller: titleController,
            decoration: const InputDecoration(labelText: "Note title"),
            validator: (value) {
              return (value == null || value.isEmpty)
                  ? "Title cannot be empty"
                  : null;
            },
          )),
          Expanded(child: TextFormField(
            controller: contentController,
            decoration: const InputDecoration(labelText: "Note content"),
            validator: (value) {
              return (value == null || value.isEmpty)
                  ? "Content cannot be empty"
                  : null;
            },
          )),
          const SizedBox(width: 32.0),
          ElevatedButton(onPressed: () {
            if (formKey.currentState!.validate()) {
              Note note = Note(title: titleController.text, content: contentController.text);
              widget.addNote(note);
              titleController.text = "";
              contentController.text = "";
            }

          }, child: const Text("Create note"))
        ],
      )
    );
  }
}