import 'package:flutter/material.dart';

class MySwitch extends StatelessWidget {
  final bool estEnVente;

  final void Function() toggleIsInSale;
  const MySwitch({super.key, required this.estEnVente, required this.toggleIsInSale});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Text(
            "To rent"
        ),
        Switch(
            value: estEnVente,
            activeColor: Colors.blue,
            // _ sert à indiquer un paramètre mais ne pas l'utiliser
            onChanged: (_) => toggleIsInSale(),
        ),
        const Text(
            "To sale"
        ),
      ],
    );
  }
}