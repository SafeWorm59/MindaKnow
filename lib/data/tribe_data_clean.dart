import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;

class TribeData {
  final String name;
  final String classification;
  final String cluster;
  final String group;
  final String emoji;
  final String? overview;
  final String? location;
  final String? population;
  final Map<String, String> language;
  final Map<String, String> greetings;
  final List<Map<String, dynamic>> cuisine;
  final List<Map<String, dynamic>> literature;
  final List<Map<String, dynamic>> music;
  final List<Map<String, dynamic>> textiles;
  final List<Map<String, dynamic>> attire;
  final List<Map<String, dynamic>> dances;
  final List<Map<String, dynamic>> visualArts;
  final List<Map<String, dynamic>> quizQuestions;
  final String? geojson;

  const TribeData({
    required this.name,
    required this.classification,
    required this.cluster,
    required this.group,
    required this.emoji,
    this.overview,
    this.location,
    this.population,
    required this.language,
    required this.greetings,
    required this.cuisine,
    required this.literature,
    required this.music,
    required this.textiles,
    required this.attire,
    required this.dances,
    required this.visualArts,
    required this.quizQuestions,
    this.geojson,
  });

  factory TribeData.fromJson(Map<String, dynamic> json) {
    return TribeData(
      name: json['name'] as String,
      classification: json['classification'] as String,
      cluster: json['cluster'] as String,
      group: json['group'] as String,
      emoji: json['emoji'] as String,
      overview: json['overview'] as String?,
      location: json['location'] as String?,
      population: json['population'] as String?,
      language: Map<String, String>.from(json['language'] as Map),
      greetings: Map<String, String>.from(json['greetings'] as Map),
      cuisine: List<Map<String, dynamic>>.from(json['cuisine'] as List),
      literature: List<Map<String, dynamic>>.from(json['literature'] as List),
      music: List<Map<String, dynamic>>.from(json['music'] as List),
      textiles: List<Map<String, dynamic>>.from(json['textiles'] as List),
      attire: List<Map<String, dynamic>>.from(json['attire'] as List),
      dances: List<Map<String, dynamic>>.from(json['dances'] as List),
      visualArts: List<Map<String, dynamic>>.from(json['visualArts'] as List),
      quizQuestions: List<Map<String, dynamic>>.from(json['quizQuestions'] as List),
      geojson: json['geojson'] as String?,
    );
  }

  static Future<TribeData?> loadTribeData(String tribeId) async {
    try {
      final String jsonString = await rootBundle.loadString('assets/tribes/$tribeId.json');
      final Map<String, dynamic> jsonData = json.decode(jsonString);
      return TribeData.fromJson(jsonData);
    } catch (e) {
      print('Error loading tribe data for $tribeId: $e');
      return null;
    }
  }
}

Future<TribeData?> getTribeData(String tribeId) async {
  return await TribeData.loadTribeData(tribeId);
}
