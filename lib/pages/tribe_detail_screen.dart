import 'package:flutter/services.dart' show rootBundle;
import 'dart:convert';
import 'package:flutter_map/flutter_map.dart' as flutter_map;
import 'package:latlong2/latlong.dart';
import 'package:flutter/material.dart';
import '../app/widgets/app_shell.dart';
import '../app/theme/app_theme.dart';
import '../data/tribe_data.dart';
import '../data/user_data_service.dart';
import 'widgets/compare_dialog.dart';
import 'widgets/empty_hint.dart';
import 'widgets/item_card.dart';

class TribeDetailScreen extends StatefulWidget {
  final String tribeId;

  const TribeDetailScreen({super.key, required this.tribeId});

  @override
  State<TribeDetailScreen> createState() => _TribeDetailScreenState();
}

class _TribeDetailScreenState extends State<TribeDetailScreen>
    with TickerProviderStateMixin {
  bool _isFavorite = false;

  late final AnimationController _animationController;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 1.4,
    ).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.elasticOut,
      ),
    );

    _loadFavoriteStatus();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await UserDataService.visitTribe(widget.tribeId);
    });
  }

  Future<void> _loadFavoriteStatus() async {
    final data = await UserDataService.loadUserData();

    if (!mounted) return;

    setState(() {
      _isFavorite = data.favoriteTribe == widget.tribeId;
    });
  }

  Future<void> _toggleFavorite() async {
    _animationController.forward().then((_) => _animationController.reverse());

    final data = await UserDataService.loadUserData();

    final currentFavorite = data.favoriteTribe;

    if (currentFavorite != null && currentFavorite != widget.tribeId) {
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: const Text('Change Favorite?'),
            content: Text(
              'Replace $currentFavorite with ${widget.tribeId}?',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text('Cancel'),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context, true),
                child: const Text('Yes'),
              ),
            ],
          );
        },
      );

      if (confirmed != true || !mounted) return;
    }

    await UserDataService.setFavoriteTribe(widget.tribeId);

    if (!mounted) return;

    setState(() {
      _isFavorite = true;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${widget.tribeId} is now your favorite!'),
        backgroundColor: AppTheme.gold,
      ),
    );
  }

  void _openCompare(TribeData tribeData) {
    showDialog(
      context: context,
      builder: (_) => CompareDialog(
        open: true,
        onOpenChange: (v) {
          if (!v && Navigator.canPop(context)) {
            Navigator.pop(context);
          }
        },
        baseTribe: tribeData,
      ),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<TribeData?>(
      future: getTribeData(widget.tribeId),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const AppShell(
            title: 'Loading',
            variant: 'jalapeno',
            pattern: 'floral',
            showBack: true,
            child: Center(child: CircularProgressIndicator()),
          );
        }

        if (snapshot.hasError || snapshot.data == null) {
          return const AppShell(
            title: 'Error',
            variant: 'jalapeno',
            pattern: 'floral',
            showBack: true,
            child: Center(child: Text('Failed to load tribe data')),
          );
        }

        final td = snapshot.data!;
        final isMoro = td.classification == 'Moro';
        final accentMain = isMoro ? AppTheme.jalapeno : AppTheme.lumadBright;

        // Build greetings rows (english, tagalog, native, audio)
        final greetingRows = td.greetings.entries.toList();

        // Other lists
        final cuisineList = td.cuisine;
        final literatureList = td.literature;
        final musicList = td.music;
        final textileItems = td.textiles.where((t) => t['category'] == 'textile').toList();
        final attireItems = td.attire.isNotEmpty
            ? td.attire
            : td.textiles.where((t) => t['category'] == 'attire').toList();
        final danceList = td.dances;
        final visualList = td.visualArts;

        return AppShell(
          title: td.name,
          variant: isMoro ? 'jalapeno' : 'lumad',
          pattern: isMoro ? 'floral' : 'diamonds',
          showBack: true,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // ===== HEADER CARD =====
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    gradient: isMoro ? AppTheme.jalapenovGradient : AppTheme.lumadGradient,
                    borderRadius: BorderRadius.circular(28),
                    boxShadow: [AppTheme.tribalShadow],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Top row: cluster label + buttons
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (td.icon != null)
                            Container(
                              width: 56,
                              height: 56,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                color: Colors.white.withValues(alpha: 0.15),
                              ),
                              clipBehavior: Clip.antiAlias,
                              child: Image.asset(
                                td.icon!,
                                fit: BoxFit.cover,
                                errorBuilder: (_, _, _) => Center(
                                  child: Text(td.emoji, style: const TextStyle(fontSize: 28)),
                                ),
                              ),
                            )
                          else
                            Container(
                              width: 56,
                              height: 56,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                color: Colors.white.withValues(alpha: 0.15),
                              ),
                              child: Center(
                                child: Text(td.emoji, style: const TextStyle(fontSize: 28)),
                              ),
                            ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '${td.cluster} Cluster',
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w800,
                                    color: Colors.white.withValues(alpha: 0.8),
                                    letterSpacing: 1.5,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  td.name,
                                  style: const TextStyle(
                                    fontSize: 28,
                                    fontWeight: FontWeight.w900,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          // Compare button
                          GestureDetector(
                            onTap: () => _openCompare(td),
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.2),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: const [
                                  Icon(Icons.compare_arrows, color: Colors.white, size: 16),
                                  SizedBox(width: 6),
                                  Text(
                                    'Compare',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 6),
                          // Favorite button
                          GestureDetector(
                            onTap: _toggleFavorite,
                            child: Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.15),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                _isFavorite ? Icons.favorite : Icons.favorite_border,
                                color: _isFavorite ? AppTheme.gold : Colors.white,
                                size: 22,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      // Info grid: classification + population, location
                      Row(
                        children: [
                          Expanded(
                            child: _infoBox('Classification', td.classification),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: _infoBox('Population', td.population ?? '—'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      _infoBox('Location', td.location ?? '—'),
                      if (td.overview != null && td.overview!.isNotEmpty) ...[
                        const SizedBox(height: 8),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Overview',
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white.withValues(alpha: 0.8),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                td.overview!,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.white.withValues(alpha: 0.95),
                                  height: 1.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),
                ),

                const SizedBox(height: 18),

                // ===== LOCATION MAP =====
                _buildMapSection(td),

                const SizedBox(height: 18),

                // ===== LANGUAGE =====
                _buildSection(
                  icon: Icons.language_rounded,
                  title: 'Language',
                  accentColor: accentMain,
                  count: null,
                  child: Column(
                    children: [
                      _buildFieldRow('Language Name', td.language['name'] ?? '—'),
                      _buildFieldRow('Language Family', td.language['family'] ?? '—'),
                      _buildFieldRow('Dialects', td.language['dialects'] ?? '—'),
                      _buildFieldRow('Writing System', td.language['writingSystem'] ?? '—'),
                    ],
                  ),
                ),

                const SizedBox(height: 18),

                // ===== GREETINGS & PHRASES =====
                _buildSection(
                  icon: Icons.volume_up,
                  title: 'Greetings & Phrases',
                  accentColor: AppTheme.cerulean,
                  count: greetingRows.isEmpty ? null : greetingRows.length,
                  child: greetingRows.isEmpty
                      ? const EmptyHint()
                      : _buildGreetingsTable(greetingRows),
                ),

                const SizedBox(height: 18),

                // ===== CUISINE =====
                _buildSection(
                  icon: Icons.restaurant_rounded,
                  title: 'Cuisine',
                  accentColor: AppTheme.gold,
                  count: cuisineList.isEmpty ? null : cuisineList.length,
                  child: cuisineList.isEmpty
                      ? const EmptyHint()
                      : Column(
                          children: cuisineList.map((c) => _buildItemCard(
                            name: c['name']?.toString() ?? '',
                            description: c['description']?.toString() ?? '',
                            chips: [
                              if (c['type'] != null) {'label': c['type'].toString(), 'tone': 'gold'},
                              if (c['method'] != null) {'label': c['method'].toString(), 'tone': 'muted'},
                            ],
                          )).toList(),
                        ),
                ),

                const SizedBox(height: 18),

                // ===== LITERATURE =====
                _buildSection(
                  icon: Icons.menu_book_rounded,
                  title: 'Literature',
                  accentColor: accentMain,
                  count: literatureList.isEmpty ? null : literatureList.length,
                  child: literatureList.isEmpty
                      ? const EmptyHint()
                      : Column(
                          children: literatureList.map((l) => _buildItemCard(
                            name: l['name']?.toString() ?? '',
                            description: l['description']?.toString() ?? '',
                            chips: l['type'] != null
                                ? [{'label': l['type'].toString(), 'tone': 'jalapeno'}]
                                : [],
                          )).toList(),
                        ),
                ),

                const SizedBox(height: 18),

                // ===== MUSIC =====
                _buildSection(
                  icon: Icons.music_note_rounded,
                  title: 'Music',
                  accentColor: AppTheme.primary,
                  count: musicList.isEmpty ? null : musicList.length,
                  child: musicList.isEmpty
                      ? const EmptyHint()
                      : Column(
                          children: musicList.map((m) => _buildItemCard(
                            name: m['name']?.toString() ?? '',
                            description: m['description']?.toString() ?? '',
                            chips: m['function'] != null
                                ? [{'label': m['function'].toString(), 'tone': 'primary'}]
                                : [],
                          )).toList(),
                        ),
                ),

                const SizedBox(height: 18),

                // ===== TEXTILE ARTS =====
                _buildSection(
                  icon: Icons.dry_cleaning_rounded,
                  title: 'Textile Arts',
                  accentColor: AppTheme.gold,
                  count: textileItems.isEmpty ? null : textileItems.length,
                  child: textileItems.isEmpty
                      ? const EmptyHint()
                      : Column(
                          children: textileItems.map((t) => _buildItemCard(
                            name: t['name']?.toString() ?? '',
                            description: t['description']?.toString() ?? '',
                            chips: [{'label': 'Textile', 'tone': 'gold'}],
                          )).toList(),
                        ),
                ),

                const SizedBox(height: 18),

                // ===== TRADITIONAL ATTIRE =====
                _buildSection(
                  icon: Icons.checkroom_rounded,
                  title: 'Traditional Attire',
                  accentColor: AppTheme.primary,
                  count: attireItems.isEmpty ? null : attireItems.length,
                  child: attireItems.isEmpty
                      ? const EmptyHint()
                      : Column(
                          children: attireItems.map((t) => _buildItemCard(
                            name: t['name']?.toString() ?? '',
                            description: t['description']?.toString() ?? '',
                            chips: [{'label': 'Attire', 'tone': 'primary'}],
                          )).toList(),
                        ),
                ),

                const SizedBox(height: 18),

                // ===== DANCE =====
                _buildSection(
                  icon: Icons.sports_mma_rounded,
                  title: 'Dance',
                  accentColor: isMoro ? AppTheme.cerulean : AppTheme.lumadBright,
                  count: danceList.isEmpty ? null : danceList.length,
                  child: danceList.isEmpty
                      ? const EmptyHint()
                      : Column(
                          children: danceList.map((d) => _buildItemCard(
                            name: d['name']?.toString() ?? '',
                            description: d['description']?.toString() ?? '',
                            chips: [
                              if (d['function'] != null) {'label': d['function'].toString(), 'tone': 'cerulean'},
                              if (d['music'] != null) {'label': '🎵 ${d['music']}', 'tone': 'muted'},
                            ],
                          )).toList(),
                        ),
                ),

                const SizedBox(height: 18),

                // ===== VISUAL ARTS =====
                _buildSection(
                  icon: Icons.palette_rounded,
                  title: 'Visual Arts',
                  accentColor: AppTheme.primary,
                  count: visualList.isEmpty ? null : visualList.length,
                  child: visualList.isEmpty
                      ? const EmptyHint()
                      : Column(
                          children: visualList.map((v) => _buildItemCard(
                            name: v['name']?.toString() ?? '',
                            description: v['description']?.toString() ?? '',
                            chips: v['artForm'] != null
                                ? [{'label': v['artForm'].toString(), 'tone': 'jalapeno'}]
                                : [],
                          )).toList(),
                        ),
                ),

                const SizedBox(height: 24),

                // Footer
                Center(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.people_rounded, size: 16, color: AppTheme.mutedForeground),
                      const SizedBox(width: 6),
                      Text(
                        'Cultural data verified',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppTheme.mutedForeground,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _infoBox(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              color: Colors.white.withValues(alpha: 0.8),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

Widget _buildMapSection(TribeData td) {
    final coords = getTribeCoordinates(widget.tribeId);
    final isMoro = td.classification == 'Moro';
    final markerColor = isMoro ? AppTheme.jalapeno : AppTheme.lumadBright;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppTheme.cardBackground,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppTheme.border, width: 2),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            decoration: BoxDecoration(
              color: AppTheme.cerulean,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(22),
                topRight: Radius.circular(22),
              ),
            ),
            child: Row(
              children: [
                const Icon(Icons.location_on_rounded, color: Colors.white),
                const SizedBox(width: 10),
                const Text(
                  'Location Map',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                if (coords != null) ...[
                  const Spacer(),
                  Text(
                    '${coords.latitude.toStringAsFixed(4)}°, ${coords.longitude.toStringAsFixed(4)}°',
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ],
            ),
          ),
          AspectRatio(
            aspectRatio: 4 / 3,
            child: coords != null
                ? ClipRRect(
                    borderRadius: const BorderRadius.only(
                      bottomLeft: Radius.circular(22),
                      bottomRight: Radius.circular(22),
                    ),
                    child: _buildFlutterMap(coords, markerColor, td.geojson),
                  )
                : Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.location_off, size: 40, color: AppTheme.mutedForeground),
                        const SizedBox(height: 8),
                        Text(
                          'No location data available',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.mutedForeground,
                          ),
                        ),
                      ],
                    ),
                  ),
          ),
        ],
      ),
    );
  }

   Widget _buildFlutterMap(LatLng coords, Color markerColor, String? geojson) {
     return FutureBuilder<String?>(
       future: _loadGeoJson(geojson),
       builder: (context, snapshot) {
         final geoJsonFeatureCollection = snapshot.data;
         return flutter_map.FlutterMap(
           options: flutter_map.MapOptions(
             initialCenter: coords,
             initialZoom: geoJsonFeatureCollection != null ? 8.0 : 9.5,
           ),
           children: [
             flutter_map.TileLayer(
               urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
               userAgentPackageName: 'com.example.mindaknow',
             ),
             if (geoJsonFeatureCollection != null)
               _buildPolygonLayer(geoJsonFeatureCollection, markerColor),
             flutter_map.MarkerLayer(
               markers: [
                 flutter_map.Marker(
                   point: coords,
                   width: 48,
                   height: 48,
                   child: Container(
                     decoration: BoxDecoration(
                       color: markerColor,
                       shape: BoxShape.circle,
                       border: Border.all(color: Colors.white, width: 2.5),
                       boxShadow: [
                         BoxShadow(
                           color: Colors.black.withValues(alpha: 0.3),
                           blurRadius: 6,
                           offset: const Offset(0, 2),
                         ),
                       ],
                     ),
                     child: const Icon(
                       Icons.location_on,
                       color: Colors.white,
                       size: 28,
                     ),
                   ),
                 ),
               ],
             ),
           ],
         );
       },
     );
   }

   Future<String?> _loadGeoJson(String? geojsonPath) async {
     if (geojsonPath == null || geojsonPath.isEmpty) return null;
     try {
       return await rootBundle.loadString(geojsonPath);
     } catch (_) {
       return null;
     }
   }

   flutter_map.PolygonLayer _buildPolygonLayer(String geoJsonString, Color markerColor) {
     final parsed = json.decode(geoJsonString) as Map<String, dynamic>;
     final features = parsed['features'] as List<dynamic>? ?? [];
     final polygons = <flutter_map.Polygon>[];

     for (final feature in features) {
       final geometry = feature['geometry'] as Map<String, dynamic>?;
       if (geometry == null) continue;

       final coords = geometry['coordinates'] as List<dynamic>?;
       if (coords == null) continue;

       // Handle both Polygon and MultiPolygon
       final geometryType = geometry['type'] as String? ?? '';
       if (geometryType == 'Polygon') {
         for (final ring in coords) {
           final points = _parseRing(ring as List<dynamic>);
           if (points.isNotEmpty) {
             polygons.add(flutter_map.Polygon(
               points: points,
               borderColor: markerColor,
               borderStrokeWidth: 2,
               color: markerColor.withValues(alpha: 0.15),
             ));
           }
         }
       } else if (geometryType == 'MultiPolygon') {
         for (final polygon in coords) {
           for (final ring in polygon as List<dynamic>) {
             final points = _parseRing(ring as List<dynamic>);
             if (points.isNotEmpty) {
               polygons.add(flutter_map.Polygon(
                 points: points,
                 borderColor: markerColor,
                 borderStrokeWidth: 2,
                 color: markerColor.withValues(alpha: 0.15),
               ));
             }
           }
         }
       }
     }

     return flutter_map.PolygonLayer(polygons: polygons);
   }

   List<LatLng> _parseRing(List<dynamic> ring) {
     final points = <LatLng>[];
     for (final coord in ring) {
       final c = coord as List<dynamic>;
       if (c.length >= 2) {
         points.add(LatLng(
           (c[1] as num).toDouble(),
           (c[0] as num).toDouble(),
         ));
       }
     }
     return points;
   }

  Widget _buildSection({
    required IconData icon,
    required String title,
    required Color accentColor,
    required int? count,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppTheme.cardBackground,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppTheme.border, width: 2),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            decoration: BoxDecoration(
              color: accentColor,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(22),
                topRight: Radius.circular(22),
              ),
            ),
            child: Row(
              children: [
                Icon(icon, color: Colors.white),
                const SizedBox(width: 10),
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    fontSize: 15,
                  ),
                ),
                if (count != null) ...[
                  const SizedBox(width: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '$count',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(18),
            child: child,
          ),
        ],
      ),
    );
  }

  Widget _buildFieldRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: AppTheme.mutedForeground,
                letterSpacing: 0.5,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value.isEmpty ? '—' : value,
              textAlign: TextAlign.right,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: value.isEmpty
                    ? AppTheme.mutedForeground.withValues(alpha: 0.7)
                    : AppTheme.foreground,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGreetingsTable(List<MapEntry<String, String>> rows) {
    return Column(
      children: [
        // Table header
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: AppTheme.muted.withValues(alpha: 0.4),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              Expanded(
                flex: 2,
                child: Text(
                  'English',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    color: AppTheme.mutedForeground,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
              Expanded(
                flex: 2,
                child: Text(
                  'Tagalog',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    color: AppTheme.mutedForeground,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
              Expanded(
                flex: 2,
                child: Text(
                  'Native',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    color: AppTheme.mutedForeground,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
              const SizedBox(width: 32),
            ],
          ),
        ),
        const SizedBox(height: 4),
        // Table rows
        ...rows.map((row) {
          final parts = row.key.split('→');
          final english = parts[0].trim();
          final tagalog = parts.length > 1 ? parts[1].trim() : '—';
          final native = row.value;

          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: AppTheme.border.withValues(alpha: 0.5),
                  width: 1,
                ),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Text(
                    english,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.foreground,
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Text(
                    tagalog,
                    style: TextStyle(
                      fontSize: 12,
                      color: AppTheme.mutedForeground,
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Text(
                    native == '—' ? '—' : native,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: native == '—'
                          ? AppTheme.mutedForeground.withValues(alpha: 0.6)
                          : AppTheme.foreground,
                    ),
                  ),
                ),
                // Audio button removed for Words & Phrases table.
                const SizedBox(width: 32),
              ],
            ),
          );
        }),
      ],
    );
  }

  Widget _buildItemCard({
    required String name,
    required String description,
    required List<Map<String, String>> chips,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: AppTheme.cardBackground.withValues(alpha: 0.3),
          border: Border.all(color: AppTheme.border, width: 1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              name,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: AppTheme.foreground,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              description,
              style: TextStyle(
                fontSize: 12,
                color: AppTheme.mutedForeground,
                height: 1.4,
              ),
            ),
            if (chips.isNotEmpty) ...[
              const SizedBox(height: 10),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: chips.map((chip) {
                  final toneColor = _chipColor(chip['tone'] ?? 'muted');
                  return Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: toneColor.withValues(alpha: 0.1),
                      border: Border.all(
                        color: toneColor.withValues(alpha: 0.3),
                        width: 1.5,
                      ),
                    ),
                    child: Text(
                      chip['label'] ?? '',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: toneColor,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Color _chipColor(String tone) {
    switch (tone) {
      case 'gold': return AppTheme.gold;
      case 'jalapeno': return AppTheme.jalapeno;
      case 'primary': return AppTheme.primary;
      case 'cerulean': return AppTheme.cerulean;
      default: return AppTheme.mutedForeground;
    }
  }
}