import 'package:ex2/property.dart';
import 'package:flutter/material.dart';

class PropertyWidget extends StatelessWidget {
  final Property property;
  const PropertyWidget({
    super.key,
    required this.property
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(
          "${property.estEnVente ? "To sell" : "To rent"} ${property.estUnAppartement ? "flat" : "house"} of ${property.nbMetresCarres} m²"
      ),
      subtitle: Text(
          "${property.nbChambres} bedrooms - ${property.prix},00 €"
      ),
    );
  }
}