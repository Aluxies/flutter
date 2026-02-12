import 'package:flutter/material.dart';

class MyForm extends StatefulWidget {
  final void Function(String) setColor;

  const MyForm(this.setColor, {super.key});

  @override
  State<MyForm> createState() => _MyFormState();
}

class _MyFormState extends State<MyForm> {
  final controller = TextEditingController();
  // Clé permettant d'identifier de façon unique
  // le formulaire
  final formKey = GlobalKey<FormState>();

  // Permet de libérer les ressources
  // lorsqu'elles ne sont plus utiles
  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  // Affichage du formulaire
  @override
  Widget build(BuildContext context) {
    return Form(
      // On donne la clé au formulaire
      key: formKey,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: TextFormField(
              controller: controller,
              decoration: const InputDecoration(labelText: "Enter color"),
              validator: (value) {
                return (value == null || value.isEmpty)
                    ? "Color can't be empty"
                    : null;
              },
            ),
          ),
          const SizedBox(width: 32.0),
          ElevatedButton(
            child: const Text("Change color"),
            onPressed: () {
              if (formKey.currentState!.validate()) {
                widget.setColor(controller.text);
                controller.text = "";
              }
            },
          )
        ],
      ),
    );
  }
}
