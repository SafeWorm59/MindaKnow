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
      language: Map<String, String>.from(json['language'] as Map? ?? const {}),
      greetings: Map<String, String>.from(json['greetings'] as Map? ?? const {}),
      cuisine: List<Map<String, dynamic>>.from(json['cuisine'] as List? ?? const []),
      literature: List<Map<String, dynamic>>.from(json['literature'] as List? ?? const []),
      music: List<Map<String, dynamic>>.from(json['music'] as List? ?? const []),
      textiles: List<Map<String, dynamic>>.from(json['textiles'] as List? ?? const []),
      attire: List<Map<String, dynamic>>.from(json['attire'] as List? ?? const []),
      dances: List<Map<String, dynamic>>.from(json['dances'] as List? ?? const []),
      visualArts: List<Map<String, dynamic>>.from(json['visualArts'] as List? ?? const []),
      quizQuestions: List<Map<String, dynamic>>.from(json['quizQuestions'] as List? ?? const []),
    );
  }
}

const Map<String, String> _tribeIdAliases = {
  'subanen': 'subanon',
};

const Map<String, String> _tribeNameOverrides = {
  'tboli': "T'boli",
  'blaan': "B'laan",
  'jamap-mapun': 'Jamap Mapun',
  'western-bukidnon': 'Western Bukidnon',
  'ata-manobo': 'Ata Manobo',
  'dulangan-manobo': 'Dulangan Manobo',
  'arumanen-manobo': 'Arumanen Manobo',
  'bagobo-tagabawa': 'Bagobo-Tagabawa',
  'bagobo-klata': 'Bagobo-Klata',
  'bagobo-obo': 'Bagobo-Obo',
};

const Set<String> _knownLumadIds = {
  'tagakaulo',
  'higaonon',
  'bukidnon',
  'matigsalug',
  'tigwahanon',
  'umayamnon',
  'western-bukidnon',
  'talaandig',
  'banwaon',
  'ata-manobo',
  'dulangan-manobo',
  'arumanen-manobo',
  'kamigin',
  'bagobo-tagabawa',
  'bagobo-klata',
  'bagobo-obo',
  'mandaya',
  'subanon',
  'tboli',
  'blaan',
  'teduray',
  'lambangian',
  'mamanwa',
  'tiruray',
};

String _prettyTribeName(String tribeId) {
  if (_tribeNameOverrides.containsKey(tribeId)) {
    return _tribeNameOverrides[tribeId]!;
  }
  final parts = tribeId.replaceAll('-', ' ').split(' ');
  return parts
      .map((part) => part.isEmpty ? part : '${part[0].toUpperCase()}${part.substring(1)}')
      .join(' ');
}

TribeData _fallbackTribeData(String tribeId) {
  final normalizedId = tribeId.toLowerCase();
  final name = _prettyTribeName(normalizedId);
  final isLumad = _knownLumadIds.contains(normalizedId);
  final classification = isLumad ? 'Lumad' : 'Moro';
  final group = isLumad ? 'lumad' : 'moro';

  return TribeData(
    name: name,
    classification: classification,
    cluster: 'Details coming soon',
    group: group,
    emoji: '🌿',
    overview: 'No detailed tribe data has been added yet for $name.',
    location: null,
    population: null,
    language: const {'name': '', 'family': '', 'dialects': '', 'writingSystem': ''},
    greetings: const {},
    cuisine: const [],
    literature: const [],
    music: const [],
    textiles: const [],
    attire: const [],
    dances: const [],
    visualArts: const [],
    quizQuestions: const [],
  );
}

Future<TribeData> getTribeData(String tribeId) async {
  final normalizedId = tribeId.toLowerCase();
  final lookupId = _tribeIdAliases[normalizedId] ?? normalizedId;

  try {
    final jsonString = await rootBundle.loadString('assets/tribes/$lookupId.json');
    final jsonData = json.decode(jsonString) as Map<String, dynamic>;
    return TribeData.fromJson(jsonData);
  } catch (_) {
    return _fallbackTribeData(normalizedId);
  }
}
