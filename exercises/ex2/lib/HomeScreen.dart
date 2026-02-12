import 'package:ex2/PropertyWidget.dart';
import 'package:ex2/property.dart';
import 'package:ex2/switch.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  final bool estEnVente;

  final void Function() toggleIsInSale;

  const HomeScreen(
      {super.key, required this.toggleIsInSale, required this.estEnVente});

  @override
  Widget build(BuildContext context) {
    final displayedProperties = [
      for (var property in defaultProperties)
        if (estEnVente == property.estEnVente) property
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Center(child: Text("Properties")),
      ),
      body: Column(
        children: [
          Center(
            child: Container(
              padding: EdgeInsets.all(20.0),
              width: 200,
              child: MySwitch(estEnVente: estEnVente, toggleIsInSale: toggleIsInSale),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Center(
                child: SizedBox(
                  width: 512,
                  child: ListView.separated(
                    itemCount: displayedProperties.length,
                    separatorBuilder: (context, index) => const Divider(),
                    itemBuilder: (context, index) =>
                        PropertyWidget(property: displayedProperties[index]),
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
