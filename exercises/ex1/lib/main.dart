import 'package:flutter/material.dart';

const laureate1 = {
  "id": "819",
  "firstname": "Al",
  "surname": "Gore",
  "motivation":
  "For their efforts to build up and disseminate greater knowledge about man-made climate change, and to lay the foundations for the measures that are needed to counteract such change.",
  "share": "2"
};

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {

  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ex1',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          title: const Text('Flutter exercice 1'),
        ),
        body: Center(
          child: Column(
            children: [
              Row(
                children: [
                  Center(
                    child: SizedBox( width: 500, height: 200,
                        child: Text('${laureate1['motivation']} ${laureate1["firstname"]} ${laureate1["surname"]}')),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
