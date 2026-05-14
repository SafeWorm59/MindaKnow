import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import 'package:latlong2/latlong.dart';

class TribeData {
  final String name;
  final String classification;
  final String cluster;
  final String group;
  final String emoji;
  final String? icon;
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
    this.icon,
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
      icon: json['icon'] as String?,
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
       geojson: json['geojson'] as String?,
     );
   }
}

const Map<String, String> _tribeIdAliases = {
  'subanen': 'subanon',
};

const Map<String, String> _tribeNameOverrides = {
  'tboli': "T'boli",
  'blaan': "B'laan",
  'jama-mapun': 'Jama Mapun',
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
    icon: null,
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
     geojson: null,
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

/// Maps tribe ID → (latitude, longitude) for OpenStreetMap markers
const Map<String, LatLng> tribeCoordinates = {
  // Moro — Danaw Cluster
  'maranao':             LatLng(8.0034, 124.2839),
  'maguindanao':         LatLng(6.7200, 124.8000),
  'iranun':              LatLng(7.3700, 124.2700),
  // Moro — Tausug Cluster
  'tausug':              LatLng(6.0522, 121.0020),
  // Moro — Sama-Bajaw Cluster
  'sama':                LatLng(5.0292, 119.7730),
  'badjao':              LatLng(5.0292, 119.7730),
  'jama-mapun':         LatLng(7.0300, 118.5000),
  'yakan':               LatLng(6.6500, 122.1400),
  // Moro — Kalagan Cluster
  'kagan':               LatLng(6.7497, 125.3572),
  // Moro — Sangir Cluster
  'sangil':              LatLng(6.2733, 125.2861),
  // Moro — Subanen Cluster
  'kalibugan':           LatLng(7.5700, 122.3700),
  // Lumad — Manobo Family
  'higaonon':            LatLng(8.6210, 124.8830),
  'bukidnon':            LatLng(8.1575, 125.1278),
  'matigsalug':          LatLng(7.9167, 125.3333),
  'tigwahanon':          LatLng(7.9167, 125.3333),
  'umayamnon':           LatLng(8.0333, 125.3167),
  'western-bukidnon':   LatLng(8.2333, 124.6000),
  'talaandig':           LatLng(8.3667, 125.2000),
  'banwaon':             LatLng(8.4833, 125.7167),
  'ata-manobo':          LatLng(7.2833, 125.4167),
  'dulangan-manobo':     LatLng(6.6417, 124.0633),
  'arumanen-manobo':     LatLng(7.2000, 124.7833),
  'kamigin':             LatLng(9.2500, 124.7100),
  // Lumad — Bagobo Family
  'bagobo-tagabawa':     LatLng(7.0000, 125.4500),
  'bagobo-klata':        LatLng(7.1800, 125.4500),
  'bagobo-obo':          LatLng(6.7833, 125.2167),
  // Lumad — Mandaya Family
  'mandaya':             LatLng(7.3333, 125.2833),
  // Lumad — Subanen Family
  'subanon':             LatLng(7.8257, 123.4370),
  // Lumad — Bilic Group
  'tboli':               LatLng(6.2200, 124.7100),
  'blaan':               LatLng(6.4974, 124.8470),
  'teduray':             LatLng(7.0200, 124.1700),
  'lambangian':          LatLng(7.0200, 124.1700),
  // Lumad — Negrito Group
  'mamanwa':             LatLng(9.7890, 125.4950),
  // Lumad — Tagakaulo
  'tagakaulo':           LatLng(6.4000, 125.6000),
};

/// Get coordinates for a tribe ID (case-insensitive), or null if unknown
LatLng? getTribeCoordinates(String tribeId) {
  return tribeCoordinates[tribeId.toLowerCase()];
}
