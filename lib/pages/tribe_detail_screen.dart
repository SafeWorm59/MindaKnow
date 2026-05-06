import 'package:flutter/material.dart';
import '../app/widgets/app_shell.dart';
import '../data/user_data_service.dart';
import '../app/theme/app_theme.dart';
import '../data/tribe_data.dart';
import 'widgets/item_card.dart';
import 'widgets/empty_hint.dart';

class TribeDetailScreen extends StatefulWidget {
  final String tribeId;

  const TribeDetailScreen({super.key, required this.tribeId});

  @override
  State<TribeDetailScreen> createState() => _TribeDetailScreenState();
}

class _TribeDetailScreenState extends State<TribeDetailScreen> with TickerProviderStateMixin {
  bool _isFavorite = false;
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.4).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.elasticOut),
    );
    _loadFavoriteStatus();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await UserDataService.visitTribe(widget.tribeId);
    });
  }

  Future<void> _loadFavoriteStatus() async {
    final data = await UserDataService.loadUserData();
    if (mounted) {
      setState(() {
        _isFavorite = data.favoriteTribe == widget.tribeId;
      });
    }
  }

  String _getTribeName(String tribeId) {
    final tribeNames = {
      'maranao': 'Maranao',
      'maguindanao': 'Maguindanao',
      'iranun': 'Iranun',
      'tausug': 'Tausug',
      'sama': 'Sama',
      'badjao': 'Badjao',
'jama-mapun': 'Jama Mapun',
      'yakan': 'Yakan',
      'kagan': 'Kagan',
      'sangil': 'Sangil',
      'kalibugan': 'Kalibugan',
      'tagakaulo': 'Tagakaulo',
      'higaonon': 'Higaonon',
      'bukidnon': 'Bukidnon',
      'matigsalug': 'Matigsalug',
      'tigwahanon': 'Tigwahanon',
      'umayamnon': 'Umayamnon',
      'western-bukidnon': 'Western Bukidnon',
      'talaandig': 'Talaandig',
      'banwaon': 'Banwaon',
      'ata-manobo': 'Ata Manobo',
      'dulangan-manobo': 'Dulangan Manobo',
      'arumanen-manobo': 'Arumanen Manobo',
      'kamigin': 'Kamigin',
      'bagobo-tagabawa': 'Bagobo-Tagabawa',
      'bagobo-klata': 'Bagobo-Klata',
      'bagobo-obo': 'Bagobo-Obo',
      'mandaya': 'Mandaya',
      'subanon': 'Subanon',
      'tboli': "T'boli",
      'blaan': "B'laan's",
      'teduray': 'Teduray',
      'lambangian': 'Lambangian',
      'mamanwa': 'Mamanwa',
    };
    return tribeNames[tribeId] ?? tribeId;
  }

  Future<void> _toggleFavorite() async {
    _animationController.forward().then((_) => _animationController.reverse());
    
    final data = await UserDataService.loadUserData();
    final currentFavorite = data.favoriteTribe;
    final selectedTribeName = _getTribeName(widget.tribeId);
    
    if (currentFavorite != null && currentFavorite != widget.tribeId) {
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Change Favorite?'),
          content: Text('Replace ${_getTribeName(currentFavorite)} with $selectedTribeName as your favorite tribe?'),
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
        ),
      ) ?? false;
      
      if (!confirmed || !mounted) return;
    }
    
    await UserDataService.setFavoriteTribe(widget.tribeId);
    if (mounted) {
      setState(() {
        _isFavorite = true;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('$selectedTribeName is now your favorite!'),
          backgroundColor: AppTheme.gold,
        ),
      );
    }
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
          return AppShell(
            title: 'Error',
            variant: 'jalapeno',
            pattern: 'floral',
            showBack: true,
            child: Center(
              child: Text('Failed to load tribe data: ${snapshot.error}'),
            ),
          );
        }

        final tribeData = snapshot.data!;
        final isMoro = tribeData.classification == 'Moro';
        final phrases = tribeData.greetings.keys.toList();

        return AppShell(
          title: tribeData.name,
          variant: isMoro ? 'jalapeno' : 'lumad',
          pattern: isMoro ? 'floral' : 'diamonds',
          showBack: true,
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: isMoro ? AppTheme.jalapenovGradient : AppTheme.lumadGradient,
                borderRadius: BorderRadius.circular(28),
                boxShadow: [AppTheme.tribalShadow],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(18),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              tribeData.name,
                              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w900,
                                  ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              '${tribeData.classification.toUpperCase()} · ${tribeData.group.toUpperCase()}',
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: Colors.white.withOpacity(0.85),
                                  ),
                            ),
                          ],
                        ),
                      ),
                      InkWell(
                        onTap: _toggleFavorite,
                        borderRadius: BorderRadius.circular(20),
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.18),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            _isFavorite ? Icons.favorite : Icons.favorite_border,
                            color: _isFavorite ? AppTheme.gold : Colors.white,
                            size: 24,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    tribeData.overview ?? '',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Colors.white.withOpacity(0.95),
                          height: 1.6,
                        ),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      Expanded(
                        child: _buildInfoChip('Classification', tribeData.classification),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildInfoChip('Cluster', tribeData.cluster),
                      ),
                    ],
                  ),
                  if (tribeData.location != null || tribeData.population != null) ...[
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        if (tribeData.location != null)
                          Expanded(
                            child: _buildInfoChip('Location', tribeData.location!),
                          ),
                        if (tribeData.location != null && tribeData.population != null)
                          const SizedBox(width: 12),
                        if (tribeData.population != null)
                          Expanded(
                            child: _buildInfoChip('Population', '${tribeData.population} (2020)'),
                          ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
            _buildSection(
              context,
              icon: Icons.map_rounded,
              title: 'Location map',
              accentColor: AppTheme.cerulean,
              child: AspectRatio(
                aspectRatio: 4 / 3,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    gradient: const LinearGradient(
                      colors: [Color(0xFFE8F3FB), Color(0xFFDDEEF8)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        Icon(Icons.map_rounded, size: 36, color: AppTheme.cerulean),
                        SizedBox(height: 10),
                        Text('Map preview', style: TextStyle(color: AppTheme.foreground, fontWeight: FontWeight.bold)),
                        SizedBox(height: 4),
                        Text('Location data coming soon', style: TextStyle(color: AppTheme.mutedForeground, fontSize: 12)),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),
            _buildSection(
              context,
              icon: Icons.language_rounded,
              title: 'Language',
              accentColor: isMoro ? AppTheme.jalapeno : AppTheme.lumadBright,
              child: Column(
                children: [
                  _buildFieldRow('Language Name', tribeData.language['name'] ?? 'Coming soon'),
                  const SizedBox(height: 14),
                  _buildFieldRow('Language Family', tribeData.language['family'] ?? 'Coming soon'),
                  const SizedBox(height: 14),
                  _buildFieldRow('Dialects / Variants', tribeData.language['dialects'] ?? 'Coming soon'),
                  const SizedBox(height: 14),
                  _buildFieldRow('Writing System', tribeData.language['writingSystem'] ?? 'Coming soon'),
                ],
              ),
            ),
            const SizedBox(height: 20),
            if (phrases.isNotEmpty)
              _buildSection(
                context,
                icon: Icons.volume_up_rounded,
                title: 'Greetings & Introduction',
                accentColor: AppTheme.gold,
                child: Column(
                  children: phrases
                      .map(
                        (phrase) => Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(18),
                            color: AppTheme.cardBackground,
                            border: Border.all(color: AppTheme.border, width: 1.5),
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                          margin: const EdgeInsets.only(bottom: 12),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  phrase,
                                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w700),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Text(
                                tribeData.greetings[phrase] ?? '',
                                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                      color: AppTheme.mutedForeground,
                                      fontWeight: FontWeight.w600,
                                    ),
                              ),
                            ],
                          ),
                        ),
                      )
                      .toList(),
                ),
              ),
            const SizedBox(height: 20),

            // Cuisine - Modern ItemCard
            _buildSection(
              context,
              icon: Icons.restaurant,
              title: 'Cuisine',
              accentColor: AppTheme.gold,
              child: tribeData.cuisine.isNotEmpty
                  ? Column(
                      children: [
                        ...tribeData.cuisine.map((dish) => Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: SizedBox(
                            width: double.infinity,
                            child: ItemCard(
                              name: dish['name'] ?? '',
                              description: dish['description'] ?? '',
                          chips: [
                            if (dish['type'] != null && dish['type'].toString().isNotEmpty) {'label': dish['type'], 'tone': 'gold'},
                            if (dish['preparation'] != null && dish['preparation'].toString().isNotEmpty) {'label': dish['preparation'], 'tone': 'muted'},
                          ],
                            ),
                          ),
                        )),
                      ],
                    )
                  : EmptyHint(),
            ),
            const SizedBox(height: 20),

            // Literature - Modern ItemCard
            _buildSection(
              context,
              icon: Icons.menu_book,
              title: 'Literature',
              accentColor: AppTheme.jalapeno,
              child: tribeData.literature.isNotEmpty
                  ? Column(
                      children: [
                        ...tribeData.literature.map((item) => Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: SizedBox(
                            width: double.infinity,
                            child: ItemCard(
                              name: item['name'] ?? '',
                              description: item['description'] ?? '',
                              chips: item['type'] != null ? [{'label': item['type'], 'tone': 'jalapeno'}] : [],
                            ),
                          ),
                        )),
                      ],
                    )
                  : EmptyHint(),
            ),
            const SizedBox(height: 20),

            // Textile - Modern ItemCard
            _buildSection(
              context,
              icon: Icons.straighten,
              title: 'Textile',
              accentColor: AppTheme.primary,
              child: tribeData.textiles.isNotEmpty
                  ? Column(
                      children: [
                        ...tribeData.textiles.map((item) => Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: SizedBox(
                            width: double.infinity,
                            child: ItemCard(
                              name: item['name'] ?? '',
                              description: item['description'] ?? '',
                              chips: item['category'] != null ? [{'label': item['category'], 'tone': 'primary'}] : [],
                            ),
                          ),
                        )),
                      ],
                    )
                  : EmptyHint(),
            ),
            const SizedBox(height: 20),

            // Dance - Modern ItemCard
            _buildSection(
              context,
              icon: Icons.local_fire_department,
              title: 'Dance',
              accentColor: AppTheme.cerulean,
              child: tribeData.dances.isNotEmpty
                  ? Column(
                      children: tribeData.dances
                          .map(
                            (item) => Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: SizedBox(
                                width: double.infinity,
                                child: ItemCard(
                                  name: item['name'] ?? '',
                                  description: item['description'] ?? '',
                                  chips: [
                                    if (item['function'] != null)
                                      {'label': item['function'], 'tone': 'cerulean'},
                                    if (item['music'] != null)
                                      {'label': item['music'], 'tone': 'muted'},
                                  ],
                                ),
                              ),
                            ),
                          )
                          .toList(),
                    )
                  : EmptyHint(),
            ),
            const SizedBox(height: 20),

            // Visual arts - Modern ItemCard
            _buildSection(
              context,
              icon: Icons.palette,
              title: 'Visual arts',
              accentColor: isMoro ? AppTheme.jalapeno : AppTheme.lumadBright,
              child: tribeData.visualArts.isNotEmpty
                  ? Column(
                      children: tribeData.visualArts
                          .map(
                            (item) => Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: SizedBox(
                                width: double.infinity,
                                child: ItemCard(
                                  name: item['name'] ?? '',
                                  description: item['description'] ?? '',
                                  chips: item['artForm'] != null
                                      ? [
                                          {'label': item['artForm'], 'tone': 'lumadBright'}
                                        ]
                                      : [],
                                ),
                              ),
                            ),
                          )
                          .toList(),
                    )
                  : EmptyHint(),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
        );
      },
    );
  }

  Widget _buildSection(
    BuildContext context, {
    required IconData icon,
    required String title,
    required Color accentColor,
    required Widget child,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.cardBackground,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppTheme.border, width: 2),
        boxShadow: [AppTheme.cardShadow],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            decoration: BoxDecoration(
              color: accentColor,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(22),
                topRight: Radius.circular(22),
              ),
            ),
            child: Row(
              children: [
                Icon(icon, color: Colors.white, size: 20),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                      ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: child,
          ),
        ],
      ),
    );
  }

  Widget _buildFieldRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 3,
          child: Text(
            label.toUpperCase(),
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w800,
              color: AppTheme.mutedForeground,
              letterSpacing: 0.5,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          flex: 5,
          child: Text(
            value,
            textAlign: TextAlign.right,
            overflow: TextOverflow.ellipsis,
            maxLines: 2,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppTheme.foreground,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildInfoChip(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: AppTheme.cardBackground.withOpacity(0.95),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppTheme.border, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label.toUpperCase(),
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w800,
              color: AppTheme.mutedForeground,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: AppTheme.foreground,
            ),
          ),
        ],
      ),
    );
  }
}

