import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../models/photo.dart';

class MyForm extends StatefulWidget {
  const MyForm({super.key});

  @override
  State<MyForm> createState() => _MyFormState();
}

class _MyFormState extends State<MyForm> {
  final titleController = TextEditingController();
  final thumbnailUrlController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    titleController.dispose();
    thumbnailUrlController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(25.0),
      child: Form(
        key: formKey,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
                child: TextFormField(
              controller: titleController,
              decoration: const InputDecoration(labelText: "Enter a title"),
              validator: (value) {
                return (value == null || value.isEmpty)
                    ? "Title can't be empty"
                    : null;
              },
            )),
            const SizedBox(width: 32.0),
            Expanded(
                child: TextFormField(
              controller: thumbnailUrlController,
              decoration:
                  const InputDecoration(labelText: "Enter a thumbnail url"),
              validator: (value) {
                return (value == null || value.isEmpty)
                    ? "Thumbnail url can't be empty"
                    : null;
              },
            )),
            const SizedBox(width: 32.0),
            ElevatedButton(
                onPressed: () async {
                  if (formKey.currentState!.validate()) {
                    Map<String,String> map = {
                      'title' : titleController.text,
                      'thumbnailUrl' : thumbnailUrlController.text,
                    };
                    print( 'title : ${map["title"]}');
                    print( 'thumbnailUrl : ${map["thumbnailUrl"]}');
                    try {
                      await Photo.addPhoto(map);
                    } catch (error) {
                      print( "Error adding picture : $error");
                    }

                    titleController.text = "";
                    thumbnailUrlController.text = "";
                    context.go('/');
                  }
                },
                child: const Text("Add picture")),
          ],
        ),
      ),
    );
  }
}
