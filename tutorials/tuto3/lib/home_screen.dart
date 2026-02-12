import 'package:flutter/material.dart';
import 'package:tuto3/my_form.dart';

import 'main.dart';
import 'my_square.dart';
import 'my_switch.dart';

class HomeScreen extends StatelessWidget {
  final String color;
  final void Function(String) setColor;

  const HomeScreen({super.key, required this.color, required this.setColor});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tutoriel 3"),
        // Met la couleur du fond du header de la page
        // à celle définie dans l'attribut "color"
        backgroundColor: getColorValue(color).shade200,
      ),
      body: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          children: [
            // Affiche le carré de couleur
            MySquare(color: color),
            // Affiche le switch button
            MySwitch(color: color, setColor: setColor),
            // Affiche le formulaire
            MyForm(setColor),
          ],
        ),
      ),
    );
  }
}
