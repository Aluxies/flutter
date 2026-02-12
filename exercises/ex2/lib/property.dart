List<Property> _createProperties() {

  final proprietes = [
    for (var i = 0; i < 4; i++)
      Property(
          estEnVente: i % 2 == 0,
          estUnAppartement: i % 2 != 0,
          nbMetresCarres: (i+1) * 75,
          nbChambres: i + 1,
          prix: (i + 1) * 40000
      )
  ];

  return proprietes;
}

final defaultProperties = _createProperties();

class Property {
  final bool estEnVente;
  final bool estUnAppartement;
  final int nbMetresCarres;
  final int nbChambres;
  final int prix;

  Property({
    required this.estEnVente,
    required this.estUnAppartement,
    required this.nbMetresCarres,
    required this.nbChambres,
    required this.prix
  });
}
