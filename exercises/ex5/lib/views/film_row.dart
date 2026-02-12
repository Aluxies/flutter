import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../models/film.dart';

class FilmRow extends StatelessWidget {
  final Film film;
  const FilmRow({super.key, required this.film});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(15),
      child: Row(
        children: [
          Column(
            children: [
              Image.network(film.image, height: 250),
            ],
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('${film.title} (${film.releaseDate})'),
                  const Divider(thickness: 1.0, color: Colors.grey),
                  Text('${film.runningTime} minutes'),
                  const Divider(thickness: 1.0, color: Colors.grey),
                  Text('${film.rtScore} %'),
                  const Divider(thickness: 1.0, color: Colors.grey),
                  Text('Directed by ${film.director}'),
                  const Divider(thickness: 1.0, color: Colors.grey),
                  Text(film.description)
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

}