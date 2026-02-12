import 'package:flutter/material.dart';

class MySwitch extends StatelessWidget {
  final String color;
  final void Function(String) setColor;

  const MySwitch({
    super.key,
    required this.color,
    required this.setColor,
  });

  @override
  Widget build(BuildContext context) {
    // Ligne contenant le toggle bouton pour
    // changer la couleur
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Affiche le texte "red" en rouge
        const Text(
          "red",
          style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
        ),
        // Affiche le bouton toggle
        // et permet de le faire fonctionner
        Switch(
          value: color == "green",
          activeColor: Colors.green,
          inactiveThumbColor: Colors.red,
          inactiveTrackColor: Colors.red.withOpacity(0.4),
          // Change la couleur du thème au changement du toggle
          onChanged: (value) => setColor(value ? "green" : "red"),
        ),
        // Affiche le texte "green" en vert
        const Text(
          "green",
          style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
