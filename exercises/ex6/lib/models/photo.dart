import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class Photo {
  static const url = "https://unreal-api.azurewebsites.net";
  final int id;
  final String title;
  final String thumbnailUrl;

  const Photo(this.title, this.thumbnailUrl, this.id);

  Photo.fromJson(Map<String, dynamic> jsonObj)
      : this(jsonObj["title"], jsonObj["thumbnailUrl"], jsonObj["id"]);

  static Map<String, dynamic> toJson(Map<String,dynamic> value) =>
      {'title': value['title'], 'thumbnailUrl': value['thumbnailUrl']};

  static Future<List<Photo>> fetchPhotos() async {
    var response = await http.get(Uri.parse("$url/photos"));
    if (response.statusCode != 200) {
      throw Exception("Error ${response.statusCode} fetching pictures");
    }
    return compute((input) {
      final jsonList = jsonDecode(input);
      return jsonList.map<Photo>((jsonObj) => Photo.fromJson(jsonObj)).toList();
    }, response.body);
  }

  static Future<void> addPhoto(Map<String, dynamic> map) async {
    final jsonText = jsonEncode(map);
    print( 'jsonText : $jsonText');
    var response = await http.post(Uri.parse("$url/photos"), body: jsonText, headers: {
      "Content-Type" : "Application/Json"
    });
    if (response.statusCode != 201) {
      throw Exception("Error ${response.statusCode} adding picture");
    }
  }
}
