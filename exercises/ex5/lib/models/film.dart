import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class Film {

  static const url = "https://sebstreb.github.io/flutter-fiche-5/ghibli-films";
  final String id;
  final String title;
  final String image;
  final String description;
  final String releaseDate;
  final String director;
  final String runningTime;
  final String rtScore;

  const Film(this.id, this.title, this.image, this.description, this.releaseDate, this.director, this.runningTime, this.rtScore);

  Film.fromJson(Map<String, dynamic> jsonObj) :
      this(jsonObj["id"], jsonObj["title"], jsonObj["image"],
        jsonObj["description"], jsonObj["release_date"], jsonObj["director"],
        jsonObj["running_time"], jsonObj["rt_score"]
      );

  @override
  String toString() {
   String string = 'Film :\n\nid : $id\ntitle : $title\n';
   string += "image : $image\ndescription : $description\n";
   string += "releaseDate : $releaseDate\ndirector : $director\n";
   string += "runningTime : $runningTime\nrtScore : $rtScore\n";

   return string;
  }

  static Future<List<Film>> fetchFilms() async {
    var response = await http.get(Uri.parse("$url/"));
    if ( response.statusCode != 200 ) {
      throw Exception("Error ${response.statusCode} fetching movie");
    }
    return compute((input) {
      final jsonList = jsonDecode(input);
      return jsonList.map<Film>((jsonObj) =>
          Film.fromJson(jsonObj)).toList();
    }, response.body);
  }

}