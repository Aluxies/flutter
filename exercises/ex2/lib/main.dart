import 'package:ex2/HomeScreen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();

}

class _MyAppState extends State<MyApp> {
  var estEnVente = false;

  void toggleIsInSale() => setState(() => estEnVente = !estEnVente);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme:
        ColorScheme.fromSeed(seedColor: Colors.blueAccent),
      ),
      home: HomeScreen(estEnVente: estEnVente, toggleIsInSale: toggleIsInSale),
    );
  }
}