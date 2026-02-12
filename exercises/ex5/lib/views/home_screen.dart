import 'dart:async';

import 'package:ex5/views/film_row.dart';
import 'package:flutter/material.dart';

import '../models/film.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();

}

class _HomeScreenState extends State<HomeScreen> {

  var message = "Loading...";
  final films = <Film>[];

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      _initFilms();
    });
  }

  Future<void> _initFilms() async {
    try {
      var response = await Film.fetchFilms();
      setState(() {
        if ( response.isEmpty ) message = "No films found";
        films.addAll(response);
      });
    } catch (error) {
      setState(() => message = error.toString() );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          title: const Text("Tutoriel 5"),
        ),
        body: Padding(
          padding: const EdgeInsets.all(15.0),
          child: films.isEmpty
            ? Column(
            children: [Center(child: Text(message))],
            )
            : ListView.separated(
              itemBuilder: (context, index) => FilmRow(film: films[index]),
              separatorBuilder: (context, index) => const Divider(),
              itemCount: films.length
            )
        )
    );
  }

}